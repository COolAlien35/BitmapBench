"""Read-only benchmark for existing BitmapBench ClickHouse tables."""
import argparse, random, time, uuid
from getpass import getpass
from pathlib import Path

N = 1_000_000
C = 1000
CONFIGS = {'baseline': ('dataset', []), 'equality': ('eq_single', []),
           'range_1': ('range_single', [1000]), 'range_2': ('range_two', [32,32]),
           'range_3': ('range_three', [10,10,10]), 'range_4': ('range_four', [5,6,6,6]),
           'binary': ('range_binary', [2]*10)} # least significant first
VALUES = [0,1,50,100,250,500,750,864,900,998,999]
OPS = ['=', '!=', '<=', '>=', '<', '>']
EMPTY, FULL = '@empty', '@full'

def AND(a,b):
    if EMPTY in (a,b): return EMPTY
    if a == FULL: return b
    if b == FULL or a == b: return a
    return f'bitmapAnd({a},{b})'

def OR(a,b):
    if FULL in (a,b): return FULL
    if a == EMPTY: return b
    if b == EMPTY or a == b: return a
    return f'bitmapOr({a},{b})'

def card(a):
    return '0' if a == EMPTY else str(N) if a == FULL else f'bitmapCardinality({a})'

def sql_for(config, op, v):
    table,bases = CONFIGS[config]
    table = 'bitmap_research.'+table
    if config == 'baseline': return f'SELECT count() FROM {table} WHERE A {op} {v}', None
    if config == 'equality':
        # Complement of the matching equality bitmap for !=; other predicates union matching states.
        cond = '=' if op == '!=' else op
        expr = 'groupBitmapMerge(bm)'
        if op == '!=': expr = f'{N} - {expr}'
        return f'SELECT {expr} FROM {table} WHERE value {cond} {v}', None
    refs = {}
    def r(i,t):
        if t < 0: return EMPTY
        if t >= bases[i]-1: return FULL
        key = (i+1,t)
        if key not in refs: refs[key] = f'b_{i+1}_{t}'
        return refs[key]
    def digits(v):
        ds=[]
        for b in bases: ds.append(v%b); v//=b
        return ds
    def le(v):
        if v < 0: return EMPTY
        if v >= C-1: return FULL
        ds=digits(v); result=r(0,ds[0])
        for i,d in enumerate(ds[1:],1):
            result=OR(r(i,d-1),AND(r(i,d),result))
        return result
    if op in ('=', '!='):
        # Intersection of digit upper bounds minus union of digit lower bounds.
        # Equivalent to intersecting each digit equality bitmap.
        pos,neg=FULL,EMPTY
        for i,d in enumerate(digits(v)):
            pos=AND(pos,r(i,d)); neg=OR(neg,r(i,d-1))
        if pos == EMPTY or neg == FULL: expr='0'
        elif pos == FULL: expr=f'{N} - ({card(neg)})'
        elif neg == EMPTY: expr=card(pos)
        else: expr=f'bitmapAndnotCardinality({pos},{neg})'
        if op == '!=': expr=f'{N} - ({expr})'
    else:
        expr=card(le(v if op in ('<=','>') else v-1))
        if op in ('>','>='): expr=f'{N} - ({expr})'
    # Remove references eliminated by boundary simplification.
    import re
    used=set(re.findall(r'\bb_\d+_\d+\b',expr))
    refs={k:a for k,a in refs.items() if a in used}
    if not refs: return f'SELECT {expr}', 0
    def condition(i,t):
        return f'value = {t}' if len(bases)==1 else f'component = {i} AND value = {t}'
    cols=', '.join(f'anyIf(bm, {condition(i,t)}) AS {a}' for (i,t),a in refs.items())
    where=' OR '.join(f'({condition(i,t)})' for i,t in refs)
    return f'SELECT {expr} FROM (SELECT {cols} FROM {table} WHERE {where})',len(refs)

def expected_counts(freq):
    prefix=[0]
    for f in freq: prefix.append(prefix[-1]+f)
    return {(op,v): {'=':freq[v],'!=':N-freq[v],'<=':prefix[v+1],'<':prefix[v],'>':N-prefix[v+1],'>=':N-prefix[v]}[op] for op in OPS for v in VALUES}

def main():
    import clickhouse_connect
    from clickhouse_connect.driver.exceptions import OperationalError
    import pandas as pd
    import matplotlib.pyplot as plt
    import numpy as np
    p=argparse.ArgumentParser(); p.add_argument('--smoke',action='store_true'); p.add_argument('--reps',type=int,default=10); p.add_argument('--warmups',type=int,default=3); args=p.parse_args()
    out=Path(__file__).resolve().parent/'results'/('smoke_' if args.smoke else 'full_')
    out=out.with_name(out.name+time.strftime('%Y%m%d_%H%M%S')+'_'+uuid.uuid4().hex[:6]); out.mkdir(parents=True)
    client=clickhouse_connect.get_client(host=input('ClickHouse host (without https or port): ').strip(),port=8443,username=input('Username [default]: ').strip() or 'default',password=getpass('Password: '),secure=True,database='bitmap_research',connect_timeout=60,send_receive_timeout=300,query_retries=2)
    def query_with_retry(sql, **kwargs):
        for attempt in range(5):
            start = time.perf_counter_ns()
            try:
                result = client.query(sql, **kwargs)
                return result, (time.perf_counter_ns()-start)/1e6
            except OperationalError as exc:
                msg = str(exc).lower()
                if not any(x in msg for x in ('timed out','timeout','connection','remote end','broken pipe','reset by peer','502','503','504')) or attempt == 4:
                    raise
                delay = min(2**(attempt+1), 30)
                print(f'Transient connection error; retry {attempt+1}/4 in {delay}s: {exc}', flush=True)
                time.sleep(delay)
    print('Results directory:',out,flush=True)
    print('Server:',client.query('SELECT version()').result_rows,flush=True)
    check=client.query('SELECT count(), uniqExact(row_id), min(row_id), max(row_id), uniqExact(A), min(A), max(A) FROM bitmap_research.dataset').first_row
    if tuple(check)!=(N,N,0,N-1,C,0,C-1): raise RuntimeError(f'Unexpected dataset: {check}')
    freq=[0]*C
    for a,f in client.query('SELECT A,count() FROM bitmap_research.dataset GROUP BY A').result_rows: freq[a]=f
    expected=expected_counts(freq)
    storage=client.query("SELECT table,sum(rows),sum(data_uncompressed_bytes),sum(data_compressed_bytes),sum(bytes_on_disk) FROM system.parts WHERE database='bitmap_research' AND active GROUP BY table").result_rows
    by_table={r[0]:r[1:] for r in storage}; sizes=[]
    for config,(table,bases) in CONFIGS.items():
        rows,ser,compressed,total=by_table[table]
        logical=0 if config=='baseline' else C if config=='equality' else sum(b-1 for b in bases)
        if rows != (N if config=='baseline' else logical): raise RuntimeError(f'Unexpected row count for {table}: {rows}')
        sizes.append(dict(config=config,bitmaps=logical,raw_MiB=logical*N/8/2**20,serialized_MiB=ser/2**20 if logical else 0,compressed_MiB=compressed/2**20 if logical else 0,storage_MiB=total/2**20 if logical else 0))
    sizes=pd.DataFrame(sizes); sizes.to_csv(out/'storage.csv',index=False)
    vals=[0,500,864,999] if args.smoke else VALUES
    cases=[(op,v) for op in OPS for v in vals]; rng=random.Random(42); run_id='BB_auto_'+uuid.uuid4().hex[:12]
    warm=0 if args.smoke else args.warmups; reps=1 if args.smoke else args.reps
    import csv
    fields=['config','predicate','value','rep','expected','actual','logical_bitmap_reads','client_ms','server_ms','read_rows','read_bytes','query_id']
    raw=out/'queries.csv'; records=[]; count=0
    with raw.open('w',newline='') as f:
        writer=csv.DictWriter(f,fieldnames=fields); writer.writeheader()
        for rep in range(-warm,reps):
            order=cases.copy(); rng.shuffle(order)
            for op,v in order:
                configs=list(CONFIGS); rng.shuffle(configs)
                for config in configs:
                    sql,reads=sql_for(config,op,v)
                    if config=='equality': reads=1 if op in ('=','!=') else sum(1 for x in range(C) if {'<':x<v,'<=':x<=v,'>':x>v,'>=':x>=v}[op])
                    result,elapsed=query_with_retry(sql,settings={'use_query_cache':0,'log_comment':run_id,'max_threads':4})
                    actual=int(result.first_row[0]); summary=result.summary or {}
                    if actual!=expected[op,v]: raise RuntimeError(f'Mismatch {config} {op} {v}: {actual} != {expected[op,v]}\n{sql}')
                    if rep>=0:
                        ns=summary.get('elapsed_ns'); row=dict(config=config,predicate=op,value=v,rep=rep,expected=expected[op,v],actual=actual,logical_bitmap_reads=reads,client_ms=elapsed,server_ms=float(ns)/1e6 if ns is not None else None,read_rows=summary.get('read_rows'),read_bytes=summary.get('read_bytes'),query_id=result.query_id)
                        records.append(row); writer.writerow(row); f.flush()
                    count+=1
                    if count%70==0: print(f'{count}/{len(cases)*len(CONFIGS)*(warm+reps)} queries validated',flush=True)
    df=pd.DataFrame(records)
    # Prefer completed query-log records when present; keep client/HTTP metrics separate.
    try:
        try: client.command('SYSTEM FLUSH LOGS')
        except Exception: pass
        logs=[]
        for attempt in range(5):
            logs=client.query(f"SELECT query_id,query_duration_ms,read_rows,read_bytes,memory_usage FROM clusterAllReplicas('default',system.query_log) WHERE type='QueryFinish' AND is_initial_query=1 AND log_comment='{run_id}'").result_rows
            if set(df.query_id).issubset({r[0] for r in logs}): break
            time.sleep(3)
        logdf=pd.DataFrame(logs,columns=['query_id','log_ms','log_read_rows','log_read_bytes','memory_usage']).drop_duplicates('query_id')
        df=df.merge(logdf,on='query_id',how='left'); df.to_csv(out/'queries_with_logs.csv',index=False)
    except Exception as e: print('Query logs unavailable:',e)
    if 'log_ms' in df and df.log_ms.notna().all(): metric='log_ms'
    elif df.server_ms.notna().all(): metric='server_ms'
    else: metric='client_ms'
    print('Plot latency metric:',metric,flush=True)
    df['workload']=np.where(df.predicate.isin(['=','!=']),'equality','range')
    def stats(g): return pd.Series({'median_ms':g[metric].median(),'p95_ms':g[metric].quantile(.95),'samples':len(g)})
    per=df.groupby(['config','predicate'])[metric].agg(median_ms='median',p95_ms=lambda x:x.quantile(.95),samples='size').reset_index(); per.to_csv(out/'predicate_summary.csv',index=False)
    summary=df.groupby(['config','workload'])[metric].agg(median_ms='median',p95_ms=lambda x:x.quantile(.95),samples='size').reset_index().merge(sizes,on='config'); summary.to_csv(out/'summary.csv',index=False)
    front=[]
    for workload,g in summary.groupby('workload'):
        fig,ax=plt.subplots(figsize=(9,5)); ordered=g.sort_values('storage_MiB');
        for _,r in ordered.iterrows():
            ax.scatter(r.storage_MiB,r.median_ms); ax.annotate(r.config,(r.storage_MiB,r.median_ms),xytext=(5,5),textcoords='offset points',fontsize=9)
        for scope,h in [('all',ordered),('bitmap_only',ordered[ordered.config!='baseline'])]:
            keep=h[[not ((h.storage_MiB<=r.storage_MiB)&(h.median_ms<=r.median_ms)&((h.storage_MiB<r.storage_MiB)|(h.median_ms<r.median_ms))).any() for _,r in h.iterrows()]]
            for _,r in keep.iterrows(): front.append({'workload':workload,'scope':scope,'config':r.config,'storage_MiB':r.storage_MiB,'median_ms':r.median_ms})
            if scope=='bitmap_only': ax.plot(keep.storage_MiB,keep.median_ms,'--',label='Bitmap-only Pareto frontier')
        ax.set(xlabel='Additional index storage (MiB)',ylabel=f'Median latency (ms): {metric}',title=f'{workload.title()} workload space–time tradeoff'); ax.legend(); ax.grid(alpha=.2); fig.tight_layout(); fig.savefig(out/f'space_time_{workload}.png',dpi=200); plt.close(fig)
    pd.DataFrame(front).to_csv(out/'pareto.csv',index=False)
    fig,ax=plt.subplots(figsize=(10,5)); sizes[sizes.config!='baseline'].set_index('config')[['raw_MiB','serialized_MiB','storage_MiB']].plot.bar(ax=ax,logy=True); ax.set(ylabel='MiB (log scale)',title='Packed theoretical vs serialized vs physical storage'); fig.tight_layout(); fig.savefig(out/'compression.png',dpi=200); plt.close(fig)
    fig,ax=plt.subplots(figsize=(10,5)); per.pivot(index='config',columns='predicate',values='median_ms').plot.bar(ax=ax); ax.set(ylabel=f'Median latency (ms): {metric}',title='Predicate-wise performance'); fig.tight_layout(); fig.savefig(out/'predicates.png',dpi=200); plt.close(fig)
    fig,ax=plt.subplots(figsize=(10,5)); df.boxplot(column=metric,by='config',ax=ax,rot=25); ax.set_ylabel(f'Latency (ms): {metric}'); ax.set_title('Latency distribution across predicates'); fig.suptitle(''); fig.tight_layout(); fig.savefig(out/'latency_distribution.png',dpi=200); plt.close(fig)
    (out/'method.txt').write_text(f'run_id={run_id}\nmetric={metric}\nmax_threads=4\nquery_cache=off\nvalues={vals}\nwarmups={warm}\nrepetitions={reps}\nSmoke results are not final benchmarks. Boundary constants are included.\nConnection timeout=60s; receive timeout=300s; up to four application retries on transient query errors. Client timing excludes failed application attempts and backoff, but may include driver retries.\n')
    print(summary[['config','workload','storage_MiB','median_ms','p95_ms','samples']].to_string(index=False)); print('Results:',out)
    client.close()

if __name__=='__main__': main()

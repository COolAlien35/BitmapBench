"""Real ClickHouse mixed-radix range bitmap benchmark (stdlib only).

Bases are low-order first. Each component stores B[i,j] = {row: digit_i <= j}
for j in 0..base_i-2. A shared universe bitmap handles implicit all-one states.
Run against an isolated ClickHouse HTTP server; creates a fresh named database.
"""
import argparse
import csv
import datetime
import json
import math
from pathlib import Path
import random
import statistics
import time
import urllib.parse
import urllib.request
import uuid

DESIGNS = {100: [(100,), (10, 10), (4, 5, 5), (2, 2, 5, 5)],
           1000: [(1000,), (25, 40), (10, 10, 10), (5, 5, 5, 8)]}


def columns(bases):
    return [f'b{i}_{j}' for i, b in enumerate(bases) for j in range(b - 1)]


def le_expr(value, bases):
    """Lexicographic recurrence, avoiding explicit digit equality bitmaps.

    lower := (digit_i < t_i) OR ((digit_i <= t_i) AND lower).
    The first term subsumes rows with digit_i < t_i in the second term.
    """
    if value < 0:
        return 'bitmapBuild(CAST([], \'Array(UInt32)\'))'
    if value >= math.prod(bases) - 1:
        return 'universe'
    lower = None
    remaining = value
    for i, b in enumerate(bases):
        digit = remaining % b
        remaining //= b
        current = 'universe' if digit == b - 1 else f'b{i}_{digit}'
        if lower is None:
            lower = current
        else:
            equal_or_less = lower if digit == b - 1 else f'bitmapAnd({current}, {lower})'
            lower = equal_or_less if digit == 0 else f'bitmapOr(b{i}_{digit - 1}, {equal_or_less})'
    return lower


def bitmap_expr(lo, hi, bases):
    upper = le_expr(hi, bases)
    return upper if lo == 0 else f'bitmapAndnot({upper}, {le_expr(lo - 1, bases)})'


def write_csv(path, records):
    with path.open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(records[0]))
        w.writeheader()
        w.writerows(records)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--url', default='http://127.0.0.1:18123/')
    p.add_argument('--rows', type=int, default=100_000)
    p.add_argument('--repeats', type=int, default=10)
    p.add_argument('--output', type=Path, default=Path(__file__).resolve().parents[1] / 'results')
    args = p.parse_args()
    if args.rows < 1000 or args.repeats < 2:
        p.error('Use at least 1000 rows and two repetitions')
    args.output.mkdir(parents=True, exist_ok=True)
    db = 'bitmapbench_' + uuid.uuid4().hex[:12]
    sql_log = []

    def query(sql):
        sql_log.append(sql)
        params = urllib.parse.urlencode({'max_threads': 1, 'use_query_cache': 0,
                                        'use_query_condition_cache': 0, 'log_queries': 1})
        req = urllib.request.Request(args.url + '?' + params, data=sql.encode())
        start = time.perf_counter_ns()
        try:
            with urllib.request.urlopen(req, timeout=300) as r:
                payload = r.read().decode()
                summary = json.loads(r.headers.get('X-ClickHouse-Summary', '{}'))
        except urllib.error.HTTPError as e:
            raise RuntimeError(e.read().decode()) from e
        wall_ms = (time.perf_counter_ns() - start) / 1e6
        server_ms = int(summary.get('elapsed_ns', 0)) / 1e6
        return payload.strip(), server_ms, wall_ms

    def scalar(sql):
        return query(sql + ' FORMAT TabSeparatedRaw')[0]

    metadata = {'database': db, 'rows': args.rows, 'repeats': args.repeats,
                'version': scalar('SELECT version()'),
                'started_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
                'bases_order': 'least significant first', 'distribution': 'exact balanced values, hash-permuted row IDs',
                'max_threads': 1, 'cache': 'warm; query/result and query-condition caches disabled',
                'timing': 'X-ClickHouse-Summary.elapsed_ns (server) and Python HTTP round trip (client)'}
    query(f'CREATE DATABASE {db}')
    storage, timings, workload, verified = [], [], [], 0
    for c, designs in DESIGNS.items():
        raw = f'{db}.raw_{c}'
        # A permutation assigns exactly balanced values without clustering by row ID.
        query(f'CREATE TABLE {raw} ENGINE=MergeTree ORDER BY row_id AS '
              f'SELECT toUInt32(row_number() OVER (ORDER BY cityHash64(number), number) - 1) row_id, '
              f'toUInt16(number % {c}) value FROM numbers({args.rows})')
        specs = []
        for bases in designs:
            label = 'x'.join(map(str, bases))
            table = f'{db}.c{c}_{label}'
            exprs = ['groupBitmapState(row_id) AS universe']
            mul = 1
            for i, b in enumerate(bases):
                for j in range(b - 1):
                    exprs.append(f'groupBitmapIfState(row_id, (intDiv(value, {mul}) % {b}) <= {j}) AS b{i}_{j}')
                mul *= b
            # If-State stores the same bitmap payload but has a different type name;
            # CAST normalizes it to the regular groupBitmap state for bitmap functions.
            selects = ', '.join(f"CAST({name}, 'AggregateFunction(groupBitmap, UInt32)') AS {name}"
                                for name in ['universe'] + columns(bases))
            build_start = time.perf_counter()
            query(f'CREATE TABLE {table} ENGINE=MergeTree ORDER BY tuple() AS '
                  f'SELECT {selects} FROM (SELECT ' + ', '.join(exprs) + f' FROM {raw})')
            build_ms = (time.perf_counter() - build_start) * 1000
            size_expr = 'arraySum([' + ', '.join(f'length(hex({name}))/2' for name in columns(bases)) + '])'
            serialized = int(float(scalar(f'SELECT {size_expr} FROM {table}')))
            universe_bytes = int(float(scalar(f'SELECT length(hex(universe))/2 FROM {table}')))
            disk = scalar(f"SELECT sum(bytes_on_disk), sum(data_compressed_bytes), sum(data_uncompressed_bytes) "
                          f"FROM system.parts WHERE active AND database='{db}' AND table='c{c}_{label}'").split('\t')
            storage.append(dict(cardinality=c, design=label, bitmaps=sum(b-1 for b in bases),
                                serialized_index_bytes=serialized, universe_bytes=universe_bytes,
                                disk_bytes=int(disk[0]), compressed_column_bytes=int(disk[1]),
                                uncompressed_column_bytes=int(disk[2]), build_wall_ms=build_ms))
            specs.append((label, bases, table))
            print(f'Built C={c} bases={bases}: {serialized:,} bitmap bytes', flush=True)

        rng = random.Random(20261202 + c)
        predicates = [('le', 0, t) for t in sorted(set([0, c//10, c//4, c//2, 3*c//4, c-2, c-1]))]
        predicates += [('between', c//10, c//5), ('between', c//4, 3*c//4), ('between', c-2, c-1)]
        predicates += [('eq', t, t) for t in [0, c//3, c-1]]
        predicates += [('between', *(sorted(rng.sample(range(c), 2)))) for _ in range(7)]
        tasks = []
        for qid, (kind, lo, hi) in enumerate(predicates):
            baseline = f'SELECT count() FROM {raw} WHERE value BETWEEN {lo} AND {hi}'
            expected = int(scalar(baseline))
            workload.append(dict(cardinality=c, predicate=qid, kind=kind, lo=lo, hi=hi, expected=expected))
            tasks.append(('column_scan', qid, kind, baseline, expected))
            for label, bases, table in specs:
                sql = f'SELECT bitmapCardinality({bitmap_expr(lo, hi, bases)}) FROM {table}'
                actual = int(scalar(sql))
                assert actual == expected, (c, bases, lo, hi, actual, expected)
                verified += 1
                tasks.append((label, qid, kind, sql, expected))
        # One extra untimed pass; randomized interleaving in every timed round.
        rng.shuffle(tasks)
        for _, _, _, sql, _ in tasks:
            scalar(sql)
        for repetition in range(args.repeats):
            rng.shuffle(tasks)
            for label, qid, kind, sql, expected in tasks:
                payload, server_ms, wall_ms = query(sql + ' FORMAT TabSeparatedRaw')
                assert int(payload) == expected
                if server_ms <= 0:
                    raise RuntimeError('Server did not return elapsed_ns; refusing to invent server timings')
                timings.append(dict(cardinality=c, design=label, predicate=qid, kind=kind,
                                    repetition=repetition, server_ms=server_ms, client_ms=wall_ms))
        print(f'Finished C={c}: {len(tasks)*args.repeats} timed queries', flush=True)
    metadata['correctness_checks'] = verified
    explanations = []
    for c in DESIGNS:
        explanations.append(f'-- Native column scan, cardinality {c}\n' +
                            scalar(f'EXPLAIN PLAN SELECT count() FROM {db}.raw_{c} WHERE value <= {c//2}'))
    (args.output / 'native_explain.txt').write_text('\n\n'.join(explanations) + '\n')
    summaries = []
    for c in DESIGNS:
        for label in ['column_scan'] + ['x'.join(map(str, b)) for b in DESIGNS[c]]:
            samples = [r for r in timings if r['cardinality'] == c and r['design'] == label]
            vals = sorted(r['server_ms'] for r in samples)
            summaries.append(dict(cardinality=c, design=label, queries=len(vals),
                                  median_server_ms=statistics.median(vals),
                                  mean_server_ms=statistics.mean(vals),
                                  p95_server_ms=vals[math.ceil(.95*len(vals))-1],
                                  median_client_ms=statistics.median(r['client_ms'] for r in samples)))
    for name, records in [('storage', storage), ('timings', timings), ('summary', summaries), ('workload', workload)]:
        write_csv(args.output / f'{name}.csv', records)
    by_kind = []
    for row in summaries:
        for kind in ['le', 'between', 'eq']:
            vals = [t['server_ms'] for t in timings if t['cardinality'] == row['cardinality']
                    and t['design'] == row['design'] and t['kind'] == kind]
            by_kind.append(dict(cardinality=row['cardinality'], design=row['design'], kind=kind,
                                queries=len(vals), median_server_ms=statistics.median(vals)))
    write_csv(args.output / 'summary_by_kind.csv', by_kind)
    (args.output / 'metadata.json').write_text(json.dumps(metadata, indent=2) + '\n')
    (args.output / 'queries.sql').write_text(';\n\n'.join(sql_log) + ';\n')
    print(json.dumps(summaries, indent=2))


if __name__ == '__main__':
    main()

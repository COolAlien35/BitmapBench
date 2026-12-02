"""
Experiment 4 -- Replicate paper Table 4(a) (Lineitem.Quantity, N = 6,001,215, C = 50) and extend it.

Paper columns: size under BS (uncompressed bitmap-level storage), then compressibility (compressed size /
BS size, %) for cBS (each bitmap zlib'd separately) and cCS (each component stored row-major, zlib'd).
We regenerate the same six bases on synthetic data (l_quantity is uniform on 1..50 in TPC-D) and add:
   - WAH-compressed bitmap-level ratio (range-encoded)   <- what an engine could operate on directly
   - the same bases EQUALITY-encoded (cBS via zlib and WAH) <- baseline the paper's Section 9 omits
"""
import json, zlib, math
import numpy as np
import bmlib as m

N = 6_001_215
C = 50
BASES = [[50], [5, 10], [2, 5, 5], [2, 3, 3, 3], [2, 2, 2, 2, 4], [2, 2, 2, 2, 2, 2]]
PAPER = {  # base -> (BS bytes, cBS %, cCS %)
    (50,): (36757448, 77.6, 27.2), (5, 10): (9751976, 84.1, 58.8), (2, 5, 5): (6751368, 89.1, 67.5),
    (2, 3, 3, 3): (5251064, 93.2, 82.9), (2, 2, 2, 2, 4): (5251064, 94.0, 93.3),
    (2, 2, 2, 2, 2, 2): (4500912, 98.4, 98.4)}


def z(b):
    return len(zlib.compress(b, 6))


def run():
    rng = np.random.default_rng(11)
    vals = rng.integers(0, C, N)
    rows = []
    for base in BASES:
        ds = m.digits_of(vals, base)
        bs_bytes = {}
        res = dict(base=base)
        for enc in 'RE':
            nbm = 0
            raw = 0
            cbs = 0
            wah = 0
            ccs = 0
            for d, b in zip(ds, reversed(base)):
                for bm in m.stored_bitmaps(d, b, enc):
                    pk = np.packbits(bm).tobytes()
                    raw += len(pk)
                    nbm += 1
                    cbs += z(pk)
                    wah += 4 * m.wah_words(bm)
                # component-level storage, row-major, streamed in 256000-row chunks (multiple of 8)
                zc = zlib.compressobj(6)
                tot = 0
                if b == 2:
                    ncols = 1
                elif enc == 'E':
                    ncols = b
                else:
                    ncols = b - 1
                for s in range(0, N, 256000):
                    dd = d[s:s + 256000]
                    if b == 2:
                        M = (dd == 0)[:, None]
                    elif enc == 'E':
                        M = (dd[:, None] == np.arange(b)[None, :])
                    else:
                        M = (dd[:, None] <= np.arange(b - 1)[None, :])
                    tot += len(zc.compress(np.packbits(M.reshape(-1)).tobytes()))
                tot += len(zc.flush())
                ccs += tot
            res[enc] = dict(bitmaps=nbm, bs_bytes=raw, cbs_pct=100.0 * cbs / raw, ccs_pct=100.0 * ccs / raw,
                            wah_pct=100.0 * wah / raw)
        rows.append(res)
        r, e = res['R'], res['E']
        pp = PAPER[tuple(base)]
        print('base %-16s | RANGE: BS=%10d cBS=%5.1f%% cCS=%5.1f%% WAH=%5.1f%%  | paper: BS=%10d cBS=%5.1f%% cCS=%5.1f%% '
              '| EQUALITY: BS=%10d cBS=%5.1f%% cCS=%5.1f%% WAH=%5.1f%%' % (
                  base, r['bs_bytes'], r['cbs_pct'], r['ccs_pct'], r['wah_pct'], pp[0], pp[1], pp[2],
                  e['bs_bytes'], e['cbs_pct'], e['ccs_pct'], e['wah_pct']), flush=True)
    json.dump(rows, open('../results/exp4_results.json', 'w'), indent=1)


if __name__ == '__main__':
    run()

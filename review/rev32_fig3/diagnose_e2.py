"""Paired diagnosis of the 100-drop grid sweep (scratch analysis, not part of the repository).

For each N: mean objective per spacing (Algorithm 1, grid only), paired differences between
consecutive spacings (mean, standard error, t value, share of drops that decrease), nested or not,
and the 20-drop subset used by the earlier pilot.
"""
import sys
import numpy as np
import scipy.io as sio


def load(n):
    parts = [sio.loadmat(f'e2_n{n}_{h}.mat', squeeze_me=True, struct_as_record=False)['out'] for h in 'ab']
    steps = np.atleast_1d(parts[0].steps).astype(float)
    G = np.atleast_1d(parts[0].G).astype(int)
    F = np.concatenate([np.asarray(p.F, float) for p in parts], axis=-1)       # (S, 2, D)
    it = np.concatenate([np.asarray(p.it, float) for p in parts], axis=-1)
    tm = np.concatenate([np.asarray(p.time, float) for p in parts], axis=-1)
    mm = np.concatenate([np.atleast_1d(np.asarray(p.Fmm, float)) for p in parts])
    drops = np.concatenate([np.atleast_1d(p.drops) for p in parts]).astype(int)
    ok = ~np.isnan(mm)
    return steps, G, F[..., ok], it[..., ok], tm[..., ok], mm[ok], drops[ok]


def nested(a, b):
    """True if the grid with spacing b contains the grid with spacing a (A = 4, origin-centered)."""
    r = a / b
    return abs(r - round(r)) < 1e-9


for n in (int(x) for x in sys.argv[1:]):
    steps, G, F, it, tm, mm, drops = load(n)
    D = F.shape[-1]
    lab = [f'{s:g}' if s >= 1 else f'1/{1/s:g}' for s in steps]
    print(f'===== N = {n}: {D} drops (MM only {mm.mean():.4f})')
    print(' spacing    |G|   Alg1 mean  grid mean   Alg1-grid  its(A/G)   time(A/G) s')
    for s in range(len(steps)):
        print(f' {lab[s]:>7} {G[s]:6d}   {F[s,0].mean():8.4f}  {F[s,1].mean():8.4f}   {F[s,0].mean()-F[s,1].mean():7.4f}'
              f'   {it[s,0].mean():4.1f}/{it[s,1].mean():4.1f}   {tm[s,0].mean():4.2f}/{tm[s,1].mean():4.2f}')
    for v, name in ((0, 'Algorithm 1'), (1, 'grid only')):
        print(f' -- consecutive changes, {name} (paired over drops)')
        for s in range(len(steps) - 1):
            d = F[s + 1, v] - F[s, v]
            se = d.std(ddof=1) / np.sqrt(D)
            print(f'   {lab[s]:>5} -> {lab[s+1]:<5} nested={str(nested(steps[s], steps[s+1])):5}  mean {d.mean():+.4f}'
                  f'  SE {se:.4f}  t {d.mean()/se if se > 0 else 0:+.1f}  decreased in {np.mean(d < -1e-9)*100:4.0f}% of drops')
    sub = drops <= 20
    print(' -- first 20 drops (pilot subset) vs all drops, Algorithm 1 / grid only')
    for s in range(len(steps)):
        print(f'   {lab[s]:>7}: {F[s,0,sub].mean():8.4f} / {F[s,1,sub].mean():8.4f}   (all: {F[s,0].mean():8.4f} / {F[s,1].mean():8.4f})')

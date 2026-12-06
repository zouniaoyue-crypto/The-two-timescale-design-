"""Summarize the grid-spacing pilots (scratch analysis, not part of the repository)."""
import sys
import numpy as np
import scipy.io as sio

for name in sys.argv[1:]:
    o = sio.loadmat(name, squeeze_me=True, struct_as_record=False)['out']
    steps = np.atleast_1d(o.steps)
    G = np.atleast_1d(o.G).astype(int)
    F = np.asarray(o.F, dtype=float)            # (S, 2, D) after squeeze of N, P
    it = np.asarray(o.it, dtype=float)
    tm = np.asarray(o.time, dtype=float)
    Fmm = np.atleast_1d(np.asarray(o.Fmm, dtype=float))
    itmm = np.atleast_1d(np.asarray(o.itmm, dtype=float))
    tmm = np.atleast_1d(np.asarray(o.timemm, dtype=float))
    done = ~np.isnan(Fmm)
    D = int(done.sum())
    F, it, tm = F[..., done], it[..., done], tm[..., done]
    Fmm, itmm, tmm = Fmm[done], itmm[done], tmm[done]
    print(f'== {name}: {D} drops')
    print(' spacing   |G|   Alg1 F  (its, s)       grid-only F (its, s)    gap   Alg1-best-per-drop')
    best = F[:, 0, :].max(axis=0)
    for s in range(len(steps)):
        a, g = F[s, 0], F[s, 1]
        print(f' 1/{1/steps[s]:4.1f} {G[s]:6d}  {a.mean():7.3f} ({it[s,0].mean():4.1f}, {tm[s,0].mean():5.2f})'
              f'   {g.mean():7.3f} ({it[s,1].mean():4.1f}, {tm[s,1].mean():5.2f})  {a.mean()-g.mean():5.3f}'
              f'   {np.mean(best - a):.4f}')
    print(f' MM only          {Fmm.mean():7.3f} ({itmm.mean():4.1f}, {tmm.mean():5.2f})')
    a10 = F[list(np.isclose(steps, 0.1)).index(True), 0]
    for s in range(len(steps)):
        d = F[s, 0] - a10
        print(f'   Alg1 1/{1/steps[s]:4.1f} minus 1/10: mean {d.mean():+.4f}, std {d.std():.4f}, min {d.min():+.4f}, max {d.max():+.4f}')

# rev-41a experiments (report only; no change to main.tex or code_matlab)

Report: `review/rev41a_simulation_issues_report.html`. All runs use the functions in
`manuscript/code_matlab` (GNU Octave 8.4) with the seeds of the production scripts
(seed 2026 + drop index); scripts write to the scratchpad paths named in them.

| Issue | Scripts | Results |
|---|---|---|
| I MM only in Fig. 4(a) | `job_mm.m` (MM only to 200 iterations, 100 drops, 4 parts), `job_a1.m` (Algorithm 1 to 100 iterations, 20 dB), `ana_mm.m`, `ana_a1.m`, `d4.m`, `d7.m`, `d8.m`, `d9.m`, `d10.m`, `plot_fig4a_K.m` (Fig. 4(a) with K iterations), `f4.m`, `f4b.m` | `mm_all.mat` (struct `L.N8`, `L.N12`: `H` 100 x 201 trajectories, run times, post hoc stopping), `a1_100its.mat` (`H8`, `H12`: 100 x 101). The first 51 values of both equal the stored `fig4a_mm_only.mat` / `fig4_convergence.mat` data (max difference 2e-9). |
| II AN-power grid | `d10.m` (flatness of the Fig. 6 curve) | stored `fig6_an_fraction.mat` |
| III Stage-1 grid lambda/10 vs lambda/4 | `job_grid.m` (Fig. 7 drops 1-20, A = 1.5-6 lambda, three MA schemes, S = 20), `ana_grid.m`, `fgrid.m`, `tm.m` (single-run timing) | `grid_all.mat` (`F`: A x step x scheme x drop objective of (P3); `T`: run times) |
| IV equal power | `f5eq.m` (Fig. 5 preview from stored `fig5_snr.mat`), `job_eq.m` (Fig. 7 drops 1-20, A = 1.5, 3, 4, 6 lambda), `ana_eq.m`, `d6.m` | `eq_all.mat` (`E` ESSR, `F` objective, `Q` AN fraction: A x scheme x drop) |

`figures/` holds the comparison images embedded in the report.

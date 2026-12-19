# rev-36b experiments (scratch; not part of code_matlab)

Experiments behind `review/rev36b_seven_issues_report.html`, run with GNU Octave on a copy of
`manuscript/code_matlab/functions` that already contains the rev-36a patch
(`review/rev36a_experiments/scratch_patch.diff`) plus `scratch_patch_rev36b.diff`
(pure-MM scheme `MA_mm_ean`; curvature factor `opt.cmult` in `mmcmp_sweep.m`).

| Files | Experiment |
|---|---|
| results/rap_P*.mat | RAP: best of K random feasible placements by the objective of (P3), K = 100, 1e3, 1e4 (nested), steered AN, Sec. IV-A power allocation, on the fig5_snr drops |
| results/mm_P*.mat | Algorithm 1 without Stage 1 (pure MM, backtracking), best of three initializations |
| results/cons_c3_*.mat, cons_c10_*.mat | MM only with fixed curvature c x (numerical sup of the Hessian norm), N = 8, 20 dB, 50 AO iterations |
| results/kd_*.mat | per-LU diagnostics (powers, MC rates, c_m, d, LoS correlations) of the FPA and the proposed design versus kappa_e |
| results/acc_P.mat, acc_K.mat, acc_K_P10.mat, acc_K_P30.mat | accuracy of (Rm), (Re) for random positions and the UPA, equal LU powers, AN fraction 0.2 |
| figures/*.png | Octave previews used in the report |

Scripts: `scripts/job_*.m` (runs), `ana*.m` (analysis), `gen_tables.m`, `plot_*.m`. The analysis and plot
scripts contain absolute paths of the scratch folder; adjust RES/OUT/A1 before rerunning.
Checks: the kappa_e diagnostics reproduce fig8_rician_b.mat exactly for both schemes.

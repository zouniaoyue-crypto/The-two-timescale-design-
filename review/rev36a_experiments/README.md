# rev-36a experiments (scratch; not part of code_matlab)

Experiments behind `review/rev36a_simulation_report.html`. They were run with GNU Octave on a copy of
`manuscript/code_matlab/functions` patched as in `scratch_patch.diff` (new benchmark cases APS_ean,
AS_ean, SPA_ean, MA_rand_ean, MA_rate_noAN; steered-AN term in as_metric.m and mmcmp_parts_n.m).

To rerun: copy `code_matlab/functions` and `default_params.m` to a work folder, apply the patch, add
`scripts/job_*.m`, and call e.g. `job_e1(20)` from a folder that contains an `out/` subfolder.
The analysis, table and plot scripts contain absolute paths of the scratch folder; adjust RES/OUT.

| Files | Experiment |
|---|---|
| results/e1_P*.mat | E1: FPA_ean (check), APS_ean, AS_ean, SPA_ean, MA_rand_ean, MA_rate_noAN on the fig5_snr drops |
| results/e2_*.mat | E2: Algorithm 1 (MA_ean) run separately from each initialization (UPA first, then random) |
| results/e3_*.mat | E3: Fig. 4 accuracy points with 10^3 channel realizations per AoD realization |
| results/e4_*.mat | E4: MM only without Stage 1, backtracking (bt) or fixed Hessian bound (hess), 50 AO iterations |
| results/e5_*.mat | E5: APS_ean (and FPA_ean check) on the region-size and antenna-number sweeps |
| results/e6_P*.mat | E6: MA_ean, MA_full, MA_rate_ean with a single compact-UPA initialization (0, 5 dB) |
| results/e8_P*.mat | E8: Algorithm 1 from a single sparse UPA spanning C (0, 5, 10, 20, 30 dB) |

Checks: FPA per-drop ESSR equals fig5_snr.mat (max diff 1e-14); backtracking MM-only trajectories equal
fig4a_mm_only.mat; best-of-three ESSR equals fig5_snr.mat at 0/5/10/20/30 dB.

# rev-38a experiments (report only; no change to main.tex or code_matlab)

Report: `review/rev38a_six_issues_report.html`. All runs use the functions in
`manuscript/code_matlab` (GNU Octave 8.4), 100 AoD realizations, seed 2026 + drop index,
random positions = first random initialization of Algorithm 1 (`rng(seed + 7919)`).

| Item | Scripts | Results |
|---|---|---|
| 1, 3 RAP overlap, previews without RAP, Fig. 6 stars | `overlap.m`, `prev_items13.m`, `plot_an_fraction_v.m` | stored results in `code_matlab/results` |
| 2 accuracy figure options (A, B2, C2, D, F, G) | `job_accopt.m`, `job_accF.m`, `job_accE10.m`, `job_accEeq.m`, `plot_accopt.m`, `plot_accopt2.m`, `plot_G2.m`, `plot_G3.m`, `ana_loss.m` | `accopt.mat` (position sweep, per-drop rates, ESSR vs AN fraction with water-filling, 20 dB), `accE10.mat` (same, 10 dB), `accEeq.mat` (ESSR vs AN fraction, equal LU powers, 20/10 dB), `accF.mat` (rates vs SNR) |
| 4 Fig. 4 for N = 12 from a 2 x 6 UPA | `job_fig4_26.m` (4 parallel parts), `ana_fig4.m`, `plot_fig4cmp.m` | `fig4_26_merged.mat` |
| 5 length (Appendix B, Fig. 5(b), Proposition 3) | trial builds of copies of main.tex; `fill.py` measures the last-page fill | table in the report |
| 6 legend names and layout (L0-L4) | `legend_variants.m`, `leg78.m`, `plot_fig6_final.m` | previews in `figures/` |

`figures/` holds the web-sized images embedded in the report.

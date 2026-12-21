# rev-41 Fig. 4 previews (code change only; main.tex and the paper's figures unchanged)

- `fig4_current_vs_new.png`: top = Fig. 4 as in the paper now (x-axis of (a) 0-20; MM-only lines in (b)
  at the stopping criterion with at most 50 iterations); bottom = output of the rev-41 code.
- `fig4a_convergence_preview.png`, `fig4b_grid_preview.png`: the two new panels at the paper's size
  (preset 'pair', 600 dpi), drawn by `fig4_redesign_replot.m` of rev-41.
- (a) uses the stored production data (50 iterations). (b) uses MM only after 100 iterations taken
  from the rev-41a check (`review/rev41a_experiments/results/mm_all.mat`, same seeds and code path;
  the first 50 iterations equal the stored `fig4a_mm_only.mat` exactly). Rerunning
  `fig4a_mm_only` (res.nIt = 100) in MATLAB reproduces these values.
- `fig4_redesign_numbers_preview.txt`: the numbers file written by the driver for these previews.
- `make_preview.m`: how the previews were produced (Octave; plotting only, no simulation).

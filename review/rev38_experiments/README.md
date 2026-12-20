# rev-38 run scripts (implementation round)

- `job_fig4_prod.m`, `merge_fig4_prod.m`: rerun of the N = 12 parts of Fig. 4 from the 2 x 6 UPA
  (the FPA positions), same loops as `fig4_convergence.m`, `fig4a_mm_only.m` and `fig4b_grid.m`,
  in four parallel parts of 25 drops; merged into `code_matlab/results/fig4_convergence.mat`,
  `fig4a_mm_only.mat` and `fig4b_grid_N12.mat` (the N = 8 entries are unchanged).
- `strip_rap.m`: removes the RAP column (dimension 2) from the stored results and checks that all
  other columns are unchanged.
- `chkF0.m`: Fig. 4 starts at the objective value of the FPA in Fig. 8 (N = 8 and 12).
- `nums.m`: Section V numbers after removing RAP.

Figure-style comparison of Fig. 3: `review/rev38_fig3_style/`.

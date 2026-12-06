# Fig. 3 redesign: implementation candidate and IEEE layout preview (rev-32c; not merged)

**Approved:** D1 (`figure*`), D6 (MM only, N = 12, in (a)), D7 (b3), D8 (lower end 2 lambda) and D9
(AO iterations and complexity at coarse grids).

**Not merged:** `main.tex` and the current Fig. 3 files (`fig4_convergence.png`, `plot_fig4.m`) are
unchanged; the md5 of `fig4_convergence.png` equals that of the last commit. All new outputs have new
names.

## 1. Decision on Part I: MM-only reference lines in Fig. 3(b)

**Decision: add them.** Use two dotted horizontal lines in the color of N, with hollow circles. The
circles are placed between the grid sizes (geometric midpoints), so that no circle overlaps an
Algorithm 1 marker.

**Why:**

- **Comparative logic.** Since b3 now extends to coarse grids, the MM-only level is the no-grid limit
  of each curve.
  - The vertical distance between a curve and its line is the gain of Stage 1 at that grid size.
  - Even the 3 x 3 grid is above MM only, by 0.14 bps/Hz (N = 8) and 0.06 (N = 12).
  - The full gain, 0.56 and 0.37 bps/Hz, is reached at lambda/4.
  - Without the lines, the rise of Algorithm 1 has no reference, and the reader cannot judge whether a
    coarse grid is still worthwhile.
- **Correspondence with (a).** Both panels now show the same four series with the same encoding
  (color = N; solid up-triangles = Algorithm 1; dotted circles = MM only) and the same legend. In the
  one-column layout, one shared legend serves both panels.
- **Visual effect.** Each dotted line sits just below its curve and frames the rise. In the
  two-column version, the legend fills the band between the N = 8 and N = 12 curves.
- **No new reviewer risk.** MM only is a weaker variant already shown in (a), unlike grid search only.
  The lines strengthen the case for Stage 1.
- **Change from rev-32b, section 2.3.** There I agreed with removing MM only from (b) because it
  repeated (a). The extension to coarse grids and the shared encoding change that balance: the line
  itself is constant, but its distance to the curve is informative.

**Consistency note.** The MM-only values in (b) are converged (stopping rule epsilon = 1e-4: 33.1 and
31.9 iterations on average for N = 8 and 12), whereas (a) ends at 20 iterations. The (b) lines are therefore higher than the
20-iteration end points in (a): 19.77 vs 19.50 for N = 8, and 22.54 vs 22.34 for N = 12. This is
consistent with the still-rising MM-only curves in (a) and with the subcaption "Converged objective
value".

## 2. What was implemented

All new repository files are in `manuscript/ma_secrecy_matlab/`. The only change to an existing file
is an opt-in preset in `fig_style.m`.

| File | Content |
|---|---|
| `fig4a_mm_only.m` (new) | MM-only trajectories for N = 8 and 12, 20 dB, 50 iterations, same settings and drops as `fig4_convergence.m` -> `results/fig4a_mm_only.mat` (N = 8 reproduces the stored data) |
| `fig4b_grid.m` (new) | grid sweep, spacings 2, 1, 1/2, 1/4, 1/8, 1/10, 1/16 and 1/32 lambda (\|G\| = 9 to 16641), Algorithm 1, MM only and grid search only (stored, not plotted), 100 drops -> `results/fig4b_grid_N8.mat`, `fig4b_grid_N12.mat` |
| `functions/plot_fig4a.m`, `plot_fig4b.m`, `plot_fig4_legend.m` (new) | panels in two modes: `full` (one-column panels with their own legends, for `figure*`) and `compact` (half-column panels with a shared legend strip) |
| `fig4_redesign_replot.m` (new) | draws all panels and writes the numbers of the draft text to `results/fig4_redesign_numbers.txt` |
| `functions/fig_style.m` (changed) | preset `MA_FIG_PRESET=compact`, off by default: 1.72 x 1.6 in panels, 7-pt text, drawn at 2x because Octave's qt toolkit cannot render canvases lower than about 2.4 in |

- **Figures:** `results/fig4a_convergence.png`, `fig4b_grid.png` (full), `fig4a_convergence_sc.png`,
  `fig4b_grid_sc.png` and `fig4ab_legend_sc.png` (compact).
- **Run time:** Octave, 3 parallel jobs, about 20 min. The results equal the rev-32b scratch runs
  exactly.

## 3. Results used in the draft text (`results/fig4_redesign_numbers.txt`)

**(a), 20 dB, 100 drops:**

| | First-iteration share of the increase | Mean stop iteration (epsilon = 1e-4) | After 20 iterations |
|---|---|---|---|
| N = 8 | 92.9 % | 9.9 | Algorithm 1 20.338, MM only 19.495 (gap 0.84) |
| N = 12 | 94.4 % | 9.0 | Algorithm 1 22.916, MM only 22.337 (gap 0.58) |

**(b), Algorithm 1 (bps/Hz):**

| \|G\| | 9 | 25 | 81 | 289 | 1089 | 1681 | 4225 | 16641 | MM only |
|---|---|---|---|---|---|---|---|---|---|
| N = 8 | 19.908 | 20.161 | 20.280 | 20.308 | 20.326 | 20.325 | 20.321 | 20.319 | 19.769 |
| N = 12 | 22.594 | 22.776 | 22.886 | 22.904 | 22.908 | 22.908 | 22.909 | 22.914 | 22.538 |

- **Spread for spacings <= lambda/4:** 0.018 (N = 8) and 0.010 (N = 12) bps/Hz.
- **AO iterations:** 12.9 / 21.6 at 2 lambda versus 9.9 / 9.0 at lambda/10.
- **Run time of Algorithm 1 in this run:** smallest for spacings between lambda/2 and lambda/10:
  - N = 8: 0.54-0.56 s, against 0.71 s at 2 lambda and 1.22 s at lambda/32.
  - N = 12: 0.60-0.64 s, against 1.46 s and 1.66 s.

## 4. IEEE layout preview

**Files:**

- `review/rev32c_fig3_preview.pdf`: IEEEtran journal, true size; view or print at 100 %.
- Quick views: `review/rev32_fig3/preview_page1_S1_S2.png`, `preview_page2_D.png`,
  `preview_page3_S3.png`, and `preview_S1_zoom300dpi.png` (S1 at 300 dpi).
- In-context trial builds of the whole manuscript, with the draft text and each layout:
  `review/rev32_fig3/trial_{D,S1,S3}_pages9-10.pdf`. These are temporary copies; `main.tex` is
  unchanged.

| Option | Layout | Text at print size | Height of the graphics | Manuscript pages (trial) | Assessment |
|---|---|---|---|---|---|
| S1 | one column, two compact panels side by side, shared legend strip | 7 pt | 1.9 in (current Fig. 3: 2.6 in) | 13 | best one-column option; looks like the reference example; text below the 9 pt of all other figures |
| S2 | one column, the full-size panels scaled to half width | about 4.4 pt | 1.3 in + two-line subcaptions | - | unreadable legends and labels; rejected |
| S3 | one column, full-size panels stacked | 9 / 8 pt | 5.2 in | 13 | very readable; uses more than half a column |
| D | two columns (`figure*`), full-size panels (D1) | 9 / 8 pt | 2.6 in across both columns | 13 | most readable; same panel size and fonts as Figs. 4 and 5 |

**Page budget.** All three trial builds keep the paper at 13 pages with 0 errors and 0 overfull boxes,
so space does not decide between the layouts.

**Recommendation: keep D (D1).** It keeps one typographic scale (9-pt text, one-column panels) across
all figures, and it costs no page. Choose S1 if you prefer the compact look of the reference example,
accepting 7-pt text in this figure only. Do not use S2.

## 5. Draft text of Sec. V-B (D9 included; not yet in main.tex)

Every number traces to `results/fig4_redesign_numbers.txt`.

> Fig.~\ref{fig:conv}(a) shows the objective value of (P3) versus the number of iterations of
> Algorithm~\ref{alg:ao} for $\Ptot/\sigma^2=20$~dB. For both $N=8$ and $N=12$, the objective value
> averaged over the AoD realizations increases monotonically and attains more than $90\%$ of its
> total increase in the first iteration, because the grid search in Stage~1 moves each MA directly
> to the best feasible grid point. With $\epsilon=10^{-4}$, Algorithm~\ref{alg:ao} terminates after
> about $10$ iterations on average. In contrast, the MM-only variant, obtained by
> Algorithm~\ref{alg:ao} without the grid search, increases more slowly and remains $0.84$ and
> $0.58$~bps/Hz lower after $20$ iterations for $N=8$ and $N=12$, respectively, because the MM
> updates stop at a nearby local maximum.
>
> Fig.~\ref{fig:conv}(b) shows the converged objective value versus the number of grid points
> $|\mathcal G|$ in Stage~1, where the grid spacing decreases from $2\lambda$ to $\lambda/32$ and the
> horizontal lines indicate the MM-only variant. Even the $3\times3$ grid with the spacing $2\lambda$
> yields a higher objective value than the MM-only variant, and the objective value increases with
> $|\mathcal G|$ until the spacing reaches $\lambda/4$, which samples each period of the phases
> in~\eqref{eq:corrLU} and~\eqref{eq:corrEve} at least twice. For spacings between $\lambda/4$ and
> $\lambda/32$, the objective value changes by less than $0.02$~bps/Hz for both $N=8$ and $N=12$.
> Although a coarser grid reduces the complexity of Stage~1, which grows linearly with $|\mathcal G|$,
> it requires more AO iterations, e.g., about $13$ and $22$ for the spacing $2\lambda$ compared with
> about $10$ for $\lambda/10$, and attains a lower objective value. Hence, any spacing of at most
> $\lambda/4$ attains the saturated objective value, and the spacing $\lambda/10$ adopted in this
> section is a conservative choice.

**Caption.**

- `figure*` (D): "Convergence of Algorithm~1 and impact of the grid resolution in Stage~1 for
  $\Ptot/\sigma^2=20$~dB.", with the subcaptions "(a) Objective value versus the number of
  iterations" and "(b) Converged objective value versus the number of grid points".
- S1: the same caption, with the shorter subcaptions "(a) Convergence" and "(b) Grid resolution".

## 6. Steps when you approve the merge

1. In `main.tex`:
   - Replace the Fig. 3 environment (keep `\label{fig:conv}` and the source order before Fig. 4).
   - Replace the convergence paragraph of V-B by Section 5.
   - Optional pointer in IV-B: "..., which is verified in Section~V-B".
2. In `verify_numbers.m`, add rows for every number in Section 5 (from `fig4a_mm_only.mat`,
   `fig4b_grid_N*.mat`, `fig4_convergence.mat`).
3. Update `readme.tex/.pdf` (figure map, new scripts, compact preset) and `run_all.m` / `replot_all.m`.
4. Build checks: 0 errors, 0 undefined references, 0 overfull boxes, 13 pages.
5. Records: ISSUES and CHANGELOG; red marks for the new text.

**Still open from earlier rounds:** D4 (state Q = 41 and the refinement of the q search in IV-A/V-A)
and D5 (sentence on random initializations).

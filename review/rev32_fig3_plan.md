# Fig. 3 redesign: analysis and plan (rev-32a; analysis only)

> **Superseded in part by `rev32b_fig3_candidates.md`.** The 20-drop pilot numbers below are replaced
> by 100-drop results, and the content of panel (b) changed: Algorithm 1 for N = 8 and 12 from 2 lambda
> to lambda/32, without grid search only or MM only. Panel (a) gains `MM only, N = 12`.

No manuscript, figure or simulation code was changed. The numbers below come from
`results/fig4_convergence.mat` (100 drops, the data of the current Fig. 3) and from reduced pilots
run with the repository functions read-only. The pilot scripts, their outputs and the mock-up are in
`review/rev32_fig3/`. Pilot numbers use 20 drops; they guide the decision and are not for the paper.

## 0. Recommendation

**Redesign Fig. 3 as a two-panel figure.**

- **(a) Convergence.** Keep the convergence plot at one SNR (20 dB), with three curves and markers.
- **(b) Grid resolution.** Plot the converged objective value versus the number of Stage-1 grid
  points |G| for three variants: Algorithm 1, grid search only, and MM only (N = 8, 20 dB).

Do **not** use the AN-power grid size Q as the parameter of (b). The objective value is flat in Q,
and the Q search costs almost nothing.

**Layout.** Use `figure*` with two `\columnwidth` panels, the same layout, size and fonts as Figs. 4
and 5.

**Mock-up.** `review/rev32_fig3/mock_fig3_pair.png` shows the proposal at true size:

- (a) uses the existing 100-drop data.
- (b) uses the 20-drop pilot and is labeled as pilot data inside the panel.

## 1. Algorithm logic: which discretization parameters exist

| Parameter | Where | Value in Sec. V | Cost | Sensitivity (pilot) |
|---|---|---|---|---|
| Stage-1 grid G (spacing, \|G\| points) | (53); Algorithm 1 input G; complexity O(I_AO N \|G\|(M^2+N)) | lambda/10, \|G\| = 41^2 = 1681 for A = 4 lambda (stated in V-A) | dominant tunable term (grows as 1/spacing^2) | Algorithm 1 nearly flat; grid only and MM only clearly lower (table below) |
| Q (AN-power search) | (39) "a grid of Q points in [0, P_tot]"; Algorithm 1 input Q | not stated in Sec. V since rev-30. Code: `prm.nGrid = 41`, coarse-to-fine (41 points, then 41 points around the best one) | O(Q I_b M), "negligible in comparison" | flat for Q >= 11 |

**Finding F1 (text fidelity, needs a decision).** The text describes a single grid of Q points. The
code (`power_opt.m` / `search1d`) refines the grid around the best point. Q is an input of
Algorithm 1, but its value is not given in Sec. V. A clause in IV-A and V-A fixes both (Sec. 4.4,
D4).

### Pilot A: Stage-1 grid spacing (UPA initialization, steered AN, default tolerance; mean of 20 drops)

The spacings are lambda/(2k), k = 1, 2, 3, 4, 5, 8, 10, 16, so that \|G\| = 81, 289, 625, 1089,
1681, 4225, 6561, 16641 (objective value of (P3), bps/Hz).

| Setting | Algorithm 1 over all spacings | Grid only at lambda/2 -> lambda/32 | MM only |
|---|---|---|---|
| N = 8, 20 dB | 20.199 to 20.260 (range 0.061, 0.3 %); 20.249 at lambda/10 | 20.137 -> 20.248 | 19.703 (0.546 below lambda/10) |
| N = 8, 10 dB | 10.644 to 10.684 (range 0.040) | 10.547 -> 10.667 | 10.179 (0.490 below) |
| N = 12, 20 dB | 22.810 to 22.839 (range 0.029) | 22.814 -> 22.826 | 22.492 (0.329 below) |

- **AO iterations (tolerance 1e-4).**
  - Algorithm 1 needs 8 to 15 iterations at every spacing, with no trend in \|G\|.
  - Grid only needs 3.5 to 8 iterations.
  - MM only needs 27 to 30.
- **Run time per design (Octave, one thread, N = 8, 20 dB).**
  - Algorithm 1 takes 0.58 s at lambda/2, 0.66 s at lambda/10 and 1.37 s at lambda/32.
  - Grid only takes 0.11 s, 0.18 s and 0.85 s.
  - MM only takes 1.28 s.
- **Non-commensurate spacing.** A lambda/3 grid was also run; it is not commensurate with
  D_min = lambda/2. It is the worst grid for grid search only in all three settings, for example
  20.066 at N = 8, 20 dB. This supports the text's rule that the spacing is a fraction of lambda/2,
  which is why the proposed set is lambda/(2k).

### Pilot B: AN-power grid size Q (N = 8, 20 dB, 20 drops)

The loss is measured against a 20001-point reference at the optimized positions.

| Q | Single grid (as in the text) | Coarse-to-fine (as in the code) | Algorithm 1 end to end |
|---|---|---|---|
| 3 | 1.43 | 1.43 | 18.817 |
| 5 | 0.164 | 0.031 | 20.219 |
| 11 | 0.018 | 0.0010 | 20.248 |
| 21 | 0.0066 | 7e-5 | 20.247 |
| 41 | 0.0014 | 4e-6 | 20.249 |
| 81 | 0.0003 | < 1e-6 | 20.247 |

The run time is the same (0.64 to 0.66 s) for every Q >= 11. Q is therefore neither
performance-relevant nor complexity-relevant, and a plot versus Q would be a flat line.

### Which metric for (b)

The **converged objective value versus \|G\|** carries the academic value.

Reviewer questions it answers directly:

- How is the grid spacing chosen?
- Are both stages needed?
- What is the performance-complexity trade-off? Complexity is linear in \|G\|, which is the x-axis.

What it shows:

- Algorithm 1 is robust to the grid: even 81 points cost only about 0.06 bps/Hz.
- The MM refinement compensates for a coarse grid, whereas the grid search alone needs a fine one.
- Without the grid, MM stays 0.3 to 0.55 bps/Hz lower.

"Iterations to convergence versus \|G\| or Q" is flat (8 to 15 iterations, no trend). It belongs in
one clause of the text, not in a panel.

**Initialization (existing data, N = 8, 20 dB, 100 drops).** The two random initializations converge
to 20.347 and 20.350, against 20.352 from the UPA initialization, so the averages differ by less than
0.01 bps/Hz. This is worth one sentence in the text, not extra curves in (a).

## 2. Readability in the IEEE two-column format

**Current Fig. 3.** It has six curves from two dual encodings: color shows the SNR (with in-plot
labels) and line style shows the configuration (legend). This causes three problems:

- About 30 % of the y-range (0 to 7) is empty.
- Algorithm 1 reaches 91-94 % of its total increase in the first iteration (existing data), so the
  x-range 5-30 is flat.
- Without markers, the discrete steps are invisible.

**Three curves.** Using one SNR removes the color/style double key, and one legend suffices. The
10 dB behavior is the same (91 % versus 93 % of the increase in the first iteration). It can be
stated in the text.

**Side by side inside one column, as in the reference example (about 1.7 in per panel).** Scaling
the current 3.5-in panels would shrink the 9-pt labels to about 4.4 pt. A native 1.7-in design
leaves about 1.2 x 1.0 in of plot area with labels below 8 pt. Not recommended for TCOM.

**`figure*` 1 x 2 at `\columnwidth` (recommended).** At print size, tick and axis labels stay at
9 pt and legends at 8 pt, the same as Figs. 4 and 5, so all two-panel figures look alike. The mock-up
confirms that both panels read well at this size.

**Space.** Converting the one-column figure to `figure*` adds about one panel height, roughly 2.9 in
or 0.3 column. Page 13 currently has about 0.35-0.4 column free in the right column, so the paper is
expected to stay at 13 pages.

**Float placement.** Currently Fig. 3 is on page 9, Figs. 4-5 (both `figure*`) are on page 10, and
Figs. 6-9 are on page 11. A `figure*` Fig. 3 can only go at the top of a page, so float order and
placement must be checked after compiling. The Fig. 3 environment must stay before the Fig. 4
environment in the source.

**Fallback.** If the paper grows to 14 pages, stack (a) over (b) in one column at 3.5 x 2.0 in each.
That adds about 1.6 in instead of 2.9 in, at the cost of a different aspect ratio from the other
figures.

## 3. Code reuse and workload

**(a)** needs no new simulation. `results/fig4_convergence.mat` already holds 100 drops, 50 complete
iterations, N = 8 and 12, 10 and 20 dB, and MM only. Only the plot function changes.

**(b)** needs no change to the algorithm code. The existing switches cover all variants:

- `prm.gridStep = 0` gives MM only.
- `prm.mmMaxIter = 0` gives grid search only.

The pilot used exactly these switches. The work is a new driver of about 40 lines (`fig4b_grid.m`,
same drops and UPA initialization as (a)) and a plot function.

**Run time for (b)** (100 drops, N = 8, 20 dB, 8 spacings, 3 variants): about 9.7 s per drop in
Octave on one thread, so about 16 min on one core or about 5 min on 4 cores. MATLAB on a desktop is
likely faster. Optional N = 12 or 10 dB runs, for numbers in the text, cost about 20 min each.

**Total effort:** about 2 h, including the runs, records and build checks.

## 4. Checklist of changes (after approval)

### 4.1 Panel (a): convergence (existing data)

- **Setting:** P_tot/sigma^2 = 20 dB only. Three curves:
  - Algorithm 1, N = 8: red #ED1C24, solid, hollow up-triangle.
  - Algorithm 1, N = 12: navy #2151A3, dashed, hollow square.
  - MM only, N = 8: near-black #231F20, dotted, hollow circle.
  - Line width 1.2 pt; markers 4 pt at every iteration 0-20.
- **Axes:**
  - x: 0-20, ticks 0:5:20, label "Number of iterations".
  - y: 16-24, ticks 16:2:24, label "Objective value of (P3) (bps/Hz)".
- **Legend:** three rows in the lower-right corner. Remove the in-plot SNR labels and give the SNR in
  the caption.
- **Size:** 3.5 x 2.6 in (`fig_style`), fonts 9/8 pt, 600 dpi PNG (MATLAB: also PDF/EPS).

### 4.2 Panel (b): grid resolution (new 100-drop run)

- **Data:** same 100 drops, UPA initialization, steered AN and default tolerance epsilon = 1e-4 as
  Sec. V.
  - Spacings lambda/(2k), k = 1, 2, 3, 4, 5, 8, 10, 16.
  - Variants: Algorithm 1, grid search only (Stage 2 off) and MM only (Stage 1 off; independent of
    \|G\|).
- **x-axis:** log scale [50, 3e4], ticks 10^2, 10^3, 10^4, label "Number of grid points in Stage 1".
  Use `|\mathcal G|` only if the LaTeX interpreter is used everywhere, to avoid mixed fonts.
- **y-axis:** about [19.6, 20.4] with 0.2 ticks; finalize from the 100-drop means. The text must
  quantify the small differences, because the axis is zoomed.
- **Curves:**
  - Algorithm 1: red solid with hollow up-triangles, 5.5 pt (same style as N = 8 in (a)).
  - Grid search only: magenta #B94D9D, dash-dot, hollow diamond. Use a diamond, not a square, so no
    marker shape has two meanings across the panels.
  - MM only: near-black dotted horizontal line without markers.
- **Annotation:** a thin gray vertical line at \|G\| = 1681 labeled "lambda/10".
- **Legend:** three rows on the right, above the MM-only line.
- **No dual y-axis** (run time stays in the text, if anywhere).

### 4.3 LaTeX layout and captions

```latex
\begin{figure*}[t]
\centering
\subfloat[Objective value versus the number of iterations]{\includegraphics[width=\columnwidth]{fig4a_convergence}\label{fig:conv_it}}\hfil
\subfloat[Converged objective value versus the number of grid points]{\includegraphics[width=\columnwidth]{fig4b_grid}\label{fig:conv_grid}}
\caption{Convergence of Algorithm~\ref{alg:ao} and impact of the grid resolution in Stage~1 for $\Ptot/\sigma^2=20$~dB.}
\label{fig:conv}
\end{figure*}
```

- Keep `\label{fig:conv}`, so the existing references stay valid. Refer to the panels as
  `Fig.~\ref{fig:conv}(a)/(b)`, as for Figs. 4 and 5.
- Keep the environment before the Fig. 4 `figure*` in the source.

### 4.4 Main text (draft; [x] = value from the final 100-drop run, recorded in verify_numbers)

**V-A (setup).**

- "For Algorithm~1, the grid spacing in Stage~1 is $\lambda/10$, i.e., $|\mathcal G|=1681$, ...".
- (D4) Add "$Q=41$".
- (D4) In IV-A after (39): "which is performed over a grid of $Q$ points in $[0,\Ptot]$ and refined
  around the best grid point, since $F^\star(q)$ may be multimodal".

**V-B (replaces the current convergence paragraph).**

> Fig.~3(a) shows the objective value of (P3) versus the number of iterations of Algorithm~1 for
> $\Ptot/\sigma^2=20$~dB. The objective value averaged over the AoD realizations increases
> monotonically and attains more than $90\%$ of its total increase in the first iteration for both
> $N=8$ and $N=12$, because the grid search in Stage~1 moves each MA directly to the best feasible
> grid point. With $\epsilon=10^{-4}$, Algorithm~1 terminates after about $10$ iterations on
> average, and a similar behavior is observed for $\Ptot/\sigma^2=10$~dB. The ``MM only'' curve,
> obtained by Algorithm~1 without the grid search, increases more slowly and remains lower, because
> the MM updates stop at a nearby local maximum.
>
> Fig.~3(b) shows the converged objective value versus the number of grid points $|\mathcal G|$ in
> Stage~1 for $N=8$, where the grid spacing decreases from $\lambda/2$ to $\lambda/32$. The objective
> value of Algorithm~1 changes by less than $[x]$~bps/Hz over this range, since the MM refinement in
> Stage~2 compensates for a coarse grid, whereas the grid search alone requires a finer grid to
> approach this value. In contrast, the MM-only variant is $[x]$~bps/Hz lower than Algorithm~1 with
> the spacing $\lambda/10$. Hence, the two stages are complementary: the grid search locates the
> region of a good local maximum, and the MM refinement adjusts the position within this region.
> Since the complexity of Stage~1 grows linearly with $|\mathcal G|$, the spacing $\lambda/10$
> achieves a near-saturated objective value at a moderate complexity.

**Optional (D5), after (a).** "Starting from two random feasible initializations, the converged
objective value differs from that of the UPA initialization by less than $0.01$~bps/Hz on average."
Traceable to `histRnd` in `fig4_convergence.mat`.

**Optional, in IV-B after the grid-spacing rule.** Add a pointer: "..., and its impact is examined in
Section~V-B."

**Existing numbers used above** (from `fig4_convergence.mat`; add to verify_numbers):

- First-iteration share of the total increase: 92.9 % (N = 8) and 94.4 % (N = 12) at 20 dB, and
  91.2 % and 93.8 % at 10 dB.
- Mean stop iteration with epsilon = 1e-4: 9.9 / 9.0 at 20 dB and 12.9 / 10.3 at 10 dB. "About 10"
  is accurate; the old "within about 15 iterations" is looser.

### 4.5 Code and records

- `functions/plot_fig4.m`: panel (a) as in 4.1, saved as `fig4a_convergence`.
- New `fig4b_grid.m` (driver; saves `results/fig4b_grid.mat`) and `functions/plot_fig4b.m`.
- Update `run_all.m` and `replot_all.m`.
- `verify_numbers.m`:
  - Rows for every number quoted in 4.4.
  - Monotone mean trajectory in (a).
  - Range of Algorithm 1 over \|G\|.
  - MM-only gap.
  - Grid-only gap at lambda/2.
- `readme.tex/.pdf`: figure map, new script, styles.
- `review/ISSUES.md` (I723, I724) and `review/CHANGELOG.md`.

### 4.6 Checks after implementation

- The build has 0 errors, 0 undefined references and no new overfull boxes.
- The page count is still 13.
- The float order is Fig. 3 before Fig. 4.
- Both panels are at the same scale as Figs. 4 and 5.
- verify_numbers passes.

## 5. Alternatives considered

- **Polish only.** Apply 4.1, keep a single-column figure and add one sentence on the grid
  insensitivity. This saves about 0.3 column, but the sentence still needs the (b) run for its
  numbers. It is weaker against "how was the grid chosen?".
- **(b) versus Q.** Flat for Q >= 11 and at negligible cost (Pilot B). No information.
- **Iterations versus \|G\|.** Flat (8 to 15). No information.
- **Run time per stage.** Machine- and implementation-dependent, and the complexity is already
  stated analytically.
- **Initialization CDF.** The averages coincide, so one sentence suffices.
- **Pareto plot (objective versus run time).** Informative but harder to read, and it depends on the
  machine.

## 6. Decisions needed

- **D1:** Redesign as `figure*` 1 x 2 (recommended), stacked single-column, or polish only.
- **D2:** (a) at 20 dB only (recommended), or keep both SNRs.
- **D3:** (b) at N = 8, 20 dB (recommended). Optionally quote the N = 12 or 10 dB ranges in the text
  (extra runs of about 20 min each).
- **D4:** State Q = 41 and the refinement in IV-A/V-A (recommended, text fidelity; finding F1).
- **D5:** Add the optional sentence on random initialization.

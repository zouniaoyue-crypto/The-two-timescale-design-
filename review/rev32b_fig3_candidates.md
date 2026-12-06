# Fig. 3: reviewer analysis of the open questions and candidate plots (rev-32b; analysis only)

**Confirmed by the author:** D1 (`figure*` 1 x 2), D2 ((a) at 20 dB only) and D3 ((b) at 20 dB).

**What this file covers:** the questions on (a) symmetry and on the content of (b). No manuscript,
figure or repository code was changed.

**Data sources** (100 drops, the same AoD drops 1-100 as all figures of Sec. V):

- `results/fig4_convergence.mat` (existing).
- New scratch runs that call the repository functions read-only:
  - `review/rev32_fig3/e1_mm12.mat`: MM only, N = 12, 50 iterations.
  - `review/rev32_fig3/e2_n8_[ab].mat` and `e2_n12_[ab].mat`: grid sweep for Algorithm 1, grid search
    only and MM only, N = 8 and 12.
- The scratch setup reproduces the stored MM-only trajectories of `fig4_convergence.mat` to 1e-14.
- All runs are deterministic for a given drop, so the final repository scripts will reproduce these
  numbers exactly.

**Candidate sheets** in `review/rev32_fig3/`:

- `sheet_a_options.png`: (a-i) and (a-ii).
- `sheet_b_options.png`: (b1) to (b6).
- `sheet_recommended_pair.png`: (a-ii) with (b3), at `figure*` width.

## 0. Recommendations in brief

- **Q1. Add `MM only, N = 12` to Fig. 3(a): yes.**
- **Q2. Fig. 3(b).**
  - Plot Algorithm 1 only, for N = 8 and N = 12, versus the number of grid points.
  - Extend the range down to the 3 x 3 grid (spacing 2 lambda), so that the rise and the saturation
    knee become visible (candidate **b3**).
  - Do not plot grid search only or MM only in (b).
- **Your N = 8 / N = 12 idea is better than the previous plan.**
  - As stated (lambda/2 to lambda/32), however, it shows two flat lines (b2).
  - Adding coarse grids turns it into an informative figure that validates the text's own lambda/2
    argument.
- **The "drops" were mostly an artifact of the 20-drop pilot and the zoomed axis.**
  - With 100 drops no decrease is statistically significant.
  - On the b3 scale nothing is visible.

## 1. Q1: should (a) include `MM only, N = 12`?

**Recommendation:** yes, as a 2 x 2 factorial design: {Algorithm 1, MM only} x {N = 8, N = 12}.

**Encoding:**

- Color identifies N (red for 8, navy for 12).
- Line and marker identify the method: Algorithm 1 is solid with hollow up-triangles, MM only is
  dotted with hollow circles.
- (b) uses the same encoding.

| 20 dB, mean of 100 drops | iteration 0 | 1 | 20 | gap to Algorithm 1 at 20 |
|---|---|---|---|---|
| Algorithm 1, N = 8 | 16.31 | 20.07 | 20.34 | - |
| MM only, N = 8 | 16.31 | 18.42 | 19.50 | 0.84 |
| Algorithm 1, N = 12 | 19.69 | 22.74 | 22.92 | - |
| MM only, N = 12 (new) | 19.69 | 21.28 | 22.34 | 0.58 |

Reasons:

- **Completeness.** Without the fourth curve, a reader asks why MM only is shown for one array size
  only. With it, the benefit of Stage 1 is shown for both sizes. The gap shrinks from 0.84 to 0.58
  bps/Hz at iteration 20, which is itself informative.
- **Readability.** The four curves occupy four separate bands (about 19.5, 20.3, 22.3 and 22.9
  bps/Hz). They touch only at iteration 0, where each pair shares its UPA starting point. This also
  fills the band between 20.3 and 22.9 that was empty in the 3-curve version. Both versions are in
  `sheet_a_options.png`.
- **Speed of MM only.** MM only, N = 12, attains 55 % of its 50-iteration increase in the first
  iteration, against 94 % for Algorithm 1. This supports the existing explanation (the MM updates
  stop near a local maximum).
- **Cost.** About 5 min of computation; `fig4_convergence.m` currently runs MM only for N = 8 only.

## 2. Q2: content of Fig. 3(b)

### 2.1 Why did the curves decline? Is it the number of trials?

The objective of (P3) is deterministic for a given drop. The only randomness is the set of AoD
drops; there are no Monte Carlo channel samples in (P3). All spacings use the same drops, so the
differences between spacings are paired.

**Findings with 100 drops:**

| Transition (N = 8) | Algorithm 1: mean change (t) | Grid search only: mean change (t) |
|---|---|---|
| 2 lambda -> lambda -> lambda/2 | +0.253 (9.8), +0.119 (6.1) | +0.637 (11.6), +0.404 (9.6) |
| lambda/2 -> lambda/4 -> lambda/8 | +0.028 (2.3), +0.018 (2.1) | +0.033 (2.9), +0.034 (3.6) |
| lambda/8 -> lambda/10 -> lambda/16 -> lambda/32 | -0.001 (-0.1), -0.004 (-0.8), -0.002 (-0.7) | +0.008, +0.011, +0.015 |

- **N = 12** looks the same:
  - Algorithm 1 never decreases in the mean (all changes from +0.000 to +0.005 after lambda/4).
  - Grid search only has two insignificant negative steps (t = -1.2 and -0.3).
- **The pilot's dips were sampling noise.** The pilot used only the first 20 drops. Their means are
  0.06 to 0.09 bps/Hz below the 100-drop means at fine grids; for example, N = 8 at lambda/10 gives
  20.249 instead of 20.325. Its dips of 0.01 to 0.025 bps/Hz were of the order of the standard error.
  The 0.8-bps/Hz axis of the mock-up magnified them.
- **The per-drop non-monotonicity is genuine but averages out.** For Algorithm 1, 41 to 50 % of the
  drops decrease slightly at each transition from lambda/4 onward (23 to 52 % for grid search only).
  There are two reasons:
  - The element-wise AO is path dependent: a finer grid changes the first moves and hence the local
    maximum reached.
  - The lambda/10 and lambda/20 grids are not refinements of the lambda/8 and lambda/16 grids.
- **Conclusion:** mainly the small sample and the zoom. With the paper's standard 100 drops, (b) has
  no significant decrease. On the b3 scale (19 to 23 bps/Hz), the remaining variations below 0.01
  bps/Hz are invisible. A zoomed panel such as b6 still shows a 0.007 bps/Hz sag at fine grids, which
  is a further reason to prefer b3.

### 2.2 Grid search only: is the reviewer risk real?

Yes. The data confirm the concern.

| Gap Algorithm 1 - grid search only (bps/Hz) | 2 lambda | lambda | lambda/2 | lambda/10 | lambda/32 |
|---|---|---|---|---|---|
| N = 8 | 0.73 | 0.35 | 0.065 | 0.035 | 0.003 |
| N = 12 | 0.90 | 0.38 | 0.004 | 0.026 | 0.005 |

- **In the practical regime (spacing lambda/2 or finer),** Stage 2 adds at most 0.07 bps/Hz, i.e.
  0.3 %. For N = 12, the two curves already coincide at lambda/2 (b4).
- **Stage 2 matters only for grids coarser than lambda/2.** A reviewer reading b4 would likely ask
  "why not a fine grid alone?". The answer has to rely on robustness and continuous refinement rather
  than on gain, and the run-time comparison in Octave is ambiguous: grid only at lambda/8 takes
  0.17 s, against 0.64 s for Algorithm 1 at lambda/2, for the same objective value.
- **Recommendation: do not plot it.** The purpose of (b) is the sensitivity to the grid resolution.
  The Stage-2 ablation is not needed for that purpose, and the paper claims no gain from Stage 2: it
  "refines" the position. Keep the data (`e2_*.mat`) for the response letter in case a reviewer asks.
  The honest answer would be: "Stage 2 makes the design robust to coarse grids (+0.35 to 0.90 bps/Hz
  for spacings of lambda to 2 lambda) and returns continuous positions; at lambda/10 its gain is
  0.03 bps/Hz."

### 2.3 MM only in (b): agreed, remove it

MM only does not depend on the grid, and (a) already shows it for both N. One detail favors removing
it too: with the degenerate 4-corner grid (spacing 4 lambda), Algorithm 1 is 0.02 to 0.06 bps/Hz
*below* MM only, because path dependence pulls MAs to the corners. This needs an explanation if both
are plotted, which is one more reason to start (b) at the 3 x 3 grid (spacing 2 lambda), where
Algorithm 1 is above MM only for both N.

### 2.4 Your idea (Algorithm 1 for N = 8 and N = 12) versus the alternatives

| Candidate | Content | Assessment |
|---|---|---|
| b1 | previous plan, N = 8: Algorithm 1, grid only, MM-only line | not recommended (2.2, 2.3) |
| b2 | your idea, lambda/2 to lambda/32 | two flat lines; shows insensitivity but not where performance degrades; no knee |
| **b3** | **your idea, extended to 2 lambda (3 x 3 grid) to lambda/32** | **recommended**: see below |
| b4 | b3 + grid search only | not recommended (2.2) |
| b5 | b3 normalized to lambda/32 (%) | clearest shape, but a derived unit and no link to (a) |
| b6 | N = 8 only, zoomed (D3 as originally confirmed) | reference-like shape, single curve, shows the 0.007 sag |

Why b3:

- **It has the shape of the reference figure.** Performance rises with the grid size and saturates.
  - It reaches 61 % / 58 % of the rise (N = 8 / 12) at spacing lambda, 89 % / 93 % at lambda/2,
    96 % / 99 % at lambda/4, and 100 % at lambda/8.
  - The x-axis runs from 10^1 to 10^4, as in the reference.
- **It validates the paper's own rule in IV-B.** That rule says the phases vary with periods no
  shorter than lambda/2, so the spacing is a fraction of lambda/2. The knee lies at lambda/2 to
  lambda/4, and a spacing of lambda/4 samples each period at least twice. For spacings of lambda/4
  or finer, the objective value changes by less than 0.02 bps/Hz (N = 8: 20.308 to 20.326;
  N = 12: 22.904 to 22.914).
- **Its plateau values match (a).** 20.33 and 22.91 in (b) versus 20.34 and 22.92 after 20 iterations
  in (a). Each panel corroborates the other.
- **It justifies lambda/10 on complexity as well.** Coarse grids need more AO iterations: 12.9 and
  21.6 at 2 lambda, against 9.9 and 9.0 at lambda/10. The Octave run time of Algorithm 1 is smallest
  for spacings between lambda/2 and lambda/10 (0.64 to 0.66 s for N = 8, 0.67 to 0.73 s for N = 12)
  and grows at both ends. lambda/10 is therefore saturated in performance and near the fastest
  setting.
- **It avoids the ablation risk of 2.2.**

Cost: the rise looks modest on an absolute axis (0.42 and 0.32 bps/Hz on a 4-bps/Hz axis). b5 shows
the shape more strongly. I recommend absolute values for consistency with (a) and with Figs. 4-9, and
keep b5 as your alternative.

## 3. Updated specification (replaces 4.1-4.4 of `rev32_fig3_plan.md` where different)

### Panel (a)

- **Curves:**
  - Algorithm 1, N = 8: red #ED1C24, solid, hollow up-triangle.
  - Algorithm 1, N = 12: navy #2151A3, solid, hollow up-triangle.
  - MM only, N = 8: red, dotted, hollow circle.
  - MM only, N = 12: navy, dotted, hollow circle.
  - Line width 1.2 pt; markers 4 pt at every iteration 0-20.
- **Axes:** x 0-20 (ticks 0:5:20), y 16-24 (ticks 16:2:24).
- **Legend:** four rows, lower right.
- **Data:** `fig4_convergence.mat` plus the new N = 12 MM-only trajectories (`fig4_convergence.m`:
  run the MM-only branch for both N).

### Panel (b)

- **Curves:** Algorithm 1, N = 8 and N = 12, same styles as in (a).
- **Spacings:** 2, 1, 1/2, 1/4, 1/8, 1/10, 1/16 and 1/32 lambda, i.e. |G| = 9, 25, 81, 289, 1089,
  1681, 4225 and 16641.
- **Run settings:** default tolerance, UPA initialization, drops 1-100.
- **Axes:**
  - x: log, [6, 3e4], ticks 10^1 to 10^4, label "Number of grid points in Stage 1".
  - y: 19-23, ticks of 1.
- **Annotation:** thin gray vertical lines at lambda/2 (81) and lambda/10 (1681), labeled in the empty
  middle band.
- **Legend:** two rows, placed above the N = 8 curve.

### Run time for the repository scripts

These timings were measured in Octave with 4-5 concurrent jobs, so a single run is likely faster.

- (b): about 6.3 s per drop for N = 8 and 8.2 s for N = 12, i.e. about 25 min on one core for
  100 drops.
- (a): MM only for N = 12 takes about 5.5 min.

### Caption

> Convergence of Algorithm~1 and impact of the grid resolution in Stage~1 for
> $\Ptot/\sigma^2=20$~dB.

- (a) Objective value versus the number of iterations.
- (b) Converged objective value versus the number of grid points.

### Draft V-B text

Numbers are from the runs above and become `verify_numbers` rows on implementation.

> Fig.~3(a) shows the objective value of (P3) versus the number of iterations of Algorithm~1 for
> $\Ptot/\sigma^2=20$~dB. For both $N=8$ and $N=12$, the objective value averaged over the AoD
> realizations increases monotonically and attains more than $90\%$ of its total increase in the
> first iteration, because the grid search in Stage~1 moves each MA directly to the best feasible
> grid point. With $\epsilon=10^{-4}$, Algorithm~1 terminates after about $10$ iterations on average.
> In contrast, the MM-only variant, obtained by Algorithm~1 without the grid search, increases more
> slowly and remains $0.84$ and $0.58$~bps/Hz lower after $20$ iterations for $N=8$ and $N=12$,
> respectively, because the MM updates stop at a nearby local maximum.
>
> Fig.~3(b) shows the converged objective value versus the number of grid points $|\mathcal G|$ in
> Stage~1, where the grid spacing decreases from $2\lambda$ to $\lambda/32$. The objective value
> increases with $|\mathcal G|$ and saturates once the spacing is at most $\lambda/4$, which samples
> each period of the phases in~\eqref{eq:corrLU} and~\eqref{eq:corrEve} at least twice. For spacings
> between $\lambda/4$ and $\lambda/32$, the objective value changes by less than $0.02$~bps/Hz for
> both $N=8$ and $N=12$. Since a coarser grid also requires more AO iterations, e.g., about $13$ and
> $22$ for the spacing $2\lambda$, the spacing $\lambda/10$ adopted in this section attains the
> saturated objective value at a moderate complexity.

Optional pointer in IV-B after the spacing rule: "..., which is verified in Section~V-B".

## 4. Decisions needed

- **D6:** Add `MM only, N = 12` to (a). Recommended.
- **D7:** Content of (b). Recommended: b3. Alternatives: b5 (normalized), b6 (N = 8 only), b2.
  Not recommended: b1, b4.
- **D8:** Lower end of (b). Recommended: 2 lambda (3 x 3 grid). Including 4 lambda (the four corners)
  would need the path-dependence explanation of 2.3.
- **D9:** The sentence on AO iterations and complexity at coarse grids. Optional, included in the
  draft above.
- **Still open from rev-32a:** D4 (state Q = 41 and the refinement of the q search) and D5
  (initialization sentence).

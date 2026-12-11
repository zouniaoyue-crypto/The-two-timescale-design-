# Simulation figures: grid default, MM-only display, Fig. 3 legibility, aspect ratios (rev-34a)

**Scope:** analysis and plan only. `main.tex`, the figures and the code are unchanged, and no simulation was re-run.

**Evidence used:**
- stored results: `fig4_convergence.mat`, `fig4a_mm_only.mat`, `fig4b_grid_N8/N12.mat`, `extra_num_antennas.mat`, and the figure PNGs;
- scratch trial builds of `main.tex` with alternative layouts;
- previews in `review/rev34a_previews/`.

## 0. Recommendations at a glance

| # | Question | Recommendation | Alternative |
|---|---|---|---|
| D1 | Default grid of Stage 1: switch to 289 points? | **Keep the spacing λ/10 (\|G\| = 1681).** Add one guideline sentence to the Fig. 3(b) paragraph. | Spacing λ/4 for all simulations (full re-run; not recommended) |
| D2 | Show more iterations for "MM only"? | **Keep 0–20 iterations.** Add one sentence linking Fig. 3(a) to the MM-only reference lines of Fig. 3(b). | 0–50 iterations, markers every 5 (preview available) |
| D3 | Fig. 3 fonts and legends too small | **Make Fig. 3 a two-column figure (figure\*) with two full-size panels, like Figs. 4 and 5.** Text 9 pt, legends 8 pt, per-panel legends, full name "Algorithm 1". | B: panels stacked in one column. C: compact side-by-side panels with a shared top legend and "Alg. 1" (7 pt). |
| D4 | Aspect ratio of all simulation figures | **Compliant as is.** For a less elongated look, set every panel to 3.5 × 2.75 in (one style parameter, replot only). | Keep 3.5 × 2.6 in |
| D5 | Fig. 4(b) candidate (I734) | Still open. It is compatible with D3 and D4. | — |

Trial builds of `main.tex` (copies in the scratchpad):
- **Current layout:** 13 pages, 0 errors, 0 overfull boxes.
- **D3-A:** 13 pages, 0 errors, 0 overfull boxes.
- **D3-A with D4 (all panels 2.75 in tall):** 13 pages, 0 errors, 0 overfull boxes.
- **D3-B:** 13 pages, 0 errors, 0 overfull boxes.

## 1. Default number of grid points (question I.1)

**What \|G\| is.** \|G\| is the number of candidate antenna positions in the two-dimensional grid search of Stage 1. With spacing λ/10 and A = 4λ, \|G\| = 41 × 41 = 1681. It is not part of the one-dimensional search over the AN power, whose size is I_q.

**Evidence** (20 dB, 100 drops, stored results):

| Quantity | \|G\| = 289 (λ/4) | \|G\| = 1681 (λ/10) |
|---|---|---|
| Mean objective of (P3), N = 8 / 12 (bps/Hz) | 20.308 / 22.904 | 20.325 / 22.908 |
| Mean AO iterations, N = 8 / 12 | 10.6 / 9.7 | 9.9 / 9.0 |
| Mean run time of Algorithm 1, N = 8 / 12 (s, this machine) | 0.561 / 0.631 | 0.558 / 0.631 |
| Per-drop F(1681) − F(289), N = 8 | mean +0.017; range −0.45 to +0.25; > 0.1 in 15% of drops | |
| Stage-1 operations per MA and AO iteration | ∝ 289 | ∝ 1681 (factor 5.8) |

**Assessment**

- **Complexity gain is real on paper, not in practice.**
  - Stage 1 shrinks by a factor of 5.8, but Stage 2 and the power allocation are unchanged.
  - The coarser grid needs slightly more AO iterations (10.6 vs 9.9 for N = 8).
  - In this implementation, the measured run time is the same (0.56 s), because the grid evaluation is vectorized and the MM loop dominates.
  - The complexity order O(I_AO(N(\|G\|(M²+N) + I_MM I_δ N³) + I_q I_b M)) keeps its form, so a reviewer's complexity concern is not resolved by the switch.
- **289 sits exactly at the knee.**
  - λ/4 gives two samples per shortest phase period (Sec. IV-B). On average it reaches the saturated value, but per drop it loses up to 0.25 bps/Hz.
  - The other figures use other settings: Fig. 7 has A = 1.5λ to 6λ, so λ/4 gives 49 to 625 points instead of 256 to 3721. Fig. 8 has N up to 16, and Fig. 9 has κe down to −10 dB. The margin of λ/10 protects all of them.
  - The default is a spacing, not a point count. "289" is only the value for A = 4λ.
- **Switching is costly and risky.**
  - Every design-based result (Figs. 3(a), 4–9 and about 90 numbers of Sec. V) would have to be re-simulated. The readme estimates about 4–5 h with four parallel Octave sessions.
  - Borderline statements may flip. For example, at N = 10 the rate-oriented MA and the MA with isotropic AN differ by only 0.065 bps/Hz (21.40 vs 21.46), and the text claims the crossover is at N ≥ 12.

**Verdict:** keep λ/10 (\|G\| = 1681).

**Text, non-defensive, recommended (T1).** The rev-33 paragraph already says "For \|G\| ≥ 289, the objective value varies by less than 0.02 bps/Hz for both N = 8 and N = 12, while the complexity of Stage 1 increases linearly with \|G\|." Close it with a practical guideline instead of a justification:

> Hence, the default grid with \|G\| = 1681 operates in the saturated regime, whereas a grid with \|G\| = 289 already reaches this regime and reduces the complexity of Stage 1 by a factor of about six.

Optional addition (T2). It is machine-dependent, so state the platform if used:

> In our implementation, the run time of Algorithm 1 is nearly the same for both grids, since Stage 2 dominates.

`verify_numbers.m` would add a check that 1681/289 = 5.8, and the run times if T2 is used.

## 2. Convergence display of "MM only" (question I.2)

**Evidence** (mean over 100 drops, 20 dB):

| Iteration | 20 | 30 | 40 | 50 |
|---|---|---|---|---|
| Gap Algorithm 1 − MM only, N = 8 (bps/Hz) | 0.84 | 0.71 | 0.62 | 0.56 |
| Gap, N = 12 | 0.58 | 0.46 | 0.38 | 0.33 |
| Share of the 50-iteration MM-only increase reached, N = 8 | 91% | 96% | 98% | 100% |

- **Still rising at 50 iterations.** The MM-only curve for N = 8 rises by 0.30 bps/Hz between iterations 20 and 50, and by 0.06 bps/Hz between 40 and 50.
- **Slow termination.** With ε = 10⁻⁴, MM only stops after 33.1 (N = 8) and 31.9 (N = 12) AO iterations on average, and at least 10% of the drops reach the cap of 50 iterations.
- **Converged reference already shown.** The MM-only lines in Fig. 3(b) are the values at termination under the same stopping rule as Algorithm 1: 19.77 and 22.54 bps/Hz. They lie 0.56 and 0.37 bps/Hz below Algorithm 1 with \|G\| = 1681.

**Assessment**

- A longer axis does not show a converged MM-only curve: in the 40- and 50-iteration previews it is still visibly rising.
- It also compresses the one-iteration jump of Algorithm 1, the main message of Fig. 3(a), by a factor of 2.5.
- It may invite a request for even longer MM-only runs, which would need new simulations.

**Verdict:** keep 0–20 iterations and make the link to Fig. 3(b) explicit. Proposed sentence for the Fig. 3(a) paragraph (numbers from `fig4b_grid_N*.mat`, to be added to `verify_numbers.m`):

> Even at termination, which requires more than 30 iterations on average, the "MM only" variant remains 0.56 and 0.37 bps/Hz below Algorithm 1 for N = 8 and N = 12, as shown by its reference lines in Fig. 3(b).

**Alternative, if Fig. 3(a) should be self-contained:**
- x-axis 0–50 with ticks every 10;
- Algorithm 1 markers every 5 iterations;
- MM only as plain dashed lines;
- data already stored, replot only.

See `review/rev34a_previews/fig3a_iterations_40_50_preview.png`.

## 3. Fig. 3: aspect ratio and legibility (question II)

**Step 1, aspect ratio.**
- Each panel is drawn at 3.5 × 2.6 in, an aspect of 1.35 with a plot area of 2.90 × 2.08 in (1.39). This matches every other simulation figure and the usual range in IEEE journals, so the aspect ratio is not the problem.
- The problem is the scale. Both panels are inserted at 0.49 × \columnwidth, so tick and axis labels print at about 4.4 pt and legends at about 3.9 pt.
- IEEE guidance targets about 8–10 pt at final size, and every other figure in the paper uses 9 pt.

See `review/rev34a_previews/fig3_print_size_comparison.png` (same scale).

**Step 2, options**

| Option | Layout | Text at print | Consistency | Trial build | Remarks |
|---|---|---|---|---|---|
| **A (recommended)** | figure\*, two full-size panels side by side | 9 pt, legends 8 pt | Identical to Figs. 4 and 5 | 13 pages. Fig. 3 at the top of p. 10 with Fig. 4. | Smallest change: two widths and the environment name. Its discussion stays on p. 9, one page earlier, which is normal for IEEE floats. |
| B | One column, (a) stacked over (b) | 9 pt | Same panel style; new arrangement | 13 pages. Fig. 3 stays on p. 9 next to its text; Fig. 9 moves to p. 12. | Tall figure, about 60% of a column. |
| C | One column, compact side-by-side panels drawn at final size, shared 2 × 2 top legend, "Alg. 1" | about 7 pt | Only figure with a detached legend and smaller text | not built | Smallest footprint. Revives the rev-32c compact preset and legend strip (commit f8381ac). |
| D (current) | One column, full-size panels scaled to 0.49 | 4.4 pt / 3.9 pt | — | 13 pages | Reject: illegible in print. |

**The two suggested ideas**
- **Shared 2 × 2 legend at the top.**
  - It is common and visually clean when several panels share the same series, especially in figure\* with three or four panels.
  - Here, Figs. 4 and 5 use one legend inside each panel. A detached legend only for Fig. 3 would break that consistency.
  - In options A and B, the in-axes legends fit at full size. The idea is worth it only in option C, where in-axes legends cannot fit.
- **"Alg. 1".**
  - The abbreviation is acceptable when space is tight, but the text, the captions and the algorithm environment use "Algorithm 1".
  - In options A and B the full name fits, so no abbreviation is needed.

**Recommendation:** option A. The layout preview is `review/rev34a_previews/layout_A_figurestar_pages9-10.png`. Option B is a valid alternative if you prefer the figure on the same page as its text (`layout_B_stacked_page9.png`).

## 4. Aspect ratio of all simulation figures (question III)

| Figure | Panel size (in) | Aspect | Plot area (in), aspect | Text | Verdict |
|---|---|---|---|---|---|
| Fig. 3(a)(b) | 3.5 × 2.6, scaled to 0.49 | 1.35 | 2.90 × 2.08, 1.39 | 4.4 pt | Rescale (Sec. 3) |
| Fig. 4(a)(b), Fig. 5(a)(b), figure\* | 3.5 × 2.6 each | 1.35 | 2.90 × 2.08, 1.39 | 9 pt | Compliant |
| Figs. 6–9, one column | 3.5 × 2.6 | 1.35 | 2.90 × 2.08, 1.39 | 9 pt | Compliant |
| Figs. 1–2 (TikZ schematics) | about 8.3 × 4.6 cm and 8.6 × 3.7 cm | about 1.8 and 2.3 | — | 8 pt | Wide by design; normal for system and protocol diagrams |

**Context**
- IEEE prescribes widths (3.5 in for one column, 7.16 in for two), resolution and text size, but no aspect ratio.
- In practice, MATLAB's default figure (4:3) gives a plot area of about 1.27, and some authors use the golden ratio (1.62).
- Our panels have the 4:3-like outer shape, but the tight top and right margins make the plot area about 9% wider (1.39) than the MATLAB-default look. This explains the "slightly elongated" impression; it is not non-compliant.

**Unified adjustment (optional, recommended if the elongation bothers you):**
- Set `s.height = 2.75` in `fig_style.m`. This gives a panel aspect of 1.27 and a plot area of 2.90 × 2.23 in (1.30), the common 4:3 look.
- Benefits: more vertical resolution where curves are close (Fig. 5(a), Figs. 8 and 9).
- Cost: replot only; legend placements must be re-checked at the new height.
- Page budget: a trial build with figure\* for Fig. 3 and all panels at 2.75 in stays at 13 pages.

## 5. Implementation plan (after your decisions; replot only, no simulation)

1. **D3-A:**
   - In `main.tex`, change the Fig. 3 environment to `figure*` and both widths to `\columnwidth`. Subcaptions and labels are unchanged.
   - Check float placement. If needed, move the environment earlier in the source so that Fig. 3 precedes Fig. 4.
2. **D4 (if adopted):**
   - Set `fig_style.m`: `s.height = 2.75`.
   - Run `replot_all` and `fig4_redesign_replot`.
   - Inspect every panel at print size for legend collisions: `plot_fig4b` legend offset, `plot_fig3` (b) offset, Fig. 6 legend, Fig. 5(b) legend against the FPA curve.
   - Redraw the Fig. 4(b) candidate (I734) at the same height.
3. **D1 and D2 text:**
   - Add the T1 guideline sentence (and T2 if wanted) and the termination sentence of Sec. 2.
   - Add the new numbers to `verify_numbers.m`: gap at termination 0.56/0.37, "more than 30 iterations", ratio 5.8.
4. **Build and records:**
   - Build: 0 errors, 0 undefined references, 0 overfull boxes, at most 13 pages.
   - Red-marked PDF of the round.
   - ISSUES and CHANGELOG entries; readme notes for the new figure height and layout.

Effort: about 1–2 hours of edits and checks; compute limited to replotting.

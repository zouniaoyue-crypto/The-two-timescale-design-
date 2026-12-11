# rev-35a — Figure style plan (Fig. 3 layout, line/marker/color scheme, Fig. 5(b), Fig. 6 star, MATLAB code)

Scope of this round, as requested:
- the overall plan (this file);
- previews of the single-column Fig. 3 (item 1);
- previews of the candidate schemes on one representative figure, Fig. 6, including the star options (items 2 and 4);
- the MATLAB code fixes (item 5).

The redesigned scheme, Fig. 3 layout and Fig. 5(b) change are applied to the paper only after the decisions in Sec. 7. `main.tex` is unchanged. No simulation was re-run.

All previews are in `review/rev35a_previews/`. Every panel is drawn at its print size, 3.5 in wide at 600 dpi.

## 0. Summary

| Item | Recommendation | Alternatives (previewed) | Status |
|---|---|---|---|
| 1. Fig. 3 in one column at original size | **A: panels (a) and (b) stacked, each 3.5 × 2.75 in with its own legend** | B: stacked, one shared 2 × 2 legend above (a) | decision E1 |
| 2. Line/marker/color scheme | **C2: all solid lines, shape-coded, red/teal/navy/black, filled markers only for the proposed design** | C1 refined current; C3 proposed solid with dashed benchmarks (Okabe–Ito); C4 red accent with black benchmarks | decision E2 |
| 3. Fig. 5(b) high-SNR line | **Remove (adopted).** Legend 4 rows, y-axis 0–0.6, and keep the sentence on (34) with its value | delete the sentence | decision E4 (text) |
| 4. Fig. 6 star | **S2: filled star in the curve color with a thin white edge; no curve marker under a star** | S1 current (black edge); S3 hollow; S4 S2 plus a drop line to the x-axis | decision E3 |
| 5. MATLAB code | **Fixed in this round.** Pure black axes and text; resizable, editable and exportable windows; exact-size export | — | done |

## 1. Fig. 3 in a single column at original size

> **Superseded by rev-35b.** The author clarified that Fig. 3 keeps its original layout, with two panels side by side in one column, and that only the defect is to be corrected. The corrected figure (panels drawn at their final size, 8-pt text, shared legend strip; variants V1 and V2) is in `review/rev35b_fig3_column/`. The stacked options A and B below are no longer proposed.

**Constraint.**
- An IEEE column is 3.5 in wide, which is exactly the width of one panel.
- At original size (100%, 9-pt text, 8-pt legends), the two panels can only be stacked. Side by side, they would need 7 in.
- The rev-32/33 side-by-side layout printed the text at about 4.4 pt.

**Options, built as trial pages of the full paper.** Both builds have 13 pages, 0 errors, 0 undefined references and 0 overfull boxes. In both, Fig. 3 lands at the top of p. 9, beside its Sec. V-B text. Figs. 4 and 5 move to p. 10, Figs. 6–8 to p. 11 and Fig. 9 to p. 12.

| | A: stacked, own legends | B: stacked, shared legend |
|---|---|---|
| Panels | (a) and (b) exactly as now (3.5 × 2.75 in) | (a) 3.5 × 3.13 in (same plot area plus a 2 × 2 legend above it); (b) 3.5 × 2.75 in without legend |
| Height in the column | about 6.3 in with subcaptions and caption | about 0.4 in more |
| Consistency | same convention as Figs. 4–9 (legend inside the axes) | the only figure with a legend outside the axes |
| Reading | each subfigure is self-contained | (b) relies on the legend of (a) |
| Clutter | two identical legends, each in an empty region: (a) lower right, (b) between the N = 8 and N = 12 curves | one legend; (b) has an uncluttered plot area |

**Recommendation: A.**
- It keeps the panel convention of the whole paper and needs less column height.
- Each legend sits in space the curves do not use. In (b), the band between the two curve groups exists anyway.
- B is the better choice only if you prefer a single legend over consistency.

**LaTeX change for A** (applied after E1): `figure*` becomes `figure`, with the two `\subfloat`s separated by `\\` and both at `width=\columnwidth`. Captions and labels are unchanged. No plotting change is needed for A.

**Previews:**
- `fig3_single_column_options_print.png`: both options at print size, 200 dpi.
- `fig3_single_column_options_pages.png`: trial page 9 of each option.
- `fig3_optionB_panel_a_shared_legend.png` and `fig3_optionB_panel_b_no_legend.png`: the panels of B.

The previews use the current colors with black axes. The final colors follow E2 (Sec. 2.4).

## 2. Line style, marker and color scheme

### 2.1 Diagnosis of the current scheme

| Issue | Evidence | Effect |
|---|---|---|
| Four line patterns (solid, dash-dot, dashed, dotted), each with hollow markers | hollow 5.5-pt markers on 1.0-pt patterned lines | markers break the dash patterns; the dotted FPA reads as a string of beads; the figures look busy |
| Weak emphasis on the proposed design | 1.3 pt vs 1.0 pt; same hollow-marker style as the benchmarks | the proposed curve does not stand out |
| Red and magenta are both warm and equally light | #ED1C24 L* = 51, #B94D9D L* = 50 | identical gray in grayscale print; under protanopia their color difference drops to ΔE = 0.076 (OKLab) |
| Very saturated pure red #ED1C24 | close to a screen primary | looks harsh next to the muted navy and near-black |
| Gray axes next to black legend text | axes color #4C4D4E | fixed in this round (Sec. 5) |

### 2.2 Candidates (all previewed on Fig. 6)

Fig. 6 is the representative figure because:
- it contains all four schemes, with a separated pair and an overlapping pair (MA with isotropic AN vs rate-oriented MA for q/P_tot ≥ 0.4);
- it contains the star of item 4.

All candidates share the following:
- line widths of 1.2 pt for the benchmarks and 1.6 pt for the proposed design (was 1.0 and 1.3);
- markers of 6 pt, with the marker edge as thick as the line;
- the marker shapes of the paper (proposed ▲, MA with isotropic AN □, rate-oriented MA ▽, FPA ○);
- filled markers for the proposed design only;
- stars of type S2.

| | Proposed | MA with isotropic AN | Rate-oriented MA | FPA | Min. color difference ΔE (OKLab): normal / deutan / protan / tritan | Lightness L* |
|---|---|---|---|---|---|---|
| Current | #ED1C24 solid ▲ hollow | #B94D9D dash-dot □ | #2151A3 dashed ▽ | #231F20 dotted ○ | 0.176 / 0.175 / 0.076 / 0.133 | 51 / 50 / 36 / 12 |
| C1 refined current | same colors and line patterns, filled ▲ | dash-dot | dashed | dotted | as current | as current |
| **C2 all solid, shape-coded** | **#D62728 solid, filled ▲** | **#27A69A (teal) solid □** | **#1D4A8C (navy) solid ▽** | **#000000 solid ○** | **0.276 / 0.145 / 0.181 / 0.244** | **47 / 62 / 32 / 0** |
| C3 proposed solid, benchmarks dashed (Okabe–Ito) | #D55E00 (vermillion) solid, filled ▲ | #CC79A7 dashed □ | #0072B2 dashed ▽ | #000000 dashed ○ | 0.164 / 0.158 / 0.096 / 0.107 | 54 / 61 / 46 / 0 |
| C4 red accent, black benchmarks | #D62728 solid, filled ▲ | black dash-dot □ | black dashed ▽ | black dotted ○ | colors not distinct (by line pattern only) | 47 / 0 / 0 / 0 |

The ΔE values are minima over all pairs; deutan/protan/tritan use Machado et al. (2009) at full severity. L* is CIE lightness, which decides how a curve looks in grayscale.

**Previews:**
- `fig6_style_candidates_color.png`: current scheme and C1–C4.
- `fig6_style_candidates_gray.png`: the same in grayscale.
- `fig6_C1_…png` to `fig6_C4_…png`: each candidate at full size.

### 2.3 Assessment and recommendation

- **C1** keeps the identity of the paper and fixes the emphasis. The busy dash patterns and the red/magenta lightness clash remain.
- **C2** looks the cleanest of the four:
  - Solid lines with distinct marker shapes are the most common style in IEEE TWC/TCOM/JSAC figures, and no dash pattern is broken by markers.
  - The filled red triangles and the thicker line make the proposed design the first thing the eye finds.
  - The teal and navy shades were chosen so that the four curves also differ in lightness (47 / 62 / 32 / 0, at least 15 apart). The figures therefore stay readable in grayscale through lightness and marker shape, without dash patterns.
  - It has the largest color differences of all candidates under normal vision and every color-vision deficiency (worst case ΔE = 0.145, vs 0.076 now).
- **C3** is fully colorblind-safe, but:
  - the light pink (#CC79A7) and the orange-red proposed design look washed out in print;
  - all benchmarks dashed brings back the broken-dash look.
- **C4** is the most print-friendly and emphasizes the proposed design strongly, but its three black benchmarks are hard to tell apart where they overlap (Fig. 6 for q/P_tot ≥ 0.4, Fig. 5(a) above 20 dB). Their stars are all black, so a star cannot be matched to its curve.

**Recommendation: C2.**

### 2.4 Mapping of C2 to every figure

| Figure | Encoding |
|---|---|
| Figs. 5(a), 5(b), 7, 8, 9 (four schemes) | as in the table: proposed red solid 1.6 pt, filled ▲; MA with isotropic AN teal □; rate-oriented MA navy ▽; FPA black ○; all solid, 1.2 pt, hollow 6-pt markers |
| Fig. 6 | the same, plus the S2 stars (Sec. 4) |
| Fig. 4 (accuracy) | LUs navy, Eve red; Monte Carlo as hollow markers (LUs ▽, Eve △) without lines; both approximations as solid lines (was: Eve dashed), so that markers are simulations and lines are approximations |
| Fig. 3 (convergence) | color = N (N = 8 red, N = 12 navy); Algorithm 1 solid 1.4 pt with filled ▲, at every second iteration in (a) (11 instead of 21 markers) and at every grid size in (b); "MM only" dashed 1.2 pt without markers (a variant, hence dashed) |
| Legends, axes | unchanged layout (8 pt, black 0.5-pt frame, same positions; each checked after replotting, since the thicker lines and filled markers may need small legend shifts) |

## 3. Fig. 5(b): removing the high-SNR approximation line

**Adopted.** The thin red dotted line, and its legend entry "Proposed: high-SNR approx. (34)", are removed.

**Consequences:**
- **Legend:** 4 rows instead of 5.
- **y-axis:** with 4 rows, the range 0–0.6 (planned in rev-33, reverted then because the 5-row legend touched the FPA marker at 20 dB) now fits. The legend bottom is at about 0.41, which clears the highest FPA marker (0.357) by about 0.17 in. The axis therefore goes back to 0–0.6, to be checked visually after replotting.
- **Text (needs E4):** Sec. V-C says "In addition, the optimized AN power fraction of the proposed design approaches the high-SNR approximation 1 − α* obtained from (34) as the SNR increases." Without the line, the figure no longer shows this.
  - **(a) Recommended:** keep the sentence and give the value, so that it remains checkable against the curve: "…approaches the high-SNR approximation $1-\alpha^\star\approx0.18$ obtained from (34), reaching $0.17$ at $30$ dB."
    - From `fig5_snr.mat`: 1 − α* = 0.177 at the positions optimized for 30 dB; the proposed fraction is 0.153 / 0.163 / 0.166 / 0.167 / 0.168 at 10–30 dB.
    - Both numbers would be added to `verify_numbers.m`.
  - **(b)** Delete the sentence. This drops the only numerical check of (34).

## 4. Fig. 6: star marking the optimized q\*

**Facts** (from `fig6_an_fraction.mat`):
- q\*/P_tot = 0.166 / 0.270 / 0.298 / 0.353 and ESSR = 22.10 / 20.75 / 20.10 / 17.42 bps/Hz (proposed / MA with isotropic AN / rate-oriented MA / FPA).
- The rate-oriented star (q\* = 0.298) sits exactly on that curve's ▽ marker at 0.3, so in every star style the two symbols overlap.

**Options**, previewed on C2 in `fig6_star_options_C2.png`, zoomed to the maxima at print scale:

| | Style | Assessment |
|---|---|---|
| S1 (current) | filled in the curve color, 0.5-pt black edge, 8 pt | heavy black outlines, the only black edges in the figure; looks pasted on |
| **S2** | **filled in the curve color, 0.6-pt white edge, 10 pt, drawn above the curves** | **the white edge separates the star from its line without an outline; the color ties each star to its curve** |
| S3 | hollow (white face, colored edge) | conflicts with the hollow benchmark markers; small stars look thin |
| S4 | S2 plus a dotted drop line in the curve color to the x-axis | makes q\* readable on the axis, but the four lines (two of them only 0.03 apart) add clutter; the values are already in Fig. 5(b) at 20 dB |

**Recommendation: S2.** The curve marker that coincides with a star is omitted, which is the ▽ at q/P_tot = 0.3 on the rate-oriented curve. The legend entry "Optimized q\*" becomes a dark-gray star (#404040), meaning "the star in the color of each scheme".

## 5. MATLAB code fixes (done in this round)

### 5.1 Axes and text not pure black

**Cause:** `fig_style.m` set the axes color `s.edge` and the legend frame `s.legEdge` to dark gray #4C4D4E. `style_axes.m` applied it as `XColor`/`YColor`, and MATLAB draws the tick labels, and by default the axis labels, in the axes color. The legend text, drawn by `text()`, kept the default black, hence the contrast you saw.

**Fix:**
- `s.edge`, `s.legEdge` and a new `s.text` are pure black.
- `label_axes.m`, `manual_legend.m` and `axes_note.m` set the text color explicitly.

**Check (Octave):**
- All 10 panels were replotted. 2.5–2.9% of the pixels changed, and the mean saturation of the changed pixels was 0.01, so only neutral gray changed.
- The 10 PNGs in `results/` are now the black-axes versions; nothing else in the figures changed.
- Comparison: `axes_color_before_after.png`.

### 5.2 Windows locked: no resizing, zooming, editing or manual export

**Causes:**
1. `new_figure.m` opened every figure with `'MenuBar','none','ToolBar','none'`: no File menu (Save As, Export Setup), no zoom, pan, data tips or property editor.
2. The axes and the legend layer were laid out in absolute inches. Enlarging the window only added blank space; the plot did not grow.
3. The legend (`manual_legend.m`) is an invisible axes that covers the whole figure and was created last. It became the current axes, so `gca`, `ylim(...)`, `xlim(...)` and similar commands acted on this invisible layer, and nothing visible changed.
4. `plot_fig4a.m` and `plot_fig4b.m` (Fig. 3) closed their own windows, and `replot_all` closes every window after export.

**Fixes:**
- `new_figure.m`:
  - In MATLAB, the standard menu bar and toolbar are on and the window is resizable. Octave keeps the bars off, since its qt toolkit otherwise shifts the canvas.
  - The design size (3.5 × 2.75 in) is stored with the figure.
  - The paper size is fixed, so File > Save As and `print` produce exactly 3.5 × 2.75 in.
- `save_figure.m`:
  - It restores the design size before exporting.
  - It then switches all axes to normalized units, so the plot grows and shrinks with the window, and saves the `.fig` in this state.
  - Calling `save_figure('<name>')` after editing a figure re-exports it at the design size.
- **Exact-size MATLAB export:** PDF and EPS are written with `print -vector` (`-painters` before R2022a), the PNG with `print -r600`. `exportgraphics`, used before, crops the white margins, so `\includegraphics[width=\columnwidth]` scaled each figure up slightly and the fonts were no longer exactly 9 pt.
- **Legend layer:**
  - Mouse clicks pass through it (`HitTest`/`PickableParts`), so zoom, pan, data tips and selecting curves act on the plot.
  - After export it is hidden from `gca` and `findobj`, and the data axes are set as current. It stays visible while printing, because Octave's `print` does not lay out hidden axes; the first attempt displaced the legend, and this was caught in the side-by-side check.
- **Windows stay open:**
  - Fig. 3's functions no longer close their windows.
  - `replot_all` has an option `KEEP_OPEN = true` to keep every window open.
- **Also fixed:** the Fig. 6 legend built its star from UTF-8 bytes, which MATLAB shows as three wrong characters. It now uses `char(8902)` in MATLAB and the UTF-8 bytes in Octave. All `.m` files remain pure ASCII.

**Not testable here:** the MATLAB-only branches (menus, `print -vector`). The code uses only documented properties, and the version-dependent calls are wrapped in `try`/`catch`.

**Please check once in MATLAB:**

```matlab
cd manuscript/ma_secrecy_matlab
KEEP_OPEN = true;  replot_all          % all windows stay open: resize, zoom, pan, File > Save As
ylim([0 30])                           % acts on the plot of the current window
save_figure('fig5a_essr_snr')          % re-export the edited figure at 3.5 x 2.75 in
```

## 6. Implementation after your decisions (next round, about 1–1.5 h, replotting only)

1. **Style core:** `fig_palette.m`, `scheme_style.m`, `fig_style.m` and `curve_style.m` take the chosen scheme (Sec. 2.4: widths, marker sizes, fills).
2. **Per figure:**
   - `plot_fig4a.m`/`plot_fig4b.m` (Fig. 3: colors, filled ▲, markers every second iteration in (a)).
   - `plot_fig3.m` (Fig. 4: approximations solid).
   - `plot_fig5.m` (no high-SNR line, 4-row legend, y-axis 0–0.6).
   - `plot_an_fraction.m` (S2 stars, no marker under a star, dark-gray legend star).
   - Figs. 7–9 follow `scheme_style.m` automatically.
3. **Replot and inspect:** run `replot_all` and inspect every panel for legend collisions.
4. **main.tex:**
   - Fig. 3 becomes a single-column stacked figure (E1).
   - The Fig. 5(b) sentence (E4), in red.
   - The preamble note.
   - Build: 13 pages, 0 errors, 0 undefined references, 0 overfull boxes.
   - Marked PDF.
5. **verify_numbers.m:** the 1 − α* checks (if E4 = a).
6. **readme:** update the style description.
7. **Records and commit:** ISSUES, CHANGELOG, commit `rev-35`.

## 7. Decisions needed

- **E1, Fig. 3 layout:** A, stacked with own legends (recommended), or B, stacked with a shared legend.
- **E2, scheme:** C2 (recommended), C1, C3 or C4.
- **E3, star:** S2 (recommended), S1, S3 or S4.
- **E4, Fig. 5(b) sentence:** (a) keep it with "≈ 0.18 … 0.17 at 30 dB" (recommended), or (b) delete it.
- **Still open from rev-33 (I734):** the Fig. 4(b) gap-arrow candidate; it would follow the chosen scheme.

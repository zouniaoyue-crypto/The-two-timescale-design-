# Fig. 3 in layout S2: guide lines, x-axis and MM-only style (rev-32d; not merged)

**Layout:** S2, chosen by the author. The two one-column panels sit side by side at half the column
width.

**Not merged:** `main.tex` and the current Fig. 3 file (`fig4_convergence.png`, md5 unchanged) are
untouched.

## 1. Guide lines and x-axis of Fig. 3(b)

**Guide lines.** The lambda/2 and lambda/10 guide lines and labels are removed. They crossed the
curves and the legend area. The spacings they marked are now stated in the text: "lambda/4, i.e.,
|G| = 289" and "lambda/10, i.e., |G| = 1681".

**x-axis.** The axis is now exactly [10, 10^4], with ticks 10^1 to 10^4, so it ends on labeled
decades as in the reference example.

**Consequence for the data.** Two points of the previous grid set fall outside this axis: the 3 x 3
grid (|G| = 9 < 10) and lambda/32 (|G| = 16641 > 10^4). The grid set is therefore changed:

- **Coarsest:** the 4 x 4 grid (spacing 4 lambda/3, |G| = 16), the coarsest uniform grid with at
  least 10 points.
- **Finest:** lambda/20 (|G| = 6561). lambda/24 (|G| = 9409) would put its markers on the right frame.
- **Set:** 4 lambda/3, lambda, lambda/2, lambda/4, lambda/8, lambda/10, lambda/16, lambda/20, i.e.
  |G| = 16, 25, 81, 289, 1089, 1681, 4225, 6561. All lie inside [10, 10^4].
- **Re-run:** `fig4b_grid.m`, 100 drops for N = 8 and 12. Values at the spacings shared with rev-32c
  are identical, because the runs are deterministic.
- **Conclusions unchanged.**
  - The 4 x 4 grid already beats MM only by 0.30 and 0.17 bps/Hz (N = 8 / 12).
  - The curve saturates from lambda/4 on: the spread over lambda/4 to lambda/20 is 0.018 and
    0.008 bps/Hz.
  - The 4 x 4 grid needs 14.0 and 15.9 AO iterations, against 9.9 and 9.0 at lambda/10.
- **Cost.** The rise shown in (b) is smaller than with the 3 x 3 grid: 0.26 / 0.20 bps/Hz instead of
  0.42 / 0.31.

## 2. Style of the MM-only curves: comparison and recommendation

The four variants are drawn in layout S2 at print size in `review/rev32d_fig3_styles_preview.pdf`
(page 1). A 300-dpi zoom of all four is in `review/rev32_fig3/styles_ABCD_zoom300dpi.png`.

| Variant | (a) MM only | (b) MM only | Assessment |
|---|---|---|---|
| A (rev-32c) | dotted, circles at every iteration | dotted, circles between grid sizes | busiest: about 50 extra markers; circles on a constant reference line look decorative |
| **B (your proposal)** | **plain dashed** | **plain dashed** | **cleanest**: markers only on Algorithm 1; same legend in both panels; dashes keep their color at S2 scale |
| C | dashed, circles at every iteration | plain dashed | keeps iteration markers in (a), but the two legends then disagree |
| D | plain dotted | plain dotted | clean, but at half width (0.6-pt lines) dotted lines look faint; the line in (b) resembles a grid line |

**Recommendation: B.** Your intuition is right: a constant benchmark is conventionally drawn as a
plain line, and leaving markers only on the method under study directs the eye to Algorithm 1.

- **Grayscale.** The curves remain distinguishable by line style alone: solid with triangles versus
  dashed.
- **Files.** `fig4_redesign_replot.m` now draws B by default; `results/fig4a_convergence.png` and
  `fig4b_grid.png` are variant B.
- **Variant files.** `results/fig4a_style_*.png` and `fig4b_style_*.png` exist only for this choice
  and will be removed at the merge.

## 3. A professional caution on layout S2 (legibility)

In S2, the one-column panels are scaled by 0.49. At print size this gives:

| Element | Size at print |
|---|---|
| Tick and axis labels | about 4.4 pt |
| Legend text | about 3.9 pt |
| Lines | about 0.6 pt |
| Markers | about 2-2.5 pt |

The IEEE Author Center recommends figure text of approximately 9-10 pt at final size (quoted in
`fig_style.m`). All other figures of the paper print at 9 pt. In print, the legends of S2 are hard to
read, and an editor or reviewer may ask for larger text.

If you keep S2, I suggest one refinement. Draw the source panels with larger text, e.g. 12-pt labels
and 10.5-pt legends, so that they print at about 6 pt, like the reference example. The legend of (a)
would then need a more compact arrangement, e.g. two columns with "Alg. 1". I can prepare this
variant for comparison.

## 4. Updated draft of Sec. V-B (D9 included; numbers in `results/fig4_redesign_numbers.txt`)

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
> $|\mathcal G|$ in Stage~1, which increases from $16$ for the $4\times4$ grid to $6561$ for the
> spacing $\lambda/20$, where the horizontal lines indicate the MM-only variant. Even the $4\times4$
> grid yields a higher objective value than the MM-only variant, and the objective value increases
> with $|\mathcal G|$ until the spacing reaches $\lambda/4$, i.e., $|\mathcal G|=289$, which samples
> each period of the phases in~\eqref{eq:corrLU} and~\eqref{eq:corrEve} at least twice. For spacings
> between $\lambda/4$ and $\lambda/20$, the objective value changes by less than $0.02$~bps/Hz for both
> $N=8$ and $N=12$. Although a coarser grid reduces the complexity of Stage~1, which grows linearly
> with $|\mathcal G|$, it requires more AO iterations, e.g., about $14$ and $16$ for the $4\times4$
> grid compared with about $10$ for the spacing $\lambda/10$, and attains a lower objective value.
> Hence, any spacing of at most $\lambda/4$ attains the saturated objective value, and the spacing
> $\lambda/10$ adopted in this section, i.e., $|\mathcal G|=1681$, is a conservative choice.

**Caption in layout S2:** "Convergence of Algorithm~1 and impact of the grid resolution in Stage~1
for $\Ptot/\sigma^2=20$~dB.", with the subcaptions "(a) Convergence" and "(b) Grid resolution". The
longer subcaptions wrap to two lines at half width.

## 5. Decisions needed

- **D10:** MM-only style. B is recommended; alternatives are A, C and D.
- **D11:** Confirm the grid set forced by the x-axis [10, 10^4]: 4 x 4 grid to lambda/20 instead of
  3 x 3 to lambda/32.
- **D12:** S2 as is, or S2 with enlarged source text (about 6 pt at print). I would prepare the
  latter on request.
- **Still open:** D4 (Q = 41 and the refinement of the q search) and D5 (initialization sentence).
  After these, the merge steps of `rev32c_fig3_preview.md`, Section 6, apply with layout S2.

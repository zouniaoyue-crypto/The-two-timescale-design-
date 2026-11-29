# Rev-12a: Review of the rev-11b revisions (ieee-wireless-writing, Review mode)

**Basis:** `manuscript/main.tex` at rev-11b (commit `cefc6e7`, 33 red `\rev{}` passages) and `manuscript/main_preview.pdf` (16 pages). Each red passage was read in its full sentence and checked against:

- the surrounding text and the appendices;
- the code (`position_sweep.m`, `fig4_convergence.m`, `plot_fig5.m`);
- `review/verify_numbers_rev8.txt`.

**No manuscript changes.** Line numbers refer to `cefc6e7`. Item IDs [S1]–[S11] are new for this round; they are logged as I258–I268.

## Summary

- **The rev-11b changes do what they were meant to do.** The following now agree with the data and with each other:
  - the abstract comparator;
  - the Section V numbers (≥ 5 dB, 21.8%, 9.73%, "comparable" at A = 1.5λ);
  - the KKT root condition and the Algorithm 1 endpoint rule;
  - the Fig. 4 initializations;
  - "high-SNR prediction" in the text, the caption and the legend.
- **Build:** 0 errors, no undefined references, no overfull boxes. The document now has 16 pages: references [24]–[32] moved to p. 16.
- **Issues remaining:**
  - two precision problems that came with the edits ([S1], [S3]);
  - one claim stronger than its evidence ([S2]);
  - one grammatical slip ([S4]);
  - the rest are small phrasing or consistency items.
- **Pending your decision, not reviewed again:**
  - G2: novelty vs. the ICC 2026 FAS paper, l. 78;
  - G17: published versions of [14], [21], [22].

## Prioritized revision table

| # | Impact | Location | Original | Suggested revision | Rationale (rule) |
|---|---|---|---|---|---|
| S1 | Medium | III-C, l. 346 | "…accurate when $X_m$ and $Y$ concentrate around their means, e.g., if the LoS components of the LUs and Eve are strong (see Appendix A and the proof of Proposition 1)." | "…accurate when $X_m$ and $Y$ concentrate around their means, e.g., if $\kappa_{\mathrm e}\bar X_m$ and $\kappa_{\mathrm e}\bar Y+N-M$ are large and the LoS components of the LUs are strong (see Appendix A and the proof of Proposition 1)." | Logical gap / claim boundary (§2.4-D; §1, principle 4). App. A proves concentration of $X_m$ only when $\kappa_{\mathrm e}\bar X_m$ is large. A strong LoS of Eve does not ensure this when the LoS leakage $\bar X_m$ is small, which is exactly what the MAs aim for. The suggested condition is the one App. A states. |
| S2 | Medium | Abstract, l. 62 | "…it requires fewer antennas to achieve a given ergodic secrecy sum rate and allocates less power to the AN." | "…it can achieve a target ESSR with fewer antennas and allocates less power to the AN." | Overclaim (§4). "A given" makes the claim universal. At the smallest $N=M+1=4$ no reduction is possible. The body says "can thus substantially reduce" (V-D 1). |
| S3 | Medium | V-D 2), l. 644; IV-B after (43), l. 486 | "…, so that its position update retains the UPA initialization." | After (43): "In case of a tie, the current position $\bt_n^{\mathrm{cur}}$ is retained." In V-D 2): "…, so that its positions remain at the UPA initialization, i.e., the FPA." | Logical gap (§2.4-C). (43) is an argmax over a candidate set. For $M=1$ the rate-oriented objective is constant, so all candidates tie, and the statement relies on a tie rule the paper does not give. The code keeps the current position unless a candidate is strictly better (`position_sweep.m`, l. 39). "i.e., the FPA" links the sentence to "the same ESSR as the FPA". |
| S4 | Low–Medium | V-C, l. 622 | "…are not limited to an Eve close to LU 1." | "…are not limited to the case where Eve is close to LU 1." | Grammar (§4). "Eve" is used as a proper name throughout; "an Eve" treats it as a common noun. |
| S5 | Low | IV-B, l. 469 | "…the oscillation of $F(\bt_n)$ causes a local method … to converge to a local maximum close to the current position." | "…the oscillation of $F(\bt_n)$ may cause a local method … to converge to a local maximum close to the current position." | Hedging consistency (§2.4-D). l. 461 now says that $F$ "can have many local maxima", so the consequence should not be stated as certain. |
| S6 | Low | Contributions, l. 80 | "in the high signal-to-noise ratio (SNR) regime with equal power among the LUs" | "for equal power among the LUs in the high signal-to-noise ratio (SNR) regime" | Precision (§3.3, regime). Equal power is a condition on the power allocation, not part of the regime. |
| S7 | Low | Abstract, l. 62 | "ergodic secrecy sum rate" written out three times | Define "(ESSR)" at the first mention and reuse the acronym (used in S2). | §2.1: define an acronym if the abstract reuses it. |
| S8 | Low | IV-B, l. 508 | "…by enumerating the projections onto the $N+3$ constraint lines and their pairwise intersections and selecting the feasible candidate closest to this point." | "Hence, the exact solution is the feasible candidate closest to this point among its projections onto the $N+3$ constraint lines and the pairwise intersections of these lines." | Readability (§4, structure). Removes an "and" chain; the sentence now states the result directly. |
| S9 | Low | V-B 2), l. 598 | "…with their largest curvature over $\mathcal C$, which is estimated numerically on a fine grid." | "…with their largest curvature over $\mathcal C$, as estimated numerically on a fine grid." | "which" directly follows $\mathcal C$ (§3.2; check every "which"). |
| S10 | Low | V-C, l. 622 | "decreases by 2.95% … decreases by 9.73%" | "decreases by 3.0% … decreases by 9.7%" (and the `verify_numbers` strings) | Consistency of reported precision. The other percentages in the paragraph (11.7%, 4.4%, 10.3%, 21.8%) have one decimal. |
| S11 | Optional | Fig. 5 caption, l. 588 | "The high-SNR predictions in (b) are evaluated by (33) …" | "The high-SNR predictions $1-\alpha^\star$ in (b) are evaluated by (33) …" | Clarity: names the predicted quantity, as the text does (l. 624). |

## Checked without remarks

These red passages are consistent with the full text, the appendices and the data:

- Abstract (l. 62): projection clause.
- Contributions (l. 80): projection; local maxima.
- Section II:
  - Fig. 2 brace (l. 208);
  - "approaches" (l. 253).
- Section III:
  - spatial distribution of the AN (l. 293);
  - "tractable" (l. 319);
  - positive scaling (l. 352, l. 664);
  - "AN power" (l. 381, l. 653);
  - conditions on $\kappa$ (l. 388).
- Section IV:
  - KKT root condition (l. 437);
  - Algorithm 1, Line 5 (l. 454);
  - oscillation of $F$ (l. 461);
  - "It terminates" (l. 537).
- Section V:
  - Fig. 4 caption (l. 560) and rate-oriented MA item (l. 575);
  - sum of the wiretap rates (l. 592);
  - 95%/99% statement (l. 596) and medians (l. 598);
  - "≥ 5 dB" (l. 618);
  - 10.3%/21.8% and 9.73%/4.4% (l. 622);
  - "predictions" (l. 588, l. 624);
  - range of Fig. 7(a) and "comparable" (l. 640);
  - "proposed positioning", "grows", "FPA with Eve-aware AN" (l. 642, l. 648);
  - 2.8% (l. 646).
- Appendix B: $\bI_N-\bPi$ (l. 674).

All numbers match `verify_numbers_rev8.txt`. The Fig. 5(b) legend matches its caption and the text, and the Fig. 4 caption matches `fig4_convergence.m`.

## Not flagged, deliberately (anti-sterilization)

- l. 571 "Unless otherwise specified" also opens l. 567. The phrase is standard and accurate. Replacing it with "All the other results" would claim more than has been checked for the supplementary runs.
- l. 253 "approaches": idiomatic ("capacity-approaching").
- l. 293 "so that the AN also impairs …": acceptable result clause.

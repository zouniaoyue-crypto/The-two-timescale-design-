# Rev-12c: Full-manuscript review (ieee-wireless-writing, Review mode)

- **Object:** the entire `manuscript/main.tex` and `manuscript/main_preview.pdf`.
  - `main.tex` is in the rev-11b state (commit `cefc6e7`) and has not changed since.
  - The PDF has 16 pages and was built from that source. The build has 0 overfull boxes and no undefined references.
- **Mode:** Review (Diagnostic). No change to `main.tex`, the code or the figures.
- **Merged report:** this file supersedes `review/rev12_revision_review.md` (rev-12a/12b) as the decision list.
  - S1–S22 keep their IDs (ISSUES I258–I279).
  - The new items are S23–S47 (ISSUES I280–I304).
  - The rev-12b word-frequency audit remains valid, since the text has not changed.
- **Pending author decisions (unchanged):**
  - G2: novelty vs. the ICC 2026 FAS paper.
  - G17: published versions of [14], [21], [22].

## 1. Scope of the check

| SKILL.md part | Checked over the whole manuscript |
|---|---|
| §1, §4 | Banned words and AI clichés, absolute words, overclaims, and hard grammar (agreement, articles, ", that", "due to" + clause, comma-spliced adverbs). Every sentence-initial participle was checked for dangling modifiers. |
| §2.1–§2.6 | Abstract chain; citation support and the gap in the Introduction; model → formulation → hardness → roadmap; four-step motivation loops; claim boundaries; closing elements of the algorithm section; overview–breakdown–takeaway per figure; Conclusion. |
| §3.1–§3.5 | denote/define/let, at/of/for, which/that, causal connectives, "is set to", dB vs. dBm, forward references, the confusable pairs of §3.3, "that of/those of", saturate vs. converge, fewer/less. |
| §5 and layout | Punctuation of displays, upright subscripts, one epsilon glyph, labels and references, overfull boxes, figure citation order, captions vs. legends, algorithm boxes, bibliography format, float placement in the PDF. |
| Technical | Re-derived (21), (30)–(33) (with strict concavity and α⋆ = 1/(1+√Ξ)), (36)–(38), (49)–(63), the inverse-Wishart mean in III-B and the upper bound used in IV-C. All are correct. All Section V numbers were checked against `verify_numbers` (187 lines, no mismatch). |

## 2. Macro assessment (SKILL.md §2)

| Section | Assessment | Items |
|---|---|---|
| Abstract (§2.1) | The task-direct chain is complete: system → objective and constraint classes → closed-form approximation → insight → algorithm with its purpose → takeaway. The difficulty is named and all acronyms are defined. The length is 231 words: within the IEEE limit of 250, but above the 200-word target used in rev-14, if that target still applies. | S2, S7 |
| Introduction (§2.2) | Every background claim is cited, and the review converges to "remains unexplored". The contributions answer the gap without repeating the abstract. | S14, S6, S33, S34 |
| Model and formulation (§2.3) | The order is top-down, and the hardness is tied to (1) and (11d). The section gives a roadmap, a feasibility condition for the positions, a justified removal of [·]⁺ and two footnotes. One cross-reference defect in (P1). | S28, S31, S18, S21, S45 |
| Method (§2.4) | Each section opens with its strategy, and the approximations are derived rather than asserted. Proposition 1 is exact, and its proof ends with "This completes the proof." The convergence claim covers the objective value only. Initialization, stopping rule, complexity and timescale feasibility are all given. | S1, S3, S16, S23, S24, S5, S26, S8, S41, S38 |
| Simulations (§2.5) | Fair benchmarks, paired comparisons and standard errors are in place, and every number is traceable. Open points: one claim contradicted by the data, one "robust" overclaim, the figure citation order, one dangling participle, and three figure discussions without a closing takeaway. | S12, S25, S29, S30, S4, S13, S19, S35, S36, S37, S9, S10, S11, S22, S39, S40, S43 |
| Conclusion (§2.6) | The recap is concise, without equations or figure numbers, and the future work follows from the model limits. One scope is vague. | S27, S20 |

No item is Major: the technical content, the equations and the numbers need no correction.

## 3. Prioritized revision table

**Order.** Items follow the SKILL.md severity order, then impact within each type:
- A: unsupported or contradicted claim;
- B: logical gap;
- C: overclaim;
- D: hard grammar or notation;
- E: phrasing and structure.

"(new)" marks rev-12c items. Line numbers refer to `main.tex`; equation numbers refer to the PDF.

| # | Type | Priority | Location | Original | Suggested revision | Rationale (mapped to rule) |
|---|---|---|---|---|---|---|
| S12 | A | Medium | V-C, l. 618 | "Specifically, its positions only decorrelate the LUs, whereas the proposed positions also exploit the two Eve-related mechanisms in Section III-D." | "Specifically, its positions are optimized only to decorrelate the LUs, whereas …" | §1 principle 4 and the absolute-word rule: two sentences later, the rate-oriented MA lowers ρ₁ from 0.98 to 0.83. "only decorrelate" contradicts the paper's own data. |
| S1 | B | Medium | III-C, l. 346 | "… it is accurate when X_m and Y concentrate around their means, e.g., if the LoS components of the LUs and Eve are strong (see Appendix A and the proof of Proposition 1)." | "…, e.g., if κ_e X̄_m and κ_e Ȳ + N − M are large and the LoS components of the LUs are strong (see …)." | §2.4-C/D, exact condition: App. A shows concentration when κ_e X̄_m is large. A strong LoS of Eve does not ensure this when X̄_m is small, which is the regime the MAs create. |
| S3 | B | Medium | IV-B after (43), l. 486; V-D 2), l. 644 | "…, so that its position update retains the UPA initialization." | After (43): "In case of a tie, the current position t_n^cur is retained." In V-D 2): "…, so that its positions remain at the UPA initialization, i.e., the FPA." | §2.4-C, complete prerequisites: for M = 1 all candidates tie, and the claim relies on a tie rule the paper does not state. The code keeps the current position unless a candidate is strictly better (`position_sweep.m`, l. 39). |
| S23 (new) | B | Low–Medium | III-B, l. 333 | "… the NLoS component of H(t) vanishes as κ₁ → ∞ with fixed ratios κ_m/κ₁, so that (17) becomes tight." | "… with fixed ratios κ_m/κ₁ > 0, …" | §2.4-C: if some κ_m = 0, the NLoS part of that LU does not vanish, and (17) is not tight. Proposition 1 and App. B already state "> 0". |
| S16 (extended) | B | Low | IV-A, l. 439 | "The AN power per dimension is then obtained by maximizing F⋆(q) over 0 ≤ q ≤ q_max, … as summarized in Algorithm 1. Increasing q reduces the effective channel gains of Eve at the cost of less power for the confidential signals. If q⋆ ∈ (0, q_max) …" | Move "Increasing q reduces …" before "The AN power per dimension …". End that sentence with "…, where q_max ≜ P_tot/(N−M), and its maximizer is denoted by q⋆." | CLAUDE.md (symbols defined before first use): q⋆ is used undefined. §2.4-A (motivation before the tool): the trade-off sentence follows the search it motivates. This extends rev-12b S16 by the reordering. |
| S24 (new) | B | Low | IV-A, l. 433 | "Then, (P3.1) reduces to a convex power allocation problem over parallel Gaussian wiretap channels for any q with P_s(q) > 0 and M_a(q) ≠ ∅, …" | "Then, for any fixed q with P_s(q) > 0 and M_a(q) ≠ ∅, (P3.1) reduces to a convex power allocation problem in p over parallel Gaussian wiretap channels, …" | §2.4-D, conditions of a reduction: (P3.1) is over (p, q) and is nonconvex (l. 427). Only its subproblem in p for a fixed q is convex. |
| S2 | C | Medium | Abstract, l. 62 | "… it requires fewer antennas to achieve a given ergodic secrecy sum rate and allocates less power to the AN." | "… it can achieve a target ESSR with fewer antennas and allocates less power to the AN." | §4 overclaim: "a given" makes the claim universal, but no reduction is possible at N = M + 1 = 4. V-D 1) says "can thus substantially reduce". The AN-power part holds: the AN fraction of the proposed design is at most that of the rate-oriented MA at every SNR, and strictly lower for SNR ≥ 5 dB (`fig5_snr.mat`). |
| S25 (new) | C | Low–Medium | V-C, l. 622 | "Moreover, the proposed design is robust to moderate errors in the AoDs of Eve." | "Moreover, the gain of the proposed design persists under small errors in the AoDs of Eve." | §2.4-D, evidence boundary: only two error levels are tested. At 0.1 rad, the ESSR drops by 9.73%, and the gain over the rate-oriented MA falls from 14.8% to 4.4%. Section VI also lists robust designs against errors in the statistical CSI of Eve as future work, so "robust" conflicts with the Conclusion. |
| S5 | C | Low | IV-B, l. 469 | "… the oscillation of F(t_n) causes a local method … to converge to a local maximum close to the current position." | "… may cause …" | §2.4-D, hedging consistency: l. 461 says that F "can have" many local maxima. |
| S26 (new) | C | Low | IV-B, l. 469 | "To avoid this issue, we tackle (P3.2.n) in two stages: …" | "To address this issue, …" | §2.4-D: the grid search mitigates convergence to an inferior solution but does not exclude it (finite grid, local refinement, AO). "To address this issue" is the supervisor's preferred phrase. |
| S27 (new) | C | Low | VI, l. 653 | "It also outperforms the FPA, including the FPA with Eve-aware AN unless the movable region is very small." | "It also outperforms the FPA and, unless the movable region is as small as the FPA aperture, the FPA with Eve-aware AN." | §2.6/§4, scope: the "unless" clause can be read as covering the plain FPA too, which the proposed design beats at every A. "very small" is also vague. The only exception is A = 1.5λ, the FPA aperture, where the 0.9% difference is within two standard errors (`verify_numbers`, V-D1). |
| S28 (new) | D | Medium | (P1), l. 269–270; used at l. 275 and l. 311 | The power constraint is unnumbered, and (11b) labels only "Σ ⪰ 0". The text says "where (11b) holds for every realization of H(t)" and "(16b) and (16c) guarantee (11b) in every CI". | Put the power constraint and Σ ⪰ 0 on one numbered line (code in D1 below). Nothing is renumbered. Test-compiled in a scratch copy: 0 overfull boxes, still 16 pages. | §4/§5.1, hard notation error: in the PDF, "(16b) and (16c) guarantee (11b)" reads as a guarantee of Σ ⪰ 0. The power constraint they actually guarantee has no number. |
| S29 (new) | D | Low–Medium | V-B, l. 592–596 | Fig. 5(a) is cited at l. 592 and l. 594 (V-B 1)) before Fig. 4 is first cited at l. 596 (V-B 2)). | Swap V-B 1) and 2), so that the convergence part comes first. Edits and a minimal alternative are in D2 below. | IEEE style numbers figures in the order of first citation. The swap also follows the macro flow of §2.5: convergence → validation → performance. |
| S30 (new) | D | Low–Medium | V-C, l. 618 | "Averaged over the AoD realizations at 20 dB, the proposed positions reduce the normalized LoS correlation ρ₁(t) from 0.98 for the FPA to 0.52." | "At 20 dB, the proposed positions reduce the normalized LoS correlation ρ₁(t), averaged over the AoD realizations, from 0.98 for the FPA to 0.52." | §4 and the supervisor language rule: this is a dangling participle, since ρ₁ is averaged, not the positions. It is the only one among all sentence-initial participles. |
| S4 | D | Low–Medium | V-C, l. 622 | "… are not limited to an Eve close to LU 1." | "… are not limited to the case where Eve is close to LU 1." | §4: "Eve" is used as a proper name throughout, while "an Eve" treats it as a common noun. |
| S31 (new) | D | Low | II-C, l. 251 | "which upper-bounds that of an Eve treating the signals of the other LUs as interference." | "which upper-bounds the SINR of Eve when it treats the signals of the other LUs as interference." | Same rule as S4. |
| S32 (new) | D | Low | Notations, l. 84; used at l. 486, 543, 569 | The vertical-bar notation (absolute value, and the cardinality of 𝒢) is not defined. | Add it to the Notations (wording in D3 below). | CLAUDE.md: every symbol is defined before use. |
| S13 | E | Low–Medium | V-D 1), l. 640 | "As A increases, the gain of the proposed design over this benchmark grows to 26.2% at A = 6λ." | "… over the FPA with Eve-aware AN grows to 26.2% …" | Ambiguous reference: the previous sentence names two benchmarks. |
| S14 | E | Low–Medium | I ¶2, l. 76 | "However, the antenna positions in these works …" plus "This sensing-assisted design, however, …" | First one: "Nevertheless, the antenna positions in these works …" | §2.2: no stacked identical contrast markers in one paragraph. |
| S33 (new) | E | Low | Contributions, l. 80 | "Finally, an alternating optimization (AO) algorithm is developed, whose objective value is guaranteed to converge." | "Finally, an alternating optimization (AO) algorithm is developed to maximize the approximate ESSR with guaranteed convergence of the objective value." | Supervisor rule: state what the algorithm is for. §4: the verb separates the relative clause from its antecedent. The guarantee stays on the objective value (§2.4-D). |
| S34 (new) | E | Low | Contributions, l. 80; III-C, l. 357 | (i) "… by secrecy water-filling [24], [25] for any given AN power, which is then determined by a one-dimensional search." (ii) "The calibration prevents the directions captured by the LoS components from being counted twice, which could otherwise yield a negative approximation of E{Ȳ}." | (i) "… for a given AN power, and the AN power is then determined by a one-dimensional search." (ii) "Without this calibration, the directions captured by the LoS components would be counted twice, and the approximation of E{Ȳ} could become negative." | Supervisor "which" rule: in (i), "which" can attach to "the optimal power allocation"; in (ii), it has no noun antecedent. Complements S17. |
| S6 | E | Low | Contributions, l. 80 | "in the high signal-to-noise ratio (SNR) regime with equal power among the LUs" | "for equal power among the LUs in the high signal-to-noise ratio (SNR) regime" | §3.3 (regime): equal power is a condition on the allocation, not part of the regime. |
| S7 | E | Low | Abstract, l. 62 | "ergodic secrecy sum rate" written out three times | Define "(ESSR)" at the first mention and reuse it (S2 relies on it). | §2.1: define an acronym that the abstract reuses. |
| S17 | E | Low | l. 76, 399, 416, 443, 567, 690 | "(CI), which incurs …"; "… the AN, which is near-optimal …"; "… of Φ(t) and v(t), which allows …"; "… in (33), which is examined …"; "… that of LU 1, which represents …"; "… any unitary matrix, which is inherited by …" | l. 76: "… in each CI at a high operational complexity [16], …"; l. 399: "…, a split that is near-optimal …"; l. 416: "…. This rank-one structure allows …"; l. 443: "…, as examined in Section V-C"; l. 567: "…, i.e., in the challenging case discussed in Section I"; l. 690: "…, a property inherited by …" | Supervisor "which" rule; §3.2. |
| S18 | E | Low | II-A, l. 178 | "moving the MAs changes only the phases of the LoS paths, whereas their AoDs and amplitudes remain unchanged" | "moving the MAs changes the phases of the LoS paths but not their AoDs and amplitudes" | Scope of "only": it can be read as "nothing else changes", including the NLoS realizations. |
| S15 | E | Low | V-D 3), l. 648 | "Hence, the gain … decreases to 1.0% …" and "Hence, the proposed positioning is most beneficial …" | First one: "Accordingly, the gain …" | §4, structural monotony. |
| S37 (new) | E | Low | V-D 3), l. 648 | "…, which the rate-oriented design cannot exploit." | "…, which the rate-oriented MA cannot exploit." | Supervisor rule: one name per benchmark. Everywhere else in Section V it is the "rate-oriented MA". |
| S19 | E | Low | V-C, l. 624 | The paragraph ends with "For P_tot/σ² ≥ 15 dB, the Eve-aware AN reduces the AN power fraction of the FPA, …", which comes after the takeaway "Thus, (33) explicitly links …". | Move that sentence before "In particular, α⋆ = 0.71 …". | §2.5: the paragraph should end with its takeaway. |
| S35 (new) | E | Low (adds content: needs your approval) | V-D 1)–2), l. 640, 642, 644 | Fig. 7(a) ends with "… grows to 26.2% at A = 6λ." Fig. 7(b) states its takeaway ("The proposed positioning can thus substantially reduce …") mid-paragraph and ends with "… to 1.5% for N = 16." Fig. 8(a) ends with "… reach 64.4% and 60.1% at M = 6, respectively." | Fig. 7(a): add "Hence, a movable region with A ≥ 2λ suffices for the proposed design to outperform all the benchmarks." Fig. 7(b): move the takeaway sentence to the end of the paragraph. Fig. 8(a): add "Hence, the gain of the Eve-aware AN vanishes as the null space shrinks, whereas the antenna positions retain their secrecy gain for all the considered M." | §2.5: each figure discussion ends with a takeaway. The data support both new sentences. At A = 2λ, the ESSRs are 18.13 (proposed), 17.42 (FPA with Eve-aware AN), 17.13 (rate-oriented MA) and 15.82 (FPA) bps/Hz, and the proposed design leads at every larger A (`fig7_region.mat`). The gain over the rate-oriented MA is at least 2.47 bps/Hz for every M (`verify_numbers`, V-D2). If adopted, add the A = 2λ check with its paired standard error to `verify_numbers.m` (CLAUDE.md rules 2–3). |
| S36 (new) | E | Low | V-D 3), l. 648 | "Fig. 8(b) isolates the Rician factor of Eve with κ_m = 10 dB." | "Fig. 8(b) isolates the effect of the Rician factor of Eve by fixing κ_m = 10 dB." | §2.5 overview sentence: an effect is isolated, not a factor. |
| S8 | E | Low | IV-B, l. 508 | "Hence, the exact solution is obtained by enumerating the projections onto the N + 3 constraint lines and their pairwise intersections and selecting the feasible candidate closest to this point." | "Hence, the exact solution is the feasible candidate closest to this point among its projections onto the N + 3 constraint lines and the pairwise intersections of these lines." | §4, "and" chain. |
| S9 | E | Low | V-B 2), l. 598 | "… with their largest curvature over 𝒞, which is estimated numerically on a fine grid." | "…, as estimated numerically on a fine grid." | "which" directly follows 𝒞. |
| S10 | E | Low | V-C, l. 622 | "decreases by 2.95% … decreases by 9.73%" | "3.0% … 9.7%", and the same in the `verify_numbers` strings | Consistent precision: the other percentages in the paragraph have one decimal. |
| S11 | E | Optional | Fig. 5 caption, l. 588 | "The high-SNR predictions in (b) are evaluated by (33) …" | "The high-SNR predictions 1 − α⋆ in (b) are evaluated by (33) …" | Names the predicted quantity, as l. 624 does. |
| S20 | E | Optional | VI, l. 653 | "This paper has investigated … we have shown … have developed … have shown" | "This paper investigated … we showed … developed … Simulation results showed …" | §2.6 tense convention. The present perfect is also common in IEEE papers. |
| S21 | E | Optional | II-A, l. 176 | "Positions that satisfy both conditions exist if, e.g., …" | "Positions in 𝒞 that satisfy the minimum-distance requirement exist if, e.g., …" | "both conditions" refers to requirements that are never called conditions. |
| S22 | E | Optional | V-C, l. 626 | "…, whereas that of the FPA decreases …", then "…, whereas the optimized AN power fraction is close to zero …" | Second one: "…, while the optimized AN power fraction is close to zero …" | Variety (§4). |
| S38 (new) | E | Optional | Algorithm 2, Lines 1, 8 and 13 | Line 1 holds two actions, and Lines 8 and 13 phrase the same normalized increase differently. | Split Line 1, and use one phrase in both stopping rules (D4 below). | Supervisor pseudocode rule: one action per line, one name per quantity. The text refers to no line number of Algorithm 2. |
| S39 (new) | E | Optional | V-A, l. 567 | "Unless otherwise specified, we set … , which is set to 20 dB by default." | Drop "by default". | Redundant with the sentence opener. |
| S40 (new) | E | Optional | V-B 2), l. 596 | "within three and 15 iterations" | "within 3 and 15 iterations" | Editorial convention: numbers in one series are written uniformly. |
| S41 (new) | E | Optional | IV-B, l. 461 | "For given p and q, (P3) reduces to maximizing …" | "With p and q fixed, (P3) reduces to maximizing …" | §2.4-B: vary the variable-fixing lead-in. IV-A opens with "For a given t, (P3) reduces to". |
| S42 (new) | E | Optional | II-C, l. 229, 233 | "the transmit signal of the BS"; "the maximum transmit power of the BS" | "… at the BS" | §3.2: signals and power at a node. "of" is also common, so change this only for strict compliance. |
| S43 (new) | E | Optional | V-B 2), l. 598 | "… solves a convex problem numerically instead of by the projection in (47)." | "… instead of using the exact projection in (47)." | Parallel structure. |
| S44 (new) | E | Optional | Keywords | "statistical CSI" | "statistical channel state information" | Keywords are usually given without acronyms. |
| S45 (new) | E | Optional | II-A, l. 176 | "…, and the residual coupling is neglected." | Move this clause to a footnote. | §2.3: simplifying assumptions go to footnotes. Low benefit. |
| S46 (new) | E | Optional | Preamble, l. 31 and 33 | Unused `lemma` and `remark` environments | Remove them. | LaTeX hygiene; no change in the PDF. |
| S47 (new) | E | Optional | Reference [6] | "… IEEE Signal Process. Lett., vol. 31, pp. 516–520, 2024." | Add the issue month after checking the publisher page. | IEEE style gives the month. The month was not guessed, because the lookup service timed out (CLAUDE.md rule 4). |

### Details for D1–D4

**D1 (S28): (P1).** Replace the two lines

```latex
\mathrm{s.t.}\ \ & \sum_{m=1}^M\|\bw_m\|^2+\tr(\bSig)\le\Ptot,\nonumber\\
& \bSig\succeq\mathbf 0,\label{eq:P1pow}\\
```

with one line:

```latex
\mathrm{s.t.}\ \ & \sum_{m=1}^M\|\bw_m\|^2+\tr(\bSig)\le\Ptot,\ \bSig\succeq\mathbf 0,\label{eq:P1pow}\\
```

The text at l. 275 and l. 311 then needs no change.

**D2 (S29): figure citation order.**
- *Recommended:*
  - Move "2) Convergence of Algorithm 2" (l. 596–598) before "1) Accuracy of the approximations" (l. 592–594), and renumber the two parts.
  - Rename V-B to "Convergence and Accuracy".
  - Change the opening of Section V to "…, we evaluate the convergence of Algorithm 2 and the accuracy of the approximations, …".
  - The first citations then run Fig. 3 (l. 571), Fig. 4, Fig. 5. The references to Section V-B at l. 411 and l. 469 stay valid.
- *Minimal alternative:*
  - l. 592: delete "in Fig. 5(a)".
  - l. 594: write "Over all the SNRs considered in Section V-C" instead of "Over all the SNRs in Fig. 5(a)".
- *Not recommended:* reordering the float environments, because a `figure*` placed before a single-column figure can be typeset after it.

**D3 (S32): Notations.** "$\tr(\cdot)$, $\diag(\cdot)$, $|\cdot|$, $\|\cdot\|$, and $\RE\{\cdot\}$ denote the trace, a diagonal matrix, the absolute value of a scalar or the cardinality of a set, the Euclidean norm, and the real part, respectively."

**D4 (S38): Algorithm 2.**
- Line 1 becomes two lines: "Initialize feasible positions $\bt$." and "Obtain $(\bp,q)$ by Algorithm 1."
- Line 13 becomes "**until** the normalized increase of $F$ is below $\epsilon$ or $\NAO$ iterations are reached".
- The normalization by $\max\{1,|F|\}$ is defined at l. 512.

## 4. Checked without remarks

- **Abstract and Introduction:**
  - no banned words, no AI clichés, and no unsupported "only" or "always";
  - "Recently … have emerged" (present perfect);
  - "In this paper" opens the contributions;
  - citations are numbered in the order of first citation, [1]–[32].
- **Section II:**
  - every symbol is defined before use, including K at l. 190, Ȳ at l. 346 before its use in V-A, and N_b at l. 543 before V-A;
  - the acronyms AWGN, SINR and BS are defined;
  - the worst-case Eve assumption is cited.
- **Sections III–IV:**
  - "Let … denote" is used consistently, "define" is used for new entities, and "is denoted by" appears once;
  - "due to" is followed only by noun phrases (4×);
  - no ", that", no comma-spliced conjunctive adverbs, and no observation-voice mixing;
  - the four-step loop is closed at each transformation:
    - Jensen → Wishart → (20);
    - moments → Lemma 1 of [23] → (24) → (25)–(27);
    - KKT → (37) → bisection;
    - descent lemma → backtracking → (47) → (48);
  - the convergence argument covers all three blocks (grid search, MM, power allocation).
- **Section V:**
  - "Unless otherwise specified" is used for the setup, and "For a fair comparison" for the benchmark;
  - standard errors are reported;
  - "saturate" is used for parameter sweeps and "converge" for iterations;
  - "that of/those of" is used in every comparison;
  - dB is used for the SNR and the Rician factors, with no dBm;
  - the captions match the legends ("Proposed", "High-SNR prediction, (33)", the inset) and the subfigure labels;
  - every figure is cited.
- **Appendices:**
  - the derivations follow the order of the main text;
  - the proof of Proposition 1 ends with "This completes the proof.";
  - App. C states its O(M²) cost.
- **LaTeX and layout:**
  - all displays are punctuated;
  - subscripts are upright (e, in, s, a, tot, min, MM, AO, b, CI);
  - one epsilon glyph is used;
  - 0 overfull boxes;
  - floats appear on the page of their first citation or one page earlier (Fig. 6 is on p. 11 and first discussed on p. 12, which is acceptable in a two-column layout).
- **Bibliography:**
  - IEEE abbreviations, page ranges and months are used, except in [6] (S47);
  - the arXiv entries are formatted consistently, and their update to published versions is G17.

## 5. Deliberately not flagged (anti-sterilization, §1 and §4)

- **Authentic phrasing kept:** "it can be verified that", the first-person "we", "Following the derivation of (27), …" and "as in [16]".
- **l. 178, "which … where" chain:** it is mild. The related G25 (double "from") was not adopted in rev-11b, so no new item is raised.
- **Abstract, "outperforms the benchmark schemes":** this is the supervisor's template sentence, and it holds in the default setting. The A = 1.5λ exception is disclosed in V-D 1) and in the Conclusion; S27 makes the Conclusion's wording precise.
- **"near-optimal" (l. 399, 594):** cited, or quantified (0.09%).

## 6. Recommendation

1. **Fix first (Medium):** S12, S1, S3, S2, S28.
2. **Then (Low–Medium):** S23, S25, S29, S30, S4, S13, S14.
3. **The rest is Low or Optional.** S35 adds sentences, so it needs your approval, and the new number would be added to `verify_numbers.m`.
4. **Still reserved for you:** G2 and G17.

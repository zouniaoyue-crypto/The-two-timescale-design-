> **Superseded (rev-12c):** the current decision list is `review/rev12c_full_review.md`, which merges S1–S22 below with the full-manuscript items S23–S47.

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

---

# Part 2 (rev-12b): Full-text pass per SKILL.md, with emphasis on high-frequency words and logic

**Scope.** Part 1 reviewed only the 33 rev-11b revisions in context. This part covers the whole article (abstract → appendices, `cefc6e7`), in two ways:

- **Read.** I read the whole text once more, section by section, and checked each figure paragraph against the overview–breakdown–takeaway structure (§2.5).
- **Scans.** I ran automated scans for:
  - sentence-initial connectors per paragraph;
  - all 28 "only" and all 58 "which";
  - the hard-error patterns of §3–4;
  - equation punctuation and acronym/symbol definitions.

**No manuscript changes.** New items S12–S22 are logged as I269–I279.

## A. High-frequency word audit

| Word or pattern | Count | Assessment |
|---|---|---|
| Sentence-initial "Since" / "As" / "Hence" / "Moreover" | 23 / 17 / 14 / 11 | Spread over the paper. No paragraph opens two sentences with the same connector, except "Hence" twice at l. 648 [S15]. |
| "However" (incl. mid-sentence) | 5 | Twice in one paragraph (I ¶2, l. 76) [S14]. Otherwise one per paragraph. |
| "In contrast" / "Nevertheless" / "Consequently" / "Therefore" | 5 / 4 / 4 / 4 | Well distributed. |
| "whereas" | 14 | Twice in consecutive sentences in the Fig. 6(a) paragraph (l. 626) [S22, optional]. |
| "only" | 28 | 26 are strictly true. One contradicts the reported data (l. 618) [S12]; one has an ambiguous scope (l. 178) [S18]. |
| "which" | 58 | Most have a clear antecedent. Seven do not: l. 74, 76, 399, 416, 443, 567, 690 [S17], plus S9 (Part 1). |
| "so that" / "because" / "respectively" | 16 / 24 / 22 | Natural use for result clauses and parallel lists. Not flagged (anti-sterilization). |
| AI clichés and banned words (leverage, utilize, novel, delve, pivotal, crucial, comprehensive, notably, clearly, "in order to", "it is worth noting") | 0 | Clean. |
| Hard errors: ", that"; comma-joined "hence/thus/therefore"; "due to" + clause; "superior than"; "less" + countable noun; dB/dBm | 0 | Clean. The four "due to" all take noun phrases. |
| Displayed equations | all | Each ends with "," or "." or continues the sentence ("where …", "denote …", "is the …"). |
| Acronyms and symbols | — | Every acronym is defined before use. One symbol is used before its definition: q⋆ (l. 439) [S16]. |

## B. Logic verification (section by section)

- **Abstract.** The task-direct chain holds:
  - system and objective → difficulty → approximation and insight → algorithm and its purpose → result.
  - The claims match the body, once S2 is applied.
- **Introduction.**
  - Every factual claim is cited, and prior work is grouped by CSI assumption and timescale.
  - The gap converges to "remains unexplored". That claim is pending G2 (ICC 2026 FAS paper).
  - The contributions map one-to-one to the gaps.
- **Section II.**
  - The order is top-down, and every defined quantity is used later.
  - The feasibility condition (II-A) and the protocol benefits (II-B) close the loop with Section I.
- **Section III.**
  - The chain is labelled at every step: restriction (P2) → bound (17) → approximation (20), (27) → exactness limits (Proposition 1) → surrogate (P3).
  - I re-derived two results:
    - the strict concavity in α: f''(α) < 0 because |u/(1+αu)| < 1/α for u > 0 and < 1/(1−α) for −1 < u < 0;
    - the closed form α⋆ = 1/(1+√Ξ).
  - The only weak link is the concentration example (S1).
- **Section IV.**
  - The hardness is diagnosed precisely, and the coupling of variables is no longer given as a cause of nonconvexity.
  - KKT optimality is claimed only for the convex fixed-q subproblem; convergence only for the objective value.
  - Initialization, complexity and deployment are covered.
  - Gaps: the tie rule (S3), q⋆ (S16), "causes" (S5).
- **Section V.**
  - Every number is traced in `verify_numbers_rev8.txt`.
  - Mechanisms are explained with ρ₁, ξ₁, ψ and α⋆.
  - Logic issues: S12 (claim contradicted by its own numbers) and S13 (ambiguous benchmark reference).
  - Structure: the Fig. 5(b) paragraph ends with a detail after its takeaway [S19]. The Fig. 7(a) and Fig. 8(a) paragraphs end with numbers rather than a takeaway; this is noted only, not itemized, because adding takeaways would add content.
- **Section VI.**
  - Consistent with the abstract and Section V.
  - It uses the present perfect, whereas §2.6 recommends the simple past [S20, optional].
- **Appendices.**
  - Derivation steps re-checked: the trace identity for χ, the Cauchy–Schwarz bound, the unitary-invariance argument, and the dominated-convergence limit.
  - Two "which" antecedents (S17).

## C. Additional prioritized items (full text)

| # | Impact | Location | Original | Suggested revision | Rationale (rule) |
|---|---|---|---|---|---|
| S12 | Medium | V-C, l. 618 | "Specifically, its positions only decorrelate the LUs, whereas the proposed positions also exploit …" | "Specifically, its positions are optimized only to decorrelate the LUs, whereas …" | Claim contradicted by the paper's own numbers (§1, principle 4; absolute-word rule). Two sentences later the rate-oriented MA lowers ρ₁ from 0.98 to 0.83 as a side effect. |
| S13 | Low–Medium | V-D 1), l. 640 | "As $A$ increases, the gain of the proposed design over this benchmark grows to 26.2% …" | "… over the FPA with Eve-aware AN grows to 26.2% …" | Ambiguity: the preceding sentence names two benchmarks (the same pattern as O2, fixed at l. 642). |
| S14 | Low–Medium | I ¶2, l. 76 | "However, the antenna positions in these works …" plus "This sensing-assisted design, however, …" | First one: "Nevertheless, the antenna positions in these works …" | §2.2: avoid stacking identical contrast markers in one paragraph. |
| S15 | Low | V-D 3), l. 648 | "… (see Section III-D). Hence, the gain … decreases to 1.0% …" and "Hence, the proposed positioning is most beneficial …" | First one: "Accordingly, the gain …" | §4: structural monotony; "Hence" twice in one paragraph. |
| S16 | Low | IV-A, l. 439 | q⋆ first appears in "If $q^\star\in(0,q_{\max})$ …" without definition | "… obtained by maximizing $F^\star(q)$ over $0\le q\le q_{\max}$, where $q_{\max}\triangleq\ldots$, and a maximizer is denoted by $q^\star$." | Define every symbol before first use (CLAUDE.md; §2.2). |
| S17 | Low | l. 76, 399, 416, 443, 567, 690 | "(CI), which incurs …"; "… the AN, which is near-optimal …"; "… of $\bPhi(\bt)$ and $\bv(\bt)$, which allows …"; "… in (33), which is examined …"; "… that of LU 1, which represents …"; "… any unitary matrix, which is inherited by …" | l. 76: "… in each CI at a high operational complexity [16], …"; l. 399: "…, a split that is near-optimal …"; l. 416: "…. This rank-one structure allows …"; l. 443: "…, as examined in Section V-C"; l. 567: "…, i.e., in the challenging case discussed in Section I"; l. 690: "…, a property inherited by …" | Check every "which" for an unambiguous antecedent (supervisor rule; §3.2). l. 74 ("Eve, which is limited …") resolves by meaning and is left as is. |
| S18 | Low | II-A, l. 178 | "moving the MAs changes only the phases of the LoS paths, whereas their AoDs and amplitudes remain unchanged" | "moving the MAs changes the phases of the LoS paths but not their AoDs and amplitudes" | Scope of "only": it can be read as "nothing else changes", including the NLoS realizations. |
| S19 | Low | V-C, l. 624 | The paragraph ends with "For $\Ptot/\sigma^2\ge15$ dB, the Eve-aware AN reduces the AN power fraction of the FPA, …" after the takeaway "Thus, (33) explicitly links …" | Move the Eve-aware AN sentence before "In particular, $\alpha^\star=0.71$ …", so that the paragraph ends with its takeaway. | §2.5: overview–breakdown–takeaway. |
| S20 | Optional | VI, l. 653 | "This paper has investigated … we have shown … have developed … have shown" | "This paper investigated … we showed … developed … Simulation results showed …" | §2.6 tense convention. The present perfect is also common in IEEE; change only for strict §2.6 compliance. |
| S21 | Optional | II-A, l. 176 | "Positions that satisfy both conditions exist if, e.g., …" | "Positions in $\mathcal C$ that satisfy the minimum-distance requirement exist if, e.g., …" | Clarity: "both conditions" refers back to requirements never called conditions. |
| S22 | Optional | V-C, l. 626 | "…, whereas that of the FPA decreases …" then "…, whereas the optimized AN power fraction is close to zero …" | Second one: "…, while the optimized AN power fraction is close to zero …" | Variety (§4); low priority. |

## D. Overall assessment after the full-text pass

- **No Major item, and no hard grammar or unit error.**
  - No AI clichés.
  - Connector use is varied and natural.
  - The author's voice ("we", "it can be verified that") is preserved, as §1 requires.
- **Remaining logic issues** are local and fixable within a sentence: S1, S2, S3, S12, S13.
- **Recommended for the next round:** S1–S4, S12–S16 and S18. The rest are low-priority or optional.
- **Pending your decision:** G2 and G17.

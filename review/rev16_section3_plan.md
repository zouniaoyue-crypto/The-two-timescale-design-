# Rev-16: Section III and Appendix — analysis of the author's annotations and unified revision plan

**Sources**
- `Section_III.pdf`: 41 annotations.
  - C1–C38 are on Section III (pp. 1–3).
  - C39–C41 are on the Appendix titles (pp. 11–12).
  - The PDF shows the rev-14 build. Reference numbers below follow the current manuscript.
- Author's message during this round:
  - Replace "precoder/precoding" with "beamformer/beamforming" in the entire text.
  - Rename r_m and r_e to y_m and y_e.

**Red marks.** All changes made in this round are in red. The rev-14 and rev-15 marks are kept.

## 1. Holistic plan

**P1. Section III follows the problem-solving chain (P1) → (P2) → approximations → (P3), then the insights** (C35, C38).
- *New order:*
  - **III-A, ZF Beamforming and Null-Space AN:** the design, the long-term power allocation, and (P2).
  - **III-B, Ergodic Rate of the LUs:** condensed.
  - **III-C, Ergodic Wiretap Rate of Eve:** the core derivation.
  - **III-D, Approximate ESSR Maximization Problem:** (P3).
  - **III-E, Secrecy Mechanisms of the MAs:** moved after (P3).
- *Why the insights come after (P3):* the approximation chain now ends directly in (P3). The mechanisms are then read off the objective of (P3), and they lead into Section IV, which uses the correlations (29)–(30).
- *Conclusions of III-E echoed later:*
  - LU decorrelation → the rate-oriented benchmark in V-A.
  - The two Eve-related mechanisms → the V-C mechanism evidence.
  - Single LU → V-D (M = 1).
  - Constant-term gain and α* → V-C, Fig. 5(b) and IV-A.
  - κ_e = 0 → V-D.
- *Not echoed later:* nothing that remains. The explicit d(t) for M = 1 is removed; the rest is shortened.

**P2. The novelty is the Eve approximation, so the LU approximation is cited rather than re-derived** (C20, C21, C30).
- III-B keeps only what later parts use:
  - the decomposition (17) and Φ(t) (18), used in III-C, Section IV and the appendix;
  - R̂_m and η_m (19), with the approximation attributed to [16], [17] and [23];
  - one sentence on the high-SNR error log₂(N/(N−M)), used in V-B and III-D;
  - the bound (20), used in Section IV for convergence, in III-E and in V-D.
- Removed: Jensen's display, the Wishart inverse-mean formula, the Rayleigh special case and the long accuracy argument.
- III-C presents the derivation of c_m and d as the main contribution:
  - the conditional means (22)–(23);
  - the ratio-of-means step in display (25);
  - the trace calibration in words, with the result (26).

**P3. Appendix titles state what is proven** (C39–C41).
- A: "Proof of (22) and (23)".
- B: "Proof of Proposition 1". It also contains the algebra of the calibration behind (26), which the proof uses.
- C: "Derivation of the Gradient in (45)". C computes expressions rather than proving a statement, so "Derivation" is the accurate IEEE term. This is a deviation from the "proof of xxx" note, explained in the report.

**P4. Systemic issues (author's Part II), manuscript-wide**
- *Inline equations:* complex inline math is moved to displays, replaced by words or deleted.
  - Densest places before revision: III-C (23 complex inline expressions), III-B (11), App. B (30), IV-A (13), IV-B (21), App. C (7).
  - New displays: (21) X_m and Y; (25) the ratio of means; (35)–(36) F_m and η_e,m; (46) η̇_m and η̇_e,m; the sums in (41)–(42); (54) the LoS-dominant limit in App. B; the complexity expression; the V-A Eve-aware AN covariance.
- *Over-rigor removed:*
  - full rank and well-definedness of w̄_m;
  - the second-equality justification of (14);
  - the "neither upper nor lower bound" clause;
  - the double-counting counterfactual;
  - the conditional variances in App. A;
  - the strict-concavity inequality chain and the "continuous, strictly decreasing, unique" multiplier argument in IV-A;
  - explicit bound and grid-period formulas;
  - the justifications of (a2) and (a6) in App. C.
- *Kept:* statements that later sections rely on.

## 2. Item-by-item decisions

| # | Annotation | Analysis | Decision |
|---|---|---|---|
| C1 | "Precoding" → beamforming? | The author's message this round decides it. | Replaced in the entire text: "ZF beamforming", "beamforming vector(s)"; Fig. 2 labels too. |
| C2, C5, C6, C17 | "precoding", "precoder", "precoders" | Same as C1. | Same as C1. |
| C3, C11, C13, C16 | "ZF-AN design" coined | Agreed: a coined label. | Removed everywhere: "ZF beamforming with null-space AN", "this design". Section III title: "Transmission Design and Ergodic Secrecy Rate Approximation". |
| C4 | "yields tractable SINRs …" redundant | Agreed. | Deleted. |
| C7 | Full rank, well-definedness, h_iᴴw̄_m = 0: too detailed | Common knowledge for ZF. | "…is the normalized ZF beamforming vector, which eliminates the inter-user interference." |
| C8 | "as in [5], [27]": active voice, cite later | Agreed. | "Moreover, we transmit the AN isotropically in the null space of Hᴴ(t) [5], [27], i.e., Σ = qP⊥, …" |
| C9 | AN interference and power: logic and tone | The two consequences of Hᴴ P⊥ = 0 and tr(P⊥) = N − M should be read at once. | "…the AN causes no interference to the LUs, and its total power (N−M)q is the same in every CI." |
| C10 | Isotropic vs Eve-steered AN: logic and tone | — | "Unlike the AN steered toward the LoS component of Eve, which is considered as a benchmark in Section V-A, the isotropic AN does not rely on the CSI of Eve and thus also degrades eavesdroppers unknown to the BS." |
| C12 | Why is the power not optimized per CI but jointly with t? | The text gave no reason. Per-CI adaptation cannot evaluate the information leakage without the instantaneous CSI of Eve, and it would require an optimization in each CI. | "Since the information leakage in each CI cannot be evaluated without the instantaneous CSI of Eve, we adopt a long-term power allocation. Specifically, … optimized jointly with t based on the statistical CSI, whereas … updated in each CI. Hence, no optimization is required in each CI." |
| C14 | "restricted" → reduce? | (P2) is a special case of (P1). "Reduces to" would wrongly suggest equivalence. | "Adopting this design in (P1), we obtain the following problem:". The lower-bound sentence stays. |
| C15 | "R_m^sec(t,p_m,q) denotes (9) with …" not intuitive | — | The ergodic rates are named R_m(t,p_m) and R_e,m(t,p_m,q) right after (14)–(15). The objective of (P2) is written explicitly as Σ[R_m(t,p_m) − R_e,m(t,p_m,q)]⁺, so the "where" clause disappears. The notation matches R̂_m(t,p_m) and R̂_e,m(t,p_m,q) later. |
| C18 | "approximated" → obtained? | The results are approximations; "obtained" alone would overstate them. | "closed-form approximations of R_m(t,p_m) and R_e,m(t,p_m,q) are obtained in Sections III-B and III-C". |
| C19 | "in this quantity" | Vague antecedent. | The sentence is removed with Jensen's display (C20). |
| C20, C21 | LU approximation already in Zheng and Hu: keep only what is needed; focus on Eve | Agreed. (19) is equivalent to [16, Sec. IV-A]. | III-B condensed to (17)–(20) plus one cited sentence and one error sentence (see P2). |
| C22 | "ZF direction" correct? | Informal. | "w̄_m" (the normalized ZF beamforming vector). |
| C23 | "AN subspace" correct? | Imprecise. | "P⊥" (the null space of Hᴴ(t)). |
| C24 | "g(t) \| H(t) ~ CN(…)" correct? | The notation is correct but heavy. Since g̃ is independent of H(t), the conditioning carries no information. | Main text: "Since g̃ is independent of H(t), the conditional means … are given by (see Appendix A)". The distribution is stated in words in Appendix A. |
| C25 | "Hence, the conditional means … (see Appendix A)" | Linked to C24. | Rewritten as in C24. |
| C26 | "them … their" colloquial | Agreed. | "by replacing X_m and Y in (15) with E{X_m} and E{Y}, respectively". |
| C27 | Strike-out of the concentration example | Agreed. | Deleted. The appendix variances that supported it are removed too. The general moment formula stays, because Section V-D uses it. |
| C28 | "defined similarly to ζ_m" | ζ_m is now defined in III-B; a direct definition is clearer. | "where ζ_e ≜ β̃_e/σ_e²". |
| C29 | "i.e., the average LoS energies …" unnecessary | Agreed. | Deleted: "E{X̄_m} and E{Ȳ} … have no closed-form expressions." |
| C30 | Scaling invariance: update with the LU part; it would highlight the innovation | Agreed. | Kept as the first step of the Eve derivation, building on (17)–(18) of III-B. It is followed by the explicit ratio-of-means display (25). |
| C31 | "In Appendix B": where defined? | The appendix was named as the subject of a sentence before its role was clear. | Main text describes each step and refers to "(see Appendix B)" only for the calibration algebra. |
| C32 | Reorganize the description of the approximation steps | — | Three clear steps: (i) scaling invariance → L(t)+H̃ with mean Gram matrix Φ(t); (ii) replace its inverse by Ω(t); (iii) ratio of means for E{X̄_m} (display (25)), and trace calibration for E{Ȳ} (result (26)). |
| C33 | "Without this calibration … counted twice …" redundant | Agreed. | Deleted from the main text. The appendix states the calibration constructively. |
| C34 | Proposition 1: re-present from the appendix results | The statement mixed range, exactness and asymptotics in one paragraph and did not give the exact values. | Three sentences. (i) Range: c_m(t), d(t) ∈ [0, N], as for the exact values. (ii) Exactness for κ_m = 0 ∀m: c_m = E{X̄_m} = 1 and d = E{Ȳ} = N − M. (iii) Vanishing errors as κ_m → ∞ with fixed ratios κ_m/κ_1 > 0, for linearly independent LoS components. Then one interpretation sentence: exact for Rayleigh LUs, asymptotically exact for LoS-dominant LUs. The appendix proof has matching headings: Range, Rayleigh fading, LoS-dominant LUs. |
| C35 | III-D (mechanisms): placement, clarity, echoes | See P1. | Moved after (P3) as III-E. Shortened as follows. "Referred to as the rate-oriented MA design" is dropped (V-A names the benchmark). ρ_m is defined where first used. The explicit d(t) for M = 1 becomes "a decreasing affine function of c_1(t)". The inline formulas and the second-derivative remark are removed. All conclusions are echoed (P1). |
| C36 | Strike-out "in R̂_m^sec" | Agreed. | Deleted. |
| C37 | Strike-out of the reason for dropping [·]⁺ | Agreed. | "where the operator [·]⁺ is dropped without loss of optimality." |
| C38 | Surrogate justification: remove redundancy, keep the core | "(P3) differs from (P2) only by the approximations" is redundant. | "Unlike (P2), (P3) depends only on the statistical CSI. As the LoS components of the LUs dominate, the error of (19) approaches a constant independent of t in the high-SNR regime, and those of (25) and (26) vanish by Proposition 1. Hence, (P3) is a suitable surrogate of (P2) for designing the antenna positions, as confirmed in Section V-B." |
| C39 | App. A title → "proof of xxx" | (22) and (23) are exact identities. | "Proof of (22) and (23)". |
| C40 | App. B title → "proof of xxx" | — | "Proof of Proposition 1". The calibration algebra behind (26) is placed at its start. |
| C41 | App. C title → "proof of xxx" | App. C computes derivatives; it does not prove a statement. | "Derivation of the Gradient in (45)". Explained in the report; it can become "Proof of (45)" if preferred. |

## 3. Author's decisions received during this round

- **"precoder/precoding" → "beamformer/beamforming" in the entire text.** This covers the abstract, introduction, Sections II–V and the Fig. 2 labels. The figure exports in `manuscript/figure/` are regenerated.
- **r_m, r_e → y_m, y_e.** Note that y_n is also the y-coordinate of the n-th MA in Section II. The index letters m and n distinguish the two. The report offers to rename the MA coordinates if a strict one-symbol-one-meaning rule is preferred.

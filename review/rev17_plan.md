# Rev-17: Section III-D/E, Section IV and Section V — analysis of the author's annotations and unified revision plan

**Sources**
- `main_preview.pdf` (rev-16 build) with 35 annotations, D1–D35 below, numbered in reading order:
  - p. 3: footnote 3.
  - p. 5–6: Sections III-C to III-E and IV-A.
  - p. 8: Algorithm 2 and the complexity analysis.
  - p. 9: Section V-A and Figs. 3–4.
  - p. 11: Fig. 5(b).
- Author's macro-level issues M1–M3 (Part II of the request).
- Equation numbers in this plan follow the **new** manuscript unless marked "old".

**Red marks.** All changes of this round are red. The rev-14 to rev-16 marks are kept.

## 1. Macro-level issues

### M1. Appendix A: expand, merge or promote?
- *Content:* old App. A derives the conditional means (22)–(23) in five lines. It applies the moments of the squared magnitude of a complex Gaussian variable to the projections of g(t) onto w̄_m and the null space.
- *Expansion:* not justified. The computation is standard, and longer text would be padding, which the author asked to avoid in rev-16.
- *Formal statement:* justified. Equations (22)–(23) are exact and specific to ZF beamforming with null-space AN. They are the step that reduces the randomness of the leakage and of the AN power of Eve from (g̃, H(t)) to H(t) alone, and the whole approximation of Section III-C builds on them.
- *Decision:* new **Lemma 1**, with its proof in the main text, right after the lemma.
  - *Statement:* for a given H(t), 2X_m/β̃_e and 2Y/β̃_e are noncentral chi-square with 2 and 2(N−M) degrees of freedom and noncentrality parameters 2κ_eX̄_m and 2κ_eȲ.
  - *Consequences:* the lemma gives the conditional means (22)–(23). It also gives the variance used in Section V-D to explain the U-shape of the steered-AN benchmark in Fig. 8(b), which previously cited App. A.
  - *Environment:* a lemma rather than a proposition, because the result is auxiliary to Proposition 1 and (28).
  - *Appendix:* App. A is deleted.
- *Definitions:* β̃_e, X̄_m and Ȳ are now defined before the lemma.

### M2. Moving Appendix C (gradient) into Section IV
- *Assessment:* appropriate.
  - The gradient is an integral step of Stage 2 (MM refinement).
  - Its derivation exploits the rank-one structure (42)–(44), which is already in Section IV-B.
  - It also shows why every gradient evaluation needs only O(M²) operations, a property the complexity analysis relies on.
- *Restructured Section IV-B:*
  1. Rank-one structure.
  2. Stage 1 (grid search).
  3. **Gradient of F(t_n)** (new item):
     - (46)–(47) chain rule (top-down);
     - (48)–(50) derivatives of l_n, v and Ω via the rank-one terms;
     - (51)–(55) derivatives of ω_m, τ_m, tr(Ω), vᴴΩv and v̌;
     - (56)–(57) derivatives of c_m and d, obtained by differentiating (26) and (27) directly. The calibration factor χ of the appendix is no longer needed in the main text.
  4. Stage 2 (MM refinement).
- *Layout:* every line fits the column width, as in the old appendix, so no two-column (figure*) equation is needed. Arguments are omitted once, with an explicit sentence, as already done in IV-A.
- *Related enrichment in IV-A:* "By the KKT conditions" before the stationarity condition (40) is replaced by its actual basis. The envelope theorem gives the derivative of F*(q) as the q-derivative of the Lagrangian of (P3.1). (40) is unchanged.
- *Appendix:* App. C is deleted. A single appendix remains, "Proof of Proposition 1", typeset as "Appendix" without a letter.

### M3. Percentages in Section V
- *Before:* 41 percentages, on lines 587–670 of the rev-16 source.
- *Kept (10), at key points:*
  - the headline gains at the default setting: 14.8%, 19.1% and 31.1%;
  - the robustness results, which have no figure: 10.3%, 21.8% and 3.0%;
  - the single-LU gain: 77.2%;
  - the gains at the largest Rician factor, which have no figure: 19.3% and 49.4%;
  - the gain at the largest κ_e: 17.0%.
- *Rewritten qualitatively (31):*

| Old line | Old text | New text |
|---|---|---|
| 587 | 0.04% (grid halving) | "a finer grid yields a negligible ESSR improvement" (sentence shortened, see D26) |
| 589 | 0.55% (standard error) | sentence deleted (D29) |
| 614 | 95%, 99% of the increase | "attains most of its increase within three iterations and converges within about 15 iterations" |
| 616 | within 0.1% | "almost the same average objective value" |
| 620 | 0.09% | "only marginally" |
| 642 | 10.1% | "improves the ESSR of the FPA but remains below both MA designs" |
| 644 | 11.7%, 9.7%, 4.4% | "still outperforms the rate-oriented MA" (3.0% kept) |
| 650 | 58.9%, 121.1%, 30.5–31.2% | "more than doubles the ESSR at 30 dB"; "clearly outperform the FPA" |
| 662 | 0.9%, 26.2% | "comparable" (the 0.15 bps/Hz difference is within two standard errors); "increasingly outperforms" |
| 664 | 70.9% → 1.5% | "decreases with N and becomes marginal for N = 16" |
| 666 | 84%, 50% | AN power fractions 0.84 and 0.50 (same unit as Fig. 5(b)) |
| 666 | 35.6%, 30.7%, 2.6%, 64.4%, 60.1% | qualitative statements; the trend for M ≥ 3 is checked in verify_numbers |
| 668 | 2.8%, 31.5% | "slightly below"; the gain over the steered AN is dropped |
| 670 | 1.0%, 5.2%, 16.6–20.4% | "becomes marginal"; "falls below"; "outperforms ... over all the considered κ_e" |

- *Not affected:* rates in bps/Hz and the mechanism metrics ρ_1, ξ_1, ψ are absolute quantities, not percentages, and stay.

## 2. Item-by-item decisions

| # | Annotation | Analysis | Decision |
|---|---|---|---|
| D1 | Footnote 3 (feasibility of (P1)): "redundancy" | Agreed. Section V-D gives the smallest region size directly. | Deleted. |
| D2 | "+" in "L(t) + H̃ in (17)": is this a mistake? | Not a mistake. By (17), H(t) is L(t)+H̃ with its columns scaled by B^{1/2}, and w̄_m and P⊥ are invariant to that scaling. The line break after "+" and the compressed wording made it look like a typo. | Reworded so that the reason is stated explicitly. The sum is typeset unbreakable. |
| D3 | "≜ c_m(t)": consistent with (26)? | Agreed. d(t) is written "E{Ȳ} ≈ d(t) ≜ …". | Split into the ratio-of-means display (25) and "E{X̄_m} ≈ c_m(t) ≜ …" (26), the same form as (27) for d(t). The identities that make (25) closed-form move from the appendix to one sentence. |
| D4 | "where the argument is omitted": do not omit | Agreed. | All arguments are written in (25)–(26). The clause is deleted. |
| D5, D6 | "This mechanism is the only one exploited by the MA design in [17], which maximizes …" | The comparison with [17] interrupts the mechanism analysis. It belongs to the benchmark discussion, which already makes it (V-A, V-C). | Deleted from III-E. |
| D7 | "i.e." before "if the LoS component of Eve is orthogonal …": direct statement | Agreed; applied to all 21 "i.e." in the paper (see S2). | "… if the LoS component of Eve is orthogonal to those of all the LUs with κ_m > 0, which yields v(t) = 0." |
| D8 | κ_e = 0 sentence not understood | The logical steps were missing. | ξ_m(t) = 1 and ψ(t) = N−M, so (28) does not depend on t. Eve's channel then has no LoS component for the MAs to exploit, and they enhance secrecy only by decorrelating the LUs. |
| D9 | "(25) reduces to": add M = 1? | Agreed. The condition is stated several lines earlier. | "For M = 1, (26) reduces to". |
| D10 | "Hence, if κ_1 > 0 and κ_e > 0, …": does it convey the core message? | The core message is the mechanism: a smaller ρ_1 lowers the leakage and raises the AN power received by Eve. The sentence stated only monotonicity. | Rewritten to state the mechanism, then the conclusion: ρ_1(t) = 0 maximizes the approximate secrecy rate. |
| D11 | "Therefore, unlike the ergodic rate, …" | The author's suggested meaning is adopted. | "Therefore, the MAs can enhance the ergodic secrecy rate even if there is only a single LU." |
| D12 | "into" | "Gain insight into" is idiomatic, but the sentence is vague. | Opening rewritten: "To reveal how the antenna positions affect the optimal AN power, …". |
| D13 | "information–AN": coined | Agreed. | Removed. α is defined as the fraction of the transmit power allocated to the confidential signals. |
| D14 | High-SNR slope and concavity not understood | The previous text asserted concavity ("it can be verified") without the structure behind it. | The secrecy rate of an LU is rewritten in the equivalent form (33) = log₂(P_tot η_m/M) − log₂(1/α + Ξ_m/(1−α)) + o(1). The first term gives slope M and depends on t only through η_m. The second term is the loss due to eavesdropping; its sum over the LUs is strictly convex in α, because 1/α + Ξ_m/(1−α) is log-convex [Boyd2004]. Its minimizer α* is the unique root of (34), written in an equivalent simpler form. |
| D15 | When does Ξ_m(t) = Ξ hold? | Two cases matter: a single LU, and κ_e = 0. With κ_e = 0, ξ_m = 1 and ψ = N−M give Ξ_m = 1/M for all m. | "If Ξ_m(t) = Ξ for all m, e.g., for M = 1 or κ_e = 0, (34) yields α* = 1/(1+√Ξ)". |
| D16 | "In particular, M = 1 and κ_e = 0 … less power is required for the AN" not understood | The monotonicity argument was implicit. | Explicit chain. The left-hand side of (34) increases with each Ξ_m(t), so α* decreases as Ξ_m(t) increases: more leakage relative to the AN power received by Eve requires more AN power. The MAs reduce Ξ_m(t) through c_m and d, so they need less AN power (confirmed in V-C). The case M = 1, κ_e = 0 recovers the equal split of [5]. |
| D17 | "(34a)": either (34) or (34b) | Correct. The constraint line was unnumbered. (P3) had the same issue: "(28a)" with no (28b). | (P3.1) and (P3) each get a single equation number. |
| D18 | "For a given q, however, …": is a contrast appropriate? | The relation is a concession (nonconvex overall, but solvable for fixed q), not a contrast. | "Although (P3.1) is nonconvex in general because …, the optimal p for a given q can be obtained in semi-closed form …". |
| D19–D22 | N_MM and N_AO as inputs and stopping rules | Agreed. Iteration caps are an implementation safeguard and are uncommon in IEEE papers. | Removed from Algorithm 2 (inputs, lines 9 and 14) and from the text. Tolerances only. |
| D23 | Complexity expression: incorrect presentation | The expression was broken inside the O(·) and read "N N_MM" with two juxtaposed N's. N_AO and N_MM were caps, not counts. | One numbered line with the dominant terms: O(N_AO N(\|G\|(M²+N) + N_MM N_δ(M²+N³))). N_AO, N_MM and N_δ are redefined as the (average) numbers of iterations. |
| D24 | Fig. 3: lines for simulation and markers for closed form? | The prevailing IEEE convention, followed by Fig. 3, is lines for analytical or closed-form results and markers for Monte Carlo results. An analytical expression is a deterministic function of the swept parameter. A Monte Carlo result is a statistical estimate at discrete points. Agreement shows as markers on the lines. | Kept, as stated in the caption. Analysis given in the report. |
| D25 | Fig. 4: add MM only (N = 8) at 10 dB? | Agreed. Each SNR then has its MM-only reference, and the V-B statement covers both SNRs. Cost: 100 extra runs of about 2.5 s each. | Added (blue dotted). fig4_convergence.m computes it for both SNRs; extra_fig4_mm10.m adds it to the existing results. |
| D26 | Grid paragraph: too many details | Agreed. | One clause: spacing λ/10, finer grids give a negligible improvement. Phase-period bound and \|G\| = 1681 removed. |
| D27, D28 | "N_MM = 20", "N_AO = 50" | As D19–D22. | Removed. The code keeps both caps as safeguards (see the report). |
| D29 | Standard-error paragraph: is it Fig. 3? Why ESSR? Fig. 3(b) LU gap? How is 0.55% obtained? | Not a description of Fig. 3. It gave the statistical precision of the ESSR averages of Figs. 5–8 (sample standard deviation over the 100 AoD realizations divided by √100, relative to the mean). It is easily misread. | Standard-error sentence deleted. The paragraph now describes only how the rates are evaluated. The Fig. 3 discussion (V-B) now goes LUs → Eve → ESSR and explains the LU gap: the bias predicted in III-B, which hardly depends on the antenna positions. |
| D30 | Benchmark introduction: readability | One sentence carried two purposes. | Two short lists. "The first three schemes optimize the power allocation by Algorithm 1 but differ in the antenna positions or the AN direction:" … "The other two schemes evaluate the gains of the power allocation and the AN, respectively:". |
| D31 | Steered-AN bullet not readable; formula mixture | — | Rewritten as what the scheme does, then why ψ changes in words. |
| D32 | "Eve-aware": proper noun? | No, a coined label. | "FPA with steered AN" in text, captions and figure legends (Figs. 5, 7, 8). It describes the definition: the AN is steered toward the LoS component of Eve. |
| D33 | Σ = (N−M)qP⊥ḡḡᴴP⊥/Ȳ: incorrect presentation | Dividing a matrix product by a scalar defined elsewhere is hard to read. | Σ = (N−M)q ū(t)ūᴴ(t), with ū(t) ≜ P⊥ḡ(t)/‖P⊥ḡ(t)‖, inline. |
| D34 | ψ(t) replaced by (N−M)(κ_e d(t)+1): not understood | The derivation was compressed into one clause. | "Compared with the isotropic AN, the steered AN increases the LoS part of the AN power received by Eve by a factor of N−M. Accordingly, ψ(t) in (28) is replaced by (N−M)(κ_e d(t)+1) in its power allocation." |
| D35 | Fig. 5(b): keep only the proposed prediction line? | Feasible. The text states the agreement for all four schemes (at most 0.013) and quotes α* of the FPA. | Only the proposed design's dotted line is kept. Caption and V-C text updated. The Fig. 6(a) sentence no longer points to the FPA line. |

## 3. Same-type changes beyond the annotations
- **S1:** single equation numbers for (P3) and (P3.1) (with D17).
- **S2:** all 21 "i.e." are replaced by direct statements (with D7).
- **S3:** "Eve-aware" → "steered" everywhere: text, captions, legends, and comments in the code (with D32).
- **S4:** "information signal" → "confidential signal" (III-E), the term used in IV-A.
- **S5:** the rate-oriented MA bullet now refers to (19) instead of an inline sum.

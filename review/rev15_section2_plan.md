# Rev-15: Section II — analysis of the author's annotations and unified revision plan

**Source.** `section_II_review.pdf` contains 45 annotations. Reference numbers below follow the current manuscript, not the older numbering in the annotated PDF. B1–B45 below follow their order in the PDF.
- B1–B10 are on p. 1.
- B11–B37 are on p. 2.
- B38–B45 are on p. 3.

**Scope.** This round covers Section II only. A few same-type wording issues elsewhere are also fixed (Section 3).

**Red marks.** Changes made in this round are in red. The rev-14 marks are kept, as the author asked.

## 1. Holistic plan

**P1. Reorder Section II along the modeling logic** (B37, B36/B41, B45).
- *Old order:* II-B (protocol) came before the signal model.
  - The protocol and Fig. 2 used "precoders and AN" before II-C defined them.
  - They also previewed solution choices made only in Section III: "ZF precoding and null-space AN", "powers" and "long-term power allocation".
  - The sentence before (P1) then restated the timescales. It therefore read like a solution step.
- *New order:*
  - **II-A, MA-Enabled Secure Multiuser Downlink System:** geometry, channels, and all CSI assumptions.
  - **II-B, Signal Model and Ergodic Secrecy Rate.**
  - **II-C, Two-Timescale Protocol and Problem Formulation:** the protocol (Fig. 2) comes right before (P1).
- *Why the protocol can come before the problem:* the protocol is part of the model. It fixes which variables are long-term (t, from statistical CSI) and which are short-term (precoding vectors and AN covariance, per CI). (P1) formalizes exactly this structure.
  - The protocol now uses only quantities that are already defined.
  - Neither the protocol nor Fig. 2 names ZF, null-space AN or the power allocation. Section III-A introduces them, and it already states that the power allocation is fixed within a frame and optimized together with t.

**P2. Explain each constraint where it appears** (B3, B5, B21, B42).
- The following move from the model to the text after (P1):
  - the maximum transmit power;
  - why (11b) must hold for every realization;
  - the minimum distance and its coupling motivation.
- The feasibility condition becomes a footnote. The footnote also defines UPA, which Section V uses.

**P3. State the CSI assumptions once, at the end of II-A** (B12, B13, B16, B17, B18).
- The assumptions: statistical CSI of the LUs and Eve; instantaneous CSI of the LUs; unknown instantaneous CSI of Eve.
- One sentence in the main text explains why statistical CSI of Eve is a practical assumption for a passive Eve.
- Perfect estimation, and the pilot/TDD acquisition detail, go to a footnote.

**P4. Shorten and sharpen** (B1, B6–B9, B14, B15, B19, B24–B34, B40, B43, B44).
- One idea per sentence; no nested which/where chains; no examples in the main text.
- The undefined, clashing symbol N_CI is removed.
- Equation (9) now defines the ergodic rates. Equation (10) displays the ESSR. Equation numbering is unchanged.
- The difficulty statement and the roadmap are shorter.

## 2. Item-by-item decisions

| # | Annotation | Analysis | Decision |
|---|---|---|---|
| B1 | First sentence carries too much; comma before "in the presence"? Necessary? | Four entities are packed into one sentence. Eve is necessary, but it can stand alone. | Split. "…we consider a multiuser downlink system, where a BS equipped with N MAs serves M single-antenna LUs. A single-antenna passive Eve attempts to intercept the signals intended for the LUs." |
| B2 | "To transmit AN in the null space…": purpose revealed too early? | Yes. AN and its null space appear only in Section III, which also shows why N > M is needed (tr(P⊥) = N − M). | "We assume N ≥ M+1." No purpose clause. |
| B3 | Minimum distance here or with the problem? | It is a constraint of (P1), and its motivation belongs to the constraint. | Moved after (P1): "(11d) separates any two MAs by at least D_min to mitigate their mutual coupling." D_min is defined there. |
| B4 | Strike-out ", and the residual coupling is neglected" | Agreed. | Deleted. |
| B5 | Feasibility sentence redundant? | Not essential to the model, but it answers a likely reviewer question: is (P1) feasible? It also defines UPA. | Moved to a footnote at (11d), worded as feasibility of (P1). |
| B6 | "changes the phases… but not their AoDs or amplitudes": precise? too absolute? | [7] derives this from the far-field condition. It is a modeling approximation, not an exact fact. | "…the far-field condition holds. Under this condition, the AoDs and the amplitudes of the LoS paths are approximately identical for all positions in C, whereas their phases vary with the antenna positions [7]." |
| B7 | "differs from that from" | The double "from" is hard to read. | "…differs by tₙᵀaₘ from that for the origin of C [7]." |
| B8 | Nested "which results in …, where λ …" | — | Three short sentences: distance difference; phase difference (with λ); hence the LoS vector (1). |
| B9 | "follows Rician fading and is given by": can be better | — | "Following [17], [18], we model the channel from the BS to the m-th LU as a Rician fading channel, i.e.," |
| B10 | "large-scale fading coefficient" or "path loss"? | Both are used. "Path loss" is the usual term in MA and Rician-model papers, and it is shorter. | "path loss" (also in the CSI paragraph). |
| B11 | NLoS independence: significance? necessary? academic tone | Necessary. With it, h_m(t) and g(t) are complex Gaussian with mean given by the LoS components and covariance independent of t. Hence t affects the statistics only through the LoS components, which is the premise of a statistical-CSI-based design of t. | Two sentences: assumption (citing [17], [18]), then its consequence. "Consequently, the channel statistics depend on the antenna positions only through the LoS components." |
| B12 | Statistical-CSI listing too detailed | The parameter sets repeat symbols that were just defined. | "The path losses, the Rician factors, and the AoDs constitute the statistical CSI, which varies much more slowly than the NLoS components H̃ and g̃." |
| B13 | "These parameters" (highlight) | Vague subject. | Removed by the rewrite in B12. |
| B14 | "Hence": no causality | Agreed. The sentence states properties of the protocol, not consequences of the previous sentence. | Rewritten as a comparison with the instantaneous-CSI-based designs of Section I. |
| B15 | Pilots and TDD reciprocity: too detailed | The main text needs only "the BS estimates H(t)". | Main text: "In each CI of the frame, the BS estimates H(t) and adapts the precoding vectors and the AN covariance matrix to it." The acquisition detail is in the footnote of B18. |
| B16 | Why only Eve's statistical CSI (practical); link with the last sentence of the next paragraph | Agreed. The two CSI statements were split across paragraphs. | One CSI paragraph (P3): the assumption, then "This assumption on Eve is practical, because a passive Eve does not transmit pilots for estimating its instantaneous CSI, whereas its statistical CSI can be obtained, e.g., from …". The old Eve footnote is merged into this sentence. |
| B17 | "can be readily obtained" better? | "Readily" claims that acquisition is easy. For a passive Eve it may be costly (sensing, location data), and a reviewer can challenge this. | Kept "can be obtained". |
| B18 | Perfect-CSI sentence repeats an assumption | Agreed (P3). | Merged into the CSI paragraph. Footnote: "The instantaneous CSI of the LUs can be estimated from uplink pilots in each CI by exploiting the channel reciprocity of time-division duplexing, and it is assumed to be perfect for ease of exposition." |
| B19 | Benefits sentence: logic, academic tone, conciseness | — | "Unlike the instantaneous-CSI-based designs in Section I, this protocol moves the MAs once per frame instead of in each CI and requires the CSI of the LUs at the current antenna positions instead of over the entire region C. Moreover, since H(t) is estimated after the antenna movement, it is not outdated by the movement delay." |
| B20 | "precoding vector" or "beamforming vector"? | Both are used in the literature. The paper uses "ZF precoding" and "precoding vector" throughout, and switching in Section II would make it inconsistent. | Kept "precoding vector". The same-type "precoder(s)" occurrences are unified (B35, B39, III-A). |
| B21 | Power constraint: explain after the problem? | Agreed (P2). | Removed from the signal model. "P_tot is the maximum transmit power at the BS" now follows (P1). |
| B22, B23 | Is y_e (y_m) the common symbol? | y is common. Here, however, y_n is already the y-coordinate of the n-th MA, so y_1, y_2, … would have two meanings. Y and Ȳ also denote the AN power gains of Eve (III-C). | Kept r_m and r_e (r for "received"). |
| B24 | Strike-out ", e.g., via multiuser detection" | Agreed. A footnote is not needed either. | Deleted. [26] still supports the assumption. |
| B25 | Strike-out "Because the BS does not know the receiver structure…" | Agreed. "We consider the worst case" is self-contained. | Deleted. |
| B26 | Convey "Eve has strong decoding capability; worst case" | The concrete capability (canceling the other LUs' signals) is more precise than "strong". | "We consider the worst case for secrecy, where Eve can cancel the signals of the other LUs before decoding sₘ [26]." |
| B27 | "for sₘ" unclear | — | "In this case, the SINR of Eve for decoding sₘ is given by". |
| B28 | "upper-bounds … when it treats …": already a fact | Agreed. | "…which upper-bounds the SINR of Eve obtained by treating the signals of the other LUs as interference." |
| B29 | "message" or "information"? | "Confidential message" is the standard term in wiretap coding (Wyner [1]): a message is encoded into a codeword. "Information" is not used in this sense. | Kept "message". |
| B30 | N_CI undefined? overlaps with N | It was defined in the old II-B, but it reuses the letter N. Its value is never used. | Symbol removed: "many CIs" in the text and "Last CI" in Fig. 2. |
| B31 | "coding scheme" accurate? | The point is achievability, not a specific scheme. | "…the ergodic secrecy rate … is achievable for the m-th LU [24], [26]." |
| B32 | Ergodic-rate paragraph: logic and redundancy | It mixed motivation, coding, definitions and the ESSR, in reverse order. | Three steps: (i) "Since the instantaneous CSI of Eve is unknown, the confidential message of each LU is encoded over many CIs, which experience independent realizations of the NLoS components."; (ii) definitions in (9); (iii) achievable secrecy rate and ESSR in (10). |
| B33 | "for sₘ" (wiretap rate) | — | "the ergodic wiretap rate of Eve for the m-th LU" (also in III-C and IV-A). |
| B34 | ESSR at the end of a sentence; logic of (9), (10) | Agreed. The objective of (P1) deserves a display, and (9)–(10) defined in reverse order. | (9): R_m, R_e,m. (10): ESSR Σ R_m^sec = Σ [R_m − R_e,m]^+, with R_m^sec ≜ [R_m − R_e,m]^+ defined in the lead-in. Equation count unchanged, so (11) is still (P1). |
| B35 | "precoders" | Same as B20. | "precoding vectors". |
| B36, B41 | "Since the precoders … for each realization…, whereas the antenna positions are designed based on the statistical CSI": solution before problem | Before (P1), this is the two-timescale structure of the problem, not a solution step. It read like a solution only because the protocol was far away. | The sentence is replaced by the protocol paragraph right before (P1), followed by "Accordingly, the ESSR maximization problem is formulated as". |
| B37 | Placement and content of the protocol; AN mentioned before its definition? Does the protocol guide the modeling? | See P1. A protocol may guide the modeling if it uses only defined quantities and does not preview the solution. | Protocol moved after the signal model into II-C. Fig. 2 labels are generic: "Optimize t (statistical CSI)", "Estimate H(t)", "Precoding and AN design; downlink data transmission", "t updated once", "precoding vectors and AN updated". |
| B38 | "stochastic" (highlight) | Kept. (P1) contains expectations and per-realization variables, and "stochastic optimization problem" is the precise class used for two-timescale designs (e.g., [33]). | Kept. |
| B39 | "pre-coders" | Same as B20. | "precoding vectors". |
| B40 | Difficulty statement too detailed | Agreed. It listed four facts with three equation references. | "Specifically, its objective function has no closed-form expression and is nonconcave with respect to t, and the precoding vectors and the AN covariance matrix need to be optimized for every realization of H(t)." |
| B42 | "where (11b) holds for every realization": revise with the moved content | — | After (P1): P_tot and D_min are defined. "Since {w_m} and Σ are adapted to H(t), the power constraint in (11b) holds for every realization of H(t). The constraints in (11c) and (11d) confine the MAs to C and separate any two of them by at least D_min, respectively." Feasibility footnote. |
| B43 | Strike-out "which yields a deterministic problem …" | Agreed. | Deleted. |
| B44 | Strike-out "Finally, an AO algorithm …": say less | Agreed. Section I already gives the organization. | Deleted. |
| B45 | The roadmap is sound; where to place the protocol? | See P1. | Roadmap: "To tackle these challenges, we first adopt ZF precoding and null-space AN with a long-term power allocation and then approximate the ergodic rates in closed form in Section III." |

## 3. Same-type fixes outside Section II

- III-A:
  - "the precoder of the m-th LU" → "the precoding vector of the m-th LU";
  - "a feasible choice of the precoders" → "of the precoding vectors";
  - "denotes (10)" → "denotes R_m^sec in (10)", since (10) now displays the ESSR.
- III-C: "the ergodic wiretap rate of Eve for sₘ" → "for the m-th LU".
- IV-A: "the effective channel gain of Eve for sₘ" → "for the m-th LU".

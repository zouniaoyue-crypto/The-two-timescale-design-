# Round rev-21: plan for the author's annotations (72 items, pp. 6-11) and the independent review of Section V after Fig. 6(a)

Source: author's annotated PDF (rev-20 build). Red text in that PDF is the rev-20 revision; this round's
changes are also typeset in red, and earlier red marks are kept.

## Common principles applied to Section V (author's Part II/III)
1. One paragraph per (sub)figure: overview -> main comparison -> reason -> takeaway.
2. Numbers only where a reader cannot read them from a figure and the claim needs them; no percentages
   or bps/Hz values that are visible in the figures; no results stated without a figure.
3. Distill first: each paragraph below starts from the comparison the figure is meant to show.

## Annotations (F1-F72, page order) and actions

| ID | Location | Annotation | Action |
|---|---|---|---|
| F1 | (34)-(36) | put F_m directly in (34); state eta_e,m in the sentence | (P3.1) shows the log-ratio objective; eta_e,m defined inline; "Let F_m(p_m,q) denote the m-th term in (34)"; displays (35), (36) removed |
| F2 | (39) | give the closed-form expression | p*_m = (1/2)[sqrt((1/eta_e - 1/eta_m)^2 + 4(1/eta_e - 1/eta_m)/(nu ln2)) - 1/eta_m - 1/eta_e]^+ (form of [24], with arguments) |
| F3 | KKT text | logic unclear | rewritten as: convex + strictly feasible -> KKT necessary and sufficient; stationarity dL/dp_m = 0 is a quadratic whose positive root gives the closed form; [.]^+ covers p*_m = 0 iff eta_m - eta_e,m <= nu ln2; bisection on nu |
| F4 | rank-one text | "omega_m, c_m, d" incomplete | omega_m(t), c_m(t), d(t) |
| F5 | IV-A | strike "Section V-C confirms ..." | deleted |
| F6 | high-SNR paragraph | too long; logic unclear; no closed form for alpha; line in Fig. 5(b) unclear | rewritten: (41); slope/constant-term statement; derivative of the sum of rate losses has the sign of the LHS of (42), which increases from -M to M in alpha -> alpha* is the unique root, found by bisection; LHS increases with each Xi_m -> alpha* decreases; closed form alpha* = 1/(1+sqrt(Xi)) for equal Xi_m (e.g., M = 1); MAs decrease Xi_m -> less AN. Redundant sentences (log-convexity, "That is, ...", V-C pointer) removed. General closed form does not exist (polynomial of degree M+1); mean-based closed forms deviate by up to 0.18 from the root on the stored Xi_m (checked), so the exact root is kept for Fig. 5(b); caption states how the line is computed |
| F7 | gradient | is u_n needed; why not t_n | u_n, a_{m,u}, a_{e,u} removed; derivatives w.r.t. x_n, with "dF/dy_n follows by replacing x_n, [a_m]_1, [a_e]_1 by y_n, [a_m]_2, [a_e]_2". t_n itself is not used because the derivatives of the matrix Omega and the vectors l_n, v w.r.t. a vector are third-order tensors |
| F8 | projection text | tighten narration | rewritten: feasible set is a convex polygon; (52) -> (51) is the projection of t~ onto P; projection = t~ if feasible, else on an edge (line projection) or at a vertex (line intersection) -> closed form; no general-purpose solver |
| F9 | "matrix-vector" | self-created word? | sentence deleted (F10); "matrix-vector product" is standard, but no longer used |
| F10 | gradient complexity | complexity belongs to IV-C | deleted here; O(.) statements in the rank-one text, Stage 1 and Stage 2 also moved to IV-C |
| F11, F12, F19 | Alg. 1, IV-C | "only F?" | F(t_n) for the MM loop and per-candidate evaluations; F(t,p,q) for the AO loop |
| F13 | (53) | move to the convergence analysis? | moved to IV-C "Convergence" with the reasons for both inequalities |
| F14 | convergence | upper bound unclear (3 issues) | explicit bound F <= sum_m log2(1+zeta_m(N-M)(kappa_m+1)P_tot) from (20) and p_m <= P_tot; conclusion "nondecreasing and upper-bounded -> converges" in one sentence |
| F15-F17, F20, F27 | complexity, V-A | N_AO, N_MM, N_delta, N_b -> I_AO, I_MM, I_sigma, I_b | I_AO, I_MM, I_delta, I_b (I_delta instead of I_sigma: sigma denotes the noise power; the counted quantity is the backtracking on delta_n) |
| F18 | IV-C | strike "Initialization" paragraph | deleted; multi-start stated once in V-A |
| F21 | complexity | "For a fine grid ..." necessary? | removed; (62) now includes all terms, so no dominance argument and no "per initialization" are needed |
| F22-F24 | complexity | strike "trials"; is "per" accurate? | "I_MM the average number of MM iterations for each MA in each AO iteration, and I_delta the average number of backtracking steps in each MM iteration" |
| F25 | complexity | logic of the last sentence | "Since the statistical CSI varies slowly, Algorithm 1 is executed once per frame, so that its complexity is shared by all the CIs in the frame, whereas each CI requires only O(NM^2+M^3) operations for the ZF beamforming and the AN." |
| F26 | V intro | generic template sentence | "In this section, simulation results are provided to evaluate the performance of the proposed design." |
| F28 | V-A | strike "since a finer grid ..." | deleted |
| F29 | V-A | initialization sentence wordy | "Algorithm 1 is run from the UPA and two random feasible initializations, and the best solution is retained." (kept briefly: the rate-oriented MA refers to "the same initializations") |
| F30 | V-A | Monte Carlo sentence | kept (all reported ESSRs are Monte Carlo values, not the approximation), shortened and merged with the averaging sentence |
| F31, F32 | V-A | parameter lists | described in words (array, region, spacing, channels, SNR; grid spacing, backtracking start, tolerances, search points, bisection iterations) |
| F33-F35 | V-A | Eve location | "a challenging case where Eve is located in a direction close to that of LU 1"; deviation clause and the rho_1 > 0.94 sentence deleted |
| F36 | V-A heading | too many parts; reorganize | V-A in three blocks: system/channel setup; algorithm parameters and evaluation; one benchmark list (5 items, 1-2 sentences each). Numbered run-in headings in V-B and V-D removed (one paragraph per figure) |
| F37, F38 | V-A | strikes | deleted |
| F39, F42 | benchmarks | "This benchmark exploits ..." needed? | deleted |
| F40 | FPA item | power? | each item states its power allocation: "the power allocation is optimized by solving (P3.1)" |
| F41 | FPA with steered AN | present more concisely | two sentences: AN covariance; psi replaced by (N-M)(kappa_e d+1) in (P3.1) because the LoS part of the AN power at Eve grows by N-M |
| F43 | equal-power item | [.]^+ elaboration | deleted |
| F44 | V-B | strike "without the stopping criterion" | deleted |
| F45 | V-B | colloquial | "instead of moving it through a sequence of local updates" |
| F46 | V-B | refine wording only | "With the MM updates only, the objective value increases much more slowly and remains lower at both SNRs, since these updates move each MA only toward a nearby local maximum." |
| F47, F48 | V-B | strike the surrogate comparison (no figure) | deleted |
| F49 | V-B | no specific errors for Eve | "closely matches the Monte Carlo results" |
| F50 | Fig. 4 | swap lines/markers? | kept: lines = analytical approximation, markers = Monte Carlo is the prevalent IEEE convention (simulation points validating analytical curves) |
| F51 | V-B | ranking sentence -> macro statement | "this gap hardly depends on the antenna positions ... much smaller than the ESSR gains of the proposed design shown below; hence (P3) remains a suitable design objective" (formulated on the variation of the gap, which is what affects the ranking) |
| F52 | V-B | strike steered-AN accuracy paragraph | deleted; its conclusion merged into F51 |
| F53-F55 | Fig. 5(a) | strikes | deleted |
| F56 | Fig. 5(a) | "proposed positions?" | "the proposed design" / "its positions" |
| F57 | Fig. 5(a) | "two Eve-related mechanisms"? | replaced by the explicit statement: reduces the information leakage and increases the AN power received by Eve (Section III-D) |
| F58-F61 | Fig. 5(a) | numbers/symbols; no figure-based analysis; merge paragraphs | one paragraph: highest ESSR; rate-oriented MA gain much smaller (decorrelates the LUs only, barely reduces leakage); proposed decorrelates Eve from LU 1; steered AN raises AN power at Eve but less (Eve nearly orthogonal to the null space) and cannot reduce leakage -> below both MA designs; parallel curves at high SNR. No rho/xi/psi values |
| F62-F65, F67 | Fig. 5(b) | strikes | deleted |
| F66 | Fig. 5(b) | "For P >= 10 dB" -> "It can be seen that" | done, with "in the moderate-to-high SNR regime" kept inside the sentence: at 5 dB the FPA uses less AN power (0.028 vs 0.039, checked), so the unqualified claim would be false |
| F68, F69 | Fig. 5(b) | "proposed design" confusion; dotted line clause | clause deleted; caption explains the line |
| F70 | Fig. 5(b) | redundant prediction text | "The saturation levels agree well with the high-SNR predictions 1 - alpha* from (42), although (42) assumes equal power among the LUs." |
| F71, F72 | Fig. 6(a) | target unclear; too many numbers | one paragraph: purpose (gain of the power allocation); low SNR: both lose (equal power wastes (N-M)/N on AN); high SNR: MA loses more (its optimal AN fraction is smaller, Fig. 5(b)); MA with equal power still beats FPA with optimized power for P >= 10 dB -> complementary gains |

## Independent review of the remaining Section V (after Fig. 6(a)) and actions

| ID | Location | Finding | Action |
|---|---|---|---|
| V1 | Fig. 6(b) | qualifiers and a ratio that the figure shows; "for P >= 5 dB" unnecessary (MAs beat FPA without AN at all SNRs, checked: 4.38 vs 3.44 at 0 dB) | condensed: coincide at low SNR; saturation without AN (Eve's SINR grows as fast as the LUs'); MAs better even without AN -> complementary gains |
| V2 | Fig. 7(a) | long; formula for the smallest A; six claims | condensed to overview, trend of the proposed design vs rate-oriented MA with reasons, small-region case, takeaway (A = 2 lambda) |
| V3 | Fig. 7(b) | eight claims, crossing point N >= 10 not needed | condensed: all improve; FPA aperture grows; steered AN benefits most (N-M dimensions), coincides with FPA for N = 4; gain over it becomes marginal at N = 16; antenna saving (one example pair kept) |
| V4 | Fig. 8(a) | two paragraphs; numbers not in the figure (77.2%, AN fractions 0.50/0.84, 2.47-3.39, 0.16 bps/Hz); Monte Carlo remark | one paragraph; single-LU case explained by Section III-D; FPA saturation explained by the factor N-M in (19); numbers removed |
| V5 | common kappa | results stated without a figure ("omitted for brevity"), same issue as F47/F48 | paragraph deleted (Fig. 8(b) covers the Rician factor of Eve) |
| V6 | Fig. 8(b) | 17.0%; relative-variance formula; "Eve-related mechanisms" label | condensed; label replaced by explicit mechanisms; steered-AN trend in two sentences with Lemma 1 |
| V7 | V-B, V-D | numbered run-in headings with one paragraph each | removed |
| V8 | Fig. 5 caption | how the dotted line is computed | "where alpha* is the root of (42) for the antenna positions optimized at 30 dB" |

## Consequences
- Equations: (35), (36) removed -> 63 numbered equations; readme remapped with the aux-based map.
- notation.tex: \NAO, \NMM -> \IAO, \IMM (I_AO, I_MM).
- verify_numbers.m: labels of the numbers no longer quoted set to "not quoted (rev-21)"; values unchanged.
- No simulation is rerun; no figure is changed.

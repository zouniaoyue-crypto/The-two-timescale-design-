# Round rev-20: plan for the author's Section IV annotations (45 items, pp. 5-9) and the four Part II issues

Source: author's annotated PDF (rev-19 build). Red text in that PDF is the rev-19 revision; this round's
changes are also typeset in red, and earlier red marks are kept.

## Part II analyses and decisions

| Issue | Analysis | Decision |
|---|---|---|
| M1: closed-form water-filling | For a given q, the problem in {p_m}, m in M_a(q), is convex with one sum-power constraint. Each p_m(nu) is the positive root of a quadratic, so it is closed-form for a given water level nu. The level itself solves sum_m p_m(nu) = P_tot - (N-M)q, a sum of square roots of different affine functions of 1/nu: closed-form only for one or two active LUs (degree-2^(K-1) polynomial in general, no radicals for K >= 4). Unlike the classic water-filling (finite sorting procedure), no eigenvalue-based closed form exists. The Lagrangian is used only to state the KKT conditions; no dual problem is solved, and the KKT conditions are necessary and sufficient (convex, strictly feasible for q < q_max). | Keep the semi-closed form (one bisection on nu, O(M N_b), negligible); present it through the explicit Lagrangian and the KKT conditions; give p_m as the root of the quadratic stationarity equation (no long root formula, no [.]^+ clipping). |
| M2: missing Lagrangian | The p-subproblem used KKT without a displayed Lagrangian; the q-stationarity condition (41) used an envelope theorem with an undefined Lagrangian, and Algorithm 1 never used (41). | Display the Lagrangian of the p-subproblem and state the KKT conditions explicitly; delete the envelope-theorem paragraph and (41) (also the author's annotation). |
| M3: q search | q is a scalar in [0, q_max]; the optimal value F*(q) is not unimodal, so a grid search is used. The coarse/fine grid is an implementation detail. | Delete Algorithm 1; state the one-dimensional search as one equation q* = arg max F*(q) with one sentence; keep Q and the local refinement only in the parameter list of Section V-A (code unchanged). The AO algorithm becomes Algorithm 1. |
| M4: solving (61) | (61) maximizes an isotropic concave quadratic over a convex polygon in R^2 (N+3 half-planes). Completing the square shows that it is the Euclidean projection of t^(k) + grad/delta onto the polygon. The projection is the point itself or lies in the interior of an edge (projection onto that line) or at a vertex (intersection of two lines), so the closest feasible candidate among N+3 line projections and O(N^2) intersections is the exact solution (O(N^3)). CVX would solve the same QP numerically with solver overhead in the innermost loop (N MM updates per AO iteration, each with backtracking trials), without any accuracy gain. | Keep the exact projection; add the completed-square identity as a display and the vertex/edge argument; one clause notes that no general-purpose solver is needed. |

## Annotations (E1-E45) and actions

| ID | Location | Annotation | Action |
|---|---|---|---|
| E1 | III-C after Prop. 1 | "shows that" -> "reveal that"? | "reveals that" |
| E2 | III-E | section has no connection with the problem-solving flow | Dissolve III-E: the mechanisms (LoS correlations (31)-(32), decorrelation, single LU) become III-D right after the approximations they interpret, with a linking sentence; (P3) becomes III-E and leads directly into Section IV; the high-SNR AN analysis moves to IV-A, after the q search whose result it explains |
| E3 | III-E 3) | sentence on the two terms of (34) hard to read | "The second term in (34) is the rate loss due to eavesdropping, which does not grow with P_tot, since ..." |
| E4 | III-E 3) | "If Xi_m = Xi ... e.g. ... closed form": poor presentation | merged into the monotonicity statement as the closed-form special case |
| E5 | III-E 3) | M = 1, kappa_e = 0 recovering [5]: not important | deleted |
| E6 | III-E 3) title | title unclear | paragraph moved to IV-A; its first sentence states the purpose (how the positions affect the optimal AN power in the high-SNR regime) |
| E7, E12 | IV intro, IV-A | "with respect to" | "with respect to (w.r.t.)" at the first use (Notation), "w.r.t." afterwards |
| E8 | IV intro | "because ... due to" | "since the oscillating LoS correlations in (31) and (32) render F nonconcave w.r.t. t and ..." |
| E9 | IV intro | two favorable properties anticipate later content | deleted; AO stated directly |
| E10 | (37) | F_m on two lines | one line: log2 of a ratio |
| E11 | F_m(p;q) | ";" | "," (q is also optimized in (P3.1)) |
| E13 | IV-A | "verified" | "By (39), ..." (the derivative shows monotonicity and concavity) |
| E14 | IV-A | sentence on nonconvexity of (P3.1) | split: nonconvexity statement; solution strategy (p for given q, then q) |
| E15, E16 | IV-A | "main-channel", "wiretap-channel" | sentence removed (problem described as having the structure of the power allocation over parallel wiretap channels in [24], [25]) |
| E17 | IV-A | "parallel Gaussian wiretap channels" accurate? | it is an analogy (same structure), stated as such |
| E18 | IV-A | p_m = 0 for m not in M_a(q) before (40); [.]^+ needed? | inactive LUs handled when M_a(q) is defined; (40) replaced by the KKT quadratic, no [.]^+ |
| E19 | (40) | center | single centered display |
| E20 | (40) | "where" before definitions | mu_m and Delta_m no longer needed |
| E21 | IV-A | envelope theorem / (41) paragraph has no value | deleted |
| E22 | IV-B | "slight abuse of notation" sentence redundant | deleted |
| E23 | IV-B | display (P3.2) | displayed |
| E24 | IV-B | phase/period details too detailed | "Since F(t_n) oscillates with t_n through the LoS correlations in (31) and (32), it can have many local maxima" |
| E25, E26 | IV-B | "element-wise"; "To reduce the problem dimension" | "As in [17], we optimize t_n with the other antenna positions fixed, for n = 1, ..., N in turn" |
| E27 | IV-B | "F(t_n) denotes F as a function of t_n" redundant | single definition kept below (P3.2.n) (the earlier one is deleted) |
| E28 | IV-B | logical interruption ("Although (P3.2.n) has only two real variables") | rewritten as cause -> consequence |
| E29 | IV-B | "trapped" | removed |
| E30 | IV-B | Fig. 3 only shows more iterations for MM only? | Checked the stored results: MM only is 0.76-0.77 bps/Hz below at iteration 50 but still increasing (0.08-0.10 bps/Hz per 10 iterations). Text changed to "the AO iterations progress slowly (see Fig. 3)"; V-B changed accordingly ("essential for fast convergence") |
| E31 | IV-B | "The" -> "Moreover," | done |
| E32-E34, E36 | IV-B | strike "1) Rank-one structure:", "2)", "3)", "4)" | removed |
| E35 | gradient | "where" before the derivative definitions | added |
| E37 | gradient | placement (rank-one, Stage 1, gradient, Stage 2) | gradient moved after Stage 2 (order: rank-one structure, Stage 1, Stage 2, gradient) |
| E38 | gradient | analyze the dot notation; prefer previously defined symbols | partial-derivative notation d(.)/du_n applied to the defined quantities (omega_m, c_m, d, l_n, v, Omega); the auxiliary symbols b, r, tau_m and Lambda_u are removed; derivation shortened from 12 to 8 equations |
| E39 | Stage 2 | "replacing it" | "its first-order Taylor expansion ... is a global lower bound, which yields the linear constraints" |
| E40, E42 | (61) | projection only superficially justified | completed-square display, projection form, edge/vertex argument |
| E41 | Fig. 3 | swap solid and dotted lines? | kept: solid = proposed algorithm (IEEE convention), dotted = MM-only benchmark; swapping would make the proposed curves the least visible; legend updated to "Algorithm 1" |
| E43 | backtracking | readability, redundancy | condensed to two sentences |
| E44 | (62) | one row | one row (F(t^(k+1)) >= F_hat(t^(k+1)|t^(k)) >= F(t^(k))) |
| E45 | MM stopping | too detailed | condensed |

## Consequences
- Algorithm 1 (power allocation) is deleted; the AO algorithm becomes Algorithm 1 (all references, Fig. 3 legend, code comments, readme).
- Section references: the slope statement of V-C now points to Section IV-A; the mechanisms remain referenced as Section III-D.
- Equation numbers change; readme remapped with the aux-based map.

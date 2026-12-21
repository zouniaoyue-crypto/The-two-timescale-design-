# Changelog — merge of 01_original (Claude) and 02_revised (GPT/Codex)

Line numbers refer to `manuscript/main.tex` after the merge. Issue IDs refer to `review/ISSUES.md`.
Code paths are relative to `manuscript/ma_secrecy_matlab/`.

| ID | file:line | What | Why |
|---|---|---|---|
| I15 | main.tex:51 | Abstract rewritten around how the nonconvex problem is solved ("To solve this nonconvex stochastic problem, we first …, where …"); all constraints named; purpose of the AO algorithm stated | CLAUDE.md supervisor rules; v1 was chronological with a "Since…" clause, v2 hedged |
| I32 | main.tex:55 | Index Terms alphabetical | IEEE style (S-F1) |
| I15 | main.tex:66–68 | Intro P2 ends "…remains unexplored."; contributions start "In this paper"; own-voice explanations removed | CLAUDE.md intro flow |
| I32 | main.tex:70 | Notation: proper complex Gaussian, ⪰ ordering, ∅, ∖; "with respect to" | symbols used later were undefined |
| I19 | main.tex:162, 172 | Mutual-coupling sentence and footnote: i.i.d. NLoS is an idealization; D_min ≥ λ/2 reduces but does not remove correlation | v2 rigor point, stated concisely |
| I18 | main.tex:207 | Statistical CSI of Eve attributed to [13] ("Following [13], we assume …") | [15] senses Eve's direction; it does not make this assumption |
| I20 | main.tex:229 | "an achievable ergodic secrecy rate … is given by" | precise wording (S-B3) |
| I1, I4 | main.tex:303–310 | Old Lemma 1 removed: exact Jensen bound (eq:lujensen) followed by the central-Wishart replacement cited to [16, Sec. IV-A] | math style: known results inline; exact and approximate steps separated |
| I1 | main.tex:320 | Old Lemma 2 (conditional independence) is now Lemma 1 (only new exact statement kept as lemma) | math style |
| I2 | main.tex:334 | Moment replacement justified without conditional-only concentration; "neither an upper nor a lower bound" (concave in X, convex in Y) | v2 rigor point, verified (law of total variance) |
| I1, I3 | main.tex:351 | Prop. 1 states only exact properties (range, exactness at κ_m = 0, asymptotic exactness for linearly independent LoS as K = κK₀, κ → ∞) | approximations presented as derivations (App. B) |
| I5, I37 | main.tex:372–378 | Remark 2: identity X̄₁ + Ȳ = N; (28) written as d = A(N + 1/(κ₁+1) − c₁); residual (c₁ − 1)/((N−1)(κ₁+1)+1) ∈ [−1/4, 1/4] | exact identity from v2; bound proved and checked numerically; one-line display keeps 14 pages |
| I38 | main.tex:385 | (29) split over two lines | number was pushed to its own line |
| — | main.tex:387 | "the antenna positions affect only the constant term" (was "affect the approximate ESSR only through the constant term") | same meaning, one line shorter |
| I21 | main.tex:402 | F ≤ approximate ESSR at any feasible point | v2 rigor point (x ≤ [x]⁺) |
| I14 | main.tex, notation.tex | Symbols renamed (ς→S, ϑ→χ, ϱ→κ, ϖ/τ/o_m removed, Υ/χ_m removed, l_n→ℓ_n, D_u→Λ_u, I_max→N_AO, I_in→N_MM, I_b→N_b, J→N_bt, P_I→P_s, G→F⋆, ε_e→Δ_err, Q→Ũ); all macros moved to notation.tex | CLAUDE.md glyph and one-meaning rules |
| I6 | main.tex:484–501 | "global search"/"basin" claims replaced by "grid search" with the rank-one O(M²) evaluation | claims were unsupported; grid resolution checked (I40) |
| I7 | main.tex:546 (Alg. 2), 563 | Stopping tests normalized by max{1,\|F\|} | matches ao_optimize.m:22, position_sweep.m:65 |
| I8 | main.tex:563 | Convergence concerns the objective value only | no stationarity or global-optimality claim |
| I9 | main.tex:572–576, 631; plot_fig7.m | Δ called "AoD offset" (offset in (θ, φ) coordinates); Fig. 7(a) relabeled | gen_scenario.m defines Δ in coordinates, not as a physical angle |
| I31 | main.tex:576 | Grid spacing λ/10 is at most one fifth of the shortest phase period | ‖a_j − a_i‖ ≤ 2 gives period ≥ λ/2 |
| I40 | main.tex:576; extra_grid_check.m; results/extra_grid_check.mat; run_all.m | Grid-halving sentence now backed by a script and results file | CLAUDE.md rule 3 |
| I11, I12, I13 | main.tex:574–576 | 10⁴ samples in Fig. 3; AS ranks subsets on a 21-point q grid; standard error 0.55% | code (fig3_accuracy.m, as_select.m) and fig5_snr.mat |
| I22, I39 | main.tex:590 | Eve-rate errors 0.052/0.013; 18.98 vs 20.75; gap range corrected from 1.53–1.77 to 1.52–1.76 | recomputed by verify_numbers.m |
| I26 | main.tex:601 | "99% of their total increase within 15 iterations" | fig4_convergence.mat |
| I27 | main.tex:629 | Sparse FPA outperforms the rate-oriented MA "for N ≥ 14" | curves coincide at N = 12 within MC error |
| I25, I28 | main.tex:645–647 | EP benchmark positions: MM over the currently positive terms; 20-dB PA values "(not shown in Fig. 7(b))" | code (position_sweep.m plus-flag); fig7_pa_hetero.mat |
| I16 | main.tex:651 | TIN Eve: "all the schemes with AN … at most 1.53" | w/o AN increases by 13.3 |
| I17 | main.tex:769 | Chen et al.: IEEE TWC 2026 with verified DOI only (no unverified vol./pages); Xie et al.: arXiv:2601.14755 | reference rule 4 |
| I23 | plot_fig7.m, power_opt.m, position_sweep.m, evaluate_schemes.m, results_dir.m, fig_style.m | v2 code adopted: scheme lookup by name, feasibility asserts, best of both q grids, gridStep = 0 handling, MA_RESULTS_DIR / MA_PLOT_FONT | robustness; outputs unchanged (rerun reproduces stored drops exactly) |
| I41 | *.m comments, plot_fig3.m, plot_fig7.m, results/fig3*.png, fig7*.png | Comments cite main.tex labels; Fig. 3 legend "closed form"; Fig. 7 labels "AoD offset Δ", "Fading spread S"; Figs. 3 and 7 replotted from stored results | terminology and numbering consistency |
| I41, I42, I43 | readme.tex/readme.pdf | Equation numbers remapped from main.aux; symbols/terms updated; overclaim removed; extra_grid_check and verify_numbers documented | consistency with the final manuscript |
| I43 | verify_numbers.m | New script printing every Section V number next to its recomputed value | CLAUDE.md rule 3 |
| I24 | — | Rejected from v2: numerical-failure thresholds, rank-deficient policy, implementation-complexity caveats, repeated "does not establish" hedges, verbose Algorithms 1–2 | not paper content / over-hedging |

## Round rev-4 — logical flow and writing quality (line numbers refer to `manuscript/main.tex` after this round)

| ID | file:line | What | Why |
|---|---|---|---|
| I45 | main.tex:51 | Abstract rewritten (260 → 190 words) | TCOM limit 75–200 words; supervisor template |
| I46 | main.tex:55 | Index Terms reduced to five | TCOM: up to five keywords |
| I47, I48 | main.tex:64–72 | Introduction reorganized into five paragraphs (144/170/139/159/167 words; before 315/147/346); insight sentence now contrasts with [16]; tense/parallelism fixed | readability; no duplication of the abstract |
| I49 | main.tex:213 | Protocol paragraph: explicit forward reference to (p, q); g̃ named | clarity |
| I50 | main.tex:256 | Redundant sentence after (P1) removed | (9b) already contains ∀H(t) |
| I51 | main.tex:245, 262–264 | "short-timescale" → "small-timescale" | consistent with Fig. 2 |
| I53 | main.tex:168, 339, 455, 528 | "Since" → "Because" for new reasons | supervisor connector rule |
| I54 | main.tex:180, 227, 374 | Voice alternation for K; explicit antecedent in II-C; Remark 1 split | one idea per sentence |
| I52 | main.tex:337–363 | Lemma 1 discussion split into interpretation and approximation; "we approximate" (no dangling participle); \kappa_{\mathrm e} in ξ_m, ψ; [16], [19] cited for the ZF approximations | logic, typography, accuracy |
| I55 | main.tex:510 | Grid-spacing sentence states why a numerical check is needed | logical link |
| — | main.tex:176 | Footnote 1 rephrased (semicolon splice removed) | style |
| — | main.tex:281, 291, 568 | "In addition"; restriction sentence reordered; "this guarantee concerns the objective value only" | flow, precision |
| I56 | main.tex:583, 632, 650–652 | AS sentence split; "AS with the compact candidate array"; S defined first; "(see Proposition 2)"; parenthetical 20-dB note | clarity, consistent references |
| I57 | main.tex:614 | Fig. 5 caption harmonized | caption consistency |
| I58 | main.tex:665 | Conclusion: guarantee stated precisely; no "and" chain | accuracy |
| — | main.tex:676–696 | Appendix B: five wording trims (scaling invariance referenced to Sec. III-C, "as in [19]", "including those captured", "trace of (57)", compact bound) | concision; keeps 14 pages |
| I59 | main.tex:791–797 | Ngo2013 and Horn2013 bibitems swapped | numbering in order of first citation |
| I60 | main.tex (prose) | Benchmark naming unified | terminology consistency |

## Round rev-4b — sentence-level IEEE language pass (de-templating)

Scope: every prose paragraph from the Introduction to Appendix B (the abstract, which follows the supervisor template, is unchanged).
Invariants checked: all 52 displayed equations, all 55 citations, all inline mathematics and all numbers are unchanged
(script comparison plus the academic-humanizer `check_invariants.py`, which also confirmed 18 protected technical terms);
the only reference changes are "Remarks 1–3" added in Sec. III-D and two redundant references to Secs. IV-A/IV-B and
Algorithm 2 removed. Label numbering unchanged; 14 pages; no overfull boxes or undefined references.

| ID | file:line | What | Why |
|---|---|---|---|
| I62, I65 | main.tex:64–72 | Introduction: "thus complements", "Both techniques, however, ...", "promising" removed, connector-free sentence for [16]/[17], "reduces the cost of evaluating each grid point", "less AN power" | template cues, vague intensity |
| I62 | main.tex:166–260 | Section II: "must be separated by at least D_min", causal "so that" for the LoS phase, "follows Rician fading and is given by", protocol sentence merged, worst-case model split into guarantee + SINR sentences, "which maps the instantaneous CSI ...", "which yields a deterministic problem" | clarity, fewer "i.e." and participial tails |
| I62, I63 | main.tex:264–410 | Section III: "The AN therefore causes ...", "whereas w̄_m and P⊥ are updated ...", restriction stated with a colon, LoS-gain sentence merged, Lemma 1 discussion rewritten with one condition per variance, "Remarks 1–3 show ...", Remark 1 mechanisms as cause → effect, "so that reducing the leakage is equivalent to ...", (P3) justification with a colon | logic, readability |
| I62, I64 | main.tex:412–572 | Section IV: "two structures that simplify its optimization", derivative lead-in, "the quadratic equation ... in p", "Equation (36) can therefore be regarded ...", "oscillates on the scale of a wavelength", two-stage sentence, "Consequently, once Γ_n⁻¹ and r_n are available ...", convergence paragraph without "Note that" | precision, connectors |
| I62, I64 | main.tex:579–660 | Section V: "so that ... is the transmit SNR", "Eve thus lies well within ...", paired-comparison sentence, "isolates the gain", "agrees ... within maximum absolute errors", explicit cause of the underestimation, "This fast convergence results from ...", "is consistent with the AN-saving effect", "substantially improves", "optimized for the assumed AoDs" | observation → reason without stock openers; claim strength |
| I66 | main.tex:665 | Conclusion: "Building on this approximation ...", "is left for future work" | stock phrasing |
| I66 | main.tex:671–678 | Appendices A–B: connectors ("Since", "Because", "As a result"), "We also use ...", "These are two separate approximations" | stock phrasing |

## Round rev-4c — advisor's annotated PDF (Part I: simulations; Part II: 67 comments, whole-text rewrite)

Line numbers refer to `manuscript/main.tex` after this round. Equation numbers changed: (5) and (7) are new
displays of y_m and y_e, (28)–(29) display the LoS correlations, (41) displays the KKT conditions, and the
normalized matrix Ȟ was removed. All numbers in Section V are recomputed by `verify_numbers.m`.

| ID | file:line | What | Why |
|---|---|---|---|
| I67 | main.tex:590, 641; functions/as_metric.m, as_swap.m, as_select.m; extra_num_antennas.m; extra_as_swap_check.m; default_params.m; plot_fig6.m; results/extra_num_antennas*.mat, extra_as_swap_check.mat, fig6b_essr_antennas.png | AS for N ≥ 12 by a swap search with the exhaustive-search metric; validated for N ≤ 10; complete AS curve in Fig. 6(b); V-A/V-E text | advisor Part I-1 |
| I68 | main.tex:645, 653; plot_fig7.m; results/fig7a_essr_offset.png | rate-oriented MA drawn for M = 1 (coincides with the FPA); caption and text explain why; purpose of the Δ study stated | advisor Part I-2 |
| I69 | main.tex:645, 657–659; plot_fig7.m; replot_all.m; run_all.m; results/fig7b_pa_spread.png | Fig. 7(b) at 10 dB only, axis "Large-scale fading spread S"; V-G rewritten (purpose, setting, β_e, observations, 0/20-dB gains in text) | advisor Part I-3, comment 65 |
| I70 | main.tex (former V-H), 586, 70; run_all.m; verify_numbers.m; replot_all.m | Sec. V-H and its cross-references removed; robustness scripts kept behind `SUPPLEMENTARY` | advisor Part I-4, comment 67 |
| I71 | main.tex:51 | Abstract: insight as its own sentence; technical detail of the first step in the where-clause; "with guaranteed convergence" removed; comma before "subject to"; unambiguous result sentence | comments 1–5 |
| I72, I73 | main.tex:64–72 | Introduction rewritten: citations placed on PLS; fluid antennas removed; "Under fast fading" → CI-based statement; supported claim "high operational complexity" [16]; two-timescale sentence split; ZF-approximation logic stated step by step; contributions and simulation summary shortened | comments 6–23 |
| I85 | main.tex (bibliography) | WongTWC2021 removed (no longer cited); first-citation order verified | comment 9 |
| I77 | main.tex:166, 168 | N ≥ M + 1 as its own sentence; LoS phase sentence with the reference point stated; eq. (1) ends with a period; footnote on i.i.d. NLoS removed | comments 24, 25, 34 |
| I76 | main.tex:186–205, 211–213 | Protocol: statistical CSI sentence, frame/CI structure, no undefined (p, q) in text or Fig. 2, overhead sentence removed | comments 26–30 |
| I77 | main.tex:217–241 | Signal model: x displayed first with symbols defined after it; y_m (5) and y_e (7) displayed; coding over the CIs explained | comments 31, 33, 35, 36 |
| I74 | main.tex:253–262, 270–300 | 𝒲, "small-timescale policy" and w_m(H(t)), Σ(H(t)) removed; (P1) optimizes {w_m}, Σ with ∀H(t); III-A motivates ZF-AN by the missing CSI of Eve; restriction and lower bound stated | comments 32, 37, 38, 41–46 |
| I78 | main.tex:264 | Problem-difficulty paragraph rewritten | comments 39, 40 |
| I75, I80 | main.tex:303–325, 341–369, 675 | Ȟ removed: H(t) = (L(t) + H̃)B^{1/2} (17); Jensen bound (18) and Wishart step written with H(t); β̃_m defined like β̃_e; Lemma 1 discussion shortened; App. B sets B = I without loss of generality | comments 47–49 |
| I81, I84 | main.tex:371–418, 456 | Remarks 1–3 → Sec. III-D "Secrecy Mechanisms of the MAs" with run-in paragraphs 1)–3) before (P3) (now Sec. III-E); LoS correlations displayed as (28)–(29) with indices (i, k); equal-power case declared as insight only; EP [·]⁺ sentence moved to V-G; Remark 4 → text after Proposition 2 | comments 50, 51 |
| I82 | main.tex:419, 425–460, 488–535 | Sec. IV: properties paragraph; η_e,m definition; KKT conditions displayed (41); "as summarized in Algorithm 1"; (P3.2) difficulty via (28)–(29); local-trap sentence split; O(M²) vs O(NM² + M³); grid-spacing sentence stated positively; backtracking justified against a Hessian-based Lipschitz bound | comments 52–62 |
| I83 | main.tex:613; verify_numbers.m | "converges within about 15 iterations" | comment 63 |
| I61 | review/ISSUES.md | page limit closed: advisor allows up to 15 pages (now 14) | advisor Part II-1 |
| — | main.tex (whole text) | long sentences split (abstract scope sentence trimmed; intro, V-D, V-G, III-E); "Note that" in III-D removed; "switches off" → "allocates zero power to" | advisor Part II-2–4, 7 |
| — | ma_secrecy_matlab/readme.tex, readme.pdf | equation numbers remapped; AS swap search, Fig. 7(b), supplementary scripts, run times | consistency with main.tex |

## Round rev-5b — author's selection of the referee-style comments (`review/referee_report_rev5.pdf`)

Implemented comments 4, 6, 8, 9 (Fig. 4, Fig. 5(a), Fig. 6(a), Fig. 6(b), Fig. 7, captions), 10, 11, 12, 15, 16, 17, 18, and 21;
no comparison or parameter table (author). Line numbers refer to `manuscript/main.tex` after this round.

| ID | file:line | What | Why |
|---|---|---|---|
| I102 | main.tex:63 | "This separability is limited for an FPA array …" merged into the preceding sentence and cited to [2], [6]; [6] = Hu et al., IEEE SPL 2024 (Sec. I: the static steering vector of an FPA array "will weaken the secure beamforming gain because of the inherent spatial correlation over different (desired and undesired) steering angles"), moved to [6] in the bibliography (first-citation order; [2] alone only states that AN/precoding rely on channel differences); P3: "For secure transmission, however," → "By contrast, for secure transmission," | comment 17: uncited claim; double "however" |
| I89 | main.tex:65, 781–785 | AN-aided MA works added: joint precoding/AN covariance/positions with perfect CSI [13] (Tang et al., IEEE TCOM 2025, DOI 10.1109/TCOMM.2024.3465369, verified on Crossref) and null-space AN with MAs without the CSI of Eve [14] (Cheng et al., arXiv:2412.19656, verified on arXiv); limitation sentence covers [6], [12]–[15] and states that [15] uses statistical CSI of Eve only | comment 4: novelty positioning, AN-aided MA works; references approved by the author's selection of comment 4 |
| I89, I100 | main.tex:69–73 | Contributions as "First/Second/Third": problem (positions based on the statistical CSI of the LUs and Eve, unlike [15]); conditional independence and closed form (captures the LoS correlations, unlike [17], [18], [20]); AO algorithm and simulation results; one-sentence outline of Sections II–VI | comments 4 and 15 |
| I95 | main.tex:212, 271–281, 300, 326, 379, 455, 495, 510, 534, 712, 719 | "Hence" 18 → 5 (kept: (1) LoS phase, high-SNR slope, Prop. 2 proof, two deductions in App. B); III-B sentence with the suggested wording; other deductions as subordinate clauses or "so that"; "thus" kept at 13 (11 before) | comment 10 |
| I91 | main.tex:281 | Sentence justifying isotropic null-space AN (no knowledge of Eve required; focus on the positions), cited to [5], [21]. The report's wording "no knowledge of Eve in each CI" was not used, since AN shaped by the statistical CSI of Eve would not need it either | comment 6 (explanation only) |
| I103 | main.tex:331–337, 685 | Lemma 1 states the conditional means and the independence; the conditional variances and the concentration statement moved to App. A (no dummy symbol μ; equation numbers unchanged) | comment 18 |
| I96 | main.tex:344 | Paragraph after Lemma 1: main step → accuracy condition (weak NLoS components of Eve and the LUs, App. A) → asymptotic exactness with its condition (unchanged claim) → neither bound, evaluated in V-B | comment 11; the suggested "e.g., when κ_e X̄_m and κ_e Ȳ + N − M are large" was not used because X̄_m and Ȳ also vary with H̃ |
| I101 | main.tex:355, 374–386, 393–397, 443–452, 487, 578; notation.tex:46 | ρ_m(t) ≜ \|h̄_mᴴ(t)ḡ(t)\|/N defined once in III-D and used in (30) (c₁ = (κ₁Nρ₁² + 1)/(κ₁ + 1), same expression), V-A, V-F; "LoS array/weighted LoS correlations" unified; WF auxiliary ρ_m(ν) → μ_m(ν); Θ_m → Ξ_m (θ_m are AoDs); P⊥ macro without (t); convention for the arguments of F stated at (P3.2); N_bt → N_δ | comment 16 |
| I93 | main.tex:601–612 | V-A: setup / algorithm parameters / evaluation paragraphs; benchmarks as an itemized list (purpose of each); AS swap search and its validation in a footnote (numbers unchanged, extra_as_swap_check.mat) | comment 8 (no table) |
| I94, I108 | main.tex:587, 594, 613, 625, 637–646, 660–667; functions/plot_fig4–8.m, new_figure.m, as_select.m, default_params.m; rerun_as_swap.m | Fig. 4 x-axis 0–30; Fig. 5(a) inset at 20 ± 0.5 dB; Fig. 6(a) without region-wide AS; AS = swap search in all figures (re-run on the same drops and channel samples); Fig. 7 = (a) M = 3, (b) M = 1 with label "Rate-oriented MA = FPA"; new single-column Fig. 8 (PA vs S); captions with N, M, A, P_tot/σ², Δ | comment 9 (selected items) |
| I97, I106, I95 | main.tex:649–675 | V-D: mechanism sentences refer to Sec. III-D; "as predicted by (33)" → "which is consistent with (33)"; V-E: region-wide AS text removed, swap-search text moved to V-A; V-G: starts from the setting, EP [·]⁺ detail in a footnote, "Hence" removed; Fig. references updated | comments 10, 12, 21 |
| — | ma_secrecy_matlab/run_all.m, replot_all.m, fig6_region.m, extra_*.m, verify_numbers.m, readme.tex | extra_as_region moved to SUPPLEMENTARY; plot calls and figure numbers updated; verify_numbers checks the AS footnote, AN fractions and gains of all benchmarks, Fig. 6(a) AS gaps (MATLAB-compatible indexing) | consistency |
| I108 | ma_secrecy_matlab/results/fig5_snr.mat, fig6_region.mat, extra_angle_offset.mat, extra_single_user.mat, extra_num_antennas{,_N4,_N6,_N8,_N10}.mat | AS columns re-run with the swap search (`rerun_as_swap.m`, resumable per value; `extra_num_antennas([], [4 6 8 10], {'AS'})`), same drops and channel samples | one AS search in all figures; all Sec. V numbers unchanged (`verify_numbers`) |
| I109 | ma_secrecy_matlab/functions/new_figure.m | figures created without menu and tool bars | Octave (qt) shifted the first figure after `close all` down by 0.27 in and cut its x-label |
| — | main_preview.pdf; ma_secrecy_matlab/readme.tex, readme.pdf | rebuilt; readme: Fig. 3–8 numbering, AS swap search for all N, `rerun_as_swap.m`, `plot_fig8.m`, run times, long table rows split (no overfull box) | consistency |

## Round rev-5c — simulation section: Fig. 7 and figure formatting

| ID | file:line | What | Why |
|---|---|---|---|
| I111 | main.tex:651–670 | Fig. 7: double-column figure (M = 3, M = 1) → single-column figure of the M = 1 panel (y-axis "Ergodic secrecy rate"); Fig. 7 now defined at the start of V-F and Fig. 8 at the start of V-G | M = 1 panel is the only support of the single-LU claim; the M = 3 panel repeats Figs. 5–6 at Δ = 0.1 rad |
| I111 | main.tex:660 | V-F rewritten: M = 1 first (rate-oriented MA = FPA; gain only from Eve-aware positioning; 9% / 79% / 33% at Δ = 0.02 / 0.2 / 0.5 rad; reasons for small and large Δ); M = 3 summarized (2.4% / 14.8% / 10.7% at Δ = 0.02 / 0.1 / 0.5 rad) | conciseness; numbers recomputed by verify_numbers (V-F block added) |
| I112 | ma_secrecy_matlab/functions/fig_style.m, manual_legend.m, place_legend.m (new), text_width.m (new), plot_fig3–8.m | all figure text 9 pt (was 8/9/7 pt); panels 3.5 × 2.6 in (was 3.5 × 2.45 in); markers 5 pt; curve widths 1.0 pt (proposed 1.2 pt); legends sized from Times-Roman glyph widths and placed at axes corners; Fig. 5(b) legend in the common style; y-limits adjusted where the larger legends would cover curves (Fig. 5(a) 0–40, Fig. 6(a) 14–26, Fig. 7 3–12) | IEEE journal graphics guidance (≈9–10 pt at final size; one column 3.5 in, two columns 7.16 in); identical layout in MATLAB and Octave |
| I113 | functions/plot_fig5.m | "Proposed w/o AN" labeled next to its curve; inset with 9-pt integer ticks and an in-plot "20 dB" label | legend width; readability |
| I112 | functions/save_figure.m | Octave PNGs: 600 dpi recorded in the header with ImageMagick (pixels unchanged) | Octave writes 72 dpi, which reads as a 29-in-wide image |
| — | replot_all.m, run_all.m, rerun_as_swap.m, extra_angle_offset.m, extra_single_user.m, main_schemes.m, verify_numbers.m, readme.tex/pdf; results/fig7_essr_offset.png (new), fig7a_essr_offset_M3.png and fig7b_essr_offset_M1.png (removed) | figure numbers, plot calls, and descriptions updated | consistency |

## Round rev-6a — synchronization with the author's reference version v7

| ID | file:line | What | Why |
|---|---|---|---|
| I114 | main.tex (whole file except Sec. V) | text, equations, preamble (revision marks \rev, red), and bibliography taken from main_revised_v7.tex: Lemma 1 and Proposition 2 turned into inline derivations, Remark 1 (Eve-aware AN) added, ζ_e⁻¹ replaces σ̄_e², \hat R replaces \tilde R, R_m replaces \bar R_m, r_m replaces y_m, F_m(p;q) replaces f_m(p;q), \varkappa in Prop. 1, new contribution paragraph, etc. | author's reference version (merge only) |
| I114 | main.tex (25 places) | reference notation \rev{\mathbf f}_m for the normalized ZF vector replaced by \wb_m (w̄_m) | author: keep the original ZF notation |
| I115 | main.tex:Sec. V-B, V-D, V-G | eq:esrapprox → $\sum_{m=1}^M\hat R_m^{\mathrm{sec}}$; eq:alphastar → "$\alpha^\star$ in Section~\ref{sec:insight}"; Proposition~\ref{prop:wf} → \eqref{eq:wf} (×2), worded as in the reference | labels removed by the synced Secs. III–IV; all other Sec. V text unchanged |
| I116 | main.tex (bibliography) | five new references from the reference, verified (arXiv ×4, OpenAlex/DOI ×1); ChenArxiv2026 "early access" | author's reference version |
| — | main_preview.pdf | rebuilt (14 pages, no errors, undefined references, or overfull boxes; citation order = bibliography order) | build check |

## Round rev-6b — Stage 2 review (read-only)

| ID | File:line | What | Why |
|---|---|---|---|
| I117–I140 | review/review_report.txt (new), review/ISSUES.md | Stage 2 review report (High: none; Medium: 4; Figure: 8; Low: 11) and issue entries, all "proposed" or "needs-decision" | author's instruction: report first, modify only after item-by-item approval; no change to main.tex or the code |

## Round rev-6c — implementation of the Stage 2 items approved by the author

| ID | File:line | What | Why |
|---|---|---|---|
| I117 (S-3a) | main.tex:567 | "Similar to [ChenArxiv2026]" → "\rev{As in} [ChenArxiv2026]" (v7 wording); \tilde\phi and the sentence on Δ kept | author: follow the report's recommendations |
| I117 (S-3b) | main.tex:569 | "is executed from ... and two sets" → "is initialized with ... and with two sets" (v7) | same |
| I117 (S-3d) | main.tex:592 | v7 wording ("confirms its accuracy at the optimized antenna positions", "In contrast", "all tested cases", gap "varies by less than 0.25 bps/Hz ... (from 1.52 to 1.76)"); ranking claim qualified: preserved at 20 dB and for P_tot/σ² ≥ 10 dB, below 10 dB only the order of the benchmarks differs | verify_numbers.m (fig5_snr.mat, F vs essr): spread 0.2406; rankings equal at every SNR ≥ 10 dB; proposed first at all SNRs |
| I117 (S-3g) + I119 (M-2) | main.tex:611 | "For P_tot/σ² ≥ 10 dB, the proposed design allocates less power to the AN than all the benchmarks, ..., because the optimized positions decrease Ξ_m(t) in (32)"; former last sentence merged (v7) | fig5_snr.mat (anfrac): at 5 dB 0.039 vs AS 0.004 and FPA 0.028 |
| I117 (S-3h) | main.tex:615 | "where the ESSRs of the FPA and AS do not depend on A" (v7) | grammar |
| I117 (S-3i) + I136 (L-7) | main.tex:617 | "for which the AN occupies a single dimension" (v7); N = 8 proposed vs N = 16 rate-oriented MA: "slightly outperforms" | extra_num_antennas.mat: +0.2275 bps/Hz, paired SE 0.080 |
| I117 (S-3j) | main.tex:628 | "can hardly" → "cannot effectively" (v7); sentence on the sparse FPA kept | author |
| I117 (S-3c, S-3f) | main.tex:576, 609 | no change (AS footnote and V-D benchmark explanations kept as recommended) | author |
| I118 (M-1) | main.tex:609; plot_fig5.m; fig5_snr.m:6 | sentence on the design without AN deleted; curve and direct label removed from Fig. 5(a) (MA_noAN still computed and stored in fig5_snr.mat, not plotted) | contradicted V-A (all schemes use Algorithm 1) |
| I120 (M-3) | main.tex:617 | "approaches the rate-oriented MA as N increases and slightly exceeds it for N = 16" | paired differences resolved only at N = 16 (+0.44, SE 0.18) |
| I121 (M-4) | main.tex:363, 685 | ϰ replaced: Proposition 1 "as κ_1 → ∞ with fixed ratios κ_m/κ_1 > 0, m ∈ M"; App. B "K = κ_1 K_0 with K_0 ≜ diag(1, κ_2/κ_1, ..., κ_M/κ_1) ≻ 0" (7 occurrences) | glyph next to κ_m; statement unchanged |
| I122 (F-0) | main.tex:571 | new sentence: at 20 dB, the standard error of the average ESSR difference between any two schemes does not exceed 0.22 bps/Hz | F-0(3), option "sentence in V-A"; max over the 10 pairs = 0.2167 |
| I122 (F-0) | main.tex:585, 598; functions/plot_fig5.m, plot_fig6.m, plot_legend_strip.m (new) | one-row legend shared by the two panels of Figs. 5 and 6 (results/legend_main_schemes, natural size, 9 pt); in-axes legends removed; y-ranges 5(a) [0, 35], 5(b) [0, 0.6], 6(a) [14, 24], 6(b) [10, 24]; inset of 5(a) moved into the freed upper-left area | F-0(2) |
| I122 (F-0) | functions/save_figure.m, plot_legend_strip.m | PNG export drops the ancillary chunks (pixels identical, files reproducible byte for byte); MATLAB path unchanged (vector PDF/EPS), legend strip drawn at box size in MATLAB | F-0(1); the 254-gray seen in the review renders is a pdftoppm downsampling artifact (images are DeviceRGB, pure white at native resolution) |
| I124 (F-2) | main.tex:196-219 | Fig. 2 redrawn: first block split into "Optimize t and powers (statistical CSI)" → "Move MAs"; braces state "t and powers fixed" (frame) and "precoders and AN updated" (CI); \footnotesize; wider last CI box | F-2; p, q, w̄_m, P⊥ are named in words because they are defined only in Sec. III-A |
| I128 (F-7) | extra_single_user.m; results/extra_single_user.mat; functions/plot_fig7.m | Δ = 0.4 rad added (Octave 8.4, same parameters and drop seeds as the stored points, merged by scheme name, old rows unchanged); in-figure annotation removed, both legend entries kept | F-7(a), (b) |
| I129 (F-8a) | functions/scheme_style.m, curve_style.m, plot_curve.m, manual_legend.m | EP benchmarks: pentagram (optimized α), right-pointing triangle (α = 0.5); star markers drawn 1.4× larger | F-8(a) |
| I131 (L-2) | main.tex:76 | "..., whereas most MA-enabled PLS designs assume that this delay is negligible or tolerable [YuArxiv2025]." | source, Sec. 2.2.2: "most of these investigations assume that the latency of antenna movement is negligible or tolerable" (MA PLS works) |
| I132 (L-3) | — | checked, no change | [ZhuArxiv2024NF] Sec. III-D: APV on statistical CSI, DBFM on instantaneous CSI (verbatim) |
| I135 (L-6) | main.tex:605 | "attains more than 95% of its total increase within three iterations, and converges within about 15 iterations" | fig4_convergence.mat: smallest fraction 0.9575 |
| I138 (L-9) | main.tex:628 | sparse FPA not monotonic in Δ: Eve approaches a grating lobe around Δ = 0.3 rad, which increases ρ_1(t) | extra_single_user.mat: 7.90 / 7.61 / 7.99 bps/Hz at Δ = 0.2 / 0.3 / 0.4; mean ρ_1 of the sparse FPA 0.279 / 0.319 / 0.319 / 0.252 at Δ = 0.2 / 0.25 / 0.3 / 0.4 |
| I139 (L-10) | notation.tex:45 | unused macro \sbe deleted | — |
| — | ma_secrecy_matlab/verify_numbers.m | new checks for every new or changed statement in Sec. V (paired SE, ranking, 95%, AN fraction ≥ 10 dB, crossover, N = 8 vs 16, Δ = 0.4, ρ_1 of the sparse FPA) | CLAUDE.md rule 3 |
| — | ma_secrecy_matlab/readme.tex, readme.pdf | updated: legend strip, Fig. 5 without the w/o-AN curve, Δ grid of Fig. 7, Fig. 8 markers, PNG export | documentation |
| — | results/*.png, main_preview.pdf | all figures replotted; manuscript rebuilt (14 pages; 0 errors, undefined references, overfull boxes, or LaTeX warnings) | build check |

## Round rev-7a — revision plan (no manuscript, code, or result changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I141–I151 | review/revision_plan_rev7.md (new), review/ISSUES.md | unified revision plan for questions (2)–(7): MM comparison with Zheng et al., feasibility and predicted impact, macro assessment, Δ, ergodic-approximation layers, sample size, benchmark redesign, Section V structure, Rician-factor figure | author's request: plan first, apply after approval |

## Round rev-7b — D1 verification and final selection (no manuscript or production-code changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I141 (D1) | review/experiments/rev7b_d1/ (new: experiment copies, d1_A/B/C.mat, logs, checks) | small-scale S0-vs-S1 verification: 10 drops at 20 dB; S0, Stage 1 only, S1-best (oracle curvature), S1-Zheng (Lemma 1 + closed-form curvature of Zheng et al.), and both without Stage 1 | author's request (D1 Q1–Q3) |
| I141–I151 | review/rev7b_d1_report.md (new) | answers to Q1–Q3, D2 recommendation, benchmark list, figure assignment (layout L-A′), legend label sets A/B/C with measured widths, final selection of D1–D11 | author's request; decisions delegated to Claude by the author on 2026-11-24 |
| I141–I151 | review/ISSUES.md:200–214 | decisions and statuses recorded (decided; implementation in rev-7c) | shared state |

## Round rev-7c/7d — execution of the rev-7 selection (decisions delegated by the author on 2026-11-24)

Simulations: all Section V results rerun in Octave 8.4 (100 drops, 10³ channel realizations; Fig. 3 unchanged with 10⁴), four to five parallel sessions, about 3.1 h. Every number below is printed by `ma_secrecy_matlab/verify_numbers.m`; the full output is in `review/verify_numbers_rev7.txt`.

| ID | File:line | What | Why |
|---|---|---|---|
| I145 (D5) | default_params.m | `S = 1000` (was 5000) | D5 |
| I147 (D7) | functions/power_opt.m (`'eq'`), ao_optimize.m, evaluate_schemes.m (`MA_eq`, `FPA_eq`), pa_schemes.m (new), scheme_style.m | equal-power benchmarks p_m = q = P_tot/N; dotted lines with filled markers in the color of the counterpart | D7 (2 × 2 design) |
| I142 (D2c) | functions/an_highsnr.m (new), evaluate_schemes.m (`anpred`), sweep_schemes.m, plot_fig5.m | high-SNR prediction 1 − α⋆ of the AN fraction (root of eq:alphastar), drawn as dotted saturation levels in Fig. 5(b) | D2(c) |
| I144 (D4) | ao_optimize.m (`iters`), fig4_convergence.m (`essrIt`), plot_fig4.m, fig_palette.m | Monte Carlo ESSR of the iterates (N = 8, 20 dB) in Fig. 4, purple with filled markers | D4 |
| I149 (D9) | fig5_snr.m, functions/plot_fig6.m (new), plot_fig7.m (was plot_fig6.m), fig7_region.m (was fig6_region.m) | layout L-A′: Fig. 5 (a) ESSR, (b) AN fraction; new one-column Fig. 6 (2 × 2 power allocation); Fig. 7 (A, N) | D9 |
| I151 (D11) | fig8_rician.m (new), functions/plot_fig8.m (new), sweep_schemes.m (`kappa_common`) | Fig. 8: ESSR vs. (a) κ = κ_m = κ_e, (b) κ_e | D11 |
| I142 (D2d) | extra_mm_compare.m (new), functions/mmcmp_*.m (new, ported from review/experiments/rev7b_d1) | Stage 2 vs. the surrogate of [ZhengTCOM2025], 100 drops | D2(d) |
| I143, I147 | functions/plot_offset.m, plot_pa_spread.m (renamed), extra_pa_hetero.m (was fig7_power_allocation.m), results/extra_pa_hetero.mat (renamed), run_all.m, replot_all.m | removed figures and sections kept as supplementary scripts (not rerun) | D3, D7 |
| — | extra_as_swap_check.m | ESSR of the exhaustive subset evaluated by Monte Carlo instead of read from extra_num_antennas_N<N>.mat, which hold swap subsets since the AS unification | the check would otherwise compare the swap search with itself |
| — | verify_numbers.m | rewritten for the new Section V; uses results_dir() | CLAUDE.md rule 3 |
| — | readme.tex, readme.pdf | new scripts, schemes, outputs, figures, run times; equation numbers updated to the current main.tex (they were stale: e.g., water-filling (40) → (37), "Proposition 2" removed) | documentation |
| — | results/ | new: fig6_essr_power, fig7a/7b, fig8a/8b PNGs, fig7_region.mat, fig8_rician_a/b.mat, extra_mm_compare.mat; rerun: fig4, fig5_snr, extra_num_antennas*, extra_random_eve_M3, extra_grid_check, extra_as_swap_check; removed: fig6_region.mat, fig6a/6b, fig7_essr_offset, fig8_pa_spread PNGs | reruns |
| — | main.tex:39–46 | revision marks: previous round accepted, this round in red | file convention |
| I142 (D2b) | main.tex:391 | III-D 2): ρ₁ = 0 optimal for any (p₁, q); sufficient region condition λ/(2‖a_e − a₁‖) + (N/2 − 1)D_min ≤ A (even N, D_min ≤ λ/(2‖a_e − a₁‖)); infeasible if λ/(2‖a_e − a₁‖) > √2 A | D2(b), exact remark without a figure |
| I142 (D2c) | main.tex:399 (eq:alphastar), 443 (eq:qstat) | III-D 3): α⋆ for unequal Ξ_m as the unique root of a strictly concave objective; IV-A: stationarity condition of q⋆ with its interpretation | D2(c) |
| I142 (D2a) | main.tex:507 | IV-B: backtracking terminates after at most 1 + ⌈log₂(L/δ₀)⌉⁺ trials; accepted δ_n ≤ max{δ₀, 2L} | D2(a) (short form; explicit constant omitted) |
| I150 (D10) | main.tex:573–650 | Section V regrouped: V-A Setup and Benchmarks; V-B Accuracy and Convergence (1), 2)); V-C Secrecy Performance Versus Transmit SNR; V-D Impact of System Parameters (1), 2)) | D10 |
| I145, I148, I147 | main.tex:577–587 | V-A: grid check 0.04% (rerun), standard errors 0.55% / 0.22, 10³ realizations, AS rationale ("reconfigures the array by switching instead of antenna movement"), equal-power benchmark item | D5, D8, D7 |
| I144, I142 (D2d) | main.tex:596–605, Fig. 4 caption | V-B 2): Monte Carlo ESSR along the iterations (15.82 → 20.70 bps/Hz, 1.61–1.76 above the objective); comparison with the surrogate of [ZhengTCOM2025]: objective within 0.1%, curvature ≈ 12×, MM iterations 2.6× | D4, D2(d) |
| I143 (D3), I147 (D7) | main.tex:607–629, Fig. 6 (new) | V-C: gains 14.8% / 31.1% at 20 dB; random-Eve gain 10.3%; AN fraction predictions 0.29 / 0.49 vs. 0.28 / 0.49 at 30 dB; Fig. 6 paragraph (equal-power loss 1.79–1.94 bps/Hz for the MAs, 1.83 → 0.64 for the FPA) | D3, D7 |
| I151 (D11) | main.tex:631–646, Fig. 8 (new) | V-D 2): Rician factors (spread < 0.04 bps/Hz at κ = −10 dB; gains 19.3% / 49.4% at κ = 20 dB; gain over the rate-oriented MA 1.0% → 17.0% from κ_e = −10 to 20 dB) | D11 |
| I143, I147 | main.tex (former V-F, V-G, Figs. 7–8) | removed: AoD-offset subsection and figure, power-allocation subsection and figure, heterogeneous-LU discussion | D3 (option C), D7 |
| — | main.tex:80, 651 | contributions and conclusion: "its gain persists for a single LU" (no longer simulated) → gain grows with the Rician factor of Eve | consistency with the new Section V |

## Round rev-8a — analysis of the author's figure guidelines and items 2.1–2.7 (no manuscript or production-code changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I152–I160 | review/revision_plan_rev8.md (new), review/ISSUES.md | point-by-point analysis and recommendations; unified plan and decision checklist | author's request |
| I152, I153, I155, I156, I159 | review/experiments/rev8a_figstyle/ (new: proto_figs.m, previews) | prototype of the proposed figure style on the stored rev-7 data (production plot code unchanged) | to decide on the figures by looking at them |

## Round rev-8b — implementation of the approved rev-8 plan (author's approval of all recommendations, 2026-11-26)

| ID | File:line | What | Why |
|---|---|---|---|
| I157 | main.tex:292 | pointer to Remark 1 replaced by one sentence on why the AN is isotropic (no CSI of Eve per CI, unknown eavesdroppers, attribution of the gain to the MAs) | plan §2.4 |
| I157 | main.tex (former 371–373) | Remark 1 (Eve-aware AN, `rem:an`) deleted | plan §2.4 |
| I158 | main.tex:398 | III-D 3): sentence linking (33) to [Zhou2010]: for M = 1 and κ_e = 0, Ξ₁ = 1 and α⋆ = 1/2, the equal split that is near-optimal for non-colluding eavesdroppers in Rayleigh fading | plan §2.5 |
| I154 | main.tex:571 | V-A: Eve's AoDs stated as θ₁ + 0.1 cos φ̃, φ₁ + 0.1 sin φ̃ (rad) without the symbol Δ; ρ₁ of the FPA exceeds 0.94 (verify_numbers V-A) | plan §2.1 |
| I154 | main.tex:557, 564, 592, 607, 615 | captions of Figs. 3–7: only swept or non-default parameters (N = 8, M = 3, A = 4λ, 20 dB, Δ removed where default; Fig. 7 keeps "with N = 8" / "with A = 4λ") | plan §2.1 caption rule |
| I155 | main.tex:564 | Fig. 4 caption: Monte Carlo clause and "lines without markers" removed | plan §2.2 |
| I155 | main.tex:598 | V-B 2): the three sentences on the Monte Carlo ESSR of the iterates removed | plan §2.2 (reverses D4/I144) |
| I159 | main.tex:592 | Fig. 5 caption: dotted-line clause replaced by "the high-SNR predictions in (b) are evaluated by (33) for the designs at 30 dB" | plan §2.6 |
| I158, I159 | main.tex:621 | V-C: predictions marked by crosses; they exceed the AN power fractions of Algorithm 1 at 30 dB by at most 0.011 for all five schemes although (33) assumes equal user power; α⋆ = 0.71 (proposed) vs. 0.51 (FPA, close to the equal split of [Zhou2010]) | plan §2.5–2.6; numbers from verify_numbers (V-C) |
| I158 | main.tex:623 | Fig. 6 paragraph: optimal AN fraction "(0.29 versus 0.49 for the FPA at 30 dB)" added | plan §2.5 echo |
| I152 | main.tex (Figs. 5, 7, 8 environments) | `\includegraphics{legend_main_schemes}` lines removed | plan §1.1 |
| I156 | main.tex:627–633 | Fig. 8 is a one-column figure (`fig8_essr_kappae`); caption "ESSR versus the Rician factor κ_e of Eve with κ_m = 10 dB" | plan §2.3 |
| I156 | main.tex:638 | V-D 2): common-κ result stated in text ("figure omitted for brevity"; < 0.04 bps/Hz at −10 dB; 19.3% and 49.4% at 20 dB); reference to Fig. 8 instead of 8(b) | plan §2.3; numbers from fig8_rician_a.mat |
| I157 | main.tex:643 | conclusion: joint design of the AN covariance and the antenna positions added to the future work | plan §2.4 |
| I154 | notation.tex:48 | unused macro `\Derr` deleted | plan §2.1 |
| I153 | functions/fig_palette.m, scheme_style.m | FPA (and Fig. 4 "MM only") charcoal 3D3D3D; proposed line width 1.4; black for analytical marks; header comments state the grammar (color = scheme, line style = array type) | plan §1.2 |
| I152, I159 | functions/plot_fig5.m | in-panel legends; inset moved to the lower right (label "20 dB" in its upper-right corner); (b) black × at 30 dB for all five schemes with legend entry, y 0–0.8 | plan §1.1, §2.6 |
| I155 | functions/plot_fig4.m; fig4_convergence.m | single-hue Algorithm 2 curves, N by line style, direct SNR labels, 3-entry legend, y-label "Objective value of (P3) (bps/Hz)"; the Monte Carlo evaluation of the iterates is no longer computed (each drop and random initialization has its own seed, so the other stored fields are unaffected) | plan §2.2 |
| I152 | functions/plot_fig7.m, plot_fig8.m (new signature `plot_fig8(resB)`), legend_rows.m (new); fig8_rician.m, replot_all.m | in-panel legends; Fig. 7(a) y 14–26; Fig. 8 one panel, y 12–22, legend lower left; `plot_legend_strip.m` and the PNGs `legend_main_schemes`, `fig8a_essr_kappa`, `fig8b_essr_kappae` deleted | plan §1.1, §2.3 |
| I153 | functions/manual_legend.m, curve_style.m | legend text aligned on the baseline (Octave centers 'middle' on the actual glyphs, which misaligned entries with and without descenders); optional explicit marker size `st.ms` | visual check of the replotted figures |
| — | results/fig3*–fig8*.png | all figures replotted from the stored results (no new main simulation) | plan §3 |
| I158, I159 | verify_numbers.m | Monte Carlo lines of V-B 2) removed; 30-dB predictions and AN fractions for all five schemes, largest/smallest difference, α⋆ of the proposed design and the FPA; V-D 2) labels "common kappa (text)" / "Fig. 8" | rule 3 |
| — | readme.tex/.pdf | Fig. 4, 5, 7, 8 descriptions, palette, legends, outputs, scheme table (FPA_noAN), new scripts; output table set with p-columns (it overflowed by 158 pt before) | documentation |
| I161–I164 | extra_num_users.m, extra_eve_beta.m, extra_no_an.m (new); extra_eve_aod_error.m, functions/design_scenario.m (stale "Section V-H" headers); functions/evaluate_schemes.m (`FPA_noAN`), scheme_style.m, plot_candidates.m (new); run_all.m (SUPPLEMENTARY block) | candidate comparisons requested by the author (not in main.tex); results and analysis in rev-8c | author's request |

## Round rev-8c — candidate comparisons and the author's items 1–3 (2026-11-26)

| ID | File:line | What | Why |
|---|---|---|---|
| I161–I164 | results/extra_num_users*.mat, extra_eve_aod_error.mat, extra_eve_beta.mat, extra_no_an.mat (new or rerun; S = 10^3, 100 drops) | full runs of the four candidate comparisons (about 55 min in four parallel sessions); M = 3, zero AoD error, and β_e = 0 dB reproduce Fig. 5 at 20 dB exactly | author's request |
| I161–I164 | review/experiments/rev8c_candidates/analyze_candidates.m, analysis.txt (new) | all numbers of the candidate text | rule 3 |
| I161–I164 | functions/plot_candidates.m; results/supp_essr_users, supp_essr_aod_error, supp_essr_betae, supp_essr_noan, supp_fig6_noan (.png) | candidate figures in the main-figure style | author's request |
| I161–I164 | main_candidates.tex/.pdf (new; 16 pages, clean build) | independent review copy of main.tex with the candidate text (blue, tagged [C1]–[C4]) and Figs. 9–13; Figs. 3–8 keep their numbers; main.tex unchanged by the candidates | author's request ("saved independently") |
| I165 | functions/plot_fig4.m | Fig. 4: SNR by color with color-matched labels "P_tot/σ² = 10 dB" and "P_tot/σ² = 20 dB"; legend (two columns) lists only the line styles in a neutral color; MM only in red (20 dB) dotted | author's item 1 |
| I166 | functions/plot_fig5.m; main.tex:592 (caption), main.tex:621 (V-C) | Fig. 5(b): black dotted high-SNR limit lines (15–30 dB) for the proposed design and the FPA, legend entry "High-SNR limit, (33)"; caption and text say "limits ... shown by dotted lines"; verify_numbers labels updated | author's item 2 |
| I167 | functions/fig_style.m, plot_fig3.m, plot_fig5.m, plot_fig7.m | two-column legends in all figures; legend font 8 pt (axes 9 pt), row 0.15 in, line samples 0.22 in, column gap 0.10 in | author's item 3 |
| I165–I167 | readme.tex/.pdf | Fig. 4/5/7 descriptions, style row (legend 8 pt), palette roles, supp_fig6_noan | documentation |
| — | results/fig3*–fig8*.png | replotted; main.tex rebuilt (14 pages, clean) | items 1–3 |


## Round rev-8d — author's selection (2026-11-26): C1 and C4 adopted, B1 adopted in minimal form, minor insights removed

| ID | File:line | What | Why |
|---|---|---|---|
| I161 | main.tex:629–635 | Fig. 8 becomes a figure* with (a) ESSR vs the number of LUs M (`fig8a_essr_users`) and (b) ESSR vs κ_e (`fig8b_essr_kappae`); label `fig:param` | C1 adopted |
| I161 | main.tex:641 | V-D 2) "Number of LUs": at M = 1 the rate-oriented MA equals the FPA (approximate rate of a single LU independent of t), the proposed design +77.2%; AN fraction 84% (FPA) vs 50%; gain over the rate-oriented MA 2.47–3.39 bps/Hz; gains over the FPA and sparse FPA grow for M ≥ 3 to 64.4% and 47.4% at M = 6; FPA saturates for M ≥ 5 (the drop from M = 5 to 6, −0.20 bps/Hz, is within its standard error 0.46, so no decrease is claimed); Rician item renumbered 3) and refers to Fig. 8(b) | C1 adopted; numbers in verify_numbers (V-D2) |
| I164 | main.tex:607 | Fig. 6 caption: "... with the power allocation of Algorithm 1, with equal power p_m = q = P_tot/N, and without AN (q = 0) ..." | C4 adopted (Fig. 10 layout) |
| I164 | main.tex:625 | V-C: paragraph on the no-AN curves (nearly coincide for ≤ 5 dB; saturation; AN gain 58.9% / 121.1% at 20 / 30 dB; MAs over FPA without AN 30.5–31.2% for ≥ 5 dB; complementary gains) | C4 adopted; numbers in verify_numbers (V-C) |
| I168 | main.tex:387 | III-D 2): the sufficient condition for ρ₁(t) = 0 (pairs of MAs), the infeasibility condition, and the conclusion on the required region size removed; the statement that any feasible t with ρ₁(t) = 0 maximizes the approximate secrecy rate is kept | minor insight not examined in Section V (author's guideline: highlight the core focus) |
| I168 | main.tex (checked, kept) | kept after the check: III-D 1) κ_e = 0 case (Fig. 8(b)); III-D 2) footnote on the exact rate for M = 1 (Fig. 8(a)); III-D 3) α⋆ = 1/2 link (analytical, referred to in V-C); IV-A interpretation of (38) (links to Fig. 5(b)); footnote on multiple non-colluding Eves (exact one-line extension of Algorithm 1, needs no simulation); IV-C complexity statements (analytical) | redundancy check |
| I161, I164 | functions/plot_fig6.m, plot_fig8.m (new signatures `plot_fig6(res, resN)`, `plot_fig8(resU, resB)`), scheme_style.m (labels "MA, no AN", "FPA, no AN"); fig5_snr.m, extra_no_an.m, extra_num_users.m, fig8_rician.m, replot_all.m, run_all.m (extra_no_an, table_mechanisms, extra_num_users moved to the main list; extra_eve_aod_error and extra_eve_beta stay supplementary) | Figs. 6 and 8 from the stored results (no new runs) | C1/C4 adopted |
| I168 | table_mechanisms.m (new), results/table_mechanisms.mat | ρ₁, normalized η_m, ξ_m, ψ, Ξ_m of the designs at 20 dB (same drops as Fig. 5; per-drop ESSRs identical to fig5_snr.mat) | B1 adopted |
| I168 | main.tex:619 | V-C: two sentences instead of a table (author's clarification: keep only what is necessary): ρ₁ 0.98 → 0.52, ξ₁ 54.5 → 24.7, ψ 13.3 → 58.3 (FPA → proposed); rate-oriented MA 0.83 / 53.4 / 25.6 | B1, minimal form |
| I168 | main.tex:380 | III-D 1): the explicit minimum of c_m(t) and maximum of d(t) (derivation not used or verified later) replaced by "both effects are strongest if v(t) = 0, i.e., ..." | author's guideline: delete derivations of little value that are not verified later |
| — | verify_numbers.m | lines for Fig. 6 (no AN), the mechanism numbers, Fig. 8(a); Rician lines relabeled V-D3 | rule 3 |
| — | readme.tex/.pdf | Figs. 6 and 8, Table I, scripts, scheme labels, outputs | documentation |

## Round rev-8e — benchmark suite: one FPA, APS instead of AS, Eve-nulling MA (author's items 1–4)

| ID | File:line | What | Why |
|---|---|---|---|
| I170–I173 | functions/main_schemes.m | suite {Proposed, rate-oriented MA, Eve-nulling MA, APS, FPA} | items 1, 2, 4 |
| I173 | functions/eve_nulling_positions.m (new), evaluate_schemes.m ('MA_null') | element-wise search over the Stage-1 grid minimizing ‖H̄ᴴ(t)ḡ(t)‖² (same initializations; best of them), then Algorithm 1 | item 4 |
| I171 | evaluate_schemes.m ('APS'), functions/snap_to_grid.m (new), default_params.m (apsStep = 0.5) | APS = Algorithm 2 with grid spacing λ/2 and mmMaxIter = 0; initializations snapped to the grid (no new random numbers) | item 2 |
| I170–I173 | functions/merge_schemes.m (new), extra_add_schemes.m (new), extra_num_antennas.m, extra_num_users.m (robust merge, optional scheme subset) | the two new schemes added to all stored sweeps with the same drops (about 12 min in four sessions); table_mechanisms rerun with the new suite | rule 3 (no other scheme rerun) |
| I170–I173 | functions/scheme_style.m, fig_palette.m, plot_fig5.m (inset now proposed vs APS), plot_fig7.m; results/fig3*–fig8*.png | styles: Eve-nulling MA ochre solid ▽, APS teal dash-dot △; figures replotted | items 1, 2, 4 |
| I170–I173 | main.tex:578–586 | V-A benchmark list: Eve-nulling MA and APS added (with [HuTVT2025] for APS), AS (and its swap-search footnote) and sparse FPA removed, "No AN" item added; rate-oriented MA described as exploiting only the LU decorrelation | items 1–4 |
| — | main.tex:597 | V-B 1): gap 1.57–1.76 bps/Hz (< 0.2 across the schemes); approximate and actual rankings coincide at all SNRs (new suite) | verify_numbers |
| I173 | main.tex:620 | V-C: Eve-nulling MA ρ₁ = 0.47, ψ = 56.9, η at 82% of its bound vs 98% (proposed); beats the rate-oriented MA for ≥ 10 dB, not at 0 dB; proposed +8.0% at 20 dB; "neither group of mechanisms suffices alone"; APS 0.5–1.5% below the proposed design; AS / sparse-FPA sentences and the aperture conclusion removed | items 1, 2, 4 |
| I173 | main.tex:622 | V-C: AN fraction of APS close to the proposed one, Eve-nulling MA in between (replaces "comparable to that of the FPA") | new suite |
| I170–I173 | main.tex:638, 640 | V-D 1): Eve-nulling MA above the rate-oriented MA for A ≥ 3λ and N ≥ 8, below for N = 4; APS within 0.7% for all A, gap 2.6% (N = 4) → 0 (N = 16); AS / sparse-FPA sentences removed | new suite |
| I173 | main.tex:642 | V-D 2): at M = 1 the Eve-nulling MA and APS match the proposed design (within 0.01 bps/Hz; confirms III-D 2)); Eve-nulling MA below the rate-oriented MA for M ≥ 5; gain over APS 3.5% at M = 6; sparse-FPA numbers removed | new suite |
| I173 | main.tex:644 | V-D 3): rate-oriented MA and FPA decrease with κ_e; Eve-nulling MA above the rate-oriented MA only for κ_e ≥ 5 dB, 5.4–8.5% below the proposed design | new suite |
| — | main.tex:649 | conclusion: benchmarks described as single-mechanism MA designs, discrete positions, and the FPA | new suite |
| — | verify_numbers.m, run_all.m (extra_as_swap_check moved to SUPPLEMENTARY), readme.tex/.pdf | numbers of the new text; documentation of the new schemes, tools and styles | rule 3 |
| I172 | — | PSO not implemented (decision, I172) | item 3 |

## Round rev-8f — benchmark analysis (no manuscript or production-code changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I174–I177 | review/rev8f_benchmark_plan.md (new) | analysis report and revision plan | author's request |
| I175, I176 | review/experiments/rev8f_benchmarks/ (new: pilot.m, shadow/rate_coeffs.m, pilot_output.txt) | APS grid check; approximate ESSR of the FPA with Eve-aware AN (ψ_dir = (N−M)(κ_e d + 1)) at 10/20/30 dB and κ_e = −10/0/20 dB | evidence for the decisions |

## Round rev-8g — final benchmark suite: Eve-nulling MA and APS removed, FPA with Eve-aware AN added, Fig. 6 split

| ID | File:line | What | Why |
|---|---|---|---|
| I174, I175 | functions/main_schemes.m, evaluate_schemes.m (docs) | main suite {Proposed, rate-oriented MA, FPA with Eve-aware AN, FPA}; 'MA_null' and 'APS' kept as supplementary schemes | author's approval of the rev-8f plan |
| I176 | functions/rate_coeffs.m | `sc.anDir`: ψ = (N−M)(κ_e d + 1) for the Eve-aware AN | benchmark definition |
| I176 | functions/mc_rates.m | `sc.anDirG`: exact received AN power of the rank-one AN, (N−M)\|gᴴP⊥ḡ\|²/‖P⊥ḡ‖² | exact Monte Carlo evaluation |
| I176 | functions/evaluate_schemes.m | case 'FPA_ean' (compact UPA; Algorithm 1 with ψ_dir; F and the high-SNR limit with ψ_dir; r.ReApprox stored) | new benchmark |
| I176 | functions/scheme_style.m, fig_palette.m | "FPA with Eve-aware AN" teal dashed △; labels "MA/FPA with equal power", "MA/FPA without AN"; ochre only in supplementary figures | I176, I177 |
| I176 | extra_add_schemes.m (default 'FPA_ean'), table_mechanisms.m (ψ_dir; ReMC, ReApprox, F stored), extra_ean_check.m (new), run_all.m | FPA_ean added to all stored sweeps on the same drops (other schemes unchanged); mechanism table rerun; AN-power oracle check | runs |
| I177 | functions/plot_fig6.m, pa_schemes.m, fig5_snr.m, extra_no_an.m (docs) | Fig. 6 split: fig6a_essr_power_eq (Algorithm 1 vs equal power) and fig6b_essr_power_noan (with vs without AN) | I177 |
| I181 | functions/plot_fig5.m (inset: rate-oriented MA vs FPA with Eve-aware AN; y 0–40; legend rows via legend_rows), plot_fig6.m (y 0–40), plot_fig7.m ((b) y 6–24), plot_fig8.m ((a) y 0–45, legend upper left); results/fig5–fig8 png | legends clear the curves | I181 |
| — | main.tex:80 | intro: "its gain over the MA design of [ZhengTCOM2025] grows with the Rician factor of Eve" | I179 |
| — | main.tex:292 | III-A: pointer to V-A; "does not depend on the CSI of Eve" (was "requires no CSI of Eve in each CI") | the Eve-aware AN also needs no instantaneous CSI of Eve |
| — | main.tex:575 | SE of paired differences ≤ 0.21 bps/Hz (eight schemes of Figs. 5–6) | verify_numbers |
| I174–I176 | main.tex:577–584 | V-A: "first three" adopt Algorithm 1 (differences from the positions and, for the Eve-aware AN, the AN direction); Eve-nulling MA and APS items removed; FPA item before the new "FPA with Eve-aware AN" item (Σ, received AN power and its conditional mean, ψ replaced by (N−M)(κ_e d+1) ≥ ψ); items renamed "MA and FPA with equal power", "MA and FPA without AN" | new suite |
| I178 | main.tex:596 | V-B 1): gap 1.57–1.76 for the isotropic-AN schemes; Eve-aware AN gap 1.11 (wiretap rates 2.18 vs 2.63, rank-one AN power fluctuates more); AN power of Algorithm 1 near-optimal (+0.09% by an oracle grid); rankings coincide except the two FPA schemes at 0 dB (0.01 bps/Hz) | verify_numbers |
| I177 | main.tex:604–610 | Fig. 6 as figure* with (a) fig6a_essr_power_eq and (b) fig6b_essr_power_noan; caption | I177 |
| I176 | main.tex:620 | V-C Fig. 5(a): gains 14.8/19.1/31.1% over the rate-oriented MA / FPA with Eve-aware AN / FPA; Eve-aware AN raises the normalized AN power at Eve to 46.4 (< 58.3 of the proposed design; Eve nearly orthogonal to the null space), ξ₁ stays 54.5; +10.1% over the FPA, below both MA designs at all SNRs; Eve-nulling and APS sentences removed | table_mechanisms, verify_numbers |
| — | main.tex:622 | V-C Fig. 5(b): limits exceed the AN fractions by at most 0.013 (four schemes; was 0.011); Eve-aware AN fraction 0.35 at 20 dB, below the FPA for ≥ 15 dB; APS / Eve-nulling sentence removed | verify_numbers |
| I177 | main.tex:624, 626 | "Fig. 6(a)", "Fig. 6(b)" | split |
| I179 | main.tex:638 | V-D 1) region: both FPA schemes independent of A; at A = 1.5λ the Eve-aware AN beats the rate-oriented MA and is 0.9% above the proposed design; gain 26.2% at A = 6λ; Eve-nulling / APS sentences removed | verify_numbers |
| I179 | main.tex:640 | V-D 1) N: two FPA schemes coincide at N = 4 (one-dimensional null space); Eve-aware AN gains most with N (its normalized AN power at Eve scales with N−M), beats the rate-oriented MA for N ≥ 12; gain of the proposed design over it 70.9% → 1.5%; Eve-nulling / APS sentences removed | verify_numbers |
| — | main.tex:642 | V-D 2): Eve-aware AN +35.6% over the FPA at M = 1, proposed +30.7% over it; its gain over the FPA → 2.6% at M = 6 (N−M = 2); both FPA schemes saturate for M ≥ 5; gains 64.4% / 60.1% at M = 6; Eve-nulling / APS sentences removed | verify_numbers |
| I180 | main.tex:644 | V-D 3): common-κ claim restricted to the MA designs and the FPA (< 0.04 bps/Hz); gains at κ = 20 dB 19.3 / 31.5 / 49.4%; Eve-aware AN below the FPA for κ_e ≤ 0 dB (5.2%; 2.8% at κ = −10 dB) with its cause; proposed 16.6–20.4% above the Eve-aware AN; Eve-nulling sentence and the "balanced with the decorrelation among the LUs" clause removed (it relied on the Eve-nulling MA) | verify_numbers, check_ean_direction |
| I179 | main.tex:649 | conclusion: outperforms "the rate-oriented MA design, with a gain that grows with the Rician factor of Eve, and the FPA, even with Eve-aware AN unless the movable region is very small" | new suite |
| — | verify_numbers.m, review/verify_numbers_rev8.txt, review/experiments/rev8g_benchmarks/ (analyze_suite.m, analysis.txt, check_ean_direction.m/.txt), readme.tex/.pdf, main_preview.pdf | numbers and evidence of the new text; documentation of the suite, files and styles | rule 3 |

## Round rev-9a — modeling–derivation review (no manuscript or code changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I182–I198 | review/rev9_modeling_review.md (new) | review along modeling → analysis → algorithm with the IEEE modeling and derivation guidelines; 17 recommendations (R1–R17) with draft text; derivations re-checked; equation numbers checked against main.aux | author's request (report only) |

## Round rev-9b — implementation of R1–R14 of the modeling–derivation review (author's approval; R4 and R5: delete)

| ID | File:line | What | Why |
|---|---|---|---|
| I182 (R1) | main.tex:333 | III-B: in the LoS-dominant and high-SNR regime, (20) underestimates the rate by a gap independent of t: (18) becomes tight, the Wishart step overestimates [(HᴴH)⁻¹]_{m,m} by a factor approaching N/(N−M), so R_m − R̂_m → log₂(N/(N−M)) | size of the approximation loss at the step that makes it; verified by fig3_accuracy.mat |
| I182 (R1) | main.tex:591 | V-B 1): the explanatory sentence (moved to III-B) replaced by the check "toward the limit M log₂(N/(N−M)) = 2.03 bps/Hz …, e.g., to 1.99 bps/Hz for κ = 20 dB in Fig. 3(b)" | verify_numbers (new V-B1 lines) |
| I183 (R2) | main.tex:411 | III-E: (P3) differs from (P2) only by (20) and (27); t-independent gap of (20) and asymptotic exactness of c_m, d (Proposition 1) make (P3) a suitable surrogate for the position design | exact/approximate bookkeeping; Proposition 1 now used in the main text |
| I184 (R3) | main.tex:~504 | IV-B: backtracking-bound sentence deleted (finite termination already implied; [Beck2017]); removes the italic L vs bold L(t) clash | defensive derivation |
| I185 (R4) | main.tex:~545 | IV-C: stationarity caveat deleted ("the objective value is guaranteed to converge" kept) | defensive caveat |
| I186 (R5) | main.tex:~437 | IV-A: multi-Eve footnote deleted (future work lists multiple eavesdroppers) | over-reaching generalization |
| I187 (R6) | main.tex:293 | III-A: isotropic-AN rationale trimmed to its two operational reasons | defensive clause |
| I188 (R7) | main.tex:274–275 | (P1): "where (11b) holds for every realization of H(t)" (final period of (11d) → comma) | two timescales visible in the formulation |
| I189 (R8) | main.tex:357 | III-C: reason for the calibration of d(t) | why of an approximation step |
| I190 (R9) | main.tex:381, 388 | ρ_m(t) defined in III-D 1) for every LU; III-D 2) uses it | symbol defined where introduced (also used for M = 3 in V) |
| I191 (R10) | main.tex:439 | IV-A: grid-search decision stated before the stationarity condition (38) | method first, structure second |
| I192 (R11) | main.tex:431 | IV-A: concavity shown by the explicit second derivative | readability |
| I193 (R12) | main.tex:319 | III-B: Jensen step without the dummy variable z | one meaning per symbol |
| I194 (R13) | main.tex:476–480, 530, 549; 655; notation.tex | Γ_n → Φ_{−n}, r_n → v_{−n} ("the parts of Φ(t) and v(t) contributed by the other MAs"); App. B generic matrix A → X; \br, \bGam kept in notation.tex for the archived main_candidates.tex only | one meaning per symbol |
| I195 (R14) | main.tex:488; 688 | derivatives (dℓ/du, dv/du, dΩ/du) and Λ_u moved from IV-B to App. C (now (54)–(56)); IV-B keeps one sentence, η̇ and the gradient (44) | routine algebra to an appendix; equations ≥ (44) renumbered automatically |
| — | ma_secrecy_matlab/readme.tex/.pdf | equation numbers updated ((44)–(48), App. C (54)–(63)) | renumbering by R14 |
| — | verify_numbers.m, review/verify_numbers_rev8.txt | V-B1: gap increasing in κ, 1.991 at κ = 20 dB, limit 2.034 | rule 3 |
| I196–I198 | — | R15–R17 not adopted | author |

## Round rev-10a — diagnostic review in Review mode (no manuscript or code changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I199–I211 | review/rev10_writing_review.md (new) | ieee-wireless-writing Review mode: macro audit of the problem-solving thread, writing quality, figure–text and layout; checklist [R1]–[R13] with excerpts and revision approaches | author's request (review only) |

## Round rev-10b — implementation of [R1]–[R13] of rev10_writing_review.md, rewrite of the abstract and introduction, sentence-level pass (author's request: adopt all items; all changes in red)

| ID | File:line | What | Why |
|---|---|---|---|
| — | main.tex:39; whole body | red marks of rev-8/rev-9 accepted (71 `\rev{}` wrappers removed, text unchanged); only rev-10b changes are red; previous marked version: commit 3d32e13 | file convention (previous round accepted, this round in red) |
| I199 (R1), I212 | main.tex:62 | abstract: "Specifically, … jointly optimized to maximize the ergodic secrecy sum rate subject to the transmit power and antenna position constraints"; closed-form step with the decomposition of Eve's channel (ZF directions, AN subspace); insight sentence; "an alternating optimization algorithm is developed to maximize the approximate ergodic secrecy sum rate, where the power allocation among the LUs is obtained by secrecy water-filling and each antenna position is updated by a grid search followed by majorization–minimization"; result sentence aligned with the conclusion; ZF acronym | supervisor template; R1 |
| I212 | main.tex:74 | I ¶1: "which reshapes" → "where the antenna positions are adjusted … to reshape" | ambiguous "which" |
| I200 (R2) | main.tex:76 | "…negligible or tolerable, as noted in [YuArxiv2025]" | [YuArxiv2025] Sec. 2.2.2 states it verbatim |
| I212 | main.tex:76 | [ChenArxiv2026] described from its PDF: direction of Eve estimated by sensing, positions and robust beamformer maximize the worst-case secrecy rate; Eve's link modeled as LoS (paper: "we model the BS-eavesdropper … links as LoS channels"), so its small-scale fading is ignored | accuracy (old text said "assumes LoS channels") |
| I212 | main.tex:78 | new sentence: positions maximize the ergodic sum rate of a multiuser downlink with MRT or ZF precoding [ZhengTCOM2025] and of a multiuser uplink with linear and nonlinear receivers [HuTVT2025] (both from the papers' abstracts/system models); ZF defined here | closest works stated before their common limitation |
| I212 | main.tex:80 | contributions: model sentence split from the problem sentence; new sentence on the high-SNR AN insight (MAs reduce the optimal AN power fraction by decreasing the leakage-to-AN ratio; Sec. III-D 3)); power allocation in passive voice ("for any given AN power, which is then determined by a one-dimensional search"); AO purpose + convergence guarantee; grid search motivated by the wavelength-scale oscillation; rank-one structure; SNR defined here | supervisor style; not redundant with the abstract |
| I212 | main.tex:82, 390 | roadmap: Section III "approximates the ergodic rates in closed form"; III-D 3): "(SNR)" definition removed (now in Sec. I) | acronym defined at first use (SNR was used at l. 333 before its definition) |
| I201 (R3) | main.tex:176; 569; 640 | II-A: positions exist if, e.g., A ≥ (N/2−1)D_min for even N ≥ 4, since a 2×(N/2) UPA with spacing D_min then fits in C (UPA defined here); V-A: "UPA"; V-D 1): Fig. 7(a) starts from A = (N/2−1)D_min = 1.5λ, the smallest side length for which the FPA fits | feasibility; Fig. 4 caption used "UPA" before its definition |
| I202 (R4) | main.tex:225 | protocol: MAs moved once per frame, CSI of the LUs acquired only at the current positions, and not outdated by the movement delay since it is estimated after the movement | pain points of Sec. I closed by the model (true by construction) |
| I213 | main.tex:277 | II-D roadmap split into First/Then/Finally | one step per sentence |
| I213 | main.tex:285, 295 | III-A: ZF-AN sentence and long-term power sentence split | two relative clauses / three ideas |
| I203 (R5) | main.tex:319–329 | III-B reordered: motivation and Jensen bound first (now (17)), then β̃_m, B, L(t) and the decomposition (now (18)), whose Gram mean B^{1/2}Φ B^{1/2} introduces (19), then the Wishart step; bare "of which" removed | four-step motivation loop; equations unchanged, (17)↔(18) renumbered |
| I213 | main.tex:333, 346, 352, 388, 399, 411 | III-B tightness sentence split; III-C: concession first ("neither an upper nor a lower bound, but accurate when …"), "By taking the expectations of (22) and (23) over H̃"; App.-B steps in passive voice + "These steps yield"; III-D 2) and 3) and III-E splits (same logic) | long sentences, heavy subjects |
| I213 | main.tex:416 | IV opening: nonconvexity attributed to F (nonconcave in t) and (11d) only; coupling of t, p, q stated separately | coupling is not a cause of nonconvexity |
| I213 | main.tex:431, 469, 498, 539 | IV-A concavity sentence split; IV-B local-maximum and backtracking sentences split (colon removed); IV-C convergence sentence split | readability |
| I204 (R6) | main.tex:547 | Section V opening: evaluation goals | skill §2.5 |
| I206 (R8) | main.tex:588 | Fig. 5 caption: "The inset in (a) enlarges the curves of the rate-oriented MA and the FPA with Eve-aware AN around 20 dB." (plot_fig5.m: window 19.5–20.5 dB, these two schemes) | figure–text consistency |
| I213 | main.tex:606 | Fig. 6 caption: "and … and" → "or … or" | and-chain |
| I213 | main.tex:567, 573, 577, 579, 581 | V-A: AoD sentence split; benchmark intro split ("respectively"); Eve-aware AN, equal-power and no-AN items split | readability |
| I205 (R7), I213 | main.tex:592–598 | V-B 1): paragraph break before the FPA with Eve-aware AN; ranking sentence and the underestimation reason split; V-B 2): surrogate comparison sentences split | pacing |
| I205 (R7), I213 | main.tex:618–622 | V-C: three paragraphs (Fig. 5(a) and mechanisms, with the high-SNR sentence moved to its end; FPA with Eve-aware AN; robustness); mechanism and Eve-aware sentences split | one topic per paragraph |
| I210 (R12) | main.tex:622 | robustness paragraph: random-direction AoD error of Eve at the BS (positions and power allocation designed with it): 0.05 rad → ESSR of the proposed design −2.95%, gain over the rate-oriented MA 11.7%; 0.1 rad (= Eve–LU 1 offset) → gain 4.4% (paired SE 0.129 of 0.794 bps/Hz) | extra_eve_aod_error.mat (rev-8c; its err = 0 row equals Fig. 5 at 20 dB); verify_numbers |
| I207 (R9), I213 | main.tex:624–628 | V-C Fig. 5(b): reason sentence split, colon sentence split, "all the benchmarks" → "the other schemes" (the no-AN schemes have zero AN power); Fig. 6(a)/(b) sentences split, "e.g." after a causal clause → "Consequently," | readability; accuracy |
| I208 (R10), I213 | main.tex:642 | "for N ≥ 12" → "for N ≥ 10" (Eve-aware AN − rate-oriented MA: +0.29 (SE 0.18), +0.97, +1.49, +2.00 bps/Hz for N = 10–16); N = 4/8 sentence and gain sentence split | figure–text; verify_numbers |
| I213 | main.tex:644 | V-D 2): three long sentences split | readability |
| I205 (R7) | main.tex:646–648 | V-D 3): paragraph break before Fig. 8(b); the 2.8% (common κ = −10 dB) clause moved into the common-κ paragraph with a pointer to the explanation; reason sentences split | one figure per paragraph |
| I209 (R11), I210 (R12) | main.tex:653 | conclusion: AO sentence ("that … , and its objective value is guaranteed to converge"); results split into rate-oriented MA (+ AN power, antennas) and FPA ("including the FPA with Eve-aware AN unless the movable region is very small"); future work split, robust designs against errors in the statistical CSI of Eve added | nested qualifications; assumption loop |
| I213 | main.tex:659 | App. A: moment sentence split | readability |
| I211 (R13), I213 | main.tex:674–692 | App. B: three "due to" + relation → "since"; heavy-subject sentences in active voice ("We replace … and use …, which yields"; "we apply … and use N ≥ 1, which bounds"); "this implies" → "(51) implies"; double-counting, uniform-sphere and dominated-convergence sentences split | hard grammar error; readability |
| — | ma_secrecy_matlab/readme.tex:291 (+ readme.pdf) | L, Φ, Ω: (17) → (18) | renumbering by R5 |
| — | ma_secrecy_matlab/verify_numbers.m; review/verify_numbers_rev8.txt | R10 text string "> 0 for N >= 10"; four new V-C lines for the AoD-error statements (consistency with Fig. 5, 2.9503%, 11.712%, 4.4269% with paired SE) | CLAUDE.md rule 3 |

## Round rev-11a — independent screening of the GPT review report (no manuscript, code or figure changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I214–I257 | review/rev11_gpt_screening.txt (new) | GPT report (IEEE_TWC_TCOM_Review_ZH.md, written against 3d32e13) screened item by item against rev-10b (f7534ab), the code and the stored results: 10 should-fix, 21 recommended, 6 optional, 4 resolved in rev-10b, 8 rejected; 8 additional issues in the rev-10b text (O1–O8); ICC 2026 FAS paper and published versions of [14], [21], [22] verified via OpenAlex | author's request (screening only; first attachment identical to rev10_writing_review.md) |

## Round rev-11b — implementation of the screened GPT items (author: G2 and G17 reserved for the author's decision; all other items by Claude's judgment; changes in red)

| ID | File:line | What | Why |
|---|---|---|---|
| — | main.tex:39; whole body | red marks of rev-10b accepted (text unchanged); only rev-11b changes are red; rev-10b marked version: commit f7534ab | file convention |
| I215 (G1) | main.tex:62 | abstract: "… outperforms the benchmark schemes. Compared with the MA design that ignores Eve, it requires fewer antennas to achieve a given ergodic secrecy sum rate and allocates less power to the AN." | unqualified AN-power claim false vs. the FPA with Eve-aware AN for N ≥ 14 and A ≤ 2λ; true vs. the rate-oriented MA in all sweeps |
| I233 (G22) | main.tex:62, 80 | "decomposing … along/into components" → "projecting … onto each ZF direction and onto the AN subspace" | ZF directions are not mutually orthogonal |
| I254 (O4) | main.tex:80 | high-SNR AN claim: "in the high-SNR regime with equal power among the LUs" | assumption of (33) |
| I221 (G37) | main.tex:80, 461 | "on the scale/order of a wavelength … has many local maxima" → "oscillates (with each t_n) and can have many local maxima" | periods range up to ≈10λ for Eve near LU 1 |
| I224 (G3) | main.tex:208 (Fig. 2) | brace: "t and powers fixed" → "t and powers updated once" (parallel to the CI brace) | the brace spans the optimization and movement |
| I236 (G28) | main.tex:253 | "achieves" → "approaches" (N_CI ≫ 1) | achievability is asymptotic |
| I225 (G5) | main.tex:293 | "the spatial distribution of the isotropic AN does not depend on the CSI of Eve, so that the AN also impairs …" | q depends on Eve's statistical CSI |
| I237 (G30) | main.tex:319 | "no tractable closed-form expression" | special-case closed forms exist |
| I226 (G6) | main.tex:346 | concentration condition "if the LoS components of the LUs and Eve are strong (see Appendix A and the proof of Proposition 1)" | App. A covers only the conditional (Eve-side) variance |
| I243 (G48) | main.tex:352, 664 | "invariant to a positive scaling of the columns" | complex scaling changes the phase of w̄_m |
| I255 (O5) | main.tex:381, 653; 642, 648 | "AN power received by Eve"; "secrecy-aware/Eve-aware positioning" → "the proposed positioning" | terminology consistency, no coined labels |
| I216 (G7) | main.tex:388; 644 | "if κ_1 > 0 and κ_e > 0, then c_1 increases …"; M = 1: "so that its position update retains the UPA initialization" | monotonicity conditions; tie handling (rate_oriented_positions.m) |
| I220 (G36) | main.tex:437 | "for μ_m(ν) > 1, (37) is the positive root …, whereas p_m⋆(ν) = 0 otherwise" | no positive root for μ_m ≤ 1 |
| I217 (G9) | main.tex:454 (Alg. 1) | refinement "in the interval spanned by the best grid point and its neighbors" | endpoint case as in power_opt.m/search1d (q⋆ at q = 0 at low SNR) |
| I238 (G39) | main.tex:508 | "… and selecting the feasible candidate closest to this point" | complete selection rule |
| I239 (G40) | main.tex:537 | "…for (P3). It terminates when …" | "which" attached to (P3) |
| I218 (G13) | main.tex:560, 596 | Fig. 4 caption: "2×4 and 3×4 UPA initializations for N = 8 and 12, respectively"; text: "the average objective value … attains more than 95% and 99% of its total increase within three and 15 iterations, respectively" | fig4_convergence.m uses a 3×4 UPA for N = 12; individual runs need up to 40–50 iterations |
| I227 (G8) | main.tex:588, 624; functions/plot_fig5.m; results/fig5b_an_fraction.png | "high-SNR limits" → "high-SNR predictions" (caption, text, legend "High-SNR prediction, (33)"); Fig. 5(b) replotted from fig5_snr.mat (Fig. 5(a) pixel-identical) | (33) assumes equal power among the LUs |
| I240 (G41), I241 (G42) | main.tex:571, 575 | "Unless otherwise specified, the results …"; rate-oriented MA: "positions are optimized to maximize … without considering Eve" | 20-realization grid check; subject–verb |
| I229 (G12) | main.tex:592 | "The sum of the approximate wiretap rates in (27) agrees …, which confirms the accuracy of (27) …" | Fig. 3 shows sum rates |
| I230 (G14) | main.tex:598 | curvature "estimated numerically on a fine grid"; "the median of its curvature is about 12 times that of the δ_n accepted …" | sampled estimate; ratio of medians (11.87) |
| I222 (G43) | main.tex:618 | "less than half … for P/σ² ≥ 5 dB" | ratio 0.60 at 0 dB, ≤ 0.47 for 5–30 dB |
| I223 (G44), I256 (O6) | main.tex:622 | "The gains … over the rate-oriented MA and the FPA are not limited to an Eve close to LU 1. If … independently …, these gains are still 10.3% and 21.8% at 20 dB, respectively."; 0.1 rad: "the ESSR of the proposed design decreases by 9.73%, and its gain over the rate-oriented MA reduces to 4.4%" | claim scope; selective reporting; extra_random_eve_M3, extra_eve_aod_error |
| I251 (O1), I219 (G15), I242 (G46), I252 (O2) | main.tex:640, 642 | "for 1.5λ ≤ A ≤ 6λ, where A = (N/2−1)D_min = 1.5λ is the smallest …"; A = 1.5λ: "achieves an ESSR comparable to that of the proposed design (0.9% higher on average)"; "grows with the dimension"; "over the FPA with Eve-aware AN" | ambiguous "which"/"this benchmark"; +0.151 (SE 0.095) not significant |
| I253 (O3) | main.tex:646 | "As explained below for Fig. 8(b), the FPA with Eve-aware AN falls 2.8% below the FPA for κ = −10 dB." | "In this case" two sentences away |
| I244 (G49) | main.tex:674 | "a fraction χ of I_N − Π only" | Π is not a projector |
| — | ma_secrecy_matlab/verify_numbers.m; review/verify_numbers_rev8.txt | text strings (99% within 15, 21.8%, comparable at 1.5λ); new lines: gain ratio ≤ 0.47 for SNR ≥ 5 dB and 0.60 at 0 dB; 9.73% at 0.1 rad | rule 3 |
| I228, I232, I234, I235, I245–I250, I257 | — | not adopted (reasons in ISSUES.md); G2, G17 (I214, I231) reserved for the author | judgment criteria: no new ambiguity, no unintroduced content, standard wording |
| — | — | build: 0 errors, no undefined references, no overfull boxes; 16 pages (references [24]–[32] on p. 16) | — |

## Round rev-12a — review of the rev-11b revisions (ieee-wireless-writing, Review mode; no manuscript changes)

| ID | File:line | What | Why |
|---|---|---|---|
| I258–I268 | review/rev12_revision_review.md (new) | the 33 red passages of rev-11b checked in context (text, appendices, code, verify_numbers): 3 Medium, 1 Low–Medium, 6 Low, 1 optional item; remaining red passages verified without remarks; G2, G17 still pending | author's request (review only) |

## Round rev-12b — full-text pass per SKILL.md (high-frequency words, logic); no manuscript changes

| ID | File:line | What | Why |
|---|---|---|---|
| I269–I279 | review/rev12_revision_review.md (Part 2, appended) | whole-article pass: connector and word-frequency audit (counts per paragraph, all 'only' and 'which'), hard-error scans (0 hits), equation punctuation, acronym/symbol definitions, section-by-section logic verification (α* concavity and closed form re-derived); 11 new items S12–S22 (1 Medium, 3 Low–Medium/Low logic or ambiguity, rest Low/optional) | author asked whether the whole article had been reviewed per the skill (Part 1 covered the rev-11b revisions only) |

## Round rev-12c — full-manuscript review per SKILL.md (all sections, not only the revised parts), merged with rev-12a/12b; no manuscript changes

| ID | File:line | What | Why |
|---|---|---|---|
| I280–I304 | review/rev12c_full_review.md (new) | Review-mode pass over the entire main.tex and main_preview.pdf covering SKILL.md §1–§5 (claims, logic, overclaims, hard grammar and notation, phrasing, LaTeX, figures, algorithm boxes, bibliography, layout); re-derived (21), (30)–(33), (36)–(38), (49)–(63); Section V numbers checked against verify_numbers; (P1) fix test-compiled in a scratch copy only. 25 new items (S23–S47: 1 Medium, 4 Low–Medium, the rest Low/optional), merged with S1–S22 into one prioritized table | the user asked for the skill to be applied to the whole latest manuscript and to all SKILL.md aspects |
| I273 | review/ISSUES.md | S16 extended: also move the trade-off sentence before the one-dimensional search | found in the full pass |
| — | review/rev12_revision_review.md, l. 1 | pointer added: superseded by rev12c_full_review.md as the decision list | single current report |

## Round rev-13 — implementation of the rev-12c review (all Medium and Low–Medium items; Low/optional items by reviewer judgment) and of the author decisions G2 and G17; changes in red, rev-11b marks accepted

| ID | File:line | What | Why |
|---|---|---|---|
| — | main.tex:39 | rev-11b red marks accepted (51 \rev{} removed); preamble comment set to rev-13 | revision-mark convention |
| I214 (G2) | main.tex:76 | I ¶3: new sentence on the two-timescale FAS design [24] (only what its abstract states: ESSR maximization, ZF/RZF precoding, ports selected from statistical CSI); novelty sentence narrowed to "the two-timescale joint optimization of the continuous antenna positions and the power allocation among the confidential signals and AN ... for multiuser secure transmission"; ESSR acronym moved here | author decision G2; source verified with OpenAlex (title, authors, ICC 2026, pp. 1–6, DOI); full text not available, so no claim on AN or the Eve model |
| I214 (G2) | main.tex:788 | new reference [24] (X. Zhang, J. Wang, S. Song, M. Debbah, Proc. IEEE ICC, May 2026, pp. 1–6, DOI); [25]–[33] renumbered by first citation | author decision G2 |
| I231 (G17) | main.tex:759 | [14] → Proc. IEEE ICASSP 2025, pp. 1–5, DOI; [21] → IEEE Trans. Commun., vol. 73, no. 9, pp. 7240–7256, Sep. 2025; [22] → IEEE Trans. Commun., vol. 74, pp. 1793–1810, 2026 (no issue in the record) | author decision G17; published versions verified with OpenAlex |
| I258 (S1) | main.tex:343 | concentration example replaced by the condition of App. A (κ_e X̄_m and κ_e Ȳ+N−M large) plus strong LoS of the LUs | logical gap (claim boundary) |
| I259 (S2) | main.tex:60 | abstract: "requires fewer antennas to achieve a given ESSR" → "can achieve a target ESSR with fewer antennas" | overclaim |
| I260 (S3) | main.tex:483 | tie rule after (43) stated (matches `position_sweep.m`); V-A: UPA solution retained in case of a tie among initializations (matches `evaluate_schemes.m`, `rate_oriented_positions.m`); V-D 2): "all candidate positions tie and its positions remain at the UPA initialization, i.e., the FPA" | logical gap (M = 1 claim relied on unstated tie rules) |
| I261 (S4) | main.tex:620 | "an Eve close to LU 1" → "the case where Eve is close to LU 1" | grammar (Eve is a proper name) |
| I262 (S5) | main.tex:466 | "causes" → "may cause" | hedging consistent with l. 461 |
| I263 (S6) | main.tex:78 | condition moved before the regime | precision (regime) |
| I264 (S7) | main.tex:60 | ESSR defined in the abstract and reused (2×) | skill §2.1 |
| I265 (S8) | main.tex:505 | projection sentence states the result directly | "and" chain |
| I266 (S9) | main.tex:592 | "which is estimated" → "as estimated" | ambiguous "which" |
| I267 (S10) | main.tex:620 | 2.95% → 3.0%, 9.73% → 9.7% (verify_numbers strings updated; values 2.9503, 9.7340 unchanged) | consistent precision |
| I268 (S11) | main.tex:586 | Fig. 5 caption names the predicted quantity | clarity |
| I269 (S12) | main.tex:616 | "its positions only decorrelate the LUs" → "are optimized only to decorrelate the LUs" | claim contradicted by own data (ρ₁ 0.98 → 0.83) |
| I270 (S13) | main.tex:638 | "this benchmark" → "the FPA with Eve-aware AN" | ambiguous reference |
| I271 (S14) | main.tex:74 | first "However" in I ¶2 → "Nevertheless" | stacked contrast markers |
| I272 (S15) | main.tex:646 | first "Hence" in V-D 3) → "Accordingly" | structural monotony |
| I273 (S16) | main.tex:436 | q⋆ defined as a maximizer of F⋆(q); trade-off sentence ("Increasing q reduces …") moved before the one-dimensional search | symbol before first use; motivation before tool |
| I274 (S17) | main.tex:74 | six "which" clauses rephrased (l. 76, 399, 416, 443, 567, 690 of rev-11b) | unambiguous antecedents |
| I275 (S18) | main.tex:176 | "changes only the phases …, whereas … remain unchanged" → "changes the phases … but not their AoDs or amplitudes" | scope of "only" |
| I276 (S19) | main.tex:622 | Eve-aware AN sentence moved next to the Ξ_m mechanism ("Similarly, …"), so that the paragraph ends with its takeaway | skill §2.5 |
| I277 (S20) | main.tex:651 | conclusion in simple past (investigated, showed, developed, showed) | skill §2.6 tense convention |
| I278 (S21) | main.tex:174 | "both conditions" made explicit | clarity |
| I279 (S22) | main.tex:624 | second "whereas" → "while" | variety |
| I280 (S23) | main.tex:330 | "> 0" added, as in Proposition 1 and App. B | missing condition |
| I281 (S24) | main.tex:430 | convexity stated for the subproblem in p for a fixed q | precision of the reduction |
| I282 (S25) | main.tex:620 | "robust to moderate errors" → "the gain … persists under small errors" | evidence boundary; consistent with future work in VI |
| I283 (S26) | main.tex:466 | "To avoid this issue" → "To address this issue" | the grid search mitigates, not excludes |
| I284 (S27) | main.tex:651 | conclusion scope made precise | vague/ambiguous scope |
| I285 (S28) | main.tex:267 | (P1): power constraint and Σ ⪰ 0 on one numbered line (11b); no renumbering | cross-reference: "(16b) and (16c) guarantee (11b)" now reads correctly |
| I286 (S29) | main.tex:580 | V-B parts swapped (1) convergence, 2) accuracy; wording unchanged), title and opening of Section V adjusted; verify_numbers tags V-B1/V-B2 swapped | figures cited in numerical order (Fig. 4 before Fig. 5) |
| I287 (S30) | main.tex:616 | dangling participle removed | grammar |
| I288 (S31) | main.tex:249 | "that of an Eve treating" → "the SINR of Eve when it treats" | grammar (as S4) |
| I289 (S32) | main.tex:82 | vertical-bar notation added to the Notations | symbol definitions |
| I290 (S33) | main.tex:78 | contributions: algorithm purpose stated; detached "whose" removed | supervisor rule; guarantee kept on the objective value |
| I291 (S34) | main.tex:354 | two further "which" clauses rephrased (I ¶4 water-filling sentence; III-C calibration) | unambiguous antecedents |
| I292 (S35) | main.tex:638 | takeaways added for Fig. 7(a) and Fig. 8(a); Fig. 7(b) takeaway sentences moved to the end of the paragraph (wording unchanged); new checks in verify_numbers (V-D1: proposed − best other scheme > 0 for A ≥ 2λ, smallest margin 0.71 bps/Hz, paired SE 0.12; V-D2: > 0 for every M, smallest 1.76 bps/Hz, paired SE 0.08) | skill §2.5; rule 3 |
| I293 (S36) | main.tex:646 | overview sentence of Fig. 8(b) | an effect is isolated, not a factor |
| I294 (S37) | main.tex:646 | "rate-oriented design" → "rate-oriented MA" | one name per benchmark |
| I295 (S38) | main.tex:519 | Algorithm 2: Line 1 split into two lines; outer stopping rule uses "the normalized increase of F" (defined at IV-B) | one action per line; one name per quantity |
| I296 (S39) | main.tex:565 | "by default" dropped (sentence opens with "Unless otherwise specified") | redundancy |
| I297 (S40) | main.tex:590 | "three and 15" → "3 and 15" | uniform numbers in a series |
| I298 (S41) | main.tex:458 | IV-B lead-in varied | skill §2.4-B |
| I299 (S42) | main.tex:227 | "of the BS" → "at the BS" (transmit signal, maximum transmit power) | skill §3.2 |
| I300 (S43) | main.tex:592 | parallel structure | phrasing |
| I301 (S44) | main.tex:64 | keyword spelled out | keywords without acronyms |
| I303 (S46) | main.tex:31 | unused lemma/remark environments removed from the preamble | LaTeX hygiene (no PDF change) |
| I302 (S45) | — | not adopted: residual-coupling clause kept inline | concise inline; no supporting reference for a footnote |
| I304 (S47) | — | not adopted: [6] kept without month | OpenAlex record has no issue or month (continuous publication) |
| I305 | review/ISSUES.md | flagged only: journal versions of [18] and [19] found (author lists differ from the cited entries); [15] still a preprint | rule 4 (no reference change without approval) |
| — | ma_secrecy_matlab/verify_numbers.m; review/verify_numbers_rev8.txt | V-B1/V-B2 tags swapped (S29); text strings 3.0% and 9.7% (S10); new V-D1 checks (A ≥ 2λ) and V-D2 checks (every M) for S35; rerun in Octave: 198 lines, all values of the previous 187 lines unchanged | rule 3 |
| — | ma_secrecy_matlab/readme.tex (position_sweep row), readme.pdf | pre-existing equation numbers corrected: quadratic lower bound (48) → (45), linearized constraints (56) → (46); rebuilt with xelatex (no errors, no overfull boxes) | consistency with main.tex |
| — | main_preview.pdf | rebuilt: 16 pages; 0 errors, undefined references, overfull boxes or LaTeX warnings; first-citation order = bibliography order (33 references); abstract 226 words | build check |

## Round rev-14 — author's annotations on the abstract and introduction; simulation figures (legends, Fig. 5), Fig. 8 trend diagnosis; changes in red, rev-13 marks accepted

| ID | File:line | What | Why |
|---|---|---|---|
| — | main.tex:39 | rev-13 red marks accepted (78 \rev{} removed); preamble comment set to rev-14 | revision-mark convention |
| I306 (U1) | main.tex:60 | two timescales split over S1 (instantaneous CSI for ZF/AN) and S2 (statistical CSI for positions/power) | "where ..., whereas ..." in the first sentence |
| I307 (U2) | main.tex:60 | comma added | comma before "subject to" |
| I308 (U3) | main.tex:60 | removed ("To solve this nonconvex problem") | "stochastic" unnecessary |
| I309 (U4) | main.tex:60 | replaced by "the confidential signal power ... received by Eve" | "leakage" (delete?) |
| I310 (U5) | main.tex:60 | removed; the approximation step now states directly what it reveals | projection where-clause unclear |
| I311 (U6) | main.tex:60 | merged into the approximation step as a which-clause | insight sentence breaks the solution flow |
| I312 (U7) | main.tex:60 | combined with the simulation sentence | last sentence: combine or delete |
| I313 (U8) | main.tex:60 | one where-clause left in the abstract | too many where-clauses |
| I314 (U9) | main.tex:60 | method stated in main clauses ("In this algorithm, ... is obtained ..., and ... is updated ...") | core method buried in a subordinate clause |
| I315 (U10) | main.tex:72 | "enhance the reception of the confidential signals at the LUs and degrade it at Eve" | "steer the confidential signals" |
| I316 (U11) | main.tex:72 | "reshape the wireless channels" | MA role limited to receiver correlations |
| I317 (U12) | main.tex:72 | split into two sentences | long which-clause |
| I318 (U13) | main.tex:72 | [6] removed here | [6] struck |
| I319 (U14) | main.tex:744 | references renumbered by first citation (HuSPL2024 now [11]); citation order = bibliography order | [6] "update accordingly" |
| I320 (U15) | main.tex:74 | "However" (no other "however" in the paragraph) | "Nevertheless" vs "However" |
| I321 (U16) | main.tex:74 | changed | "and" → "or" |
| I322 (U17) | main.tex:74 | merged into the limitation sentence as "so that" | "Consequently" after a contrast |
| I323 (U18) | main.tex:74 | deleted | "operational" struck |
| I324 (U19) | main.tex:74 | [20] moved before the common limitation; paragraph ends with the outdated-CSI issue | paragraph ends on one paper ([20]) |
| I325 (U20) | main.tex:74 | limitation + consequences in one sentence; outdated CSI stated as an overlooked issue | two sentences not coherent |
| I326 (U21) | main.tex:76 | removed from the first sentence | [16], [17] repeated |
| I327 (U22) | main.tex:76 | "where ... and ..." | "where ..., whereas ..." |
| I328 (U23) | main.tex:76 | "ZF precoding and detection" | "ZF processing" |
| I329 (U24) | main.tex:76 | split; "which build on [23]" removed; plain citation; same fix in III-D (common error) | overloaded sentence; "[16, Remark 2]" |
| I330 (U25) | main.tex:76 | closest work stated with its scope and limitation (discrete ports, verifiable from its abstract), followed by the gap | purpose of the FAS sentence |
| I331 (U26) | main.tex:78 | itemized list (three items) | contributions as a breakdown |
| I332 (U27) | main.tex:78 | long-term variables on statistical CSI; ZF/AN on instantaneous CSI, stated separately | "based on the statistical CSI" imprecise |
| I333 (U28) | main.tex:80 | as in the abstract | "leakage" wording |
| I334 (U29) | main.tex:80 | removed; conclusion stated directly | comparison with [16], [17] weak |
| I335 (U30) | main.tex:81 | deleted | "with guaranteed convergence ..." struck |
| I336 (U31) | main.tex:80 | rephrased directly | high-SNR sentence, same wording issue |
| I337 (U32) | main.tex:81 | "optimized by combining secrecy water-filling among the LUs with a one-dimensional search over the AN power" | water-filling/one-dimensional search wording |
| I338 (U33) | main.tex:81 | deleted | "Since the objective function oscillates ..." struck |
| I339 (U34) | main.tex:82 | deleted; simulation item states validation, outperformance, complementary gains | gain over [16] vs kappa_e not worth a separate mention |
| I340 (U35) | main.tex:81 | AO → power allocation → positions | algorithm part not in problem-solving order |
| I341 (F1) | main.tex:591 | removed (plot_fig5.m; caption) | inset no longer needed |
| I342 (F2) | main.tex:627 | all four predictions as full-width dotted lines in the scheme colors; caption and V-C text | prediction lines over half the axis |
| I343 (F3) | main.tex:640 | all legends single-column (Fig. 4: three entries); Fig. 8(b) y-range 10–22 bps/Hz | legends to one column, four rows |
| I344 (F4) | main.tex:651 | no code/setting error (code check + extra_fig8_diag: oracle AN power gives the same trends); (a) saturation, drop within MC uncertainty; (b) competing leakage vs AN-fluctuation effects; text added in V-D | FPA trends: M = 5→6 drop; Eve-aware AN U-shape |
| — | ma_secrecy_matlab/functions/plot_fig3–8.m; results/fig3–8 *.png | single-column legends; Fig. 5(a) inset removed (add_inset deleted); Fig. 5(b) predictions of all four schemes over the whole axis in the scheme colors; Fig. 8(b) y-range 10–22 bps/Hz; all figures replotted (replot_all) | F1–F3 |
| — | ma_secrecy_matlab/extra_fig8_diag.m; results/extra_fig8_diag.mat/.txt; review/experiments/rev14_fig8/ (script, outputs, log) | diagnostic of the FPA trends in Fig. 8 (same drops and channel samples as the paper; Algorithm 1 vs Monte Carlo grid search of the AN fraction; LU/Eve sum rates; leakage; AN power at Eve; ZF-only LU sum rate) | F4 |
| — | ma_secrecy_matlab/verify_numbers.m; review/verify_numbers_rev8.txt | Fig. 8(b) trend checks (minimum at 0 dB; −0.34 bps/Hz, paired SE 0.03; +0.86 bps/Hz, SE 0.02) and diagnostic checks (ZF-only LU sum rate +0.16 bps/Hz from M = 5 to 6; oracle trends; leakage increasing); 208 lines, earlier values unchanged | rule 3 |
| — | ma_secrecy_matlab/readme.tex, readme.pdf | figure descriptions (single-column legends, no inset, prediction lines); extra_fig8_diag.m and its results file documented | consistency |
| — | main_preview.pdf | rebuilt: 16 pages; 0 errors, undefined references, overfull boxes or LaTeX warnings; first-citation order = bibliography order (33 references); abstract 201 words | build check |

## Round rev-15 — author's annotations on Section II (45 items; analysis and plan in `review/rev15_section2_plan.md`); changes in red, rev-14 marks kept

| ID | File:line | What | Why |
|---|---|---|---|
| — | main.tex:37 | preamble comment: rounds rev-14 and rev-15 in red; rev-14 marks kept (no \rev{} removed) | author's red-highlighting rule (keep earlier marks) |
| I345–I349 (B1–B5) | main.tex:179 | first sentence split (Eve in its own sentence); "We assume N ≥ M+1." without purpose; minimum-distance sentence, "residual coupling" clause and feasibility sentence removed here (moved to :274 and footnote 3) | background overload; purpose revealed early; constraint details belong to (P1) |
| I350–I352 (B6–B8) | main.tex:181 | far-field condition stated as an assumption; AoDs/amplitudes "approximately identical for all positions in C"; distance and phase differences in three short sentences | too absolute; "from that from"; nested which/where |
| I353 (B9) | main.tex:185 | "Following [17], [18], we model the channel ... as a Rician fading channel, i.e.," | weak lead-in |
| I354 (B10) | main.tex:189, :195 | "large-scale fading coefficient(s)" → "path loss(es)" | conventional term |
| I355 (B11) | main.tex:193 | NLoS independence as an assumption [17], [18] + consequence (statistics depend on t only through the LoS components) | significance and tone |
| I356–I357, I360, I362 (B12, B13, B16, B18) | main.tex:195 | new CSI paragraph at the end of II-A: statistical CSI defined; BS knows the statistical CSI of the LUs and Eve and the instantaneous CSI of the LUs, not that of Eve; practicality for a passive Eve in the main text; footnote 1 (pilots/TDD, perfect estimation); footnote 2 = old Eve footnote (moved, text unchanged) | CSI assumptions stated once; practicality argued |
| I361 (B17) | main.tex:195 (footnote 2) | "can be obtained" kept | "readily" overstates |
| I358–I359, I363, I380, I381, I385 (B14, B15, B19, B36, B37, B41) | old II-B (rev-14 lines 195–228) | subsection "Two-Timescale Transmission Protocol" removed; CSI paragraph moved to II-A; protocol paragraph rewritten and moved to II-C | protocol before the signal model used undefined AN/precoders and previewed the solution |
| I365 (B21) | main.tex:203 | power constraint and P_tot removed from the signal model (red period marks the cut) | explained after (P1) |
| I364, I366–I367, I373 (B20, B22, B23, B29) | main.tex:203–227 | "precoding vector", r_m, r_e and "message" kept (reasons in the plan) | consistency; symbol clash with y_n and Y; standard term |
| I368–I372 (B24–B28) | main.tex:217–221 | example and "Because the BS does not know ..." deleted; "We consider the worst case for secrecy, where Eve can cancel the signals of the other LUs before decoding s_m [26]. In this case, the SINR of Eve for decoding s_m is given by"; "obtained by treating" | examples in the main text; unnecessary reason; "for s_m" unclear; "when" for a fact |
| I374–I378 (B30–B34) | main.tex:223–230 | paragraph rewritten: encoding over many CIs (N_CI removed) → (9) = ergodic rates (label eq:ergodic) → R_m^sec ≜ [R_m − R_e,m]^+ achievable [24], [26] → (10) = ESSR display (label eq:esr); "for the m-th LU"; equation count unchanged, (11) is still (P1) | logic and redundancy; undefined/clashing N_CI; "coding scheme"; ESSR display |
| I381 (B37) | main.tex:232 | new subsection "C. Two-Timescale Protocol and Problem Formulation" (old "D. Problem Formulation" merged); title kept to one line | protocol guides the modeling directly before (P1) |
| I374, I381 (B30, B37) | main.tex:234–261 (Fig. 2) | Fig. 2 moved to II-C; labels "Optimize t", "t updated once", "Last CI", "Estimate H(t)", "Precoding and AN design", "precoding vectors and AN updated" (changed labels in red) | no N_CI; no preview of ZF, null-space AN or powers |
| I358–I359, I363, I380, I385 (B14, B15, B19, B36, B41) | main.tex:263 | protocol paragraph: frames of many CIs; t optimized from statistical CSI; per CI, H(t) estimated and precoding vectors/AN covariance adapted; benefits vs the instantaneous-CSI-based designs of Section I | "Hence" without causality; pilot/TDD detail; conciseness; solution-before-problem impression |
| I347, I349, I365, I386 (B3, B5, B21, B42) | main.tex:274 | after (P1): P_tot; (11b) holds per realization because {w_m}, Σ are adapted to H(t); (11c) confines the MAs to C; (11d) separates any two MAs by at least D_min to mitigate mutual coupling; footnote 3 = feasibility condition (defines UPA) | constraint content after the problem |
| I382–I384, I387–I389 (B38–B40, B43–B45) | main.tex:276 | "stochastic" kept; difficulty in one sentence (no closed form, nonconcave in t, per-realization precoding vectors and AN covariance); roadmap ends with Section III; struck clauses deleted | too detailed; say less |
| I390 (same-type of I379, I383, I377) | main.tex:284, :310, :356, :426 | "precoder" → "precoding vector(s)" (III-A, two places); "denotes R_m^sec in (10)"; "for s_m" → "for the m-th LU" (III-C, IV-A) | same-type consistency |
| — | review/rev15_section2_plan.md | item-by-item analysis (B1–B45) and unified plan | author's workflow (analysis before implementation) |
| — | main_preview.pdf | rebuilt: 16 pages; 0 errors, undefined references or overfull boxes; first-citation order = bibliography order (33 references); equations other than (10) unchanged (checked against rev-14) | build check |

## Round rev-15 (extra) — Fig. 1 and Fig. 2 exported as EPS, PDF and editable SVG (`manuscript/figure/`); main.tex unchanged

| ID | File:line | What | Why |
|---|---|---|---|
| — | manuscript/figure/fig1_system.eps, fig2_protocol.eps | EPS (PostScript level 3) of Fig. 1 and Fig. 2; fonts embedded (Type 1), gradient drawn as vector, tight bounding box (natural size, 1 pt margin); revision marks typeset black | author's request: figures as files that can be included in main.tex |
| — | manuscript/figure/fig1_system.pdf, fig2_protocol.pdf | same figures as PDF (pdfLaTeX picks them for \includegraphics{figure/<name>} without extension) | main.tex is compiled with pdfLaTeX |
| — | manuscript/figure/fig1_system.svg, fig2_protocol.svg | editable SVG 1.1 reconstruction: shapes from the exact PDF geometry (rect, circle, ellipse, line, polygon, path; absolute coordinates, no clip paths, use/symbol, CSS or transforms), text as Times New Roman <text> at the exact positions (sloped labels rotated, IEEEtran word spacing kept), 𝒞 and the dots of \cdots/\vdots as exact outlines, board gradient as 16 solid bands | author's request: Visio-editable vector graphics |
| — | manuscript/figure/src/make_figures.py, svg_export.py, fig1_system.tex, fig2_protocol.tex | generator: takes the TikZ code verbatim from main.tex (IEEEtran class, preview.sty), compiles, exports PDF/EPS/SVG; reproducible (identical bytes on rerun) | regenerate after changes to the figures in main.tex |
| — | checks | EPS vs PDF renders (300 dpi): anti-aliasing-level differences; latex+dvips (EPS) and pdfLaTeX (PDF) inclusion tests compile without errors; SVG geometry vs PDF (Chromium, glyphs as outlines): 0.36 % of pixels differ by > 64 levels; SVG text positions within 0.65 pt of the PDF; second renderer (MuPDF) correct except dash patterns, which it does not support | verification |
| — | .gitignore | `__pycache__/` | Python bytecode of the export scripts |

## Round rev-16 — author's annotations on Section III and the Appendix (41 items; analysis and plan in `review/rev16_section3_plan.md`), author's terminology decisions, manuscript-wide inline-equation and over-rigor audit; changes in red, rev-14 and rev-15 marks kept

| ID | File:line | What | Why |
|---|---|---|---|
| — | main.tex:37–49 | preamble: rounds rev-14 to rev-16 in red; new `\revon` (red until the end of the group; empty in the clean version) for the cells of revised align displays | `\rev{}` around an align cell loses the relation spacing; earlier marks kept |
| I391–I421 (C1–C31) | main.tex:283–312 | Section III retitled "Transmission Design and Ergodic Secrecy Rate Approximation"; III-A rewritten: ZF beamforming with null-space AN, AN sentences (C8–C10), reason for the long-term power allocation (C12), rates R_m(t,p_m), R_e,m(t,p_m,q) named after (14)–(15), (P2) objective written explicitly (C15), "Adopting this design in (P1)" (C14), "closed-form approximations ... are obtained" (C18); ZF well-definedness and "tractable SINRs" removed (C4, C7) | coined label "ZF-AN"; tone and logic; missing justification; non-intuitive definition |
| I409–I411 (C19–C21) | main.tex:314–333 | III-B condensed: (17) decomposition, (18) Φ(t), (19) attributed to [16], [17] (Jensen + Wishart [23]), one Rayleigh sentence citing [Ngo2013], one high-SNR error sentence (log2(N/(N−M))), bound (20); Jensen display, inverse-Wishart mean and long accuracy argument removed | LU approximation is known; keep only what later parts use |
| I412–I423 (C22–C33) | main.tex:334–365 | III-C: new display (21) for X_m and Y; conditional means stated via the independence of g̃ and H(t) (C24–C25); "with E{X_m} and E{Y}, respectively" (C26); concentration example deleted (C27); ζ_e defined directly (C28); LoS-energy clause deleted (C29); derivation in three steps with the ratio-of-means display (25) and the trace calibration in words before (26) (C30–C32); double-counting sentence deleted (C33); arguments dropped from the left-hand sides of (24) and (27) | the Eve approximation is the contribution; readability; equation numbers wrapped |
| I424 (C34) | main.tex:366–373 | Proposition 1 restated: range [0,N] as for the exact values; exact for κ_m = 0 (c_m = 1, d = N−M); errors vanish as κ_m → ∞ with fixed ratios for linearly independent LoS components; one interpretation sentence | mixed statements; exact values missing |
| I425–I428 (C35–C38) | main.tex:375–415 | (P3) moved before the mechanisms (III-D); "[·]^+ is dropped without loss of optimality" (C37); surrogate justification shortened (C38); mechanisms became III-E: ρ_m defined at first use, "a decreasing affine function of c_1(t)" replaces the explicit d(t), footnote shortened, high-SNR part streamlined, rate-oriented naming dropped (C35, C36) | problem-solving order (P2) → approximations → (P3) → insights; redundancy |
| I429–I431 (C39–C41) | main.tex:679–735 | App. A "Proof of (22) and (23)": distribution stated in words, conditional variances removed, entry mean/variance formula kept (V-D uses it); App. B "Proof of Proposition 1": calibration algebra (51) at the start, headings Range / Rayleigh fading / LoS-dominant LUs, new limit display (54); App. C "Derivation of the Gradient in (45)": dot-definitions removed from (55)–(57), justifications of (a2) and (a6) removed | titles state what is shown; App. C proves no statement (deviation explained to the author) |
| I434–I435 | main.tex:420–562 | Section IV: F_m and η_e,m as displays (35)–(36); water-filling text in words (bisection on ν, classic water-filling as η_e,m → 0); "Let F*(q) denote ..."; "By the KKT conditions, ..."; phases described in words; sums in (41)–(42) with Φ_{−n}, v_{−n}; grid-period formula removed; gradient (45) with new display (46) for the derivatives of η_m and η_e,m and the coordinate u_n; convergence "upper-bounded due to (20) and p_m ≤ P_tot"; complexity as an align* display; concavity chain and multiplier argument removed | author's Part II: inline-equation density and over-rigor |
| I434 | main.tex:597 | V-A Eve-aware AN benchmark: covariance as an unnumbered display | long inline expression |
| I391, I392, I395, I396, I407, I432 | main.tex:64, 76–82, 207, 259, 261, 267, 280, 286–312, 561, 666 | "precoder/precoding" → "beamformer/beamforming" in the entire text (abstract, introduction, II–V, Fig. 2 labels "Beamforming and AN design;" and "beamforming vectors and AN updated") | author's decision (rev-16) |
| I433 | main.tex:211, :219 | r_m, r_e → y_m, y_e; I366/I367 marked superseded | author's decision (rev-16) |
| I436 | — | y_m (received signal) vs y_n (MA y-coordinate) flagged; rename of the MA coordinates proposed | one meaning per symbol (CLAUDE.md); needs-decision |
| — | ma_secrecy_matlab/readme.tex:38–376 | 29 equation references remapped to the rev-16 numbering (ζ_m "above (17)"; "(49)" → "(44)"); readme.pdf rebuilt (xelatex, 0 errors) | numbering changed |
| — | ma_secrecy_matlab/verify_numbers.m:210; review/verify_numbers_rev8.txt | "upper bound (21)" → "(20)"; output regenerated with Octave (208 lines, only the four label lines changed) | numbering changed; no number in Section V changed |
| — | figure/fig2_protocol.{pdf,eps,svg}, figure/src/fig2_protocol.tex | regenerated with make_figures.py (beamforming labels); Fig. 1 unchanged | Fig. 2 labels changed |
| — | review/rev16_section3_plan.md | analysis of the 41 annotations, holistic plan P1–P4, author's decisions | workflow step 1 |
| — | build | pdfLaTeX + BibTeX: 0 errors, 0 undefined references, 0 overfull boxes; 15 pages; citation order equals bibliography order (33/33) | CLAUDE.md rule 5 |

## Round rev-17 — author's annotations on Sections III-C to V (35 items D1–D35) and macro issues M1–M3 (analysis and plan in `review/rev17_plan.md`); changes in red, rev-14 to rev-16 marks kept

| ID | File:line | What | Why |
|---|---|---|---|
| — | main.tex:31, :38 | `\newtheorem{lemma}`; preamble: rounds rev-14 to rev-17 in red | Lemma 1 (M1) |
| — | notation.tex:26 | `\bu` (bold u) for the steered-AN direction ū | one place for notation macros |
| I437 (D1) | main.tex:279 (old) | feasibility footnote 3 deleted | redundancy |
| I475 (S2) | main.tex:190, 200, 293, 341, 403, 410, 412, 418, 448, 454, 482, 509, 634, 673, 695, 699, 713, 723, 731 | all 21 "i.e." replaced by direct statements | author's note D7 |
| I438–I440, I472 (D2–D4, M1) | main.tex:333–375 | III-C: β̃_e, X̄_m, Ȳ defined before the new **Lemma 1** (noncentral chi-square; conditional means (22)–(23)) with its proof (old App. A) in the main text; reason for replacing H(t) by L(t)+H̃ stated, sum unbreakable; ratio-of-means display (25) and "E{X̄_m} ≈ c_m(t) ≜ …" (26) with all arguments; identity E{H̃XH̃ᴴ} = tr(X)I_N moved here from the appendix | annotations; App. A too thin for a separate appendix; consistent presentation with (27) |
| I453 (D17) | main.tex:392–400, 437–442 | (P3) and (P3.1) numbered as single equations (29), (35); content unchanged | "(34a)" without (34b) |
| I441–I446 (D5–D10) | main.tex:408–416 | III-E 1)–2): reference to [17] removed; v(t) = 0 stated directly; κ_e = 0 chain explicit; "for M = 1"; single-LU mechanism and conclusion reworded | readability, logic |
| I447–I452 (D11–D16) | main.tex:418–428 | III-E 3): α defined as the fraction for the confidential signals; (33) in the equivalent form log2(Pη_m/M) − log2(1/α + Ξ_m/(1−α)) + o(1); convexity of the rate loss via log-convexity [Boyd2004]; (34) in the equivalent form Σ(α²Ξ_m − (1−α)²)/(1−α+αΞ_m) = 0 (same root; an_highsnr.m unchanged); Ξ_m = Ξ for M = 1 or κ_e = 0; explicit monotonicity of α* | logic not understandable; coined "information–AN" |
| I454 (D18) | main.tex:448 | "Although (P3.1) is nonconvex …, the optimal p for a given q …"; "Since t is fixed, its argument is omitted" | concession, not contrast; omission justified |
| I473 (M2) | main.tex:460 | "By the KKT conditions" → envelope theorem (derivative of F*(q) = q-derivative of the Lagrangian); (40) unchanged | basis of (40) stated |
| I473 (M2) | main.tex:432, 490, 511–540 | IV intro and IV-B: rank-one structure also yields the gradient; new item 3) "Gradient of F(t_n)" with (46)–(57) (old (45)–(46) and App. C (55)–(64)), ḋ without χ; τ̇_m split over two lines; Stage 2 becomes item 4) | M2: derivations moved from App. C into the main text |
| I455–I458 (D19–D22) | main.tex:566, 576, 581, 556, 589 | N_AO and N_MM removed from Algorithm 2 (inputs, stopping rules) and from the text | iteration caps not stated in IEEE papers |
| I459 (D23) | main.tex:590–594 | complexity as one numbered line (62) with the dominant terms; N_AO, N_MM, N_δ defined as (average) iteration counts | presentation |
| I472 (M1) | main.tex:711–740 | old App. A and App. C deleted; old App. B is the single "Appendix: Proof of Proposition 1" (`\appendix[...]`); χ-calibration text kept, the (25) identity moved to III-C | M1, M2 |
| I462–I464 (D26–D28) | main.tex:621 | grid paragraph reduced to one clause; N_MM, N_AO removed from the parameter list | too many details |
| I465 (D29) | main.tex:623 | standard-error sentences deleted; evaluation by Monte Carlo stated | misread as the Fig. 3 description |
| I466–I470 (D30–D34) | main.tex:625–637 | benchmark lead-ins split in two lists; rate-oriented MA refers to (19); "FPA with steered AN": Σ = (N−M)qūūᴴ, effect on ψ in words | readability; coined "Eve-aware" |
| I465, I474 (D29, M3) | main.tex:645–653 | V-B: convergence without percentages ("most of the increase within three iterations, converges within about 15"); "remains lower at both SNRs" (new Fig. 4 curve); "almost the same average objective value"; accuracy paragraph LUs → Eve → ESSR with the t-independent LU bias; "only marginally" | percentages; Fig. 3 discussion |
| I474 (M3) | main.tex:655–702 | V-C/V-D: 31 percentages rewritten qualitatively, 10 kept (14.8, 19.1, 31.1, 10.3, 21.8, 3.0, 77.2, 19.3, 49.4, 17.0%); AN power fractions 0.84/0.50; Fig. 5(b) and Fig. 6(a) sentences adapted to the single prediction line; V-D cites Lemma 1 for the relative variance | M3, D35 |
| I468 (D32) | main.tex (17 places), :706 | "Eve-aware" → "steered" in text and conclusion | coined label |
| I461 (D25) | ma_secrecy_matlab/fig4_convergence.m, functions/plot_fig4.m, extra_fig4_mm10.m (new) | MM-only trajectories for both SNRs (3-D `res.histMM`); legacy 2-D files handled; 10 dB added to the stored results (recomputed 20 dB drops identical to the stored ones) | Fig. 4 completeness |
| I471 (D35) | functions/plot_fig5.m | only the proposed design's prediction line by default | clutter |
| I468 (D32) | functions/scheme_style.m and comments in 12 .m files | legend "FPA with steered AN" | coined label |
| — | results/fig4_convergence.{mat,png}, fig5a/b, fig7a/b, fig8a/b (.png) | regenerated with `xvfb-run -a octave --eval replot_all`; Figs. 3 and 6 byte-identical to rev-16 | figure changes above |
| — | verify_numbers.m; review/verify_numbers_rev8.txt (214 lines) | labels of the 31 removed percentages updated; new checks: MM only below Algorithm 2 at both SNRs, proposed ESSR increasing in A, gain over the steered AN increasing for M ≥ 3; AN fractions printed as fractions; all checks pass | every Section V statement traceable |
| — | ma_secrecy_matlab/readme.tex, readme.pdf | equation numbers remapped (31 lines, aux-based map); App. C references → Section IV-B; extra_fig4_mm10.m entry; iteration caps marked as code safeguards; steered AN; Fig. 4/5(b) descriptions | numbering and code changes |
| — | review/rev17_plan.md | analysis of the 35 annotations and M1–M3, percentage table | workflow step 1 |
| — | build | pdfLaTeX + BibTeX: 0 errors, 0 undefined references, 0 overfull boxes; 15 pages; xelatex readme: 0 errors | CLAUDE.md rule 5 |

## Round rev-18 — full-manuscript review (report only; no manuscript changes; see `review/rev18_review_report.txt`)

| ID | File:line | What | Why |
|---|---|---|---|
| I476–I546 | review/rev18_review_report.txt (new) | Chinese review report in section order: 71 items (3 high, 16 medium, 52 low including 8 optional), each with location (PDF page/column, equation, main.tex line), quote, problem, English rewrite and priority; quotes, line numbers, reference numbers and Section V values checked against main.tex | author's rev-18 request (review only) |
| I476–I546 | review/ISSUES.md | rows added with status open (rev-18), awaiting the author's item-by-item confirmation | CLAUDE.md rule 1 |
| — | manuscript/ | no changes; build state unchanged from rev-17 | review only |

## Round rev-19 — implementation of the author-confirmed rev-18 review items (65 of 71; T-01, A-01, II-C-02, III-C-02, G-03 and G-05 not selected); changes in red, rev-14 to rev-17 marks kept

| ID | File:line | What | Why |
|---|---|---|---|
| I478 (A-02) | main.tex:65 | "based on the statistical CSI of the LUs and Eve" | link to the title |
| I479 (A-03) | main.tex:65 | kept in the abstract (core insight: the Eve-related MA mechanisms that rate-oriented designs lack, even for a single LU); scope fixed: "reduce the confidential signal power received by Eve and increase the AN power that it receives" | author asked to check necessity, then polish per the advisor's rules |
| I480 (A-04) | main.tex:65 | clause "and, compared with the MA design that ignores Eve, ..." deleted; abstract 201 → 185 words | author's instruction |
| I481–I483 (I-01–I-03) | main.tex:79, 81, 83 | "LUs"; ", which incurs a high computational complexity [17]"; "and the AN"; "whereas the base station (BS) adapts ZF beamforming ... to the instantaneous CSI of the LUs in each CI" | terminology, article, attachment |
| I484 (I-04) | main.tex:85 | recommendations (1) and (2) only: "onto the ZF beamforming vectors and onto the null space of the LU channels"; second sentence shortened to "the MAs can suppress eavesdropping through the LoS correlations between Eve and the LUs, even for a single LU" (no duplication of the abstract); recommendation (3) not applied | author's instruction |
| I485, I519 (I-05, IV-B-07) | main.tex:65, 86 | "minorization–maximization (MM)"; "... and yields its gradient in closed form" | the method maximizes a minorizer; closed-form gradient |
| I486 (I-06) | main.tex:87 | "the derived wiretap-rate approximation" | (19) is from [17], [18] and underestimates |
| I487 (I-07) | main.tex:90 | Section III described as transmission design, closed-form rates and secrecy mechanisms; list separated by semicolons | completeness |
| I488 (I-08) | main.tex:92 | "Notation:"; Var{·} deleted (unused); ∇_x f defined | define on demand |
| I489 (II-A-01) | main.tex:198 → 319 | K defined with L(t) in III-B, where it is first used | define on demand |
| I490 (II-A-02) | main.tex:200 | "As in [12], [17]" | phrasing |
| I491 (II-B-01) | main.tex:234 | (10) now displays R_m^sec ≜ [R_m − R_e,m]^+; ESSR Σ_m R_m^sec stated in the text | (10) restated the inline definition |
| I492 (II-C-01) | main.tex:283 | "which is challenging to solve" deleted | filler |
| I494, I543 (III-A-01, G-02) | main.tex:301 | "To avoid an optimization in each CI, we adopt a long-term power allocation"; "whereas only w̄_m and P⊥ are updated in each CI" (the restating "Hence" sentence merged); the first use of "information leakage" is now its definition at (21) | reason consistent with Lemma 1; G-02 recommendation (2) |
| I495 (III-A-02) | main.tex:299 | "serves as a benchmark"; "the isotropic AN is spread over the null space regardless of the CSI of Eve" | q uses Eve's statistics, the spatial spread does not |
| I496 (III-A-03) | main.tex:306 | "depend on t and the powers and are thus denoted" | comma before the second predicate |
| I497 (III-B-01) | main.tex:327–335 | new paragraph for the accuracy discussion; "it follows from [29] that" | one function per paragraph |
| I498 (III-C-01) | main.tex:341 | contrast: γ_m depends on H(t) only through [(HᴴH)⁻¹]_{m,m}; γ_e,m depends on the projections of g(t) onto w̄_m and onto the null space of Hᴴ(t) | precise source of the difficulty |
| I500, I540 (III-C-03, APP-03) | main.tex:372–386, 727 | new display (27) E{P⊥} ≈ (1 − χ(t))(I_N − Π(t)) with Π(t) ≜ L(t)Ω(t)Lᴴ(t) and χ(t) in the main text; (28) d(t) follows from Ȳ = ḡᴴP⊥ḡ, ḡᴴΠḡ = vᴴΩv, ‖ḡ‖² = N; the Appendix keeps only the trace calibration of χ (old (63) deleted). Equations from (27) on shift by one; total unchanged (66) | readability of the d(t) derivation (no change of the approximation) |
| I501 (III-C-04) | main.tex:388 | "Unlike (19) and the approximations in [17], [27], which involve only ..." | grammar |
| I502 (III-C-05) | main.tex:362, 386 | (24) and (29) written with R_e,m(t, p_m, q), each over two lines | do not omit arguments (D4) |
| I503, I504 (III-D-01, III-D-02) | main.tex:409 | "(P3) is in closed form and can be evaluated directly from the statistical CSI without averaging over channel realizations"; "surrogate for (P2) in the long-term design" | (P2) also depends only on statistical CSI |
| I505 (III-E-01) | main.tex:420 | heading "1) Decorrelation among the LUs and from Eve:" | author's wording |
| I506, I507 (III-E-02, III-E-03) | main.tex:433, 437 | "As the first term in (34) does not depend on α, the α that maximizes the approximate ESSR in the high-SNR regime minimizes ..."; "the left-hand side of (35) increases with α and with each Ξ_m(t)" (both monotonicities verified analytically) | implicit steps |
| I508 (IV-01) | main.tex:442 | nonconcavity tied to the oscillating LoS correlations in (31) and (32) (recommendation (1) only) | cause tied to the model |
| I509–I512 (IV-A-01–IV-A-04) | main.tex:451–480, Algorithm 1 | t written explicitly in η_m(t), ξ_m(t), ψ(t), η_e,m(t, q) in (37)–(41), the text and Algorithm 1; "argument omitted" sentences deleted; P_s(q) replaced by q ∈ [0, q_max) with q_max defined once; KKT citation moved ("which follows from (39) and the Karush–Kuhn–Tucker conditions [30]"); (40) as three aligned lines (p*_m, μ_m, Δ_m); (41) over two lines; sentence on the role of (41) added | author's instructions; G-04 |
| I513–I518 (IV-B-01–IV-B-06) | main.tex:496, 523, 525–553, 566–568, 605 | index set m ∈ M ∪ {e}, i ∈ M; Stage 1 cost O(\|G\|(M²+N)) in both places; "differentiating l_n, v in (44), and Ω = Φ⁻¹ with Φ in (43)"; one derivative notation: the dot denotes ∂/∂u_n (Ḟ, tr(Ω̇), ḃ with b ≜ vᴴΩv, ṙ with r ≜ Ωv instead of a stacked accent), (58) on one line; backtracking moved after (61) (no forward reference); projection in three sentences | consistency, standard notation, readability |
| I520 (V-01) | main.tex:612–626, 637 | convergence figure is now Fig. 3 and accuracy figure Fig. 4; "10⁴ channel realizations" moved into the Fig. 4 caption | discussion order |
| I521 (V-A-01) | main.tex:635 | "uniform planar array (UPA)" defined at its first use in the text (recommendation (1) only) | undefined acronym |
| I522–I525 (V-A-02–V-A-05) | main.tex:633–639, Fig. 6 caption | "All the results are averaged over 100 random AoD realizations" (all figure scripts use prm.numDrops = 100); φ̃ → φ₀ and "so that they deviate" (G-01); merged "While ..." sentence with "(e.g., (14) and (15) for the isotropic AN)"; "Proposed" label defined once in V-A and removed from the Fig. 6 caption | consistency, notation |
| I526, I527 (V-B-01, V-B-02) | main.tex:661, 667 | takeaway on Stage 1; "the approximation of its wiretap rates in Section V-A underestimates their sum" | per-figure takeaway; accuracy |
| I528–I531 (V-C-01–V-C-04) | main.tex:687–693 | "This is because ..."; by-product clause on ψ (13.3 → 25.6); robustness paragraph (random Eve, AoD errors; 10.3, 21.8, 3.0 %) deleted; Fig. 6(a) cause/effect reordered, "the proposed design" | author's instructions |
| I532–I536 (V-D-01–V-D-05) | main.tex:697, 711–717 | M = 1 and M > 1 in separate paragraphs, first sentence split; "effective channel gains of its ZF beamforming decrease with M"; "the LoS component of Eve becomes weaker, so that the Eve-related mechanisms in Section III-E diminish" ("diminish" instead of "vanish", since they vanish only at κ_e = 0); two long sentences split ("On the one hand ... On the other hand ..."); "proposed design" in both places | readability, accuracy |
| I537 (VI-01) | main.tex:722 | "... and whose objective value is guaranteed to converge"; "rate-oriented MA" | phrasing, consistent name |
| I538, I539 (APP-01, APP-02) | main.tex:727, 741 | LoS-dominant case in three short sentences; "Since w̄_m and P⊥ are invariant to the column scaling by B^{1/2} in (17) (see Section III-C), we assume B = I_M ..." | rev-17 regression; accurate pointer |
| I541 (REF-01) | main.tex refs [11], [22] | checked with Crossref (DOIs 10.1109/LSP.2024.3359894, 10.1109/TCOMM.2025.3638653): neither article has an issue number or month in the publisher record (IEEE SPL vol. 31; IEEE TCOM vol. 74, continuous publication), so the entries are complete and unchanged; I305 left for the author's decision | no invented fields (CLAUDE.md rule 4) |
| I542 (G-01) | main.tex (global) | "Hence" 23 → 9; kept only for strict inferences; others merged or changed to "Consequently", "Therefore", "As a result", "Thus", "We therefore", or a takeaway sentence | connector overuse |
| I545 (G-04) | main.tex:276–278, 362, 457, 470, 576 | no wrapped tags: Σ ⪰ 0 on its own unnumbered line in (P1), (11d) "∀n ≠ i", two-line (24), (37), (41), (62), three-line (40) | layout |
| — | main.tex:38 | preamble note: rounds rev-14 to rev-19 in red | red-highlighting rule |
| — | ma_secrecy_matlab/readme.tex, readme.pdf | equation numbers remapped with an aux-based map (51 references, old 27–62 → 28–63); Fig. 3 ↔ Fig. 4 (file names kept, note added); random-Eve and AoD-error scripts marked as no longer quoted | consistency with main.tex |
| — | ma_secrecy_matlab/*.m, functions/*.m (12 files) | comments and labels Fig. 3 ↔ Fig. 4; verify_numbers.m: the deleted V-C robustness checks relabeled "suppl."; review/verify_numbers_rev8.txt regenerated (214 lines; all quoted values unchanged) | consistency, rule 3 |
| — | build | pdfLaTeX: 0 errors, 0 undefined references, 0 overfull boxes, no wrapped equation tags; 15 pages; xelatex readme: 0 errors (20 pages) | CLAUDE.md rule 5 |

## Round rev-20 — author's Section IV annotations (45 items, E1–E45) and independent issues M1–M4 (plan: `review/rev20_plan.md`; Chinese report: `review/rev20_revision_report.txt`); changes in red, rev-14 to rev-19 marks kept

| ID | File:line | What | Why |
|---|---|---|---|
| I548, I553 (E2, E6) | main.tex:399–416, 433–481 | old III-E split: mechanisms (LoS correlations, decorrelation, single LU) are now III-D directly after the approximations, with an opening sentence on what (19) and (29) reveal and a closing sentence leading to (P3); (P3) is now III-E and hands over to Section IV; the high-SNR AN analysis moved to the end of IV-A (after the q search) | problem-solving flow (E2) |
| I549–I551 (E3–E5) | main.tex:433–481 | rate-loss sentence simplified; identical-Xi closed form restated; M = 1, kappa_e = 0 sentence on [5] deleted | readability (author) |
| I547 (E1) | main.tex:397 | "Proposition 1 reveals that" | author |
| I553, I558 (E7, E12) | main.tex:92, 283 and Section IV | "with respect to (w.r.t.)" at the first use, "w.r.t." afterwards (5 uses) | author |
| I554, I555 (E8, E9) | main.tex:431 | Section IV intro: nonconvexity without "because ... due to"; favorable-properties sentences deleted; AO stated directly | author |
| I592–I594 (M1–M3), I556–I567 (E10–E21) | main.tex:433–481 | IV-A rewritten: F_m(p,q) on one line (log of a ratio, comma); nonconvexity and strategy in two sentences; M_a(q) and q_max defined first; derivative (37); "By (37), ..." (no "verified"); convex problem described as having the structure of the power allocation over parallel wiretap channels [24], [25]; Lagrangian (38) and KKT conditions with their sufficiency (convex, strictly feasible); optimal power as the positive root of the quadratic (39) (no mu_m, Delta_m, [.]^+); bisection on nu; q search (40); envelope-theorem paragraph and old (41) deleted; Algorithm 1 (power allocation) deleted | issues M1–M3; annotations E10–E21 |
| I568–I591, I595 (E22–E45, M4) | main.tex:481–569 | IV-B rewritten: (P3.2) displayed (43); sequential update as in [17] (no "element-wise", no reason clause); single definition of F(t_n); difficulty as cause -> consequence; "the AO iterations progress slowly (see Fig. 3)"; numbered headings removed; "Moreover, the following rank-one structure"; grid spacing via the period bound lambda/2; Stage 2 with "where the gradient ... is derived at the end of this subsection"; Taylor bound without "replacing it"; MM subproblem over the polygon P_n^(k) (51); completed-square identity (52); exact projection with the edge/vertex argument and O(N^3) remark (no solver needed); backtracking in two sentences; monotonicity (53) on one line; concise stopping rule; gradient moved after Stage 2 and rewritten with d(.)/du_n on the defined symbols (54)–(61) (b, r, tau_m, Lambda_u removed) | issue M4; annotations E22–E45 |
| — | main.tex Algorithm (AO), IV-C | AO algorithm renumbered Algorithm 1; lines "Obtain (p,q) by solving (P3.1)"; complexity "Solving (P3.1) requires O(Q N_b M)" | Algorithm 1 deleted (M3) |
| I576 (E30) | main.tex V-B | "because each MM update moves an MA only to a local maximum near its current position"; "essential for fast convergence" (stored results: MM only still increasing at iteration 50) | claim matched to Fig. 3 data |
| — | main.tex V-A, V-B, V-C, Fig. 6 caption | "as in Section IV-A" / "obtained by (40)" instead of Algorithm 1; "Q = 41, and N_b = 60, where the grid search for (40) is refined around its best grid point"; slope statement now cites Section IV-A | consistency |
| — | main.tex:38 | preamble note: rounds rev-14 to rev-20 in red | red-highlighting rule |
| I587 (E41) | ma_secrecy_matlab/functions/plot_fig4.m, results/fig4_convergence.png | legend "Algorithm 1, N = 8/12"; line styles kept; Fig. 3 replotted from the stored results (xvfb + Octave) | renumbering; E41 answered in the report |
| — | ma_secrecy_matlab/*.m (28 files) | comments and printed labels: "Algorithm 2" -> "Algorithm 1", "Algorithm 1" -> "Sec. IV-A power allocation" | consistency |
| — | ma_secrecy_matlab/readme.tex, readme.pdf | equation numbers remapped with the aux-based map (rev-19 -> rev-20); rows of the deleted old (41) and old (52)–(56) rewritten; algorithm names updated; xelatex: 0 errors (20 pages) | consistency |
| — | review/verify_numbers_rev8.txt | regenerated (214 lines; all quoted values unchanged) | rule 3 |
| — | build | pdfLaTeX: 0 errors, 0 undefined references, 0 overfull boxes, no wrapped equation tags; 15 pages; 65 numbered equations (was 66) | CLAUDE.md rule 5 |

## Round rev-21 — author's annotations on Sections IV-V (72 items, F1–F72) and independent review of Section V after Fig. 6(a) (V1–V8) (plan: `review/rev21_plan.md`; Chinese report: `review/rev21_revision_report.txt`); changes in red, rev-14 to rev-20 marks kept

| ID | File:line | What | Why |
|---|---|---|---|
| — | manuscript/main.tex:38 | revision-mark comment: rounds rev-14 to rev-21 in red | red-highlighting rule |
| I596 (F1) | manuscript/main.tex:436 | (P3.1) shows the log-ratio objective; eta_e,m defined in the sentence; F_m(p_m,q) defined as the m-th term; old displays (35), (36) removed | author: formula directly in (34) |
| I597–I598 (F2, F3) | manuscript/main.tex:445–457 | derivative w.r.t. p_m; KKT sentence restructured; closed form (37) p*_m = [(sqrt(Delta_m^2+4Delta_m/(nu ln2)) - Delta_m)/2 - 1/eta_m(t)]^+ with Delta_m defined after it; [.]^+ condition; reduction to classic water-filling and lower water level; bisection | author: give the closed form; clarify the logic |
| I600–I601 (F5, F6) | manuscript/main.tex:465–474 | high-SNR paragraph rewritten (slope; sign of the derivative and LHS of (40) from -M to M -> unique root by bisection; monotonic in Xi_m; closed form for equal Xi_m, e.g., M = 1); V-C pointer deleted | author: too long, unclear, closed form |
| I599 (F4) | manuscript/main.tex:506 | omega_m(t), c_m(t), d(t); complexity clause replaced by "without inverting Phi(t)" | author; F10 |
| I605 (F10) | manuscript/main.tex:509 | Stage 1 complexity clause moved to IV-C | complexity in IV-C only |
| I603 (F8) | manuscript/main.tex:530–532 | projection text rewritten; O(N^3) clause removed | author: narration |
| I608 (F13) | manuscript/main.tex:534, 586–590 | monotonicity display moved from IV-B to the convergence paragraph with reasons for both inequalities | author |
| I602, I604 (F7, F9) | manuscript/main.tex:536–558 | gradient w.r.t. x_n (y_n by substitution); u_n, a_{m,u}, a_{e,u} removed; complexity sentence deleted | author: u_n vs t_n; complexity placement |
| I606 (F11, F12, F19) | manuscript/main.tex:572, 577, 534, 592 | F(t_n) for MM loops and candidate evaluations; F(t,p,q) for the AO loop | author: "only F?" |
| I609 (F14) | manuscript/main.tex:590 | explicit upper bound from (20); nondecreasing and upper-bounded -> converges | author: 3 issues |
| I610–I613 (F15–F18, F20–F25) | manuscript/main.tex:592–597; manuscript/notation.tex:48–51 | Initialization paragraph deleted; complexity rewritten with I_AO, I_MM, I_delta, I_b; (60) includes all terms (two lines); "per" wording; per-frame/per-CI logic | author |
| I614 (F26) | manuscript/main.tex:601 | generic opening sentence of Section V | author |
| I615–I617 (F28–F43) | manuscript/main.tex:621–634 | V-A rewritten in three blocks; parameters described in words; strikes applied; benchmarks in one list with power allocation stated | author: V-A structure |
| I618–I620 (F44–F52) | manuscript/main.tex:644–646 | convergence paragraph (strikes, wording); surrogate-comparison paragraph deleted; accuracy paragraph without error values, macro conclusion; steered-AN accuracy paragraph deleted; run-in headings removed | author |
| I621 (F50) | manuscript/main.tex:625 (Fig. 4) | kept: lines = analysis, markers = Monte Carlo | IEEE convention (see report) |
| I622–I624 (F53–F72) | manuscript/main.tex:641, 666–670 | Fig. 5(a) one paragraph without mechanism values; Fig. 5(b) strikes, "It can be seen that" with the SNR regime kept; prediction sentence shortened; Fig. 6(a) rewritten; Fig. 5 caption states how the line is computed | author; V8 |
| I625–I629 (V1–V6) | manuscript/main.tex:672, 684–690 | Fig. 6(b), 7(a), 7(b), 8(a), 8(b) one paragraph each, fewer numbers; common-kappa paragraph (no figure) deleted; V-D run-in headings removed | independent review (author's Part II principles) |
| — | manuscript/ma_secrecy_matlab/verify_numbers.m | labels of values no longer quoted set to "not quoted (rev-21)"; 3 new checks (approximate < actual ESSR in all Fig. 4 cases; largest variation 0.22 bps/Hz of the approximation gap over the isotropic-AN schemes; MAs over FPA without AN >= 27.3% at all SNRs) | rule 3 |
| — | review/verify_numbers_rev8.txt | regenerated (217 lines; the 214 previous values unchanged) | rule 3 |
| — | manuscript/ma_secrecy_matlab/readme.tex, readme.pdf | equation numbers remapped with the aux-based map (rev-20 -> rev-21); u_n -> x_n; scripts no longer quoted marked as supplementary; two stale "算法 2" fixed; xelatex: 0 errors (20 pages) | consistency |
| — | manuscript/ma_secrecy_matlab/run_all.m, extra_mm_compare.m, extra_ean_check.m | comments: supplementary since rev-21 | consistency |
| — | build | pdfLaTeX: 0 errors, 0 undefined references, 0 overfull boxes, no wrapped equation tags (Appendix (61) is a vertically centered two-line tag); 14 pages (was 15); 63 numbered equations (was 65) | CLAUDE.md rule 5 |

## Round rev-22 — full-manuscript review (report only; no manuscript changes; see `review/rev22_review_report.txt`, ordered by section)

| ID | File:line | What | Why |
|---|---|---|---|
| I630–I685 | review/rev22_review_report.txt (new) | Chinese review report in section order: 56 items (1 high, 16 medium, 39 low including 8 optional), each with PDF page/column, equation and main.tex line, original text, problem, English rewrite, priority and category; overall assessment of the problem-solving chain; pending items carried over | author's request (comprehensive review) |
| I630–I685 | review/ISSUES.md | rows added with status open (rev-22), awaiting the author's item-by-item confirmation | CLAUDE.md rule 1 |
| — | manuscript/ | no changes; build state unchanged from rev-21 (ba376aa) | review only |

## Round rev-23 — implementation of the author-confirmed rev-22 checklist (all items except IV-01 and G-01; G-03 at our discretion); changes in red, rev-14 to rev-21 marks kept (Chinese report: `review/rev23_revision_report.txt`)

| ID | File:line | What | Why |
|---|---|---|---|
| — | manuscript/main.tex:38 | revision-mark comment: rounds rev-14 to rev-23 in red (rev-18 and rev-22 were reviews) | red-highlighting rule |
| I630–I633 (A-01–A-04) | manuscript/main.tex:65 | "(ZF)" dropped; "To solve this stochastic nonconvex problem ... which yield a deterministic approximate problem. These approximations also reveal ..."; mechanism stated as "reduce the confidential signal power and increase the AN power received by Eve"; "with guaranteed convergence"; ", whereas each antenna position" | author's list; A-03 analysis (report, Sec. 2): power quantity, parallel to the AN power; "information leakage" usually means a rate |
| I634 (I-01) | manuscript/main.tex:79 | split: CSI over the entire region [18]; "Because this CSI varies from one CI to another, re-optimizing the antenna positions and repositioning the antennas in each CI incur a high operational complexity [17]"; "most of these works" kept | author: split, fix causality; "operational" is the wording of [17] (its abstract) |
| I635 (I-02) | manuscript/main.tex:81 | "Moreover, their ergodic-rate approximations ... [17], [18], so that ... no rate gain for a single user [17]. Hence, these approximations cannot characterize the secrecy performance, which also depends on the channel correlations between the LUs and Eve [2]." | author: refine the wording; claim backed by [2] (already cited in P1 for the same separability) |
| I636 (I-03) | manuscript/main.tex:81 | "... selected based on the statistical CSI and the regularization factor is also optimized" | [23] verified (OpenAlex abstract; full text closed): no claim about AN made |
| I637, I638 (I-04, I-05) | manuscript/main.tex:85–86 | contribution 1: explicit mechanisms with the unified term; contribution 2: purpose of the grid search, exact projection, rank-one cost of the objective and its closed-form gradient | author's list |
| I639 (I-06, G-03) | manuscript/main.tex:90 | organization: Section III "adopts ZF beamforming with null-space AN, ..., characterizes the secrecy mechanisms of the MAs, and formulates the approximate problem" | author's list |
| I640 (II-01) | manuscript/main.tex:184, 295 | "We assume N >= M+1" moved to III-A: "assuming N >= M+1, we transmit the AN isotropically in the (N-M)-dimensional null space" | author: place it where the null space is first used |
| I641 (II-02) | manuscript/main.tex:200 | justification compressed into one clause; footnote 2 kept | defensive duplication |
| I642 (II-03) | manuscript/main.tex:245, 254, 269; manuscript/figure/fig2_protocol.{pdf,eps,svg}, figure/src/fig2_protocol.tex | protocol: "the antenna positions t and the long-term power allocation (see Section III-A) are optimized"; Fig. 2: "Optimize t and powers", "t and powers updated once"; standalone exports regenerated by make_figures.py | consistency with the two-timescale joint design |
| I643 (II-04) | manuscript/main.tex:283 | "... and the minimum-distance constraints in (11d) are nonconvex. In addition, ..."; no source of nonconcavity and no AO preview | author's instruction |
| I644 (II-05) | manuscript/main.tex:281 | "Here, {w_m} and Sigma are adapted to H(t), i.e., they are functions of this random matrix and are thus random. Accordingly, the power constraint in (11b) is imposed for every realization of H(t)." | author's question answered: both random and functions of H(t) (report, Sec. 2) |
| I645, I646 (III-01, III-02) | manuscript/main.tex:291, 295, 299, 696 | motivation sentence for ZF + null-space AN (no inter-user/AN interference); duplicate clause after (12) removed; III-A sentence reduced to "the isotropic AN does not rely on the CSI of Eve"; unknown-eavesdropper motivation moved to the conclusion (multiple eavesdroppers) | author's list |
| I647, I648, I653 (III-03, III-04, III-09) | manuscript/main.tex:331, 333, 426 | "well-known" deleted; "When the LoS components ... dominate"; III-E: "Unlike that of (P2), the objective function of (P3) is in closed form and depends only on the statistical CSI. By Section III-B and Proposition 1, its approximation errors become independent of t in the high-SNR regime or vanish when ..." (high-SNR qualifier kept) | author's list |
| I649 (III-05) | manuscript/main.tex:375 | chi step: LoS part of (L+H~)Omega(L+H~)^H; isotropic NLoS contribution as a fraction of the remainder, whose eigenvalues stay in [0,1] like those of the exact mean | derivation instead of an assumption |
| I632 (A-03, G-04) | manuscript/main.tex:345, 388, 408, 414, 470, 667, 673, 689, 691, 696 | "information leakage" -> "confidential signal power (received by Eve)" everywhere | unified term |
| I650–I652 (III-06–III-08) | manuscript/main.tex:408–414 | FPA: phases in (31) nearly zero over a compact aperture if a_e ~ a_i; rho_1 defined directly; connectors "..., so that ... Thus, unlike its ergodic rate, the ergodic secrecy rate of a single LU can be enhanced by the MAs." | author's list |
| G-03 | manuscript/main.tex:396, 470–474, 689 | "Proposition 1 shows"; two "Since" sentences in the high-SNR paragraph and one in Fig. 8(a) recast | discretionary (fewer sentence-initial "Since") |
| I682 (G-02) | manuscript/main.tex:442–451 | F_m(p_m,q) -> f_m(p_m,q) (7 places) | one meaning of F |
| I655 (IV-02) | manuscript/main.tex:454–458 | Delta_m(t,q) in (37) and its definition; (37) split into two lines before -1/eta_m(t), because the one-line form needs about 250 pt of the 252 pt column and the tag no longer fits | option (a); no overfull box, no wrapped tag |
| I656–I658 (IV-03–IV-05) | manuscript/main.tex:458–475 | sum of p*_m continuous and nonincreasing in nu; F*(q) = maximum over p; "Since increasing q ..., ... one-dimensional search (38), which is solved by a grid search ... because the unimodality of F*(q) is not guaranteed" ((38) ends with a comma); coupling sentence | author's list |
| I685 (G-05) | manuscript/main.tex:487–493 | (P3.2.n) as one numbered display (aligned); later equation numbers unchanged (subequations did not use main numbers) | uniform numbering |
| I659–I662 (IV-06–IV-09) | manuscript/main.tex:510–523 | tie-break sentence deleted; "Since ||a_i|| <= 1, ... Hence, the grid spacing ..."; MM purpose clause; (47), (48) end with commas | author's list; display punctuation |
| I663 (IV-10) | manuscript/main.tex:535, 576, 581, 585, 591 | "relative increase" (4 places); duplicate stopping sentence deleted; acceptance rule justified by the grid search in (38) | author's list |
| I664–I667 (V-01–V-04) | manuscript/main.tex:607, 622, 630, 647 | UPA defined in the Fig. 3 caption (3x4 for N = 12 kept); phi_0 -> tau; u-bar -> u_e(t); "this ESSR gap" | author's list |
| I668, I669 (V-05, V-06) | manuscript/main.tex:667 | reason for the small gain of the rate-oriented MA from its design objective ((30) vs (31)); steered-AN sentence split into three short sentences without the invisible comparison | author: V-06 streamlined |
| I670, I671, I675 (V-07, V-08, V-12) | manuscript/main.tex:663, 685, 687 | Fig. 7(a) sentences merged/split; Fig. 7(b) "number of antennas" in caption and text; null-space sentence split | author's list |
| I672, I673 (V-09, V-10) | manuscript/main.tex:691 | Fig. 8(b): mechanism via (29) (position-dependent terms dominate xi_m and psi as kappa_e grows, qualitative); steered-AN explanation in one sentence; redundant end clause removed | author's list |
| I674, I675 | manuscript/ma_secrecy_matlab/functions/plot_fig3.m, plot_fig7.m; results/fig3a_accuracy_snr.png, fig3b_accuracy_kappa.png, fig7b_essr_antennas.png | Fig. 4 legend "Monte Carlo"/"approx. (19)"/"approx. (29)"; Fig. 7(b) x-label "Number of antennas N"; replotted from the saved results (no rerun; Fig. 7(a) byte-identical) | V-11, V-12 |
| I677, I678, I646 (C-01, C-02, III-02) | manuscript/main.tex:696 | AO algorithm "with guaranteed convergence, in which secrecy water-filling and a one-dimensional search over the AN power are combined with a two-stage position update"; results streamlined (exception for the smallest region, fewer antennas for a target ESSR, less AN power at moderate-to-high SNR, complementary gains); future work with the unknown-eavesdropper motivation | author's list |
| I679 (APP-01) | manuscript/main.tex:701 | "The argument t is omitted in this proof. Because ..."; chi from matching the trace of the right-hand side of (27) with tr(E{P}) = N - M | author's list |
| I680 (REF-01) | manuscript/main.tex:751, 769 | DOI removed from [14] and [23]; kept for the early-access [16] | uniform rule |
| I676 (V-13) | manuscript/ma_secrecy_matlab/extra_inst_csi.m, extra_inst_csi_plot.m; results/extra_inst_csi_{a,b,c,d}.mat, extra_inst_csi.png | candidate result only (not in main.tex): ideal instantaneous-CSI MA upper bound vs the proposed design (20 drops, 0-30 dB) | author: generate the curve for analysis first |
| — | manuscript/ma_secrecy_matlab/verify_numbers.m; review/verify_numbers_rev8.txt | labels of the V-05, V-06, V-10 and A-03 claims updated; all 217 values unchanged | rule 3 |
| — | manuscript/ma_secrecy_matlab/readme.tex, readme.pdf; table_mechanisms.m, extra_fig8_diag.m | V-13 scripts listed; terminology of comments unified; no equation renumbering needed | code/document sync |

## Round rev-24 — clean version without revision marks; portability check of main.tex (author request)

| ID | File:line | What | Why |
|---|---|---|---|
| I686 | manuscript/main.tex (body) | all red marks removed: 307 \rev{...} wrappers (content kept) and 62 \revon switches (61 in displays, 1 group around Lemma 1 and its proof); the text, equations and layout are identical to the previous file compiled with \revisionmarkfalse (all 13,694 words at identical positions); brace balance and all other control words unchanged; no {} separator was needed | author: remove all red highlighting |
| I686 | manuscript/main.tex:1-8, 38-41 | magic comments "% !TEX program = pdflatex", "% !TEX TS-program = pdflatex", "% !TEX encoding = UTF-8" (TeXstudio, TeXworks, TeXShop, VS Code select pdfLaTeX automatically); header lists the needed files; revision-mark comment updated (macros \rev, \revon and the switch kept for future rounds; marked version = commit dad0691) | portability; XeLaTeX would substitute Latin Modern for Times (15 pages) |
| I686 | manuscript/main_preview.pdf | rebuilt without red (0 red color operators; previously 966) | clean preview |
| I686 | manuscript/figure/src/fig2_protocol.tex | regenerated by make_figures.py from the clean main.tex (no \rev); exported PDF/EPS/SVG unchanged | keep the figure source in sync |
| — | (check, no file change) | main.tex and notation.tex: pure ASCII, LF line endings, no BOM; inline bibliography; relative paths only; all 11 figures exist as PNG (no stale PDF copies); a folder with only main.tex, notation.tex and ma_secrecy_matlab/results/fig*.png compiles from scratch with pdfLaTeX (0 errors, 0 undefined references, 0 overfull, 14 pages); XeLaTeX compiles without errors but with substituted fonts | author: open/compile on a personal computer |

## Round rev-25 — standalone simulation-verification document (author request; main.tex not modified)

| ID | File:line | What | Why |
|---|---|---|---|
| I687 | manuscript/ma_secrecy_matlab/functions/evaluate_schemes.m, objective_F_n.m, grad_F_n.m, scheme_style.m | new schemes 'MA_ean' (Algorithm 1 with psi_dir = (N-M)(kappa_e d + 1), steered AN) and 'MA_eanP' (proposed positions + steered AN); sc.anDir switch in the Stage-1 objective and the gradient (default behavior unchanged: recomputed proposed design equals the stored Fig. 5 values exactly; extended gradient checked by finite differences, relative error < 1e-8); plot styles for 'MA_ean' and the bound | MA + directional AN benchmark |
| I687, I689 | manuscript/ma_secrecy_matlab/sv_two_timescale.m; results/sv_{fig5,fig7a,fig7b,fig8a,fig8b,aod}.mat | MA with steered AN on the 100 drops and values of Figs. 5, 7, 8; robustness sweep versus the AoD error of Eve (0-0.5 rad) | paired comparison with the stored curves; result files of main.tex untouched |
| I688 | manuscript/ma_secrecy_matlab/sv_single_stage.m, sv_merge_ub.m; results/sv_ub_*.mat | single-stage design per CI (instantaneous LU CSI, statistical Eve CSI; isotropic and steered AN; better per drop) under a spatially consistent sinc(2d/lambda) NLoS field; 50 drops (Fig. 5) / 30 drops (others), 100 CIs; Fig. 8 parts rerun after a container restart and merged | performance upper bound (feasibility analysis in the document) |
| I687-I689 | manuscript/ma_secrecy_matlab/sv_plot.m, sv_numbers.m; results/sv_fig*.png, sv_numbers.txt, sv_table_*.tex | figures (bound as black solid line without markers, ESSR figures only) and all numbers/tables of the document recomputed from the result files | traceability (rule 3 applied to the document) |
| I687-I689 | manuscript/sim_verification.tex, sim_verification.pdf | standalone IEEEtran document (7 pages): scheme definitions, feasibility analysis, Figs. S1-S4, Tables SI-SIII, results and decision options; clean build (0 errors, 0 undefined references, 0 overfull boxes) | author: decide which schemes/experiments to retain |
| — | manuscript/ma_secrecy_matlab/readme.tex, readme.pdf | verification scripts listed | code/document sync |
| I687, I688 | manuscript/sim_verification.tex:93, :102 | (a) Sec. IV: the isotropic-only bound is the consistent reference when the steered AN is retained neither as the design nor as a benchmark (was wrongly tied to Option 2, which keeps the MA with steered AN as a benchmark); (b) Sec. IV: "higher ESSR in all but the weak-LoS and large-error settings" now also excludes $N-M=1$, where the designs coincide (Table SI) | internal consistency; no absolute claim beyond the data |

## Round rev-26 — author-supplied manuscript (wording and Fig. 2 revised by the author; simulation content unchanged)

| ID | File:line | What | Why |
|---|---|---|---|
| — | manuscript/main.tex | replaced by the uploaded author version (180 insertions, 193 deletions vs. rev-24); compiles here with 0 errors, 0 undefined references, 0 overfull boxes, 14 pages | author request |
| — | manuscript/main_preview.pdf (tracked), main.pdf (ignored) | replaced by the uploaded PDF (14 pages); its text matches a local build of the new main.tex | author request |

## Round rev-27 — MA with steered AN adopted as the proposed design (author decision); marks: \revc{} (magenta), hidden by default

| ID | File:line | What | Why |
|---|---|---|---|
| I687 | manuscript/main.tex:56-60, notation.tex:48 | macros \revc/\revcon for this round (toggle \revisionmarktrue); notation macro \ue for the steered AN direction; sim_verification.tex uses \providecommand{\ue} | one place for notation; marks hidden in the submission layout |
| I687 | main.tex:299-318 (III-A) | title "ZF Beamforming and Steered Null-Space AN"; deleted "which requires only the instantaneous CSI of the LUs" and "Although the statistical CSI of Eve is available, the AN is not steered toward Eve, since the isotropic AN requires no CSI of Eve and also degrades eavesdroppers unknown to the BS"; new AN: Sigma = q u_e u_e^H with u_e = P^perp gbar/norm(P^perp gbar) (new eq. (14)); exact statement that it maximizes the LoS AN power at Eve among null-space AN with the same power; u_e updated per CI; (16) and (17b) with q |g^H u_e|^2 and sum p_m + q <= P_tot | author decision; remove all claims that the AN does not rely on Eve's CSI |
| I692 | main.tex:313-324, 420-429, 459-471 | q is the total AN power: tr(Sigma) = q, (P2) power constraint, high-SNR split q = (1-alpha)P_tot, Xi_m = xi_m/(M psi), q in [0, P_tot), (40) over [0, P_tot], "AN power per dimension" deleted | steered AN has one dimension; psi = kappa_e d + 1 mirrors xi_m = kappa_e c_m + 1; App. B gradient unchanged |
| I693 | main.tex:354-367, 394 (III-C) | projections onto w_m and u_e; Y = abs(g^H u_e)^2 with Ybar = gbar^H P^perp gbar; both noncentral chi-square with 2 degrees of freedom; (24) E{Y|H} = beta_e~(kappa_e Ybar + 1); (25) and psi = kappa_e d + 1; new exact concentration sentence (conditional variance beta_e~^2(2 kappa_e Ybar + 1)) | derivation depends on the AN structure (outside the listed sections, required for consistency) |
| I687 | main.tex:412 (III-D 1)) | steered AN multiplies the position-dependent term of psi by N - M (isotropic AN: kappa_e d/(N-M) + 1, cited [Zhou2010]); for kappa_e = 0 both AN designs give the same psi | mechanism of the new design |
| I687 | main.tex:420-429 (III-D 3)) | q = (1-alpha)P_tot, Xi_m = xi_m/(M psi); steered AN further decreases Xi_m | consequence of the steered AN |
| I687 | main.tex:458-471 (IV-A) | q range [0, P_tot), q search over [0, P_tot] | total AN power |
| I690, I696 | main.tex:600-607 (V-A) | benchmark list: MA with isotropic AN (new, former proposed design), rate-oriented MA and FPA now with the steered AN; FPA with steered AN, FPA with isotropic AN, MA/FPA with equal power, MA/FPA without AN removed from the list; one sentence on the one-component structure | author decision; clean ablation |
| I691 | main.tex (V-C) | former Fig. 6 (two panels) and its two paragraphs deleted; one paragraph with the equal-power numbers (p_m = q = P_tot/(M+1): 0.26-0.31 bps/Hz for the proposed design, up to 0.83 for the FPA, MA with equal power above the FPA) | 6(b) uninformative (author); 6(a) with the steered AN visually uninformative |
| I694 | main.tex:621 (V-B) | Fig. 4 paragraph: close match for Fig. 4(a) and kappa >= 10 dB; underestimation for weak LoS (0.69 bps/Hz at -5 dB); approximate ESSR lower except at -5 dB | new accuracy results |
| I687 | main.tex:615, 634-656 (V-C, V-D) | Fig. 5 caption q/P_tot; all figure paragraphs rewritten from the rev-27 results (Fig. 5(a), 5(b), 6(a), 6(b), 7(a), 7(b)); every number checked by verify_numbers.m (Part 2) | rule 3 |
| I687, I689 | main.tex:661 (Conclusion) | steered AN in the summary sentence; N - M amplification; "unless the LoS component of Eve is weak"; AN fraction below the benchmark schemes; future work adds imperfect statistical CSI of Eve | consistency with Sec. V |
| — | ma_secrecy_matlab: evaluate_schemes.m, power_opt.m ('eq1'), ao_optimize.m, scheme_style.m, main_schemes.m, pa_schemes.m, accuracy_point.m, fig4_convergence.m, fig5_snr.m, plot_fig3/5/6/7/8.m, run_all.m, replot_all.m, verify_numbers.m (rewritten), readme.tex/pdf | new schemes 'MA_rate_ean', 'MA_eq_ean', 'FPA_eq_ean'; proposed = 'MA_ean'; Fig. 4 legend (20)/(30); axis ranges; all results regenerated (100 drops, same seeds); runs split into parallel parts for runtime (identical seeds and results) | code/document sync |
| — | ma_secrecy_matlab/results: fig3_accuracy, fig4_convergence, fig5_snr, fig7_region, extra_num_antennas(_N*), extra_num_users(_M*), fig8_rician_b (.mat/.png); fig6_essr_power_eq.png (supplementary) | regenerated | all figures from the current code |

## Round rev-28 — abstract and introduction wording for the steered AN (author approval of I695); marks: \revc{}

| ID | File:line | What | Why |
|---|---|---|---|
| I695 | manuscript/main.tex:79 (abstract) | "ZF beamforming and null-space AN steered toward the line-of-sight (LoS) component of Eve are adapted to ..."; "validate the derived approximation for a non-negligible LoS component of Eve" | consistency with Secs. III and V-B (Fig. 4(b)) |
| I695 | manuscript/main.tex:95-99 (contributions) | BS adapts ZF beamforming and steered null-space AN; contribution 1: steered AN multiplies the position-dependent part of the AN power at Eve by the null-space dimension; contribution 3: accuracy qualified for a non-negligible LoS component of Eve | same |

## Round rev-29a — revision plan for the macro checklist (author request); no manuscript, figure or code changes

| ID | File:line | What | Why |
|---|---|---|---|
| I697-I706 | review/rev29_plan.txt | Chinese revision plan for checklist items II.1-II.9 plus four related findings; decisions D1-D7 | author asked for a plan before any revision |
| I704 | review/experiments/rev29_pilot_pa.m, rev29_pilot_pa.txt | pilot (6 drops, 500 realizations; plan only, not quoted in main.tex): ESSR versus the AN power fraction for MA_ean and FPA_ean at 10/20/30 dB | evidence for the recommended power-allocation figure |

## Round rev-29 — macro checklist of the author (plan review/rev29_plan.txt, approved with A2 for Fig. 4); marks: \rev{} (red); all earlier marks removed

| ID | File:line | What | Why |
|---|---|---|---|
| — | manuscript/main.tex:40-55 (preamble), whole body | removed all marks of rev-25 to rev-28 (209 wrappers \rev/\revb/\revc, 13 switches \revon/\revcon); only \rev/\revon (red) remain for rev-29; clean build checked word for word against the rev-28 PDF before any edit (identical) | author: clear historical highlights, mark this round only |
| I697 | main.tex:83 (footnote), 299, 361, 371, 402 (x2), 404, 410, 419, 446, 456, 515 (x2), 587, 593, 611, 615, 626, 628, 646, 655 | i.e./e.g. 23 -> 2: rewritten with "by setting", "the inverse Omega(t) of its mean", "in which ... accounts for", "Compared with this isotropic AN ... thus", "(kappa_e = 0)", "As a result,", "where ...", "which includes the case of", "denoted by", "which acts as the water level", "which amounts to", "with", covariance-matrix sentence, "and the error reaches", "which results in a small d(t)", two sentences for the AN fractions, "and its gain over the FPA remains", "can halve"; kept: "i.e., v(t) = 0" (III-D) and "i.e., if dfm/dpm <= nu at pm = 0" (IV-A), both exact restatements of a condition | II-1; meaning unchanged |
| I697 | main.tex:79, 94, 186, 310, 348 (x3), 354, 435, 519, 590, 646 | "respectively" 23 -> 10 (kept in the Notation paragraph and symbol definitions); rewritten by direct pairing | II-1 accompanying suggestion |
| I698 | main.tex:319, 371, 384, 408, 430, 435, 481, Alg. 1 lines 2 and 14, 556, 586-590, 604, 615, 620-660, 670 | cross-references 31 -> 8 and "(see ...)" 11 -> 0: "in closed form next", "by the matrix inversion lemma" (instead of a forward reference to (52)), forward pointers to Sec. V-B and Fig. 7(a) deleted, "(Section III-B)" deleted, "by Proposition 1", "as follows", empirical clause "(see Fig. 3)" in IV-B deleted, Algorithm 1 cites (39) and (40), "The power allocation requires", benchmark list without "as in Section IV-A" (one closing sentence instead), Sec. V mechanisms named instead of "(see Section III-D)", App. A "(see Section III-C)" deleted | II-2 and item 10 |
| I699 | main.tex:507-511, 519 | gradient (48) and its chain-rule sentence moved directly after the bound (47); dF/dy_n: "obtained in the same way and is omitted for brevity"; old paragraph "Gradient of F(t_n)" at the end of IV-B deleted; App. B unchanged; (48)-(50) renumbered | II-3 |
| I700 | main.tex:556 | displayed complexity (52) replaced by an inline per-AO-iteration complexity times I_AO; App. B equations now (52)-(61) | II-4 |
| I701-I703 | main.tex:559-660 (Sec. V) | Fig. 3 caption "Convergence behavior of Algorithm 1." (UPA, 3x4 for N = 12, "MM only" in the V-B text); Fig. 4 kept grouped by sweep (A2) with subcaptions (a) Transmit SNR, (b) Rician factor and caption "Ergodic sum rates of the LUs and Eve versus the transmit SNR and the Rician factor." (10^4 realizations to the text); Fig. 5 subcaptions (a) ESSR, (b) AN power fraction, caption "ESSR and AN power fraction versus the transmit SNR."; former Figs. 6(a)(b), 7(a)(b) split into single-column Figs. 7-10 with captions "ESSR versus the side length of the movable region / the number of antennas / the number of LUs / the Rician factor of Eve."; subsection V-C renamed "Secrecy Performance and Power Allocation"; Sec. V intro mentions the power allocation | II-5, II-6, II-7 |
| I704 | main.tex:611 (new Fig. 6), 626-628 (V-C) | new Fig. 6 "ESSR versus the AN power fraction." at 20 dB and its paragraph (no AN, optimized fractions 0.17 vs 0.35, 0.60 bps/Hz loss, flat region), equal-power paragraph tied to Fig. 6 ("at low SNR, where its optimized AN power fraction is close to zero") | II-8 option A; numbers checked by verify_numbers.m |
| I705, I706 | main.tex:626 (V-C); ma_secrecy_matlab/functions/plot_fig3.m, plot_fig5.m | Fig. 4 legends "LUs/Eve: simulation / approximation (20)/(30)"; Fig. 5(b): x markers at 20, 25, 30 dB for all schemes with legend entry; text: limits predict all saturation levels, excess at 30 dB <= 0.014 | II-9 |
| I704 | ma_secrecy_matlab: fig6_an_fraction.m, fig6_an_fraction_merge.m, functions/plot_an_fraction.m (new); run_all.m, replot_all.m, fig5_snr.m, plot_fig7.m, plot_fig8.m (comments), verify_numbers.m (Fig. 6 table and 20 new checks, Fig. 5(b) limits of all schemes) | new experiment: 100 drops, the designs of fig5_snr at 20 dB (optimized points equal to Fig. 5(a), difference 0), fixed positions, secrecy water-filling for each q/P_tot in 0:0.025:0.8, Monte Carlo with 10^3 realizations | rule 3 |
| — | ma_secrecy_matlab/results: fig6_an_fraction.mat/.png (new), fig3a/b_accuracy (legend), fig5b_an_fraction (x markers) | regenerated; replot_all reproduces all other PNGs byte for byte | — |
| — | ma_secrecy_matlab/readme.tex/.pdf | figure numbering (Figs. 3-10), new script, equation table ((48)-(51), App. B (55)-(61), complexity unnumbered), Fig. 4/5(b)/6 notes | documentation |
| — | review/rev29_marked.pdf, manuscript/main_preview.pdf | marked (red) and clean builds, 14 pages, 0 errors, 0 undefined references, 0 overfull boxes | delivery |

## Round rev-30a — global revision plan for the annotated rev-29 PDF (124 annotations) and reference [24]; no manuscript, figure or code changes

| ID | File:line | What | Why |
|---|---|---|---|
| I707-I714 | review/rev30_plan.txt | Chinese plan by section: annotation verdicts (adopt/modify/reject with reasons), proactive audit of Secs. II-IV and App. A (defensive writing), [24]-based positioning and figure style (vector colors extracted from its PDF), decisions D1-D8 | author asked for a plan before implementation |

## Round rev-30 — implementation of the approved global plan (review/rev30_plan.txt, decisions D1-D8); marks: \rev{} (red); all rev-25 to rev-29 marks removed

Deletions are not shown in the marked PDF (review/rev30_marked.pdf) and are listed here. Equation numbers below are those of rev-30 unless stated otherwise.

| ID | File:line | What | Why |
|---|---|---|---|
| I707 | manuscript/main.tex:69 | Abstract: "adapted to" -> "updated based on"; ", which captures" split into a sentence ("This approximation captures ... and shows that"); "even for a single LU", "with guaranteed convergence", "to avoid poor local maxima" deleted; AO described as two steps (powers by secrecy water-filling and AN power by a 1-D search; each position by a grid search followed by MM); last sentence "outperforms the benchmark schemes unless the LoS component of Eve is weak" | author annotations; defensive phrases (S1); ambiguous "which"; claim aligned with Fig. 9 |
| I707 | main.tex:80 | P1: "Owing to the spatial degrees of freedom offered by multiple antennas, secure beamforming [4] can steer ... and AN [5], [6] can further degrade the reception at Eve"; "and" (not "or") kept | annotation; two full clauses; both conditions are needed for poor separability |
| I707 | main.tex:82 | New P2 on MAs: concept [7], [8]; MIMO capacity [9]; "reduce the transmit power of multiuser uplink communications [10]" (plan said "sum rate"; [10] minimizes the total uplink transmit power, checked in its abstract); full array gain with null steering [11]; transition to MA-enabled PLS [12]-[17]; "without additional RF chains" deleted (RF now defined in Sec. II-A, main.tex:189) | annotation (split paragraph); citation accuracy (I715) |
| I707 | main.tex:84 | P3 grouped by the CSI of Eve: perfect CSI [12], no instantaneous Eve CSI [13], AN with perfect CSI [14] or without Eve CSI [15] ([15] uses the residual power for AN, so "AN covariance optimized" was not used), statistical Eve CSI [16] ("characterized and maximized"), sensing-based robust design [17]; "these works"; "In addition"; "most MA-enabled PLS designs assume that this delay is negligible or tolerable [21]" | annotations; wording checked against the abstracts of [13]-[17] and Sec. 2.2.2 of [21] |
| I707 | main.tex:86 | P4: approximations of [18], [19] attached to these works in a where-clause; "do not consider the presence of an eavesdropper, whose channel correlations with the users also affect the secrecy performance [2]"; single-user argument, "(FASs)" and repeated [18], [19] deleted; [24] reconceived in one sentence ("the two-timescale design in [24] selects the antenna ports from a finite set to maximize the ESSR of confidential broadcasting, where the message of each user is wiretapped by the other users rather than by an external eavesdropper, and no AN is employed"); gap sentence names an external Eve, continuous positions and the statistical CSI of the LUs and Eve | author request 2.3 (more succinct and idiomatic [24] text); the three differences (external Eve, AN, continuous positions) are visible in two sentences |
| I707 | main.tex:88-94 | P5 split into model and problem sentences; contributions without citations: (1) wiretap-rate approximation, conversion of the stochastic problem into a deterministic one, two secrecy mechanisms; (2) AO, MM iterations as projections onto convex polygons, rank-one evaluation without matrix inversions, complexity independent of the number of channel realizations; (3) accuracy for strong LoS components, gain over benchmarks that differ in one component unless the LoS of Eve is weak, 6 MAs outperform the 12-antenna FPA | author request 2.4 (substantive, not redundant with the abstract; deleted items such as asymptotic exactness, isotropic-AN factor and high-SNR AN fraction not reintroduced); "half as many antennas" holds for N = 4, 6 but not N = 8 vs 16 (I715) |
| I707 | main.tex:97 | Notation shortened: scalars sentence, j, O/o, gradient (defined at its first use in Sec. IV-B), "w.r.t." and |.| removed; |G| defined where used (main.tex:575 area) | annotation (over-rigorous notation) |
| I708 | main.tex:189, 205, 213, 284 | RF defined at first use; Eve-CSI sentence ends at "transmits no pilots" with footnote 2 starting "The statistical CSI of Eve can be obtained ..."; independence of the symbols and the AN merged into the where-clause of (4); protocol sentence "Since the MAs are moved once per frame ... CSI outdated by the movement delay" deleted; post-(P1) constraint restatement reduced to the definition of D_min | defensive/redundant with the Introduction (S1) |
| I708 | main.tex:306, 322 | III-A: "Since ||u_e|| = 1, ... tr(Sigma) = q" deleted; steered-AN optimality in one sentence; lower-bound remark on (P2) deleted, transition "Since the ergodic rates in (17a) have no closed-form expressions, we approximate ..." | obvious statements removed (S1) |
| I708 | main.tex:339 | III-B: "Hence, the error of (20) for each LU approaches log2(N/(N-M)) in the high-SNR regime, independently of t" (source of 2.03 bps/Hz in Sec. V-B); "Moreover" removed | annotation on the abrupt 2.03 |
| I708 | main.tex:357, 374 | III-C: concentration argument in one sentence; eigenvalue remark merged ("so that its eigenvalues lie in [0, 1] like those of the exact mean") | compression |
| I708 | main.tex:389 | Proposition 1: "For any t, c_m(t) and d(t) lie in [0, N]" deleted (D6); proof reference "See the Appendix" | unused range claim |
| I709 | main.tex:400-428 | III-D: 1) decorrelation unchanged; new 2) "Role of the steered AN" with the 1/(N-M) intuition (isotropic AN puts only q/(N-M) along u_e) and the kappa_e = 0 case; old 2) "Single LU" with (33) and rho_1 deleted (D1); 3) defines the AN power fraction 1 - alpha = q/P_tot, "which includes the case of M = 1" deleted, "reduces the AN power fraction"; "w.r.t." -> "with respect to" (also main.tex:284, 431, 450) | D1; annotation on the undefined AN power fraction; reasons for Sec. V-D |
| I708 | main.tex:429 | III-E: (P3) justification in one sentence ("because its objective function is in closed form ... and its accuracy is supported by Proposition 1") | defensive paragraph compressed |
| I710 | main.tex:461 | IV-A: the grid search over q merged into the sentence after (39) ("which is performed over a grid of Q points in [0, P_tot], since F*(q) may be multimodal") | annotation (reason kept, one clause) |
| I710 | main.tex:482-511 | IV-B: "Efficient evaluation" block after the strategy and before Stage 1 (D2): rank-one structure (42)-(44), gradient definition, chain rule (45) and the former Appendix B derivatives (46)-(52), "The derivative dF/dy_n is obtained in the same way and is omitted for brevity"; Appendix B deleted; (54) now ends with a period | D2; no forward reference to the gradient |
| I710 | main.tex:519, 523, 540, 556 | Stage 1: "where the current position is included so that the objective value does not decrease"; grid spacing "such as lambda/10 in Section V, so that each period of these phases is sampled at several points"; backtracking reason shortened; Algorithm 1 line 8 "Update t_n^(k+1) by (56) with backtracking." | annotations (purpose of the current position, reason of the spacing, line break) |
| I710 | main.tex:566-577 | IV-C: "is run from several feasible initial positions in practice"; convergence chain merged into two sentences; complexity in the concise overall form O(I_AO N(|G|(M^2+N) + I_MM I_delta N^3)) with the power allocation O(Q I_b M) "negligible in comparison" (|G| = 1681 for A = 4 lambda, lambda/10); [33] described as "the two-timescale design in [33], which relies on channel samples" | annotation (simplest form of the complexity; "stochastic") |
| I711 | main.tex:578-615 | Sec. V intro ("compare the proposed design with the benchmark schemes for different transmit SNRs and system parameters"); V-A: Q = 41, I_b = 60 and the initialization sentence deleted; "All designs are obtained from (P3) based on the statistical CSI, whereas their ESSRs are evaluated by estimating the ergodic rates in (9) with the exact SINRs in (15) and (16) ..."; benchmark lead-in "To isolate the gains of the AN steering, the secrecy-oriented antenna positions, and the antenna movement ... each of which differs from it in one component"; AN and power allocation stated in each item (rate-oriented MA: equal power p_m = P_tot/M as in [19], then steered AN and the power allocation of Sec. IV-A; FPA: 2 x (N/2) uniform planar array with steered AN and the power allocation of Sec. IV-A); separate closing paragraph deleted; UPA acronym dropped (used once) | annotations; fairness stated where the scheme is defined |
| I711 | main.tex:620, 622 | V-B: Fig. 3 settings sentence deleted ("For all considered settings"); Fig. 4 paragraph rewritten (kappa = kappa_m = kappa_e defined; "Monte Carlo"; "As kappa decreases, the AN power received by Eve is increasingly dominated by its fluctuating NLoS part, and (30) underestimates the ergodic wiretap rate by up to 0.69 bps/Hz"; 2.03 bps/Hz explained in the sentence; "except for the weakest LoS component"; constant-gap remark deleted) | annotations |
| I711 | main.tex:633-653 | V-C: Fig. 5(a) "Fig. X shows ... versus ..."; gains 0.02 and 1.40 bps/Hz deleted (trend kept); "the same steered AN" deleted; mechanism via c_m(t) in (27) and d(t) in (29); new evidence sentence (D5, table_mechanisms.mat rerun with psi_dir for all steered schemes): average |hbar_1^H gbar|/N at 20 dB reduced from 0.98 (FPA) and 0.83 (rate-oriented MA) to 0.53 (proposed); FPA explanation as a projection onto the null space; high-SNR gains tied to the constant terms of (33). Fig. 5(b): trend and ordering only (0.17/0.28/0.36 and the 0.014 excess deleted), approach to the high-SNR approximation from (34). Fig. 6: "for P_tot/sigma^2 = 20 dB", positions fixed and powers optimized for each q, link to the 20 dB points of Fig. 5(b), rate-oriented MA "performs similarly to the FPA" (two sentences), 0.60 and 0.24 bps/Hz deleted, "to achieve a higher ESSR"; equal-power paragraph deleted | annotations; numbers not visible in the figures removed (S3); every remaining number recomputed by verify_numbers.m |
| I709, I711 | main.tex:655-668 | V-D: Fig. 7 "It can be seen that ..., whereas ...", AN fractions 0.31/0.11 and gains 1.85/0.93 deleted, reason via the smaller Xi_m(t) and the AN power fraction 1 - alpha* in (34), the decrease stated for A >= 2 lambda (the gain rises from 1.79 at 1.5 lambda to 1.85 at 2 lambda); figure on M (old Fig. 9) and its paragraph deleted (D1), kappa_e figure becomes Fig. 9; Fig. 8 "As expected", 1/(N-M) explanation, N = 6 MAs vs N = 12 FPA "halves the number of antennas and RF chains required by the FPA", N = 8 vs isotropic N = 12 comparison deleted; Fig. 9 "It follows from (30) that", two-reasons structure with the convexity of the wiretap rate in the AN power and Jensen's inequality, link to Fig. 4(b), "outperforms all benchmark schemes for kappa_e >= -5 dB" | annotations; D1 |
| I712 | main.tex:590-596, 626-631 | Captions and subcaptions: Fig. 4 "Accuracy of the approximations in (20) and (30)." with "(a)/(b) Ergodic sum rates of the LUs and Eve versus the transmit SNR / the Rician factor"; Fig. 5 "Secrecy performance and AN power allocation versus the transmit SNR." with "(a) ESSR versus the transmit SNR", "(b) Optimized AN power fraction versus the transmit SNR" | annotations #78-#81 |
| I713 | main.tex:669 | Conclusion in five sentences (problem, insight, method, findings, outlook); "can achieve a higher ESSR than the FPA with twice as many antennas"; future work "multiple multi-antenna eavesdroppers or imperfect statistical CSI of Eve" | annotations; "can" because the N = 8 vs 16 case does not hold (I715) |
| I714 | main.tex:674 | Single appendix (\appendix[Proof of Proposition 1]): range part and its equations deleted; "1) Rayleigh fading" and "2) Strong LoS components", each step stated once; (58) is the only display | annotation; D6 |
| I712 | ma_secrecy_matlab/functions/fig_palette.m, scheme_style.m, fig_style.m | [24] palette and pairs (D4): proposed red #ED1C24 solid 1.3 pt hollow triangle; MA with isotropic AN magenta #B94D9D dash-dot hollow square; rate-oriented MA navy #2151A3 dashed hollow inverted triangle; FPA near-black #231F20 dotted hollow circle; grid #E1E2E3; axes and legend border #4C4D4E; markers 5.5 pt | author item 7 |
| I712 | functions/plot_fig3.m, plot_fig4.m, plot_fig5.m, plot_an_fraction.m, plot_fig7.m, plot_fig8.m | Fig. 4 legend "Monte Carlo" with navy/red hollow markers; Fig. 3 SNR labels inside the axes (I716); Fig. 5(b) proposed-only red 0.8 pt dotted line at 1 - alpha* (30 dB design) over the full SNR axis, legend "Proposed: high-SNR approx. (34)" (eq:alphastar is (34) after the deletion of the single-LU equation; the plan wrote (35)), y-axis 0-0.7; Fig. 6 stars filled in the scheme color with a 0.5 pt black edge (8 pt); y-label "Ergodic secrecy sum rate (bps/Hz)" in all ESSR figures (D7) | D3, D7, D8 (Figs. 5(b) and 6 kept separate) |
| I711 | ma_secrecy_matlab/table_mechanisms.m | psi_dir for all steered schemes ('MA_ean', 'MA_rate_ean', 'FPA_ean'); rerun (100 drops, 8.8 min): rho1 = 0.526/0.523/0.833/0.978, Xi = 0.089/0.385/0.413/0.747 (proposed/isotropic/rate-oriented/FPA); ESSRs identical to fig5_snr.mat | D5 |
| - | ma_secrecy_matlab/verify_numbers.m | Checks of deleted numbers removed; new checks: AN-fraction ordering for SNR >= 10 dB, approach to the high-SNR approximation, rho1 values, Xi ordering, table_mechanisms vs Fig. 5, isotropic-AN fraction decreasing in A, N = 4 vs 8 (> 0) and N = 8 vs 16 (< 0); all checks pass | hard rule 3 |
| - | ma_secrecy_matlab/replot_all.m, readme.tex/.pdf, functions/geo_quantities.m, grad_F_n.m, position_sweep.m, check_implementation.m | replot_all draws Fig. 9 only (figure on M under SUPPLEMENTARY); readme: figure map, equation table (rev-30 numbers), palette and scheme styles, table_mechanisms, per-figure notes; stale equation/appendix references in code comments updated | consistency |
| - | manuscript/main_preview.pdf, review/rev30_marked.pdf | clean build and red-marked build (\revisionmarktrue): 13 pages (14 before), 0 errors, 0 undefined references, 0 overfull boxes | deliverables |
| - | second polish (main.tex:84, 409-429, 494-569, 633, 655) | after an independent read of the compiled PDF: no "These designs" without antecedent, varied openers (Because/As instead of repeated Since), "the definitions ... give" instead of a second "By", one-sentence convergence chain, "Accordingly, the average normalized LoS correlation ... is reduced from ... to ..."; "Moreover" 2, i.e. 2, e.g. 0, banned words 0 | author request (reviewer pass and second polish) |

## Round rev-31 — independent full review and refinement (author request, Dec. 2026); marks: \rev{} (red); all rev-30 marks removed

Deletions and typesetting-only changes are not shown in the marked PDF (review/rev31_marked.pdf) and are listed here. Equation and figure numbers are unchanged from rev-30; no number, equation content, assumption or claim was changed, and no reference was added.

| ID | File:line | What | Why |
|---|---|---|---|
| - | manuscript/main.tex:40-46 | 98 rev-30 \rev{} wrappers removed (marked rev-30 version: review/rev30_marked.pdf, commit 24d96f9); preamble comment updated for rev-31 | author convention: mark only this round |
| I717 | main.tex:88 | "investigate the two-timescale secure transmission of" -> "investigate two-timescale secure transmission for" | article and preposition |
| I718 | main.tex:97 | Notation: "The i-th entry of a vector and the (i,k)-th entry of a matrix are denoted by [.]_i and [.]_{i,k}, respectively, and (.)^{1/2} denotes the entrywise square root of a nonnegative diagonal matrix" (bold x and X deleted) | x is the transmit signal in (4) |
| I718 | main.tex:203 | "collect its LoS and NLoS components" -> "collect the normalized LoS channel vectors and the NLoS components of the LUs" | antecedent of "its"; H-bar holds the normalized LoS vectors |
| I717 | main.tex:273, 275 | "estimates H(t) and adapts ... to it" -> "estimates H(t), based on which the beamforming vectors and the AN covariance matrix are updated"; "Accordingly, the ESSR maximization problem is formulated as" -> "The ESSR maximization problem is then formulated as" | same type as I707 (abstract); "Accordingly" did not mark a consequence |
| I720 | main.tex:278-281, 284 | (P1): "Sigma(.) >= 0" moved from (11b) to a second row under the max (\substack); (11d) "for all n, i in N, n != i" -> "for all n != i" (both marked in red); "the constraints in (11b) hold" -> "the power constraint in (11b) holds" | tags of (11b) and (11d) were set on separate lines; index set already given by (11c); number agreement after the move |
| I717 | main.tex:313 | ", which is made explicit by writing R_m(t,p_m) ..." -> ", and are thus denoted by R_m(t,p_m) ..." | sentential which |
| I717 | main.tex:334 | "Following [18], [19]" -> "As in [18], [19]"; ", which gives" -> "to obtain" | sentential which; loose line (underfull hbox) removed |
| I718 | main.tex:339 | "high-SNR regime" -> "high signal-to-noise ratio (SNR) regime" | SNR used before its definition |
| I718 | main.tex:347 | "[(H^H(t)H(t))^{-1}]_{m,m}" -> "the m-th diagonal entry of (H^H(t)H(t))^{-1}" | nested brackets in running text |
| I717 | main.tex:357, 364, 368 | ", which is accurate" -> ", and this approximation is accurate"; ", which gives" -> "and obtain"; "the numerator and the denominator in (26) can be evaluated in closed form, which leads to" -> "evaluating the numerator and the denominator in (26) in closed form yields" | sentential which |
| I717 | main.tex:374 | "so that its eigenvalues lie in [0, 1]" -> "so that the eigenvalues of this approximation lie in [0, 1]" | ambiguous "its" |
| I718 | main.tex:378 | arguments (t) dropped in "Y-bar = g-bar^H P g-bar", "||g-bar||^2 = N" and "g-bar^H Pi g-bar = v^H Omega v" | convention of Sec. III-A ("the dependence on t is omitted") |
| I717 | main.tex:405, 418 | ", which enhances" -> "and thus enhances"; ", which reduces the AN power fraction" -> ", thereby reducing the AN power fraction" | sentential which |
| I718 | main.tex:445 | "the m-th term of its objective, denoted by f_m(t,p_m,q)," -> "the m-th term of its objective, f_m(t,p_m,q)," | f_m already defined |
| I717 | main.tex:472 | "we optimize t_n ..., which leads to the subproblem" -> "we update t_n ... by solving the subproblem" | sentential which |
| I717 | main.tex:480, 494 | "Both stages rely on the following efficient evaluation of F(t_n), and Stage 2 also uses its gradient"; ", which is required in Stage 2," deleted from the gradient sentence | the purpose is stated once, before the derivation |
| I717 | main.tex:489 | "collect the terms of the other MAs and do not depend on t_n" -> "collect the terms that do not depend on t_n" | ungrammatical |
| - | main.tex:516 | extra blank line before "Stage 1 (grid search)" removed | source tidiness (no output change) |
| I719 | main.tex:518 | "Using (44)" -> "Using (42)-(44)" | the evaluation uses all three |
| I717 | main.tex:529 | "is a global lower bound on it [18], which yields the linear constraints" -> "... [18]. Replacing ||t_n - t_i||^2 by this lower bound yields the linear constraints" | sentential which; the step is stated |
| I719, I717 | main.tex:537 | "shows that (56) is the Euclidean projection" -> "shows that t_n^(k+1) in (56) is the Euclidean projection"; ", which amounts to" -> ", so that each MM iteration amounts to" | a point is a projection; sentential which |
| I719 | main.tex:600 | "the exact SINRs in (15) and (16)" -> "the exact SINRs in (6) and (8)" | (16) assumes the steered AN, so the benchmark with isotropic AN is evaluated by (8); the general pair (6) and (8) covers all schemes |
| I717 | main.tex:602, 605, 606 | "the following benchmark schemes" -> "three benchmark schemes"; rate-oriented MA: "the resulting positions are combined with the steered AN and the power allocation of Section IV-A"; FPA: "which is combined with the steered AN and the power allocation of Section IV-A" | count stated; parallel items |
| I717 | main.tex:641 | "In the moderate-to-high SNR regime" -> "For transmit SNRs of at least 10 dB" | traceable to verify_numbers (V-C ordering row) |
| I717 | main.tex:654, 663 | ". This is because a larger region" -> ", because a larger region"; "This is because the isotropic AN" -> "The reason is that the isotropic AN" | bare "This" (supervisor rule) |
| I717 | main.tex:670, 677, 681 | Conclusion ", which showed" -> "and showed"; Appendix ", which yields" -> ", so that" and ", which yields" -> ", and thus" | sentential which |
| I721 | main.tex:738-746 | bibliography reordered to first-citation order: [25] Zhu 2014, [26] Gopala 2008, [27] Zhang 2014, [28] Horn 2013, [29] Liang 2008 (entries unchanged) | IEEE numbering by first citation |
| I722 | main.tex:23-24; figure/src/fig1_system.tex, fig2_protocol.tex; figure/fig1_system.*, fig2_protocol.* | fblue #2E6DB4 -> #2151A3 and fred #B03A2E -> #ED1C24; standalone PDF/EPS/SVG regenerated (python3 figure/src/make_figures.py) | same navy/red as the simulation figures ([24] palette, rev-30 D4) |
| - | ma_secrecy_matlab/readme.tex/.pdf | palette row: Figs. 1 and 2 use the same navy/red since rev-31 | consistency |
| - | manuscript/main_preview.pdf, review/rev31_marked.pdf | clean and red-marked builds (\revisionmarktrue): 13 pages, 0 errors, 0 undefined references, 0 overfull boxes, 0 underfull hboxes; 2 underfull vboxes from column balancing on pages 9 and 10 (pre-existing); verify_numbers: all checks pass, no number changed | deliverables, hard rules 3 and 5 |

## Round rev-32a — Fig. 3 redesign analysis (author request); no manuscript, figure or code changes

| ID | File:line | What | Why |
|---|---|---|---|
| I723, I724 | review/rev32_fig3_plan.md | recommended plan with checklist (axes, curves and markers, figure* layout, captions, draft V-B text, code and records), alternatives and decisions D1-D5 | author request (analysis only) |
| I723, I724 | review/rev32_fig3/ | pilot scripts (pilot_grid.m, pilot_q.m, analyze_grid.py; repository functions used read-only), pilot results (20 drops: n8p20, n8p10, n12p20, q_n8p20), mock-up script and true-size mock-up mock_fig3_pair.png ((a) from fig4_convergence.mat, (b) from the pilot, labeled as pilot data) | traceability of the numbers in the plan; pilot numbers are not for the paper |

## Round rev-32b — Fig. 3 reviewer analysis and candidate plots (author questions after D1-D3); no manuscript, figure or code changes

| ID | File:line | What | Why |
|---|---|---|---|
| I725 | review/rev32b_fig3_candidates.md | analysis of (a) symmetry, the dips of the pilot curves (paired statistics over 100 drops), the risk of grid search only, the value of MM only, and the N = 8 / N = 12 idea; recommendation (a) 4 curves + (b) b3; updated specification, caption, draft V-B text; decisions D6-D9 | author request (analysis only) |
| I725 | review/rev32_fig3/ (pilot_mm.m, cand_plots.m, diagnose_e2.py, make_sheets.sh, e1_*.mat, e2_*.mat, cand_table.txt, sheet_*.png) | 100-drop scratch runs with the repository functions used read-only (MM only, N = 12, 50 iterations; grid sweep 4 lambda to lambda/32 for N = 8 and 12 with Algorithm 1, grid search only and MM only); scratch setup checked against the stored fig4_convergence.mat (max difference 1e-14); candidate sheets (a-i/a-ii, b1-b6, recommended pair) | traceability of the numbers in the analysis |
| I723 | review/rev32_fig3_plan.md:1 | note that the 20-drop pilot numbers and the (b) design are superseded by rev32b_fig3_candidates.md | avoid stale numbers |

## Round rev-32c — Fig. 3 redesign implemented as a candidate (D6-D9 approved; MM-only lines in (b) decided); main.tex not changed

| ID | File:line | What | Why |
|---|---|---|---|
| I726 | manuscript/ma_secrecy_matlab/fig4a_mm_only.m (new) | MM-only trajectories for N = 8 and 12 at 20 dB (50 iterations, settings and drops of fig4_convergence.m) -> results/fig4a_mm_only.mat | D6 |
| I726 | manuscript/ma_secrecy_matlab/fig4b_grid.m (new) | grid sweep for Algorithm 1 (spacings 2 lambda to lambda/32, \|G\| = 9 to 16641), MM only, and grid search only (stored, not plotted), 100 drops, one file per N -> results/fig4b_grid_N8.mat, fig4b_grid_N12.mat | D7, D8; data for a possible response letter |
| I726 | manuscript/ma_secrecy_matlab/functions/plot_fig4a.m, plot_fig4b.m, plot_fig4_legend.m (new) | panels in full mode (one-column panels with legends, for figure*) and compact mode (half-column panels, shared legend strip); (b) with MM-only reference lines (dotted, N colors, circles at the geometric midpoints between grid sizes) and gray guides at lambda/2 and lambda/10 | Part I decision; layout preview |
| I726 | manuscript/ma_secrecy_matlab/fig4_redesign_replot.m (new) | draws all panels and writes results/fig4_redesign_numbers.txt (numbers of the draft text) | hard rule 3 (traceability before merging) |
| I726 | manuscript/ma_secrecy_matlab/functions/fig_style.m:35-48 | opt-in preset MA_FIG_PRESET=compact (1.72 x 1.6 in panels, 7-pt text, drawn at 2x for Octave); default output unchanged | compact one-column panels |
| I726 | manuscript/ma_secrecy_matlab/results/ (new files) | fig4a_convergence.png, fig4b_grid.png, fig4a_convergence_sc.png, fig4b_grid_sc.png, fig4ab_legend_sc.png, fig4a_mm_only.mat, fig4b_grid_N8.mat, fig4b_grid_N12.mat, fig4_redesign_numbers.txt; results equal the rev-32b scratch runs exactly; fig4_convergence.png (used by main.tex) unchanged | candidate figures |
| I726 | review/rev32c_fig3_preview.tex/.pdf, review/rev32c_fig3_preview.md, review/rev32_fig3/preview_*.png, trial_build.py, trial_{D,S1,S3}_pages9-10.pdf | IEEEtran preview at print size (S1 compact, S2 scaled, S3 stacked, D figure*), draft V-B text with D9, trial builds of the manuscript (temporary copies, 13 pages each) | author request (preview, no merge) |
| - | manuscript/main.tex | not changed; readme, verify_numbers, run_all/replot_all to be updated at the merge | author request: do not merge yet |

## Round rev-32d — Fig. 3 in layout S2: guides removed, x-axis [10, 10^4], MM-only style comparison; main.tex not changed

| ID | File:line | What | Why |
|---|---|---|---|
| I727 | manuscript/ma_secrecy_matlab/fig4b_grid.m:2-8, 25, 53 | grid set 4 lambda/3 (4 x 4 grid), lambda, lambda/2, lambda/4, lambda/8, lambda/10, lambda/16, lambda/20 (\|G\| = 16 ... 6561); re-run for N = 8 and 12, 100 drops | all points within the x-axis [10, 10^4] requested by the author |
| I727 | manuscript/ma_secrecy_matlab/functions/plot_fig4b.m | lambda/2 and lambda/10 guide lines and labels removed; x-axis [10, 10^4] with a range check; option mmStyle ('dashed' default, 'dotted', 'dotcirc'); option name | author request; style comparison |
| I727 | manuscript/ma_secrecy_matlab/functions/plot_fig4a.m | option mmStyle ('dashed' default, 'dashcirc', 'dotted', 'dotcirc') and name; MM-only curves drawn below Algorithm 1 | style comparison |
| I727 | manuscript/ma_secrecy_matlab/fig4_redesign_replot.m | draws the full-size panels only (layout S2 uses them at half width; compact S1 outputs dropped), MM-only style arguments (default dashed), numbers relative to the coarsest grid | layout S2 |
| I727 | manuscript/ma_secrecy_matlab/fig4_redesign_styles.m (new) | variants A-D of both panels as results/fig4a_style_*.png, fig4b_style_*.png (temporary, removed at the merge) | author request (comparison) |
| I727 | manuscript/ma_secrecy_matlab/results/ | fig4a_convergence.png, fig4b_grid.png redrawn (variant B), fig4b_grid_N8/N12.mat and fig4_redesign_numbers.txt updated; fig4a_convergence_sc.png, fig4b_grid_sc.png, fig4ab_legend_sc.png removed (layout S1 not chosen); fig4_convergence.png unchanged | layout S2 |
| I727 | review/rev32d_fig3_styles_preview.tex/.pdf, review/rev32d_fig3_styles.md, review/rev32_fig3/styles_ABCD_zoom300dpi.png | print-size comparison of variants A-D in layout S2 with the updated draft text; recommendation B; legibility caution for S2 | author request |

## Round rev-32 — final Fig. 3 and its discussion merged into main.tex (author decisions: layout S2, MM-only style B; x-axis and y-axis of Fig. 3(b); polished Sec. V-B text); marks: \rev{} (red); all rev-31 marks removed

Deletions and typesetting-only changes are not shown in the marked PDF (review/rev32_marked.pdf) and are listed here. Equation numbers are unchanged; Fig. 3 keeps its number and label. No reference was added. Every number of the new text is recomputed by verify_numbers.m from results/fig4_redesign_numbers.txt and the .mat files (N = 8 / 12: share of the total increase after the first iteration 0.929 / 0.944; mean stop iteration 9.9 / 9.0; MM-only gap after 20 iterations 0.843 / 0.579; 3 x 3 grid minus MM only 0.139 / 0.056; spread for spacings <= lambda/4 0.018 / 0.009; AO iterations 12.9 / 21.6 (3 x 3 grid) and 9.9 / 9.0 (lambda/10); all 34 yes/no checks of verify_numbers pass).

| ID | File:line | What | Why |
|---|---|---|---|
| - | manuscript/main.tex:41-45 | 41 rev-31 \rev{} wrappers removed (marked rev-31 version: review/rev31_marked.pdf, commit 93aefe7); preamble comment updated for rev-32 | author convention: mark only this round |
| I728 | main.tex:579-585 | Fig. 3: the single panel fig4_convergence (six curves at 10 and 20 dB) is replaced by two subfloats in one column (layout S2, each 0.49\columnwidth): (a) fig4a_convergence, (b) fig4b_grid. Caption "Convergence of Algorithm 1 and impact of the grid resolution in Stage 1 for Ptot/sigma^2 = 20 dB." (was "Convergence behavior of Algorithm 1."); subcaptions "Objective value versus the number of iterations" and "Converged objective value versus the number of grid points" (pattern "Y versus X" of Figs. 4 and 5) | author decisions D1-D3, D6-D12; merge requested |
| I728 | main.tex:619 | Sec. V-B, Fig. 3(a): the rev-31 paragraph is replaced. Deleted text: "For all considered settings, the objective value averaged over the AoD realizations increases monotonically, attains most of its increase within three iterations, and converges within about 15 iterations. This fast convergence results from the grid search in Stage 1. The ``MM only'' curves, obtained by Algorithm 1 without this grid search, increase more slowly and remain lower at both SNRs, because the MM updates stop at a nearby local maximum, whereas the grid search moves each MA directly to the best feasible grid point." New text: 20 dB, N = 8 and 12; more than 90% of the total increase in the first iteration; fewer than 10 iterations with epsilon = 1e-4; MM only converges slowly to a local maximum near the initial positions and remains 0.84 and 0.58 bps/Hz lower after 20 iterations | redesigned panel (a); numbers recomputed |
| I728 | main.tex:621 | Sec. V-B, Fig. 3(b) (new paragraph, D9 included): |G| from 9 (3 x 3 grid) to 10^4 (100 x 100 grid); even the 3 x 3 grid beats MM only; saturation once the spacing decreases to lambda/4 (|G| = 289), because this spacing samples each period of the phases in (31) and (32) at least twice (consistent with Sec. IV-B); variation below 0.02 bps/Hz for finer grids; Stage-1 complexity linear in |G| (complexity analysis of Sec. IV-B); coarser grids reduce this complexity but attain lower objective values, and the coarsest grids also need more AO iterations (about 13 and 22 for the 3 x 3 grid, fewer than 10 for lambda/10; between lambda/2 and lambda/4 the iteration counts are not monotone, hence "the coarsest grids"); a spacing of at most lambda/4 suffices, and lambda/10 (|G| = 1681) is a conservative choice | new panel (b) |
| I728 | manuscript/ma_secrecy_matlab/fig4b_grid.m:2-8, 25, 53-54 | grid set 2 lambda (3 x 3 grid, \|G\| = 9), lambda, lambda/2, lambda/4, lambda/8, lambda/10, lambda/16, 4 lambda/99 (100 x 100 grid, \|G\| = 10^4); re-run for N = 8 and 12 with 100 drops | author request 1: a uniform n x n grid has \|G\| = n^2 points, so \|G\| = 10 does not exist (the nearest sizes are 9 and 16); the curves now start at 9 and end exactly at 10^4 |
| I728 | manuscript/ma_secrecy_matlab/functions/plot_fig4b.m:2-5, 9-11, 23, 52 | x-axis = data range [9, 10^4] with decade ticks 10^1 to 10^4 (was [10, 10^4]); y-axis [19, 24] (was [19, 23]), so that the content (about 19.8 to 22.9 bps/Hz) is centered and the top label 24 matches panel (a); legend kept in the band between the N = 8 curve and the N = 12 MM-only line; header updated | author requests 1-2 |
| I728 | manuscript/ma_secrecy_matlab/functions/plot_fig4a.m:2, 8-10; functions/fig_style.m:35-36 | headers: Fig. 3(a) of main.tex; the compact preset (rev-32c candidate) is not used by main.tex | merge |
| I728 | manuscript/ma_secrecy_matlab/functions/plot_fig4.m, plot_fig4_legend.m, fig4_redesign_styles.m, results/fig4_convergence.png, results/fig4a_style_{A,B,C,D}.png, results/fig4b_style_{A,B,C,D}.png | removed (single-panel Fig. 3 of rev-31; legend strip of the compact layout S1; style comparison of rev-32d) | superseded by the merged Fig. 3 |
| I728 | manuscript/ma_secrecy_matlab/run_all.m, replot_all.m, fig4_convergence.m, extra_fig4_mm10.m, fig4_redesign_replot.m | run_all runs fig4a_mm_only, fig4b_grid (N = 8, 12) and fig4_redesign_replot after fig4_convergence; replot_all redraws Fig. 3 by fig4_redesign_replot; fig4_convergence.m and extra_fig4_mm10.m no longer draw Fig. 3 (calls of the removed plot_fig4.m replaced by comments); headers updated | reproducibility of the merged figure |
| I728 | manuscript/ma_secrecy_matlab/verify_numbers.m (Sec. V-B block) | the rev-31 checks of Fig. 3 (both SNRs, about 15 iterations) are replaced by checks of every number and claim of the new text (monotonicity, share after the first iteration, iterations, MM-only gaps, grid sizes, 3 x 3 grid versus MM only, increase up to lambda/4, spread, iterations of the 3 x 3 grid and lambda/10) | hard rule 3 |
| I728 | manuscript/ma_secrecy_matlab/readme.tex | Fig. 3 entries updated (new scripts fig4a_mm_only.m, fig4b_grid.m, fig4_redesign_replot.m; plot_fig4a.m and plot_fig4b.m; removed files; colors; figure map; figure description; run times); the figure-map table is now a longtable (it no longer fits on one page); readme.pdf rebuilt | documentation |
| - | manuscript/main_candidates.tex | not changed: this rev-8c record still names the removed fig4_convergence.png; its committed PDF is unaffected | note |
| - | manuscript/main_preview.pdf, review/rev32_marked.pdf | clean and red-marked builds (\revisionmarktrue): 13 pages, 0 errors, 0 undefined references, 0 overfull boxes, 0 underfull hboxes; 2 underfull vboxes from column balancing on pages 9 and 10 (pre-existing); Fig. 3 at the top of page 9 with its discussion on the same page; verify_numbers: all checks pass | deliverables, hard rules 3 and 5 |

## Round rev-33a — global revision plan for the annotated rev-32 PDF (88 annotations); no manuscript, figure or code changes

| ID | File:line | What | Why |
|---|---|---|---|
| I729-I733 | review/rev33_plan.txt | Chinese plan by section: annotation verdicts (adopt/modify/reject with reasons), proactive audit of Secs. III-V to the standards distilled from the annotations, defensive-writing records D-1 to D-12, writing-quality records W-1 to W-11, cross-section checklist, decisions D1-D11; figure plans (Fig. 2 protocol, Fig. 4 stacked axes, Fig. 5 axis ranges) in the palette of rev-30 | author asked for a plan before implementation |
| I729-I733 | review/rev33_annotations.txt | text of the 88 annotations (highlighted text, comment, page) extracted from the author's annotated PDF | traceability of the verdicts |

## Round rev-33 — implementation of the approved plan (review/rev33_plan.txt) with the author's modifications; marks: \rev{} (red); all rev-32 marks removed

Deletions and typesetting-only changes are not shown in the marked PDF (review/rev33_marked.pdf) and are listed here. Equation, figure and proposition numbers are unchanged; no reference was added; every number of Sec. V is checked by verify_numbers.m (all yes/no checks pass). Author decisions of this round: abstract sentences reconsidered (AN steering as a with-clause on the LoS direction of Eve; the approximation sentence mentions Eve only; result sentence without the FPA comparison), contributions shortened, "$m$-th" kept, "w.r.t." defined, "between any two adjacent MAs for avoiding the coupling effect", "the SINR of the m-th LU" kept, no description of the two-level q grid, "It can be seen that" kept, D2 confirmed, Fig. 4 not changed in the paper.

| ID | File:line | What | Why |
|---|---|---|---|
| - | manuscript/main.tex:41-45 | 5 rev-32 \rev{} wrappers removed (marked rev-32 version: review/rev32_marked.pdf, commit ad08c0b); preamble comment for rev-33 | author convention: mark only this round |
| I729 | main.tex:69 | abstract rewritten (challenge-first structure, 240 words). Deleted: "with a passive eavesdropper (Eve)", "by projecting the channel of Eve onto the ZF beamformers and the AN null space", "This approximation captures the channel correlations between Eve and the LUs and shows that, besides decorrelating the LUs, the MAs can reduce the confidential signal power and increase the AN power received by Eve.", "unless the LoS component of Eve is weak" | plan Sec. 1; author's three comments on the draft |
| I729 | main.tex:79-81 | DoF defined and reused; ", especially when"; "Moreover, since" (deleted "also"); "multiple-input multiple-output" was already correct (hyphen at a line break) | plan 2.1-2.2 |
| I729 | main.tex:83 | "AN has been incorporated into such designs [14], [15]" (deleted "with perfect CSI ... or without the CSI of Eve"); [16] and [17] in separate sentences; "an effect often overlooked in MA-enabled PLS designs [21]" (deleted "whereas most MA-enabled PLS designs assume that this delay is negligible or tolerable") | plan 2.3 |
| I729 | main.tex:85 | deleted "where the approximations of the ergodic rate for ZF beamforming and detection depend on the antenna positions only through the channel correlations among the users" and "rather than by an external eavesdropper"; new merged limitation sentence; why [24] does not apply to an external passive Eve (cites [5], [6]); "and thus" -> "and" | plan 2.4 |
| I729 | main.tex:87-92 | lead-in "a two-timescale design for secure transmission"; "based on the instantaneous CSI of the LUs and the LoS component of Eve" (deleted "steered toward the LoS component of Eve"); three contributions rewritten and shortened (deleted: "by projecting ...", "The MM iterations reduce to Euclidean projections onto convex polygons, and both stages of the position update avoid matrix inversions by exploiting the rank-one dependence of the LoS Gram matrix on each antenna position.", "Since the objective function is in closed form, the complexity of the algorithm does not depend on the number of channel realizations.", "each of which differs from the proposed design in one component", "unless the LoS component of Eve is weak", "and with 6 MAs, it outperforms the FPA with 12 antennas") | plan 2.5; author: shorter, coordinated with the abstract |
| I730 | main.tex:190-204 | far-field sentence shortened; sign of the path difference in (1) ("shorter ... by"); [19] after "given by" deleted; "is modeled as Rician fading"; "large-scale fading coefficient(s)"; Eve parameters defined analogously; "with ... collecting"; "characterize"; "[13]" at the end (deleted "As in" and the repeated [19]); footnotes 1-2 rephrased | plan 3.1 |
| I730 | main.tex:212-239 | AN vector and a separate independence sentence (deleted "with s1, ..., sM and z being mutually independent"); "received at"; "intended for"; "SINR at Eve" ("SINR of the m-th LU" kept); (9)-(10) no longer sentence parts, punctuation added | plan 3.2 |
| I730 | main.tex:243-285 | Fig. 2: "Optimize positions and powers (statistical CSI)", frame brace "positions and powers updated once", CI box "Update beamformers and AN direction", CI brace "beamformers and AN direction updated" (row height 0.8 -> 1.1 cm); protocol text ("illustrated", "each comprising multiple CIs over which the statistical CSI remains unchanged", long-term power allocation, "In contrast, ..."); "P_tot in (11b)", "D_min in (11d)", "between any two adjacent MAs for avoiding the coupling effect"; "with respect to (w.r.t.)"; difficulty: two-timescale coupling (deleted "In addition, the beamforming vectors and the AN covariance matrix need to be optimized for every realization of H(t)."); "derive closed-form deterministic approximations of the ergodic rates" | plan 3.3; author's choices |
| I731 | main.tex:293-321 | ZF rationale (two reasons); w̄_m(t), P⊥(t), u_e(t) written with t (deleted "Here and hereafter, the dependence on t is omitted when it is clear from the context, as for w̄_m, P⊥, and u_e."); (12), (14) no longer sentence parts; steered-AN optimality as a motivation sentence; "as illustrated in Fig. 2"; (15) split over two lines (tag placement); "in Sections III-B and III-C" | plan 4.1, D11 |
| I731 | main.tex:339-377 | III-B accuracy sentence compressed; III-C: "In contrast to γ_m in (15)", (22) no longer a sentence part, chi-square sentence compressed, concentration tail deleted ("so that the AN power received by Eve concentrates around its mean when the LoS component of Eve within the null space dominates"), "Using ... we evaluate ... and obtain", t written in P⊥(t) and in the substitution for Ȳ | plan 4.2-4.3 |
| I731 | main.tex:397-428 | III-D: one direct sentence instead of the "only through ... in turn determined by" chain; connector variations; "w.r.t."; "as formulated in Section III-E"; III-E: factual sentence instead of "Problem (P3) is adopted as the design problem, because its objective function is in closed form and depends only on the statistical CSI, and its accuracy is supported by Proposition 1." | plan 4.4-4.5, D9 |
| I731 | main.tex:433-573 | "w.r.t." (IV, IV-A, IV-B); "We therefore derive"; (39) "by a grid search over [0, P_tot]" (deleted "over a grid of Q points in"; the two-level grid is not described); reason for the Taylor bound and feasibility of the MM iterates; Algorithm 1 input Q deleted; power-allocation complexity O(I_q I_b M) included in the total (deleted "The power allocation, which requires O(Q I_b M) operations per AO iteration with I_b bisection iterations, is negligible in comparison."); notation.tex: \Iq | plan 5.1-5.3, D5 |
| I732 | main.tex:598-604 | "normalized large-scale fading coefficient"; "i.e., |G| = 1681"; P⊥(t) in the isotropic-AN benchmark | plan 6.1 |
| I732 | main.tex:619-623 | Fig. 3 text: deleted "As a result, the ``MM only'' curves remain 0.84 and 0.58 bps/Hz lower than those of Algorithm 1 after 20 iterations for N = 8 and N = 12, respectively.", "does not depend on |G| and", "saturates once the grid spacing decreases to λ/4, i.e., |G| = 289, because this spacing samples each period of the phases in (31) and (32) at least twice", "Hence, a spacing of at most λ/4 suffices ... is a conservative choice."; coarse-to-fine order, "|G| = 1681", "|G| ≥ 289". Fig. 4 text: deleted "For Eve," and "Consequently, the approximate ESSR is lower than the actual ESSR except for the weakest LoS component."; agreement with Proposition 1; LU gap independent of the antenna positions | plan 6.2-6.3, D6 |
| I732 | main.tex:634-645 | Fig. 5(a) paragraph: connector chain shortened (deleted "This decorrelation reduces ..., and thus reduces the confidential signal power and increases the AN power received by Eve. Accordingly,"); Fig. 6 paragraph: deleted "the ESSR of the proposed design decreases from 22.10 bps/Hz to 13.37 bps/Hz, and that of the FPA from 17.42 bps/Hz to 9.97 bps/Hz", "This gain is therefore attributed to", "In addition, the optimized AN power fraction depends on the antenna positions and ranges from 0.17 for the proposed design to 0.35 for the FPA. Hence, to achieve a higher ESSR," | plan 6.4 |
| I732 | main.tex:656-667 | "spatial DoFs"; deleted "even" (Fig. 7); Fig. 8: deleted "The reason is that the isotropic AN spreads its power evenly ... along this direction." (replaced by a back-reference) and "a higher ESSR than the FPA with N = 12 antennas, and thus halves the number of antennas and RF chains required by the FPA" -> "comparable ... about half as many antennas and RF chains for a similar ESSR" (D2: paired difference 0.117 +- 0.151 bps/Hz, 36% of the drops); Fig. 9: deleted "even" and "for two reasons. First, ... Second, ..." (compressed) | plan 6.5, D2 |
| I729 | main.tex:672-677 | conclusion: "a two-timescale design for secure transmission"; mechanism reworded; deleted "unless the LoS component of Eve is weak" and "can achieve a higher ESSR than" (now "comparable"); appendix: "For brevity, the argument t is omitted in this appendix." | plan 8-9 |
| I733 | main.tex (global) | "received by Eve" -> "received at Eve"; sentential "which" and connector repeats removed (all remaining non-restrictive "which" have noun antecedents); "To tackle it" -> main clause first | plan 10-11 |
| I732 | manuscript/ma_secrecy_matlab/functions/plot_fig5.m:16,34; results/fig5a_essr_snr.png | Fig. 5(a) y-axis 0-40 -> 0-35 (replotted from fig5_snr.mat); Fig. 5(b) kept at 0-0.7: with 0-0.6 the five-row legend touches the FPA marker at 20 dB (checked visually), so the planned range was not adopted (panel (b) pixel-identical to rev-32) | plan Sec. 7; aesthetic check |
| I734 | manuscript/ma_secrecy_matlab/functions/plot_fig3.m; review/rev33_fig4/ | option plot_fig3(res, 'gapnote') draws the Fig. 4 candidate (files *_gapnote, not used by main.tex; the paper's fig3a/fig3b files are unchanged, 0 pixels differ); copies for the author in review/rev33_fig4/ | author: provide the redrawn Fig. 4 separately |
| - | manuscript/ma_secrecy_matlab/verify_numbers.m | checks aligned with the text: 0.84/0.58, the ESSR-ordering sentence of Fig. 4 and the Fig. 6 numbers 22.10/13.37/17.42/9.97/0.17/0.35 removed with the text; |G| >= 289 spread, default grid |G| = 1681, ESSR loss without AN (min 7.29 bps/Hz), range of the optimized AN fractions, paired N = 6 vs N = 12 difference with standard error and share of drops added; all yes/no checks pass | hard rule 3 |
| - | manuscript/ma_secrecy_matlab/readme.tex, readme.pdf | notes on the Fig. 5 ranges and the Fig. 4 candidate option | documentation |
| - | manuscript/main_preview.pdf, review/rev33_marked.pdf | clean and red-marked builds (\revisionmarktrue): 13 pages, 0 errors, 0 undefined references, 0 overfull boxes, 0 underfull hboxes; 2 underfull vboxes from column balancing (pre-existing) | deliverables, hard rule 5 |

## Round rev-34a — analysis of the simulation figures (grid default, MM-only display, Fig. 3 legibility, aspect ratios); no manuscript, figure or code changes

| ID | File:line | What | Why |
|---|---|---|---|
| I735 | review/rev34a_figure_plan.md | evidence from stored results and scratch trial builds (current, figure*, figure* with 2.75-in panels, stacked: all 13 pages, 0 errors, 0 overfull boxes); recommendations D1-D4 with alternatives and an implementation plan | author asked for analysis before any change |
| I735 | review/rev34a_previews/ | print-size comparison of the Fig. 3 layouts, Fig. 3(a) with 40 and 50 iterations (replotted from the stored 50-iteration trajectories in the scratchpad; results/ unchanged), trial pages of layouts A and B | visual basis for the decisions |


## Round rev-34 — figure layout per the author's decisions on review/rev34a_figure_plan.md (D1-D4); rev-33 marks removed, rev-34 changes in red

Deletions and typesetting-only changes are not shown in the marked PDF (review/rev34_marked.pdf) and are listed here. Author decisions: D1 keep the grid spacing lambda/10 (|G| = 1681) and add the guideline sentence; D2 keep 0-20 iterations in Fig. 3(a) and add the termination sentence; D3 Fig. 3 as a two-column figure with full-size panels; D4 all panels 3.5 x 2.75 in. No simulation was re-run; equation, figure and proposition numbers are unchanged; no reference was added.

| ID | File:line | What | Why |
|---|---|---|---|
| - | main.tex (global), main.tex:41-46 | the 147 \rev{...} groups of rev-33 removed (text unchanged: a source-level word diff against commit 591308b shows only the intended changes below); preamble note updated for rev-34 | revision convention (only this round in red) |
| I735 | main.tex:580-586 | Fig. 3: figure -> figure*; both panels \includegraphics[width=\columnwidth] (was 0.49\columnwidth, text printed at about 4.4 pt; now 9 pt like Figs. 4-9); caption and labels unchanged; Fig. 3 moves from p. 9 to the top of p. 10 above Fig. 4; float order 3-9 unchanged | D3 (typesetting-only, not red) |
| I735 | main.tex:620 | sentence added (red) after the MM-only sentence: "Even at termination, which occurs after more than 30 iterations on average, the gaps are 0.56 and 0.37 bps/Hz for N = 8 and N = 12, respectively, as shown by the ``MM only'' reference lines in Fig. 3(b)." | D2; fig4b_grid_N8/N12.mat: 33.11/31.86 MM-only iterations until termination, 0.5558/0.3706 bps/Hz below the default grid |
| I735 | main.tex:622 | sentence added (red) at the end of the Fig. 3(b) paragraph: "Hence, the default grid lies in the saturated regime, and a grid with |G| = 289 already reaches this regime with about one sixth of the complexity of Stage 1." (the planned wording "operates in ..., whereas ... by a factor of about six" was reworded because "whereas" already appears two sentences earlier) | D1; 1681/289 = 5.82, and the complexity of Stage 1 is linear in |G| |
| I735 | manuscript/ma_secrecy_matlab/functions/fig_style.m:15-17,36-37 | s.height 2.6 -> 2.75 in (aspect ratio 1.35 -> 1.27, plotting area 2.90 x 2.08 -> 2.90 x 2.23 in); comments on the height and on the unused compact preset | D4 |
| I735 | manuscript/ma_secrecy_matlab/results/fig3a_accuracy_snr, fig3b_accuracy_kappa, fig4a_convergence, fig4b_grid, fig5a_essr_snr, fig5b_an_fraction, fig6_an_fraction, fig7a_essr_region, fig7b_essr_antennas, fig8b_essr_kappae (.png) | all 10 panels of the paper replotted by replot_all (Octave 8.4, no simulation) at 2100 x 1650 px (3.5 x 2.75 in, 600 dpi); data, axes and legend positions unchanged; every panel inspected (no legend touches a curve or marker); the supplementary figures (not in main.tex) keep 2.6 in until they are redrawn with SUPPLEMENTARY = true | D4 |
| I735 | manuscript/ma_secrecy_matlab/functions/plot_fig4a.m:8-10, plot_fig4b.m:9-11, fig4_redesign_replot.m:2-4 | header comments: full-size panels in the two-column Fig. 3 | documentation |
| I734 | manuscript/ma_secrecy_matlab/functions/plot_fig3.m:42-45; review/rev33_fig4/*.png | minus sign of the candidate label built from its code point (char(8722) in MATLAB, UTF-8 bytes in Octave), so that all .m files contain only ASCII characters (MATLAB before R2020a reads .m files in the system encoding); the three candidate images redrawn at 2.75 in; still not used by main.tex | MATLAB portability; consistency with D4 |
| - | manuscript/ma_secrecy_matlab/verify_numbers.m:114-117 | checks for the new sentences: MM-only AO iterations until termination (33.11/31.86), default grid minus MM only at termination (0.5558/0.3706), ratio 1681/289 (5.82); all 32 yes/no checks pass | hard rule 3 |
| - | manuscript/ma_secrecy_matlab/readme.tex, readme.pdf | panel size 2.75 in; Fig. 3 as figure*; quick-start item "redraw only" with the MATLAB call for each figure; figure numbers of the parallel-run example corrected (Fig. 10 -> Fig. 9, Figs. 3-10 -> Figs. 3-9) | documentation |
| - | manuscript/main_preview.pdf, review/rev34_marked.pdf | clean and red-marked builds (\revisionmarktrue): 13 pages, 0 errors, 0 undefined references, 0 overfull boxes | deliverables, hard rule 5 |

## Round rev-35a — figure style plan (single-column Fig. 3, scheme candidates, Fig. 5(b), Fig. 6 star) and MATLAB plotting-code fixes; main.tex unchanged

The plan is review/rev35a_figure_style_plan.md (decisions E1-E4). Previews are in review/rev35a_previews/ (scratch preview code in review/rev35a_previews/code/, not part of the MATLAB package). The paper figures changed only in the color of the axes, tick labels, axis labels and legend frames (gray -> black); no simulation was re-run, and main.tex, the equations and the numbers are unchanged.

| ID | File:line | What | Why |
|---|---|---|---|
| I739 | manuscript/ma_secrecy_matlab/functions/fig_style.m:30-35 | s.legEdge and s.edge #4C4D4E -> black; new s.text (black) | item 5.1: MATLAB draws tick labels and axis labels in the axes color, so they looked gray next to the black legend text |
| I739 | functions/style_axes.m:2-4, label_axes.m:4-5, axes_note.m:7, manual_legend.m:46-47 | text colors set explicitly to s.text (black); comments | item 5.1 |
| I739 | functions/new_figure.m (rewritten) | MATLAB: standard menu bar and toolbar, Resize on (Octave keeps the bars off); design size stored in appdata 'maFigSize'; PaperPositionMode manual | item 5.2: windows had no menus/toolbar (no File > Save As, zoom, pan, data tips, property editor) |
| I739 | functions/save_figure.m (rewritten) | restores the design size before exporting; MATLAB exports with print (-vector, or -painters before R2022a) at the paper size instead of exportgraphics (which crops the margins); after the export all axes switch to normalized units, the legend overlay is hidden from gca/findobj, and the .fig is saved in this state; save_figure(name) re-exports an edited figure | item 5.2: content laid out in inches did not follow the window; exact 3.5 x 2.75-in exports keep the 9-pt text in main.tex |
| I739 | functions/manual_legend.m:13-17,19-20,50-55; place_legend.m:42 | overlay axes tagged 'maLegendOverlay', passes all mouse clicks (HitTest/PickableParts), MATLAB axes interactions and toolbar off; the data axes are set as current axes | item 5.2: the invisible full-figure overlay was the current axes, so ylim/xlim and similar commands acted on it |
| I739 | functions/plot_fig4a.m, plot_fig4b.m (end); replot_all.m:7-13 and each close all | Fig. 3 windows no longer closed by the plot functions; replot_all option KEEP_OPEN = true keeps all windows open (default unchanged: closed after export) | item 5.2: inspection and fine-tuning |
| I739 | functions/plot_an_fraction.m:11-14 | legend star U+22C6 built from its code point (char(8902) in MATLAB, UTF-8 bytes in Octave) | MATLAB showed three wrong characters instead of the star |
| I739 | manuscript/ma_secrecy_matlab/results/fig3a_accuracy_snr, fig3b_accuracy_kappa, fig4a_convergence, fig4b_grid, fig5a_essr_snr, fig5b_an_fraction, fig6_an_fraction, fig7a_essr_region, fig7b_essr_antennas, fig8b_essr_kappae (.png) | replotted by replot_all (Octave 8.4) with the fixed code; byte-identical to the tested output; 2.5-2.9% of the pixels changed, all neutral gray (mean saturation 0.01) | item 5.1 |
| I736-I738 | review/rev35a_figure_style_plan.md; review/rev35a_previews/ | plan and previews: Fig. 3 single-column options A/B with trial pages (13 pages each); scheme candidates C1-C4 on Fig. 6 in color and grayscale with color metrics; star options S1-S4; Fig. 5(b) line removal with its text consequence | items 1-4: decisions E1-E4 before implementation |
| - | manuscript/ma_secrecy_matlab/readme.tex, readme.pdf | quick start (KEEP_OPEN, save_figure re-export, MATLAB window behavior); rows of replot_all, new_figure/style_axes, save_figure; axes color | documentation |
| - | manuscript/main_preview.pdf | rebuilt with the replotted figures: 13 pages, 0 errors, 0 undefined references, 0 overfull boxes | deliverable |

## Round rev-35b — Fig. 3 corrected in its original one-column layout (panels side by side); main.tex unchanged until the author chooses V1 or V2

The author clarified that Fig. 3 keeps two panels side by side in one column and that its defect is to be corrected first: the 3.5-in panels were reduced to 49%, which printed the text and legends at about 4.4 pt. The stacked options of rev-35a are withdrawn. The other figures of the paper are unchanged (byte-identical PNGs).

| ID | File:line | What | Why |
|---|---|---|---|
| I736 | manuscript/ma_secrecy_matlab/functions/plot_fig4_column.m (new) | Fig. 3 for one column: (a) and (b) drawn at their final size of 0.48 columnwidth (1.68 x 1.75 in) with 8-pt text, the size of the captions; one legend strip (3.5 in) above both panels; variants 'grid' (2 x 2 legend; files fig4a_convergence_col, fig4b_grid_col, fig4_legend_col) and 'direct' (N labeled on the curves, one-row line-style legend; files *_col_dir); markers of Algorithm 1 every second iteration in (a); axis labels shortened to fit 1.3-in axes at 8 pt ('Objective value (bps/Hz)'; (b) 'Number of grid points'); data and curves as before | correct the 4.4-pt text of the side-by-side layout |
| I736 | functions/fig_style.m:46-59 | preset MA_FIG_PRESET = 'column' (drawn at twice the final size for Octave's qt toolkit: fonts 2 x 8 pt, lines 2 x 1 pt, markers 2 x 3.6 pt, margins 2 x [0.36 0.32 0.08 0.06] in) | the panels are drawn at their final size |
| I736 | functions/place_legend.m:29-33, manual_legend.m:29-30 | legend paddings scale with s.scale (0.06 in x s.scale); identical output for all other figures (s.scale = 1, PNGs byte-identical) | correct paddings for presets drawn enlarged |
| I736 | fig4_redesign_replot.m | also draws the one-column version (both variants) | replot_all and MATLAB reproduce it |
| I736 | manuscript/ma_secrecy_matlab/results/fig4a_convergence_col, fig4b_grid_col, fig4_legend_col and *_col_dir (.png, new) | produced by replot_all (Octave 8.4); not yet included by main.tex | deliverable for the author's choice |
| I736 | review/rev35b_fig3_column/ | comparison at print size (before, V1, V2), page 9 of trial builds of V1 and V2 (13 pages, 0 errors, 0 undefined references, 0 overfull boxes; Fig. 3 on p. 9), the six PNGs, and the LaTeX of the figure (fig3_column_latex.tex: legend strip, \subfloat panels at 0.48 columnwidth separated by \hfill, farskip 2 pt) | evaluation |
| - | review/rev35a_figure_style_plan.md (Sec. 1) | marked as superseded by rev-35b | author's clarification |
| - | manuscript/ma_secrecy_matlab/readme.tex, readme.pdf | plot_fig4_column.m and the 'column' preset | documentation |

## Round rev-35c — Fig. 3: fine-tuned original design (O1, O2); reference sample of the author's custom scheme (Fig. 6); no change to main.tex, the code or the paper figures

The author prefers the curve presentation of the original Fig. 3 (rev-32/33: legend inside each panel, triangles at every iteration, 1.2-pt lines) to V1/V2 of rev-35b, and fixed the scheme: magenta for "MA with isotropic AN" only, line widths unchanged, stars filled in the curve color with a thin white edge, curve markers under the stars kept. Both are previews for the author's choice; the preview code is stored with them (review/rev35c_previews/code/).

| ID | File:line | What | Why |
|---|---|---|---|
| I736 | review/rev35c_previews/fig3_original_vs_O1_O2_print.png, fig3_O1_O2_page9.png, fig4a/fig4b_*_o1/_o2.png | Fig. 3 in the original design, fine-tuned for 0.48 columnwidth: O1 keeps the 3.5 x 2.75-in panel shape (text 12 pt drawn = 5.8 pt printed, legend 10.5 pt = 5.0 pt; was 4.4/3.9 pt); O2 uses 3.5 x 3.2-in panels (13.5 pt = 6.5 pt printed, legend 12 pt = 5.8 pt); full axis labels kept in both; y-axis of (a) 14-24 (was 16-24) so that the larger legend fits below the curves; bottom margin for the superscripted tick labels of (b); panels at 0.48 columnwidth separated by \hfill with farskip 2 pt (subcaptions no longer touch); trial builds: 13 pages, 0 errors, 0 overfull boxes | author: targeted fine-tuning of the original scheme |
| I737 | review/rev35c_previews/fig6_custom_scheme_sample.png, fig6_custom_scheme_before_after.png, fig6_star_size_8_9_10pt_zoom.png | reference sample on Fig. 6: MA with isotropic AN in standard magenta #FF00FF (MATLAB 'm'); other colors, line styles, markers and line widths unchanged; stars filled in the curve color with a 0.5-pt white edge, 10 pt (with the white edge an 8-pt star looks about 20% smaller than the current black-edged one; zoom of 8/9/10 pt attached); curve markers under the stars kept | author: preview before applying the scheme to all figures |

## Round rev-35d — author's choices applied: Fig. 3 version O2 in one column; scheme: magenta kept, smaller squares, white-edged stars

No text change (the red marks of rev-34 stay; review/rev34_marked.pdf remains the latest marked version). No simulation was re-run; data and numbers are unchanged.

| ID | File:line | What | Why |
|---|---|---|---|
| I736 | manuscript/main.tex:580-586 | Fig. 3: figure* -> figure; panels at 0.48\columnwidth separated by \hfill, \captionsetup[subfloat]{farskip=2pt}; captions and labels unchanged; Fig. 3 on p. 9 (Figs. 4-5 p. 10, 6-8 p. 11, 9 p. 12) | author: O2 (typesetting-only) |
| I736 | functions/fig_style.m:40-60 | preset 'fig3' (3.5 x 3.2 in, 13.5-pt ticks/labels, 12-pt legend, margins [0.55 0.62 0.16 0.12], legend paddings x1.5) replaces the rejected 'column' preset of rev-35b | O2 |
| I736 | functions/plot_fig4a.m, plot_fig4b.m | full mode uses the preset 'fig3'; (a) y-axis 14-24 (was 16-24) for the larger legend below the curves; (b) legend centered between the N = 8 curve and the N = 12 MM-only line (computed from the data); curves, lines (1.2 pt) and markers unchanged | O2 |
| I736 | functions/plot_fig4_column.m, results/*_col*.png (deleted); fig4_redesign_replot.m | V1/V2 of rev-35b removed (kept as record in review/rev35b_fig3_column/) | author chose O2 |
| I737 | functions/scheme_style.m:18 | squares of "MA with isotropic AN" 4.5 pt (all other markers 5.5 pt); color #B94D9D kept | author: squares one size smaller; #FF00FF too bright |
| I737 | functions/plot_an_fraction.m; manual_legend.m:37-38 | stars 10 pt, filled in the curve color, 0.5-pt white edge (was 8 pt, black edge); legend star 10 pt with white edge (manual_legend accepts an optional marker edge color 'mec'); curve markers under the stars kept | author |
| - | results/fig4a_convergence, fig4b_grid, fig5a/5b, fig6, fig7a/7b, fig8b (.png) | replotted by replot_all (Octave 8.4); Fig. 3(a) identical to the O2 preview | - |
| - | readme.tex/pdf; main_preview.pdf | documentation; clean build 13 pages, 0 errors, 0 undefined references, 0 overfull boxes | - |

## Round rev-35e — square rule made central (all figures); star settings stay in Fig. 6; only the paper figures redrawn

| ID | File:line | What | Why |
|---|---|---|---|
| I737 | manuscript/ma_secrecy_matlab/functions/fig_style.m:27-28, curve_style.m:3-11, scheme_style.m:18 | square markers one size smaller for every scheme that uses them (s.squareScale = 4.5/5.5 in curve_style.m, also in legends) instead of a per-scheme setting for "MA with isotropic AN"; the star settings (10 pt, curve color, 0.5-pt white edge, legend star likewise) remain hard-coded in plot_an_fraction.m (Fig. 6 only) | author: synchronize the square rule for all figures |
| - | manuscript/ma_secrecy_matlab/results/ (paper figures) | redrawn by replot_all (paper figures only): byte-identical to rev-35d; supplementary figures, their scripts and review/rev33_fig4/ unchanged (an attempt to redraw them in this round was reverted at the author's request) | author: redraw only the figures in the paper |
| - | manuscript/main_preview.pdf | rebuilt: 13 pages, 0 errors, 0 undefined references, 0 overfull boxes; no text change | deliverable |

## Round rev-35f — MATLAB fixes reported by the author (replot_all)

| ID | File:line | What | Why |
|---|---|---|---|
| - | manuscript/ma_secrecy_matlab/fig4_redesign_replot.m:24-59 | the screen-and-file printing through cellfun(@(h) fprintf(h, ...), {1, fid}) replaced by the subfunction say(fid, ...) | MATLAB stopped with "UniformOutput" at Fig. 3, so Figs. 3, 5-9 were not exported (works in Octave) |
| - | manuscript/ma_secrecy_matlab/replot_all.m:7-15 | KEEP_OPEN defaults to true in MATLAB (windows stay open after export), false in Octave | the windows closed right after export |
| - | results | Octave replot: figures and fig4_redesign_numbers.txt unchanged | check |

## Round rev-36a — simulation review (report only; no change to main.tex or code_matlab)

| ID | File:line | What | Why |
|---|---|---|---|
| I740–I747 | review/rev36a_simulation_report.html (new) | Chinese HTML report on items I–IV of the author's request: code checks, new experiments, representative ESSR-vs-SNR preview (7 curves), MM-only comparison figure, final revision plan with decisions D1–D6 | author request (rev-36a) |
| I740–I744 | review/rev36a_experiments/ (new) | scratch experiment code (patch of evaluate_schemes.m with APS_ean, AS_ean, SPA_ean, MA_rand_ean, MA_rate_noAN; steered-AN ψ in as_metric.m and mmcmp_parts_n.m), job scripts, analysis and plot scripts, result files (E1–E6, E8) | reproducibility; results reusable in the implementation round |
| I740–I747 | review/ISSUES.md | rows I740–I747 added (needs-decision / open) | rule 1 |

## Round rev-36b — seven simulation questions (report only; no change to main.tex or code_matlab)

| ID | File:line | What | Why |
|---|---|---|---|
| I748–I756 | review/rev36b_seven_issues_report.html (new) | Chinese HTML report on items 1–7 of the author's request: APS/RAP and the position-update options, MA without AN, Fig. 5(a) axes and layout, FPA trend in Fig. 8, Fig. 5(c) star legend, benchmark naming, relocation of fig:acc with draft text; decisions B1–B7 | author request (rev-36b) |
| I748–I754 | review/rev36b_experiments/ (new) | scratch experiment code, patch, results and preview figures | reproducibility |
| I748–I756 | review/ISSUES.md | rows I748–I756 added | rule 1 |

## Round rev-37 — approved B1–B7 and other findings (simulations, figures, Sections III-D and V)

Text changes are marked with \redfive{} (red); the red marks of rounds 3 and 4 (\redthree, redthreeblock, \redfour) are switched off in the preamble (main.tex:52-60, one-line switches to restore them). Deleted text cannot be shown in red and is listed here.

| ID | File:line | What | Why |
|---|---|---|---|
| I754 | manuscript/main.tex:544-554 | Fig. 3 (accuracy) moved to the end of Sec. III-D, before "In contrast to (P2) ..."; random feasible positions, equal LU powers, q/P_tot = 0.2, steered AN, versus κ = κ_m = κ_e at 10 and 20 dB; two subfigures (LUs, Eve) side by side; new paragraph on the size and source of the error of (35) (mean-value step, not the closed-form means) and on (21) | B7: validate the surrogate before Algorithm 1 uses it, with a configuration independent of Algorithm 1 |
| I754 | manuscript/main.tex (old V-B, deleted) | deleted: the old Fig. 4 (accuracy at the proposed design, versus SNR and κ), its caption, and the paragraph "Fig. 4 compares the closed-form approximations ... a reliable surrogate for optimization." (incl. the red sentences on 0.687/0.310 bps/Hz) | B7: superseded by Fig. 3 and the V-B sentence below |
| I754 | manuscript/main.tex:814, 827 | V-B retitled "Convergence of the Proposed Algorithm"; new paragraph: error of (35) at the solutions of Algorithm 1 0.04 bps/Hz vs 0.27 for random positions, approximate/Monte Carlo ESSR 20.37/22.10 bps/Hz, difference mainly from (21) | B7; numbers from accuracy_proposed.mat and fig3_accuracy.mat |
| I745 | manuscript/main.tex:818 | "fewer than 5 iterations" → "fewer than 10 iterations on average" | 9.93 (N = 8) and 8.97 (N = 12), fig4_convergence.mat |
| I740, I753 | manuscript/main.tex:791 | "three benchmark schemes" → "five"; new sentence on the common elements of all schemes (ZF, Sec. IV-A power allocation, steered AN except the isotropic scheme) | B1, B6 |
| I753 | manuscript/main.tex:795, 798 (deleted clauses) | deleted from the rate-oriented MA item: "At the resulting positions, the steered AN in (ue) and the power allocation in Section IV-A are applied."; from the FPA item: ", while the steered AN in (ue) and the power allocation in Section IV-A are applied" | now stated once for all schemes (B6) |
| I740 | manuscript/main.tex:796-797 | new benchmark items RAP [HuTMC2024] (100 random feasible placements, best by (P3)) and AS (N of 2N antennas of a centered 4 x (N/2) λ/2 UPA, swap search on (P3)) | B1; RAP wording checked against arXiv 2404.03395v1 Sec. VI-B ("Randomly generate x satisfying (10c) for 100 independent realizations ... select the minimum value") |
| I750 | manuscript/main.tex:829-836, 844-849 | Fig. 5 split: figure* with (a) ESSR and (b) AN fraction versus SNR at \columnwidth each (design size, 9/8-pt text), caption "ESSR and optimized AN power fraction versus the transmit SNR."; ESSR versus the AN fraction is the separate single-column Fig. 6 (label fig:pa) | B3: legible text and six-row legends without a shared legend; adds one page (I759) |
| I752 | manuscript/main.tex:847 | caption of Fig. 6 explains the stars ("Stars mark the optimized AN power fraction q*/P_tot of each scheme.") | B5 (V2) |
| I740 | manuscript/main.tex:840 | V-C (Fig. 5(a)): RAP above the rate-oriented MA (its LoS correlation with LU 1 is 0.79, table_mechanisms.mat); proposed − RAP 1.54 bps/Hz at 20 dB, 1.23 with 10^3 placements, with the reason (random sampling vs per-antenna optimization over the region); AS above the FPA but below all MA schemes (compact aperture); "all four schemes" → "all six schemes" (4.91–4.97 bps/Hz unchanged) | B1; fig5_snr.mat, extra_rap_budget.mat |
| I740 | manuscript/main.tex:851 | V-C (Fig. 6): "whereas the rate-oriented MA performs similarly to the FPA" → "whereas the ESSRs of the rate-oriented MA, RAP, and AS differ from that of the FPA by less than 0.8 bps/Hz" | B1; fig6_an_fraction.mat (0.77 max) |
| I740 | manuscript/main.tex:866 | V-D (Fig. 7): "outperforms all benchmarks across the entire range and achieves" → "achieves the highest ESSR across the entire range and"; new sentence on AS at A = 1.5λ (0.035 ± 0.010 bps/Hz below the proposed design); "While the ESSR of the FPA remains constant, the ESSRs of all MA schemes" → "While the ESSRs of the FPA and AS remain constant, the ESSRs of the other schemes" | B1; fig7_region.mat |
| I740 | manuscript/main.tex:871 | V-D (Fig. 8): gain over AS narrows with N; RAP strongest benchmark for N ≥ 10, at least 1.11 bps/Hz below the proposed design | B1; extra_num_antennas.mat |
| I740, I751, I760 | manuscript/main.tex:881 | V-D (Fig. 9): "at most 1.21" → "at most 1.81" (RAP); "Since only the proposed design combines secrecy-oriented positioning with AN steering," → "Since the proposed design optimizes the antenna positions for secrecy over the entire movable region and steers the AN toward Eve,"; new FPA mechanism (B4) and one sentence on the weaker dip of AS | B1, B4; fig8_rician_b.mat |
| I740 | code_matlab/functions/evaluate_schemes.m | new schemes 'RAP_ean' (prm.rapK random_positions after rng(seed + 104729), Sec. IV-A power allocation for each, best by (P3)) and 'AS_ean' (as_select with the steered AN); header comments | B1; results independent of the scheme order (checked: identical per drop in fig5_snr, fig6_an_fraction, extra_rap_budget) |
| I756 | code_matlab/functions/evaluate_schemes.m | 'APS' comment: [HuTVT2025] attribution removed (discrete-position ablation) | wrong attribution |
| I740 | code_matlab/functions/as_metric.m | psi of the steered AN, (N − M)(κ_e d + 1), when sc.anDir | AS with the steered AN |
| I740 | code_matlab/default_params.m, functions/main_schemes.m, scheme_style.m, fig_palette.m | prm.rapK = 100; six schemes; RAP teal dashed hollow diamond, AS ochre dash-dotted cross | B1 |
| I740 | code_matlab/fig6_an_fraction.m, fig6_an_fraction_merge.m, table_mechanisms.m, extra_add_schemes.m | optional subset of schemes merged into the stored results; steered AN for every scheme but MA_full | adding RAP/AS without rerunning the others |
| I748 | code_matlab/extra_rap_budget.m, extra_rap_budget_merge.m (new) | RAP with K = 100 and 1000 at 20 dB (nested placements) | V-C sentence on K |
| I754 | code_matlab/fig3_accuracy.m (new), accuracy_proposed.m (renamed from fig3_accuracy.m), results/accuracy_proposed.mat (renamed from fig3_accuracy.mat), results/fig3_accuracy.mat (new) | generic-configuration accuracy (κ = −5…20 dB, 10/20/30 dB, 10^4 realizations, with the Monte Carlo-means decomposition); the proposed-design data kept for V-B | B7 |
| I757 | code_matlab/functions/fig_style.m, label_axes.m, manual_legend.m, axes_note.m, style_axes.m, plot_fig4a.m, plot_fig4b.m, plot_fig5.m, plot_fig6.m, plot_fig7.m, plot_fig8.m | one interpreter for all text (s.interp = 'tex', Times; TickLabelInterpreter set); LaTeX labels of rev-36 converted to TeX markup; `ax.XLabel` lines removed; preset 'fig3' renamed 'pair' (alias kept) | consistent fonts; MATLAB and Octave give the same figures |
| I754 | code_matlab/functions/plot_fig3.m | rewritten: two panels (LUs, Eve) versus κ, 10 dB navy / 20 dB red, SNR labels on the curves, two-entry legend (Approximation, Monte Carlo), zero-based y-axes | B7 |
| I752 | code_matlab/functions/plot_an_fraction.m | star legend row removed; curves in the order of main_schemes.m | B5 |
| I740 | code_matlab/functions/plot_fig7.m, plot_fig8.m | y-axes [16, 28] (Fig. 7) and [10, 24] (Fig. 9) so that the six-row legends clear the curves | layout |
| - | code_matlab/results/fig5_snr.mat, fig6_an_fraction.mat, fig7_region.mat, extra_num_antennas*.mat, fig8_rician_b.mat, table_mechanisms.mat | RAP_ean and AS_ean columns added (100 drops, same seeds); existing columns unchanged (checked) | B1 |
| I747 | manuscript/Figures/ | the ten MATLAB .eps files replaced by the regenerated 600-dpi PNGs (fig3a_accuracy_lu, fig3b_accuracy_eve new; fig3a_accuracy_snr, fig3b_accuracy_kappa removed) | figures of this round; MATLAB replot_all exports vector PDF/EPS |
| - | code_matlab/replot_all.m, run_all.m, verify_numbers.m, readme.tex/.pdf | new figure numbers and scripts; checks for every new number and comparison | rule 3 |
| I740–I760 | review/ISSUES.md | statuses updated; rows I757–I760 added | rule 1 |
| - | review/rev37_experiments/ (new), review/rev37_marked.pdf (new), manuscript/main.pdf, main_preview.pdf | run scripts of the parallel parts and the B7 diagnostics; marked build (15 pages, 0 errors, 0 undefined references, 0 overfull boxes) | reproducibility; deliverable |

## Round rev-38a — report on six figure and length questions (report only; main.tex and code_matlab unchanged)

| ID | file:line | What | Why |
|---|---|---|---|
| I761–I766 | review/rev38a_six_issues_report.html (new) | Chinese HTML report: RAP benchmark, accuracy figure (six options), Fig. 6 stars, Algorithm 1 initializations and the Fig. 4 array, length of Appendix B / Fig. 5(b) / Proposition 3, legend names and layout; decisions E1–E6 | author request rev-38a |
| I744, I746 | review/ISSUES.md | I744 decided (keep three initializations); I746 linked to the 2 x 6 rerun (I764); rows I761–I766 added | rule 1 |
| - | review/rev38a_experiments/ (new) | scripts, result files and preview images of this round | reproducibility |

## Round rev-38 — author decisions on rev-38a (R2, G with quality control, five stars, 2 x 6 start, Appendix B and Fig. 5(b) deleted, L4); line numbers refer to `manuscript/main.tex` after this round; changes are in red (`\redsix`), rev-37 marks are off

| ID | file:line | What | Why |
|---|---|---|---|
| - | main.tex:55–64 | `\redfive` and `redfiveblock` switched off; `\redsix` and `redsixblock` added in red | only this round is highlighted |
| I762 | main.tex:548–553 | Fig. 3: (a) ergodic wiretap sum rate of Eve (file `fig3a_accuracy_eve`), (b) ergodic sum rate of the LUs (`fig3b_accuracy_lu`); caption: Monte Carlo = solid lines with markers, approximations = dashed lines, the legend in (a) also applies to (b). Deleted caption sentence: "Lines represent the approximations in~\eqref{eq:Rm} and~\eqref{eq:Re}, whereas markers denote Monte Carlo estimates over $10^4$ instantaneous channel realizations per AoD realization." | option G checked: its panel (b) (ESSR versus the AN power fraction) duplicated Fig. 6 (same axes; the stars of Fig. 6 already show that the AN power chosen via (P3) attains the maximum Monte Carlo ESSR); the vertical line disappears with it; the author's line-style suggestion adopted after a side-by-side comparison (`review/rev38_fig3_style/`) |
| I762 | main.tex:556, 830, 882 | panel letters of Fig. 3 swapped in the text ((a) Eve, (b) LUs) | new panel order |
| I765 | main.tex:624 | proof of Proposition 3 in three sentences after the proposition (sign of the derivative of the total rate loss, monotonicity in $\Xi_m$, comparison with equal $\Xi_m$) | Appendix B deleted |
| I765 | main.tex (former Appendix B, lines 918–927 of rev-37) | deleted: section "Proof of Proposition~\ref{prop:highsnr}" (the high-SNR limit of $\eta_{\mathrm e,m}p_m$ and of $\log_2(1+\eta_m p_m)$; $h_m(\alpha)$, $g(\alpha)$; the displayed derivative $M(\alpha-g(\alpha))/(\ln2\,\alpha(1-\alpha))$; uniqueness, monotonicity and the bounds via the root $1/(1+\sqrt{\Xi})$ of $(\Xi-1)\alpha^2+2\alpha-1=0$) | length; Proposition 3 kept (author) |
| I761 | main.tex:795 | "five" → "four" benchmark schemes; "the MA with isotropic AN" → "the isotropic-AN MA" | RAP removed |
| I761 | main.tex (V-A list) | deleted item: "\textit{Random antenna positions (RAP):} Following~\cite{HuTMC2024}, $100$ feasible antenna placements are randomly generated, and the one with the largest objective value of (P3) is selected." ([HuTMC2024] remains cited in Sections I and II) | author decision R2 |
| I766 | main.tex:797, 842, 867, 872, 882 | scheme name "MA with isotropic AN" → "isotropic-AN MA" (11 occurrences; item title "Isotropic-AN MA") | option L4, parallel to "rate-oriented MA" |
| I764 | main.tex:809 | Fig. 4 caption: ", with all runs initialized at the FPA positions" | single run from the FPA positions now stated (also I746) |
| I764 | main.tex:827 | "about 13 and 22 AO iterations" → "about 13 and 20" (N = 12, 3 x 3 grid: 21.6 → 19.9) | rerun from the 2 x 6 UPA; all other Fig. 4 numbers unchanged (verify_numbers) |
| I765 | main.tex:833–837 | Fig. 5 is a single-column figure (`fig5_essr_snr`), caption "ESSR versus the transmit SNR." Deleted: subfigure "(b) Optimized AN power fraction versus the transmit SNR" (`fig5b_an_fraction`) and the old caption "ESSR and optimized AN power fraction versus the transmit SNR." | Fig. 5(b) deleted (author) |
| I761 | main.tex:842 | "Fig.~\ref{fig:snr}(a)" → "Fig.~\ref{fig:snr}"; "all six schemes" → "all five schemes" (4.91–4.97 bps/Hz unchanged); "Among the fixed arrays," added before "AS outperforms the FPA". Deleted: "RAP outperforms the rate-oriented MA, since it selects the antenna positions based on the secrecy-oriented objective of (P3), which reduces the above LoS correlation to $0.79$. Nevertheless, the proposed design outperforms RAP by $1.54$~bps/Hz at $20$~dB, and increasing the number of random placements of RAP to $10^3$ reduces this gain only to $1.23$~bps/Hz. This is because random sampling explores the $2N$-dimensional position space inefficiently, whereas Algorithm~\ref{alg:ao} optimizes each antenna position over the entire movable region with the others fixed. Moreover," | RAP removed; the transition follows the grouping of the legends |
| I765 | main.tex (after 842) | deleted paragraph: "Fig.~\ref{fig:snr}(b) depicts the optimized AN power fraction $q/\Ptot$ versus the transmit SNR. At low SNR, this fraction is close to zero for all schemes. As the SNR increases, it rises to limit information leakage and then saturates at high SNR. For $\Ptot/\sigma^2 \ge 10$~dB, the proposed design requires the smallest AN power fraction. This is because it achieves the lowest $\Xi_m(\bt)$ in~\eqref{eq:highsnr} through both position optimization and AN steering. Consequently, the BS can suppress the wiretap rate with less AN power and allocate more power to the confidential signals. At $30$~dB, $q/\Ptot$ for the proposed design is $0.17$, which agrees closely with the high-SNR approximation $1-\alpha^\star=0.18$ in~\eqref{eq:alphastar}." | Fig. 5(b) deleted; its key result moves to Fig. 6 |
| I765 | main.tex:852 | Fig. 6 paragraph: ", RAP," removed ("less than 0.8" unchanged: 0.77); new: "The stars also show that the proposed design requires the smallest AN power fraction, $q^\star/\Ptot=0.17$, which agrees closely with the high-SNR approximation $1-\alpha^\star=0.18$ in~\eqref{eq:alphastar}, whereas the benchmarks require $0.27$--$0.35$. This is because its antenna positions and AN steering achieve the lowest $\Xi_m(\bt)$ in~\eqref{eq:highsnr}, so that the BS can suppress the wiretap rate with less AN power and allocate more power to the confidential signals." | numbers at 20 dB from `fig6_an_fraction.mat` and `fig5_snr.mat` (`anpred` = 0.176) |
| I761 | main.tex:872 | deleted: "RAP also benefits from a larger $N$ and becomes the strongest benchmark for $N\ge10$, but it remains at least $1.11$~bps/Hz below the proposed design." | RAP removed |
| I761 | main.tex:882 | "each benchmark gains at most $1.81$" → "$1.21$" (now the rate-oriented MA) | RAP removed |
| I761 | code_matlab: main_schemes.m, scheme_style.m, evaluate_schemes.m, default_params.m, run_all.m, fig_palette.m, fig6_an_fraction*.m, table_mechanisms.m, extra_add_schemes.m | RAP removed (scheme list, style, `'RAP_ean'` branch, `prm.rapK`, run call, comments); `extra_rap_budget.m`, `extra_rap_budget_merge.m`, `results/extra_rap_budget.mat` deleted | R2 |
| I761 | code_matlab/results: fig5_snr, fig6_an_fraction, fig7_region, extra_num_antennas, fig8_rician_b, table_mechanisms (.mat) | RAP column removed (dimension 2 of every per-scheme field); all other columns checked identical (`review/rev38_experiments/strip_rap.m`) | data consistent with the code |
| I766 | code_matlab/functions/scheme_legend_rows.m (new), scheme_style.m, plot_fig5.m, plot_an_fraction.m, plot_fig7.m, plot_fig8.m | legend names "Proposed design", "Isotropic-AN MA"; two-column legends (MA schemes \| fixed arrays); y-axes of Fig. 7 [16, 26] and Fig. 9 [12, 24] | option L4 |
| I765 | code_matlab/functions/plot_fig5.m, replot_all.m | Fig. 5 drawn as one panel (`fig5_essr_snr`); the former (b) only with `SUPPLEMENTARY = true` (`supp_an_fraction_snr`) | Fig. 5(b) deleted |
| I762 | code_matlab/functions/plot_fig3.m | rewritten: (a) Eve, (b) LUs; Monte Carlo solid lines with hollow markers (10 dB navy squares, 20 dB red circles), approximations dashed in the same color; four-entry legend in (a) in the order of the curves | I762 |
| I764 | code_matlab/fig4_convergence.m, fig4a_mm_only.m, fig4b_grid.m; results/fig4_convergence.mat, fig4a_mm_only.mat, fig4b_grid_N12.mat, fig4_redesign_numbers.txt | start array `[2, N/2]` (2 x 6 for N = 12); N = 12 parts rerun (100 drops, four parallel parts, `review/rev38_experiments/`) and merged; N = 8 unchanged | I764 |
| - | code_matlab/verify_numbers.m | RAP and Fig. 5(b) checks removed; new checks: five schemes, F(0) of Fig. 4 = FPA objective, Fig. 6 stars (0.17, 0.27–0.35), 1 − α* = 0.18 at 20 dB, lowest Ξ among five schemes, 1.21, proposed highest for all N (tie with the isotropic-AN MA only at N = 4); all 39 yes/no checks pass | rule 3 |
| - | code_matlab/readme.tex/.pdf | rev-38 summary; tables updated (schemes, outputs, figures) | documentation |
| - | manuscript/Figures | regenerated (600-dpi PNG, Octave): fig3a_accuracy_eve, fig3b_accuracy_lu, fig4a_convergence, fig4b_grid, fig5_essr_snr, fig6_an_fraction, fig7a_essr_region, fig7b_essr_antennas, fig8b_essr_kappae; removed fig3a_accuracy_lu, fig3b_accuracy_eve (old order), fig5a_essr_snr, fig5b_an_fraction | figures of this round |
| I746, I761–I767 | review/ISSUES.md | statuses updated; I767 (page budget, 14 printed pages) added | rule 1 |
| - | review/rev38_marked.pdf (new), manuscript/main.pdf, main_preview.pdf | marked build: 14 pages (13.87 pages of content), 0 errors, 0 undefined references, 0 overfull boxes | deliverable |

## Round rev-39a — report on the SNR range of Fig. 5 and the legend, quantity and order of Fig. 3 (report only; main.tex and code_matlab unchanged)

| ID | file:line | What | Why |
|---|---|---|---|
| I768, I769 | review/rev39a_fig5_fig3_report.html (new) | Chinese HTML report: Fig. 5 axis options F0-F3 with print-size gaps and text drafts; Fig. 3 options P0-P4 (legend in both panels, sum vs per-LU rate, panel order) with caption and paragraph drafts; decisions G1-G3 | author request rev-39a |
| - | review/rev39a_experiments/ (new) | preview scripts (stored results only, no simulation) | reproducibility |
| I768, I769 | review/ISSUES.md | rows added | rule 1 |

## Round rev-39 — author decisions on rev-39a (F2, P2) and the rewritten Fig. 3 paragraph; line numbers refer to `manuscript/main.tex` after this round; changes are in red (`\redseven`), rev-38 marks are off

| ID | file:line | What | Why |
|---|---|---|---|
| - | main.tex:58–67 | `\redsix` and `redsixblock` switched off; `\redseven` added in red | only this round is highlighted |
| I769 | main.tex:551–557 | Fig. 3: (a) ergodic sum rate of the LUs (`fig3a_accuracy_lu`), (b) ergodic wiretap sum rate of Eve (`fig3b_accuracy_eve`); caption order "the LUs and Eve", approximations "(21) and (35)"; deleted: "The legend in (a) also applies to (b)." | P2: legends in both panels; LUs first as in Sections III-B and III-C |
| I769 | main.tex:559 | Section III-D paragraph rewritten (LUs first; (21) underestimates the LU sum rate by at most 1.98 bps/Hz (9%) at 20 dB, the gap widens toward M log2(N/(N−M)) = 2.03 bps/Hz because the factor (N−M)/N of the central Wishart approximation makes η_m smaller than the ZF gain by a factor approaching N/(N−M) under dominant LoS; (35) follows the variation with κ, error 0.69 → 0.06 bps/Hz at 20 dB and below 0.17 bps/Hz at 10 dB; cause: the AN-power fluctuations (convexity), not the closed-form means; concluding sentence: most accurate in LoS-dominant channels). Replaced text (rev-38): "Fig.~\ref{fig:acc} compares~\eqref{eq:Rm} and~\eqref{eq:Re} with Monte Carlo estimates of the ergodic rates for random feasible antenna positions, equal LU powers, and an AN power fraction of $q/\Ptot=0.2$, where $\kappa\triangleq\kappa_m=\kappa_{\mathrm e}$ and the other parameters are given in Section~\ref{sec:sim_setup}. As shown in Fig.~\ref{fig:acc}(a), \eqref{eq:Re} underestimates the ergodic wiretap sum rate, and this gap decreases from $0.69$ to $0.06$~bps/Hz as $\kappa$ increases from $-5$ to $20$~dB at $\Ptot/\sigma^2=20$~dB. The gap mainly stems from the mean-value step in~\eqref{eq:Remean} rather than from the closed-form means, since evaluating~\eqref{eq:Remean} with the Monte Carlo means of $X_m$ and $Y$ changes the result by less than $0.1$~bps/Hz. Since the instantaneous wiretap rate is convex in the received AN power $qY$, the fluctuations of $Y$ raise the ergodic wiretap rate above~\eqref{eq:Remean}. These fluctuations have a stronger impact at high SNR, where the AN dominates the noise at Eve, and they diminish as the LoS component of Eve becomes dominant. As shown in Fig.~\ref{fig:acc}(b), \eqref{eq:Rm} remains below the Monte Carlo ergodic sum rate of the LUs, consistent with~\cite{ZhengTCOM2025}, and this gap widens with $\kappa$, as the factor $(N-M)/N$ in~\eqref{eq:eta} becomes more conservative in strong LoS channels." | author request: clear logic, advantages, causes of the gaps (all numbers in verify_numbers) |
| I769 | main.tex:833, 885 | "Fig.~3(a)" → "Fig.~3(b)" (Eve) | new panel order |
| I768 | main.tex:845 | "across the entire SNR range" → "over the considered SNR range"; deleted: "At low SNR, the proposed design performs similarly to the isotropic-AN MA because the system is noise-limited and little power is allocated to AN. As the SNR increases, more AN power is required to suppress the wiretap rate, and steering the AN toward Eve yields a higher ESSR than isotropic AN."; new: "Its gain over the isotropic-AN MA increases from $1.02$~bps/Hz at $10$~dB to $1.40$~bps/Hz at $30$~dB. This is because more AN power is required to suppress the wiretap rate at higher SNR, so that steering the AN toward Eve becomes more beneficial." | F2: Fig. 5 shows 10–30 dB |
| I768 | code_matlab/functions/plot_fig5.m | 10–30 dB drawn, y-axis 8–34, ticks 10:5:30 | F2 |
| I769, I770 | code_matlab/functions/plot_fig3.m, table_legend.m (new) | (a) LUs, (b) Eve; same legend in both panels; legend style selectable ('factorized' default = P2, 'table', 'ellipse', 'single') | P2; legend wording pending (I770) |
| - | code_matlab/verify_numbers.m, replot_all.m, readme.tex/.pdf | checks for 1.02, 1.40, 9%, 1.98, 2.03, 0.17, same trend; panel letters; rev-39 summary | rule 3; documentation |
| - | manuscript/Figures | fig3a_accuracy_lu, fig3b_accuracy_eve (new order), fig5_essr_snr redrawn; fig3a_accuracy_eve, fig3b_accuracy_lu (old order) removed | figures of this round |
| I768–I770 | review/ISSUES.md | I768, I769 fixed; I770 added | rule 1 |
| - | review/rev39_fig3_legend_options.html (new), review/rev39_experiments/ (new), review/rev39_marked.pdf (new), manuscript/main_preview.pdf | legend options for the author's choice; marked build: 14 pages (13.97 pages of content), 0 errors, 0 undefined references, 0 overfull boxes | deliverables |

## Round rev-40 — Fig. 3 legend (L2 without ellipses) and the polished Fig. 3 discussion; changes are in red (`\redeight`), rev-39 marks are off

| ID | file:line | What | Why |
|---|---|---|---|
| - | main.tex:65–70 | `\redseven` switched off; `\redeight` added in red | only this round is highlighted |
| I770 | manuscript/Figures/fig3a_accuracy_lu.png, fig3b_accuracy_eve.png; code_matlab/functions/plot_fig3.m | legend: two entries for the line styles (Monte Carlo, Approximation) in both panels; SNR labels "P_tot/σ² = 20 dB" (above the red pair) and "= 10 dB" (below the navy pair) in the colors of the pairs, placed automatically above/below the curves; no ellipses; the other rev-39 styles and `table_legend.m` removed | author choice L2; ellipses add four closed shapes in a 1.7-in panel while the colors already group the curves; the full symbol avoids reading "20 dB" as κ |
| I769 | main.tex:562–564 | Fig. 3 discussion split into two paragraphs (LUs; Eve) and polished: SNRs named in the first sentence; "slightly" removed; cause of the LU gap stated directly (the central Wishart approximation underlying (22) underestimates the ZF beamforming gain by a factor approaching N/(N−M)); "captures how ... varies with κ"; cause of the Eve error in two sentences (mean-value step, convexity in qY); numbers unchanged. Replaced text (rev-39): the single paragraph "Fig.~\ref{fig:acc} compares the approximations ... where the MAs suppress the wiretap rate by decorrelating the LoS components of Eve and the LUs." recorded in the rev-39 entry above, with these changes: "slightly underestimates ..., by at most $1.98$~bps/Hz ($9\%$) at $\Ptot/\sigma^2=20$~dB, which is consistent with" → "underestimates ... by at most $1.98$~bps/Hz ($9\%$) at $20$~dB, consistent with"; "since the factor $(N-M)/N$ in~\eqref{eq:eta}, introduced by the central Wishart approximation, makes $\eta_m(\bt)$ smaller than the actual ZF beamforming gain by a factor approaching $N/(N-M)$" → "because the central Wishart approximation underlying~\eqref{eq:eta} underestimates the ZF beamforming gain by a factor approaching $N/(N-M)$"; "follows the variation of the ergodic wiretap sum rate with $\kappa$" → "captures how the ergodic wiretap sum rate varies with $\kappa$"; "The closed-form means contribute little to this error, since ... Instead, the error mainly results from replacing the received AN power $qY$ with its mean in~\eqref{eq:Remean}: since" → "This error stems mainly from the mean-value step in~\eqref{eq:Remean} rather than from the closed-form means, since ... Because"; "matter more ... and they vanish" → "are stronger ... and become negligible"; "Hence" → "Consequently" | author request: logic, readability, no defensive wording |
| - | code_matlab/readme.tex/.pdf | rev-40 summary | documentation |
| I770 | review/ISSUES.md | fixed | rule 1 |
| - | review/rev40_fig3_labels/ (new), review/rev40_marked.pdf (new), manuscript/main_preview.pdf | label prototypes and comparison; marked build: 14 pages (13.97 pages of content), 0 errors, 0 undefined references, 0 overfull boxes; verify_numbers: all 41 yes/no checks pass | deliverables |


## Round rev-41a — report on the convergence of MM only (Fig. 4), the AN-power grid, the default Stage-1 grid and an equal-power benchmark (report only; main.tex and code_matlab unchanged)

| ID | file:line | What | Why |
|---|---|---|---|
| I771–I774 | review/rev41a_simulation_issues_report.html (new) | Chinese HTML report: MM only run to 200 iterations and Algorithm 1 to 100 iterations (Fig. 4(a) previews with 50 and 100 iterations, Fig. 4(b) with the converged MM-only reference, text drafts); AN-power grid (code check, sentence draft); lambda/10 vs lambda/4 grid on the Fig. 7 drops with run times; equal-power benchmark (Fig. 5 preview from stored data, check over A, sentence draft); run-time estimates and MATLAB steps; decisions G1–G4 | author request rev-41a |
| - | review/rev41a_experiments/ (new) | scripts, results and comparison figures of the four checks | reproducibility |
| I771–I774 | review/ISSUES.md | rows added (needs-decision) | rule 1 |

## Round rev-41 — Fig. 4 plotting code (author choice on I771); code only: no simulation run, main.tex and the paper's figure files unchanged

| ID | file:line | What | Why |
|---|---|---|---|
| I771 | code_matlab/functions/plot_fig4a.m | x-axis 0-50 iterations (ticks every 10); hollow triangles of Algorithm 1 (and optional MM-only markers) at iterations 0, 5, ..., 50; line and markers drawn as separate objects; assertion that both files hold at least 50 iterations | author choice: more iterations, axis 0-50 |
| I771 | code_matlab/functions/plot_fig4b.m | new optional argument `mmRef` (MM-only reference values for N = 8, 12); legend centering uses it; without it, the previous definition (res.Fmm, stopping criterion with at most 50 iterations) is kept | author choice: MM only after 100 iterations in (b) |
| I771 | code_matlab/fig4_redesign_replot.m | passes the mean MM-only objective after 100 iterations (fig4a_mm_only.mat) to plot_fig4b; if the file holds fewer iterations, (b) is not redrawn and a warning asks for a rerun; numbers file: gap after 50 iterations, MM only after 100 iterations and the grid gaps to it; labels Fig. 3 -> Fig. 4 | consistency of figure and numbers file |
| I771 | code_matlab/fig4a_mm_only.m | res.nIt 50 -> 100 (first 50 iterations unchanged); header and progress output | data for the new reference line; rerun needed in MATLAB |
| I771 | code_matlab/verify_numbers.m | lines "rev-41 ..." listing the values drawn by the new Fig. 4 (gap after 50 iterations; MM only after 100 iterations; 1681-, 3 x 3- and 5 x 5-grid gaps); guarded for 50-iteration files | rule 3 (numbers of the new figure traceable before the text is updated) |
| - | code_matlab/run_all.m; readme.tex/.pdf | comment; rev-41 summary (30 pages) | documentation |
| I771, I773, I774 | review/ISSUES.md | statuses updated | rule 1 |
| - | review/rev41_fig4/ (new) | previews of the new Fig. 4 at paper size (plotting only; (b) uses the rev-41a check data, identical seeds and code path), current-vs-new comparison, numbers file | author review |
| I771 | code_matlab/results/fig4a_mm_only.mat | regenerated by fig4a_mm_only(default_params()) with res.nIt = 100 (Octave, 363 s + 440 s); the first 50 iterations equal the previous file and all 101 values equal the rev-41a check run (max difference 0); MM only after 100 iterations: 19.920 (N = 8), 22.614 (N = 12) | data for the rev-41 Fig. 4(b); fig4_redesign_numbers.txt, readme note and the zip package not yet updated |

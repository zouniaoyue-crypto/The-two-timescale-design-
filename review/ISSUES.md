# Issues (shared state) — merge of 01_original (Claude) and 02_revised (GPT/Codex)

Sources: v1 = `CLAUDE_COMPARISON/01_original` (= this branch before the merge), v2 = `02_revised`,
S = `review/SEED_ISSUES.md`. Status: open / fixed / kept / needs-decision / unverified.
Evidence key: D = derivation, C = code, R = results file, P = reference PDF, X = executed check.

| ID | Sev | Location | Finding | From | Evidence | Decision | Status |
|---|---|---|---|---|---|---|---|
| I1 | H | III-B/C, App. B | Lemma 1, Prop. 1, Lemma 3 assert "≈"; Lemma 1 restates a known result | S-B1/B2, both | CLAUDE.md math style | Lemma 1 → cited derivation; Prop. 1 states only exact properties; App. B lemma → derivation | fixed |
| I2 | M | III-C | Moment replacement was motivated by *conditional* concentration only; unconditional variances add κ_e²Var{X̄}, κ_e²Var{Ȳ}; replacement is neither upper nor lower bound | v2 | D (law of total variance; log concave in X, convex in Y) | concise correct justification, accuracy shown in V-B | fixed |
| I3 | L | III-C | Asymptotic exactness needs linearly independent LoS vectors of the LUs | v2 | D, App. B proof | state condition | fixed |
| I4 | L | III-B | Separate the exact Jensen bound from the central-Wishart replacement | v2 | D | adopt (inline) | fixed |
| I5 | M | Rem. 2 | M=1: exact X̄₁+Ȳ=N; approximations deviate by κ(C/N−1)/((κ+1)((N−1)(κ+1)+1)), \|·\| ≤ κ/(κ+1)² ≤ 1/4 | v2 + own bound | D (verified algebra) | identity X̄₁+Ȳ=N + exact residual (c₁−1)/((N−1)(κ₁+1)+1) ∈ [−1/4,1/4]; (28) written as affine in c₁ | fixed |
| I6 | L | IV-B | "t̂ₙ typically lies in the basin of a global optimum" / "basins densely sampled" unsupported; F is rational in the phase terms | S-B8, v2 | D; X grid check | reword; cite grid-refinement check | fixed |
| I7 | L | IV-B/C, Alg. 2 | Stopping tests in code use increase/max{1,\|F\|}, text says "fractional increase" | v2 | C (ao_optimize, position_sweep) | align text | fixed |
| I8 | M | IV-C | State objective-value convergence only (no stationarity/global optimality) | S-B4, v2 | D | one clause | fixed |
| I9 | L | V | Δ is an offset in (θ,φ) coordinates, not a physical angle | v2 | C gen_scenario | call it "AoD offset", relabel Fig. 7(a) | fixed |
| I10 | L | V-A | "\|h̄₁ᴴḡ\|/N exceeds 0.94 for the FPA" | v1 | X needed | kept: min over the 100 drops is 0.9439 (verify_numbers.m) | fixed |
| I11 | L | V-A | Fig. 3 uses 10⁴ samples (code), text says 5×10³ for all | v2 | C fig3_accuracy | fix | fixed |
| I12 | L | V-A | AS ranks subsets with a 21-point q grid, refines only the winner | v2 | C as_select | describe | fixed |
| I13 | L | V-A | standard error 0.5% → 0.55% (0.113 bps/Hz) | v2 | R fig5_snr | recompute | fixed |
| I14 | M | all | Exotic/duplicate glyphs ς ϖ ϑ ϱ Υ oₘ, two epsilons, Q/W/G/c/Lₙ/Δ/μ/P_I clashes | S-C1–C9, both | text | rename (see CHANGELOG) | fixed |
| I15 | M | Abstract/Intro | Abstract chronological with "Since…" clause (v1) / hedged, list-like (v2); contributions must start "In this paper"; own-voice sentences | S-F2/F3, CLAUDE.md | text | rewrite (third version) | fixed |
| I16 | L | V-H | "ESSRs of all the schemes increase by at most 1.6" also covers w/o AN (13.3 increase) | v2 | R fig5_snr | "all schemes with AN" | fixed |
| I17 | L | Refs | Chen et al.: published in IEEE TWC 2026 (DOI 10.1109/TWC.2026.3688454 verified; vol./pages from v2 not verifiable) | v2 | lookup (OpenAlex) | cite with DOI, no unverified pages | fixed |
| I18 | L | II-B | [15] senses Eve's direction; it does not assume known statistical CSI | own | P chen.txt | cite [13] for the assumption, [15] in footnote | fixed |
| I19 | L | II-A fn. | i.i.d. NLoS at D_min ≥ λ/2 is an idealization, not implied by spacing | S-B7, v2 | D | concise wording | fixed |
| I20 | L | II-C | "an achievable ergodic secrecy rate" wording | S-B3 | text | adopt | fixed |
| I21 | L | (P3) | F ≤ approximate ESSR at any iterate (x ≤ [x]⁺) | v2 | D | one clause | fixed |
| I22 | L | V-B | quantify Eve-rate accuracy (max abs. error) | v2 | R fig3_accuracy | recompute | fixed |
| I23 | L | code | plot_fig7 scheme lookup by name; evaluate_schemes feasibility asserts; search1d keeps best of both grids | v2 | C, X | adopt (no output change) | fixed |
| I24 | — | v2 text | numerical-failure thresholds, rank-deficient policy, implementation-complexity caveats, repeated "does not establish" hedges, verbose Alg. 1/2 | v2 | — | reject (not paper content / over-hedging) | kept-v1 |
| I25 | L | V-G | EP benchmark positions: MM on Σ[·]⁺ uses the currently positive terms (minorizer) | v2 | C position_sweep plus-flag | one clause | fixed |
| I26 | L | V-C | "converges within about 15 iterations" vs curves flat after a few | S-D1, v2 | R fig4 itStop | "average curves achieve 99% of their total increase within 15 iterations" (10–15 over the 4 settings) | fixed |
| I27 | L | V-E | sparse FPA vs rate-oriented at N = 12 | S-D2 | R extra_num_antennas | "for N ≥ 14": paired differences +0.11 (SE 0.20) at N=12, +0.32 (SE 0.19) at N=14, +0.44 at N=16 | fixed |
| I28 | L | V-G | 20-dB PA numbers not plotted in Fig. 7(b) | S-D3 | R fig7_pa_hetero | "(not shown)" | fixed |
| I29 | L | V-F | M=1 rate-oriented keeps the UPA initialization | S-D5 | C rate_oriented_positions | state | fixed |
| I30 | L | (23),(47) | punctuation of displays | S-D6 | text | scan of all displays: each ends with , or . unless the sentence continues | fixed |
| I31 | L | IV-C | "less than one third of the shortest phase period" → ‖a_j−a_i‖ ≤ 2 gives at most one fifth | S-B6 | D (‖a‖ ≤ 1) | adopt | fixed |
| I32 | L | format | Index Terms alphabetical; "w.r.t." → "with respect to"; "widely studied … [18]" | S-F1/F4/F5 | text | adopt | fixed |
| I33 | — | V-H | small table for robustness numbers | S-D4 | conflicts with Round-12 decision to remove tables | keep text; obsolete: Sec. V-H removed in rev-4c (I70) | closed |
| I34 | — | V | new simulations E1–E6 | S-E/G2 | — | not added | needs-decision |
| I35 | — | Intro | novelty search 2025–2026 | S-A2 | OpenAlex rate-limited (HTTP 429) | searched in rev-5a/5b (arXiv, Crossref, web): no two-timescale secure MA design found; closest works [13]–[15] cited | fixed |
| I36 | — | figures | vector PDF figures | S-D7 | — | PNG kept unless export verified | needs-decision |
| I37 | L | Rem. 2, (28) | splitting (28) over two lines pushed one reference to p. 15; one-line form had its number on a separate line | own | D (algebra), X (2×10⁵ random cases) | equivalent one-line form d = A(N + 1/(κ₁+1) − c₁) | fixed |
| I38 | L | Rem. 3, (29) | equation number pushed to its own line | own | layout | two-line align | fixed |
| I39 | M | V-B | gap between actual and approximate ESSR at 20 dB stated as 1.53–1.77; recomputed 1.5245 (AS) – 1.7650 (proposed) | own (recomputation) | R fig5_snr.mat (essr, F) | 1.52–1.76 | fixed |
| I40 | L | V-A | grid-halving result (0.01%) not reproducible from the repository | own | X | extra_grid_check.m + results/extra_grid_check.mat (20.6009 → 20.6032 bps/Hz, +0.011%) | fixed |
| I41 | L | code, readme | comments/readme cite drifting equation numbers, Lemma 1/Prop. 1, varsigma, global search, I_max/I_in/I_b, ε_e, d_g; Fig. 3 legend names Lemma/Proposition; Fig. 7 axis labels | own | grep, .aux mapping | labels in comments; readme renumbered from main.aux; Figs. 3 and 7 replotted from stored results | fixed |
| I42 | L | readme | "approximate ESSR is a conservative estimate" overclaims | own | D (I2) | "lower in all tested cases; not a bound in general" | fixed |
| I43 | L | code | no script maps Section V numbers to results files | CLAUDE.md rule 3 | X | verify_numbers.m (prints recomputed value next to each number in the text) | fixed |
| I44 | L | layout p. 11 | Underfull \vbox (badness 10000): about 5 pt extra paragraph gap below Figs. 5–6 | own | main.log | cosmetic, accepted | open |

## Round rev-4 (logical flow and writing quality; no change to equations, numbers, assumptions or citation meaning)

Target journal limits (official TCOM "Policies and Guidelines" page, read 2026-11-05): abstract 75–200 words,
up to five keywords, regular papers at most 13 double-column pages (10 pt, 1-inch margins, everything included),
revised papers at most 16 pages; manuscripts significantly exceeding the limits are returned before review.

| ID | Sev | Location | Finding | From | Evidence | Decision | Status |
|---|---|---|---|---|---|---|---|
| I45 | H | Abstract | 260 words (limit 200); opens with a motivation sentence; ZF and ESSR acronyms defined but not reused; algorithm sentence is an "and"/"such that" chain; proof detail (conditional independence) is a justification | TCOM, supervisor template | word count | rewritten to 190 words: scope (where-clause) → problem → solution step + insight → algorithm with guarantee → results; independence moved to the introduction | fixed |
| I46 | M | Index Terms | six keywords (limit five) | TCOM | — | "secrecy rate" dropped (covered by physical layer security) | fixed |
| I47 | M | Intro | P1 (315 words) mixed PLS background, MA technology and MA-PLS works; P3 (346 words) packed analysis, algorithm and results; insight sentence repeated the abstract | supervisor flow | word count | five paragraphs: background → MA-PLS works and their limitation → two-timescale works and gap → analytical contributions → algorithm and results; insight now contrasts with the rate-oriented design | fixed |
| I48 | L | Intro | tense and parallelism ("were optimized" vs "has been derived"); redundant "maximize the ergodic sum rate" twice | own | text | present perfect for recent works; parallel "for a downlink ... and for an uplink ..." | fixed |
| I49 | L | II-B | protocol forward-references (p, q) with "(see Section III-A)"; "g̃ is never available" without saying what g̃ is | own | text | "(p, q) specified in Section III-A"; "the NLoS component g̃ of Eve" | fixed |
| I50 | L | II-D | sentence "Here, (9b) must hold for every realization of H(t)" repeats the "∀H(t)" in (9b) | own | text | removed | fixed |
| I51 | L | II–III | "short-timescale" (text) vs "small timescale" (Fig. 2) | own | grep | "small-timescale" everywhere | fixed |
| I52 | M | III-C | one paragraph mixed the interpretation of Lemma 1 and the approximation step; dangling participle "Substituting them..., the rate is approximated"; italic Eve subscript in ξ_m, ψ definitions; "existing approximations" uncited | own | text | two paragraphs; "we approximate"; \kappa_{\mathrm e}; cite [16], [19] | fixed |
| I53 | L | II-A, III-C, IV | "Since" used for new reasons | supervisor rule | text | "Because" for new reasons (4 places) | fixed |
| I54 | L | Remark 1, II-C | long sentences; an ambiguous "which" introduced in II-C | own | text | split; explicit "This worst-case model" | fixed |
| I55 | L | IV-B | "Since F is a rational function ..., the grid spacing is verified numerically" leaves the logical link implicit | own | text | "is not guaranteed analytically and is verified numerically" | fixed |
| I56 | L | V-A, V-E, V-G | long AS sentence; "AS" ambiguous in V-E (two AS variants); fading spread S defined after its use | own | text | split; "AS with the compact candidate array"; S defined in the first sentence of V-G | fixed |
| I57 | L | Fig. 5 caption | caption style differs from Figs. 6–7 | own | text | "(a) ESSR and (b) ... versus ..." | fixed |
| I58 | L | Conclusion | "and" chain of three verbs; "converges monotonically and quickly" is a simulation observation, not the guarantee | own | text | two clauses; "its objective value is guaranteed to converge" | fixed |
| I59 | L | References | [22] Horn and [23] Ngo numbered out of order of first citation (IEEE requires order of first citation) | own | script | bibitems swapped | fixed |
| I60 | L | naming | "rate-oriented design / rate-oriented two-timescale MA design / rate-oriented MA design" | own | grep | "rate-oriented MA design" in prose, "rate-oriented MA" as benchmark name | fixed |
| I61 | H | whole paper | 14 IEEEtran pages (last page about 1.9 columns) vs TCOM limit of 13 pages; tightening alone saves only lines because Figs. 3–7 are anchored to pp. 10–12 | TCOM | build | options: smaller figure panels, Appendix C to supplementary material, shorter Remarks/Sec. V-G–V-H, smaller Fig. 1; advisor (rev-4c): up to 15 pages are acceptable, content is not compressed to meet 14 | fixed |

## Round rev-4b (sentence-level language pass; equations, numbers, citations and labels unchanged)

| ID | Sev | Location | Finding | From | Evidence | Decision | Status |
|---|---|---|---|---|---|---|---|
| I62 | M | whole text | clustered template cues: "i.e.," ×39, "Hence," ×22, "Moreover," ×13, "In contrast," ×11, "Based on" ×8, "The reason is that" ×3, "This result verifies/confirms" ×2, "affordable" ×3 | humanizer pattern catalog | counts | transitions carried by the logical relation (because/since/so that/therefore inside the clause); counts now 13/4/2/1/0/0/0/0 | fixed |
| I63 | L | III-C, Remark 1, Remark 2 | "respectively" pairing of two variance conditions hard to parse; "i.e." used to equate a quantity with its interpretation | own | text | each variance stated with its own condition; mechanisms written as cause → effect ("a smaller c_m reduces the leakage ...") | fixed |
| I64 | L | IV-B, V-B–V-H | verbs stronger or vaguer than the evidence: "closely matches ... accurately captures", "verifies the AN-saving effect", "significantly improves" (statistical connotation), "tailored to the AoDs", "highly oscillatory ... numerous local maxima" | humanizer claim-strength rule | text | "agrees ... within maximum absolute errors of", "is consistent with", "substantially improves", "optimized for the assumed AoDs", "oscillates on the scale of a wavelength and has many local maxima" | fixed |
| I65 | L | Introduction | "promising means", "considerably less AN power" | pattern catalog | text | intensifiers removed | fixed |
| I66 | L | IV-C, Conclusion, App. B | stock phrasing ("Note that this guarantee ...", "is an important direction for future work", "Note that these are ...") | pattern catalog | text | direct statements | fixed |

## Round rev-4c — advisor's annotated PDF (67 comments) and Part I simulation questions

| ID | Sev | Location | Finding | From | Evidence | Decision | Status |
|---|---|---|---|---|---|---|---|
| I67 | H | V-E, Fig. 6(b) | AS curve stopped at N = 10 (exhaustive search infeasible for N ≥ 12) | advisor (Part I-1) | C as_select.m; nchoosek(32,16) = 6.0e8 | swap search (greedy-removal + 4 random starts, pairwise exchanges) for N ≥ 12, same metric; validated against the exhaustive search for N ≤ 10 on the 100 drops (extra_as_swap_check.m); complete curve | fixed |
| I68 | M | V-F, Fig. 7(a) | rate-oriented MA not drawn for M = 1; is the AoD-offset study needed? | advisor (Part I-2) | R extra_single_user.mat (rate-oriented = FPA exactly) | study kept (it defines the challenging case and is the only evidence for the single-LU gain); rate-oriented MA drawn for M = 1, coincidence stated in caption and text | fixed |
| I69 | M | V-G, Fig. 7(b) | two SNR families (0/10 dB) cluttered; meaning of "fading spread" unclear; purpose of the study not stated | advisor (Part I-3, comment 65) | R extra_pa_spread_10dB.mat, fig7_pa_hetero.mat | 10 dB only; S defined as the large-scale fading spread of the LUs (β_e = 0 dB); purpose and setting stated; 0/20 dB gains quoted in the text | fixed |
| I70 | M | V-H | text-only robustness subsection without figures | advisor (Part I-4, comment 67) | — | removed; scripts and results kept as supplementary (run_all.m, SUPPLEMENTARY flag) | fixed |
| I71 | M | Abstract | insight packed into a where-clause; "with guaranteed convergence"; ambiguous "with less AN power and fewer antennas"; comma before "subject to" | advisor (comments 1–5) | text | rewritten | fixed |
| I72 | M | Introduction | citations [1]–[3] read as support for cryptography; fluid antennas; "Under fast fading"; long two-timescale sentence; logic of the ZF-approximation/single-user sentence; long contribution and simulation summaries | advisor (comments 6–23) | text | rewritten | fixed |
| I73 | M | Introduction | "movement delay and energy consumption" not supported by the cited abstracts ([16] states "high operational complexity") | advisor (comment 11) | arXiv abstracts of [16], [17], [6] | reworded to the supported claim; optional new reference on antenna movement time (arXiv:2503.18547) proposed, not added | needs-decision |
| I74 | H | II-D, III-A | coined "small-timescale policy" 𝒲 ≜ {w_m(H(t)), Σ(H(t))}; functional notation not used later | advisor (comments 32, 37, 38, 41–44, 46) | text | removed; (P1) optimizes {w_m}, Σ with ∀H(t); ZF-AN introduced as a design choice | fixed |
| I75 | M | III-B, III-C, App. B | breve matrix Ȟ (uncommon) | advisor (comment 48) | D | removed: H(t) = (L(t) + H̃)B^{1/2}; Wishart step written with H(t); App. B sets B = I without loss of generality (w̄_m, P⊥ invariant to column scaling); β̃_m defined like β̃_e | fixed |
| I76 | M | II-B, Fig. 2 | protocol logic; "which"/"over which"; (p, q) used before definition (text and Fig. 2); overhead sentence | advisor (comments 26–30) | text | rewritten; Fig. 2 labels without p, q | fixed |
| I77 | M | II-A, II-C | N ≥ M + 1 clause; LoS phase sentence; signal model sentence; y_m and y_e inline; footnote 1; coding over CIs | advisor (comments 24, 25, 31, 33–36) | text | displayed (5) and (7); footnote removed; rewritten | fixed |
| I78 | M | II-D | difficulty paragraph style | advisor (comments 39, 40) | text | rewritten | fixed |
| I79 | M | III-A | logic and readability of the ZF-AN restriction | advisor (comments 41–46) | text | motivated by the missing CSI of Eve; restriction and lower bound stated | fixed |
| I80 | M | III-B, III-C | symbols, layout and logic of the rate derivations | advisor (comments 47, 49) | text | Jensen → Wishart → (20) in sequence; Lemma 1 discussion shortened | fixed |
| I81 | M | III-D/E, IV-A | three consecutive remarks; Remark 3 (equal power) read as an exception before (P3); [·]⁺ sentence about EP; Remark 4 | advisor (comments 50, 51) | text | new Sec. III-D "Secrecy Mechanisms of the MAs" (1)–3) run-in paragraphs) before (P3) in III-E; equal-power case declared as insight only; EP [·]⁺ moved to V-G; Remark 4 as text | fixed |
| I82 | L | IV | structures paragraph; η_e,m sentence; KKT proof; "(Algorithm 1)"; (P3.2) difficulty; long MM sentence; O(M²) sentence; grid-spacing sentence read as failure; Hessian bound vs backtracking | advisor (comments 52–62) | text, Beck2017 | rewritten; backtracking kept and justified (a global Hessian bound is loose for the composite F) | fixed |
| I83 | L | V-C | "99% of their total increase" | advisor (comment 63) | R fig4_convergence.mat | "converges within about 15 iterations" | fixed |
| I84 | L | III-D, IV-B | index j coincides with the imaginary unit in the LoS correlations | own | text | indices (i, k) | fixed |
| I85 | L | References | WongTWC2021 uncited after the fluid-antenna clause was deleted | advisor (comment 9) | text | bibitem removed; numbering re-checked | fixed |

## Round rev-5a — referee-style review (`review/referee_report_rev5.pdf`; no manuscript changes)

Comment numbers refer to the report; all items await the author's decision.

| ID | Sev | Location | Finding (report comment) | Evidence | Proposed action | Status |
|---|---|---|---|---|---|---|
| I86 | H | V-F / II-B | no evidence of robustness to errors in Eve's statistical CSI after V-H removal (C1) | R extra_eve_aod_error.mat | figure or 2–3 sentences | kept (author: not adopted in rev-5b) |
| I87 | H | V-D, Figs. 5, 6(b), 7(a) | strongest benchmark (region-wide AS, 19.34 vs 20.75) absent from headline comparisons (C2) | R fig6_region, extra_as_region | add region-wide AS everywhere; quote gain over strongest benchmark | kept (author: not adopted in rev-5b) |
| I88 | H | V-B | design quality of surrogate (35) shown only indirectly (C3) | — | rank-consistency check; stochastic baseline optional | kept (author: not adopted in rev-5b) |
| I89 | H | Introduction | novelty positioning; AN-aided MA works; comparison table (C4) | web search (to verify) | table + approved references | fixed (rev-5b): novelty vs [15] (Xie) and [17] (Zheng) explicit; AN-aided MA works [13] (Tang, TCOM 2025) and [14] (Cheng, arXiv) added after verification; no table (author) |
| I90 | H | III-C, App. B, Fig. 3 | unproven asymptotic claim; heuristic trace calibration; relative errors (C5) | D, R fig3_accuracy | reword; report relative errors | kept (author: not adopted in rev-5b) |
| I91 | M | III-A | isotropic AN despite known LoS direction of Eve (C6) | D | justify; benchmark optional | fixed (rev-5b): one justification sentence in III-A (isotropic AN needs no knowledge of Eve; focus on positions); no benchmark (author) |
| I92 | M | V | ESSR vs Rician factor and vs M missing (C7) | — | new simulations | kept (author: not adopted in rev-5b) |
| I93 | M | V-A | parameter table and itemized benchmarks (C8) | text | restructure | fixed (rev-5b): V-A split into setup / algorithm / evaluation paragraphs; benchmarks itemized; AS swap search in a footnote; no table (author) |
| I94 | M | Figs. 3–7 | readability, captions, confidence (C9) | figures | replot selectively | fixed in part (rev-5b): Fig. 4 axis 0–30; Fig. 5(a) zoom inset; Fig. 6(a) one AS; AS = swap search in all figures; Fig. 7 split (M = 3, M = 1) + new Fig. 8; captions with key parameters. Fig. 3(a) axis and confidence bands not adopted (author) |
| I95 | M | whole text | "Hence" ×18, "Since" ×37, mechanism sentence ×6 (C10) | counts | reduce | fixed (rev-5b): "Hence" 18 → 5; mechanism sentence in Sec. V replaced by references to Sec. III-D |
| I96 | M | III-C | paragraph after Lemma 1 (C11) | text | three sentences | fixed (rev-5b): paragraph after Lemma 1 restructured (main step → accuracy condition → asymptotic exactness → not a bound); claim kept with its condition |
| I97 | M | V-E, V-G | results mixed with implementation details (C12) | text | move details | fixed (rev-5b): AS search to V-A footnote; EP [·]⁺ detail to a V-G footnote; results paragraphs start with the figure |
| I98 | M | II-B | movement time / pilot overhead (C13) | text | one sentence | kept (author: not adopted in rev-5b) |
| I99 | L | V-A | Δ in coordinate space (C14) | text | report physical separation | kept (author: not adopted in rev-5b) |
| I100 | L | Introduction | contributions explicit (C15) | text | author decision | fixed (rev-5b): "First/Second/Third" contributions; one-sentence outline |
| I101 | L | III-D, V | terminology/notation consistency (C16) | text | define ρ_m once; Θ_m symbol | fixed (rev-5b): ρ_m(t) (normalized LoS correlation between Eve and the m-th LU) defined in III-D and reused; WF auxiliary ρ_m(ν) → μ_m(ν); Θ_m → Ξ_m; P⊥ without (t); F convention stated; N_bt → N_δ |
| I102 | L | Introduction | uncited claim; double "however" (C17) | text | cite; "By contrast" | fixed (rev-5b): claim merged with the separability sentence and cited to [2], [6] (Hu et al., SPL 2024, Sec. I; moved to [6]); second "however" → "By contrast" |
| I103 | L | Lemma 1 | variances only qualitative (C18) | text | move to App. A | fixed (rev-5b): Lemma 1 keeps means and independence; variances in App. A |
| I104 | L | Alg. 2 | acceptance test reason (C19) | text | one clause | kept (author: not adopted in rev-5b) |
| I105 | L | IV-C | dominant complexity term, run time (C20) | text | add | kept (author: not adopted in rev-5b) |
| I106 | L | V-D | "as predicted by (33)" (C21) | text | "consistent with" | fixed (rev-5b): "which is consistent with (33)" |
| I107 | L | VI | generic conclusion (C22) | text | quantitative takeaway + limitation | kept (author: not adopted in rev-5b) |

## Round rev-5b — author's selection of the rev-5a comments

The author selected comments 4, 6, 8, 9 (Fig. 4, Fig. 5(a), Fig. 6(a), Fig. 6(b), Fig. 7, captions), 10, 11, 12, 15, 16, 17, 18,
and 21 (statuses above). Comments 1, 2, 3, 5, 7, 13, 14, 19, 20, and 22 are not adopted; no comparison or parameter table.

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I108 | L | Figs. 5–7 | AS used the exhaustive search for N ≤ 10 but the swap search for N ≥ 12 (Fig. 6(b)) | C as_select.m | swap search for all N (`asMaxSubsets = 0`); AS re-run with `rerun_as_swap.m` on the same drops and channel samples; exhaustive search kept only for the validation in the footnote | fixed |
| I109 | L | figures (Octave) | first figure after `close all` was shifted down by 0.27 in (qt canvas includes the tool bar), cutting the x-label | X (PNG row scan) | `new_figure.m`: MenuBar/ToolBar none | fixed |
| I110 | L | Fig. 5(a) | 15–25 dB inset would not magnify (curves rise ≈10 bps/Hz over the window) | X prototype | inset at 20 ± 0.5 dB (≈5–6× vertical magnification), window marked in the main axes | fixed |


## Round rev-5c — simulation section: Fig. 7 and figure formatting (author's request)

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I111 | M | V-F, Fig. 7 | the two panels of Fig. 7 overlap in content: at Δ = 0.1 rad the M = 3 panel repeats the default point of Figs. 5–6, whereas the M = 1 panel is the only evidence for the single-LU claim (abstract, introduction, Sec. III-D, conclusion) | R extra_single_user.mat, extra_angle_offset.mat | keep the M = 1 panel as a single-column Fig. 7 (rate-oriented MA = FPA, gain only from Eve-aware positioning: 9% / 79% / 33% at Δ = 0.02 / 0.2 / 0.5 rad); M = 3 trend in one sentence (2.4% / 14.8% / 10.7%); numbers in verify_numbers | fixed |
| I112 | M | Figs. 3–8 | legends, in-plot labels, and the Fig. 5(a) inset at 7 pt and tick labels at 8 pt, below the IEEE guidance ("approximately 9–10 point when viewed at full size"); Fig. 5(b) used Octave's built-in legend (different style); fixed legend widths overlapped the text at larger fonts; PNG headers recorded 72 dpi | IEEE Author Center (journal graphics: resolution and size, file formatting) | all text 9 pt; every panel 3.5 × 2.6 in (one column; two panels per double-column figure); legends sized from the Times font metrics (place_legend.m, text_width.m); 600 dpi recorded in the PNG headers | fixed |
| I113 | L | Fig. 5(a) | "Proposed w/o AN" as a sixth legend entry widened the legend over the curves | X (layout) | direct label next to the curve (IEEE: direct labels are preferred to keys) | fixed |

## Round rev-6 — synchronization with the reference version v7 (`main_revised_v7.tex`, author-supplied)

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I114 | — | Secs. I–IV, VI, appendices, preamble, bibliography | merge the reference v7 (built on rev-5c) into main.tex | diff vs rev-5c | adopted except: ZF notation (reference: f_m) kept as \wb_m (author); Section V text kept as in rev-5c (author: no rewriting of the simulation section) | fixed |
| I115 | M | Sec. V (V-B, V-D, V-G) | four cross-references in Sec. V pointed to labels removed by the reference (eq:esrapprox, eq:alphastar, prop:wf ×2) | build (undefined references) | replaced by the reference's own wording only at these four places; all other Sec. V edits of the reference listed in review/review_report.txt for decision | fixed (build) |
| I116 | — | bibliography | five new entries from the reference: ChenArxiv2025EE (arXiv:2501.10694), YuArxiv2025 (arXiv:2507.05784), ZhuArxiv2024NF (arXiv:2409.19316), YanArxiv2025 (arXiv:2502.20856), Liang2008 (DOI 10.1109/TIT.2008.921678) | arXiv / OpenAlex lookups | all verified (title, authors, year); Liang2008 volume/pages not independently checked | fixed |

## Round rev-6b — Stage 2 review (read-only; see `review/review_report.txt`; every item awaits the author's approval)

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I117 | — | Sec. V (V-A to V-F) | reference v7 also edited Sec. V in 10 places (not synced, per the author's instruction) | report S-3 a–j | author: follow the recommendations for a, b, c, d, f, g, h, i, j; e not adopted (L-6 wording instead) | fixed (rev-6c) |
| I118 | M | Fig. 5(a); main.tex:605 (last sentence); plot_fig5.m:3-4,14,20-23 | "Proposed w/o AN" changes the power allocation (q = 0), contradicting V-A (line 571), is not a listed benchmark, not in the legend | report M-1 | approved (author) | fixed (rev-6c) |
| I119 | M | main.tex:607 (V-D) | "allocates much less power to the AN than all the benchmarks" is false at 0–5 dB (5 dB: 0.039 vs AS 0.004, FPA 0.028) | results/fig5_snr.mat | approved (author) | fixed (rev-6c) |
| I120 | M | main.tex:613 (V-E) | "sparse FPA outperforms the rate-oriented MA for N ≥ 14": curves cross between N = 10 and 12; resolved only at N = 16 | results/extra_num_antennas.mat (paired SEs) | approved (author) | fixed (rev-6c) |
| I121 | M | main.tex:361 (Prop. 1), 681 (App. B) | glyph ϰ (\varkappa) next to κ_m (same sentence) | notation rules | approved (author) | fixed (rev-6c) |
| I122 | Fig | Figs. 3–8 | raster PNG (Octave, gAMA/cHRM chunks → gray panel background); legends force headroom; no confidence bars | pdfimages; renders | approved (author); option chosen for (3): paired-SE sentence in V-A | fixed (rev-6c); vector PDFs need a MATLAB run (replot_all); the "gray background" of the report was a pdftoppm downsampling artifact, not a file defect |
| I123 | Fig | Fig. 1 (main.tex:94-171) | null-space AN and AoD offset Δ not drawn; Eve not next to LU 1 | render | not approved (author) | closed (no change) |
| I124 | Fig | Fig. 2 (main.tex:196-216) | timescale of the variables not shown; 7-pt font | render | approved (author); quantities named in words, since p, q, w̄_m, P⊥ are defined only in Sec. III-A | fixed (rev-6c) |
| I125 | Fig | Fig. 3 (plot_fig3.m) | Eve curves compressed at the bottom; different legends; polyline closed forms | render | not approved (author) | closed (no change) |
| I126 | Fig | Fig. 5 (plot_fig5.m) | inset (19.5–20.5 dB) shows interpolation only; unresolved ordering; 5-dB grid misses the AN onset | plot_fig5.m:38; fig5_snr.mat | not approved (author); inset moved only because the y-range changed (F-0) | closed (no change) |
| I127 | Fig | Fig. 6 (plot_fig6.m) | duplicate legends at different positions; wasted y-range; overlapping benchmarks | render | not approved (author); shared legend and y-ranges done under F-0 | closed (no change) |
| I128 | Fig | Fig. 7 (plot_fig7.m) | no sample at Δ = 0.4; legend headroom; annotation duplicates legend | extra_single_user.mat | approved (author): (a) Delta = 0.4 added; (b) annotation removed, both legend entries kept | fixed (rev-6c) |
| I129 | Fig | Fig. 8 (plot_fig8.m) | markers ◇/▽ reused with other meanings; "Proposed PA" vs "Proposed" | render | approved (author): (a) only | fixed (rev-6c): (a); (b), (c) not approved |
| I130 | L | main.tex:343 | overbar means LoS (h̄, ḡ, H̄, X̄, Ȳ) and unit norm (w̄_m) | notation | not approved (author) | closed (no change) |
| I131 | L | main.tex:76 | [YuArxiv2025] states neglected movement latency, not outdated CSI | citation check | approved (author); source checked: "these investigations" are MA-enabled PLS works | fixed (rev-6c) |
| I132 | L | main.tex:78 | [ZhuArxiv2024NF] partly verbatim (instantaneous-CSI beamforming not found verbatim) | citation check | approved (author): check only | closed: [ZhuArxiv2024NF] Sec. III-D states it verbatim; no change |
| I133 | L | bibliography (Liang2008) | volume/pages not independently checked | DOI lookup | not approved (author) | open: author to confirm volume/pages |
| I134 | L | main.tex:42 | \revisionmarktrue: 24 red \rev{} passages | build | not approved (author) | open: switch off for the clean version |
| I135 | L | main.tex:601 (V-C) | convergence wording understates speed (≥ 95.8% of the increase within 3 iterations) | fig4 data | approved (author) | fixed (rev-6c) |
| I136 | L | main.tex:613 (V-E) | N = 8 proposed vs N = 16 rate-oriented MA: +0.23 bps/Hz (1.1%), resolved | extra_num_antennas.mat | approved (author) | fixed (rev-6c) |
| I137 | L | main.tex:607 (V-D) | α* explains the saturation level, not the increase with SNR | (32) | not approved (author) | closed (no change) |
| I138 | L | main.tex:624 (V-F) | sparse-FPA dip at Δ = 0.3 and AS > sparse FPA at Δ = 0.5 unexplained | extra_single_user.mat | approved (author) | fixed (rev-6c) |
| I139 | L | notation.tex:45 | unused macro \sbe | grep | approved (author) | fixed (rev-6c) |
| I140 | L | code comments (default_params.m:46, scheme_style.m:16, fig_palette.m:11,13; "Section V-H" in 6 files) | stale figure/section references | grep | not approved (author) | closed (no change) |

## Round rev-7 — revision plan for the solution method and the simulation section (`review/revision_plan_rev7.md`; decisions in `review/rev7b_d1_report.md` §4)

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I141 (D1) | — | Sec. IV-B (Stage 2) | MM with descent-lemma minorizer and backtracking vs. Zheng et al.'s MM–SCA with closed-form curvature and CVX | plan §1–2; rev7b report §1 (10 drops, 20 dB): S1-Zheng = S0 within noise (+0.017 ± 0.040 bps/Hz), 2.6× MM iterations, 16× run time; without Stage 1: S0 −3.8%, S1-Zheng −5.2% | S2 ruled out (author); **S0 kept** (selected under the author's delegation, rev-7b) | fixed (rev-7c/7d) |
| I142 (D2) | M | Sec. III-D, IV-A, IV-B, V-B | derivation depth (a)–(e) | plan §3; rev7b report §2 | (a) finite termination and bounded δ_n in IV-B (no explicit constant); (b) brief remark in III-D 2); (c) displayed stationarity condition of q⋆ in IV-A, general α⋆ in III-D 3), prediction in Fig. 5(b); (d) one sentence in V-B from extra_mm_compare; (e) skipped | fixed (rev-7c/7d) |
| I143 (D3) | M | Sec. V-A, V-F, Fig. 7 | AoD offset Δ | plan §4; extra_random_eve_M3 (+10.2% over the rate-oriented MA, stored) | option C (author): Δ sweep (Fig. 7) and V-F removed, default scenario kept; random-Eve sentence (M = 3) kept, rerun with the new suite and sample size | fixed (rev-7c/7d) |
| I144 (D4) | L | Fig. 4 | Monte Carlo ESSR along the iterations (as in Zheng et al., Figs. 3–4) | plan §5; rev7b report §4 | approximate-first kept (author); Monte Carlo ESSR curve for the default setting added in rev-7c/7d; reopened by I155 and removed from Fig. 4 and V-B 2) at the author's request | closed (rev-8b; superseded by I155) |
| I145 (D5) | L | Sec. V-A | sample size: 100 drops × 10³ realizations (Fig. 3: 10⁴) | plan §6 | approved (author); applied to all Monte Carlo results of Sec. V (grid check and AS footnote check rerun) | fixed (rev-7c/7d) |
| I146 (D6) | — | Sec. V-A | keep the rate-oriented MA benchmark | plan §7.1; rev7b report §3.1 | approved (author) | fixed (rev-7c/7d) |
| I147 (D7) | M | Sec. V-G, Fig. 8, Sec. IV-A | remove Fig. 8 and V-G; 2 × 2 power-allocation benchmarks; display the optimal q | plan §7.2; rev7b report §3 | approved (author); equal power p_m = q = P_tot/N; heterogeneous-LU sentence dropped; legend labels Set B (rev7b report §3.3) | fixed (rev-7c/7d) |
| I148 (D8) | L | Sec. V-A | keep AS (as in Chen et al.) with a rationale sentence; no APS curve | plan §7.3 | approved (author) | fixed (rev-7c/7d) |
| I149 (D9) | M | Sec. V | seven-scheme suite and figure assignment | plan §7.4; rev7b report §3.2 | layout L-A′: Fig. 5 (a) ESSR, (b) AN fraction + high-SNR prediction; new one-column Fig. 6 (2 × 2 power allocation); Fig. 7 (A, N); Fig. 8 (Rician); ≤ 5 scheme curves per panel | fixed (rev-7c/7d) |
| I150 (D10) | L | Sec. V | four subsections grouped by purpose | plan §8.1 | approved (author); V-D without the Δ item | fixed (rev-7c/7d) |
| I151 (D11) | M | Sec. V | ESSR vs. Rician factor: (a) common κ, (b) κ_e | plan §8.2 | approved (author): κ ∈ {−10, …, 20} dB, 20 dB, schemes 1, 3–6 | fixed (rev-7c/7d) |

## Round rev-8 — figure guidelines and items 2.1–2.7 (`review/revision_plan_rev8.md`; all recommendations approved by the author on 2026-11-26 and implemented in rev-8b)

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I152 (1.1) | M | Figs. 5, 7, 8 | legends outside the plot area (shared strip) | author's guideline | approved: in-panel legends (5(a), 7(b): one column; 5(b), 6, 7(a), 8: two columns), Fig. 5(b) y 0–0.8, Fig. 7(a) y 14–26, Fig. 8 y 12–22; legend strip removed | fixed (rev-8b) |
| I153 (1.2) | M | Figs. 4–8 | palette and markers: colors reused with different meanings (Fig. 4 red/blue = SNR; purple Monte Carlo; colored auxiliary lines); FPA gray close to the steel blue (normal-vision ΔE 12.9 < 15) | dataviz validator; rev8a_figstyle previews | approved: hues kept, FPA charcoal 3D3D3D, proposed lw 1.4, black for analytical marks, purple/dark gray retired from the main figures; legend text aligned on the baseline | fixed (rev-8b) |
| I154 (2.1) | L | main.tex V-A; captions of Figs. 3, 5, 6, 7, 8; notation.tex (\Derr unused) | residual Δ = 0.1 rad after the Δ sweep was removed | grep | approved: V-A states the 0.1-rad offset without a symbol; captions state only swept or non-default parameters; \Derr deleted | fixed (rev-8b) |
| I155 (2.2) | M | Fig. 4, V-B 2) | Monte Carlo curve abrupt; SNR encoded by scheme colors | author's review | approved: Monte Carlo curve, V-B 2) sentences and caption clause removed (I144 closed); Algorithm 2 curves in red, N by line style, SNR by direct labels, 3-entry legend, y-label “Objective value of (P3)” | fixed (rev-8b) |
| I156 (2.3) | M | Fig. 8 | panels (a) κ and (b) κ_e show similar trends | fig8_rician_a/b.mat | approved: Fig. 8 = one-column κ_e panel; common-κ result as two sentences in V-D 2) (numbers from fig8_rician_a.mat) | fixed (rev-8b) |
| I157 (2.4) | M | Remark 1 (III-C) | quantitative claim for directional AN invites simulation; not a positioning benchmark | analysis | approved: Remark 1 removed; one sentence in III-A (replacing the pointer to the remark); AN covariance design added to the future work | fixed (rev-8b) |
| I158 (2.5) | L | III-D 3) | value of the high-SNR analysis | Figs. 5(a), 5(b), 6 numbers; Zhou–McKay link | approved: III-D 3) kept with the α⋆ = 1/2 link to [Zhou2010]; V-C states that the predictions exceed Algorithm 1 by at most 0.011 and α⋆ = 0.71 vs. 0.51; Fig. 6 paragraph refers back | fixed (rev-8b) |
| I159 (2.6) | L | Fig. 5(b) | colored auxiliary lines without legend entry | author's review | approved: black × at 30 dB for all five schemes, legend entry “High-SNR prediction, (33)” | fixed (rev-8b) |
| I160 (2.7) | — | IV-B Stage 2 | S0 vs. S1-best vs. S1-Zheng | rev7b D1 data; analysis | approved: S0 kept (no change) | closed (rev-8b; no change) |

## Round rev-8c — candidate comparisons (author's request, 2026-11-26) and the author's items 1–5 on the figures and simulations

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I161 (C1) | M | Section V (missing) | ESSR vs number of LUs M not shown; the single-LU claim of the abstract has no numerical support in Section V | extra_num_users.mat; analysis.txt | adopted (author, 2026-11-26): Fig. 8 becomes a figure* with (a) ESSR vs M and (b) κ_e; V-D 2) "Number of LUs" | fixed (rev-8d) |
| I162 (C2) | M | Section V (missing) | robustness to errors in the AoDs of Eve at the BS not shown | extra_eve_aod_error.mat (rerun with the current code) | not adopted (author): no discussion in main.tex; script and result kept as supplementary | closed (rev-8d) |
| I163 (C3) | L | Section V (missing) | dependence on the large-scale fading (distance) of Eve not shown | extra_eve_beta.mat | not adopted (author): no discussion in main.tex; script and result kept as supplementary | closed (rev-8d) |
| I164 (C4) | M | Section V (missing) | contribution of the AN not isolated (ESSR without AN) | extra_no_an.mat + fig5_snr.mat | adopted (author): Fig. 6 replaced by the 3 × 2 version {Algorithm 1, equal power, no AN} × {MAs, FPA}; V-C paragraph on the no-AN curves | fixed (rev-8d) |
| I165 (item 1) | L | Fig. 4 | single-hue curves less readable than SNR colors; "10 dB" label without the standard notation | author's review | colors by SNR (blue 10 dB, red 20 dB) with color-matched direct labels "P_tot/σ² = 10 dB / 20 dB"; legend lists line styles only (neutral color): N = 8, N = 12, MM only | fixed (rev-8c) |
| I166 (item 2) | L | Fig. 5(b), caption, V-C | × markers at 30 dB not a standard way to show an analytical limit | author's review | high-SNR limits (33) as black dotted horizontal lines over 15–30 dB for the proposed design and the FPA (bracketing the others), legend entry "High-SNR limit, (33)"; caption and V-C text updated; all five limits still quoted | fixed (rev-8c) |
| I167 (item 3) | L | all figures | legends switch between one and two columns; legends large | author's review | two-column legends in every figure (row-wise order), legend text 8 pt, rows 0.15 in; positions in the empty areas | fixed (rev-8c) |
| I168 (item 4) | M | Sections III–V | audit: analytical insights without a simulation echo | rev-8c analysis (chat report) | author: adopt B1 only, in minimal form (two sentences in V-C with ρ₁, ξ₁, ψ of the FPA, rate-oriented MA and proposed design; no table); remove minor insights and derivations not examined later: III-D 2) region-size conditions and III-D 1) explicit extreme values of c_m and d removed; other passages checked and kept (see CHANGELOG rev-8d) | fixed (rev-8d) |
| I169 (item 5) | M | benchmarks | benchmark suite (rate-oriented MA, AS, sparse FPA) gives uniformly ordered curves with little insight | rev-8c analysis (chat report) | author (2026-11-26): one FPA only, AS → APS, PSO to be evaluated, suite to be extended; implemented in rev-8e (I170–I173) | fixed (rev-8e) |

## Round rev-8e — benchmark suite (author's items 1–4, 2026-11-26)

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I170 (1) | M | Figs. 5, 7, 8; V-A, V-C, V-D | sparse FPA adds no insight beyond the FPA | author | removed from the main suite and the text (kept in evaluate_schemes.m for the supplementary scripts) | fixed (rev-8e) |
| I171 (2) | M | Figs. 5, 7, 8; V-A | compact-array AS weak and flat; region-wide AS on the λ/2 grid has the same feasible set as APS [HuTVT2025] and a similar local search | rev-7 plan §7.3; analysis.txt | AS replaced by APS (Algorithm 2 on the λ/2 grid without Stage 2, objective of (P3)); AS swap-search footnote removed | fixed (rev-8e) |
| I172 (3) | L | benchmarks | PSO would be an algorithm-level comparison only: same objective, no performance gain expected for the proposed design (the λ/10 grid is within 0.04% of the λ/20 grid; Fig. 4 and the surrogate of [ZhengTCOM2025] in V-B 2) already cover convergence and complexity), new code and long run times | analysis | not included | closed (rev-8e; decision) |
| I173 (4) | M | Figs. 5, 7, 8; V-A, V-C, V-D | with APS and without PSO, three benchmarks remain | analysis.txt | Eve-nulling MA added (positions minimize ‖H̄ᴴ(t)ḡ(t)‖², i.e., v(t) → 0; LU correlation ignored), the counterpart of the rate-oriented MA; equal power on every scheme (6 benchmarks) not adopted: duplicates Fig. 6, about 1.8–1.9 bps/Hz loss for every MA scheme, 9 curves per figure | fixed (rev-8e) |

## Round rev-8f — benchmark suite review (author's items 1–4, 2026-11-27; analysis only, see `review/rev8f_benchmark_plan.md`)

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I174 (1) | M | Figs. 5, 7, 8; V | Eve-nulling MA is an in-house heuristic without literature counterpart | author; plan §1 | removed (code kept as supplementary) | fixed (rev-8g) |
| I175 (2) | M | Figs. 5, 7, 8; V | APS too close to the proposed design | pilot_output.txt (grid check); analysis.txt; Hu et al. Sec. IV | configuration and code consistent with Hu et al.; closeness due to the 2-D region (81 grid points for N = 8) vs. Hu's 1-D span (13–17 points for N = 10); discarded (code kept as supplementary) | fixed (rev-8g) |
| I176 (3) | M | benchmarks | Eve-aware AN as a benchmark | pilot (approximate ESSR): FPA + Eve-aware AN 16.31 vs. FPA 14.21, rate-oriented MA 16.51, proposed 18.98 at 20 dB | "FPA with Eve-aware AN" added (not MA + Eve-aware AN; author approval 2026-11-27) | fixed (rev-8g) |
| I177 (4) | L | Fig. 6 | six overlapping curves; casual "no AN" labels | figure | split into (a) equal power and (b) without AN; labels "MA/FPA with equal power", "MA/FPA without AN" | fixed (rev-8g) |

## Round rev-8g — final benchmark suite (author's approval of the rev-8f plan, 2026-11-27)

Evidence: `review/verify_numbers_rev8.txt`, `review/experiments/rev8g_benchmarks/` (`analysis.txt`, `check_ean_direction.txt`).

| ID | Sev | Location | Finding | Evidence | Decision | Status |
|---|---|---|---|---|---|---|
| I178 | L | V-B 1) | For the rank-one (Eve-aware) AN, (eq:Re) with ψ replaced underestimates the wiretap sum rate (2.18 vs 2.63 bps/Hz at 20 dB), so the approximation gap of this benchmark (1.11) differs from that of the isotropic-AN schemes (1.57–1.76); the rankings of the two FPA schemes swap at 0 dB (0.01 bps/Hz) | table_mechanisms.mat (ReMC/ReApprox), fig5_snr.mat | gap claim restricted to the isotropic-AN schemes; Eve-aware AN gap and its cause stated; AN power of Algorithm 1 shown near-optimal for the benchmark (oracle grid search +0.09%, extra_ean_check.mat); ranking exception stated | fixed (rev-8g) |
| I179 | M | V-D 1), conclusion, intro | The FPA with Eve-aware AN is 0.9% above the proposed design at A = 1.5λ (paired difference 0.15, SE 0.095) and approaches it for N = 16 (1.5%); the gain over this benchmark does not grow with κ_e (16.6–20.4%) | fig7_region.mat, extra_num_antennas.mat, fig8_rician_b.mat | reported in V-D 1); conclusion qualified ("even with Eve-aware AN unless the movable region is very small"); intro claim narrowed to the gain over the MA design of [ZhengTCOM2025] | fixed (rev-8g) |
| I180 | L | V-D 3) | The FPA with Eve-aware AN falls below the FPA for κ_e ≤ 0 dB (−5.2% at −10 dB; −2.8% at common κ = −10 dB) | fig8_rician_b.mat, fig8_rician_a.mat; check_ean_direction.txt (same power allocation: −0.95 bps/Hz, SE 0.01) | explained by the AN direction (nearly equal mean AN power at Eve, larger fluctuation of a rank-one AN), not by the power allocation | fixed (rev-8g) |
| I181 | L | Figs. 5(a), 6(a), 7(b), 8(a) | With the longer label "FPA with Eve-aware AN", the two-column legends covered parts of the curves | figure check | y-axes extended (Figs. 5(a), 6: 0–40; Fig. 7(b): 6–24; Fig. 8(a): 0–45 with the legend in the upper left) | fixed (rev-8g) |

## Round rev-9a — modeling–derivation review (analysis only, see `review/rev9_modeling_review.md`)

| ID | Rec. | Sev | Location | Finding | Evidence | Proposal | Status |
|---|---|---|---|---|---|---|---|
| I182 | R1 | M | III-B l. 332; V-B 1) l. 596 | loss of the LU-rate approximation (20) not quantified where it is derived; the analytical cause sits in V-B 1) | fig3_accuracy.mat: MC − (20) → 1.99 bps/Hz at κ = 20 dB vs limit M log2(N/(N−M)) = 2.03 | add the closed-form, t-independent limit log2(N/(N−M)) per LU to III-B; V-B 1) checks it | fixed (rev-9b) |
| I183 | R2 | M | III-E after (P3) | no summary of what the surrogate (P3) costs; Proposition 1 unused in the main text | chain map in the report | two sentences after (P3) using R1 and Proposition 1 | fixed (rev-9b) |
| I184 | R3 | L | IV-B l. 503 | backtracking-bound sentence re-proves a standard result (defensive); italic L clashes with bold L(t) | guideline §1 | delete (finite termination already implied; [Beck2017]) | fixed (rev-9b) |
| I185 | R4 | L | IV-C l. 544 | stationarity caveat is defensive; the preceding sentence is already precise | guideline §1 | delete, or fold into one clause | fixed (rev-9b) |
| I186 | R5 | L | IV-A l. 436 (footnote) | multi-Eve generalization misplaced; 'maximum over the Eves' makes F nonsmooth, which Stage 2 does not handle | guideline §1 | delete (or move a shortened pointer to III-C) | fixed (rev-9b) |
| I187 | R6 | L | III-A l. 292 | experimental-attribution clause defends the evaluation, not the model | guideline §1 | keep the two operational reasons only | fixed (rev-9b) |
| I188 | R7 | L | II-D (P1) | short-term variables not shown as functions of H(t); (P1) lacks final punctuation | CLAUDE.md punctuation rule | one sentence after (P1) and a final period | fixed (rev-9b) |
| I189 | R8 | L | III-C l. 351 | reason for calibrating d(t) only in App. B | guideline §2 (why) | half-sentence in the main text | fixed (rev-9b) |
| I190 | R9 | L | III-D 1)–2) l. 382 | ρ₁(t) defined inside the single-LU case but used for M = 3 in V | notation flow | define ρ_m(t) after (29) | fixed (rev-9b) |
| I191 | R10 | L | IV-A l. 438–442 | algorithmic decision (grid search) stated after a derivation the algorithm does not use | guideline §2 | reorder: method first, structure (38) second | fixed (rev-9b) |
| I192 | R11 | L | IV-A l. 430 | verbal concavity argument hard to read | — | replace by the explicit second derivative | fixed (rev-9b) |
| I193 | R12 | L | III-B l. 318 | dummy variable z clashes with the AN vector z | CLAUDE.md one meaning per symbol | reword the Jensen sentence without a dummy variable | fixed (rev-9b) |
| I194 | R13 | L | App. B l. 660; IV-B l. 475 | A (matrix) vs side length A; bold r_n vs received signal r_m | CLAUDE.md one meaning per symbol | use X; optionally v_{−n}, Φ_{−n} | fixed (rev-9b) |
| I195 | R14 | L | IV-B l. 487–493 | routine derivative displays (44)–(46) in the main text | guideline §2 | optional: move to App. C | fixed (rev-9b) |
| I196 | R15 | L | V-B 1) l. 596 | rank-one AN explanation stated qualitatively | App. A moments | optional: relative-variance comparison in one clause | not adopted (author, rev-9b) |
| I197 | R16 | L | Intro l. 80 | high-SNR AN-power result (α⋆) not credited among the contributions | — | optional clause | not adopted (author, rev-9b) |
| I198 | R17 | L | II–III | (P1) → (P2) restriction step could be avoided by formulating with ZF-AN directly | — | not recommended (keep chain, apply R7) | not adopted (author, rev-9b) |

## Round rev-10a — diagnostic review in Review mode (ieee-wireless-writing; see `review/rev10_writing_review.md`)

| ID | Item | Sev | Location | Finding | Basis | Proposal | Status |
|---|---|---|---|---|---|---|---|
| I199 | [R1] | L | Abstract l. 62 | role of each algorithmic component implicit | skill §2.1; supervisor rule | state that water-filling gives the power allocation and grid search + MM update each position | fixed (rev-10b) |
| I200 | [R2] | L | I ¶2 l. 76 | 'most MA-enabled PLS designs assume …' rests on one reference | skill §2.2 Iron Law | check [YuArxiv2025]; otherwise soften or cite already-referenced designs | fixed (rev-10b) |
| I201 | [R3] | L | II-A l. 176; (11c)–(11d) | feasibility of region + minimum-distance constraints not stated (Fig. 7(a) starts at the boundary A = 1.5λ) | skill §2.3 | one clause: feasible if A ≥ (N/2−1)D_min for even N | fixed (rev-10b) |
| I202 | [R4] | M | II-B l. 225 | protocol realizes the Section I pain points (one movement per frame, CSI only at current positions) but does not say so | skill §1 | one sentence after the protocol | fixed (rev-10b) |
| I203 | [R5] | L | III-B l. 315–319 | decomposition (17) introduced before its motivation | skill §2.4-A | motivation and (18) first, then B, L, (17) at the Wishart step | fixed (rev-10b) |
| I204 | [R6] | L | V l. 546–566 | no evaluation-objective sentence at the start of Section V | skill §2.5 | one roadmap sentence | fixed (rev-10b) |
| I205 | [R7] | M | V-B 1) l. 591; V-C l. 615; V-D 3) l. 639 | three ~300-word paragraphs with two topics each | skill §2.5 pacing | paragraph breaks; move the 2.8% common-κ clause | fixed (rev-10b) |
| I206 | [R8] | L | Fig. 5 caption l. 587 | inset of Fig. 5(a) not mentioned | figure–text | one caption sentence | fixed (rev-10b) |
| I207 | [R9] | L | V-C l. 617 | colon-joined 60-word sentence | readability | split at the colon | fixed (rev-10b) |
| I208 | [R10] | L | V-D 1) l. 635; Fig. 7(b) | 'for N ≥ 12' vs. crossing between N = 8 and 10 in the figure | figure–text | 'for N ≥ 10' or 'between N = 8 and 10' | fixed (rev-10b) |
| I209 | [R11] | L | Conclusion l. 644 | nested qualifications in one list sentence | readability | split into two sentences, same claim | fixed (rev-10b) |
| I210 | [R12] | M | Conclusion l. 644; II-B l. 223 | known statistical CSI of Eve not revisited (only open assumption loop) | skill §1 evidence boundary | add to future work (minimal) or one re-verified AoD-error sentence (stronger) | fixed (rev-10b) |
| I211 | [R13] | L | App. B l. 669, 675, 681 | 'due to' + mathematical relation (clause) | skill §3.2 hard error | replace by 'since' | fixed (rev-10b) |
| I212 | rev-10b item 2 | M | Abstract l. 61–63; I l. 74–82 | abstract and introduction too compressed after earlier length cuts; contributions packed model and problem into one sentence and omitted the high-SNR AN insight | author's request (rev-10b) | abstract in the supervisor template (constraints named generically, algorithm purpose stated); intro: verified descriptions of [ChenArxiv2026], [ZhengTCOM2025], [HuTVT2025]; contributions split, AN insight added, AO purpose, guarantee and rationale of the grid search | fixed (rev-10b) |
| I213 | rev-10b item 3 | M | whole manuscript | long sentences, nested clauses, sentences with several ideas | author's request (rev-10b) | about 45 sentence splits or restructurings without change of claims (see CHANGELOG rev-10b) | fixed (rev-10b) |
| I214 | G2 (rev-11a) | H | I l. 78 | novelty: ICC 2026 FAS two-timescale ESSR paper (Zhang et al., doi 10.1109/ICC59461.2026.11587658) | review/rev11_gpt_screening.txt | cite (after approval + full text) and narrow 'remains unexplored' | fixed (rev-13) |
| I215 | G1 (rev-11a) | M | Abstract l. 62 | 'reduces the AN power' false vs. FPA with Eve-aware AN for N>=14, A<=2 lambda | review/rev11_gpt_screening.txt | name the comparator (MA design that ignores Eve) | fixed (rev-11b) |
| I216 | G7 (rev-11a) | M | III-D l. 388; V-D l. 644 | monotonicity in rho_1 needs kappa_1, kappa_e > 0; rate-oriented MA keeps the initial UPA for M = 1 | review/rev11_gpt_screening.txt | two qualifiers | fixed (rev-11b) |
| I217 | G9 (rev-11a) | L | Alg. 1 l. 454 | endpoint refinement rule differs from code (search1d) | review/rev11_gpt_screening.txt | state the endpoint case; q* notation optional | fixed (rev-11b) |
| I218 | G13 (rev-11a) | M | Fig. 4 caption l. 559; l. 596 | N = 12 uses a 3x4 UPA; 'converges within 15' holds for averages | review/rev11_gpt_screening.txt | caption + '99% within 15 iterations' | fixed (rev-11b) |
| I219 | G15 (rev-11a) | M | V-D l. 640 | A = 1.5 lambda: +0.151 (SE 0.095) not significant | review/rev11_gpt_screening.txt | 'performs comparably (0.9% higher on average, within two SE)' | fixed (rev-11b) |
| I220 | G36 (rev-11a) | L | IV-A l. 437 | positive root only for mu_m > 1 | review/rev11_gpt_screening.txt | add condition | fixed (rev-11b) |
| I221 | G37 (rev-11a) | M | IV-B l. 461; contributions l. 80 | 'on the order/scale of a wavelength' too strong (Eve-LU1 period ~10 lambda) | review/rev11_gpt_screening.txt | periods from lambda/2 to several wavelengths | fixed (rev-11b) |
| I222 | G43 (rev-11a) | M | V-C l. 618 | 'less than half' false at 0 dB (ratio 0.60) | review/rev11_gpt_screening.txt | restrict to SNR >= 5 dB | fixed (rev-11b) |
| I223 | G44 (rev-11a) | L | V-C l. 622 | 'gains do not rely' broader than evidence | review/rev11_gpt_screening.txt | state both gains (10.3%, 21.8%) at 20 dB | fixed (rev-11b) |
| I224 | G3 (rev-11a) | L | Fig. 2 l. 208 | brace 't and powers fixed' spans optimization and movement | review/rev11_gpt_screening.txt | relabel (TikZ) | fixed (rev-11b) |
| I225 | G5 (rev-11a) | L | III-A l. 293 | q depends on Eve's statistical CSI | review/rev11_gpt_screening.txt | 'spatial distribution of the isotropic AN' | fixed (rev-11b) |
| I226 | G6 (rev-11a) | M | III-C l. 346; App. A | total variance: LU-induced variance of E{X|H} not discussed | review/rev11_gpt_screening.txt | one sentence + condition wording | fixed (rev-11b) |
| I227 | G8 (rev-11a) | M | Fig. 5(b) l. 588, l. 624 | (33) is an equal-power prediction, not a limit | review/rev11_gpt_screening.txt | 'high-SNR prediction' in text, caption, legend | fixed (rev-11b) |
| I228 | G11 (rev-11a) | M | V-A/V-C | aperture question; sparse UPA 17.75 vs rate MA 18.08 (n.s.) vs proposed 20.75 | review/rev11_gpt_screening.txt | two sentences (sparse UPA removed in rev-8e) | not adopted (rev-11b): the rate-oriented MA already uses the same region; a sparse-UPA reference would be a scheme not introduced in the paper |
| I229 | G12 (rev-11a) | L | V-B l. 592; Fig. 3 legend | errors are between averaged curves | review/rev11_gpt_screening.txt | wording; legend optional | fixed (rev-11b) |
| I230 | G14 (rev-11a) | L | V-B l. 598 | sampled curvature (favors the benchmark); ratio of medians | review/rev11_gpt_screening.txt | precise wording | fixed (rev-11b) |
| I231 | G17 (rev-11a) | L | refs [14], [21], [22] | published versions exist (verified via OpenAlex) | review/rev11_gpt_screening.txt | update entries | fixed (rev-13) |
| I232 | G19 (rev-11a) | L | I l. 74 | AN does not degrade the channel | review/rev11_gpt_screening.txt | 'impair the reception of Eve' | not adopted (rev-11b): standard wording of [4] (Goel and Negi) |
| I233 | G22 (rev-11a) | L | Abstract l. 62; l. 80 | ZF directions not mutually orthogonal | review/rev11_gpt_screening.txt | 'projecting ... onto' | fixed (rev-11b) |
| I234 | G24 (rev-11a) | L | II-A l. 176 | 'at least a minimum distance' | review/rev11_gpt_screening.txt | 'at least D_min' | not adopted (rev-11b): rewording would drop the definition of the minimum distance |
| I235 | G26 (rev-11a) | L | II-B l. 225 | role of perfect LU CSI undersold | review/rev11_gpt_screening.txt | state its role | not adopted (rev-11b): III-A states the consequences; imperfect CSI is future work |
| I236 | G28 (rev-11a) | L | II-C l. 253 | achievability is asymptotic | review/rev11_gpt_screening.txt | 'As N_CI -> infinity' | fixed (rev-11b) |
| I237 | G30 (rev-11a) | L | l. 319, 352 | 'no closed-form expression' too strong | review/rev11_gpt_screening.txt | 'no tractable closed-form' | fixed (rev-11b) |
| I238 | G39 (rev-11a) | L | IV-B l. 508 | selection rule of the enumeration implicit | review/rev11_gpt_screening.txt | closest feasible candidate | fixed (rev-11b) |
| I239 | G40 (rev-11a) | L | IV-C l. 537 | 'which' attaches to (P3) | review/rev11_gpt_screening.txt | split | fixed (rev-11b) |
| I240 | G41 (rev-11a) | L | V-A l. 571 | 'All the results' vs 20-realization check | review/rev11_gpt_screening.txt | 'Unless otherwise specified' | fixed (rev-11b) |
| I241 | G42 (rev-11a) | L | V-A l. 575 | positions 'ignore Eve' | review/rev11_gpt_screening.txt | 'without considering Eve' | fixed (rev-11b) |
| I242 | G46 (rev-11a) | L | V-D l. 642 | 'scales with' N - M overstated | review/rev11_gpt_screening.txt | 'grows with' | fixed (rev-11b) |
| I243 | G48 (rev-11a) | L | l. 352, 664 | only positive column scaling is invariant | review/rev11_gpt_screening.txt | 'positive scaling' | fixed (rev-11b) |
| I244 | G49 (rev-11a) | L | App. B l. 674 | Pi is not a projector | review/rev11_gpt_screening.txt | 'residual matrix I - Pi' | fixed (rev-11b) |
| I245 | G4 (rev-11a) | L | II-B footnote l. 223 | sensing gives AoDs, not beta_e, kappa_e (main concern resolved in rev-10b) | review/rev11_gpt_screening.txt | optional footnote | not adopted (rev-11b, optional) |
| I246 | G23 (rev-11a) | L | l. 84 | diag(.) definition | review/rev11_gpt_screening.txt | optional | not adopted (rev-11b, optional) |
| I247 | G25 (rev-11a) | L | II-A l. 178 | double 'from' | review/rev11_gpt_screening.txt | optional | not adopted (rev-11b, optional) |
| I248 | G31 (rev-11a) | L | III-C l. 341 | X_m, Y are gains | review/rev11_gpt_screening.txt | optional | not adopted (rev-11b, optional) |
| I249 | G32 (rev-11a) | L | III-D footnote l. 383 | exact single-LU result in a footnote | review/rev11_gpt_screening.txt | optional move | not adopted (rev-11b, optional) |
| I250 | G45 (rev-11a) | L | V-C l. 628 | saturation numbers | review/rev11_gpt_screening.txt | optional | not adopted (rev-11b, optional) |
| I251 | O1 (rev-11a) | L | V-D l. 640 | 'which starts' ambiguous (rev-10b) | review/rev11_gpt_screening.txt | 'for A >= 1.5 lambda' | fixed (rev-11b) |
| I252 | O2 (rev-11a) | L | V-D l. 642 | 'this benchmark' ambiguous (rev-10b) | review/rev11_gpt_screening.txt | name the FPA with Eve-aware AN | fixed (rev-11b) |
| I253 | O3 (rev-11a) | L | V-D l. 646 | 'In this case ... in Fig. 8(b)' (rev-10b) | review/rev11_gpt_screening.txt | 'For kappa = -10 dB, ... for the reason given below' | fixed (rev-11b) |
| I254 | O4 (rev-11a) | M | contributions l. 80 | high-SNR AN claim lacks equal-power qualifier (rev-10b) | review/rev11_gpt_screening.txt | add qualifier | fixed (rev-11b) |
| I255 | O5 (rev-11a) | L | l. 381, 653, 642, 648 | 'AN received' vs 'AN power received'; two positioning labels | review/rev11_gpt_screening.txt | unify | fixed (rev-11b) |
| I256 | O6 (rev-11a) | M | V-C l. 622 | 9.7% loss at 0.1 rad unreported; FPA with Eve-aware AN not run with AoD errors | review/rev11_gpt_screening.txt | report 9.7%; optional run | fixed (rev-11b) |
| I257 | O7 (rev-11a) | L | IV l. 416 | (P3) also not jointly concave in (p, q) | review/rev11_gpt_screening.txt | optional clause | not adopted (rev-11b, optional) |
| — | G10, G18, G20, G21, G27, G33, G35, G47 (rev-11a) | — | — | GPT items rejected after verification (see the screening file); G16, G29, G34, G38 resolved in rev-10b | review/rev11_gpt_screening.txt | none | rejected / resolved |
| I258 | S1 (rev-12a) | M | III-C l. 346 | concentration example 'strong LoS of the LUs and Eve' does not ensure concentration of X_m when the LoS leakage is small | review/rev12_revision_review.md | use App. A's condition (kappa_e Xbar_m, kappa_e Ybar + N - M large; strong LoS of the LUs) | fixed (rev-13) |
| I259 | S2 (rev-12a) | M | Abstract l. 62 | 'requires fewer antennas to achieve a given ESSR' universal | review/rev12_revision_review.md | 'can achieve a target ESSR with fewer antennas' | fixed (rev-13) |
| I260 | S3 (rev-12a) | M | V-D 2) l. 644; IV-B (43) | M = 1 claim relies on an unstated tie rule of (43) | review/rev12_revision_review.md | state the tie rule after (43); 'i.e., the FPA' | fixed (rev-13) |
| I261 | S4 (rev-12a) | L | V-C l. 622 | 'an Eve' | review/rev12_revision_review.md | 'the case where Eve is close to LU 1' | fixed (rev-13) |
| I262 | S5 (rev-12a) | L | IV-B l. 469 | 'causes' stronger than 'can have many local maxima' | review/rev12_revision_review.md | 'may cause' | fixed (rev-13) |
| I263 | S6 (rev-12a) | L | contributions l. 80 | 'regime with equal power' | review/rev12_revision_review.md | 'for equal power among the LUs in the high-SNR regime' | fixed (rev-13) |
| I264 | S7 (rev-12a) | L | Abstract l. 62 | ESSR spelled out three times | review/rev12_revision_review.md | define (ESSR) | fixed (rev-13) |
| I265 | S8 (rev-12a) | L | IV-B l. 508 | 'and ... and' chain | review/rev12_revision_review.md | state the result directly | fixed (rev-13) |
| I266 | S9 (rev-12a) | L | V-B 2) l. 598 | 'which' after C | review/rev12_revision_review.md | 'as estimated' | fixed (rev-13) |
| I267 | S10 (rev-12a) | L | V-C l. 622 | 2.95% / 9.73% vs one decimal elsewhere | review/rev12_revision_review.md | 3.0% / 9.7% | fixed (rev-13) |
| I268 | S11 (rev-12a) | L | Fig. 5 caption l. 588 | predicted quantity not named | review/rev12_revision_review.md | 'predictions 1 - alpha*' (optional) | fixed (rev-13) |
| I269 | S12 (rev-12b) | M | V-C l. 618 | 'its positions only decorrelate the LUs' contradicted by rho_1 0.98 -> 0.83 | review/rev12_revision_review.md (Part 2) | 'are optimized only to decorrelate' | fixed (rev-13) |
| I270 | S13 (rev-12b) | L | V-D 1) l. 640 | 'over this benchmark' ambiguous | review/rev12_revision_review.md (Part 2) | name the FPA with Eve-aware AN | fixed (rev-13) |
| I271 | S14 (rev-12b) | L | I l. 76 | two 'however' in one paragraph | review/rev12_revision_review.md (Part 2) | first -> 'Nevertheless' | fixed (rev-13) |
| I272 | S15 (rev-12b) | L | V-D 3) l. 648 | 'Hence' twice in one paragraph | review/rev12_revision_review.md (Part 2) | first -> 'Accordingly' | fixed (rev-13) |
| I273 | S16 (rev-12b) | L | IV-A l. 439 | q* used before definition | review/rev12_revision_review.md (Part 2) | define as a maximizer of F*(q); rev-12c: also move the trade-off sentence before the search (S16 extended, review/rev12c_full_review.md) | fixed (rev-13) |
| I274 | S17 (rev-12b) | L | l. 76, 399, 416, 443, 567, 690 | ambiguous 'which' antecedents | review/rev12_revision_review.md (Part 2) | rephrase as listed | fixed (rev-13) |
| I275 | S18 (rev-12b) | L | II-A l. 178 | scope of 'only' | review/rev12_revision_review.md (Part 2) | 'changes the phases ... but not their AoDs and amplitudes' | fixed (rev-13) |
| I276 | S19 (rev-12b) | L | V-C l. 624 | Fig. 5(b) paragraph ends after its takeaway | review/rev12_revision_review.md (Part 2) | move the Eve-aware AN sentence before the takeaway | fixed (rev-13) |
| I277 | S20 (rev-12b) | L | VI l. 653 | present perfect vs. skill §2.6 simple past | review/rev12_revision_review.md (Part 2) | optional | fixed (rev-13) |
| I278 | S21 (rev-12b) | L | II-A l. 176 | 'both conditions' | review/rev12_revision_review.md (Part 2) | optional rewording | fixed (rev-13) |
| I279 | S22 (rev-12b) | L | V-C l. 626 | two consecutive 'whereas' | review/rev12_revision_review.md (Part 2) | optional | fixed (rev-13) |
| I280 | S23 (rev-12c) | L | III-B l. 333 | 'fixed ratios kappa_m/kappa_1' lacks '> 0' (Prop. 1 and App. B have it); with some kappa_m = 0, (17) is not tight | review/rev12c_full_review.md | add '> 0' | fixed (rev-13) |
| I281 | S24 (rev-12c) | L | IV-A l. 433 | '(P3.1) reduces to a convex ... problem ... for any q': only the subproblem in p for a fixed q is convex | review/rev12c_full_review.md | 'for any fixed q ..., (P3.1) reduces to a convex ... problem in p' | fixed (rev-13) |
| I282 | S25 (rev-12c) | L | V-C l. 622 | 'robust to moderate errors in the AoDs of Eve': two error levels; gain 14.8% -> 4.4% at 0.1 rad; robust designs are future work in VI | review/rev12c_full_review.md | 'the gain ... persists under small errors in the AoDs of Eve' | fixed (rev-13) |
| I283 | S26 (rev-12c) | L | IV-B l. 469 | 'To avoid this issue': the grid search mitigates but does not exclude inferior solutions | review/rev12c_full_review.md | 'To address this issue' | fixed (rev-13) |
| I284 | S27 (rev-12c) | L | VI l. 653 | 'including the FPA with Eve-aware AN unless the movable region is very small': scope ambiguous, 'very small' vague | review/rev12c_full_review.md | 'outperforms the FPA and, unless the movable region is as small as the FPA aperture, the FPA with Eve-aware AN' | fixed (rev-13) |
| I285 | S28 (rev-12c) | M | (P1) l. 269-270; l. 275, 311 | (11b) labels only Sigma >= 0; the power constraint is unnumbered, so '(16b) and (16c) guarantee (11b)' misreads | review/rev12c_full_review.md | one numbered line for both constraints (test-compiled: 0 overfull, 16 pages) | fixed (rev-13) |
| I286 | S29 (rev-12c) | L | V-B l. 592-596 | Fig. 5(a) cited before Fig. 4 (IEEE: figures in order of first citation) | review/rev12c_full_review.md | swap V-B 1) and 2) (or drop the two early Fig. 5(a) references) | fixed (rev-13) |
| I287 | S30 (rev-12c) | L | V-C l. 618 | dangling participle 'Averaged over the AoD realizations ..., the proposed positions reduce ...' | review/rev12c_full_review.md | 'At 20 dB, the proposed positions reduce rho_1(t), averaged over the AoD realizations, from ...' | fixed (rev-13) |
| I288 | S31 (rev-12c) | L | II-C l. 251 | 'that of an Eve treating ...' (Eve as a common noun, as S4) | review/rev12c_full_review.md | 'the SINR of Eve when it treats ...' | fixed (rev-13) |
| I289 | S32 (rev-12c) | L | Notations l. 84 | vertical-bar notation (absolute value, cardinality of G) undefined | review/rev12c_full_review.md | add to the Notations | fixed (rev-13) |
| I290 | S33 (rev-12c) | L | I l. 80 | 'algorithm is developed, whose objective value ...': detached relative clause, purpose not stated | review/rev12c_full_review.md | '... is developed to maximize the approximate ESSR with guaranteed convergence of the objective value' | fixed (rev-13) |
| I291 | S34 (rev-12c) | L | I l. 80; III-C l. 357 | two further ambiguous 'which' | review/rev12c_full_review.md | rephrase as listed | fixed (rev-13) |
| I292 | S35 (rev-12c) | L | V-D l. 640, 642, 644 | Figs. 7(a), 8(a) end without a takeaway; Fig. 7(b) takeaway mid-paragraph | review/rev12c_full_review.md | add two takeaways (data checked), move one; content addition, author approval and verify_numbers check needed | fixed (rev-13) |
| I293 | S36 (rev-12c) | L | V-D 3) l. 648 | 'isolates the Rician factor of Eve' | review/rev12c_full_review.md | 'isolates the effect of the Rician factor of Eve by fixing kappa_m = 10 dB' | fixed (rev-13) |
| I294 | S37 (rev-12c) | L | V-D 3) l. 648 | 'the rate-oriented design' vs. the benchmark name 'rate-oriented MA' | review/rev12c_full_review.md | 'the rate-oriented MA' | fixed (rev-13) |
| I295 | S38 (rev-12c) | L | Algorithm 2 | Line 1 holds two actions; two phrasings of the normalized increase | review/rev12c_full_review.md | split Line 1; one phrase (optional) | fixed (rev-13) |
| I296 | S39 (rev-12c) | L | V-A l. 567 | 'Unless otherwise specified ... by default' redundant | review/rev12c_full_review.md | drop 'by default' (optional) | fixed (rev-13) |
| I297 | S40 (rev-12c) | L | V-B 2) l. 596 | 'within three and 15 iterations' | review/rev12c_full_review.md | 'within 3 and 15 iterations' (optional) | fixed (rev-13) |
| I298 | S41 (rev-12c) | L | IV-B l. 461 | same lead-in as IV-A ('For given ..., (P3) reduces to') | review/rev12c_full_review.md | 'With p and q fixed, ...' (optional) | fixed (rev-13) |
| I299 | S42 (rev-12c) | L | II-C l. 229, 233 | 'transmit signal/power of the BS' (skill 3.2: at a node) | review/rev12c_full_review.md | 'at the BS' (optional) | fixed (rev-13) |
| I300 | S43 (rev-12c) | L | V-B 2) l. 598 | 'numerically instead of by the projection' (parallelism) | review/rev12c_full_review.md | 'instead of using the exact projection in (47)' (optional) | fixed (rev-13) |
| I301 | S44 (rev-12c) | L | Keywords | acronym 'statistical CSI' in keywords | review/rev12c_full_review.md | spell out (optional) | fixed (rev-13) |
| I302 | S45 (rev-12c) | L | II-A l. 176 | residual-coupling assumption inline | review/rev12c_full_review.md | footnote (optional) | not adopted (rev-13): the inline clause is concise; a footnote without a supporting reference adds little |
| I303 | S46 (rev-12c) | L | Preamble l. 31, 33 | unused lemma/remark environments | review/rev12c_full_review.md | remove (optional; no PDF change) | fixed (rev-13) |
| I304 | S47 (rev-12c) | L | Reference [6] | issue month missing; lookup timed out, not guessed | review/rev12c_full_review.md | verify on the publisher page (optional) | not adopted (rev-13): the OpenAlex record of [6] has no issue or month (continuous publication); entry kept |
| I305 | rev-13 check | L | refs [18], [19] | journal versions found with OpenAlex: [18] → 'Energy efficiency maximization for movable antenna-enhanced MIMO downlink system based on S-CSI', IEEE TWC vol. 25, pp. 4642–4657 (authors Chen, Feng, Wu, Xia, Xiao: list differs from the cited arXiv entry); [19] → IEEE Trans. Commun., early access 2026, DOI 10.1109/TCOMM.2026.3752725 (first author W. Wang; order differs from the cited entry); [15] is still a preprint | OpenAlex records (rev-13) | update only after the author confirms that these are the same works | needs-decision |
| I306 | U1 (rev-14) | L | Abstract | "where ..., whereas ..." in the first sentence | the uploaded annotated PDF (rev-14) | two timescales split over S1 (instantaneous CSI for ZF/AN) and S2 (statistical CSI for positions/power) | fixed (rev-14) |
| I307 | U2 (rev-14) | L | Abstract | comma before "subject to" | the uploaded annotated PDF (rev-14) | comma added | fixed (rev-14) |
| I308 | U3 (rev-14) | L | Abstract | "stochastic" unnecessary | the uploaded annotated PDF (rev-14) | removed ("To solve this nonconvex problem") | fixed (rev-14) |
| I309 | U4 (rev-14) | L | Abstract | "leakage" (delete?) | the uploaded annotated PDF (rev-14) | replaced by "the confidential signal power ... received by Eve" | fixed (rev-14) |
| I310 | U5 (rev-14) | L | Abstract | projection where-clause unclear | the uploaded annotated PDF (rev-14) | removed; the approximation step now states directly what it reveals | fixed (rev-14) |
| I311 | U6 (rev-14) | L | Abstract | insight sentence breaks the solution flow | the uploaded annotated PDF (rev-14) | merged into the approximation step as a which-clause | fixed (rev-14) |
| I312 | U7 (rev-14) | L | Abstract | last sentence: combine or delete | the uploaded annotated PDF (rev-14) | combined with the simulation sentence | fixed (rev-14) |
| I313 | U8 (rev-14) | L | Abstract | too many where-clauses | the uploaded annotated PDF (rev-14) | one where-clause left in the abstract | fixed (rev-14) |
| I314 | U9 (rev-14) | L | Abstract | core method buried in a subordinate clause | the uploaded annotated PDF (rev-14) | method stated in main clauses ("In this algorithm, ... is obtained ..., and ... is updated ...") | fixed (rev-14) |
| I315 | U10 (rev-14) | L | I ¶1 | "steer the confidential signals" | the uploaded annotated PDF (rev-14) | "enhance the reception of the confidential signals at the LUs and degrade it at Eve" | fixed (rev-14) |
| I316 | U11 (rev-14) | L | I ¶1 | MA role limited to receiver correlations | the uploaded annotated PDF (rev-14) | "reshape the wireless channels" | fixed (rev-14) |
| I317 | U12 (rev-14) | L | I ¶1 | long which-clause | the uploaded annotated PDF (rev-14) | split into two sentences | fixed (rev-14) |
| I318 | U13 (rev-14) | L | I ¶1 | [6] struck | the uploaded annotated PDF (rev-14) | [6] removed here | fixed (rev-14) |
| I319 | U14 (rev-14) | L | References | [6] "update accordingly" | the uploaded annotated PDF (rev-14) | references renumbered by first citation (HuSPL2024 now [11]); citation order = bibliography order | fixed (rev-14) |
| I320 | U15 (rev-14) | L | I ¶2 | "Nevertheless" vs "However" | the uploaded annotated PDF (rev-14) | "However" (no other "however" in the paragraph) | fixed (rev-14) |
| I321 | U16 (rev-14) | L | I ¶2 | "and" → "or" | the uploaded annotated PDF (rev-14) | changed | fixed (rev-14) |
| I322 | U17 (rev-14) | L | I ¶2 | "Consequently" after a contrast | the uploaded annotated PDF (rev-14) | merged into the limitation sentence as "so that" | fixed (rev-14) |
| I323 | U18 (rev-14) | L | I ¶2 | "operational" struck | the uploaded annotated PDF (rev-14) | deleted | fixed (rev-14) |
| I324 | U19 (rev-14) | L | I ¶2 | paragraph ends on one paper ([20]) | the uploaded annotated PDF (rev-14) | [20] moved before the common limitation; paragraph ends with the outdated-CSI issue | fixed (rev-14) |
| I325 | U20 (rev-14) | L | I ¶2 | two sentences not coherent | the uploaded annotated PDF (rev-14) | limitation + consequences in one sentence; outdated CSI stated as an overlooked issue | fixed (rev-14) |
| I326 | U21 (rev-14) | L | I ¶3 | [16], [17] repeated | the uploaded annotated PDF (rev-14) | removed from the first sentence | fixed (rev-14) |
| I327 | U22 (rev-14) | L | I ¶3 | "where ..., whereas ..." | the uploaded annotated PDF (rev-14) | "where ... and ..." | fixed (rev-14) |
| I328 | U23 (rev-14) | L | I ¶3 | "ZF processing" | the uploaded annotated PDF (rev-14) | "ZF precoding and detection" | fixed (rev-14) |
| I329 | U24 (rev-14) | L | I ¶3 | overloaded sentence; "[16, Remark 2]" | the uploaded annotated PDF (rev-14) | split; "which build on [23]" removed; plain citation; same fix in III-D (common error) | fixed (rev-14) |
| I330 | U25 (rev-14) | L | I ¶3 | purpose of the FAS sentence | the uploaded annotated PDF (rev-14) | closest work stated with its scope and limitation (discrete ports, verifiable from its abstract), followed by the gap | fixed (rev-14) |
| I331 | U26 (rev-14) | L | I ¶4 | contributions as a breakdown | the uploaded annotated PDF (rev-14) | itemized list (three items) | fixed (rev-14) |
| I332 | U27 (rev-14) | L | I ¶4 | "based on the statistical CSI" imprecise | the uploaded annotated PDF (rev-14) | long-term variables on statistical CSI; ZF/AN on instantaneous CSI, stated separately | fixed (rev-14) |
| I333 | U28 (rev-14) | L | I ¶4 | "leakage" wording | the uploaded annotated PDF (rev-14) | as in the abstract | fixed (rev-14) |
| I334 | U29 (rev-14) | L | I ¶4 | comparison with [16], [17] weak | the uploaded annotated PDF (rev-14) | removed; conclusion stated directly | fixed (rev-14) |
| I335 | U30 (rev-14) | L | I ¶4 | "with guaranteed convergence ..." struck | the uploaded annotated PDF (rev-14) | deleted | fixed (rev-14) |
| I336 | U31 (rev-14) | L | I ¶4 | high-SNR sentence, same wording issue | the uploaded annotated PDF (rev-14) | rephrased directly | fixed (rev-14) |
| I337 | U32 (rev-14) | L | I ¶4 | water-filling/one-dimensional search wording | the uploaded annotated PDF (rev-14) | "optimized by combining secrecy water-filling among the LUs with a one-dimensional search over the AN power" | fixed (rev-14) |
| I338 | U33 (rev-14) | L | I ¶4 | "Since the objective function oscillates ..." struck | the uploaded annotated PDF (rev-14) | deleted | fixed (rev-14) |
| I339 | U34 (rev-14) | L | I ¶4 | gain over [16] vs kappa_e not worth a separate mention | the uploaded annotated PDF (rev-14) | deleted; simulation item states validation, outperformance, complementary gains | fixed (rev-14) |
| I340 | U35 (rev-14) | L | I ¶4 | algorithm part not in problem-solving order | the uploaded annotated PDF (rev-14) | AO → power allocation → positions | fixed (rev-14) |
| I341 | F1 (rev-14) | M | Fig. 5(a) | inset no longer needed | the uploaded annotated PDF (rev-14) | removed (plot_fig5.m; caption) | fixed (rev-14) |
| I342 | F2 (rev-14) | M | Fig. 5(b) | prediction lines over half the axis | the uploaded annotated PDF (rev-14) | all four predictions as full-width dotted lines in the scheme colors; caption and V-C text | fixed (rev-14) |
| I343 | F3 (rev-14) | M | Figs. 3–8 | legends to one column, four rows | the uploaded annotated PDF (rev-14) | all legends single-column (Fig. 4: three entries); Fig. 8(b) y-range 10–22 bps/Hz | fixed (rev-14) |
| I344 | F4 (rev-14) | M | Fig. 8 | FPA trends: M = 5→6 drop; Eve-aware AN U-shape | the uploaded annotated PDF (rev-14) | no code/setting error (code check + extra_fig8_diag: oracle AN power gives the same trends); (a) saturation, drop within MC uncertainty; (b) competing leakage vs AN-fluctuation effects; text added in V-D | fixed (rev-14) |
| I345 | B1 (rev-15) | L | II-A ¶1 | first sentence carries too much | the uploaded annotated PDF (rev-15) | split: system sentence + "A single-antenna passive Eve attempts to intercept the confidential signals intended for the LUs." | fixed (rev-15) |
| I346 | B2 (rev-15) | L | II-A ¶1 | AN/null-space purpose revealed too early | the uploaded annotated PDF (rev-15) | "We assume N ≥ M+1." (purpose follows from Section III) | fixed (rev-15) |
| I347 | B3 (rev-15) | M | II-A ¶1 | minimum distance: here or with the problem? | the uploaded annotated PDF (rev-15) | moved after (P1): (11d) separates any two MAs by at least D_min to mitigate their mutual coupling | fixed (rev-15) |
| I348 | B4 (rev-15) | L | II-A ¶1 | strike-out ", and the residual coupling is neglected" | the uploaded annotated PDF (rev-15) | deleted | fixed (rev-15) |
| I349 | B5 (rev-15) | L | II-A ¶1 | feasibility sentence redundant? | the uploaded annotated PDF (rev-15) | moved to a footnote at (11d) on the feasibility of (P1); it also defines UPA (used in Section V) | fixed (rev-15) |
| I350 | B6 (rev-15) | M | II-A ¶2 | far-field statement too absolute | the uploaded annotated PDF (rev-15) | far-field condition as an assumption; AoDs/amplitudes "approximately identical for all positions in C", phases vary [7] | fixed (rev-15) |
| I351 | B7 (rev-15) | L | II-A ¶2 | "differs from that from" | the uploaded annotated PDF (rev-15) | "differs by t_n^T a_m from that for the origin of C" | fixed (rev-15) |
| I352 | B8 (rev-15) | L | II-A ¶2 | nested which/where sentence | the uploaded annotated PDF (rev-15) | three short sentences (distance, phase with λ, hence LoS vector) | fixed (rev-15) |
| I353 | B9 (rev-15) | L | II-A ¶2 | Rician lead-in | the uploaded annotated PDF (rev-15) | "Following [17], [18], we model the channel ... as a Rician fading channel, i.e.," | fixed (rev-15) |
| I354 | B10 (rev-15) | L | II-A | "large-scale fading coefficient" vs "path loss" | the uploaded annotated PDF (rev-15) | "path loss" (also "path losses" in the CSI paragraph) | fixed (rev-15) |
| I355 | B11 (rev-15) | M | II-A | NLoS independence: significance, tone | the uploaded annotated PDF (rev-15) | assumption [17], [18] + consequence: channel statistics depend on t only through the LoS components | fixed (rev-15) |
| I356 | B12 (rev-15) | L | old II-B ¶1 | statistical-CSI listing too detailed | the uploaded annotated PDF (rev-15) | "The path losses, the Rician factors, and the AoDs constitute the statistical CSI, ..." | fixed (rev-15) |
| I357 | B13 (rev-15) | L | old II-B ¶1 | "These parameters" | the uploaded annotated PDF (rev-15) | removed by the rewrite (B12) | fixed (rev-15) |
| I358 | B14 (rev-15) | L | old II-B ¶2 | "Hence" without causality | the uploaded annotated PDF (rev-15) | removed; benefits stated against the instantaneous-CSI-based designs of Section I | fixed (rev-15) |
| I359 | B15 (rev-15) | L | old II-B ¶2 | pilots/TDD too detailed | the uploaded annotated PDF (rev-15) | main text: "the BS estimates H(t) and adapts ..."; acquisition detail in footnote 1 | fixed (rev-15) |
| I360 | B16 (rev-15) | M | old II-B ¶1 | why only statistical CSI of Eve is practical; merge with the CSI sentence of ¶2 | the uploaded annotated PDF (rev-15) | one CSI paragraph at the end of II-A with the practicality argument in the main text; examples in footnote 2 | fixed (rev-15) |
| I361 | B17 (rev-15) | L | old footnote 1 | "can be readily obtained"? | the uploaded annotated PDF (rev-15) | kept "can be obtained": "readily" overstates for a passive Eve (reason in rev15_section2_plan.md) | kept (rev-15) |
| I362 | B18 (rev-15) | M | old II-B ¶2 | perfect-CSI sentence repeats the CSI assumption | the uploaded annotated PDF (rev-15) | merged into the CSI paragraph; perfect estimation in footnote 1 | fixed (rev-15) |
| I363 | B19 (rev-15) | L | old II-B ¶2 | benefit sentences: logic, conciseness | the uploaded annotated PDF (rev-15) | two sentences: once per frame and CSI at current positions (vs Section I designs); not outdated | fixed (rev-15) |
| I364 | B20 (rev-15) | L | II-B | "precoding vector" vs "beamforming vector" | the uploaded annotated PDF (rev-15) | kept "precoding vector" (ZF precoding throughout); "precoder(s)" unified to "precoding vector(s)" | superseded by the author's decision (rev-16, see I432–I433) |
| I365 | B21 (rev-15) | M | II-B ¶1 | power constraint: explain after the problem | the uploaded annotated PDF (rev-15) | removed from the signal model; P_tot defined after (P1) | fixed (rev-15) |
| I366 | B22 (rev-15) | L | (5) | "y_e" more common than r_e? | the uploaded annotated PDF (rev-15) | kept r_m, r_e: y_n is the MA y-coordinate (y_1 would be ambiguous), Y/Ȳ are AN gains of Eve | superseded by the author's decision (rev-16, see I432–I433) |
| I367 | B23 (rev-15) | L | (7) | same as B22 | the uploaded annotated PDF (rev-15) | same as B22 | superseded by the author's decision (rev-16, see I432–I433) |
| I368 | B24 (rev-15) | L | II-B | strike-out ", e.g., via multiuser detection" | the uploaded annotated PDF (rev-15) | deleted | fixed (rev-15) |
| I369 | B25 (rev-15) | L | II-B | strike-out "Because the BS does not know the receiver structure ..." | the uploaded annotated PDF (rev-15) | deleted | fixed (rev-15) |
| I370 | B26 (rev-15) | L | II-B | convey strong Eve / worst case | the uploaded annotated PDF (rev-15) | "We consider the worst case for secrecy, where Eve can cancel the signals of the other LUs before decoding s_m [26]." | fixed (rev-15) |
| I371 | B27 (rev-15) | L | II-B | "SINR of Eve for s_m" unclear | the uploaded annotated PDF (rev-15) | "the SINR of Eve for decoding s_m" | fixed (rev-15) |
| I372 | B28 (rev-15) | L | after (8) | "when it treats": state as a fact | the uploaded annotated PDF (rev-15) | "which upper-bounds the SINR of Eve obtained by treating ..." | fixed (rev-15) |
| I373 | B29 (rev-15) | L | II-B | "message" or "information"? | the uploaded annotated PDF (rev-15) | kept "confidential message" (standard wiretap-coding term) | kept (rev-15) |
| I374 | B30 (rev-15) | M | II-B, Fig. 2 | N_CI undefined/clashes with N | the uploaded annotated PDF (rev-15) | symbol removed ("many CIs"; Fig. 2 "Last CI") | fixed (rev-15) |
| I375 | B31 (rev-15) | L | II-B | "coding scheme" accurate? | the uploaded annotated PDF (rev-15) | "... is achievable for the m-th LU [24], [26]" | fixed (rev-15) |
| I376 | B32 (rev-15) | M | II-B | ergodic-rate paragraph: logic and redundancy | the uploaded annotated PDF (rev-15) | rewritten: encoding over many CIs → definitions (9) → achievable secrecy rate and ESSR (10) | fixed (rev-15) |
| I377 | B33 (rev-15) | L | after (10) | "wiretap rate of Eve for s_m" | the uploaded annotated PDF (rev-15) | "for the m-th LU" (same-type: III-C, IV-A) | fixed (rev-15) |
| I378 | B34 (rev-15) | M | (9)–(10) | ESSR at the end of a sentence; logic of (9), (10) | the uploaded annotated PDF (rev-15) | (9) defines R_m, R_e,m; (10) displays the ESSR; equation count unchanged | fixed (rev-15) |
| I379 | B35 (rev-15) | L | old II-D | "precoders" | the uploaded annotated PDF (rev-15) | "precoding vectors" | fixed (rev-15) |
| I380 | B36 (rev-15) | M | old II-D | solution stated before the problem | the uploaded annotated PDF (rev-15) | replaced by the protocol paragraph before (P1) (II-C) | fixed (rev-15) |
| I381 | B37 (rev-15) | M | old II-B | protocol placement/content (AN before its definition) | the uploaded annotated PDF (rev-15) | protocol moved after the signal model into II-C; Fig. 2 labels generic (no ZF, null-space AN or powers) | fixed (rev-15) |
| I382 | B38 (rev-15) | L | II-C | "stochastic" | the uploaded annotated PDF (rev-15) | kept: precise class of (P1) (expectations, per-realization variables); cf. [33] | kept (rev-15) |
| I383 | B39 (rev-15) | L | II-C | "precoders" | the uploaded annotated PDF (rev-15) | "precoding vectors" | fixed (rev-15) |
| I384 | B40 (rev-15) | M | II-C | difficulty statement too detailed | the uploaded annotated PDF (rev-15) | one sentence: no closed form, nonconcave in t, per-realization precoding vectors and AN covariance | fixed (rev-15) |
| I385 | B41 (rev-15) | M | old II-D | continuation of B36 | the uploaded annotated PDF (rev-15) | as B36 | fixed (rev-15) |
| I386 | B42 (rev-15) | M | after (P1) | "where (11b) holds for every realization": revise with moved content | the uploaded annotated PDF (rev-15) | P_tot; (11b) per realization; (11c)/(11d) with D_min and coupling; feasibility footnote | fixed (rev-15) |
| I387 | B43 (rev-15) | L | II-C | strike-out "which yields a deterministic problem ..." | the uploaded annotated PDF (rev-15) | deleted | fixed (rev-15) |
| I388 | B44 (rev-15) | L | II-C | strike-out "Finally, an AO algorithm ..." | the uploaded annotated PDF (rev-15) | deleted | fixed (rev-15) |
| I389 | B45 (rev-15) | M | II-C | roadmap sound; where to place the protocol? | the uploaded annotated PDF (rev-15) | protocol in II-C before (P1); roadmap: ZF-AN with long-term power allocation, then closed-form approximation in Section III | fixed (rev-15) |
| I390 | same-type (rev-15) | L | III-A, III-C, IV-A | "precoder(s)", "for s_m" outside Section II; "denotes (10)" after (10) became the ESSR | consistency with Section II | "precoding vector(s)"; "for the m-th LU"; "denotes R_m^sec in (10)" | fixed (rev-15) |
| I391 | C1 (rev-16) | L | III-A | "Precoding" → beamforming? | the uploaded annotated PDF (rev-16) | author decision (rev-16): "beamformer/beamforming" in the entire text; "ZF beamforming", "beamforming vector(s)"; Fig. 2 labels | fixed (rev-16) |
| I392 | C2 (rev-16) | L | III-A | "precoding" | the uploaded annotated PDF (rev-16) | as C1 | fixed (rev-16) |
| I393 | C3 (rev-16) | M | III-A | "ZF-AN design": coined label | the uploaded annotated PDF (rev-16) | removed everywhere ("ZF beamforming with null-space AN", "this design"); Section III title "Transmission Design and Ergodic Secrecy Rate Approximation" | fixed (rev-16) |
| I394 | C4 (rev-16) | L | III-A | "yields tractable SINRs ..." redundant | the uploaded annotated PDF (rev-16) | deleted | fixed (rev-16) |
| I395 | C5 (rev-16) | L | III-A | "precoder" | the uploaded annotated PDF (rev-16) | as C1 | fixed (rev-16) |
| I396 | C6 (rev-16) | L | III-A | "precoders" | the uploaded annotated PDF (rev-16) | as C1 | fixed (rev-16) |
| I397 | C7 (rev-16) | M | III-A | full rank, well-definedness, h_i^H w̄_m = 0: too detailed | the uploaded annotated PDF (rev-16) | "... is the normalized ZF beamforming vector, which eliminates the inter-user interference." | fixed (rev-16) |
| I398 | C8 (rev-16) | L | III-A | "as in [5], [27]": active voice, cite later | the uploaded annotated PDF (rev-16) | "Moreover, we transmit the AN isotropically in the null space of H^H(t) [5], [27], i.e., Σ = qP⊥" | fixed (rev-16) |
| I399 | C9 (rev-16) | L | III-A | AN interference and power: logic and tone | the uploaded annotated PDF (rev-16) | "the AN causes no interference to the LUs, and its total power (N−M)q is the same in every CI" | fixed (rev-16) |
| I400 | C10 (rev-16) | L | III-A | isotropic vs Eve-steered AN: logic and tone | the uploaded annotated PDF (rev-16) | "Unlike the AN steered toward the LoS component of Eve, which is considered as a benchmark in Section V-A, the isotropic AN does not rely on the CSI of Eve and thus also degrades eavesdroppers unknown to the BS." | fixed (rev-16) |
| I401 | C11 (rev-16) | M | III-A | "ZF-AN" | the uploaded annotated PDF (rev-16) | as C3 | fixed (rev-16) |
| I402 | C12 (rev-16) | M | III-A | why is the power not optimized per CI but jointly with t? | the uploaded annotated PDF (rev-16) | reason added: the leakage in a CI cannot be evaluated without the instantaneous CSI of Eve; long-term allocation, no optimization in each CI | fixed (rev-16) |
| I403 | C13 (rev-16) | M | III-A | "ZF-AN" | the uploaded annotated PDF (rev-16) | as C3 | fixed (rev-16) |
| I404 | C14 (rev-16) | L | III-A | "restricted" → reduce? | the uploaded annotated PDF (rev-16) | "Adopting this design in (P1), we obtain the following problem:" ("reduces to" would suggest equivalence; (P2) is a special case of (P1)) | fixed (rev-16) |
| I405 | C15 (rev-16) | M | (P2) | "R_m^sec(t,p_m,q) denotes (9) with ..." not intuitive | the uploaded annotated PDF (rev-16) | rates named R_m(t,p_m), R_e,m(t,p_m,q) after (14)–(15); objective of (P2) written as Σ[R_m − R_e,m]^+ | fixed (rev-16) |
| I406 | C16 (rev-16) | M | III-A | "ZF-AN" | the uploaded annotated PDF (rev-16) | as C3 | fixed (rev-16) |
| I407 | C17 (rev-16) | L | III-A | "precoders" | the uploaded annotated PDF (rev-16) | as C1 | fixed (rev-16) |
| I408 | C18 (rev-16) | L | III-A | "approximated" → obtained? | the uploaded annotated PDF (rev-16) | "closed-form approximations of R_m(t,p_m) and R_e,m(t,p_m,q) are obtained in Sections III-B and III-C" ("obtained" alone would overstate) | fixed (rev-16) |
| I409 | C19 (rev-16) | L | III-B | "in this quantity": vague antecedent | the uploaded annotated PDF (rev-16) | sentence removed with the Jensen display (C20) | fixed (rev-16) |
| I410 | C20 (rev-16) | M | III-B | LU approximation already in [16], [17]: keep only what is needed | the uploaded annotated PDF (rev-16) | III-B condensed to (17)–(20), one cited sentence ([16], [17], [23]) and one error sentence; Jensen display, Wishart inverse-mean formula and long accuracy argument removed; Rayleigh case kept as one sentence citing [Ngo2013] | fixed (rev-16) |
| I411 | C21 (rev-16) | M | III-B | focus on the Eve approximation | the uploaded annotated PDF (rev-16) | as C20; III-C presents the derivation of c_m and d as the main step | fixed (rev-16) |
| I412 | C22 (rev-16) | L | III-C | "ZF direction" correct? | the uploaded annotated PDF (rev-16) | "w̄_m" (normalized ZF beamforming vector) | fixed (rev-16) |
| I413 | C23 (rev-16) | L | III-C | "AN subspace" correct? | the uploaded annotated PDF (rev-16) | "P⊥" (null space of H^H(t)) | fixed (rev-16) |
| I414 | C24 (rev-16) | M | III-C | "g(t) | H(t) ~ CN(...)" correct? | the uploaded annotated PDF (rev-16) | notation correct but heavy: "Since g̃ is independent of H(t), the conditional means ... are given by (see Appendix A)"; distribution in words in App. A | fixed (rev-16) |
| I415 | C25 (rev-16) | L | III-C | "Hence, the conditional means ... (see Appendix A)" | the uploaded annotated PDF (rev-16) | rewritten with C24 | fixed (rev-16) |
| I416 | C26 (rev-16) | L | III-C | "them ... their" colloquial | the uploaded annotated PDF (rev-16) | "by replacing X_m and Y in (15) with E{X_m} and E{Y}, respectively" | fixed (rev-16) |
| I417 | C27 (rev-16) | L | III-C | strike-out of the concentration example | the uploaded annotated PDF (rev-16) | deleted; conditional variances in App. A removed; general moment formula kept (used in V-D) | fixed (rev-16) |
| I418 | C28 (rev-16) | L | III-C | "defined similarly to ζ_m" | the uploaded annotated PDF (rev-16) | "where ζ_e ≜ β̃_e/σ_e²" | fixed (rev-16) |
| I419 | C29 (rev-16) | L | III-C | "i.e., the average LoS energies ..." unnecessary | the uploaded annotated PDF (rev-16) | deleted | fixed (rev-16) |
| I420 | C30 (rev-16) | M | III-C | scaling invariance: update with the LU part to show the innovation | the uploaded annotated PDF (rev-16) | kept as the first step of the Eve derivation, building on (17)–(18); followed by the ratio-of-means display (25) | fixed (rev-16) |
| I421 | C31 (rev-16) | L | III-C | "In Appendix B": where defined? | the uploaded annotated PDF (rev-16) | each step described in the main text; "(see Appendix B)" only for the calibration algebra | fixed (rev-16) |
| I422 | C32 (rev-16) | M | III-C | reorganize the description of the approximation steps | the uploaded annotated PDF (rev-16) | three steps: scaling invariance → Gram matrix Φ(t); inverse replaced by Ω(t); ratio of means (25) and trace calibration (26) | fixed (rev-16) |
| I423 | C33 (rev-16) | L | III-C | "Without this calibration ... counted twice" redundant | the uploaded annotated PDF (rev-16) | deleted; App. B states the calibration constructively | fixed (rev-16) |
| I424 | C34 (rev-16) | M | Prop. 1 | re-present from the appendix results | the uploaded annotated PDF (rev-16) | three statements: range [0,N]; exact for κ_m = 0 (c_m = 1, d = N−M); errors vanish as κ_m → ∞ with fixed ratios; one interpretation sentence; App. B headings Range / Rayleigh fading / LoS-dominant LUs, new (54) | fixed (rev-16) |
| I425 | C35 (rev-16) | M | old III-D | mechanisms: placement, clarity, echoes | the uploaded annotated PDF (rev-16) | moved after (P3) as III-E; rate-oriented naming dropped; ρ_m defined at first use; explicit d(t) for M = 1 replaced by words; all conclusions echoed in IV and V | fixed (rev-16) |
| I426 | C36 (rev-16) | L | III-D | strike-out "in R̂_m^sec" | the uploaded annotated PDF (rev-16) | deleted | fixed (rev-16) |
| I427 | C37 (rev-16) | L | III-D | strike-out of the reason for dropping [·]^+ | the uploaded annotated PDF (rev-16) | "where the operator [·]^+ is dropped without loss of optimality" | fixed (rev-16) |
| I428 | C38 (rev-16) | M | III-D | surrogate justification: remove redundancy | the uploaded annotated PDF (rev-16) | "Unlike (P2), (P3) depends only on the statistical CSI. As the LoS components of the LUs dominate, ..."; (P3) now before the mechanisms | fixed (rev-16) |
| I429 | C39 (rev-16) | L | App. A | title → "Proof of ..." | the uploaded annotated PDF (rev-16) | "Proof of (22) and (23)" | fixed (rev-16) |
| I430 | C40 (rev-16) | L | App. B | title → "Proof of ..." | the uploaded annotated PDF (rev-16) | "Proof of Proposition 1"; calibration algebra behind (26) at its start | fixed (rev-16) |
| I431 | C41 (rev-16) | L | App. C | title → "Proof of ..." | the uploaded annotated PDF (rev-16) | "Derivation of the Gradient in (45)": App. C computes derivatives, it proves no statement; can become "Proof of (45)" if preferred | kept (rev-16, deviation explained) |
| I432 | author (rev-16) | L | entire text | "precoder/precoding" → "beamformer/beamforming" | author's message (rev-16) | abstract, introduction, II–V, Fig. 2 labels (figure exports regenerated); no "precod" remains | fixed (rev-16) |
| I433 | author (rev-16) | L | (5), (7) | r_m, r_e → y_m, y_e | author's message (rev-16) | renamed; supersedes I366/I367 | fixed (rev-16) |
| I434 | systemic-1 (rev-16) | M | III, IV, App. A–C, V-A | too many complex inline equations | author's Part II (rev-16) | complex inline math moved to displays ((21), (25), (35)–(36), (41)–(42), (46), (54), the complexity expression and the V-A covariance), replaced by words or deleted; counts in review/rev16_section3_plan.md P4 | fixed (rev-16) |
| I435 | systemic-2 (rev-16) | M | III, IV, App. A–C | excessive rigor and exhaustiveness | author's Part II (rev-16) | removed: ZF well-definedness, justification of the second equality of (14), bound-type clause, double-counting counterfactual, App. A variances, IV-A concavity chain and multiplier argument, bound and grid-period formulas, App. C justifications; statements used later are kept | fixed (rev-16) |
| I436 | notation (rev-16) | L | (5) vs II-A | y_m (received signal) and y_n (MA y-coordinate) share a letter after the author's rename | CLAUDE.md (one meaning per symbol) | proposal: rename the MA coordinates, e.g., t_n = [t_{n,x}, t_{n,y}]^T, or keep (indices m and n differ) | needs-decision |
| I437 | D1 (rev-17) | L | II-C footnote 3 | feasibility footnote: "redundancy" | the uploaded annotated PDF (rev-17) | deleted | fixed (rev-17) |
| I438 | D2 (rev-17) | L | III-C | "+" in "L(t) + H̃ in (17)": a mistake? | the uploaded annotated PDF (rev-17) | not a mistake (column scaling by B^{1/2}); reason stated explicitly, sum typeset unbreakable | fixed (rev-17) |
| I439 | D3 (rev-17) | L | (25) | "≜ c_m(t)" consistent with (26)? | the uploaded annotated PDF (rev-17) | ratio-of-means display (25) + "E{X̄_m} ≈ c_m(t) ≜ …" (26), same form as (27) | fixed (rev-17) |
| I440 | D4 (rev-17) | L | (25) | "argument omitted": do not omit | the uploaded annotated PDF (rev-17) | all arguments written in (25)–(26); clause deleted | fixed (rev-17) |
| I441 | D5 (rev-17) | M | III-E 1) | mention of [17] creates a logical disconnect | the uploaded annotated PDF (rev-17) | sentence deleted; contrast kept in V-A/V-C | fixed (rev-17) |
| I442 | D6 (rev-17) | L | III-E 1) | "which maximizes the ergodic sum rate" (with D5) | the uploaded annotated PDF (rev-17) | deleted with D5 | fixed (rev-17) |
| I443 | D7 (rev-17) | L | III-E 1) | "i.e." before the orthogonality condition | the uploaded annotated PDF (rev-17) | direct statement ("…, which yields v(t) = 0"); all 21 "i.e." removed (S2) | fixed (rev-17) |
| I444 | D8 (rev-17) | M | III-E 1) | κ_e = 0 sentence not understood | the uploaded annotated PDF (rev-17) | explicit chain: ξ_m = 1, ψ = N−M ⇒ (28) independent of t ⇒ MAs only decorrelate the LUs | fixed (rev-17) |
| I445 | D9 (rev-17) | L | III-E 2) | "(25) reduces to": add M = 1? | the uploaded annotated PDF (rev-17) | "However, for M = 1, (26) reduces to" | fixed (rev-17) |
| I446 | D10 (rev-17) | M | III-E 2) | "Hence, if κ_1 > 0 and κ_e > 0 …": core message? | the uploaded annotated PDF (rev-17) | mechanism stated (smaller ρ_1 ⇒ less leakage, more AN power at Eve ⇒ lower wiretap rate), then the ρ_1 = 0 conclusion | fixed (rev-17) |
| I447 | D11 (rev-17) | L | III-E 2) | "Therefore, unlike the ergodic rate, …" | the uploaded annotated PDF (rev-17) | "Therefore, the MAs can enhance the ergodic secrecy rate even if there is only a single LU." | fixed (rev-17) |
| I448 | D12 (rev-17) | L | III-E 3) | "into" | the uploaded annotated PDF (rev-17) | opening rewritten ("To reveal how the antenna positions affect the optimal AN power, …") | fixed (rev-17) |
| I449 | D13 (rev-17) | L | III-E 3) | "information–AN": coined | the uploaded annotated PDF (rev-17) | removed; α = fraction of the power allocated to the confidential signals | fixed (rev-17) |
| I450 | D14 (rev-17) | M | (33)–(34) | high-SNR slope and concavity not understood | the uploaded annotated PDF (rev-17) | (33) in the equivalent form log2(Pη_m/M) − log2(1/α + Ξ_m/(1−α)); rate loss convex by log-convexity [Boyd2004]; (34) equivalent first-order condition | fixed (rev-17) |
| I451 | D15 (rev-17) | M | (34) | when does Ξ_m(t) = Ξ hold? | the uploaded annotated PDF (rev-17) | e.g., M = 1 or κ_e = 0 (Ξ = 1/M); stated | fixed (rev-17) |
| I452 | D16 (rev-17) | M | III-E 3) | α* and AN-power insight not understood | the uploaded annotated PDF (rev-17) | explicit monotonicity (each summand of (34) increases with Ξ_m ⇒ α* decreases) and its meaning; M = 1, κ_e = 0 recovers [5] | fixed (rev-17) |
| I453 | D17 (rev-17) | L | (34a) | either (34) or (34b) | the uploaded annotated PDF (rev-17) | (P3.1) and (P3) numbered as single equations (35), (29) | fixed (rev-17) |
| I454 | D18 (rev-17) | L | IV-A | "however": contrast appropriate? | the uploaded annotated PDF (rev-17) | concession: "Although (P3.1) is nonconvex …, the optimal p for a given q …" | fixed (rev-17) |
| I455 | D19 (rev-17) | L | Alg. 2 | N_MM in the input list | the uploaded annotated PDF (rev-17) | removed | fixed (rev-17) |
| I456 | D20 (rev-17) | L | Alg. 2 | N_AO in the input list | the uploaded annotated PDF (rev-17) | removed | fixed (rev-17) |
| I457 | D21 (rev-17) | L | Alg. 2, IV-B | "or k = N_MM": no iteration caps in the paper | the uploaded annotated PDF (rev-17) | removed (line 9 and Stage-2 text) | fixed (rev-17) |
| I458 | D22 (rev-17) | L | Alg. 2, IV-C | "or N_AO iterations are reached" | the uploaded annotated PDF (rev-17) | removed (line 14 and IV-C text); code keeps the caps as safeguards (AO cap reached in 2/100 drops for N = 8, never for N = 12) | fixed (rev-17) |
| I459 | D23 (rev-17) | M | IV-C | complexity expression: incorrect presentation | the uploaded annotated PDF (rev-17) | single numbered line (62) with the dominant terms; N_AO, N_MM, N_δ redefined as (average) iteration counts | fixed (rev-17) |
| I460 | D24 (rev-17) | L | Fig. 3 | lines for simulation, markers for closed form? | the uploaded annotated PDF (rev-17) | kept: IEEE convention is lines = analytical, markers = Monte Carlo (caption states it); analysis in the report | kept (rev-17) |
| I461 | D25 (rev-17) | L | Fig. 4 | add MM only (N = 8) at 10 dB? | the uploaded annotated PDF (rev-17) | added (blue dotted); extra_fig4_mm10.m (100 drops, 249 s); fig4_convergence.m computes both SNRs | fixed (rev-17) |
| I462 | D26 (rev-17) | L | V-A | grid paragraph: too many details | the uploaded annotated PDF (rev-17) | one clause: λ/10, finer grids give a negligible ESSR improvement | fixed (rev-17) |
| I463 | D27 (rev-17) | L | V-A | "N_MM = 20" | the uploaded annotated PDF (rev-17) | removed | fixed (rev-17) |
| I464 | D28 (rev-17) | L | V-A | "N_AO = 50" | the uploaded annotated PDF (rev-17) | removed | fixed (rev-17) |
| I465 | D29 (rev-17) | M | V-A, V-B | standard-error paragraph read as Fig. 3; why ESSR; LU gap in Fig. 3(b); how 0.55% is obtained | the uploaded annotated PDF (rev-17) | standard-error sentences deleted; paragraph describes the evaluation; V-B now goes LUs → Eve → ESSR and explains the LU bias (t-independent) | fixed (rev-17) |
| I466 | D30 (rev-17) | M | V-A | benchmark introduction: readability | the uploaded annotated PDF (rev-17) | two lists with one short lead-in each | fixed (rev-17) |
| I467 | D31 (rev-17) | M | V-A | steered-AN bullet not readable | the uploaded annotated PDF (rev-17) | rewritten: scheme, then the effect on ψ in words | fixed (rev-17) |
| I468 | D32 (rev-17) | L | V, Figs. 5/7/8 | "Eve-aware": coined | the uploaded annotated PDF (rev-17) | "FPA with steered AN" in text, captions, legends and code | fixed (rev-17) |
| I469 | D33 (rev-17) | L | V-A | Σ = (N−M)qP⊥ḡḡᴴP⊥/Ȳ: presentation | the uploaded annotated PDF (rev-17) | Σ = (N−M)q ūūᴴ with ū = P⊥ḡ/‖P⊥ḡ‖ (inline) | fixed (rev-17) |
| I470 | D34 (rev-17) | M | V-A | ψ replaced by (N−M)(κ_e d + 1): not understood | the uploaded annotated PDF (rev-17) | "increases the LoS part of the AN power received by Eve by a factor of N−M. Accordingly, ψ(t) in (28) is replaced by …" | fixed (rev-17) |
| I471 | D35 (rev-17) | L | Fig. 5(b) | keep only the proposed prediction line? | the uploaded annotated PDF (rev-17) | done; caption and V-C text updated; all four predictions still checked in verify_numbers | fixed (rev-17) |
| I472 | M1 (rev-17) | M | III-C, old App. A | App. A too thin; present as Lemma/Proposition? | author's Part II (rev-17) | no expansion (standard computation); new Lemma 1 (noncentral chi-square, conditional means (22)–(23)) with its proof in the main text; App. A deleted; V-D cites Lemma 1 | fixed (rev-17) |
| I473 | M2 (rev-17) | M | IV-B, old App. C | move the gradient derivation into the main text? | author's Part II (rev-17) | moved as item 3) "Gradient of F(t_n)" with (46)–(57), top-down narrative, single-column displays; App. C deleted; envelope-theorem basis of (40) in IV-A; single "Appendix" left | fixed (rev-17) |
| I474 | M3 (rev-17) | M | V | too many percentages (41) | author's Part II (rev-17) | 10 kept at key points, 31 rewritten qualitatively (table in review/rev17_plan.md); new verify_numbers checks for the qualitative claims | fixed (rev-17) |
| I475 | S2 (rev-17) | L | entire text | "i.e." (21 occurrences) | author's note D7 | all replaced by direct statements | fixed (rev-17) |

## Round rev-18 — full-manuscript review (report only, no manuscript changes; see `review/rev18_review_report.txt`, ordered by section)

| ID | Item | Sev | Location | Finding | Basis | Proposal | Status |
|---|---|---|---|---|---|---|---|
| I476 | T-01 | L | Title | optional: hyphenation; AN not in the title | review/rev18_review_report.txt | keep (optional AN-aided variant) | deferred (not selected by the author in rev-19) |
| I477 | A-01 | L | Abstract S1 l. 65 | six acronyms in S1; "ZF" not reused in the abstract | review/rev18_review_report.txt | drop "(ZF)" | deferred (not selected by the author in rev-19) |
| I478 | A-02 | L | Abstract S2 l. 65 | "the statistical CSI" does not say whose | review/rev18_review_report.txt | "of the LUs and Eve" | fixed (rev-19) |
| I479 | A-03 | M | Abstract S3 l. 65; contribution 1 l. 85 | "reduce the confidential signal power" reads as the transmit power | review/rev18_review_report.txt | "... received by Eve and increase the AN power that it receives" | fixed (rev-19; kept as the core insight, phrasing polished) |
| I480 | A-04 | L | Abstract S6 l. 65 | "and" chain; "allocates" vs "can achieve" | review/rev18_review_report.txt | "... and requires fewer antennas for a target ESSR" | fixed (rev-19; clause deleted) |
| I481 | I-01 | L | I ¶2 l. 79 | "legitimate receivers" vs LUs; "at a high complexity" vague | review/rev18_review_report.txt | "the LUs"; "which incurs a high computational complexity" | fixed (rev-19) |
| I482 | I-02 | L | I ¶3 l. 81 | "and AN" lacks the article | review/rev18_review_report.txt | "and the AN" | fixed (rev-19) |
| I483 | I-03 | L | I ¶4 l. 83 | "of the LUs at the base station (BS)" ambiguous; repeats the abstract | review/rev18_review_report.txt | "whereas the BS adapts ZF beamforming ... in each CI" | fixed (rev-19) |
| I484 | I-04 | M | contribution 1 l. 85 | "ZF direction"/"AN subspace" (cf. C22/C23); duplicates the abstract; Lemma 1/Prop. 1 guarantees absent | review/rev18_review_report.txt | rewritten bullet in the report | fixed (rev-19; recommendations (1) and (2) only) |
| I485 | I-05 | L | contribution 2 l. 86 | closed-form gradient not mentioned (optional) | review/rev18_review_report.txt | "... and yields its gradient in closed form" | fixed (rev-19) |
| I486 | I-06 | M | contribution 3 l. 87 | "accuracy of the derived approximations" overclaims: (19) follows [17], [18] and underestimates by about 2 bps/Hz | review/rev18_review_report.txt | "the derived wiretap-rate approximation" | fixed (rev-19) |
| I487 | I-07 | L | organization l. 90 | description of Section III incomplete | review/rev18_review_report.txt | add transmission design and secrecy mechanisms | fixed (rev-19) |
| I488 | I-08 | L | Notation l. 92 | Var{·} unused; ∇ undefined; "Notations" | review/rev18_review_report.txt | delete Var; define ∇; "Notation:" | fixed (rev-19) |
| I489 | II-A-01 | L | II-A l. 198 | K defined far from its first use in III-B (optional) | review/rev18_review_report.txt | define with L(t) in III-B | fixed (rev-19) |
| I490 | II-A-02 | L | II-A l. 200 | "Similar to [12], [17]" | review/rev18_review_report.txt | "As in [12], [17]" | fixed (rev-19) |
| I491 | II-B-01 | L | (10) l. 232 | (10) restates the inline definition and is never referenced | review/rev18_review_report.txt | display R_m^sec ≜ [R_m − R_e,m]^+ instead | fixed (rev-19) |
| I492 | II-C-01 | L | II-C l. 281 | "which is challenging to solve" is filler | review/rev18_review_report.txt | delete | fixed (rev-19) |
| I493 | II-C-02 | L | II-C l. 281 | nonconcavity in t has no model-level cause | review/rev18_review_report.txt | "due to the phase terms in (1)" | deferred (not selected by the author in rev-19) |
| I494 | III-A-01 | M | III-A l. 299 | reason for the long-term powers is incomplete: the conditional means of Lemma 1 are computable in each CI | review/rev18_review_report.txt | "To avoid an optimization in each CI, ..."; optional footnote | fixed (rev-19) |
| I495 | III-A-02 | L | III-A l. 297 | "is considered as a benchmark"; q of the isotropic AN uses Eve's statistics | review/rev18_review_report.txt | "serves as"; "the direction of the isotropic AN" | fixed (rev-19) |
| I496 | III-A-03 | L | III-A l. 304 | comma before the second predicate | review/rev18_review_report.txt | "... and are thus denoted" | fixed (rev-19) |
| I497 | III-B-01 | L | III-B l. 329–333 | one paragraph with five functions; "it can be verified that [29]" | review/rev18_review_report.txt | split; "it follows from [29] that" | fixed (rev-19) |
| I498 | III-C-01 | M | III-C l. 337 | contrast imprecise: γ_m also varies with H(t) | review/rev18_review_report.txt | Gram-matrix dependence vs direction dependence | fixed (rev-19) |
| I499 | III-C-02 | L | III-C l. 366 | bold X clashes with X_m | review/rev18_review_report.txt | S ∈ C^{M×M} | deferred (not selected by the author in rev-19) |
| I500 | III-C-03 | H | III-C l. 370–373, (27); App. l. 713 | derivation of d(t) opaque (antecedents, bare "This yields", no intermediate display) | review/rev18_review_report.txt | display E{P⊥} ≈ (1−χ(t))(I_N − Π(t)) with χ(t) in the main text | fixed (rev-19) |
| I501 | III-C-04 | L | III-C l. 378 | "as the approximations in [17], [27]" ungrammatical | review/rev18_review_report.txt | "Unlike (19) and the approximations in [17], [27], which ..." | fixed (rev-19) |
| I502 | III-C-05 | L | (24), (28) | arguments of R_e,m omitted on the left-hand sides (cf. D4) | review/rev18_review_report.txt | R_e,m(t,p_m,q) | fixed (rev-19) |
| I503 | III-D-01 | H | III-D l. 399 | "Unlike (P2), (P3) depends only on the statistical CSI" is false: (P2) does too | review/rev18_review_report.txt | "(P3) is in closed form and can be evaluated ... without averaging over channel realizations" | fixed (rev-19) |
| I504 | III-D-02 | L | III-D l. 399 | "surrogate of"; scope limited to the positions | review/rev18_review_report.txt | "surrogate for (P2) in the long-term design" | fixed (rev-19) |
| I505 | III-E-01 | L | III-E 1) l. 410 | heading names one of three mechanisms (optional) | review/rev18_review_report.txt | rename | fixed (rev-19; author's heading) |
| I506 | III-E-02 | M | III-E 3) l. 423 | implicit step: why the optimal α minimizes the summed rate losses | review/rev18_review_report.txt | "Since the first term in (33) does not depend on α, ..." | fixed (rev-19) |
| I507 | III-E-03 | M | III-E 3) l. 427 | monotonicity of α* also needs the left-hand side of (34) to increase with α | review/rev18_review_report.txt | "increases with α and with each Ξ_m(t)" | fixed (rev-19) |
| I508 | IV-01 | L | IV intro l. 432; IV-B l. 482 | difficulties stated twice; no model-level cause | review/rev18_review_report.txt | tie to (30)–(31); IV-B keeps the subproblem-specific part | fixed (rev-19; recommendation (1) only) |
| I509 | IV-A-01 | L | IV-A l. 448, 452 | "argument omitted" notes after the use; q omitted in (38) | review/rev18_review_report.txt | move before (35); write η_e,m(q) | fixed (rev-19; t written explicitly instead of an omission note) |
| I510 | IV-A-02 | L | IV-A l. 454 | P_s(q) used once | review/rev18_review_report.txt | q < q_max | fixed (rev-19) |
| I511 | IV-A-03 | L | IV-A l. 458 | citation between a noun and an inline equation | review/rev18_review_report.txt | "... which follows from (38) and the KKT conditions [30]" | fixed (rev-19) |
| I512 | IV-A-04 | L | IV-A l. 460–464 | (40) not used by Algorithm 1 (optional) | review/rev18_review_report.txt | state its interpretive role | fixed (rev-19) |
| I513 | IV-B-01 | L | IV-B l. 482 | index set i, m ∈ M ∪ {e} imprecise | review/rev18_review_report.txt | m ∈ M ∪ {e}, i ∈ M | fixed (rev-19) |
| I514 | IV-B-02 | L | IV-B l. 509; IV-C l. 591 | Stage 1 complexity O(\|G\|M²) vs O(\|G\|(M²+N)) | review/rev18_review_report.txt | unify | fixed (rev-19) |
| I515 | IV-B-03 | L | IV-B l. 517 | "differentiating the entries of l_n, (43), and Ω = Φ⁻¹ with (42)" | review/rev18_review_report.txt | reword | fixed (rev-19) |
| I516 | IV-B-04 | L | (51)–(57) | mixed dot and ∂/∂u_n notation (optional) | review/rev18_review_report.txt | s ≜ vᴴΩv; tr(Ω̇) | fixed (rev-19; dot notation for all derivatives with respect to u_n) |
| I517 | IV-B-05 | L | IV-B l. 545 | forward reference to (60) | review/rev18_review_report.txt | "obtained below in (60)" or move | fixed (rev-19) |
| I518 | IV-B-06 | L | IV-B l. 555 | 51-word projection sentence | review/rev18_review_report.txt | three sentences | fixed (rev-19) |
| I519 | IV-B-07 | M | Abstract l. 65; contribution 2 l. 86 | "majorization–minimization" for a maximization with a minorizer | review/rev18_review_report.txt | "minorization–maximization (MM)" | fixed (rev-19) |
| I520 | V-01 | M | Figs. 3–4; V-A l. 623; V-B l. 647, 651 | figure numbers opposite to the discussion order | review/rev18_review_report.txt | swap Figs. 3 and 4; move "(10⁴ in Fig. 3)" | fixed (rev-19) |
| I521 | V-A-01 | H | V-A l. 621; Fig. 4 caption l. 612; l. 628, 699 | "UPA" undefined since footnote 3 was deleted (D1) | review/rev18_review_report.txt | define at first use and in the caption | fixed (rev-19; recommendation (1) only, caption unchanged) |
| I522 | V-A-02 | L | V-A l. 619, 623 | two paragraphs open with "Unless otherwise specified" | review/rev18_review_report.txt | "All the results are averaged ..." | fixed (rev-19) |
| I523 | V-A-03 | L | V-A l. 619 | φ̃ reuses the NLoS tilde | review/rev18_review_report.txt | φ₀ | fixed (rev-19) |
| I524 | V-A-04 | L | V-A l. 623 | choppy sentence; (15) does not hold for the steered AN | review/rev18_review_report.txt | "While ..., ... (e.g., (14) and (15) for the isotropic AN)" | fixed (rev-19) |
| I525 | V-A-05 | L | Fig. 6 caption l. 661 | "Proposed" defined only in the Fig. 6 caption | review/rev18_review_report.txt | define once in V-A | fixed (rev-19) |
| I526 | V-B-01 | L | V-B 1) l. 647 | no takeaway sentence (optional) | review/rev18_review_report.txt | add one sentence | fixed (rev-19) |
| I527 | V-B-02 | L | V-B 2) l. 653 | for the steered AN the approximation is (28) with a modified ψ | review/rev18_review_report.txt | refer to the approximation in Section V-A | fixed (rev-19) |
| I528 | V-C-01 | L | V-C l. 673 | "Specifically" introduces a reason | review/rev18_review_report.txt | "This is because ..." | fixed (rev-19) |
| I529 | V-C-02 | M | V-C l. 673 | ψ of the rate-oriented MA nearly doubles (13.3 → 25.6), not discussed | review/rev18_review_report.txt | add the by-product clause | fixed (rev-19) |
| I530 | V-C-03 | M | V-C l. 677 | robustness paragraph interrupts Fig. 5(a) → 5(b) | review/rev18_review_report.txt | move to the end of V-C | fixed (rev-19; robustness paragraph deleted) |
| I531 | V-C-04 | L | V-C l. 681 | cause/effect order inverted; "the MAs" ambiguous | review/rev18_review_report.txt | reorder; "the proposed design" | fixed (rev-19) |
| I532 | V-D-01 | M | V-D 2) l. 699 | 15-sentence paragraph; 47-word M = 1 sentence | review/rev18_review_report.txt | split the paragraph and the sentence | fixed (rev-19) |
| I533 | V-D-02 | L | V-D 2) l. 699 | "power cost of the ZF beamforming" vague | review/rev18_review_report.txt | "effective channel gains ... decrease with M" | fixed (rev-19) |
| I534 | V-D-03 | L | V-D 3) l. 703 | "spatial information" no longer in III-E | review/rev18_review_report.txt | "the Eve-related mechanisms in Section III-E vanish" | fixed (rev-19) |
| I535 | V-D-04 | M | V-D 3) l. 703 | 44- and 57-word sentences with nested clauses | review/rev18_review_report.txt | split ("On the one hand ... On the other hand ...") | fixed (rev-19) |
| I536 | V-D-05 | L | l. 697, 703 | "proposed positioning" vs "proposed design" | review/rev18_review_report.txt | "the proposed design" | fixed (rev-19) |
| I537 | VI-01 | L | VI l. 708 | ", and its objective value"; "rate-oriented MA design" | review/rev18_review_report.txt | "whose objective value"; "rate-oriented MA" | fixed (rev-19) |
| I538 | APP-01 | M | App. l. 731 | double "so that" plus a which-clause (rev-17 regression) | review/rev18_review_report.txt | three short sentences | fixed (rev-19) |
| I539 | APP-02 | L | App. l. 713 | "As in Section III-C, we assume B = I_M" inaccurate pointer | review/rev18_review_report.txt | state the invariance to the column scaling | fixed (rev-19) |
| I540 | APP-03 | L | App. l. 713–717 | depends on III-C-03 (I500) | review/rev18_review_report.txt | keep only the calibration of χ | fixed (rev-19) |
| I541 | REF-01 | L | refs [11], [22]; I305 | issue/month missing; I305 still open | review/rev18_review_report.txt | complete the entries; decide I305 | checked (rev-19): Crossref lists no issue or month for either article, entries unchanged; I305 still needs the author's decision |
| I542 | G-01 | M | 23 × "Hence," | overuse; some without causality (l. 619, 673) | review/rev18_review_report.txt | at most 10; vary the connectors | fixed (rev-19) |
| I543 | G-02 | M | abstract/contributions vs body | "information leakage" (13×) vs "confidential signal power received by Eve"; first use (l. 299) before it is named | review/rev18_review_report.txt | define once at (21) | fixed (rev-19; recommendation (2) only) |
| I544 | G-03 | L | notation | y_n/y_m (I436), u_n/ū/U, X/X_m, tilde reuse | review/rev18_review_report.txt | keep y; optional ū → f̄ | deferred (not selected by the author in rev-19) |
| I545 | G-04 | L | (11b), (11d), (39), (61) | equation tags wrap | review/rev18_review_report.txt | shorten or split | fixed (rev-19) |
| I546 | G-05 | L | (P1)–(P3.2.n) | two numbering styles; D17 accepts both (optional) | review/rev18_review_report.txt | keep | deferred (not selected by the author in rev-19) |

## Round rev-20 — author's Section IV annotations (E1–E45) and independent issues M1–M4 (plan in `review/rev20_plan.md`, report in `review/rev20_revision_report.txt`)

| ID | Item | Sev | Location | Finding | Basis | Proposal | Status |
|---|---|---|---|---|---|---|---|
| I547 | E1 (rev-20) | L | III-C after Prop. 1 | "shows that" -> "reveal that"? | the uploaded annotated PDF (rev-20) | "reveals that" | fixed (rev-20) |
| I548 | E2 (rev-20) | M | III-E | section disconnected from the problem-solving flow | the uploaded annotated PDF (rev-20) | mechanisms moved to III-D (after the approximations, with linking sentences); (P3) is III-E; high-SNR AN analysis moved to IV-A | fixed (rev-20) |
| I549 | E3 (rev-20) | L | old III-E 3) | sentence on the two terms of (34) hard to read | the uploaded annotated PDF (rev-20) | "The second term in (41) is the rate loss due to eavesdropping, which does not grow with P_tot, since ..." | fixed (rev-20) |
| I550 | E4 (rev-20) | L | old III-E 3) | identical-Xi closed form poorly presented | the uploaded annotated PDF (rev-20) | "In particular, if all the LUs have the same Xi_m(t) = Xi, then alpha* = 1/(1+sqrt(Xi)) in closed form" | fixed (rev-20) |
| I551 | E5 (rev-20) | L | old III-E 3) | M = 1, kappa_e = 0 recovering [5] not important | the uploaded annotated PDF (rev-20) | deleted | fixed (rev-20) |
| I552 | E6 (rev-20) | L | old III-E 3) title | title unclear | the uploaded annotated PDF (rev-20) | paragraph moved to IV-A without a heading; first sentence states its purpose | fixed (rev-20) |
| I553 | E7 (rev-20) | L | IV intro | "with respect to" | the uploaded annotated PDF (rev-20) | "with respect to (w.r.t.)" at the first use (Notation), "w.r.t." afterwards | fixed (rev-20) |
| I554 | E8 (rev-20) | L | IV intro | "because ... due to" | the uploaded annotated PDF (rev-20) | "since the oscillating LoS correlations in (30) and (31) render F nonconcave w.r.t. t and ..." | fixed (rev-20) |
| I555 | E9 (rev-20) | M | IV intro | favorable properties anticipate later content | the uploaded annotated PDF (rev-20) | deleted; AO stated directly | fixed (rev-20) |
| I556 | E10 (rev-20) | L | (35) | F_m on two lines | the uploaded annotated PDF (rev-20) | one line (log2 of a ratio) | fixed (rev-20) |
| I557 | E11 (rev-20) | L | (35) | ";" in F_m(p;q) | the uploaded annotated PDF (rev-20) | F_m(p,q) (q is optimized in (P3.1)) | fixed (rev-20) |
| I558 | E12 (rev-20) | L | IV-A | "with respect to" | the uploaded annotated PDF (rev-20) | "w.r.t." | fixed (rev-20) |
| I559 | E13 (rev-20) | L | IV-A | "verified" | the uploaded annotated PDF (rev-20) | "By (37), ..." | fixed (rev-20) |
| I560 | E14 (rev-20) | L | IV-A | sentence on the nonconvexity of (P3.1) | the uploaded annotated PDF (rev-20) | split into nonconvexity statement and solution strategy | fixed (rev-20) |
| I561 | E15 (rev-20) | L | IV-A | "main-channel" | the uploaded annotated PDF (rev-20) | sentence removed | fixed (rev-20) |
| I562 | E16 (rev-20) | L | IV-A | "wiretap-channel" | the uploaded annotated PDF (rev-20) | sentence removed | fixed (rev-20) |
| I563 | E17 (rev-20) | L | IV-A | "parallel Gaussian wiretap channels" accurate? | the uploaded annotated PDF (rev-20) | "the same structure as the power allocation over parallel wiretap channels in [24], [25]" | fixed (rev-20) |
| I564 | E18 (rev-20) | M | old (40) | p*_m = 0 before (40); [.]^+ needed? | the uploaded annotated PDF (rev-20) | inactive LUs handled at the definition of M_a(q); old (40) replaced by the KKT quadratic (39) | fixed (rev-20) |
| I565 | E19 (rev-20) | L | old (40) | center | the uploaded annotated PDF (rev-20) | single centered display (39) | fixed (rev-20) |
| I566 | E20 (rev-20) | L | old (40) | "where" before definitions | the uploaded annotated PDF (rev-20) | mu_m and Delta_m no longer used | fixed (rev-20) |
| I567 | E21 (rev-20) | M | old (41) paragraph | envelope-theorem paragraph has no value | the uploaded annotated PDF (rev-20) | deleted | fixed (rev-20) |
| I568 | E22 (rev-20) | L | IV-B | "slight abuse of notation" redundant | the uploaded annotated PDF (rev-20) | deleted | fixed (rev-20) |
| I569 | E23 (rev-20) | L | IV-B | display (P3.2) | the uploaded annotated PDF (rev-20) | displayed as (43) | fixed (rev-20) |
| I570 | E24 (rev-20) | L | IV-B | phase/period details too detailed | the uploaded annotated PDF (rev-20) | macro statement; period bound kept in one clause in Stage 1 | fixed (rev-20) |
| I571 | E25 (rev-20) | L | IV-B | "element-wise" | the uploaded annotated PDF (rev-20) | removed | fixed (rev-20) |
| I572 | E26 (rev-20) | L | IV-B | "To reduce the problem dimension" | the uploaded annotated PDF (rev-20) | "As in [17], we optimize t_n with the other antenna positions fixed ..." | fixed (rev-20) |
| I573 | E27 (rev-20) | L | IV-B | "F(t_n) denotes F as a function of t_n" redundant | the uploaded annotated PDF (rev-20) | single definition below (44) | fixed (rev-20) |
| I574 | E28 (rev-20) | M | IV-B | logical interruption | the uploaded annotated PDF (rev-20) | rewritten as cause -> consequence | fixed (rev-20) |
| I575 | E29 (rev-20) | L | IV-B | "trapped" | the uploaded annotated PDF (rev-20) | removed (IV-B, V-B) | fixed (rev-20) |
| I576 | E30 (rev-20) | M | IV-B, V-B | Fig. 3 only shows more iterations for MM only? | the uploaded annotated PDF (rev-20) | stored results: MM only 0.76-0.77 bps/Hz lower at iteration 50 but still increasing; text changed to slow progress and fast convergence | fixed (rev-20) |
| I577 | E31 (rev-20) | L | IV-B | "The" -> "Moreover," | the uploaded annotated PDF (rev-20) | done | fixed (rev-20) |
| I578 | E32 (rev-20) | L | IV-B | strike "1) Rank-one structure:" | the uploaded annotated PDF (rev-20) | removed | fixed (rev-20) |
| I579 | E33 (rev-20) | L | IV-B | strike "2)" | the uploaded annotated PDF (rev-20) | removed | fixed (rev-20) |
| I580 | E34 (rev-20) | L | IV-B | strike "4)" | the uploaded annotated PDF (rev-20) | removed | fixed (rev-20) |
| I581 | E35 (rev-20) | L | gradient | "where" before derivatives | the uploaded annotated PDF (rev-20) | added | fixed (rev-20) |
| I582 | E36 (rev-20) | L | gradient | strike "3)" | the uploaded annotated PDF (rev-20) | removed | fixed (rev-20) |
| I583 | E37 (rev-20) | M | gradient | placement | the uploaded annotated PDF (rev-20) | moved after Stage 2 | fixed (rev-20) |
| I584 | E38 (rev-20) | M | gradient | dot notation vs IEEE conventions; use defined symbols | the uploaded annotated PDF (rev-20) | partial-derivative notation on defined symbols; b, r, tau_m, Lambda_u removed; 12 -> 8 equations | fixed (rev-20) |
| I585 | E39 (rev-20) | L | Stage 2 | "replacing it" | the uploaded annotated PDF (rev-20) | "its first-order Taylor expansion ... is a global lower bound ..., which yields" | fixed (rev-20) |
| I586 | E40 (rev-20) | H | (51) | projection only superficially justified | the uploaded annotated PDF (rev-20) | completed-square display (52), projection form, edge/vertex argument | fixed (rev-20) |
| I587 | E41 (rev-20) | L | Fig. 3 | swap solid and dotted lines? | the uploaded annotated PDF (rev-20) | kept (proposed = solid, benchmark = dotted); legend "Algorithm 1"; author may still request the swap | kept (rev-20; see report) |
| I588 | E42 (rev-20) | H | (51) | same as E40 | the uploaded annotated PDF (rev-20) | same as E40 | fixed (rev-20) |
| I589 | E43 (rev-20) | L | backtracking | readability, redundancy | the uploaded annotated PDF (rev-20) | two sentences | fixed (rev-20) |
| I590 | E44 (rev-20) | L | (53) | one row | the uploaded annotated PDF (rev-20) | one row | fixed (rev-20) |
| I591 | E45 (rev-20) | L | MM stopping | too detailed | the uploaded annotated PDF (rev-20) | condensed | fixed (rev-20) |
| I592 | M1 (rev-20) | M | IV-A | closed-form water-filling via eigenvalues? | the uploaded annotated PDF (rev-20) / author's Part II | not possible in general (degree-2^(K-1) equation for the water level); semi-closed form kept with explicit Lagrangian/KKT; quadratic (39) | fixed (rev-20) |
| I593 | M2 (rev-20) | M | IV-A | missing Lagrangian | the uploaded annotated PDF (rev-20) / author's Part II | Lagrangian (38) and KKT conditions displayed; envelope-theorem part deleted | fixed (rev-20) |
| I594 | M3 (rev-20) | M | IV-A, Alg. 1 | q search overcomplicated | the uploaded annotated PDF (rev-20) / author's Part II | Algorithm 1 deleted; one-dimensional search (40); refinement only in V-A; AO algorithm renumbered as Algorithm 1 | fixed (rev-20) |
| I595 | M4 (rev-20) | M | (51) | solve (61) by CVX? | the uploaded annotated PDF (rev-20) / author's Part II | exact projection kept and proved; CVX unnecessary (numerical, slower, innermost loop) | fixed (rev-20) |
| I596 | F1 (rev-21) | L | (P3.1) | put F_m in (34); state eta_e,m in the sentence | the uploaded annotated PDF (rev-21) / independent review of Section V | explicit log-ratio objective in (34); eta_e,m defined inline; F_m(p_m,q) = m-th term; old (35), (36) removed | fixed (rev-21) |
| I597 | F2 (rev-21) | M | (37) | closed-form expression should be given | the uploaded annotated PDF (rev-21) / independent review of Section V | p*_m = [(sqrt(Delta_m^2+4Delta_m/(nu ln2)) - Delta_m)/2 - 1/eta_m(t)]^+, Delta_m = 1/eta_e,m - 1/eta_m (equivalent to the form of [24]); one line; water-level interpretation | fixed (rev-21) |
| I598 | F3 (rev-21) | M | IV-A KKT | logic unclear | the uploaded annotated PDF (rev-21) / independent review of Section V | KKT (necessary and sufficient) -> stationarity is a quadratic -> positive root gives (37); [.]^+ condition stated; bisection on nu | fixed (rev-21) |
| I599 | F4 (rev-21) | L | IV-B rank-one | omega_m, c_m, d incomplete | the uploaded annotated PDF (rev-21) / independent review of Section V | arguments (t) added | fixed (rev-21) |
| I600 | F5 (rev-21) | L | IV-A | strike pointer to V-C | the uploaded annotated PDF (rev-21) / independent review of Section V | deleted | fixed (rev-21) |
| I601 | F6 (rev-21) | M | IV-A high-SNR | too long; unclear logic; no closed form; Fig. 5(b) line unclear | the uploaded annotated PDF (rev-21) / independent review of Section V | rewritten (sign argument -> unique root of (40), found by bisection; monotonic in Xi_m; closed form for equal Xi_m, e.g., M = 1); no general closed form (degree M+1 polynomial; mean-based forms err by up to 0.18 on stored Xi_m); Fig. 5 caption says how the line is computed | fixed (rev-21) |
| I602 | F7 (rev-21) | M | gradient | u_n needed? why not t_n | the uploaded annotated PDF (rev-21) / independent review of Section V | u_n, a_{m,u}, a_{e,u} removed; derivatives w.r.t. x_n, y_n by substitution (tensors avoided) | fixed (rev-21) |
| I603 | F8 (rev-21) | M | (49)-(50) text | projection narration | the uploaded annotated PDF (rev-21) / independent review of Section V | rewritten as projection -> interior/edge/vertex -> closed-form candidates -> exact without a solver | fixed (rev-21) |
| I604 | F9 (rev-21) | L | gradient | matrix-vector: coined word? | the uploaded annotated PDF (rev-21) / independent review of Section V | sentence deleted (standard term, no longer used) | fixed (rev-21) |
| I605 | F10 (rev-21) | L | IV-B | complexity belongs to IV-C | the uploaded annotated PDF (rev-21) / independent review of Section V | O(.) statements removed from IV-B (rank-one text, Stage 1, Stage 2, gradient); kept in IV-C | fixed (rev-21) |
| I606 | F11-F12, F19 (rev-21) | L | Alg. 1, IV-C | only F? | the uploaded annotated PDF (rev-21) / independent review of Section V | F(t_n) for MM and candidate evaluations; F(t,p,q) for AO | fixed (rev-21) |
| I607 | F13 (rev-21) | M | (59) | move monotonicity to convergence | the uploaded annotated PDF (rev-21) / independent review of Section V | moved to IV-C with reasons for both inequalities | fixed (rev-21) |
| I608 | F14 (rev-21) | M | IV-C convergence | upper bound unclear | the uploaded annotated PDF (rev-21) / independent review of Section V | explicit bound sum_m log2(1+zeta_m(N-M)(kappa_m+1)P_tot) from (20); nondecreasing + bounded -> converges | fixed (rev-21) |
| I609 | F15-F17, F20, F27 (rev-21) | L | (60), V-A | N_AO, N_MM, N_delta, N_b | the uploaded annotated PDF (rev-21) / independent review of Section V | I_AO, I_MM, I_delta, I_b (I_delta, not I_sigma: sigma is the noise power) | fixed (rev-21) |
| I610 | F18 (rev-21) | L | IV-C | strike Initialization paragraph | the uploaded annotated PDF (rev-21) / independent review of Section V | deleted; multi-start kept in one V-A sentence | fixed (rev-21) |
| I611 | F21 (rev-21) | L | IV-C | 'For a fine grid ...' needed? | the uploaded annotated PDF (rev-21) / independent review of Section V | removed; (60) includes all terms | fixed (rev-21) |
| I612 | F22-F24 (rev-21) | L | IV-C | 'trials'; 'per' accurate? | the uploaded annotated PDF (rev-21) / independent review of Section V | 'for each MA in each AO iteration', 'backtracking steps in each MM iteration' | fixed (rev-21) |
| I613 | F25 (rev-21) | L | IV-C | logic of the last sentence | the uploaded annotated PDF (rev-21) / independent review of Section V | rewritten: once per frame, cost shared by the CIs; per-CI cost O(NM^2+M^3) | fixed (rev-21) |
| I614 | F26 (rev-21) | L | V intro | generic template | the uploaded annotated PDF (rev-21) / independent review of Section V | 'simulation results are provided to evaluate the performance of the proposed design' | fixed (rev-21) |
| I615 | F28-F35 (rev-21) | L | V-A | parameters, Eve location, initialization, Monte Carlo | the uploaded annotated PDF (rev-21) / independent review of Section V | described in words; strikes applied; 'a challenging case'; rho_1 sentence deleted; Monte Carlo sentence shortened (kept: all ESSRs are Monte Carlo values) | fixed (rev-21) |
| I616 | F36 (rev-21) | M | V-A | too many parts | the uploaded annotated PDF (rev-21) / independent review of Section V | three blocks (system, algorithm/evaluation, one benchmark list); numbered run-in headings in V-B, V-D removed | fixed (rev-21) |
| I617 | F37-F43 (rev-21) | L | benchmarks | strikes; redundant sentences; FPA power; steered AN wordy; [.]^+ elaboration | the uploaded annotated PDF (rev-21) / independent review of Section V | applied; each item states its power allocation (solving (P3.1)); steered AN in two sentences | fixed (rev-21) |
| I618 | F44-F48 (rev-21) | L | V-B | strike; colloquial; wording; no-figure surrogate comparison | the uploaded annotated PDF (rev-21) / independent review of Section V | applied; surrogate paragraph deleted | fixed (rev-21) |
| I619 | F49, F51, F52 (rev-21) | L | V-B | numbers; macro statement; strike steered-AN paragraph | the uploaded annotated PDF (rev-21) / independent review of Section V | no error values; conclusion 'barely affects the comparison ... suitable design objective'; paragraph deleted | fixed (rev-21) |
| I620 | F50 (rev-21) | L | Fig. 4 | swap lines and markers? | the uploaded annotated PDF (rev-21) / independent review of Section V | kept: lines = analysis, markers = Monte Carlo (IEEE convention) | kept (rev-21; see plan) |
| I621 | F53-F61 (rev-21) | M | Fig. 5(a) | numbers/symbols; reasons; merge | the uploaded annotated PDF (rev-21) / independent review of Section V | one paragraph without rho/xi/psi values; reasons stated from Section III-D; 'two Eve-related mechanisms' replaced by the explicit mechanisms | fixed (rev-21) |
| I622 | F62-F70 (rev-21) | L | Fig. 5(b) | strikes; 'It can be seen that'; dotted-line clause; redundant prediction text | the uploaded annotated PDF (rev-21) / independent review of Section V | applied; 'in the moderate-to-high SNR regime' kept inside the sentence (at 5 dB the FPA uses less AN power: 0.028 vs 0.039) | fixed (rev-21) |
| I623 | F71-F72 (rev-21) | M | Fig. 6(a) | target unclear; too many data | the uploaded annotated PDF (rev-21) / independent review of Section V | one paragraph: purpose, low/high-SNR losses with reasons, complementary gains; no loss values | fixed (rev-21) |
| I624 | V1 (rev-21) | L | Fig. 6(b) | qualifiers/ratios readable from the figure | the uploaded annotated PDF (rev-21) / independent review of Section V | condensed; MAs beat the FPA without AN at all SNRs (checked, >= 27.3%) | fixed (rev-21) |
| I625 | V2-V3 (rev-21) | L | Fig. 7 | long, many claims | the uploaded annotated PDF (rev-21) / independent review of Section V | condensed to the main comparisons; one antenna-saving example kept | fixed (rev-21) |
| I626 | V4 (rev-21) | L | Fig. 8(a) | two paragraphs; numbers not in the figure | the uploaded annotated PDF (rev-21) / independent review of Section V | one paragraph; 77.2%, 0.50/0.84, 2.47-3.39, 0.16 removed | fixed (rev-21) |
| I627 | V5 (rev-21) | M | V-D | common-kappa results without a figure | the uploaded annotated PDF (rev-21) / independent review of Section V | paragraph deleted (same standard as F47-F48) | fixed (rev-21) |
| I628 | V6 (rev-21) | L | Fig. 8(b) | 17.0%; variance formula; label | the uploaded annotated PDF (rev-21) / independent review of Section V | condensed; two competing effects in one sentence | fixed (rev-21) |
| I629 | V8 (rev-21) | L | Fig. 5 caption | how the dotted line is computed | the uploaded annotated PDF (rev-21) / independent review of Section V | 'alpha* is the root of (40) for its antenna positions optimized at 30 dB' | fixed (rev-21) |
| I630 | A-01 (rev-22) | M | Abstract l.65 | 'To solve this nonconvex problem' + approximation: causal mismatch (stochastic); long sentence | review/rev22_review_report.txt | split; 'stochastic nonconvex'; 'yield a deterministic approximate problem' | fixed (rev-23): two sentences; "stochastic nonconvex"; deterministic approximate problem |
| I631 | A-02 (rev-22) | L | Abstract l.65 | '(ZF)' defined but not reused in the abstract | review/rev22_review_report.txt | drop '(ZF)' | fixed (rev-23) |
| I632 | A-03 (rev-22) | M | Abstract l.65 | 'confidential signal power received by Eve' vs 'information leakage' | review/rev22_review_report.txt | unify to 'information leakage' | fixed (rev-23): analysis -> "confidential signal power received by Eve" (power quantity, parallel to the AN power) used throughout; "information leakage" removed |
| I633 | A-04 (rev-22) | L | Abstract l.65 | no guarantee stated; and-chain | review/rev22_review_report.txt | 'with guaranteed convergence'; ', whereas each antenna position' | fixed (rev-23) |
| I634 | I-01 (rev-22) | M | Intro l.79 | 53-word sentence; 'which' ambiguous; complexity from re-optimization; 'most of these works' | review/rev22_review_report.txt | split; causal fix; cite [11]-[14],[16] after author check | fixed (rev-23): "most of these works" kept; split; re-optimization and repositioning in each CI incur a high operational complexity [17] (wording of [17]) |
| I635 | I-02 (rev-22) | M | Intro l.81 | 'In particular' mismatched; pain point (Eve-LU correlations missing) not distilled | review/rev22_review_report.txt | 'Moreover, ...'; add the secrecy implication | fixed (rev-23): refined wording; Eve-LU correlations backed by [2] |
| I636 | I-03 (rev-22) | M | Intro l.82 | closest work [23]: only discrete ports stated | review/rev22_review_report.txt | author to verify AN/power allocation in [23]; add only verified difference | fixed (rev-23): [23] verified (OpenAlex abstract; closed access): ports selected from statistical CSI, regularization factor also optimized; "no AN" not claimed (unverifiable) |
| I637 | I-04 (rev-22) | M | Contribution 2 l.86 | rank-one structure 'yields' gradient (causality); duplicates abstract; grid-search purpose missing | review/rev22_review_report.txt | rewrite with purpose and exact projection | fixed (rev-23): grid-search purpose, exact projection, rank-one cost (moderate repetition kept) |
| I638 | I-05 (rev-22) | L | Contribution 1 l.85 | 'suppress eavesdropping' vague; terminology | review/rev22_review_report.txt | explicit mechanisms; 'information leakage' | fixed (rev-23) |
| I639 | I-06 (rev-22) | L | Intro l.90 | 'presents ... presents'; (P3) section not mentioned | review/rev22_review_report.txt | rewrite organization sentence | fixed (rev-23): also "reveals" -> "characterizes" (G-03) |
| I640 | II-01 (rev-22) | L | II-A l.184 | 'We assume N>=M+1' without purpose | review/rev22_review_report.txt | add 'so that the null space ... is nonempty' | fixed (rev-23): assumption moved to III-A at the first use of the null space |
| I641 | II-02 (rev-22) | L | II-A l.200 | defensive justification duplicated with footnote 2 (optional) | review/rev22_review_report.txt | compress to one clause | fixed (rev-23) |
| I642 | II-03 (rev-22) | M | II-C l.269, Fig. 2 | protocol/Fig. 2 omit frame-level long-term powers | review/rev22_review_report.txt | add powers to text and Fig. 2 labels | fixed (rev-23): text + Fig. 2 labels; standalone Fig. 2 exports regenerated |
| I643 | II-04 (rev-22) | M | II-C l.283 | difficulty lacks cause of nonconcavity and (11d); roadmap stops at Sec. III | review/rev22_review_report.txt | rewrite with causes and Sec. IV roadmap | fixed (rev-23): (11d) nonconvex added; no source of nonconcavity, no AO preview (author) |
| I644 | II-05 (rev-22) | L | (P1) l.272 | {w_m}, Σ are functions of H(t) (optional) | review/rev22_review_report.txt | state it below (P1) | fixed (rev-23): {w_m}, Sigma are functions of the random H(t) and thus random; constraint imposed per realization |
| I645 | III-01 (rev-22) | M | III-A l.291 | ZF + null-space AN introduced without motivation | review/rev22_review_report.txt | 'To avoid optimizing ... for every realization of H(t), we adopt ...' | fixed (rev-23) |
| I646 | III-02 (rev-22) | L | III-A l.299 | 'eavesdroppers unknown to the BS' beyond the model; benchmark digression (accepted in rev-16 C10) | review/rev22_review_report.txt | rewrite or move to future work | fixed (rev-23): III-A sentence reduced to the CSI difference; unknown-eavesdropper motivation moved to the conclusion (future work, multiple eavesdroppers) |
| I647 | III-03 (rev-22) | L | III-B l.331 | 'well-known' | review/rev22_review_report.txt | delete | fixed (rev-23) |
| I648 | III-04 (rev-22) | L | III-B l.333, III-E l.426 | 'As ... dominate' (when); III-E repeats III-B | review/rev22_review_report.txt | 'When'; compress III-E | fixed (rev-23) |
| I649 | III-05 (rev-22) | M | III-C l.375-377, (27) | chi step: imprecise wording and 'assumed' without reason | review/rev22_review_report.txt | derivation-based rewrite (trace and 0<=·<=I) | fixed (rev-23): LoS part of (L+H)Omega(L+H)^H; isotropy -> fraction of the remainder; eigenvalues in [0,1] |
| I650 | III-06 (rev-22) | L | III-D l.408 | FPA cannot decorrelate: no derivation support | review/rev22_review_report.txt | reason via phases in (31) | fixed (rev-23) |
| I651 | III-07 (rev-22) | L | III-D l.410 | rho_m defined for all m, used only for m=1 | review/rev22_review_report.txt | define rho_1 | fixed (rev-23) |
| I652 | III-08 (rev-22) | L | III-D l.414 | Hence / As a result / Therefore stacked | review/rev22_review_report.txt | restructure | fixed (rev-23) |
| I653 | III-09 (rev-22) | L | III-E l.426 | '(P3) is in closed form' | review/rev22_review_report.txt | 'the objective function of (P3)' | fixed (rev-23) |
| I654 | IV-01 (rev-22) | L | IV l.431 | AO strategy without reason | review/rev22_review_report.txt | add structural reason | kept (rev-23): not in the author's list |
| I655 | IV-02 (rev-22) | L | (37) l.454-457 | Delta_m without arguments (pending from rev-21) | review/rev22_review_report.txt | Delta_m(t,q) or two-line original form | fixed (rev-23): option (a) Delta_m(t,q); one line + tag does not fit (about 250 pt of 252 pt), so (37) is split into two lines |
| I656 | IV-03 (rev-22) | L | IV-A l.457 | 'p*_m decreases with nu' | review/rev22_review_report.txt | sum continuous and nonincreasing | fixed (rev-23) |
| I657 | IV-04 (rev-22) | L | IV-A l.459 | F*(q) definition ambiguous; weak 'Therefore'; unimodality claim | review/rev22_review_report.txt | rewrite | fixed (rev-23) |
| I658 | IV-05 (rev-22) | L | IV-A l.465-474 | high-SNR paragraph not linked to the joint design (optional) | review/rev22_review_report.txt | add linking sentence | fixed (rev-23): coupling sentence added |
| I659 | IV-06 (rev-22) | L | IV-B l.512 | 'Since ... because' nested | review/rev22_review_report.txt | split | fixed (rev-23) |
| I660 | IV-07 (rev-22) | L | IV-B l.512 | tie-break sentence (optional) | review/rev22_review_report.txt | delete | fixed (rev-23) |
| I661 | IV-08 (rev-22) | H | (47), (48) l.519, 523 | display ends with '.' followed by lowercase where/whose | review/rev22_review_report.txt | ',' instead of '.' | fixed (rev-23) |
| I662 | IV-09 (rev-22) | L | IV-B l.514 | why MM not stated | review/rev22_review_report.txt | add purpose clause | fixed (rev-23) |
| I663 | IV-10 (rev-22) | M | IV-C l.584, 590, Alg. 1 l.13 | acceptance rule premise missing; duplicate stopping sentence; 'normalized increase' undefined | review/rev22_review_report.txt | grid-search premise; delete; 'relative increase' | fixed (rev-23): grid-search premise; duplicate sentence deleted; "relative increase" (4 places) |
| I664 | V-01 (rev-22) | L | V-A l.621 | phi_0 vs azimuth AoDs phi_m | review/rev22_review_report.txt | rename (e.g., tau) | fixed (rev-23) |
| I665 | V-02 (rev-22) | L | Fig. 3 caption l.606 | UPA used before definition; 3x4 vs 2x(N/2) | review/rev22_review_report.txt | define in caption; rerun only if author wants | fixed (rev-23): UPA defined in the caption; 3x4 for N=12 kept (no rerun) |
| I666 | V-03 (rev-22) | L | V-A l.629 | bar for LoS and unit vectors (optional) | review/rev22_review_report.txt | u_e(t) or hat u(t) | fixed (rev-23): u_e(t) |
| I667 | V-04 (rev-22) | L | V-B l.646 | 'this gap' ambiguous | review/rev22_review_report.txt | 'this ESSR gap' | fixed (rev-23) |
| I668 | V-05 (rev-22) | M | V-C l.666 | 'barely reduce the information leakage' unsupported; over-inferred causality | review/rev22_review_report.txt | state by construction via (30)/(31) | fixed (rev-23): reason stated from the design objective ((30) vs (31)) |
| I669 | V-06 (rev-22) | L | V-C l.666 | 50-word sentence; invisible comparison | review/rev22_review_report.txt | split; limit of steered AN | fixed (rev-23): three short sentences; invisible comparison removed |
| I670 | V-07 (rev-22) | L | V-D l.684 | low-information sentence | review/rev22_review_report.txt | merge | fixed (rev-23) |
| I671 | V-08 (rev-22) | L | V-D l.686 | nested which/where | review/rev22_review_report.txt | split | fixed (rev-23) |
| I672 | V-09 (rev-22) | M | V-D l.690 | Fig. 8(b): increase of the proposed ESSR not explained | review/rev22_review_report.txt | mechanism via (29): position-dependent terms dominate as kappa_e grows | fixed (rev-23): mechanism via (29), qualitative (no numbers); no banned words |
| I673 | V-10 (rev-22) | L | V-D l.690 | steered-AN explanation too long | review/rev22_review_report.txt | compress to one sentence | fixed (rev-23) |
| I674 | V-11 (rev-22) | L | Fig. 4 legend | 'closed form'/'simulation' vs text (optional) | review/rev22_review_report.txt | 'approx. (19)/(29)', 'Monte Carlo' | fixed (rev-23): legend "Monte Carlo"/"approx. (19)/(29)"; replotted from saved results |
| I675 | V-12 (rev-22) | L | Fig. 7(b) | 'Number of MAs N' includes FPA (optional) | review/rev22_review_report.txt | 'Number of antennas N' | fixed (rev-23): axis, caption and text; replotted from saved results |
| I676 | V-13 (rev-22) | M | Sec. V | no comparison with instantaneous-CSI MA design (reviewer risk, optional) | review/rev22_review_report.txt | add upper-bound curve or one sentence | needs-decision (rev-23): candidate upper-bound result generated (extra_inst_csi.m, results/extra_inst_csi.png); not in main.tex |
| I677 | C-01 (rev-22) | L | Conclusion l.695 | 'that ... and whose' clause; 1-D search omitted | review/rev22_review_report.txt | rewrite | fixed (rev-23) |
| I678 | C-02 (rev-22) | M | Conclusion l.695 | complementary gains (contribution 3) missing; 'for secure transmission' vague | review/rev22_review_report.txt | add sentence; 'for a target ESSR' | fixed (rev-23): streamlined; complementary gains and "for a target ESSR" added |
| I679 | APP-01 (rev-22) | L | Appendix l.700 | three 'Since'; 'taking the trace of (27)' | review/rev22_review_report.txt | rewrite | fixed (rev-23) |
| I680 | REF-01 (rev-22) | L | References | DOI used inconsistently; I305 pending | review/rev22_review_report.txt | unify DOI rule | fixed (rev-23): DOI kept only for the early-access [16]; I305 still pending |
| I681 | G-01 (rev-22) | L | global | n (index vs noise), y (coordinate vs signal; I436) | review/rev22_review_report.txt | received signals r_m, r_e | kept (rev-23): not in the author's list (I436 pending) |
| I682 | G-02 (rev-22) | L | global | five variants of F (optional) | review/rev22_review_report.txt | F_m -> f_m | fixed (rev-23) |
| I683 | G-03 (rev-22) | L | global | 24 'Since', 21 'As', 21 'respectively', 6 'reveal' | review/rev22_review_report.txt | vary in IV-V | fixed in part (rev-23): organization "characterizes", Prop. 1 "shows", IV-06 split, three "Since" sentences recast in IV-A/V-D |
| I684 | G-04 (rev-22) | M | global | terminology table (leakage, approx., Monte Carlo, antennas, powers, relative increase) | review/rev22_review_report.txt | apply after approval | fixed (rev-23): all five terms applied |
| I685 | G-05 (rev-22) | L | (42) | (P3.2.n) sub-numbered but never referenced | review/rev22_review_report.txt | single number | fixed (rev-23): single number (42); later equation numbers unchanged |
| I686 | author request (rev-24) | M | main.tex (whole file) | remove all red revision marks; check that main.tex opens and compiles normally on the author's computer | author | all 307 \rev{} wrappers and 62 \revon switches removed (output identical to \revisionmarkfalse, word positions checked); file is pure ASCII, LF, no BOM; magic comments select pdfLaTeX/UTF-8; minimal folder (main.tex, notation.tex, 11 PNG figures) compiles from scratch with 0 errors/warnings | fixed (rev-24) |
| I687 | author request (rev-25) | H | Sec. V (benchmarks) | reviewer risk: MA with steered AN (Eve's statistical CSI used for the AN) not compared | manuscript/sim_verification.pdf | 'MA_ean' added to Figs. S1-S4: better than the proposed design by 1.02-1.40 bps/Hz for P >= 10 dB (all drops), up to 2.39 at N = 16; equal for N - M = 1; worse at kappa_e = -10 dB (-0.47) and for AoD errors beyond about 0.2 rad. Options in Sec. IV of the document. rev-27 (author decision): adopted as the proposed design; Secs. III-A, III-C, III-D, IV-A, V and the conclusion revised; all figures regenerated | fixed (rev-27) |
| I688 | author request (rev-25) | M | Sec. V (bound) | single-stage (instantaneous-CSI) design as an upper bound | manuscript/sim_verification.pdf | infeasible as a practical benchmark; idealized bound under a spatially consistent channel model (sv_single_stage.m), shown in the ESSR figures; 2.45-2.91 bps/Hz above the proposed design and 1.45-1.54 above the MA with steered AN for 10-30 dB. rev-27 (author decision): excluded | closed (rev-27) |
| I689 | finding (rev-25) | M | Sec. V (robustness) | for AoD errors of Eve >= 0.2 rad, the proposed design falls below the rate-oriented MA (and the MA with steered AN below the FPA from 0.3 rad) | manuscript/sim_verification.pdf, Fig. S4 / Table SIII | rev-27 decision: AoD-error figure not included in main.tex (outside the model assumption of known statistical CSI of Eve; the proposed design would fall below the MA with isotropic AN from about 0.2 rad, which invites a robust-design request rather than answering a core question); data kept in results/sv_aod.mat for a response letter; conclusion lists imperfect statistical CSI of Eve as future work | decided (rev-27) |
| I690 | author request (rev-27) | M | Sec. V (benchmarks) | keep the former proposed design (isotropic AN) as a benchmark? | rev-27 results | retained as "MA with isotropic AN": it isolates the gain of steering the AN (counterpart of the FPA, which isolates the antenna movement), it is the conventional null-space AN [Zhou2010], and it shows where steering does not help (N - M = 1: identical; kappa_e = -10 dB: 0.47 bps/Hz better) | fixed (rev-27) |
| I691 | author request (rev-27) | L | Fig. 6 | former Fig. 6(b) (MA/FPA without AN) uninformative under the worst-case Eve; Fig. 6(a) to be confirmed | results/fig5_snr.mat | 6(b) removed. 6(a) rerun with the steered AN and equal power p_m = q = P_tot/(M+1): the equal-power MA curve nearly coincides with the proposed one (0.26-0.31 bps/Hz), so the figure was also removed and its numbers are stated in one paragraph of Sec. V-C (FPA: up to 0.83 bps/Hz; MA with equal power above FPA at all SNRs) | fixed (rev-27) |
| I692 | rev-27 | M | Secs. III-A, III-D, IV-A, Fig. 5 | notation for the steered AN | D | q redefined as the total AN power: Sigma = q u_e u_e^H, sum p_m + q <= P_tot, psi = kappa_e d + 1, Xi_m = xi_m/(M psi), q in [0, P_tot], AN fraction q/P_tot; App. B unchanged since dpsi/dx_n = kappa_e dd/dx_n; new eq. (14) shifts later numbers by one (Fig. 4 legend: (20)/(30)) | fixed (rev-27) |
| I693 | rev-27 | M | Sec. III-C (outside the listed sections) | the wiretap-rate derivation depends on the AN structure | D, X | Y = abs(g^H u_e)^2 with 2 degrees of freedom; E{Y|H} = beta_e~(kappa_e Ybar + 1); concentration condition kappa_e Ybar >> 1 added (exact conditional variance) | fixed (rev-27) |
| I694 | rev-27 | M | Sec. V-B, Fig. 4(b) | accuracy of eq. (30) with the steered AN | R (fig3_accuracy.mat) | close for kappa >= 10 dB and in Fig. 4(a) (<= 0.045 bps/Hz), but underestimates the wiretap rate for weak LoS (0.69 bps/Hz at kappa = -5 dB; isotropic AN before: <= 0.013); approximate ESSR exceeds the MC ESSR at kappa = -5 dB; stated in Sec. V-B | fixed (rev-27) |
| I695 | rev-27 | L | Abstract, contribution 3 | "Simulation results validate the derived approximation" holds for a non-negligible LoS component of Eve only (I694); abstract and introduction were outside the requested scope and are unchanged | I694 | proposal: "...validate the derived approximation for a non-negligible line-of-sight component of Eve and show..." and, optionally, mention the steered AN in the abstract and the first contribution. rev-28: approved by the author and applied (abstract, contribution paragraph, contributions 1 and 3) | fixed (rev-28) |
| I696 | rev-27 | L | Sec. V (benchmarks) | rate-oriented MA and FPA re-defined with the steered AN; FPA with isotropic AN dropped | rev-27 results | each benchmark differs from the proposed design in one component (AN, position criterion, antenna movement) | fixed (rev-27) |
| I697 | author request (rev-29) | M | main.tex (23 places) | overuse of i.e./e.g. (17 + 6) reads as template prose | rev29_plan.txt Sec. 1 | rewrite all 23; optional trimming of 23 'respectively' (D6) | fixed (rev-29): 21 of 23 rewritten; two i.e. kept where they state an exactly equivalent condition (v(t) = 0 in III-D 1); KKT condition at p_m = 0 in IV-A); respectively 23 -> 10 |
| I698 | author request (rev-29) | M | main.tex (about 30 cross-references) | redundant '(see Section ...)' (11) and 'as in Section ...' (3) cross-references; forward references from analysis to simulation figures | rev29_plan.txt Sec. 2 | keep roadmap, transition, proof/appendix pointers (about 8); delete or replace the rest by content references; Algorithm 1 steps cite (39), (40) | fixed (rev-29): Section/Appendix references about 30 -> 8 (roadmap, transition after (P1), proof and gradient pointers); '(see ...)' 11 -> 0; Algorithm 1 steps cite (39), (40); empirical claim before Fig. 3 removed from IV-B |
| I699 | author request (rev-29) | L | Sec. IV-B, App. B | gradient deferred to the end of IV-B ('given at the end of this subsection'); merge App. B? | rev29_plan.txt Sec. 3 | move (50) directly after (47); keep App. B (routine chain rule) (D5) | fixed (rev-29): gradient (48) directly after the bound (47); dF/dy_n in one sentence (same procedure, omitted for brevity); App. B kept |
| I700 | author request (rev-29) | L | (52) | displayed complexity expression split over two lines | rev29_plan.txt Sec. 4 | inline per-iteration complexity times I_AO; later equation numbers shift by -1 | fixed (rev-29): per-iteration complexity inline, multiplied by I_AO; equations after (51) renumbered (App. B: (52)-(61)) |
| I701 | author request (rev-29) | M | Figs. 4-7 | subfigures with different x-axes grouped; Fig. 4 groups by sweep so Eve's rates (0.3-2.2 bps/Hz) are compressed on a 0-40 axis | rev29_plan.txt Sec. 5 | Fig. 4 regrouped by node (LUs/Eve) versus kappa from existing data (D1); Fig. 5 kept; Figs. 6 and 7 split into single-column figures (D2) | fixed (rev-29): Fig. 4 kept grouped by sweep (author choice A2: legend, caption, subcaptions only); Fig. 5 kept; former Figs. 6 and 7 split into single-column Figs. 7-10 |
| I702 | author request (rev-29) | L | all multi-panel figures | bare '(a)'/'(b)' subcaptions | rev29_plan.txt Sec. 6 | descriptive subcaptions: Fig. 4 (a) LUs (b) Eve; Fig. 5 (a) ESSR (b) AN power fraction | fixed (rev-29): Fig. 4 (a) Transmit SNR (b) Rician factor; Fig. 5 (a) ESSR (b) AN power fraction |
| I703 | author request (rev-29) | M | all figure captions | captions carry simulation details and line-style explanations | rev29_plan.txt Sec. 7 | 'xxx versus xxx' captions; details moved to Sec. V text and legends | fixed (rev-29): all captions 'xxx (and xxx) versus xxx'; UPA, MM only, 10^4 realizations, default N, A, kappa_m moved to Sec. V text |
| I704 | author request (rev-29) | H | Sec. V | gain of the long-term power allocation not shown in any figure; default equal power p_m = q = P_tot/(M+1) is near-optimal (0.26-0.31 bps/Hz) | rev29_plan.txt Sec. 8; review/experiments/rev29_pilot_pa.* | new single-column figure 'ESSR versus the AN power fraction' at 20 dB for the four schemes (D3); pilot: no AN loses about 9 bps/Hz, optimal fraction 0.18 (proposed) vs 0.36 (FPA) | fixed (rev-29): new Fig. 6 (fig6_an_fraction.mat, 100 drops, same designs as Fig. 5): no AN -8.73 (proposed) / -7.45 (FPA) bps/Hz, optimized fraction 0.17 vs 0.35, 0.60 bps/Hz loss with the FPA's fraction, flat region [0.1, 0.25] explains the equal-power numbers |
| I705 | author request (rev-29) | L | Fig. 4 legend | 'LUs, approx. (20)' nonstandard | rev29_plan.txt Sec. 9.1 | 'Simulation' / 'Approximation (20)' and '(30)' per panel after regrouping | fixed (rev-29): 'LUs: simulation', 'LUs: approximation (20)', 'Eve: simulation', 'Eve: approximation (30)' |
| I706 | author request (rev-29) | M | Fig. 5(b) | high-SNR prediction 1 - alpha* shown as an unexplained dotted line (caption only), proposed design only | rev29_plan.txt Sec. 9.2 | x markers at 20-30 dB for all four schemes from fig5_snr.mat (anpred) with a legend entry (D4) | fixed (rev-29): x markers at 20, 25, 30 dB for all four schemes, legend 'High-SNR limit 1 - alpha* by (35)'; excess over the optimized fractions at 30 dB <= 0.014 |
| I707 | author annotations (rev-30) | H | Abstract, Sec. I | positioning against the closest work [24] (FAS, two-timescale ESSR) unclear; abstract/contribution wording (adapt-to, confidential-signal, which-ambiguity, grid-search sentence detached from AO, non-negligible LoS clause); citations in contributions; notation over-defined | rev30_plan.txt Secs. 1-2; ref. [24] read in full | abstract and Introduction rewrite (P1-P5), [24] differences: external passive Eve, AN, continuous positions; contributions without citations; concise notation | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I708 | proactive audit (rev-30) | M | Secs. II-IV | defensive or redundant sentences (protocol benefits, constraint restatement, tr(Sigma)=q, lower-bound remark, (P3) justification, unused range claim of Prop. 1); long III-D 1) paragraph; 16 x Moreover | rev30_plan.txt Secs. 3-5 | delete/compress as listed; split III-D 1); AN power fraction defined in III-D 3) | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I709 | author annotation (rev-30) | M | Sec. III-D 2), Fig. 9 (M) | single-LU analysis and the M sweep add few insights | rev30_plan.txt Secs. 4.4, 6.5 | delete III-D 2), (33), Fig. 9 and the single-LU claims (D1) | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I710 | author annotation (rev-30) | M | App. B, Sec. IV-B | move the gradient derivation into the main text | rev30_plan.txt Sec. 5.2 | efficient-evaluation block after (43)-(45), before Stage 1 (D2); concise overall complexity; Algorithm 1 line 8 without wrap | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I711 | author annotations (rev-30) | H | Sec. V | setup details (Q, I_b, initialization), Monte Carlo vs approximation unclear, benchmark power/AN settings, numbers not visible in figures, unclear reasons (N-M amplification, kappa_e = -10 dB), figure-paragraph openings, equal-power paragraph redundant | rev30_plan.txt Sec. 6 | rewrite V-A bullets and all figure paragraphs; delete invisible numbers; optional mechanism evidence by rerunning table_mechanisms.m (D5) | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I712 | author annotations (rev-30) | M | Figs. 3-10 | adopt the color scheme and styling of [24]; Fig. 4 legend 'Monte Carlo'; Fig. 5(b) 'limit' and x markers for all schemes; star vs asterisk; full subcaptions | rev30_plan.txt Sec. 7; vector colors of [24] Figs. 1-3 | palette #ED1C24/#2151A3/#231F20/#B94D9D with solid/dashed/dotted/dash-dot and hollow markers; proposed-only high-SNR asymptote (D3); stars kept | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I713 | author annotations (rev-30) | M | Sec. VI | conclusion too long and detailed | rev30_plan.txt Sec. 8 | five-sentence conclusion | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I714 | author annotation (rev-30) | M | App. A | poor readability; defensive range part | rev30_plan.txt Sec. 9 | rewrite as 1) Rayleigh fading, 2) strong LoS components; range part deleted with Prop. 1 range claim (D6) | fixed (rev-30; approved plan with D1-D8, see CHANGELOG rev-30) |
| I715 | proactive check (rev-30) | M | Sec. I P2, Sec. VI, contribution 3 | [10] minimizes the uplink transmit power (not the sum rate); "half as many antennas" holds for N = 4 vs 8 and N = 6 vs 12 but not N = 8 vs 16 | abstracts via OpenAlex; verify_numbers V-VI rows | [10] cited for "reduce the transmit power of multiuser uplink communications"; contribution states the N = 6 vs 12 case, the conclusion says "can achieve a higher ESSR than the FPA with twice as many antennas" | fixed (rev-30) |
| I716 | proactive check (rev-30) | L | Fig. 3 | SNR label of 20 dB drawn above the axes and clipped | rendered PNG | labels placed above the curves of each SNR, or between them when the top is reached | fixed (rev-30) |
| I717 | independent review (rev-31) | M | Secs. I-VI, App. | residual language defects of types fixed earlier: 13 sentential ", which" clauses that refer to a whole clause; "adapts ... to it" (type of I707) and an ambiguous "it"/"its" (2); "Accordingly" without a consequence; bare "This is because" (2); vague "In the moderate-to-high SNR regime"; "the terms of the other MAs and do not depend" (ungrammatical); benchmark items not parallel; "the following benchmark schemes" | full source read and rendered PDF | rewritten with "and thus", "so that", "thereby", "to obtain", "based on which ... are updated", "The reason is that", ", because"; "For transmit SNRs of at least 10 dB" (verify_numbers V-C ordering row); "three benchmark schemes"; both benchmark items end with "combined with the steered AN and the power allocation of Section IV-A" | fixed (rev-31) |
| I718 | independent review (rev-31) | M | Notation, Secs. II-A, III-B, III-C, IV-A | acronym SNR used ("high-SNR", Sec. III-B) before its definition; bold x and X of the Notation paragraph clash with the transmit signal x in (4); "collect its LoS and NLoS components" without a clear antecedent; f_m introduced twice with "denoted by"; (t) arguments written in one sentence of Sec. III-C although Sec. III-A omits them hereafter; nested bracket [(H^H H)^{-1}]_{m,m} in running text | main.tex | SNR defined at its first use; Notation states [.]_i, [.]_{i,k} and (.)^{1/2} without symbols; "collect the normalized LoS channel vectors and the NLoS components of the LUs"; second "denoted by" removed; arguments dropped; "the m-th diagonal entry of (H^H(t)H(t))^{-1}" | fixed (rev-31) |
| I719 | independent review (rev-31) | M | Secs. IV-B, V-A | cross-references: ESSR evaluation cited the SINRs (15)-(16), whereas (16) assumes the steered AN and the benchmark with isotropic AN needs the general SINR (8); Stage 1 cited (44) only, whereas the evaluation uses (42)-(44); "(56) is the Euclidean projection" (an update, not a point) | main.tex:600, 518, 537 | "(6) and (8)"; "(42)-(44)"; "t_n^(k+1) in (56) is the Euclidean projection" | fixed (rev-31) |
| I720 | layout check (rev-31) | L | (P1), Sec. II-C | equation tags of (11b) and (11d) dropped to separate lines; "for all n, i in N, n != i" repeats the index set of (11c) | rendered page 3 | Sigma(.) >= 0 moved under the max as a second subscript row; "for all n != i"; next sentence "the power constraint in (11b) holds" (singular after the move) | fixed (rev-31) |
| I721 | proactive check (rev-31) | L | References | numbering of [25]-[29] did not follow the order of first citation | script comparing \cite order with \bibitem order | bibliography reordered (Zhu 2014, Gopala 2008, Zhang 2014, Horn 2013, Liang 2008); all 33 entries now in first-citation order; no entry added or changed | fixed (rev-31) |
| I722 | visual check (rev-31) | L | Figs. 1-2 | TikZ navy/red (#2E6DB4/#B03A2E) differ from the [24] palette of the simulation figures (#2151A3/#ED1C24) adopted in rev-30 | main.tex preamble, figure/src | fblue/fred set to #2151A3/#ED1C24 in main.tex; standalone PDF/EPS/SVG regenerated with figure/src/make_figures.py | fixed (rev-31) |

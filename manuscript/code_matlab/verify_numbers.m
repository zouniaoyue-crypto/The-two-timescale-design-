function verify_numbers()
%VERIFY_NUMBERS  Recomputes the numbers quoted in Section V of main.tex from the stored
%   results (results/*.mat, schemes matched by name) and prints each of them next to the
%   value stated in the text. No simulation is run (a few seconds).
%   Rewritten in rev-27, where the MA with steered AN ('MA_ean') became the proposed design
%   and the benchmark schemes became 'MA_full' (MA with isotropic AN), 'MA_rate_ean'
%   (rate-oriented MA), 'FPA_ean' (FPA), 'MA_eq_ean', and 'FPA_eq_ean' (equal power). The
%   version of rev-26 is in the git history. rev-29: figure numbers follow the split of
%   the former Figs. 6 and 7 into Figs. 7-10; new Fig. 6 (ESSR versus the AN power fraction,
%   fig6_an_fraction.mat) and the high-SNR limits of all schemes in Fig. 5(b) are checked.
%   rev-30: the figure on the number of LUs and the single-LU analysis were removed (the
%   kappa_e figure is now Fig. 9); the checks of the numbers deleted from the text (gains at
%   0 and 30 dB, AN fractions at 30 dB, equal power, Fig. 6 losses at 0.35 and in [0.1, 0.25],
%   AN fractions and gains at A = 2, 6 lambda) were removed; new checks: the ordering of the
%   AN fractions, the high-SNR approximation of the proposed design (line in Fig. 5(b)), the
%   LoS correlation rho1 of Eve and LU 1 and the ordering of Xi (table_mechanisms.mat).
%   rev-37: six schemes (main_schemes.m adds RAP and AS); the accuracy figure is Fig. 3 of
%   Section III-D (random positions, fig3_accuracy.mat), and the accuracy at the designs of the
%   proposed scheme (accuracy_proposed.mat, former Fig. 4) is quoted in Section V-B; the
%   convergence figure is Fig. 4; the ESSR versus the AN power fraction is Fig. 6; region,
%   antennas, and kappa_e are Figs. 7-9; extra_rap_budget.mat gives RAP with 100 and 1000 random
%   placements (Section V-C).
%   rev-38: five schemes (RAP removed from main.tex, the code and the results); Fig. 3 shows Eve
%   in (a) and the LUs in (b); Fig. 4 for N = 12 starts from the 2 x 6 UPA (the FPA positions;
%   checked below); the former Fig. 5(b) and Appendix B were removed, and the optimized AN power
%   fractions are quoted from the stars of Fig. 6 together with 1 - alpha* of (48) at 20 dB.
%   rev-39: Fig. 3 shows the LUs in (a) and Eve in (b) again; new checks for the rewritten
%   paragraph of Section III-D (relative LU gap, its limit M log2(N/(N-M)), Eve gap at 10 dB,
%   same trend of the approximation and Monte Carlo); Fig. 5 is drawn for 10-30 dB (gains over
%   the isotropic-AN MA at 10 and 30 dB).
%   Part 1 prints the complete tables of Figs. 3-9 (for drafting and review); Part 2 prints
%   every number and every comparison quoted in the text.

here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(here);  addpath(fullfile(here, 'functions'));
R   = results_dir();
ld  = @(f) getfield(load(fullfile(R, [f '.mat'])), 'res');
col = @(res, key) find(strcmp(res.schemes, key), 1);
row = @(res, v) find(abs(res.values - v) < 1e-9, 1);
E   = @(res, v, key) res.essr(row(res, v), col(res, key));
En  = @(res, v, key) essr_or_nan(res, row(res, v), col(res, key));   % NaN for a scheme missing from res
dd  = @(res, v, a, b) squeeze(res.essrDrops(row(res, v), col(res, a), :) - res.essrDrops(row(res, v), col(res, b), :));
show = @(sec, what, x, txt) fprintf('%-5s %-70s %10.4f   text: %s\n', sec, what, x, txt);
prm = default_params();

f5 = ld('fig5_snr');  f7a = ld('fig7_region');  f7b = ld('extra_num_antennas');
f8b = ld('fig8_rician_b');  tm = ld('table_mechanisms');
acc = ld('fig3_accuracy');  accP = ld('accuracy_proposed');  cv = ld('fig4_convergence');
f6 = ld('fig6_an_fraction');
sw = {f5, 'P_tot/sigma^2 (dB)'; f7a, 'A/lambda'; f7b, 'N'; f8b, 'kappa_e (dB)'};
keys = main_schemes();

% =============================== Part 1: tables ===============================
fprintf('\n=== Part 1: ESSR of the schemes (bps/Hz) and paired differences of the proposed design ===\n');
for i = 1:size(sw, 1)
    r = sw{i, 1};
    fprintf('\n%s\n%10s', sw{i, 2}, 'value');  fprintf('%14s', keys{:});
    fprintf('%14s%14s%14s\n', 'Prop-iso', '(SE, wins)', 'Prop-FPA');
    for v = r.values(:).'
        fprintf('%10g', v);  fprintf('%14.3f', cellfun(@(k) En(r, v, k), keys));
        d = dd(r, v, 'MA_ean', 'MA_full');
        fprintf('%14.3f   (%.3f, %3d)%14.3f\n', mean(d), std(d)/sqrt(numel(d)), nnz(d > 1e-9), ...
                E(r, v, 'MA_ean') - E(r, v, 'FPA_ean'));
    end
end
fprintf('\nAN power fraction q/P_tot (former Fig. 5(b), not in main.tex since rev-38): optimized | high-SNR limit 1 - alpha*\n%10s', 'SNR');
fprintf('%14s', keys{:});  fprintf(' |');  fprintf('%14s', keys{:});  fprintf('\n');
for v = f5.values(:).'
    fprintf('%10g', v);  fprintf('%14.3f', cellfun(@(k) f5.anfrac(row(f5, v), col(f5, k)), keys));
    fprintf(' |');  fprintf('%14.3f', cellfun(@(k) f5.anpred(row(f5, v), col(f5, k)), keys));  fprintf('\n');
end
fprintf('\nFig. 6 (rev-29): ESSR versus the AN power fraction at %g dB\n%10s', f6.P_dB, 'q/P_tot');  fprintf('%14s', f6.schemes{:});  fprintf('\n');
for j = 1:numel(f6.fr)
    fprintf('%10.3f', f6.fr(j));  fprintf('%14.3f', f6.essr(j, :));  fprintf('\n');
end
fprintf('%10s', 'opt. frac');  fprintf('%14.3f', f6.opt(1, :));  fprintf('\n%10s', 'opt. ESSR');  fprintf('%14.3f', f6.opt(2, :));  fprintf('\n');
pk = pa_schemes();
fprintf('\nEqual power (text of Sec. V-C, no figure)\n%10s', 'SNR');  fprintf('%14s', pk{:});  fprintf('\n');
for v = f5.values(:).'
    fprintf('%10g', v);  fprintf('%14.3f', cellfun(@(k) E(f5, v, k), pk));  fprintf('\n');
end
fprintf('\nFig. 3 (accuracy, random positions, equal LU powers, AN fraction %.2f; rows: kappa (dB))\n', acc.anFrac);
for j = 1:numel(acc.Pvec)
    fprintf('%g dB: kappa | LU MC, LU CF | Eve MC, Eve CF, Eve with MC means\n', acc.Pvec(j));
    disp([acc.Kvec(:), acc.lu(:, j, 1), acc.lu(:, j, 2), acc.eve(:, j, 1), acc.eve(:, j, 2), acc.eveMean(:, j)]);
end
fprintf('average AN gain d(t) of the random positions versus kappa: %s\n', mat2str(acc.d(:).', 4));
fprintf('Accuracy at the designs of the proposed scheme (accuracy_proposed.mat; LU MC, LU CF, Eve MC, Eve CF, ESSR MC, ESSR CF)\n');
fprintf('versus SNR:\n');    disp([accP.Pvec(:), accP.vsP]);
fprintf('versus kappa:\n');  disp([accP.Kvec(:), accP.vsK]);
fprintf('Fig. 4 (convergence): mean objective after 0, 1, 2, 3, 5, 10, 15, 30, 50 iterations\n');
its = [0 1 2 3 5 10 15 30 50];
for iN = 1:numel(cv.Nlist)
    for iP = 1:numel(cv.Plist)
        h = squeeze(mean(cv.hist(iN, iP, :, :), 3));
        fprintf('N = %2d, %2d dB: %s | stop: mean %.1f, max %d\n', cv.Nlist(iN), cv.Plist(iP), ...
                mat2str(h(its + 1).', 4), mean(cv.itStop(iN, iP, :)), max(cv.itStop(iN, iP, :)));
    end
end
for iP = 1:numel(cv.Plist)
    h = squeeze(mean(cv.histMM(iP, :, :), 2));
    fprintf('N =  8, %2d dB, MM only: %s\n', cv.Plist(iP), mat2str(h(its + 1).', 4));
end

% ========================= Part 2: numbers quoted in the text =========================
fprintf('\n=== Part 2: numbers and comparisons quoted in Section V ===\n');
tf = @(b) double(all(b(:)));                       % 1 if the stated comparison holds
% ---------------- Section V-B: convergence and grid resolution (Fig. 3, rev-32) ----------------
mo = ld('fig4a_mm_only');  g8 = ld('fig4b_grid_N8');  g12 = ld('fig4b_grid_N12');  GR = {g8, g12};
iP = find(cv.Plist == 20);  sh1 = zeros(1, 2);  stp = sh1;  mmLow = true;
for iN = 1:2
    h = squeeze(mean(cv.hist(iN, iP, :, :), 3));  hm = squeeze(mean(mo.histMM(iN, :, :), 2));
    sh1(iN) = (h(2) - h(1))/(h(end) - h(1));            % share of the 50-iteration increase after one iteration
    stp(iN) = mean(cv.itStop(iN, iP, :));               % mean stop iteration for epsilon = prm.aoTol
    mmLow = mmLow && all(hm(2:21) < h(2:21));
end
d = diff(cv.hist, 1, 4);  dm = diff(mo.histMM, 1, 3);
show('V-B', 'N values of Fig. 3 (8 and 12; 1 = yes)', tf(isequal(cv.Nlist(:).', [8 12]) && isequal(mo.Nlist(:).', [8 12])), 'N = 8 and N = 12');
show('V-B', 'objective nondecreasing in every run, Algorithm 1 and MM only (1 = yes)', tf([d(:) >= -1e-9; dm(:) >= -1e-9]), 'increases monotonically');
show('V-B', 'smallest share of the total increase after the first iteration (20 dB)', min(sh1), 'more than 90%');
show('V-B', 'largest mean number of iterations until the stopping criterion (20 dB)', max(stp), 'fewer than 10 iterations on average');
show('V-B', 'MM only below Algorithm 1 at iterations 1-20, N = 8 and 12 (1 = yes)', double(mmLow), 'converge slowly; remain below those of Algorithm 1 (rev-33: 0.84/0.58 removed from the text)');
show('V-B', 'grid sizes |G| from 9 (3 x 3) to 10^4 (100 x 100); lambda/4 -> 289, lambda/10 -> 1681 (1 = yes)', ...
     tf(isequal(g8.G([1 end]), [9 1e4]) && g8.G(g8.steps == 1/4) == 289 && g8.G(g8.steps == 1/10) == 1681 && isequal(g8.G, g12.G)), '9 ... 10^4, 289, 1681');
for iN = 1:2
    r = GR{iN};  a = mean(r.F, 2).';  m = mean(r.Fmm);  it = mean(r.it, 2).';  pl = a(r.G >= 289);
    lab = sprintf('N = %d', r.N);
    show('V-B', ['3 x 3 grid minus MM only (bps/Hz), ' lab], a(1) - m, 'even the 3 x 3 grid yields a higher objective value than MM only');
    show('V-B', ['objective increasing from 3 x 3 to lambda/4 (1 = yes), ' lab], tf(diff(a(r.G <= 289)) > 0), 'increases and then saturates; coarse grids yield lower objective values');
    show('V-B', ['spread of the objective for |G| >= 289 (bps/Hz), ' lab], max(pl) - min(pl), 'for |G| >= 289, varies by less than 0.02');
    show('V-B', ['AO iterations for the 3 x 3 grid, ' lab], it(1), 'about 13 (N = 8) and 20 (N = 12; rev-38: 2 x 6 start)');
    show('V-B', ['AO iterations of the 3 x 3 and 5 x 5 grids above those of all grids with |G| >= 289 (1 = yes), ' lab], ...
         tf(min(it(1:2)) > max(it(r.G >= 289))), 'the coarsest grids also require more AO iterations');
    show('V-B', ['AO iterations for the default grid |G| = 1681, ' lab], it(r.G == 1681), 'fewer than 10 in both cases');
    show('V-B', ['MM only: mean AO iterations until termination, ' lab], mean(r.itmm), '(not quoted; "converge slowly")');
    show('V-B', ['default grid |G| = 1681 minus MM only at termination (bps/Hz), ' lab], a(r.G == 1681) - m, 'about 0.6 (N = 8) and 0.4 (N = 12)');
    show('V-B', ['3 x 3 grid below the default grid |G| = 1681 (bps/Hz), ' lab], a(r.G == 1681) - a(1), 'about 0.4 (N = 8) and 0.3 (N = 12)');
end
show('V-B', 'ratio of the grid sizes 1681/289 (complexity of Stage 1 is linear in |G|)', 1681/289, 'rev-34: |G| = 289 with about one sixth of the complexity of Stage 1');
% rev-41: values drawn by the new Fig. 4 (x-axis of (a) 0-50; MM only after 100 iterations in (b));
% the text of Sec. V-B has not been updated to them yet (author decision pending).
nMM = size(mo.histMM, 3) - 1;
for iN = 1:2
    h = squeeze(mean(cv.hist(iN, iP, :, :), 3));  hm = squeeze(mean(mo.histMM(iN, :, :), 2));
    r = GR{iN};  a = mean(r.F, 2).';  lab = sprintf('N = %d', r.N);
    show('V-B', ['rev-41 Fig. 4(a): Algorithm 1 minus MM only after 50 iterations (bps/Hz), ' lab], h(51) - hm(51), '(new figure; text: about 0.6 and 0.4, from Fig. 4(b) before rev-41)');
    if nMM >= 100
        show('V-B', ['rev-41 Fig. 4(b): MM only after 100 iterations (bps/Hz), ' lab], hm(101), '(new reference line; not in the text yet)');
        show('V-B', ['rev-41 Fig. 4(b): default grid |G| = 1681 minus MM only after 100 iterations, ' lab], a(r.G == 1681) - hm(101), '(not in the text yet)');
        show('V-B', ['rev-41 Fig. 4(b): 3 x 3 grid minus MM only after 100 iterations, ' lab], a(1) - hm(101), '(text: even the 3 x 3 grid outperforms MM only; to be revised)');
        show('V-B', ['rev-41 Fig. 4(b): 5 x 5 grid above MM only after 100 iterations (1 = yes), ' lab], tf(a(2) > hm(101)), '(not in the text yet)');
    else
        fprintf('V-B   rev-41: fig4a_mm_only.mat holds %d iterations; rerun fig4a_mm_only for the 100-iteration reference of Fig. 4(b)\n', nMM);
    end
end
F0 = arrayfun(@(iN) mean(cv.hist(iN, iP, :, 1)), 1:2);
FF = [f7b.F(row(f7b, 8), col(f7b, 'FPA_ean')), f7b.F(row(f7b, 12), col(f7b, 'FPA_ean'))];
show('V-B', 'Fig. 4 starts at the FPA positions: max |F(0) - objective of the FPA in Fig. 8|, N = 8, 12', max(abs(F0 - FF)), 'caption: all runs initialized at the FPA positions (0)');
% ---------------- Section III-D: accuracy for random positions (Fig. 3, rev-37) ----------------
j20 = find(acc.Pvec == 20);  j10 = find(acc.Pvec == 10);
gE = acc.eve(:, :, 1) - acc.eve(:, :, 2);          % Monte Carlo minus closed form (Eve), kappa x SNR
gL = acc.lu(:, :, 1) - acc.lu(:, :, 2);            % Monte Carlo minus closed form (LUs)
show('III-D', 'Fig. 3: SNRs plotted (10 and 20 dB available; 1 = yes)', tf(~isempty(j10) && ~isempty(j20)), 'Fig. 3: 10 and 20 dB');
show('III-D', 'Fig. 3: AN power fraction', acc.anFrac, 'q/P_tot = 0.2');
show('III-D', 'Fig. 3: Monte Carlo realizations per drop', acc.S, '10^4');
show('III-D', 'Fig. 3(b), Eve: closed form below Monte Carlo at all kappa, 10 and 20 dB (1 = yes)', tf(gE(:, [j10 j20]) > 0), '(Re) underestimates the ergodic wiretap sum rate');
show('III-D', 'Fig. 3(b), Eve: closed form and Monte Carlo change in the same direction between all adjacent kappa, 10 and 20 dB (1 = yes)', ...
     tf(sign(diff(acc.eve(:, [j10 j20], 1))) == sign(diff(acc.eve(:, [j10 j20], 2)))), '(Re) follows the variation of the ergodic wiretap sum rate with kappa');
show('III-D', 'Fig. 3(b), Eve: largest gap at 10 dB (bps/Hz)', max(gE(:, j10)), 'remains below 0.17 at 10 dB');
show('III-D', 'Eve gap at 20 dB, kappa = -5 dB (bps/Hz)', gE(acc.Kvec == -5, j20), '0.69');
show('III-D', 'Eve gap at 20 dB, kappa = 20 dB (bps/Hz)', gE(acc.Kvec == 20, j20), '0.06');
show('III-D', 'Eve gap decreasing in kappa at 20 dB (1 = yes)', tf(diff(gE(:, j20)) < 0), 'decreases as kappa increases');
show('III-D', 'max |(Remean) with MC means - (Re)| over kappa and all SNRs (bps/Hz)', max(max(abs(acc.eveMean - acc.eve(:, :, 2)))), 'less than 0.1');
show('III-D', 'Eve gap larger at 20 dB than at 10 dB for every kappa (1 = yes)', tf(gE(:, j20) > gE(:, j10)), 'stronger impact at high SNR');
show('III-D', 'Fig. 3(a), LUs: closed form below Monte Carlo at all kappa and SNRs (1 = yes)', tf(gL > 0), '(Rm) slightly underestimates the ergodic sum rate of the LUs');
show('III-D', 'Fig. 3(a), LUs: largest relative gap at 20 dB', max(gL(:, j20)./acc.lu(:, j20, 1)), 'by at most 9% at 20 dB');
lim = prm.M*log2(prm.N/(prm.N - prm.M));
show('III-D', 'M log2(N/(N-M)) (bps/Hz)', lim, '2.03');
show('III-D', 'LU gap at kappa = 20 dB and 20 dB (bps/Hz)', gL(acc.Kvec == 20, j20), 'widens toward 2.03');
show('III-D', 'LU gap below M log2(N/(N-M)) at all kappa and SNRs (1 = yes)', tf(gL < lim), 'widens toward 2.03 (limit not exceeded)');
show('III-D', 'LU gap increasing in kappa at 10 and 20 dB (1 = yes)', tf(diff(gL(:, [j10 j20])) > 0), 'this gap widens with kappa');
% ---------------- Section V-B: accuracy at the designs of Algorithm 1 (accuracy_proposed.mat) ----------------
iK = find(accP.Kvec == 10);
show('V-B', 'Eve gap at the designs of Algorithm 1, default parameters (bps/Hz)', accP.vsK(iK, 3) - accP.vsK(iK, 4), '0.04');
show('V-B', 'Eve gap for the random positions of Fig. 3(b), default parameters (bps/Hz)', gE(acc.Kvec == 10, j20), '0.27');
show('V-B', 'approximate ESSR of the proposed design, default parameters (bps/Hz)', accP.vsK(iK, 6), '20.37');
show('V-B', 'Monte Carlo ESSR of the proposed design, default parameters (bps/Hz)', accP.vsK(iK, 5), '22.10');
show('V-B', 'same Monte Carlo ESSR as Fig. 5 at 20 dB, |difference| (bps/Hz)', abs(accP.vsK(iK, 5) - E(f5, 20, 'MA_ean')), '(consistency; ~0 up to the sample size)');
show('V-B', 'LU gap at the designs of Algorithm 1 (bps/Hz)', accP.vsK(iK, 1) - accP.vsK(iK, 2), 'difference mainly from the LU approximation (Rm)');
show('V-B', 'limit M log2(N/(N-M)) of the LU gap (bps/Hz)', prm.M*log2(prm.N/(prm.N - prm.M)), '(not quoted)');
% ---------------- Section V-C: Fig. 5 ----------------
best = true;
for v = f5.values(:).'
    best = best && all(E(f5, v, 'MA_ean') > cellfun(@(k) E(f5, v, k), keys(2:end)));
end
show('V-C', 'proposed design highest ESSR at every SNR (1 = yes)', double(best), 'highest ESSR over the entire SNR range');
g = arrayfun(@(v) E(f5, v, 'MA_ean') - E(f5, v, 'MA_full'), f5.values);
show('V-C', 'gain over the isotropic-AN MA increasing in the SNR (1 = yes)', tf(diff(g) > 0), 'increases');
show('V-C', 'gain over the isotropic-AN MA at 10 dB (bps/Hz)', g(f5.values == 10), '1.02 (Fig. 5 drawn for 10-30 dB since rev-39)');
show('V-C', 'gain over the isotropic-AN MA at 30 dB (bps/Hz)', g(f5.values == 30), '1.40');
gF = arrayfun(@(v) E(f5, v, 'MA_ean') - E(f5, v, 'FPA_ean'), f5.values);
show('V-C', 'gain over the FPA at 20, 25, 30 dB: max - min (bps/Hz)', max(gF(f5.values >= 20)) - min(gF(f5.values >= 20)), 'gains approach constants at high SNR');
gR = arrayfun(@(v) E(f5, v, 'MA_rate_ean') - E(f5, v, 'FPA_ean'), f5.values);
gP = arrayfun(@(v) E(f5, v, 'MA_ean') - E(f5, v, 'FPA_ean'), f5.values);
show('V-C', 'gain of the rate-oriented MA over the FPA below that of the proposed (1 = yes)', tf(gR < gP), 'smaller than that of the proposed design');
% AS (rev-37; RAP removed in rev-38)
eS = @(k) arrayfun(@(v) E(f5, v, k), f5.values);
show('V-C', 'schemes of Figs. 5-9: five (1 = yes)', tf(numel(keys) == 5 && ~any(strcmp(keys, 'RAP_ean'))), 'four benchmark schemes');
show('V-C', 'AS above the FPA at every SNR (1 = yes)', tf(eS('AS_ean') > eS('FPA_ean')), 'AS outperforms the FPA');
show('V-C', 'AS below every MA scheme (proposed, isotropic-AN MA, rate-oriented MA) at every SNR (1 = yes)', ...
     tf([eS('AS_ean') < eS('MA_ean'), eS('AS_ean') < eS('MA_full'), eS('AS_ean') < eS('MA_rate_ean')]), 'it remains below all MA schemes');
inc30 = cellfun(@(k) E(f5, 30, k) - E(f5, 25, k), keys);
show('V-C', 'smallest increase of the five ESSRs from 25 to 30 dB (bps/Hz)', min(inc30), '4.91');
show('V-C', 'largest increase of the five ESSRs from 25 to 30 dB (bps/Hz)', max(inc30), '4.97');
show('V-C', '(M/2) log2(10) (bps/Hz)', prm.M/2*log2(10), '4.98');
k4 = {'MA_ean', 'MA_full', 'MA_rate_ean', 'FPA_ean'};
rho = cellfun(@(k) mean(tm.rho1(:, col(tm, k))), k4);
show('V-C', 'mean LoS correlation |hbar_1^H gbar|/N at 20 dB: FPA', rho(4), '0.98');
show('V-C', 'mean LoS correlation |hbar_1^H gbar|/N at 20 dB: rate-oriented MA', rho(3), '0.83');
show('V-C', 'mean LoS correlation |hbar_1^H gbar|/N at 20 dB: proposed', rho(1), '0.53');
show('V-C', 'table_mechanisms ESSR = Fig. 5 at 20 dB, max |difference| (bps/Hz)', max(abs(mean(tm.essr, 1) - cellfun(@(k) E(f5, 20, k), tm.schemes))), 'same designs (~0)');
xi = cellfun(@(k) mean(mean(tm.Xi(:, col(tm, k), :), 3)), k4);
show('V-C', 'mean Xi order proposed < isotropic < rate-oriented < FPA at 20 dB (1 = yes)', tf(diff(xi) > 0), 'owing to its smaller Xi_m');
xi5 = cellfun(@(k) mean(mean(tm.Xi(:, col(tm, k), :), 3)), keys);
show('V-C', 'Fig. 6 text: proposed lowest mean Xi among the five schemes at 20 dB (1 = yes)', tf(xi5(1) < xi5(2:end)), 'its antenna positions and AN steering achieve the lowest Xi_m');
show('V-C', 'table_mechanisms ESSR = Fig. 5 at 20 dB for AS, |difference| (bps/Hz)', ...
     abs(mean(tm.essr(:, col(tm, 'AS_ean'))) - E(f5, 20, 'AS_ean')), 'same designs (0)');
% ---------------- Section V-C: Fig. 6 (ESSR versus the AN power fraction, rev-29) ----------------
c6 = @(k) find(strcmp(f6.schemes, k), 1);
e6 = @(k, x) f6.essr(abs(f6.fr - x) < 1e-9, c6(k));
show('V-C', 'Fig. 6: SNR (dB)', f6.P_dB, '20 dB');
show('V-C', 'Fig. 6: optimized points equal to Fig. 5 at 20 dB, max |difference| (bps/Hz)', max(abs(f6.opt(2, :) - cellfun(@(k) E(f5, 20, k), f6.schemes))), 'same designs as Fig. 5');
show('V-C', 'Fig. 6: max |optimized ESSR - curve maximum| over the schemes (bps/Hz)', max(abs(f6.opt(2, :) - max(f6.essr, [], 1))), 'lie close to the maxima of the curves');
drop = arrayfun(@(k) f6.opt(2, k) - f6.essr(abs(f6.fr) < 1e-9, k), 1:numel(f6.schemes));
show('V-C', 'Fig. 6: smallest ESSR loss without AN over the schemes (bps/Hz)', min(drop), 'the ESSRs of all schemes drop sharply (rev-33)');
show('V-C', 'Fig. 6: proposed minus FPA without AN (bps/Hz)', e6('MA_ean', 0) - e6('FPA_ean', 0), '3.40');
show('V-C', 'Fig. 6: rate-oriented MA minus FPA without AN (bps/Hz)', e6('MA_rate_ean', 0) - e6('FPA_ean', 0), 'differs from the FPA by less than 0.8');
show('V-C', 'Fig. 6: max |ESSR - ESSR of the FPA| without AN over the rate-oriented MA and AS (bps/Hz)', ...
     max(abs(cellfun(@(k) e6(k, 0), {'MA_rate_ean', 'AS_ean'}) - e6('FPA_ean', 0))), 'less than 0.8');
decr = true;
for k = 1:numel(f6.schemes)
    y = f6.essr(f6.fr > f6.opt(1, k), k);  decr = decr && all(diff(y) < 0);
end
show('V-C', 'Fig. 6: ESSR decreasing beyond the optimized fraction, all schemes (1 = yes)', double(decr), 'the ESSR decreases');
show('V-C', 'Fig. 6: range of the optimized AN fractions over the schemes', max(f6.opt(1, :)) - min(f6.opt(1, :)), 'differs among the schemes (rev-33)');
show('V-C', 'Fig. 6: proposed and FPA are the extremes of the optimized fractions (1 = yes)', tf(f6.opt(1, c6('MA_ean')) == min(f6.opt(1, :)) && f6.opt(1, c6('FPA_ean')) == max(f6.opt(1, :))), 'ranges from 0.17 to 0.35');
k6 = cellfun(@(k) c6(k), keys);  qB = f6.opt(1, k6(2:end));
show('V-C', 'Fig. 6 stars = optimized AN fractions of Fig. 5 at 20 dB, max |difference|', max(abs(f6.opt(1, k6) - f5.anfrac(row(f5, 20), cellfun(@(k) col(f5, k), keys)))), 'same designs (0)');
show('V-C', 'Fig. 6: optimized AN power fraction of the proposed design', f6.opt(1, c6('MA_ean')), '0.17');
show('V-C', 'Fig. 6: smallest optimized AN power fraction of the benchmarks', min(qB), '0.27');
show('V-C', 'Fig. 6: largest optimized AN power fraction of the benchmarks', max(qB), '0.35');
show('V-C', '1 - alpha* of (48) for the proposed design at 20 dB', f5.anpred(row(f5, 20), col(f5, 'MA_ean')), '0.18');
% ---------------- Section V-D: Fig. 7 (side length of the region; Fig. 6(a) before rev-29) ----------------
r = f7a;
inc = cellfun(@(k) tf(diff(r.essr(:, col(r, k))) > 0), {'MA_ean', 'MA_full', 'MA_rate_ean'});
show('V-D', 'ESSRs of the proposed design, isotropic-AN MA and rate-oriented MA increasing in A (1 = yes)', min(inc), 'the other schemes increase monotonically with A');
show('V-D', 'FPA ESSR constant in A: max - min (bps/Hz)', max(r.essr(:, col(r, 'FPA_ean'))) - min(r.essr(:, col(r, 'FPA_ean'))), 'constant');
show('V-D', 'AS ESSR constant in A: max - min (bps/Hz)', max(r.essr(:, col(r, 'AS_ean'))) - min(r.essr(:, col(r, 'AS_ean'))), 'constant');
dAS = squeeze(r.essrDrops(row(r, 1.5), col(r, 'MA_ean'), :) - r.essrDrops(row(r, 1.5), col(r, 'AS_ean'), :));
show('V-D', 'A = 1.5 lambda: proposed minus AS (bps/Hz)', mean(dAS), 'AS performs close to the proposed design');
show('V-D', 'A = 1.5 lambda: standard error of this difference (bps/Hz)', std(dAS)/sqrt(numel(dAS)), '(proposed still highest)');
up = @(k) r.essr(end, col(r, k)) - r.essr(1, col(r, k));
show('V-D', 'increase over A of the rate-oriented MA below those of the other two MAs (1 = yes)', double(up('MA_rate_ean') < min(up('MA_ean'), up('MA_full'))), 'increases more slowly');
rr = arrayfun(@(v) E(r, v, 'MA_rate_ean') > E(r, v, 'MA_full'), r.values);
show('V-D', 'rate-oriented MA above the isotropic-AN MA exactly for A <= 2 lambda (1 = yes)', tf(rr == (r.values <= 2)), 'for A < 3 lambda');
aA = r.anfrac(:, col(r, 'MA_ean'));
show('V-D', 'AN fraction of the proposed design decreasing in A (1 = yes)', tf(diff(aA) < 0), 'reduces the AN power fraction');
aI7 = r.anfrac(:, col(r, 'MA_full'));
show('V-D', 'AN fraction of the isotropic-AN MA decreasing in A (1 = yes)', tf(diff(aI7) < 0), 'both designs');
gI = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'MA_full'), r.values);
show('V-D', 'this gain decreasing for A >= 2 lambda (1 = yes)', tf(diff(gI(r.values >= 2)) < 0), 'decreases from 2 lambda to 6 lambda');
ok = true;
for v = r.values(:).', ok = ok && all(E(r, v, 'MA_ean') > cellfun(@(k) E(r, v, k), keys(2:end))); end
show('V-D', 'proposed above all benchmark schemes for all A (1 = yes)', double(ok), 'for all considered A');
show('V-D', 'gain over the FPA at A = 1.5 lambda (bps/Hz)', E(r, 1.5, 'MA_ean') - E(r, 1.5, 'FPA_ean'), '1.64');
% ---------------- Section V-D: Fig. 8 (number of antennas; Fig. 6(b) before rev-29) ----------------
r = f7b;  gI = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'MA_full'), r.values);
show('V-D', 'N = 4: |proposed - isotropic-AN MA| (bps/Hz)', abs(gI(1)), 'coincide');
show('V-D', 'gain over the isotropic-AN MA increasing in N (1 = yes)', tf(diff(gI) > 0), 'grows');
show('V-D', 'gain over the isotropic-AN MA at N = 16 (bps/Hz)', gI(end), '2.39');
rr = arrayfun(@(v) E(r, v, 'MA_rate_ean') > E(r, v, 'MA_full'), r.values);
show('V-D', 'rate-oriented MA above the isotropic-AN MA exactly for N >= 12 (1 = yes)', tf(rr == (r.values >= 12)), 'for N >= 12');
gF = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'FPA_ean'), r.values);
show('V-D', 'gain over the FPA decreasing in N (1 = yes)', tf(diff(gF) < 0), 'decreases with N');
gAS = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'AS_ean'), r.values);
show('V-D', 'gain over AS decreasing in N (1 = yes)', tf(diff(gAS) < 0), 'the gain over AS narrows');
ok = true;                                      % highest; equal only to the isotropic-AN MA at N = 4 (N - M = 1)
for v = r.values(:).'
    b = cellfun(@(k) E(r, v, k), keys(2:end));  e = E(r, v, 'MA_ean');
    ok = ok && all(e >= b - 1e-9) && (v == 4 || all(e > b));
end
show('V-D', 'proposed highest for all N, tie only with the isotropic-AN MA at N = 4 (1 = yes)', double(ok), 'across all considered N, the highest ESSR; coincides only at N = 4');
show('V-D', 'proposed (N = 6) minus FPA (N = 12) (bps/Hz)', E(r, 6, 'MA_ean') - E(r, 12, 'FPA_ean'), 'comparable (rev-33, D2)');
d612 = squeeze(r.essrDrops(r.values == 6, col(r, 'MA_ean'), :) - r.essrDrops(r.values == 12, col(r, 'FPA_ean'), :));
show('V-D', 'paired difference N = 6 MA vs N = 12 FPA: standard error over the drops (bps/Hz)', std(d612)/sqrt(numel(d612)), 'comparable: |mean| below two standard errors');
show('V-D', 'share of drops with the N = 6 MA above the N = 12 FPA', mean(d612 > 0), 'comparable (not uniformly higher)');
show('V-VI', 'proposed (N = 4) minus FPA (N = 8) (bps/Hz)', E(r, 4, 'MA_ean') - E(r, 8, 'FPA_ean'), 'conclusion: comparable to the FPA with twice as many antennas');
show('V-VI', 'proposed (N = 8) minus FPA (N = 16) (bps/Hz)', E(r, 8, 'MA_ean') - E(r, 16, 'FPA_ean'), 'conclusion: comparable to the FPA with twice as many antennas');
% ---------------- Section V-D: Fig. 9 (Rician factor of Eve; Fig. 10 in rev-29) ----------------
r = f8b;  ep = arrayfun(@(v) E(r, v, 'MA_ean'), r.values);
show('V-D', 'proposed ESSR increasing in kappa_e (1 = yes)', tf(diff(ep) > 0), 'increases');
show('V-D', 'increase of the proposed ESSR from -10 dB to 20 dB (bps/Hz)', ep(end) - ep(1), '2.64');
gain_ = cellfun(@(k) r.essr(end, col(r, k)) - r.essr(1, col(r, k)), keys(2:end));
[gmax, kmax] = max(gain_);
show('V-D', sprintf('largest ESSR gain of a benchmark from -10 dB to 20 dB (%s) (bps/Hz)', keys{1 + kmax}), gmax, '1.21');
eF = r.essr(:, col(r, 'FPA_ean'));  [~, iF] = min(eF);
show('V-D', 'FPA: ESSR decreasing up to its minimum, then increasing (1 = yes)', tf([diff(eF(1:iF)) < 0; diff(eF(iF:end)) > 0]), 'first decreases and then increases');
show('V-D', 'FPA: kappa_e of the minimum (dB)', r.values(iF), '(not quoted)');
eA = r.essr(:, col(r, 'AS_ean'));  [~, iA] = min(eA);
show('V-D', 'AS: ESSR decreasing up to its minimum, then increasing (1 = yes)', tf([diff(eA(1:iA)) < 0; diff(eA(iA:end)) > 0]), 'a similar but weaker trend');
show('V-D', 'AS: depth of the dip below kappa_e = -10 dB (bps/Hz)', eA(1) - min(eA), 'weaker');
show('V-D', 'FPA: depth of the dip below kappa_e = -10 dB (bps/Hz)', eF(1) - min(eF), '(for comparison)');
gR = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'MA_rate_ean'), r.values);
show('V-D', 'gain over the rate-oriented MA at kappa_e = -10 dB (bps/Hz)', gR(1), '0.54');
show('V-D', 'this gain increasing in kappa_e up to 5 dB (1 = yes)', tf(diff(gR(r.values <= 5)) > 0), 'decreases as kappa_e decreases');
show('V-D', 'isotropic-AN MA minus proposed at kappa_e = -10 dB (bps/Hz)', -mean(dd(r, -10, 'MA_ean', 'MA_full')), 'outperforms the proposed design at -10 dB');
ok = true;
for v = r.values(r.values >= -5).', ok = ok && all(E(r, v, 'MA_ean') > cellfun(@(k) E(r, v, k), keys(2:end))); end
show('V-D', 'proposed above all benchmark schemes for kappa_e >= -5 dB (1 = yes)', double(ok), 'outperforms all benchmark schemes for kappa_e >= -5 dB');
end

function y = essr_or_nan(res, i, k)
% ESSR of row i and column k of a sweep, or NaN if the scheme is missing (k empty)
if isempty(k), y = NaN; else, y = res.essr(i, k); end
end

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
%   Part 1 prints the complete tables of Figs. 3-8 (for drafting and review); Part 2 prints
%   every number and every comparison quoted in the text.

here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(here);  addpath(fullfile(here, 'functions'));
R   = results_dir();
ld  = @(f) getfield(load(fullfile(R, [f '.mat'])), 'res');
col = @(res, key) find(strcmp(res.schemes, key), 1);
row = @(res, v) find(abs(res.values - v) < 1e-9, 1);
E   = @(res, v, key) res.essr(row(res, v), col(res, key));
dd  = @(res, v, a, b) squeeze(res.essrDrops(row(res, v), col(res, a), :) - res.essrDrops(row(res, v), col(res, b), :));
show = @(sec, what, x, txt) fprintf('%-5s %-70s %10.4f   text: %s\n', sec, what, x, txt);
prm = default_params();

f5 = ld('fig5_snr');  f7a = ld('fig7_region');  f7b = ld('extra_num_antennas');
f8a = ld('extra_num_users');  f8b = ld('fig8_rician_b');
acc = ld('fig3_accuracy');  cv = ld('fig4_convergence');  f6 = ld('fig6_an_fraction');
sw = {f5, 'P_tot/sigma^2 (dB)'; f7a, 'A/lambda'; f7b, 'N'; f8a, 'M'; f8b, 'kappa_e (dB)'};
keys = main_schemes();

% =============================== Part 1: tables ===============================
fprintf('\n=== Part 1: ESSR of the schemes (bps/Hz) and paired differences of the proposed design ===\n');
for i = 1:size(sw, 1)
    r = sw{i, 1};
    fprintf('\n%s\n%10s', sw{i, 2}, 'value');  fprintf('%14s', keys{:});
    fprintf('%14s%14s%14s\n', 'Prop-iso', '(SE, wins)', 'Prop-FPA');
    for v = r.values(:).'
        fprintf('%10g', v);  fprintf('%14.3f', cellfun(@(k) E(r, v, k), keys));
        d = dd(r, v, 'MA_ean', 'MA_full');
        fprintf('%14.3f   (%.3f, %3d)%14.3f\n', mean(d), std(d)/sqrt(numel(d)), nnz(d > 1e-9), ...
                E(r, v, 'MA_ean') - E(r, v, 'FPA_ean'));
    end
end
fprintf('\nAN power fraction q/P_tot (Fig. 5(b)): optimized | high-SNR limit 1 - alpha* (x markers)\n%10s', 'SNR');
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
fprintf('\nFig. 4 (accuracy; columns: LU MC, LU CF, Eve MC, Eve CF, ESSR MC, ESSR CF)\n');
fprintf('versus SNR:\n');    disp([acc.Pvec(:), acc.vsP]);
fprintf('versus kappa:\n');  disp([acc.Kvec(:), acc.vsK]);
fprintf('Fig. 3 (convergence): mean objective after 0, 1, 2, 3, 5, 10, 15, 30, 50 iterations\n');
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
% ---------------- Section V-B: convergence (Fig. 3) ----------------
fr3 = zeros(numel(cv.Nlist), numel(cv.Plist));  stp = fr3;  mmLow = true;
for iN = 1:numel(cv.Nlist)
    for iP = 1:numel(cv.Plist)
        h = squeeze(mean(cv.hist(iN, iP, :, :), 3));
        fr3(iN, iP) = (h(4) - h(1))/(h(end) - h(1));      % increase within three iterations
        stp(iN, iP) = mean(cv.itStop(iN, iP, :));
    end
end
for iP = 1:numel(cv.Plist)
    hm = squeeze(mean(cv.histMM(iP, :, :), 2));  h = squeeze(mean(cv.hist(1, iP, :, :), 3));
    mmLow = mmLow && all(hm(2:end) < h(2:end));
end
d = diff(cv.hist, 1, 4);
show('V-B', 'N values of Fig. 3 (8 and 12; 1 = yes)', tf(isequal(cv.Nlist(:).', [8 12])), 'N in {8, 12}');
show('V-B', 'SNRs of Fig. 3 (10 and 20 dB; 1 = yes)', tf(isequal(cv.Plist(:).', [10 20])), 'P_tot/sigma^2 in {10, 20} dB');
show('V-B', 'objective nondecreasing in every run (1 = yes)', tf(d >= -1e-9), 'increases monotonically');
show('V-B', 'smallest fraction of the total increase within three iterations', min(fr3(:)), 'most of its increase within three iterations');
show('V-B', 'largest mean number of iterations until the stopping criterion', max(stp(:)), 'converges within about 15 iterations');
show('V-B', 'MM only below Algorithm 1 at every iteration, both SNRs (1 = yes)', double(mmLow), 'increases more slowly and remains lower');
% ---------------- Section V-B: accuracy (Fig. 4) ----------------
eP = acc.vsP(:, 4) - acc.vsP(:, 3);  eK = acc.vsK(:, 4) - acc.vsK(:, 3);
show('V-B', 'max |Eve approx. - MC| in Fig. 4(a) (bps/Hz)', max(abs(eP)), 'closely matches in Fig. 4(a)');
show('V-B', 'max |Eve approx. - MC| in Fig. 4(b) for kappa >= 10 dB (bps/Hz)', max(abs(eK(acc.Kvec >= 10))), 'closely matches for kappa >= 10 dB');
show('V-B', 'Eve approx. below MC and gap decreasing in kappa (1 = yes)', tf([eK < 0; diff(eK) > 0]), 'increasingly underestimates as kappa decreases');
show('V-B', 'underestimation of the wiretap sum rate at kappa = -5 dB (bps/Hz)', -eK(acc.Kvec == -5), '0.69');
gLU = acc.vsK(:, 1) - acc.vsK(:, 2);
show('V-B', 'LU sum-rate gap of (20) increasing in kappa (1 = yes)', tf(diff(gLU) > 0), 'grows with the Rician factor');
show('V-B', 'limit M log2(N/(N-M)) (bps/Hz)', prm.M*log2(prm.N/(prm.N - prm.M)), '2.03');
lowP = acc.vsP(:, 6) < acc.vsP(:, 5);  lowK = acc.vsK(:, 6) < acc.vsK(:, 5);
show('V-B', 'approx. ESSR below MC ESSR in all cases except kappa = -5 dB (1 = yes)', tf([lowP; lowK(acc.Kvec ~= -5); ~lowK(acc.Kvec == -5)]), 'lower except for kappa = -5 dB');
% ---------------- Section V-C: Fig. 5 and equal power ----------------
best = true;
for v = f5.values(:).'
    best = best && all(E(f5, v, 'MA_ean') > cellfun(@(k) E(f5, v, k), keys(2:end)));
end
show('V-C', 'proposed design highest ESSR at every SNR (1 = yes)', double(best), 'highest ESSR over the entire SNR range');
g = arrayfun(@(v) E(f5, v, 'MA_ean') - E(f5, v, 'MA_full'), f5.values);
show('V-C', 'gain over MA with isotropic AN increasing in the SNR (1 = yes)', tf(diff(g) > 0), 'increases');
show('V-C', 'gain over MA with isotropic AN at 0 dB (bps/Hz)', g(1), '0.02');
show('V-C', 'gain over MA with isotropic AN at 30 dB (bps/Hz)', g(end), '1.40');
gR = arrayfun(@(v) E(f5, v, 'MA_rate_ean') - E(f5, v, 'FPA_ean'), f5.values);
gP = arrayfun(@(v) E(f5, v, 'MA_ean') - E(f5, v, 'FPA_ean'), f5.values);
show('V-C', 'gain of the rate-oriented MA over the FPA below that of the proposed (1 = yes)', tf(gR < gP), 'smaller than that of the proposed design');
aP = f5.anfrac(:, col(f5, 'MA_ean'));  aI = f5.anfrac(:, col(f5, 'MA_full'));
aR = f5.anfrac(:, col(f5, 'MA_rate_ean'));  aF = f5.anfrac(:, col(f5, 'FPA_ean'));
hi = f5.values(:) >= 10;
show('V-C', 'proposed smallest AN fraction for SNR >= 10 dB (1 = yes)', tf(aP(hi) < min([aI(hi), aR(hi), aF(hi)], [], 2)), 'less power to the AN than the other schemes');
show('V-C', 'AN fraction at 30 dB: proposed', aP(end), '0.17');
show('V-C', 'AN fraction at 30 dB: MA with isotropic AN', aI(end), '0.28');
show('V-C', 'AN fraction at 30 dB: FPA', aF(end), '0.36');
dPred = cellfun(@(k) f5.anpred(end, col(f5, k)) - f5.anfrac(end, col(f5, k)), keys);
show('V-C', 'high-SNR limit above the optimized fraction at 30 dB, all schemes (1 = yes)', tf(dPred > 0), 'exceeds their optimized AN power fractions');
show('V-C', 'largest excess of the high-SNR limit at 30 dB (all schemes)', max(dPred), 'at most 0.014');
gEqM = arrayfun(@(v) E(f5, v, 'MA_ean') - E(f5, v, 'MA_eq_ean'), f5.values);
gEqF = arrayfun(@(v) E(f5, v, 'FPA_ean') - E(f5, v, 'FPA_eq_ean'), f5.values);
show('V-C', 'gain of the power allocation over equal power, proposed: min (bps/Hz)', min(gEqM), '0.26');
show('V-C', 'gain of the power allocation over equal power, proposed: max (bps/Hz)', max(gEqM), '0.31');
show('V-C', 'gain of the power allocation over equal power, FPA: max (bps/Hz)', max(gEqF), '0.83');
[~, iMax] = max(gEqF);
show('V-C', 'SNR of this largest FPA gain (dB)', f5.values(iMax), 'at low SNR');
show('V-C', 'optimized AN fraction of the FPA at 0 dB', aF(1), 'close to zero');
show('V-C', 'MA with equal power above FPA with optimized power at all SNRs (1 = yes)', tf(arrayfun(@(v) E(f5, v, 'MA_eq_ean') > E(f5, v, 'FPA_ean'), f5.values)), 'outperform at all considered SNRs');
% ---------------- Section V-C: Fig. 6 (ESSR versus the AN power fraction, rev-29) ----------------
c6 = @(k) find(strcmp(f6.schemes, k), 1);
e6 = @(k, x) f6.essr(abs(f6.fr - x) < 1e-9, c6(k));
show('V-C', 'Fig. 6: SNR (dB)', f6.P_dB, '20 dB');
show('V-C', 'Fig. 6: optimized points equal to Fig. 5 at 20 dB, max |difference| (bps/Hz)', max(abs(f6.opt(2, :) - cellfun(@(k) E(f5, 20, k), f6.schemes))), 'same designs as Fig. 5');
show('V-C', 'Fig. 6: max |optimized ESSR - curve maximum| over the schemes (bps/Hz)', max(abs(f6.opt(2, :) - max(f6.essr, [], 1))), 'lie close to the maxima of the curves');
show('V-C', 'Fig. 6: proposed, optimized ESSR (bps/Hz)', f6.opt(2, c6('MA_ean')), '22.10');
show('V-C', 'Fig. 6: proposed, ESSR without AN (bps/Hz)', e6('MA_ean', 0), '13.37');
show('V-C', 'Fig. 6: FPA, optimized ESSR (bps/Hz)', f6.opt(2, c6('FPA_ean')), '17.42');
show('V-C', 'Fig. 6: FPA, ESSR without AN (bps/Hz)', e6('FPA_ean', 0), '9.97');
show('V-C', 'Fig. 6: proposed minus FPA without AN (bps/Hz)', e6('MA_ean', 0) - e6('FPA_ean', 0), '3.40');
show('V-C', 'Fig. 6: rate-oriented MA minus FPA without AN (bps/Hz)', e6('MA_rate_ean', 0) - e6('FPA_ean', 0), 'does not outperform (<= 0)');
decr = true;
for k = 1:numel(f6.schemes)
    y = f6.essr(f6.fr > f6.opt(1, k), k);  decr = decr && all(diff(y) < 0);
end
show('V-C', 'Fig. 6: ESSR decreasing beyond the optimized fraction, all schemes (1 = yes)', double(decr), 'the ESSR decreases');
show('V-C', 'Fig. 6: smallest optimized AN fraction (proposed)', f6.opt(1, c6('MA_ean')), '0.17');
show('V-C', 'Fig. 6: largest optimized AN fraction (FPA)', f6.opt(1, c6('FPA_ean')), '0.35');
show('V-C', 'Fig. 6: proposed and FPA are the extremes of the optimized fractions (1 = yes)', tf(f6.opt(1, c6('MA_ean')) == min(f6.opt(1, :)) && f6.opt(1, c6('FPA_ean')) == max(f6.opt(1, :))), 'ranges from 0.17 to 0.35');
show('V-C', 'Fig. 6: proposed, loss at q/P_tot = 0.35 (bps/Hz)', f6.opt(2, c6('MA_ean')) - e6('MA_ean', 0.35), '0.60');
in = f6.fr >= 0.1 - 1e-9 & f6.fr <= 0.25 + 1e-9;
show('V-C', 'Fig. 6: proposed, largest loss for q/P_tot in [0.1, 0.25] (bps/Hz)', f6.opt(2, c6('MA_ean')) - min(f6.essr(in, c6('MA_ean'))), 'within 0.24');
% ---------------- Section V-D: Fig. 7 (side length of the region; Fig. 6(a) before rev-29) ----------------
r = f7a;
inc = cellfun(@(k) tf(diff(r.essr(:, col(r, k))) > 0), {'MA_ean', 'MA_full', 'MA_rate_ean'});
show('V-D', 'ESSRs of the three MA schemes increasing in A (1 = yes)', min(inc), 'grow with A');
show('V-D', 'FPA ESSR constant in A: max - min (bps/Hz)', max(r.essr(:, col(r, 'FPA_ean'))) - min(r.essr(:, col(r, 'FPA_ean'))), 'constant');
up = @(k) r.essr(end, col(r, k)) - r.essr(1, col(r, k));
show('V-D', 'increase over A of the rate-oriented MA below those of the other two MAs (1 = yes)', double(up('MA_rate_ean') < min(up('MA_ean'), up('MA_full'))), 'increases more slowly');
rr = arrayfun(@(v) E(r, v, 'MA_rate_ean') > E(r, v, 'MA_full'), r.values);
show('V-D', 'rate-oriented MA above MA with isotropic AN exactly for A <= 2 lambda (1 = yes)', tf(rr == (r.values <= 2)), 'for A <= 2 lambda');
aA = r.anfrac(:, col(r, 'MA_ean'));
show('V-D', 'AN fraction of the proposed design at A = 1.5 lambda', aA(1), '0.31');
show('V-D', 'AN fraction of the proposed design at A = 6 lambda', aA(end), '0.11');
show('V-D', 'this AN fraction decreasing in A (1 = yes)', tf(diff(aA) < 0), 'reduce the AN power fraction');
gI = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'MA_full'), r.values);
show('V-D', 'gain over MA with isotropic AN at A = 2 lambda (bps/Hz)', gI(r.values == 2), '1.85');
show('V-D', 'gain over MA with isotropic AN at A = 6 lambda (bps/Hz)', gI(end), '0.93');
show('V-D', 'this gain decreasing for A >= 2 lambda (1 = yes)', tf(diff(gI(r.values >= 2)) < 0), 'decreases from 2 lambda to 6 lambda');
ok = true;
for v = r.values(:).', ok = ok && all(E(r, v, 'MA_ean') > cellfun(@(k) E(r, v, k), keys(2:end))); end
show('V-D', 'proposed above all benchmark schemes for all A (1 = yes)', double(ok), 'for all considered A');
show('V-D', 'gain over the FPA at A = 1.5 lambda (bps/Hz)', E(r, 1.5, 'MA_ean') - E(r, 1.5, 'FPA_ean'), '1.64');
% ---------------- Section V-D: Fig. 8 (number of antennas; Fig. 6(b) before rev-29) ----------------
r = f7b;  gI = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'MA_full'), r.values);
show('V-D', 'N = 4: |proposed - MA with isotropic AN| (bps/Hz)', abs(gI(1)), 'coincide');
show('V-D', 'gain over MA with isotropic AN increasing in N (1 = yes)', tf(diff(gI) > 0), 'grows');
show('V-D', 'gain over MA with isotropic AN at N = 16 (bps/Hz)', gI(end), '2.39');
rr = arrayfun(@(v) E(r, v, 'MA_rate_ean') > E(r, v, 'MA_full'), r.values);
show('V-D', 'rate-oriented MA above MA with isotropic AN exactly for N >= 12 (1 = yes)', tf(rr == (r.values >= 12)), 'for N >= 12');
gF = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'FPA_ean'), r.values);
show('V-D', 'gain over the FPA decreasing in N (1 = yes)', tf(diff(gF) < 0), 'decreases with N');
show('V-D', 'proposed (N = 6) minus FPA (N = 12) (bps/Hz)', E(r, 6, 'MA_ean') - E(r, 12, 'FPA_ean'), 'outperforms (> 0)');
show('V-D', 'proposed (N = 8) minus MA with isotropic AN (N = 12) (bps/Hz)', E(r, 8, 'MA_ean') - E(r, 12, 'MA_full'), 'outperforms (> 0)');
% ---------------- Section V-D: Fig. 9 (number of LUs; Fig. 7(a) before rev-29) ----------------
r = f8a;
show('V-D', 'M = 1: |rate-oriented MA - FPA| (bps/Hz)', abs(E(r, 1, 'MA_rate_ean') - E(r, 1, 'FPA_ean')), 'same ESSR');
gI = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'MA_full'), r.values);
[~, im] = max(gI);
show('V-D', 'M with the largest gain over MA with isotropic AN', r.values(im), '3');
show('V-D', 'this gain decreasing for M >= 3 (1 = yes)', tf(diff(gI(r.values >= 3)) < 0), 'decreases for larger M');
fp = arrayfun(@(v) E(r, v, 'FPA_ean'), r.values);
show('V-D', 'FPA: ESSR(M = 6) - ESSR(M = 5) (bps/Hz)', fp(end) - fp(end-1), 'saturates for M >= 5');
gF = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'FPA_ean'), r.values);
show('V-D', 'gain over the FPA increasing in M (1 = yes)', tf(diff(gF) > 0), 'increases with M');
ok = true;
for v = r.values(:).', ok = ok && all(E(r, v, 'MA_ean') > cellfun(@(k) E(r, v, k), keys(2:end))); end
show('V-D', 'proposed above all benchmark schemes for all M (1 = yes)', double(ok), 'for all considered numbers of LUs');
% ---------------- Section V-D: Fig. 10 (Rician factor of Eve; Fig. 7(b) before rev-29) ----------------
r = f8b;  ep = arrayfun(@(v) E(r, v, 'MA_ean'), r.values);
show('V-D', 'proposed ESSR increasing in kappa_e (1 = yes)', tf(diff(ep) > 0), 'increases');
show('V-D', 'increase of the proposed ESSR from -10 dB to 20 dB (bps/Hz)', ep(end) - ep(1), '2.64');
rng_ = cellfun(@(k) max(r.essr(:, col(r, k))) - min(r.essr(:, col(r, k))), keys(2:end));
show('V-D', 'largest range of a benchmark ESSR over kappa_e (bps/Hz)', max(rng_), '1.21');
gR = arrayfun(@(v) E(r, v, 'MA_ean') - E(r, v, 'MA_rate_ean'), r.values);
show('V-D', 'gain over the rate-oriented MA at kappa_e = -10 dB (bps/Hz)', gR(1), '0.54');
show('V-D', 'this gain increasing in kappa_e up to 5 dB (1 = yes)', tf(diff(gR(r.values <= 5)) > 0), 'decreases as kappa_e decreases');
show('V-D', 'MA with isotropic AN minus proposed at kappa_e = -10 dB (bps/Hz)', -mean(dd(r, -10, 'MA_ean', 'MA_full')), '0.47');
ok = true;
for v = r.values(r.values >= -5).', ok = ok && all(E(r, v, 'MA_ean') > cellfun(@(k) E(r, v, k), keys(2:end))); end
show('V-D', 'proposed above all benchmark schemes for kappa_e >= -5 dB (1 = yes)', double(ok), 'implied (MA with isotropic AN better only at -10 dB)');
end

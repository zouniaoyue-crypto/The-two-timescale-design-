CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
ld = @(f) getfield(load(fullfile('results', [f '.mat'])), 'res');
cv = ld('fig4_convergence');  mo = ld('fig4a_mm_only');  g8 = ld('fig4b_grid_N8');  g12 = ld('fig4b_grid_N12');
iP = find(cv.Plist == 20);  its = [0 1 5 10 20 30 40 50];
for iN = 1:2
    h = squeeze(mean(cv.hist(iN, iP, :, :), 3));  hm = squeeze(mean(mo.histMM(iN, :, :), 2));
    g = {g8, g12};  r = g{iN};  a = mean(r.F(r.steps == 1/10, :));
    fprintf('N = %d: Alg1 %s | MM %s\n', mo.Nlist(iN), mat2str(h(its + 1)', 4), mat2str(hm(its + 1)', 4));
    fprintf('        gap at 20 its %.3f, at 50 its %.3f | MM at termination %.3f after %.1f its (median %g, max %d) | Alg1 (lambda/10) %.3f after %.1f its | gap at termination %.3f\n', ...
        h(21) - hm(21), h(51) - hm(51), mean(r.Fmm), mean(r.itmm), median(r.itmm), max(r.itmm), a, mean(r.it(r.steps == 1/10, :)), a - mean(r.Fmm));
    fprintf('        MM share of its 50-iteration increase reached after 20 its: %.3f ; increase from 20 to 50 its: %.3f\n', (hm(21) - hm(1))/(hm(51) - hm(1)), hm(51) - hm(21));
end
f5 = ld('fig5_snr');  ks = {'MA_ean', 'MA_full', 'MA_rate_ean', 'AS_ean', 'FPA_ean', 'MA_eq_ean', 'FPA_eq_ean'};
col = @(k) find(strcmp(f5.schemes, k), 1);
fprintf('SNR %s\n', mat2str(f5.values));
for i = 1:numel(ks), fprintf('%-12s %s\n', ks{i}, mat2str(f5.essr(:, col(ks{i}))', 4)); end
fprintf('MA_eq_ean - FPA_ean: %s\nMA_ean - MA_eq_ean: %s\n', mat2str((f5.essr(:, col('MA_eq_ean')) - f5.essr(:, col('FPA_ean')))', 3), mat2str((f5.essr(:, col('MA_ean')) - f5.essr(:, col('MA_eq_ean')))', 3));
prm = default_params();  fprintf('numDrops %d, S %d, numInit %d, gridStep %g, nGrid %d\n', prm.numDrops, prm.S, prm.numInit, prm.gridStep, prm.nGrid);

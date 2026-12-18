RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; OUT = '/tmp/claude-0/s/991760004660/scratchpad/rev36a/out';
fmt = @(x) sprintf('%7.3f', x);
%% ---------- E1: benchmarks ----------
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res;
s = load(fullfile(RES, 'extra_no_an.mat')); na = s.res;
P = 0:5:30; names = {'FPA_ean','APS_ean','AS_ean','SPA_ean','MA_rand_ean','MA_rate_noAN'};
E = nan(7, numel(names)); A = E; Ed = nan(7, numel(names), 100); ok = true;
for i = 1:7
  fn = fullfile(OUT, sprintf('e1_P%02d.mat', P(i)));
  if ~exist(fn, 'file'), ok = false; continue; end
  s = load(fn); r = s.res;
  E(i,:) = r.essr; A(i,:) = r.anfrac; Ed(i,:,:) = r.essrDrops;
  d = max(abs(squeeze(r.essrDrops(1,1,:)) - squeeze(f5.essrDrops(i,4,:))));
  printf('E1 P=%2d: FPA_ean per-drop max diff vs fig5_snr = %.2e\n', P(i), d);
end
printf('\nESSR vs SNR (bps/Hz)\n P   Prop    MAiso   Rate    FPA     APS     AS      SPA     Rand    RateNoAN MAnoAN FPAnoAN\n');
for i = 1:7
  printf('%2d %s %s %s %s %s %s %s %s %s %s %s\n', P(i), fmt(f5.essr(i,1)), fmt(f5.essr(i,2)), fmt(f5.essr(i,3)), fmt(f5.essr(i,4)), ...
     fmt(E(i,2)), fmt(E(i,3)), fmt(E(i,4)), fmt(E(i,5)), fmt(E(i,6)), fmt(na.essr(i,1)), fmt(na.essr(i,2)));
end
printf('\nAN fraction vs SNR\n P   Prop    MAiso   Rate    FPA     APS     AS      SPA     Rand\n');
for i = 1:7
  printf('%2d %s %s %s %s %s %s %s %s\n', P(i), fmt(f5.anfrac(i,1)), fmt(f5.anfrac(i,2)), fmt(f5.anfrac(i,3)), fmt(f5.anfrac(i,4)), fmt(A(i,2)), fmt(A(i,3)), fmt(A(i,4)), fmt(A(i,5)));
end
for i = [3 5 7]
  dd = squeeze(f5.essrDrops(i,1,:)) - squeeze(Ed(i,2,:));
  da = squeeze(f5.essrDrops(i,1,:)) - squeeze(Ed(i,3,:));
  printf('P=%d: Prop-APS mean %.3f (SE %.3f), Prop>APS in %d/100 | Prop-AS mean %.3f, Prop>AS in %d/100\n', P(i), mean(dd), std(dd)/10, sum(dd>0), mean(da), sum(da>0));
end
save('-v7', fullfile(OUT, 'e1_table.mat'), 'P', 'E', 'A', 'names');
%% ---------- E2: initializations ----------
printf('\n');
for tag = {'N8_P00','N8_P10','N8_P20','N8_P30','N16_P20'}
  t = tag{1};
  if strcmp(t, 'N8_P20') || strcmp(t, 'N16_P20')
    fa = fullfile(OUT, ['e2_' t '_a.mat']); fb = fullfile(OUT, ['e2_' t '_b.mat']);
    if ~exist(fa,'file') || ~exist(fb,'file'), continue; end
    a = load(fa); b = load(fb); R = a.R; for f = {'F','essr','its','time','F0'}, R.(f{1}) = [a.R.(f{1}); b.R.(f{1})]; end
  else
    fn = fullfile(OUT, ['e2_' t '.mat']); if ~exist(fn,'file'), continue; end
    s = load(fn); R = s.R;
  end
  F = R.F; Es = R.essr; n = size(F,2);
  [~, w3] = max(F(:,1:3), [], 2); b3 = sub2ind(size(F), (1:size(F,1))', w3);
  [~, wA] = max(F, [], 2); bA = sub2ind(size(F), (1:size(F,1))', wA);
  lossF = F(b3) - F(:,1); lossE = Es(b3) - Es(:,1);
  printf('E2 %s (n=%d): F  UPA %.4f | best3 %.4f | best%d %.4f | single random %.4f\n', t, n, mean(F(:,1)), mean(F(b3)), n, mean(F(bA)), mean(mean(F(:,2:3))));
  printf('   ESSR UPA %.4f | best3 %.4f | best%d %.4f | single random %.4f\n', mean(Es(:,1)), mean(Es(b3)), n, mean(Es(bA)), mean(mean(Es(:,2:3))));
  printf('   loss UPA vs best3: F mean %.4f, median %.4f, p90 %.4f, max %.4f, drops>0.01: %d | ESSR mean %.4f, max %.4f\n', mean(lossF), median(lossF), prctile(lossF,90), max(lossF), sum(lossF>0.01), mean(lossE), max(lossE));
  printf('   winner of 3: UPA %d, r1 %d, r2 %d | best3 vs best%d F gap mean %.4f max %.4f\n', sum(w3==1), sum(w3==2), sum(w3==3), n, mean(F(bA)-F(b3)), max(F(bA)-F(b3)));
  printf('   AO its: UPA mean %.2f med %d | random mean %.2f | time per run UPA %.2f s, random %.2f s\n', mean(R.its(:,1)), median(R.its(:,1)), mean(mean(R.its(:,2:end))), mean(R.time(:,1)), mean(mean(R.time(:,2:end))));
  if strncmp(t, 'N8', 2)
    iP = find(P == R.P_dB); dchk = max(abs(Es(b3) - squeeze(f5.essrDrops(iP,1,:))));
    printf('   check best3 ESSR vs fig5_snr MA_ean: max diff %.2e\n', dchk);
  end
  save('-v7', fullfile(OUT, ['e2s_' t '.mat']), 'F', 'Es', 'R');
end
%% ---------- E3: Monte Carlo size ----------
s = load(fullfile(RES, 'fig3_accuracy.mat')); a4 = s.res;
vsP = nan(7,6); vsK = nan(6,6);
for i = 1:7, fn = fullfile(OUT, sprintf('e3_P%d.mat', a4.Pvec(i))); if exist(fn,'file'), s = load(fn); vsP(i,:) = s.row; end, end
for i = 1:6, fn = fullfile(OUT, sprintf('e3_K%d.mat', a4.Kvec(i))); if exist(fn,'file'), s = load(fn); vsK(i,:) = s.row; end, end
printf('\nE3 (cols: LU mc, LU ap, Eve mc, Eve ap, ESSR mc, ESSR ap): 1e3 minus 1e4\n');
disp([a4.Pvec(:) vsP - a4.vsP]); disp([a4.Kvec(:) vsK - a4.vsK]);
printf('Eve gap at kappa -5/0: 1e4 %.3f/%.3f, 1e3 %.3f/%.3f\n', a4.vsK(1,3)-a4.vsK(1,4), a4.vsK(2,3)-a4.vsK(2,4), vsK(1,3)-vsK(1,4), vsK(2,3)-vsK(2,4));
printf('ESSR approx/MC at 20 dB: 1e4 %.2f/%.2f, 1e3 %.2f/%.2f\n', a4.vsP(5,6), a4.vsP(5,5), vsP(5,6), vsP(5,5));
printf('max |Eve ap - mc| over SNR: 1e4 %.3f, 1e3 %.3f\n', max(abs(a4.vsP(:,3)-a4.vsP(:,4))), max(abs(vsP(:,3)-vsP(:,4))));
save('-v7', fullfile(OUT, 'e3_table.mat'), 'vsP', 'vsK');
%% ---------- E4: MM only ----------
s = load(fullfile(RES, 'fig4a_mm_only.mat')); mmo = s.res;
s = load(fullfile(RES, 'fig4_convergence.mat')); cv = s.res;
for N = [8 12]
  iN = find(mmo.Nlist == N);
  for m = {'bt','hess'}
    if strcmp(m{1}, 'bt'), fns = {sprintf('e4_N%d_bt.mat', N)}; else, fns = {sprintf('e4_N%d_hess_a.mat', N), sprintf('e4_N%d_hess_b.mat', N)}; end
    have = all(cellfun(@(f) exist(fullfile(OUT, f), 'file') > 0, fns)); if ~have, continue; end
    H = []; mmIt = []; ev = []; tm = []; tor = []; vio = []; cu = [];
    for f = fns, s = load(fullfile(OUT, f{1})); H = [H; s.R.hist]; mmIt = [mmIt; s.R.mmIt]; ev = [ev; s.R.evals]; tm = [tm; s.R.time]; tor = [tor; s.R.tOr]; vio = [vio; s.R.viol]; cu = [cu; s.R.curvMed]; end
    h = mean(H, 1);
    printf('E4 N=%d %-4s: F0 %.3f F1 %.3f F5 %.3f F10 %.3f F20 %.3f F50 %.3f | MM its %.0f, evals %.0f, time %.2f s (oracle %.2f s), viol %.1f, median curvature %.1f\n', N, m{1}, h(1), h(2), h(6), h(11), h(21), h(51), mean(mmIt), mean(ev), mean(tm), mean(tor), mean(vio), median(cu));
    if strcmp(m{1}, 'bt'), printf('   check vs stored fig4a_mm_only: max diff %.2e\n', max(max(abs(H - squeeze(mmo.histMM(iN,:,:)))))); end
    eval(sprintf('H%s%d = H;', m{1}, N));
  end
  iC = find(cv.Nlist == N); jP = find(cv.Plist == 20);
  ha = squeeze(mean(cv.hist(iC, jP, :, :), 3));
  printf('   Algorithm 1 (N=%d): F1 %.3f F20 %.3f F50 %.3f\n', N, ha(2), ha(21), ha(51));
end

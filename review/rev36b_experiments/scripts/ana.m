RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; A1 = '/home/user/The-two-timescale-design-/review/rev36a_experiments/results'; OUT = 'out';
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res;  P = f5.values;
%% ---- Option comparison (ESSR) ----
AS = nan(7,1); for i = 1:7, s = load(fullfile(A1, sprintf('e1_P%02d.mat', P(i)))); AS(i) = s.res.essr(3); end
RAP = nan(7,3); RAPa = nan(7,3); RAPd = nan(7,3,100);
for i = 1:7, fn = fullfile(OUT, sprintf('rap_P%02d.mat', P(i))); if exist(fn,'file'), s = load(fn); RAP(i,:) = mean(s.R.essr,1); RAPa(i,:) = mean(s.R.anfrac,1); RAPd(i,:,:) = s.R.essr.'; end, end
MM = nan(7,1); MMF = nan(7,1); MMd = nan(7,100);
for i = 1:7, fn = fullfile(OUT, sprintf('mm_P%02d.mat', P(i))); if exist(fn,'file'), s = load(fn); MM(i) = s.res.essr; MMF(i) = s.res.F; MMd(i,:) = squeeze(s.res.essrDrops(1,1,:)).'; end, end
printf('P   Prop   pureMM  MAiso  Rate   RAP100 RAP1e3 RAP1e4 AS     FPA  | F prop  F pureMM\n');
for i = 1:7, printf('%2d %6.2f %6.2f %6.2f %6.2f %6.2f %6.2f %6.2f %6.2f %6.2f | %6.2f %6.2f\n', P(i), f5.essr(i,1), MM(i), f5.essr(i,2), f5.essr(i,3), RAP(i,1), RAP(i,2), RAP(i,3), AS(i), f5.essr(i,4), f5.F(i,1), MMF(i)); end
for i = 1:7
  if ~isnan(MM(i)), d = squeeze(f5.essrDrops(i,1,:)).' - MMd(i,:); printf('P=%d: Prop - pureMM mean %.3f, prop better in %d/100, max loss %.2f\n', P(i), mean(d), sum(d>0), max(d)); end
  if ~isnan(RAP(i,1)), d = squeeze(f5.essrDrops(i,3,:)).' - squeeze(RAPd(i,1,:)).'; printf('       Rate - RAP100 mean %.3f (rate better in %d/100); RAP AN frac %.2f/%.2f/%.2f\n', mean(d), sum(d>0), RAPa(i,:)); end
end
save('-v7', fullfile(OUT, 'ana_opt.mat'), 'P', 'AS', 'RAP', 'MM', 'MMF', 'RAPa');
%% ---- conservative MM ----
s = load(fullfile(RES, 'fig4_convergence.mat')); cv = s.res; ha = squeeze(mean(cv.hist(find(cv.Nlist==8), find(cv.Plist==20), :, :), 3));
s = load(fullfile(RES, 'fig4a_mm_only.mat')); hb = squeeze(mean(s.res.histMM(1,:,:), 2));
b1 = load(fullfile(A1, 'e4_N8_hess_a.mat')); b2 = load(fullfile(A1, 'e4_N8_hess_b.mat')); h1 = mean([b1.R.hist; b2.R.hist], 1); mm1 = mean([b1.R.mmIt; b2.R.mmIt]); t1 = mean([b1.R.time; b2.R.time]);
bt = load(fullfile(A1, 'e4_N8_bt.mat')); mmb = mean(bt.R.mmIt); tb = mean(bt.R.time);
it = [2 6 11 21 51];
printf('\nN=8 20 dB, F at it 1/5/10/20/50 | MM its | time\n');
printf('Alg1      %s\n', sprintf('%7.3f', ha(it)));
printf('MM bt     %s | %5.0f | %.2f\n', sprintf('%7.3f', hb(it)), mmb, tb);
printf('MM c=1    %s | %5.0f | %.2f\n', sprintf('%7.3f', h1(it)), mm1, t1);
C = struct();
for c = [3 10]
  fa = fullfile(OUT, sprintf('cons_c%d_a.mat', c)); fb = fullfile(OUT, sprintf('cons_c%d_b.mat', c));
  if exist(fa,'file') && exist(fb,'file')
    a = load(fa); b = load(fb); H = [a.R.hist; b.R.hist]; h = mean(H, 1);
    % iterations until the AO stopping rule (relative increase < 1e-4) would trigger
    stopIt = zeros(size(H,1),1); for k = 1:size(H,1), r = diff(H(k,:)) ./ max(1, abs(H(k,2:end))); j = find(r < 1e-4, 1); if isempty(j), j = 50; end; stopIt(k) = j; end
    printf('MM c=%-3d  %s | %5.0f | %.2f | stop(eps=1e-4) mean %.1f, F at stop %.3f\n', c, sprintf('%7.3f', h(it)), mean([a.R.mmIt; b.R.mmIt]), mean([a.R.time; b.R.time]), mean(stopIt), mean(H(sub2ind(size(H), (1:size(H,1))', stopIt+1))));
    C.(sprintf('c%d', c)) = h;
  end
end
save('-v7', fullfile(OUT, 'ana_cons.mat'), 'ha', 'hb', 'h1', 'C');

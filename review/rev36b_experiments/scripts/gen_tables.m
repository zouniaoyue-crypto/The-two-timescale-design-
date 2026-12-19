RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; A1 = '/home/user/The-two-timescale-design-/review/rev36a_experiments/results'; OUT = 'out';
w = @(fn, s) fdisp(fopen(fullfile(OUT, fn), 'w'), s);
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res; P = f5.values;
s = load(fullfile(OUT, 'ana_opt.mat')); AS = s.AS; RAP = s.RAP; MM = s.MM;
%% T1 option comparison
h = '<div class="tw"><table><tr><th>方案</th><th class="n">0 dB</th><th class="n">5</th><th class="n">10</th><th class="n">15</th><th class="n">20</th><th class="n">25</th><th class="n">30</th></tr>';
rowsT = { 'Proposed（两阶段，现状）', f5.essr(:,1), 'hl';
          '纯 MM（方案 2 的乐观代理：回溯步长）', MM, '';
          'MA with isotropic AN', f5.essr(:,2), '';
          'RAP，K = 100（方案 3）', RAP(:,1), 'hl';
          'RAP，K = 10³', RAP(:,2), 'cand';
          'RAP，K = 10⁴', RAP(:,3), 'cand';
          'Rate-oriented MA', f5.essr(:,3), '';
          'AS', AS, 'hl';
          'FPA', f5.essr(:,4), '' };
for k = 1:size(rowsT,1)
  if strcmp(rowsT{k,3}, 'hl'), tr = '<tr class="hl">'; elseif strcmp(rowsT{k,3}, 'cand'), tr = '<tr style="color:var(--muted)">'; else, tr = '<tr>'; end
  y = rowsT{k,2}; c = '';
  for i = 1:7, if isnan(y(i)), c = [c '<td class="n">—</td>']; else, c = [c sprintf('<td class="n">%.2f</td>', y(i))]; end, end
  h = [h tr '<td>' rowsT{k,1} '</td>' c '</tr>'];
end
h = [h '</table></div>'];
w('tbl_opt.html', h);
%% T2 convergence of position-update variants
s = load(fullfile(OUT, 'ana_cons.mat'));
it = [2 6 11 21 51];
b1 = load(fullfile(A1, 'e4_N8_bt.mat')); hb1 = load(fullfile(A1, 'e4_N8_hess_a.mat')); hb2 = load(fullfile(A1, 'e4_N8_hess_b.mat'));
c3a = load(fullfile(OUT, 'cons_c3_a.mat')); c3b = load(fullfile(OUT, 'cons_c3_b.mat')); c10a = load(fullfile(OUT, 'cons_c10_a.mat')); c10b = load(fullfile(OUT, 'cons_c10_b.mat'));
stopf = @(H) mean(arrayfun(@(k) min([find(diff(H(k,:)) ./ max(1, abs(H(k,2:end))) < 1e-4, 1), 50]), 1:size(H,1)));
H3 = [c3a.R.hist; c3b.R.hist]; H10 = [c10a.R.hist; c10b.R.hist]; Hb = b1.R.hist; Hh = [hb1.R.hist; hb2.R.hist];
s5 = load(fullfile(RES, 'fig4_convergence.mat')); cv = s5.res; Ha = squeeze(cv.hist(find(cv.Nlist==8), find(cv.Plist==20), :, :));
R = { 'Algorithm 1（两阶段，论文现状）', mean(Ha,1), NaN, NaN, stopf(Ha);
      'MM only，回溯步长', mean(Hb,1), mean(b1.R.mmIt), mean(b1.R.time), stopf(Hb);
      'MM only，δ = L<sub>sup</sub>（数值 Hessian 上确界）', mean(Hh,1), mean([hb1.R.mmIt; hb2.R.mmIt]), mean([hb1.R.time; hb2.R.time]), stopf(Hh);
      'MM only，δ = 3L<sub>sup</sub>', mean(H3,1), mean([c3a.R.mmIt; c3b.R.mmIt]), mean([c3a.R.time; c3b.R.time]), stopf(H3);
      'MM only，δ = 10L<sub>sup</sub>', mean(H10,1), mean([c10a.R.mmIt; c10b.R.mmIt]), mean([c10a.R.time; c10b.R.time]), stopf(H10) };
h = '<div class="tw"><table><tr><th>位置更新方式</th><th class="n">第 1 次</th><th class="n">第 5 次</th><th class="n">第 10 次</th><th class="n">第 20 次</th><th class="n">第 50 次</th><th class="n">按 ε = 10⁻⁴ 停止的平均迭代数</th><th class="n">MM 迭代总数（50 次 AO）</th><th class="n">每个 AoD 耗时（s）</th></tr>';
for k = 1:size(R,1)
  y = R{k,2}; if k == 1, tr = '<tr class="hl">'; else, tr = '<tr>'; end
  if isnan(R{k,3}), mmS = '—'; tS = '—'; else, mmS = sprintf('%.0f', R{k,3}); tS = sprintf('%.2f', R{k,4}); end
  h = [h tr '<td>' R{k,1} '</td>' sprintf('<td class="n">%.2f</td>', y(it)) sprintf('<td class="n">%.1f</td>', R{k,5}) '<td class="n">' mmS '</td><td class="n">' tS '</td></tr>'];
end
h = [h '</table></div><p class="small">N = 8，20 dB，100 个 AoD，均从居中 2×4 UPA 出发；表中为 (P3) 目标值的平均（bps/Hz）。“第 k 次”为 AO 迭代序号。耗时为 Octave 单线程，含数值预言机。</p>'];
w('tbl_cons.html', h);
%% T3 kappa_e mechanism
s = load(fullfile(OUT, 'ana_kd.mat')); K = s.K; F = s.D.FPA_ean; Pm = s.D.MA_ean;
h = '<div class="tw"><table><tr><th rowspan="2">κ<sub>e</sub>（dB）</th><th colspan="6">FPA</th><th colspan="3">Proposed</th></tr><tr><th class="n">ESSR</th><th class="n">LU 1 保密速率</th><th class="n">LU 2+3 保密速率</th><th class="n">LU 1 窃听速率</th><th class="n">LU 2+3 窃听速率</th><th class="n">LU 1 功率占比</th><th class="n">ESSR</th><th class="n">LU 1 保密速率</th><th class="n">LU 2+3 保密速率</th></tr>';
for i = 1:numel(K)
  h = [h sprintf('<tr><td class="n">%d</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.3f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td></tr>', K(i), F(i,1), F(i,2), F(i,3), F(i,4), F(i,5), F(i,8), Pm(i,1), Pm(i,2), Pm(i,3))];
end
h = [h sprintf('</table></div><p class="small">100 个 AoD 的平均（bps/Hz），κ<sub>m</sub> = 10 dB，20 dB。闭式量（与 κ<sub>e</sub> 无关，取平均）：FPA 的 c<sub>1</sub> = %.2f、(c<sub>2</sub>+c<sub>3</sub>)/2 = %.2f、d = %.2f；所提方案的 c<sub>1</sub> = %.2f、(c<sub>2</sub>+c<sub>3</sub>)/2 = %.2f、d = %.2f。ESSR 与 <code>fig8_rician_b.mat</code> 逐点一致。</p>', F(1,12), F(1,13), F(1,14), Pm(5,12), Pm(5,13), Pm(5,14))];
w('tbl_kd.html', h);
%% T4 accuracy, generic configuration
s = load(fullfile(OUT, 'acc_K_P10.mat')); A10 = s.A; s = load(fullfile(OUT, 'acc_K.mat')); A20 = s.A; s = load(fullfile(OUT, 'acc_K_P30.mat')); A30 = s.A;
s = load(fullfile(RES, 'fig3_accuracy.mat')); a4 = s.res;
h = '<div class="tw"><table><tr><th rowspan="2">κ（dB）</th><th colspan="3">随机位置：Eve 低估量（MC − 近似）</th><th rowspan="2" class="n">随机位置 20 dB：LU 低估量</th><th rowspan="2" class="n">UPA 20 dB：Eve 低估量</th><th rowspan="2" class="n">所提方案 20 dB：Eve 低估量（现 Fig. 4）</th></tr><tr><th class="n">10 dB</th><th class="n">20 dB</th><th class="n">30 dB</th></tr>';
for i = 1:6
  h = [h sprintf('<tr><td class="n">%d</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td></tr>', A20.vals(i), A10.rand(i,3)-A10.rand(i,4), A20.rand(i,3)-A20.rand(i,4), A30.rand(i,3)-A30.rand(i,4), A20.rand(i,1)-A20.rand(i,2), A20.upa(i,3)-A20.upa(i,4), a4.vsK(i,3)-a4.vsK(i,4))];
end
h = [h sprintf('</table></div><p class="small">通用配置：随机可行位置（与随机初始化同一生成器）、等功率、AN 功率占比 0.2、定向 AN；100 个 AoD × 10³ 次信道实现。20 dB、κ = 10 dB 时 Eve 的和速率：随机位置 %.2f，UPA %.2f，所提方案 %.2f（bps/Hz）。</p>', A20.rand(4,3), A20.upa(4,3), a4.vsK(4,3))];
w('tbl_acc.html', h);
disp('tables written');

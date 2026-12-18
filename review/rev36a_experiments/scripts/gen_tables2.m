RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; OUT = '/tmp/claude-0/s/991760004660/scratchpad/rev36a/out';
w = @(fn, s) fdisp(fopen(fullfile(OUT, fn), 'w'), s);
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res;
%% ---- e2 ----
C = { 'N = 8，0 dB',  {'e2_N8_P00_10_a.mat','e2_N8_P00_10_b.mat'}, 0;
      'N = 8，5 dB',  {'e2_N8_P05_10_a.mat','e2_N8_P05_10_b.mat'}, 5;
      'N = 8，10 dB', {'e2_N8_P10.mat'}, 10;
      'N = 8，20 dB', {'e2_N8_P20_a.mat','e2_N8_P20_b.mat'}, 20;
      'N = 8，30 dB', {'e2_N8_P30.mat'}, 30;
      'N = 16，20 dB', {'e2_N16_P20_a.mat','e2_N16_P20_b.mat'}, -1 };
h = '<div class="tw"><table><tr><th>场景</th><th class="n">单次 UPA</th><th class="n">单次随机（平均）</th><th class="n">3 选 1（论文）</th><th class="n">多选 1</th><th class="n">损失均值</th><th class="n">损失 p90</th><th class="n">损失最大</th><th class="n">UPA 最优的 drop 数</th><th class="n">AO 迭代 UPA / 随机</th></tr>';
for k = 1:size(C,1)
  F = []; Es = []; its = [];
  for f = C{k,2}, s = load(fullfile(OUT, f{1})); F = [F; s.R.F]; Es = [Es; s.R.essr]; its = [its; s.R.its]; end
  n = size(F,2); D = size(F,1);
  [~, w3] = max(F(:,1:3), [], 2); b3 = sub2ind(size(F), (1:D)', w3);
  [~, wA] = max(F, [], 2); bA = sub2ind(size(F), (1:D)', wA);
  L = Es(b3) - Es(:,1);
  if n > 3, mstr = sprintf('%.2f（%d 选 1）', mean(Es(bA)), n); else, mstr = '—'; end
  h = [h sprintf('<tr><td>%s</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n"><b>%.2f</b></td><td class="n">%s</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%.2f</td><td class="n">%d/100</td><td class="n">%.1f / %.1f</td></tr>', ...
        C{k,1}, mean(Es(:,1)), mean(mean(Es(:,2:end))), mean(Es(b3)), mstr, mean(L), prctile(L,90), max(L), sum(w3==1), mean(its(:,1)), mean(mean(its(:,2:end))))];
  if C{k,3} >= 0
    iP = find(f5.values == C{k,3}); printf('%s: best3 vs fig5_snr max diff %.1e | best-of-n gain over best3 %.3f\n', C{k,1}, max(abs(Es(b3) - squeeze(f5.essrDrops(iP,1,:)))), mean(Es(bA)) - mean(Es(b3)));
  else
    printf('%s: best-of-n gain over best3 %.3f\n', C{k,1}, mean(Es(bA)) - mean(Es(b3)));
  end
end
h = [h '</table></div><p class="small">ESSR 为 100 个 AoD 的 Monte Carlo 平均（bps/Hz）。“损失”= 3 选 1 − 单次 UPA（逐 drop 配对）。0、5、20 dB 为 10 个初始化（前 3 个即论文的 3 个），N = 16 为 5 个。</p>'];
w('tbl_e2.html', h);
%% ---- e3 ----
s = load(fullfile(RES, 'fig3_accuracy.mat')); a4 = s.res;
vP = nan(7,6); vK = nan(6,6);
for i = 1:7, s = load(fullfile(OUT, sprintf('e3_P%d.mat', a4.Pvec(i)))); vP(i,:) = s.row; end
for i = 1:6, s = load(fullfile(OUT, sprintf('e3_K%d.mat', a4.Kvec(i)))); vK(i,:) = s.row; end
printf('approx identical? max |diff| P %.1e K %.1e\n', max(max(abs(vP(:,[2 4 6]) - a4.vsP(:,[2 4 6])))), max(max(abs(vK(:,[2 4 6]) - a4.vsK(:,[2 4 6])))));
h = '<div class="tw"><table><tr><th>点</th><th class="n">LU 和速率 10⁴</th><th class="n">10³</th><th class="n">Eve 和速率 10⁴</th><th class="n">10³</th><th class="n">ESSR 10⁴</th><th class="n">10³</th><th class="n">最大 |差|</th></tr>';
lab = [arrayfun(@(x) sprintf('SNR %d dB', x), a4.Pvec, 'UniformOutput', false), arrayfun(@(x) sprintf('κ = %d dB', x), a4.Kvec, 'UniformOutput', false)];
A4 = [a4.vsP; a4.vsK]; A3 = [vP; vK]; mx = 0;
for i = 1:13
  d = max(abs(A3(i,[1 3 5]) - A4(i,[1 3 5]))); mx = max(mx, d);
  h = [h sprintf('<tr><td>%s</td><td class="n">%.3f</td><td class="n">%.3f</td><td class="n">%.3f</td><td class="n">%.3f</td><td class="n">%.3f</td><td class="n">%.3f</td><td class="n">%.3f</td></tr>', lab{i}, A4(i,1), A3(i,1), A4(i,3), A3(i,3), A4(i,5), A3(i,5), d)];
end
h = [h '</table></div>'];
g4 = [a4.vsK(1,3)-a4.vsK(1,4), a4.vsK(2,3)-a4.vsK(2,4)]; g3 = [vK(1,3)-vK(1,4), vK(2,3)-vK(2,4)];
e4 = max(abs(a4.vsP(:,3)-a4.vsP(:,4))); e3 = max(abs(vP(:,3)-vP(:,4)));
h = [h '<div class="tw"><table><tr><th>正文引用的数字</th><th class="n">10⁴（现文）</th><th class="n">10³</th></tr>'];
h = [h sprintf('<tr><td>κ = −5 dB 时 (Re) 低估 Eve 和速率</td><td class="n">%.3f</td><td class="n">%.3f</td></tr>', g4(1), g3(1))];
h = [h sprintf('<tr><td>κ = 0 dB 时 (Re) 低估 Eve 和速率</td><td class="n">%.3f</td><td class="n">%.3f</td></tr>', g4(2), g3(2))];
h = [h sprintf('<tr><td>默认参数下近似 ESSR（与样本数无关）</td><td class="n">%.2f</td><td class="n">%.2f</td></tr>', a4.vsP(5,6), vP(5,6))];
h = [h sprintf('<tr><td>默认参数下 Monte Carlo ESSR</td><td class="n">%.2f</td><td class="n">%.2f</td></tr>', a4.vsP(5,5), vP(5,5))];
h = [h sprintf('<tr><td>Fig. 4(a) 中 Eve 近似误差的最大值</td><td class="n">%.3f</td><td class="n">%.3f</td></tr>', e4, e3)];
h = [h '</table></div>'];
w('tbl_e3.html', h);
printf('E3 max |diff| over all points %.4f; gaps 1e4 %.3f/%.3f, 1e3 %.3f/%.3f; ESSR MC 1e4 %.3f 1e3 %.3f; Eve max err 1e4 %.3f 1e3 %.3f\n', mx, g4, g3, a4.vsP(5,5), vP(5,5), e4, e3);

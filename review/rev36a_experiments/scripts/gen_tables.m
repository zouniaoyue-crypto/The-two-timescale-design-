RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; OUT = '/tmp/claude-0/s/991760004660/scratchpad/rev36a/out';
w = @(fn, s) fdisp(fopen(fullfile(OUT, fn), 'w'), s);
f3 = @(x) sprintf('%.2f', x);
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res; s = load(fullfile(RES, 'extra_no_an.mat')); na = s.res;
s = load(fullfile(OUT, 'e1_table.mat')); E = s.E; A = s.A;
%% ---- e1 ----
RW = { 'Proposed', f5.essr(:,1), f5.anfrac(:,1), ''; 'MA with isotropic AN', f5.essr(:,2), f5.anfrac(:,2), '';
         'APS（新，定向 AN）', E(:,2), A(:,2), 'new'; 'Rate-oriented MA', f5.essr(:,3), f5.anfrac(:,3), '';
         'AS（新，定向 AN）', E(:,3), A(:,3), 'new'; 'FPA', f5.essr(:,4), f5.anfrac(:,4), '';
         'MA without AN（新，参照）', na.essr(:,1), nan(7,1), 'new';
         '等孔径稀疏 FPA（候选）', E(:,4), A(:,4), 'cand'; '随机位置 MA（候选）', E(:,5), A(:,5), 'cand';
         'Rate-oriented MA，无 AN（对照）', E(:,6), nan(7,1), 'cand'; 'FPA without AN（对照）', na.essr(:,2), nan(7,1), 'cand' };
h = '<div class="tw"><table><tr><th>方案</th><th class="n">0 dB</th><th class="n">5</th><th class="n">10</th><th class="n">15</th><th class="n">20</th><th class="n">25</th><th class="n">30</th><th class="n">20 dB 与所提方案之差</th><th class="n">AN 占比（20 dB）</th></tr>';
for k = 1:size(RW,1)
  y = RW{k,2}; a = RW{k,3};
  if strcmp(RW{k,4}, 'new'), tr = '<tr class="hl">'; elseif strcmp(RW{k,4}, 'cand'), tr = '<tr style="color:var(--muted)">'; else, tr = '<tr>'; end
  if k == 1, dstr = '—'; else, dstr = sprintf('%+.2f', y(5) - f5.essr(5,1)); end
  if isnan(a(5)), astr = '—'; else, astr = sprintf('%.2f', a(5)); end
  h = [h tr '<td>' RW{k,1} '</td>' sprintf('<td class="n">%.2f</td>', y) '<td class="n">' dstr '</td><td class="n">' astr '</td></tr>'];
end
h = [h '</table></div>'];
w('tbl_e1.html', h);
%% ---- aps ----
s = load(fullfile(RES, 'fig7_region.mat')); fr = s.res; s = load(fullfile(RES, 'extra_num_antennas.mat')); fn = s.res;
s = load(fullfile(OUT, 'e1_P20.mat')); r20 = s.res;
h = '<div class="tw"><table><tr><th>N（A = 4λ）</th>'; hb = ''; hc = ''; hd = '';
for N = [4 6 8 10 12 14 16]
  i = find(fn.values == N); pd = squeeze(fn.essrDrops(i,1,:));
  if N == 8, ad = squeeze(r20.essrDrops(1,2,:)); else, s = load(fullfile(OUT, sprintf('e5_N%d.mat', N*10))); ad = squeeze(s.res.essrDrops(1,2,:)); end
  h = [h sprintf('<th class="n">%d</th>', N)]; hb = [hb sprintf('<td class="n">%.2f</td>', mean(pd) - mean(ad))]; hc = [hc sprintf('<td class="n">%d</td>', sum(pd > ad))];
end
h = [h '</tr><tr><td>所提方案 − APS（bps/Hz）</td>' hb '</tr><tr><td>所提方案更高的 drop 数</td>' hc '</tr></table></div>'];
h = [h '<div class="tw"><table><tr><th>A/λ（N = 8）</th>']; hb = ''; hc = '';
for Av = [1.5 2 3 4 5 6]
  i = find(abs(fr.values - Av) < 1e-9); pd = squeeze(fr.essrDrops(i,1,:));
  if Av == 4, ad = squeeze(r20.essrDrops(1,2,:)); else, s = load(fullfile(OUT, sprintf('e5_A%g.mat', Av*10))); ad = squeeze(s.res.essrDrops(1,2,:)); end
  h = [h sprintf('<th class="n">%g</th>', Av)]; hb = [hb sprintf('<td class="n">%.2f</td>', mean(pd) - mean(ad))]; hc = [hc sprintf('<td class="n">%d</td>', sum(pd > ad))];
end
h = [h '</tr><tr><td>所提方案 − APS（bps/Hz）</td>' hb '</tr><tr><td>所提方案更高的 drop 数</td>' hc '</tr></table></div>'];
w('tbl_aps.html', h);
%% ---- e4 ----
s = load(fullfile(RES, 'fig4a_mm_only.mat')); mmo = s.res; s = load(fullfile(RES, 'fig4_convergence.mat')); cv = s.res;
h = '<div class="tw"><table><tr><th>N</th><th>方法</th><th class="n">第 1 次</th><th class="n">第 5 次</th><th class="n">第 10 次</th><th class="n">第 20 次</th><th class="n">第 50 次</th><th class="n">MM 迭代总数</th><th class="n">每个 AoD 耗时（s）</th></tr>';
it = [2 6 11 21 51];
for N = [8 12]
  ha = squeeze(mean(cv.hist(find(cv.Nlist == N), find(cv.Plist == 20), :, :), 3));
  s = load(fullfile(OUT, sprintf('e4_N%d_bt.mat', N))); B = s.R;
  a = load(fullfile(OUT, sprintf('e4_N%d_hess_a.mat', N))); b = load(fullfile(OUT, sprintf('e4_N%d_hess_b.mat', N)));
  Hh = [a.R.hist; b.R.hist]; mm = [a.R.mmIt; b.R.mmIt]; tm = [a.R.time; b.R.time]; to = [a.R.tOr; b.R.tOr];
  hb = mean(B.hist, 1); hh = mean(Hh, 1);
  h = [h sprintf('<tr><td rowspan="3">%d</td><td>Algorithm 1</td>', N) sprintf('<td class="n">%.2f</td>', ha(it)) '<td class="n">—</td><td class="n">—</td></tr>'];
  h = [h '<tr class="hl"><td>MM only（回溯，论文现状）</td>' sprintf('<td class="n">%.2f</td>', hb(it)) sprintf('<td class="n">%.0f</td><td class="n">%.2f</td></tr>', mean(B.mmIt), mean(B.time))];
  h = [h '<tr><td>MM only（Hessian 上界）</td>' sprintf('<td class="n">%.2f</td>', hh(it)) sprintf('<td class="n">%.0f</td><td class="n">%.2f（预言机 %.2f）</td></tr>', mean(mm), mean(tm), mean(to))];
end
h = [h '</table></div><p class="small">表中为 (P3) 目标值的 100 个 AoD 平均（bps/Hz），20 dB；MM 迭代总数与耗时均为 50 次 AO 迭代的累计（Octave，单线程）。回溯版轨迹与 <code>fig4a_mm_only.mat</code> 逐点一致。</p>'];
w('tbl_e4.html', h);
disp('tables e1, aps, e4 written');

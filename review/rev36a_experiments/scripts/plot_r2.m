% rev36a: MM only with backtracking vs a fixed Hessian bound (Algorithm 1 for reference)
RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; OUT = '/tmp/claude-0/s/991760004660/scratchpad/rev36a/out';
s = load(fullfile(RES, 'fig4a_mm_only.mat')); mmo = s.res;
s = load(fullfile(RES, 'fig4_convergence.mat')); cv = s.res;
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
col = {hex('2151A3'), hex('ED1C24')};  Ns = [8 12];  it = 0:50;  mk = 1:5:51;
figure('visible', 'off', 'units', 'inches', 'position', [0 0 3.5 2.75], 'paperunits', 'inches', 'paperposition', [0 0 3.5 2.75], 'papersize', [3.5 2.75], 'color', 'w');
ax = axes('position', [0.135 0.155 0.835 0.815]); hold on; box on; grid on;
h = []; lab = {};
for k = 1:2
  N = Ns(k);
  ha = squeeze(mean(cv.hist(find(cv.Nlist == N), find(cv.Plist == 20), :, :), 3));
  hb = squeeze(mean(mmo.histMM(find(mmo.Nlist == N), :, :), 2));
  a = load(fullfile(OUT, sprintf('e4_N%d_hess_a.mat', N))); b = load(fullfile(OUT, sprintf('e4_N%d_hess_b.mat', N)));
  hh = mean([a.R.hist; b.R.hist], 1);
  h(end+1) = plot(it, ha, '-', 'color', col{k}, 'linewidth', 1.2); plot(it(mk), ha(mk), '^', 'color', col{k}, 'markersize', 4.5, 'markerfacecolor', 'w');
  h(end+1) = plot(it, hb, '--', 'color', col{k}, 'linewidth', 1.0); plot(it(mk), hb(mk), 'v', 'color', col{k}, 'markersize', 4.5, 'markerfacecolor', 'w');
  h(end+1) = plot(it, hh, ':', 'color', col{k}, 'linewidth', 1.2); plot(it(mk), hh(mk), 'd', 'color', col{k}, 'markersize', 4.5, 'markerfacecolor', 'w');
  lab = [lab, {sprintf('Algorithm 1, N = %d', N), sprintf('MM only (backtracking), N = %d', N), sprintf('MM only (Hessian bound), N = %d', N)}];
end
% legend samples with markers
for k = 1:numel(h), set(h(k), 'marker', 'none'); end
hl = zeros(1, 6); sty = {'-','--',':'}; mks = {'^','v','d'}; n = 0;
for k = 1:2, for j = 1:3, n = n + 1; hl(n) = plot(nan, nan, 'linestyle', sty{j}, 'marker', mks{j}, 'color', col{k}, 'linewidth', 1.0, 'markersize', 4.5, 'markerfacecolor', 'w'); end, end
xlim([0 50]); ylim([12 24]);
set(ax, 'xtick', 0:10:50, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('Number of iterations', 'fontname', 'Times', 'fontsize', 9); ylabel('Objective value of (P3) (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
lg = legend(hl, lab, 'location', 'southeast'); set(lg, 'fontname', 'Times', 'fontsize', 6.5);
print(fullfile(OUT, 'r2_mm_only.png'), '-dpng', '-r300');
disp('r2 done');

% rev36b: Fig. 5(c) (ESSR vs AN power fraction) with four ways of explaining the q* stars
s = load('/home/user/The-two-timescale-design-/manuscript/code_matlab/results/fig6_an_fraction.mat'); r = s.res;
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
col = {hex('ED1C24'), hex('B94D9D'), hex('2151A3'), hex('231F20')};
ls = {'-', '-.', '--', ':'}; mk = {'^', 's', 'v', 'o'}; lw = [1.3 1 1 1];
nm = {'Proposed', 'MA with isotropic AN', 'Rate-oriented MA', 'FPA'};
onG = abs(r.fr/0.1 - round(r.fr/0.1)) < 1e-9;
variants = {'V0', 'V1', 'V2', 'V3'};
for v = 1:4
  figure('visible', 'off', 'units', 'inches', 'position', [0 0 3.5 2.75], 'paperunits', 'inches', 'paperposition', [0 0 3.5 2.75], 'papersize', [3.5 2.75], 'color', 'w');
  ax = axes('position', [0.13 0.16 0.84 0.8]); hold on; box on; grid on;
  h = zeros(1,4);
  for k = 4:-1:1
    plot(r.fr, r.essr(:,k), 'color', col{k}, 'linestyle', ls{k}, 'linewidth', lw(k));
    msz = 5; if k == 2, msz = 4.5; end
    plot(r.fr(onG), r.essr(onG,k), 'linestyle', 'none', 'marker', mk{k}, 'color', col{k}, 'markersize', msz, 'markerfacecolor', 'w');
    h(k) = plot(nan, nan, 'color', col{k}, 'linestyle', ls{k}, 'marker', mk{k}, 'linewidth', lw(k), 'markersize', msz, 'markerfacecolor', 'w');
  end
  ks = 1:4; if v == 4, ks = 1; end
  for k = ks
    plot(r.opt(1,k), r.opt(2,k), 'linestyle', 'none', 'marker', 'p', 'markersize', 10, 'markerfacecolor', col{k}, 'markeredgecolor', 'w', 'linewidth', 0.5);
  end
  hl = h; lab = nm;
  switch v
    case 1   % current: black star with white edge
      hl(end+1) = plot(nan, nan, 'linestyle', 'none', 'marker', 'p', 'markersize', 10, 'markerfacecolor', 'k', 'markeredgecolor', 'w'); lab{end+1} = 'Optimized q*';
    case 2   % neutral hollow star
      hl(end+1) = plot(nan, nan, 'linestyle', 'none', 'marker', 'p', 'markersize', 9, 'markerfacecolor', 'w', 'markeredgecolor', [0.35 0.35 0.35], 'linewidth', 0.8); lab{end+1} = 'Optimized q* (each scheme)';
    case 3   % no legend entry, explained in the caption
    case 4   % only the proposed design marked
      hl(end+1) = plot(nan, nan, 'linestyle', 'none', 'marker', 'p', 'markersize', 10, 'markerfacecolor', col{1}, 'markeredgecolor', 'w'); lab{end+1} = 'Optimized q* (proposed)';
  end
  xlim([0 0.8]); ylim([4 24]); set(ax, 'xtick', 0:0.1:0.8, 'ytick', 4:4:24, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
  xlabel('AN power fraction q/P_{tot}', 'fontname', 'Times', 'fontsize', 9); ylabel('ESSR (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
  lg = legend(hl, lab, 'location', 'southeast'); set(lg, 'fontname', 'Times', 'fontsize', 6.5);
  print(sprintf('out/star_%s.png', variants{v}), '-dpng', '-r300');
end
disp('star variants done');

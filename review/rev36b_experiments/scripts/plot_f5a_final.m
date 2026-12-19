% rev36b: Fig. 5(a) drawn at its final printed size in the figure* (0.32 textwidth = 2.29 in), at 2x scale
RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; A1 = '/home/user/The-two-timescale-design-/review/rev36a_experiments/results'; sc = 2;
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res; P = f5.values;
AS = nan(7,1); RAP = nan(7,1);
for i = 1:7
  s = load(fullfile(A1, sprintf('e1_P%02d.mat', P(i)))); AS(i) = s.res.essr(3);
  s = load(sprintf('out/rap_P%02d.mat', P(i))); RAP(i) = mean(s.R.essr(:,1));
end
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
C = { f5.essr(:,1), 'Proposed',             hex('ED1C24'), '-',  '^', 1.2;
      f5.essr(:,2), 'MA with isotropic AN', hex('B94D9D'), '-.', 's', 0.9;
      f5.essr(:,3), 'Rate-oriented MA',     hex('2151A3'), '--', 'v', 0.9;
      RAP,          'RAP',                  hex('2A9D8F'), '-.', 'd', 0.9;
      AS,           'AS',                   hex('C7852B'), '--', '>', 0.9;
      f5.essr(:,4), 'FPA',                  hex('231F20'), ':',  'o', 0.9 };
W = 2.29*sc; H = 1.9*sc;
figure('visible', 'off', 'units', 'inches', 'position', [0 0 W H], 'paperunits', 'inches', 'paperposition', [0 0 W H], 'papersize', [W H], 'color', 'w');
ax = axes('position', [0.15 0.18 0.82 0.79]); hold on; box on; grid on;
h = zeros(1, size(C,1));
for k = size(C,1):-1:1
  ms = 4*sc; if C{k,5} == 's', ms = 3.5*sc; end
  h(k) = plot(P, C{k,1}, 'color', C{k,3}, 'linestyle', C{k,4}, 'marker', C{k,5}, 'linewidth', C{k,6}*sc, 'markersize', ms, 'markerfacecolor', 'w');
end
xlim([0 30]); ylim([0 35]); set(ax, 'xtick', 0:10:30, 'ytick', 0:5:35, 'fontname', 'Times', 'fontsize', 8*sc, 'linewidth', 0.5*sc, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('P_{tot}/\sigma^2 (dB)', 'fontname', 'Times', 'fontsize', 8*sc); ylabel('ESSR (bps/Hz)', 'fontname', 'Times', 'fontsize', 8*sc);
lg = legend(h, C(:,2), 'location', 'northwest'); set(lg, 'fontname', 'Times', 'fontsize', 6.5*sc);
print('out/f5a_final.png', '-dpng', '-r150'); disp('final-size preview done');

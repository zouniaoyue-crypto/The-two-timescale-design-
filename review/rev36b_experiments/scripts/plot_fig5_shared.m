% rev36b: three-panel Fig. 5 (figure*, 7.16 in) drawn at final size (2x scale) with one shared legend row
RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; A1 = '/home/user/The-two-timescale-design-/review/rev36a_experiments/results'; sc = 2;
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res; P = f5.values;
s = load(fullfile(RES, 'fig6_an_fraction.mat')); r6 = s.res;
AS = nan(7,1); ASa = nan(7,1); RAP = nan(7,1); RAPa = nan(7,1);
for i = 1:7
  s = load(fullfile(A1, sprintf('e1_P%02d.mat', P(i)))); AS(i) = s.res.essr(3); ASa(i) = s.res.anfrac(3);
  s = load(sprintf('out/rap_P%02d.mat', P(i))); RAP(i) = mean(s.R.essr(:,1)); RAPa(i) = mean(s.R.anfrac(:,1));
end
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
C = { f5.essr(:,1), f5.anfrac(:,1), 'Proposed',             hex('ED1C24'), '-',  '^', 1.2;
      f5.essr(:,2), f5.anfrac(:,2), 'MA with isotropic AN', hex('B94D9D'), '-.', 's', 0.9;
      f5.essr(:,3), f5.anfrac(:,3), 'Rate-oriented MA',     hex('2151A3'), '--', 'v', 0.9;
      RAP,          RAPa,           'RAP',                  hex('2A9D8F'), '-.', 'd', 0.9;
      AS,           ASa,            'AS',                   hex('C7852B'), '--', '>', 0.9;
      f5.essr(:,4), f5.anfrac(:,4), 'FPA',                  hex('231F20'), ':',  'o', 0.9 };
W = 7.16*sc; H = 2.25*sc;
figure('visible', 'off', 'units', 'inches', 'position', [0 0 W H], 'paperunits', 'inches', 'paperposition', [0 0 W H], 'papersize', [W H], 'color', 'w');
pos = {[0.055 0.17 0.26 0.68], [0.385 0.17 0.26 0.68], [0.715 0.17 0.265 0.68]};
fs = 8*sc;
% (a)
ax = axes('position', pos{1}); hold on; box on; grid on;
for k = size(C,1):-1:1, ms = 4*sc; if C{k,6} == 's', ms = 3.5*sc; end
  plot(P, C{k,1}, 'color', C{k,4}, 'linestyle', C{k,5}, 'marker', C{k,6}, 'linewidth', C{k,7}*sc, 'markersize', ms, 'markerfacecolor', 'w'); end
xlim([0 30]); ylim([0 35]); set(ax, 'xtick', 0:5:30, 'ytick', 0:5:35, 'fontname', 'Times', 'fontsize', fs, 'linewidth', 0.5*sc, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('P_{tot}/\sigma^2 (dB)', 'fontname', 'Times', 'fontsize', fs); ylabel('ESSR (bps/Hz)', 'fontname', 'Times', 'fontsize', fs);
% (b)
ax = axes('position', pos{2}); hold on; box on; grid on;
for k = size(C,1):-1:1, ms = 4*sc; if C{k,6} == 's', ms = 3.5*sc; end
  plot(P, C{k,2}, 'color', C{k,4}, 'linestyle', C{k,5}, 'marker', C{k,6}, 'linewidth', C{k,7}*sc, 'markersize', ms, 'markerfacecolor', 'w'); end
xlim([0 30]); ylim([0 0.4]); set(ax, 'xtick', 0:5:30, 'ytick', 0:0.1:0.4, 'fontname', 'Times', 'fontsize', fs, 'linewidth', 0.5*sc, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('P_{tot}/\sigma^2 (dB)', 'fontname', 'Times', 'fontsize', fs); ylabel('AN power fraction q/P_{tot}', 'fontname', 'Times', 'fontsize', fs);
% (c): the four schemes of fig6_an_fraction.mat with colored stars
ax = axes('position', pos{3}); hold on; box on; grid on;
onG = abs(r6.fr/0.1 - round(r6.fr/0.1)) < 1e-9; map = [1 2 3 6];
for j = 4:-1:1, k = map(j); ms = 4*sc; if C{k,6} == 's', ms = 3.5*sc; end
  plot(r6.fr, r6.essr(:,j), 'color', C{k,4}, 'linestyle', C{k,5}, 'linewidth', C{k,7}*sc);
  plot(r6.fr(onG), r6.essr(onG,j), 'linestyle', 'none', 'marker', C{k,6}, 'color', C{k,4}, 'markersize', ms, 'markerfacecolor', 'w'); end
for j = 1:4, k = map(j); plot(r6.opt(1,j), r6.opt(2,j), 'linestyle', 'none', 'marker', 'p', 'markersize', 8*sc, 'markerfacecolor', C{k,4}, 'markeredgecolor', 'w', 'linewidth', 0.5*sc); end
xlim([0 0.8]); ylim([4 24]); set(ax, 'xtick', 0:0.2:0.8, 'ytick', 4:4:24, 'fontname', 'Times', 'fontsize', fs, 'linewidth', 0.5*sc, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('AN power fraction q/P_{tot}', 'fontname', 'Times', 'fontsize', fs); ylabel('ESSR (bps/Hz)', 'fontname', 'Times', 'fontsize', fs);
% shared legend row
axl = axes('position', [0.05 0.9 0.93 0.08], 'visible', 'off'); hold on;
h = zeros(1, size(C,1));
for k = 1:size(C,1), ms = 4*sc; if C{k,6} == 's', ms = 3.5*sc; end
  h(k) = plot(axl, nan, nan, 'color', C{k,4}, 'linestyle', C{k,5}, 'marker', C{k,6}, 'linewidth', C{k,7}*sc, 'markersize', ms, 'markerfacecolor', 'w'); end
lg = legend(axl, h, C(:,3), 'orientation', 'horizontal', 'location', 'north'); set(lg, 'fontname', 'Times', 'fontsize', fs, 'box', 'on');
print('out/fig5_shared.png', '-dpng', '-r110'); disp('shared-legend Fig. 5 done');

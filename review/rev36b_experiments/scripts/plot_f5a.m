% rev36b: Fig. 5(a) axis-range variants (full range, 10-20 dB zoom, full range with inset)
RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; A1 = '/home/user/The-two-timescale-design-/review/rev36a_experiments/results';
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res; P = f5.values;
AS = nan(7,1); RAP = nan(7,1);
for i = 1:7
  s = load(fullfile(A1, sprintf('e1_P%02d.mat', P(i)))); AS(i) = s.res.essr(3);
  s = load(sprintf('out/rap_P%02d.mat', P(i))); RAP(i) = mean(s.R.essr(:,1));
end
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
C = { f5.essr(:,1), 'Proposed',             hex('ED1C24'), '-',  '^', 1.3;
      f5.essr(:,2), 'MA with isotropic AN', hex('B94D9D'), '-.', 's', 1.0;
      f5.essr(:,3), 'Rate-oriented MA',     hex('2151A3'), '--', 'v', 1.0;
      RAP,          'RAP',                  hex('2A9D8F'), '-.', 'd', 1.0;
      AS,           'AS',                   hex('C7852B'), '--', '>', 1.0;
      f5.essr(:,4), 'FPA',                  hex('231F20'), ':',  'o', 1.0 };
modes = {'full', 'zoom', 'inset'};
for m = 1:3
  figure('visible', 'off', 'units', 'inches', 'position', [0 0 3.5 2.75], 'paperunits', 'inches', 'paperposition', [0 0 3.5 2.75], 'papersize', [3.5 2.75], 'color', 'w');
  ax = axes('position', [0.13 0.155 0.84 0.81]); hold on; box on; grid on;
  h = zeros(1, size(C,1));
  for k = size(C,1):-1:1
    ms = 5; if C{k,5} == 's', ms = 4.5; end
    h(k) = plot(P, C{k,1}, 'color', C{k,3}, 'linestyle', C{k,4}, 'marker', C{k,5}, 'linewidth', C{k,6}, 'markersize', ms, 'markerfacecolor', 'w');
  end
  switch modes{m}
    case {'full', 'inset'}, xlim([0 30]); ylim([0 35]); set(ax, 'xtick', 0:5:30, 'ytick', 0:5:35);
    case 'zoom', xlim([10 20]); ylim([8 24]); set(ax, 'xtick', 10:2.5:20, 'ytick', 8:2:24);
  end
  set(ax, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
  xlabel('P_{tot}/\sigma^2 (dB)', 'fontname', 'Times', 'fontsize', 9); ylabel('ESSR (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
  lg = legend(h, C(:,2), 'location', 'northwest'); set(lg, 'fontname', 'Times', 'fontsize', 6.5);
  if strcmp(modes{m}, 'inset')
    plot([17.5 22.5 22.5 17.5 17.5], [16.5 16.5 23 23 16.5], 'k-', 'linewidth', 0.5);
    ai = axes('position', [0.62 0.2 0.33 0.33]); hold on; box on;
    for k = size(C,1):-1:1
      ms = 4; if C{k,5} == 's', ms = 3.5; end
      plot(P, C{k,1}, 'color', C{k,3}, 'linestyle', C{k,4}, 'marker', C{k,5}, 'linewidth', C{k,6}, 'markersize', ms, 'markerfacecolor', 'w');
    end
    xlim([17.5 22.5]); ylim([16.5 23]); set(ai, 'xtick', 20, 'ytick', 17:2:23, 'fontname', 'Times', 'fontsize', 7, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'color', 'w');
  end
  print(sprintf('out/f5a_%s.png', modes{m}), '-dpng', '-r300');
end
disp('f5a variants done');

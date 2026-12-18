% rev36a: representative figure (ESSR vs SNR with the extended benchmark set)
RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; OUT = '/tmp/claude-0/s/991760004660/scratchpad/rev36a/out';
s = load(fullfile(RES, 'fig5_snr.mat')); f5 = s.res;
s = load(fullfile(RES, 'extra_no_an.mat')); na = s.res;
s = load(fullfile(OUT, 'e1_table.mat')); E = s.E;   % cols: FPA_ean APS_ean AS_ean SPA_ean MA_rand_ean MA_rate_noAN
P = 0:5:30;
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
red = hex('ED1C24'); blue = hex('2151A3'); mag = hex('B94D9D'); teal = hex('2A9D8F'); ochre = hex('C7852B'); gray = hex('231F20');
C = { f5.essr(:,1), 'Proposed',               red,   '-',  '^', 1.3;
      f5.essr(:,2), 'MA with isotropic AN',   mag,   '-.', 's', 1.0;
      E(:,2),       'APS',                    teal,  '-',  'd', 1.0;
      f5.essr(:,3), 'Rate-oriented MA',       blue,  '--', 'v', 1.0;
      E(:,3),       'AS',                     ochre, '--', '>', 1.0;
      f5.essr(:,4), 'FPA',                    gray,  ':',  'o', 1.0;
      na.essr(:,1), 'MA without AN',          red,   ':',  'x', 1.0 };
figure('visible', 'off', 'units', 'inches', 'position', [0 0 3.5 2.75], 'paperunits', 'inches', 'paperposition', [0 0 3.5 2.75], 'papersize', [3.5 2.75], 'color', 'w');
ax = axes('position', [0.135 0.155 0.835 0.815]); hold on; box on; grid on;
h = zeros(1, rows(C));
for k = 1:rows(C)
  ms = 5; if strcmp(C{k,5}, 's'), ms = 4.5; end
  h(k) = plot(P, C{k,1}, 'color', C{k,3}, 'linestyle', C{k,4}, 'marker', C{k,5}, 'linewidth', C{k,6}, 'markersize', ms, 'markerfacecolor', 'w');
end
xlim([0 30]); ylim([0 45]); set(ax, 'xtick', 0:5:30, 'ytick', 0:5:45, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('{\itP}_{tot}/\sigma^2 (dB)', 'fontname', 'Times', 'fontsize', 9); ylabel('ESSR (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
lg = legend(h, C(:,2), 'location', 'northwest'); set(lg, 'fontname', 'Times', 'fontsize', 6.5, 'box', 'on');
print(fullfile(OUT, 'r1_essr_snr.png'), '-dpng', '-r300');
disp('r1 done');

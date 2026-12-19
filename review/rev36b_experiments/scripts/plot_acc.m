% rev36b: relocated accuracy figure (generic configuration: random positions, equal LU powers, AN fraction 0.2)
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
red = hex('ED1C24'); blu = hex('2151A3');
s = load('out/acc_K_P10.mat'); A10 = s.A; s = load('out/acc_K_P30.mat'); A30 = s.A; K = A10.vals;
% ---- L1: one panel, wiretap sum rate of Eve versus kappa at 10 and 30 dB ----
figure('visible', 'off', 'units', 'inches', 'position', [0 0 3.5 2.75], 'paperunits', 'inches', 'paperposition', [0 0 3.5 2.75], 'papersize', [3.5 2.75], 'color', 'w');
ax = axes('position', [0.13 0.155 0.84 0.81]); hold on; box on; grid on;
h1 = plot(K, A30.rand(:,4), '-', 'color', red, 'linewidth', 1.2);
h2 = plot(K, A30.rand(:,3), 'v', 'color', red, 'markersize', 5, 'markerfacecolor', 'w', 'linestyle', 'none');
h3 = plot(K, A10.rand(:,4), '--', 'color', blu, 'linewidth', 1.2);
h4 = plot(K, A10.rand(:,3), 'o', 'color', blu, 'markersize', 5, 'markerfacecolor', 'w', 'linestyle', 'none');
xlim([-5 20]); ylim([1 4]); set(ax, 'xtick', -5:5:20, 'ytick', 1:0.5:4, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('Rician factor \kappa (dB)', 'fontname', 'Times', 'fontsize', 9); ylabel('Ergodic wiretap sum rate (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
lg = legend([h2 h1 h4 h3], {'30 dB: Monte Carlo', '30 dB: approximation (Re)', '10 dB: Monte Carlo', '10 dB: approximation (Re)'}, 'location', 'southeast'); set(lg, 'fontname', 'Times', 'fontsize', 7);
print('out/acc_L1.png', '-dpng', '-r300');
% ---- L2: two panels, LU sum rate and wiretap sum rate versus kappa (10 and 30 dB) ----
figure('visible', 'off', 'units', 'inches', 'position', [0 0 7.2 2.75], 'paperunits', 'inches', 'paperposition', [0 0 7.2 2.75], 'papersize', [7.2 2.75], 'color', 'w');
ax = axes('position', [0.065 0.17 0.41 0.74]); hold on; box on; grid on;
g1 = plot(K, A30.rand(:,2), '-', 'color', red, 'linewidth', 1.2); g2 = plot(K, A30.rand(:,1), 'v', 'color', red, 'markersize', 5, 'markerfacecolor', 'w', 'linestyle', 'none');
g3 = plot(K, A10.rand(:,2), '--', 'color', blu, 'linewidth', 1.2); g4 = plot(K, A10.rand(:,1), 'o', 'color', blu, 'markersize', 5, 'markerfacecolor', 'w', 'linestyle', 'none');
xlim([-5 20]); ylim([5 35]); set(ax, 'xtick', -5:5:20, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('Rician factor \kappa (dB)', 'fontname', 'Times', 'fontsize', 9); ylabel('Ergodic sum rate of the LUs (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
lg = legend([g2 g1 g4 g3], {'30 dB: Monte Carlo', '30 dB: approximation (Rm)', '10 dB: Monte Carlo', '10 dB: approximation (Rm)'}, 'location', 'east'); set(lg, 'fontname', 'Times', 'fontsize', 7);
title('(a) LUs', 'fontname', 'Times', 'fontsize', 9, 'fontweight', 'normal');
ax2 = axes('position', [0.565 0.17 0.41 0.74]); hold on; box on; grid on;
k1 = plot(K, A30.rand(:,4), '-', 'color', red, 'linewidth', 1.2); k2 = plot(K, A30.rand(:,3), 'v', 'color', red, 'markersize', 5, 'markerfacecolor', 'w', 'linestyle', 'none');
k3 = plot(K, A10.rand(:,4), '--', 'color', blu, 'linewidth', 1.2); k4 = plot(K, A10.rand(:,3), 'o', 'color', blu, 'markersize', 5, 'markerfacecolor', 'w', 'linestyle', 'none');
xlim([-5 20]); ylim([1 4]); set(ax2, 'xtick', -5:5:20, 'ytick', 1:0.5:4, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('Rician factor \kappa (dB)', 'fontname', 'Times', 'fontsize', 9); ylabel('Ergodic wiretap sum rate (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
lg2 = legend([k2 k1 k4 k3], {'30 dB: Monte Carlo', '30 dB: approximation (Re)', '10 dB: Monte Carlo', '10 dB: approximation (Re)'}, 'location', 'southeast'); set(lg2, 'fontname', 'Times', 'fontsize', 7);
title('(b) Eve', 'fontname', 'Times', 'fontsize', 9, 'fontweight', 'normal');
print('out/acc_L2.png', '-dpng', '-r250');
disp('acc previews done');

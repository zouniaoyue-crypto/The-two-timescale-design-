% rev36b: convergence of the position update variants (N = 8, 20 dB, 100 AoDs, UPA initialization)
s = load('out/ana_cons.mat');
hex = @(h) [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
it = 0:50; mk = 1:5:51;
Cv = { s.ha,     'Algorithm 1 (two-stage)',          hex('ED1C24'), '-',  '^';
       s.hb,     'MM only, backtracking',           hex('2151A3'), '--', 'v';
       s.h1,     'MM only, \delta = L_{sup}',          hex('2A9D8F'), '-.', 'd';
       s.C.c3,   'MM only, \delta = 3L_{sup}',         hex('C7852B'), ':',  's';
       s.C.c10,  'MM only, \delta = 10L_{sup}',        hex('231F20'), ':',  'o' };
figure('visible', 'off', 'units', 'inches', 'position', [0 0 3.5 2.75], 'paperunits', 'inches', 'paperposition', [0 0 3.5 2.75], 'papersize', [3.5 2.75], 'color', 'w');
ax = axes('position', [0.13 0.155 0.84 0.81]); hold on; box on; grid on;
h = zeros(1, size(Cv,1));
for k = 1:size(Cv,1)
  y = Cv{k,1};
  plot(it, y, 'color', Cv{k,3}, 'linestyle', Cv{k,4}, 'linewidth', 1.1);
  plot(it(mk), y(mk), 'linestyle', 'none', 'marker', Cv{k,5}, 'color', Cv{k,3}, 'markersize', 4.5, 'markerfacecolor', 'w');
  h(k) = plot(nan, nan, 'color', Cv{k,3}, 'linestyle', Cv{k,4}, 'marker', Cv{k,5}, 'linewidth', 1.1, 'markersize', 4.5, 'markerfacecolor', 'w');
end
xlim([0 50]); ylim([16 21]); set(ax, 'xtick', 0:10:50, 'ytick', 16:1:21, 'fontname', 'Times', 'fontsize', 9, 'linewidth', 0.5, 'xcolor', 'k', 'ycolor', 'k', 'gridalpha', 0.15);
xlabel('Number of iterations', 'fontname', 'Times', 'fontsize', 9); ylabel('Objective value of (P3) (bps/Hz)', 'fontname', 'Times', 'fontsize', 9);
lg = legend(h, Cv(:,2), 'location', 'southeast'); set(lg, 'fontname', 'Times', 'fontsize', 6.5);
print('out/cons_conv.png', '-dpng', '-r300'); disp('cons plot done');

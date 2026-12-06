function mockup_fig3()
%MOCKUP_FIG3  Scratch mock-up of the proposed Fig. 3 (not part of the repository).
%   (a) from results/fig4_convergence.mat (100 drops, 20 dB only);
%   (b) from the 20-drop pilot n8p20.mat (labeled as pilot data in the panel).
%   Uses the repository style helpers read-only and prints to this scratch folder.
repo = '/home/user/The-two-timescale-design-/manuscript/ma_secrecy_matlab';
addpath(repo);  addpath(fullfile(repo, 'functions'));
here = fileparts(mfilename('fullpath'));
s = fig_style();  c = fig_palette();
% ----------------------------- (a) convergence -----------------------------
S = load(fullfile(repo, 'results', 'fig4_convergence.mat'));  r = S.res;
iP = find(r.Plist == 20);  K = 20;  it = 0:K;
h8  = squeeze(mean(r.hist(1, iP, :, 1:K+1), 3)).';
h12 = squeeze(mean(r.hist(2, iP, :, 1:K+1), 3)).';
hmm = squeeze(mean(r.histMM(iP, :, 1:K+1), 2)).';
ax = new_figure();
ms = 4;
plot(ax, it, h8,  '-',  'Color', c.red,  'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
plot(ax, it, h12, '--', 'Color', c.blue, 'LineWidth', 1.2, 'Marker', 's', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
plot(ax, it, hmm, ':',  'Color', c.gray,'LineWidth', 1.2, 'Marker', 'o', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
xlim(ax, [0 K]);  set(ax, 'XTick', 0:5:K);
set(ax, 'YLim', [16 24], 'YTick', 16:2:24);
label_axes(ax, 'Number of iterations', 'Objective value of (P3) (bps/Hz)');
e1 = struct('color', c.red,  'ls', '-',  'marker', '^', 'lw', 1.2, 'name', 'Algorithm 1, {\itN} = 8');
e2 = struct('color', c.blue, 'ls', '--', 'marker', 's', 'lw', 1.2, 'name', 'Algorithm 1, {\itN} = 12');
e3 = struct('color', c.gray,'ls', ':',  'marker', 'o', 'lw', 1.2, 'name', 'MM only, {\itN} = 8');
place_legend(ax, {{e1}, {e2}, {e3}}, 'se');
drawnow;  print(gcf, fullfile(here, 'mock_a.png'), '-dpng', '-r300');  close(gcf);
% ------------------------ (b) grid resolution (pilot) ------------------------
P = load(fullfile(here, 'n8p20.mat'));  o = P.out;
keep = abs(1 ./ o.steps / 2 - round(1 ./ o.steps / 2)) < 1e-9;      % spacings lambda/(2k)
G = o.G(keep);
Fa = squeeze(mean(o.F(1, 1, keep, 1, :), 5)).';
Fg = squeeze(mean(o.F(1, 1, keep, 2, :), 5)).';
Fm = mean(o.Fmm(1, 1, :));
ax = new_figure();
set(ax, 'XScale', 'log');
plot(ax, [50 3e4], [Fm Fm], ':', 'Color', c.gray, 'LineWidth', 1.2);
plot(ax, [1681 1681], [19.6 20.4], '-', 'Color', [0.6 0.6 0.6], 'LineWidth', 0.5);
plot(ax, G, Fg, '-.', 'Color', c.magenta, 'LineWidth', 1.2, 'Marker', 's', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
plot(ax, G, Fa, '-',  'Color', c.red,     'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
xlim(ax, [50 3e4]);  set(ax, 'XTick', [1e2 1e3 1e4]);
set(ax, 'YLim', [19.6 20.4], 'YTick', 19.6:0.2:20.4);
text(1681*1.08, 20.38, '\lambda/10', 'Parent', ax, 'FontName', s.font, 'FontSize', s.fsLegend, ...
     'Color', [0.35 0.35 0.35], 'VerticalAlignment', 'top');
text(60, 19.62, 'pilot: 20 drops', 'Parent', ax, 'FontName', s.font, 'FontSize', 7, ...
     'Color', [0.55 0.55 0.55], 'VerticalAlignment', 'bottom');
label_axes(ax, 'Number of grid points in Stage 1', 'Objective value of (P3) (bps/Hz)');
f1 = struct('color', c.red,     'ls', '-',  'marker', '^', 'lw', 1.2, 'name', 'Algorithm 1');
f2 = struct('color', c.magenta, 'ls', '-.', 'marker', 's', 'lw', 1.2, 'name', 'Grid search only');
f3 = struct('color', c.gray,   'ls', ':',  'marker', 'none', 'lw', 1.2, 'name', 'MM only');
place_legend(ax, {{f1}, {f2}, {f3}}, 'se', 0.05, 0.42);
drawnow;  print(gcf, fullfile(here, 'mock_b.png'), '-dpng', '-r300');  close(gcf);
end

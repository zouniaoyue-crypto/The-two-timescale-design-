function prev_fig3_shared()
%PREV_FIG3_SHARED  rev-35a preview (scratch, not in the repository): Fig. 3 for a single
%   column with one shared legend: (a) has the standard plotting area (2.90 x 2.23 in) plus a
%   2 x 2 legend above it (figure 3.5 x 3.13 in); (b) is the standard panel without legend.
d = results_dir();
C = load(fullfile(d, 'fig4_convergence.mat'));  conv = C.res;
A = load(fullfile(d, 'fig4a_mm_only.mat'));     mm = A.res;
B8 = load(fullfile(d, 'fig4b_grid_N8.mat'));    b8 = B8.res;
B12 = load(fullfile(d, 'fig4b_grid_N12.mat'));  b12 = B12.res;
s = fig_style();  c = fig_palette();
col = {c.red, c.blue};  lab = {'8', '12'};  lw = 1.2;
L = 0.38;                                         % extra height for the legend (in)
% ---------------- (a) with the shared legend above the axes ----------------
ax = new_figure(s.width, s.height + L);
p = get(ax, 'Position');  set(ax, 'Position', [p(1) p(2) p(3) p(4) - L]);
iP = find(conv.Plist == 20);  K = 20;  it = 0:K;  ms = 4;
for iN = 1:2
    h = squeeze(mean(mm.histMM(iN, :, 1:K+1), 2)).';
    plot(ax, it, h, '--', 'Color', col{iN}, 'LineWidth', lw);
end
for iN = 1:2
    h = squeeze(mean(conv.hist(iN, iP, :, 1:K+1), 3)).';
    plot(ax, it, h, '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
xlim(ax, [0 K]);  set(ax, 'XTick', 0:5:K, 'YLim', [16 24], 'YTick', 16:2:24);
label_axes(ax, 'Number of iterations', 'Objective value of (P3) (bps/Hz)');
items = cell(1, 2);
for iN = 1:2
    items{1}{iN} = struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, 'name', ['Algorithm 1, {\itN} = ' lab{iN}]);
    items{2}{iN} = struct('color', col{iN}, 'ls', '--', 'marker', 'none', 'lw', lw, 'ms', ms, 'name', ['MM only, {\itN} = ' lab{iN}]);
end
hL = 2*s.legRow + 0.06;
place_legend(ax, items, 'nc', 0, -(hL + 0.07));  % centered above the axes
save_figure('prevB_fig4a_shared');
% ---------------- (b) without legend ----------------
R = {b8, b12};  G = b8.G;  xl = [G(1) G(end)];  yl = [19 24];  ms = 5;
ax = new_figure();  set(ax, 'XScale', 'log');
for iN = 1:2
    v = mean(R{iN}.Fmm);
    plot(ax, xl, [v v], '--', 'Color', col{iN}, 'LineWidth', lw);
end
for iN = 1:2
    plot(ax, G, mean(R{iN}.F, 2).', '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
xlim(ax, xl);  set(ax, 'XTick', 10.^(1:4), 'YLim', yl, 'YTick', yl(1):1:yl(2));
label_axes(ax, 'Number of grid points in Stage 1', 'Objective value of (P3) (bps/Hz)');
save_figure('prevB_fig4b_nolegend');
end

function prev_fig3o(conv, mm, b8, b12, Q, sfx)
%PREV_FIG3O  (rev-35c scratch preview) Fig. 3 panels of the original design (plot_fig4a.m and
%   plot_fig4b.m, mode 'full': legends inside the panels, triangles at every iteration, 1.2-pt
%   lines), restyled for 0.48\columnwidth: Q.H panel height (in), Q.fs tick/label font, Q.fl legend
%   font, Q.ylimA / Q.ytA y-axis of (a), Q.ylab y-label. Lines and markers as in the original.
global PREV_STYLE
k = Q.fl/8;                                           % legend scale relative to the 8-pt original
PREV_STYLE = struct('height', Q.H, 'fsTick', Q.fs, 'fsLabel', Q.fs, 'fsLegend', Q.fl, ...
    'margins', Q.marg, 'legRow', 1.3*Q.fl/72, 'legTok', 0.22*k, 'legGap', 0.10*k, 'scale', k);
cl = onCleanup(@() clear_style());
c = fig_palette();  col = {c.red, c.blue};  lab = {'8', '12'};
% ---------------- (a) ----------------
iP = find(conv.Plist == 20);  K = 20;  it = 0:K;  lw = 1.2;  ms = 4;
ax = new_figure();
for iN = 1:2
    h = squeeze(mean(mm.histMM(iN, :, 1:K+1), 2)).';
    plot(ax, it, h, '--', 'Color', col{iN}, 'LineWidth', lw);
end
for iN = 1:2
    h = squeeze(mean(conv.hist(iN, iP, :, 1:K+1), 3)).';
    plot(ax, it, h, '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
set(ax, 'XLim', [0 K], 'XTick', 0:5:K, 'YLim', Q.ylimA, 'YTick', Q.ytA);
label_axes(ax, 'Number of iterations', Q.ylab);
items = cell(1, 4);
for iN = 1:2
    items{iN}     = {struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, 'name', ['Algorithm 1, {\itN} = ' lab{iN}])};
    items{2 + iN} = {struct('color', col{iN}, 'ls', '--', 'marker', 'none', 'lw', lw, 'ms', ms, 'name', ['MM only, {\itN} = ' lab{iN}])};
end
place_legend(ax, items, 'se', 0.05*k, 0.05*k);
save_figure(['fig4a_convergence' sfx]);
% ---------------- (b) ----------------
R = {b8, b12};  G = b8.G;  xl = [G(1) G(end)];  yl = [19 24];  ms = 5;
ax = new_figure();  set(ax, 'XScale', 'log');
for iN = 1:2
    v = mean(R{iN}.Fmm);  plot(ax, xl, [v v], '--', 'Color', col{iN}, 'LineWidth', lw);
end
for iN = 1:2
    plot(ax, G, mean(R{iN}.F, 2).', '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
set(ax, 'XLim', xl, 'XTick', 10.^(1:4), 'YLim', yl, 'YTick', yl(1):1:yl(2));
label_axes(ax, 'Number of grid points in Stage 1', Q.ylab);
% legend centered in the band between the N = 8 curve (max 20.33) and the N = 12 MM-only line (22.54)
p = get(ax, 'Position');  s = fig_style();
hL = 4*s.legRow + 0.06*s.scale;
yMid = (20.33 + 22.54)/2;  yc = (yMid - yl(1))/(yl(2) - yl(1))*p(4);
place_legend(ax, items, 'se', 0.05*k, yc - hL/2);
save_figure(['fig4b_grid' sfx]);
end

function clear_style()
global PREV_STYLE
PREV_STYLE = [];
end

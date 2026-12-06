function plot_fig4b(b8, b12, mode)
%PLOT_FIG4B  Fig. 3(b), redesign candidate (rev-32c; not yet in main.tex): converged
%   objective value of (P3) versus the number of grid points |G| in Stage 1 (log scale),
%   averaged over the drops, for Algorithm 1 with N = 8 and N = 12 (res of
%   fig4b_grid_N8.mat and fig4b_grid_N12.mat), from the 3 x 3 grid (2 lambda) to lambda/32.
%   The MM-only variant does not use the grid; its converged values are drawn as horizontal
%   dotted reference lines in the color of N, with hollow circles placed between the grid
%   sizes of the Algorithm 1 markers (geometric midpoints), so that the legend matches
%   Fig. 3(a) and no marker overlaps a data marker. Thin gray vertical lines mark the
%   spacings lambda/2 (the minimum period of the phases in the LoS correlations) and
%   lambda/10 (the setting of Sec. V-A). The grid-search-only data (res.Fgrid) are not drawn.
%   mode: 'full' (default; own legend; fig4b_grid) or 'compact' (fig4b_grid_sc).
if nargin < 3 || isempty(mode), mode = 'full'; end
compact = strcmpi(mode, 'compact');
if compact, setenv('MA_FIG_PRESET', 'compact');  cl = onCleanup(@() setenv('MA_FIG_PRESET', '')); end
s = fig_style();  c = fig_palette();
col = {c.red, c.blue};  lab = {'8', '12'};  R = {b8, b12};
assert(b8.N == 8 && b12.N == 12 && isequal(b8.G, b12.G));
G = b8.G;  xl = [6 3e4];  yl = [19 23];
gm = sqrt(G(1:end-1).*G(2:end));                   % geometric midpoints for the MM-only markers
ax = new_figure();  set(ax, 'XScale', 'log');
lw = 1.2;  ms = 5;  thin = 0.5;
if compact, lw = 1.2*s.lw;  ms = s.ms;  thin = s.axLw; end
gray = [0.6 0.6 0.6];
for g = [81 1681]                                  % lambda/2 and lambda/10
    plot(ax, [g g], yl, '-', 'Color', gray, 'LineWidth', thin);
end
for iN = 1:2
    v = mean(R{iN}.Fmm);
    plot(ax, xl, [v v], ':', 'Color', col{iN}, 'LineWidth', lw);
    plot(ax, gm, v*ones(size(gm)), 'LineStyle', 'none', 'Color', col{iN}, 'LineWidth', lw, 'Marker', 'o', ...
         'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
for iN = 1:2
    plot(ax, G, mean(R{iN}.F, 2).', '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, ...
         'MarkerFaceColor', 'w');
end
xlim(ax, xl);  set(ax, 'XTick', 10.^(1:4));
set(ax, 'YLim', yl, 'YTick', yl(1):1:yl(2));
lbl = {'\lambda/2', '\lambda/10'};  gx = [81 1681];
for k = 1:2                                        % labels in the empty bottom band
    text(gx(k)*1.1, 19.25, lbl{k}, 'Parent', ax, 'FontName', s.font, 'FontSize', s.fsLegend, ...
         'Color', [0.35 0.35 0.35], 'VerticalAlignment', 'middle');
end
label_axes(ax, 'Number of grid points in Stage 1', 'Objective value of (P3) (bps/Hz)');
if ~compact
    items = cell(1, 4);
    for iN = 1:2
        items{iN}     = {struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, 'name', ['Algorithm 1, {\itN} = ' lab{iN}])};
        items{2 + iN} = {struct('color', col{iN}, 'ls', ':', 'marker', 'o', 'lw', lw, 'ms', ms, 'name', ['MM only, {\itN} = ' lab{iN}])};
    end
    p = get(ax, 'Position');                       % legend in the band between the N = 8 curve
    dy = (20.55 - yl(1))/(yl(2) - yl(1))*p(4);     % (<= 20.33) and the N = 12 MM-only line (22.54)
    place_legend(ax, items, 'se', 0.05, dy);
    save_figure('fig4b_grid');
else
    save_figure('fig4b_grid_sc');
end
close(gcf);
end

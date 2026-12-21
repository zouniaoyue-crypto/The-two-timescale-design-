function plot_fig4b(b8, b12, mode, mmStyle, name, mmRef)
%PLOT_FIG4B  Fig. 4(b) of main.tex (rev-32): converged objective value of (P3) versus the
%   number of grid points |G| in Stage 1 (log scale; the x-axis spans the data, from the
%   3 x 3 grid, |G| = 9, to the 100 x 100 grid, |G| = 10^4, with decade ticks 10^1 to 10^4;
%   y-axis [19, 24], centered on the curves), averaged over the drops, for Algorithm 1 with N = 8 and N = 12
%   (res of fig4b_grid_N8.mat and fig4b_grid_N12.mat). The MM-only variant does not use the
%   grid; its reference values are drawn as horizontal lines in the color of N.
%   The grid-search-only data (res.Fgrid) are not drawn.
%   mode    : 'full' (default; panel with its own legend centered between the curve groups;
%             since rev-35d drawn with the preset 'fig3' of fig_style.m (3.5 x 3.2 in, 13.5-pt
%             text, 12-pt legend), which main.tex places side by side with (a) at
%             0.48\columnwidth) or 'compact'
%             (half-column panel without legend; layout candidate of rev-32c, not used by main.tex).
%   mmStyle : style of the MM-only lines: 'dashed' (default; plain dashed line), 'dotted'
%             (plain dotted line), or 'dotcirc' (dotted line with hollow circles placed at the
%             geometric midpoints between the grid sizes, rev-32c).
%   name    : output file name (default fig4b_grid, or fig4b_grid_sc in compact mode).
%   mmRef   : 1 x 2 reference values of MM only for N = 8 and N = 12. Since rev-41,
%             fig4_redesign_replot.m passes the mean objective of MM only after 100 iterations
%             (res.histMM of fig4a_mm_only.mat), at which the MM-only curves have leveled off.
%             If omitted, the values at the AO stopping criterion with at most prm.aoMaxIter = 50
%             iterations (res.Fmm of fig4b_grid) are used, as before rev-41; these stop 23-32% of
%             the MM-only runs at the iteration limit.
if nargin < 3 || isempty(mode), mode = 'full'; end
if nargin < 4 || isempty(mmStyle), mmStyle = 'dashed'; end
compact = strcmpi(mode, 'compact');
if nargin < 5 || isempty(name), name = 'fig4b_grid';  if compact, name = 'fig4b_grid_sc'; end, end
if nargin < 6 || isempty(mmRef), mmRef = [mean(b8.Fmm), mean(b12.Fmm)]; end
if compact, setenv('MA_FIG_PRESET', 'compact');  else, setenv('MA_FIG_PRESET', 'pair');  end   % rev-35d: O2 (preset 'pair' since rev-37)
cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));
s = fig_style();  c = fig_palette();
col = {c.red, c.blue};  lab = {'8', '12'};  R = {b8, b12};
assert(b8.N == 8 && b12.N == 12 && isequal(b8.G, b12.G));
G = b8.G;  xl = [G(1) G(end)];  yl = [19 24];
assert(all(G >= xl(1) & G <= xl(2)), 'grid sizes outside the x-axis');
[mls, mmk] = mm_style(mmStyle);
gm = sqrt(G(1:end-1).*G(2:end));                   % geometric midpoints (style 'dotcirc')
ax = new_figure();  set(ax, 'XScale', 'log');
lw = 1.2;  ms = 5;
if compact, lw = 1.2*s.lw;  ms = s.ms; end
assert(numel(mmRef) == 2 && all(isfinite(mmRef)), 'plot_fig4b: mmRef must hold two finite values');
for iN = 1:2                                       % MM-only reference lines
    v = mmRef(iN);
    plot(ax, xl, [v v], mls, 'Color', col{iN}, 'LineWidth', lw);
    if ~strcmp(mmk, 'none')
        plot(ax, gm, v*ones(size(gm)), 'LineStyle', 'none', 'Color', col{iN}, 'LineWidth', lw, ...
             'Marker', mmk, 'MarkerSize', ms, 'MarkerFaceColor', 'w');
    end
end
for iN = 1:2                                       % Algorithm 1
    plot(ax, G, mean(R{iN}.F, 2).', '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, ...
         'MarkerFaceColor', 'w');
end
xlim(ax, xl);  set(ax, 'XTick', 10.^(1:4));
set(ax, 'YLim', yl, 'YTick', yl(1):1:yl(2));
label_axes(ax, 'Number of grid points in Stage 1', 'Objective value of (P3) (bps/Hz)');
if ~compact
    items = cell(1, 4);
    for iN = 1:2
        items{iN}     = {struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, 'name', ['Algorithm 1, {\itN} = ' lab{iN}])};
        items{2 + iN} = {struct('color', col{iN}, 'ls', mls, 'marker', mmk, 'lw', lw, 'ms', ms, 'name', ['MM only, {\itN} = ' lab{iN}])};
    end
    p = get(ax, 'Position');                       % legend centered in the band between the N = 8
    lo = max(mean(b8.F, 2));  hi = mmRef(2);       % curve (max 20.33) and the N = 12 MM-only line (22.61 since rev-41)
    hL = numel(items)*s.legRow + 0.06*s.scale;
    yc = ((lo + hi)/2 - yl(1))/(yl(2) - yl(1))*p(4);
    place_legend(ax, items, 'se', 0.05*s.scale, yc - hL/2);
end
save_figure(name);                                % rev-35a: the window stays open for inspection
end
function [ls, mk] = mm_style(st)
switch lower(st)
    case 'dashed',  ls = '--';  mk = 'none';
    case 'dotted',  ls = ':';   mk = 'none';
    case 'dotcirc', ls = ':';   mk = 'o';
    otherwise, error('plot_fig4b: unknown mmStyle %s', st);
end
end

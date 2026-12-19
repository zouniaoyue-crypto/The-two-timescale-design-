function plot_fig4a(conv, mm, mode, mmStyle, name)
%PLOT_FIG4A  Fig. 3(a) of main.tex (rev-32): objective value
%   of (P3) versus the number of AO iterations at P_tot/sigma^2 = 20 dB, averaged over the
%   drops, for Algorithm 1 (res.hist of fig4_convergence.mat) and the MM-only variant
%   (res.histMM of fig4a_mm_only.mat) with N = 8 and N = 12 (2 x 2 design). Encoding shared
%   with Fig. 3(b): color = N (red: 8, navy: 12); Algorithm 1 solid with hollow up-triangles
%   at every iteration 0-20.
%   mode    : 'full' (default; panel with its own legend; since rev-35d drawn with the preset
%             'fig3' of fig_style.m (3.5 x 3.2 in, 13.5-pt text, 12-pt legend, y-axis 14-24),
%             which main.tex places side by side with (b) at 0.48\columnwidth) or 'compact'
%             (half-column panel without legend; layout candidate of rev-32c, not used by main.tex).
%   mmStyle : style of the MM-only curves: 'dashed' (default; plain dashed line), 'dashcirc'
%             (dashed with hollow circles at every iteration), 'dotted' (plain dotted line), or
%             'dotcirc' (dotted with hollow circles at every iteration, rev-32c).
%   name    : output file name (default fig4a_convergence, or fig4a_convergence_sc).
if nargin < 3 || isempty(mode), mode = 'full'; end
if nargin < 4 || isempty(mmStyle), mmStyle = 'dashed'; end
compact = strcmpi(mode, 'compact');
if nargin < 5 || isempty(name), name = 'fig4a_convergence';  if compact, name = 'fig4a_convergence_sc'; end, end
if compact, setenv('MA_FIG_PRESET', 'compact');  else, setenv('MA_FIG_PRESET', 'fig3');  end   % rev-35d: O2
cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));
s = fig_style();  c = fig_palette();
col = {c.red, c.blue};  lab = {'8', '12'};
iP = find(conv.Plist == 20);  K = 20;  it = 0:K;
assert(isequal(conv.Nlist(:).', [8 12]) && isequal(mm.Nlist(:).', [8 12]));
switch lower(mmStyle)
    case 'dashed',   mls = '--';  mmk = 'none';
    case 'dashcirc', mls = '--';  mmk = 'o';
    case 'dotted',   mls = ':';   mmk = 'none';
    case 'dotcirc',  mls = ':';   mmk = 'o';
    otherwise, error('plot_fig4a: unknown mmStyle %s', mmStyle);
end
ax = new_figure();
lw = 1.2;  ms = 4;
if compact, lw = 1.2*s.lw;  ms = 0.85*s.ms; end
for iN = 1:2                                      % MM only (drawn first, below Algorithm 1)
    h = squeeze(mean(mm.histMM(iN, :, 1:K+1), 2)).';
    plot(ax, it, h, mls, 'Color', col{iN}, 'LineWidth', lw, 'Marker', mmk, 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
for iN = 1:2                                      % Algorithm 1
    h = squeeze(mean(conv.hist(iN, iP, :, 1:K+1), 3)).';
    plot(ax, it, h, '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
xlim(ax, [0 K]);  set(ax, 'XTick', 0:5:K);
if compact, set(ax, 'YLim', [16 24], 'YTick', 16:2:24);
else, set(ax, 'YLim', [14 24], 'YTick', 14:2:24);       % rev-35d: room for the legend below the curves
end
label_axes(ax, 'Number of iterations', 'Objective value of (P3) (bps/Hz)');
set([ax.XLabel, ax.YLabel], 'Interpreter', 'latex');
if ~compact
    items = cell(1, 4);
    for iN = 1:2
        items{iN}     = {struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, 'name', ['Algorithm 1, $N = ' lab{iN} '$'])};
        items{2 + iN} = {struct('color', col{iN}, 'ls', mls, 'marker', mmk, 'lw', lw, 'ms', ms, 'name', ['MM only, $N = ' lab{iN} '$'])};
    end
    place_legend(ax, items, 'se', 0.05*s.scale, 0.05*s.scale);
    fig = ancestor(ax, 'figure');
    set(findall(fig, 'Type', 'text'), 'Interpreter', 'latex');
    set(findall(fig, 'Type', 'legend'), 'Interpreter', 'latex');
end
save_figure(name);                                % rev-35a: the window stays open for inspection
end


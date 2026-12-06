function plot_fig4a(conv, mm, mode)
%PLOT_FIG4A  Fig. 3(a), redesign candidate (rev-32c; not yet in main.tex): objective value of
%   (P3) versus the number of AO iterations at P_tot/sigma^2 = 20 dB, averaged over the drops,
%   for Algorithm 1 (res.hist of fig4_convergence.mat) and the MM-only variant
%   (res.histMM of fig4a_mm_only.mat) with N = 8 and N = 12 (2 x 2 design). Encoding shared
%   with Fig. 3(b): color = N (red: 8, navy: 12); Algorithm 1 solid with hollow up-triangles,
%   MM only dotted with hollow circles; markers at every iteration 0-20.
%   mode: 'full' (default): one-column panel with its own legend, saved as
%   fig4a_convergence (for the figure* layout); 'compact': panel for two subfigures side by
%   side within one column (fig_style preset, shared legend from plot_fig4_legend.m), saved
%   as fig4a_convergence_sc.
if nargin < 3 || isempty(mode), mode = 'full'; end
compact = strcmpi(mode, 'compact');
if compact, setenv('MA_FIG_PRESET', 'compact');  cl = onCleanup(@() setenv('MA_FIG_PRESET', '')); end
s = fig_style();  c = fig_palette();
col = {c.red, c.blue};  lab = {'8', '12'};
iP = find(conv.Plist == 20);  K = 20;  it = 0:K;
assert(isequal(conv.Nlist(:).', [8 12]) && isequal(mm.Nlist(:).', [8 12]));
ax = new_figure();
lw = 1.2*s.lw/1.0;  if ~compact, lw = 1.2; end
ms = 4;  if compact, ms = 0.85*s.ms; end
for iN = 1:2                                      % Algorithm 1
    h = squeeze(mean(conv.hist(iN, iP, :, 1:K+1), 3)).';
    plot(ax, it, h, '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
for iN = 1:2                                      % MM only
    h = squeeze(mean(mm.histMM(iN, :, 1:K+1), 2)).';
    plot(ax, it, h, ':', 'Color', col{iN}, 'LineWidth', lw, 'Marker', 'o', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
end
xlim(ax, [0 K]);  set(ax, 'XTick', 0:5:K);
set(ax, 'YLim', [16 24], 'YTick', 16:2:24);
label_axes(ax, 'Number of iterations', 'Objective value of (P3) (bps/Hz)');
if ~compact
    items = cell(1, 4);
    for iN = 1:2
        items{iN}     = {struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, 'name', ['Algorithm 1, {\itN} = ' lab{iN}])};
        items{2 + iN} = {struct('color', col{iN}, 'ls', ':', 'marker', 'o', 'lw', lw, 'ms', ms, 'name', ['MM only, {\itN} = ' lab{iN}])};
    end
    place_legend(ax, items, 'se');
    save_figure('fig4a_convergence');
else
    save_figure('fig4a_convergence_sc');
end
close(gcf);
end

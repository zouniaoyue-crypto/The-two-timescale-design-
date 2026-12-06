function plot_fig4_legend()
%PLOT_FIG4_LEGEND  Shared legend of the compact single-column layout of Fig. 3 (rev-32c
%   candidate; not yet in main.tex): one strip of 2 x 2 entries (rows: Algorithm 1, MM only;
%   columns: N = 8, N = 12) for the two compact panels of plot_fig4a.m and plot_fig4b.m,
%   drawn with the compact preset of fig_style.m (7-pt text at final size) and included
%   above the two subfigures at the full column width. Saved as fig4ab_legend_sc; under
%   Octave the canvas is drawn 2.4 in high (lower canvases are not rendered correctly) and
%   the PNG is trimmed afterwards.
setenv('MA_FIG_PRESET', 'compact');  cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));
s = fig_style();  c = fig_palette();  k = s.scale;
W = k*3.5;  H = max(k*0.32, 2.4);
f = figure('Color', 'w', 'Units', 'inches', 'Position', [1 1 W H], 'MenuBar', 'none', 'ToolBar', 'none');
set(f, 'PaperUnits', 'inches', 'PaperPosition', [0 0 W H], 'PaperSize', [W H]);
col = {c.red, c.blue};  lab = {'8', '12'};  lw = 1.2*s.lw;
items = {{[], []}, {[], []}};
for iN = 1:2
    items{1}{iN} = struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'name', ['Algorithm 1, {\itN} = ' lab{iN}]);
    items{2}{iN} = struct('color', col{iN}, 'ls', ':', 'marker', 'o', 'lw', lw, 'name', ['MM only, {\itN} = ' lab{iN}]);
end
w = zeros(1, 2);
for r = 1:2, for cc = 1:2, w(cc) = max(w(cc), text_width(items{r}{cc}.name, s.fsLegend)); end, end
gap = 3*s.legGap;                                  % wider gap between the two columns
colW = s.legTok + 0.06 + w + [gap 0];
width = 0.06 + sum(colW) + 0.06;  height = 2*s.legRow + 0.06;
pos = [(W - width)/2, (H - height)/2, width, height];
manual_legend(f, pos, items, colW);
save_figure('fig4ab_legend_sc', f);
if exist('OCTAVE_VERSION', 'builtin')              % trim the tall canvas to the legend box
    p = fullfile(results_dir(), 'fig4ab_legend_sc.png');
    system(sprintf('convert "%s" -trim +repage -bordercolor white -border 12 "%s" 2>/dev/null', p, p));
end
close(f);
end

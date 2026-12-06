function fig4_redesign_styles()
%FIG4_REDESIGN_STYLES  Style comparison for the MM-only curves of the Fig. 3 redesign
%   candidate (rev-32d; temporary, for the author's choice): draws both panels for four
%   variants and saves them as fig4a_style_<V>.png and fig4b_style_<V>.png in results/:
%     A: dotted with hollow circles in both panels (rev-32c)
%     B: plain dashed lines in both panels (author's proposal)
%     C: dashed with hollow circles in (a), plain dashed line in (b)
%     D: plain dotted lines in both panels
%   The variant files are removed when the style is chosen; fig4_redesign_replot.m then
%   draws the chosen style under the final names.
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
d = results_dir();
C = load(fullfile(d, 'fig4_convergence.mat'));  conv = C.res;
A = load(fullfile(d, 'fig4a_mm_only.mat'));     mm = A.res;
B8 = load(fullfile(d, 'fig4b_grid_N8.mat'));    b8 = B8.res;
B12 = load(fullfile(d, 'fig4b_grid_N12.mat'));  b12 = B12.res;
V = {'A', 'dotcirc', 'dotcirc';  'B', 'dashed', 'dashed';  'C', 'dashcirc', 'dashed';  'D', 'dotted', 'dotted'};
for k = 1:size(V, 1)
    plot_fig4a(conv, mm, 'full', V{k, 2}, ['fig4a_style_' V{k, 1}]);
    plot_fig4b(b8, b12, 'full', V{k, 3}, ['fig4b_style_' V{k, 1}]);
end
end

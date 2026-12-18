function plot_an_fraction(res)
%PLOT_AN_FRACTION  Fig. 6 of main.tex (rev-29): ESSR versus the AN power fraction q/P_tot at
%   P_tot/sigma^2 = 20 dB (fig6_an_fraction.m) for the schemes of Fig. 5, with the antenna
%   positions of each scheme fixed at its design and the powers of the LUs given by secrecy
%   water-filling for each q. Each curve is a line over the fine grid res.fr with the hollow
%   markers of its scheme (scheme_style.m) at the multiples of 0.1. The optimized operating
%   point of each scheme (average optimized AN power fraction and ESSR, res.opt) is a filled
%   star in the color of the scheme, explained by one black legend entry. rev-35d (author): the
%   stars (also in the legend) are 10 pt with a thin white edge (0.5 pt) instead of 8 pt with a
%   black edge; the curve markers under the stars are kept.
s = fig_style();  c = fig_palette();
keys = res.schemes;
% star U+22C6 (as \star in main.tex), built from its code point so that the source stays
% ASCII: Octave strings are UTF-8, MATLAB strings are UTF-16 (rev-35a: the UTF-8 bytes alone
% gave three wrong characters in MATLAB)
if exist('OCTAVE_VERSION', 'builtin'), star = char([226 139 134]); else, star = char(8902); end
ax = new_figure();
onGrid = abs(res.fr/0.1 - round(res.fr/0.1)) < 1e-9;
for k = numel(keys):-1:1                         % reverse order: the proposed design on top
    st = scheme_style(keys{k});
    stLine = st;  stLine.marker = 'none';
    stMark = st;  stMark.ls = 'none';
    plot_curve(ax, res.fr, res.essr(:, k), stLine);
    plot_curve(ax, res.fr(onGrid), res.essr(onGrid, k), stMark);
end
optSt = struct('name', ['Optimized {\itq}^{' star '}'], 'color', c.black, 'ls', 'none', ...
               'marker', 'p', 'lw', 0.5, 'mfc', c.black, 'ms', 10, 'mec', [1 1 1]);   % rev-35d: 10 pt, thin white edge
for k = numel(keys):-1:1
    st = scheme_style(keys{k});
    stOpt = optSt;  stOpt.color = st.color;  stOpt.mfc = st.color;
    plot_curve(ax, res.opt(1, k), res.opt(2, k), stOpt, 'MarkerEdgeColor', [1 1 1], 'LineWidth', 0.5);
end
label_axes(ax, 'AN power fraction {\itq}/{\itP}_{tot}', 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', [0 0.8], 'XTick', 0:0.1:0.8, 'YLim', [4 24], 'YTick', 4:4:24);
items = [cellfun(@scheme_style, keys, 'UniformOutput', false), {optSt}];
place_legend(ax, legend_rows(items, 1), 'se');
save_figure('fig6_an_fraction');
end

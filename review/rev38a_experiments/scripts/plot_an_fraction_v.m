function plot_an_fraction_v(res, starMode, fname)
%PLOT_AN_FRACTION  Fig. 6 of main.tex (rev-29; a single-column figure since rev-37): ESSR versus the AN power fraction q/P_tot at
%   P_tot/sigma^2 = 20 dB (fig6_an_fraction.m) for the schemes of Fig. 5, with the antenna
%   positions of each scheme fixed at its design and the powers of the LUs given by secrecy
%   water-filling for each q. Each curve is a line over the fine grid res.fr with the hollow
%   markers of its scheme (scheme_style.m) at the multiples of 0.1. The optimized operating
%   point of each scheme (average optimized AN power fraction and ESSR, res.opt) is a filled
%   star in the color of the scheme. rev-35d (author): the stars are 10 pt with a thin white edge
%   (0.5 pt) instead of 8 pt with a black edge; the curve markers under the stars are kept.
%   rev-37 (decision B5, option V2): the legend has no entry for the stars, since a single black
%   star could be read as the optimum of the near-black FPA only; the caption of main.tex
%   explains the stars. The legend lists the six schemes of main_schemes.m.
s = fig_style();  c = fig_palette();
[~, keys] = pick_schemes(res, 'opt');            % rev-37: order of main_schemes.m (legend order)
idx = cellfun(@(k) find(strcmp(res.schemes, k), 1), keys);
res.essr = res.essr(:, idx);  res.opt = res.opt(:, idx);
ax = new_figure();
onGrid = abs(res.fr/0.1 - round(res.fr/0.1)) < 1e-9;
for k = numel(keys):-1:1                         % reverse order: the proposed design on top
    st = scheme_style(keys{k});
    stLine = st;  stLine.marker = 'none';
    stMark = st;  stMark.ls = 'none';
    plot_curve(ax, res.fr, res.essr(:, k), stLine);
    plot_curve(ax, res.fr(onGrid), res.essr(onGrid, k), stMark);
end
optSt = struct('name', '', 'color', c.black, 'ls', 'none', ...
               'marker', 'p', 'lw', 0.5, 'mfc', c.black, 'ms', 10, 'mec', [1 1 1]);   % rev-35d: 10 pt, thin white edge
kStar = 1:numel(keys);
if strcmp(starMode, 'proposed'), kStar = 1; end
for k = fliplr(kStar)
    st = scheme_style(keys{k});
    stOpt = optSt;  stOpt.color = st.color;  stOpt.mfc = st.color;
    plot_curve(ax, res.opt(1, k), res.opt(2, k), stOpt, 'MarkerEdgeColor', [1 1 1], 'LineWidth', 0.5);
end
label_axes(ax, 'AN power fraction {\itq}/{\itP}_{tot}', 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', [0 0.8], 'XTick', 0:0.1:0.8, 'YLim', [4 24], 'YTick', 4:4:24);
items = cellfun(@scheme_style, keys, 'UniformOutput', false);      % rev-37: no star entry (B5)
place_legend(ax, legend_rows(items, 1), 'se');
save_figure(fname);
end

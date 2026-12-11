function prev_fig6(res, cand, name, starMode, crop)
%PREV_FIG6  rev-35a preview of Fig. 6 (scratch): ESSR versus q/P_tot with the styles of one
%   candidate (prev_cands.m). starMode: 'black' (filled, black edge; current), 'halo' (filled,
%   white edge), 'hollow' (white face, colored edge), 'drop' (halo + dotted drop line to the
%   x-axis). crop: true draws only the region around the maxima (no legend).
if nargin < 4 || isempty(starMode), starMode = 'halo'; end
if nargin < 5, crop = false; end
s = fig_style();
keys = res.schemes;  names = cellfun(@(k) scheme_style(k).name, keys, 'UniformOutput', false);
if exist('OCTAVE_VERSION', 'builtin'), star = char([226 139 134]); else, star = char(8902); end
ax = new_figure();
onGrid = abs(res.fr/0.1 - round(res.fr/0.1)) < 1e-9;
items = cell(1, numel(keys));
for k = numel(keys):-1:1
    c = cand.st{k};
    if c.fill == 'c', mfc = c.color; else, mfc = 'w'; end
    st = struct('name', names{k}, 'color', c.color, 'ls', c.ls, 'marker', c.marker, 'lw', c.lw, 'mfc', mfc, 'ms', 6);
    stLine = st;  stLine.marker = 'none';  stMark = st;  stMark.ls = 'none';
    plot_curve(ax, res.fr, res.essr(:, k), stLine);
    show = onGrid(:) & abs(res.fr(:) - res.opt(1, k)) > 0.02;   % no curve marker under the star
    plot_curve(ax, res.fr(show), res.essr(show, k), stMark);
    items{k} = st;
end
optSt = struct('name', ['Optimized {\itq}^{' star '}'], 'color', [0.25 0.25 0.25], 'ls', 'none', 'marker', 'p', ...
               'lw', 0.6, 'mfc', [0.25 0.25 0.25], 'ms', 9);
for k = numel(keys):-1:1
    c = cand.st{k};  x = res.opt(1, k);  y = res.opt(2, k);
    switch starMode
        case 'black',  fc = c.color;  ec = [0 0 0];  lw = 0.5;  ms = 8;
        case 'hollow', fc = [1 1 1];  ec = c.color;  lw = 1.0;  ms = 9;
        otherwise,     fc = c.color;  ec = [1 1 1];  lw = 0.6;  ms = 10;
    end
    if strcmp(starMode, 'drop')
        plot(ax, [x x], [4 y], ':', 'Color', c.color, 'LineWidth', 0.8);
    end
    plot(ax, x, y, 'LineStyle', 'none', 'Marker', 'p', 'MarkerSize', ms, 'MarkerFaceColor', fc, ...
         'MarkerEdgeColor', ec, 'LineWidth', lw);
end
switch starMode
    case 'black',  optSt.mfc = [0 0 0];  optSt.color = [0 0 0];  optSt.lw = 0.5;  optSt.ms = 8;
    case 'hollow', optSt.mfc = 'w';  optSt.lw = 1.0;
end
label_axes(ax, 'AN power fraction {\itq}/{\itP}_{tot}', 'Ergodic secrecy sum rate (bps/Hz)');
if crop
    set(ax, 'XLim', [0.05 0.45], 'XTick', 0.1:0.1:0.4, 'YLim', [16 23], 'YTick', 16:2:22);
else
    set(ax, 'XLim', [0 0.8], 'XTick', 0:0.1:0.8, 'YLim', [4 24], 'YTick', 4:4:24);
    place_legend(ax, legend_rows([items, {optSt}], 1), 'se');
end
save_figure(name);
end

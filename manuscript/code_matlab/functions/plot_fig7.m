function plot_fig7(resA, resN)
%PLOT_FIG7  Since rev-29, Figs. 7 and 8 of main.tex (two single-column figures; before rev-29,
%   Fig. 6(a)(b)): file fig7a_essr_region = ESSR versus the side length A of the movable region
%   (resA, fig7_region.m); file fig7b_essr_antennas = ESSR versus the number of MAs N (resN,
%   extra_num_antennas.m). The comments below refer to the files as panels (a) and (b).
%   Both panels show the schemes in main_schemes.m (five since rev-38: proposed design,
%   isotropic-AN MA, rate-oriented MA, AS, and FPA), as in Figs. 5 and 9. Each panel has its own
%   two-column legend inside the axes (scheme_legend_rows.m: MA schemes | fixed arrays).
% ---------------- (a) region size ----------------
[Y, keys] = pick_schemes(resA, 'essr');
ax = new_figure();
items = cellfun(@scheme_style, keys, 'UniformOutput', false);
for k = numel(keys):-1:1                       % reverse order: the proposed design on top
    plot_curve(ax, resA.values, Y(:, k), items{k});
end
label_axes(ax, 'Side length of the movable region {\itA}/{\it\lambda}', 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', [resA.values(1) resA.values(end)], 'XTick', resA.values, 'YLim', [16 26], 'YTick', 16:2:26);   % rev-38: three-row legend
place_legend(ax, scheme_legend_rows(keys), 'nw');
save_figure('fig7a_essr_region');
if nargin < 2 || isempty(resN), return; end
% ---------------- (b) number of antennas (MAs or FPA antennas; rev-23, V-12) ----------------
[Y, keys] = pick_schemes(resN, 'essr');
ax = new_figure();
items = cellfun(@scheme_style, keys, 'UniformOutput', false);
for k = numel(keys):-1:1                       % reverse order: the proposed design on top
    plot_curve(ax, resN.values, Y(:, k), items{k});
end
label_axes(ax, 'Number of antennas {\itN}', 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', [resN.values(1) resN.values(end)], 'XTick', resN.values, 'YLim', [10 26], 'YTick', 10:2:26);   % rev-27
place_legend(ax, scheme_legend_rows(keys), 'se');
save_figure('fig7b_essr_antennas');
end


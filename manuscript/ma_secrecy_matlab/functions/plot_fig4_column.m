function plot_fig4_column(conv, mm, b8, b12, variant)
%PLOT_FIG4_COLUMN  Fig. 3 of main.tex for one column (rev-35b): panels (a) and (b) side by side,
%   each drawn at its final size of 0.48\columnwidth (1.68 x 1.75 in) with 8-pt text (the size of
%   the captions), and one legend strip for both panels above them (3.5 in wide). In rev-32/33 the
%   3.5-in panels of plot_fig4a.m and plot_fig4b.m were reduced to 49%, which printed their text at
%   about 4.4 pt. Data and curves are those of plot_fig4a.m and plot_fig4b.m:
%   (a) objective value of (P3) versus the number of AO iterations at P_tot/sigma^2 = 20 dB,
%       Algorithm 1 (res.hist of fig4_convergence.mat) and MM only (res.histMM of fig4a_mm_only.mat);
%   (b) converged objective value versus the number of grid points |G| in Stage 1 (log scale),
%       Algorithm 1 (fig4b_grid_N8.mat, fig4b_grid_N12.mat) and the MM-only reference lines.
%   Color = N (red: 8, navy: 12); Algorithm 1 solid with hollow triangles (in (a) at iterations
%   0, 2, ..., 20), MM only dashed.
%   variant: 'grid'   (default) 2 x 2 legend strip: Algorithm 1 / MM only for N = 8 and 12;
%            'direct' N written next to the curves in its color, one-row legend strip with the
%                     two line styles (Algorithm 1, MM only) in black.
%   Files (results/): fig4a_convergence_col, fig4b_grid_col, fig4_legend_col for 'grid'; the same
%   with '_col_dir' for 'direct'. main.tex includes the panels at width=0.48\columnwidth and the
%   legend strip at width=\columnwidth. Everything is drawn at twice the final size (preset
%   MA_FIG_PRESET = 'column' of fig_style.m), since Octave's qt toolkit does not render small
%   figures reliably; including at half the drawn width gives the final sizes.
%   The axis labels are shortened to fit the 1.3-in axes at 8 pt: 'Objective value (bps/Hz)' (the
%   text names (P3)) and 'Number of grid points' (the caption names Stage 1).
if nargin < 5 || isempty(variant), variant = 'grid'; end
direct = strcmpi(variant, 'direct');
sfx = '_col';  if direct, sfx = '_col_dir'; end
setenv('MA_FIG_PRESET', 'column');
cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));   %#ok<NASGU>
s = fig_style();  c = fig_palette();  k = s.scale;
col = {c.red, c.blue};  lab = {'8', '12'};
lw = s.lw;  ms = s.ms;
ylab = 'Objective value (bps/Hz)';
note = @(ax, x, y, iN) text(x, y, ['{\itN} = ' lab{iN}], 'Parent', ax, 'Color', col{iN}, ...
    'FontName', s.font, 'FontSize', s.fsLegend, 'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom');
assert(isequal(conv.Nlist(:).', [8 12]) && isequal(mm.Nlist(:).', [8 12]) && b8.N == 8 && b12.N == 12);
% ---------------- (a) objective value versus the number of iterations ----------------
iP = find(conv.Plist == 20);  K = 20;  it = 0:K;  im = 1:2:K+1;        % markers at 0, 2, ..., 20
ax = new_figure();
for iN = 1:2                                      % MM only (drawn first, below Algorithm 1)
    h = squeeze(mean(mm.histMM(iN, :, 1:K+1), 2)).';
    plot(ax, it, h, '--', 'Color', col{iN}, 'LineWidth', lw);
end
for iN = 1:2                                      % Algorithm 1
    h = squeeze(mean(conv.hist(iN, iP, :, 1:K+1), 3)).';
    plot(ax, it, h, '-', 'Color', col{iN}, 'LineWidth', lw);
    plot(ax, it(im), h(im), 'LineStyle', 'none', 'Marker', '^', 'Color', col{iN}, 'LineWidth', lw, ...
         'MarkerSize', ms, 'MarkerFaceColor', 'w');
    if direct, note(ax, 13, h(14) + 0.32, iN); end   % between the markers at 12 and 14
end
set(ax, 'XLim', [0 K], 'XTick', 0:5:K, 'YLim', [16 24], 'YTick', 16:2:24);
label_axes(ax, 'Number of iterations', ylab);
save_figure(['fig4a_convergence' sfx]);
% ---------------- (b) converged objective value versus the number of grid points ----------------
R = {b8, b12};  G = b8.G;  xl = [G(1) G(end)];  yl = [19 24];
assert(isequal(b8.G, b12.G) && all(G >= xl(1) & G <= xl(2)));
ax = new_figure();  set(ax, 'XScale', 'log');
for iN = 1:2                                      % MM-only reference lines
    v = mean(R{iN}.Fmm);
    plot(ax, xl, [v v], '--', 'Color', col{iN}, 'LineWidth', lw);
end
for iN = 1:2                                      % Algorithm 1
    a = mean(R{iN}.F, 2).';
    plot(ax, G, a, '-', 'Color', col{iN}, 'LineWidth', lw, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
    if direct                                     % between the markers at 289 and 1089
        xn = 10^2.75;  note(ax, xn, interp1(log10(G), a, log10(xn)) + 0.2, iN);
    end
end
set(ax, 'XLim', xl, 'XTick', 10.^(1:4), 'YLim', yl, 'YTick', yl(1):1:yl(2));
label_axes(ax, 'Number of grid points', ylab);
save_figure(['fig4b_grid' sfx]);
% ---------------- legend strip for both panels ----------------
if direct
    items = {{struct('color', [0 0 0], 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, 'name', 'Algorithm 1'), ...
              struct('color', [0 0 0], 'ls', '--', 'marker', 'none', 'lw', lw, 'ms', ms, 'name', 'MM only')}};
else
    items = cell(1, 2);
    for iN = 1:2
        items{1}{iN} = struct('color', col{iN}, 'ls', '-', 'marker', '^', 'lw', lw, 'ms', ms, ...
                              'name', ['Algorithm 1, {\itN} = ' lab{iN}]);
        items{2}{iN} = struct('color', col{iN}, 'ls', '--', 'marker', 'none', 'lw', lw, 'ms', ms, ...
                              'name', ['MM only, {\itN} = ' lab{iN}]);
    end
end
hL = numel(items)*s.legRow + 0.06*k;              % legend box height (drawn size)
H = hL + 2*0.02*k;  W = k*3.5;                    % strip: legend box and a thin white margin
ax = new_figure(W, H);
set(ax, 'Visible', 'off', 'Position', [0 0 W H]);
place_legend(ax, items, 'nc', 0, (H - hL)/2);
save_figure(['fig4_legend' sfx]);
end

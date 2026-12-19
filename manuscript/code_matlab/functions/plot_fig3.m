function plot_fig3(res, variant)
%PLOT_FIG3  Fig. 4: accuracy of the closed-form ergodic rates at the designs of the proposed
%   scheme, (a) versus the transmit SNR and (b) versus the Rician factor. Each panel shows
%   the ergodic sum rate of the LUs (blue, main.tex eq:Rm) and the ergodic wiretap sum rate of Eve
%   (red, eq:Re); hollow markers without lines: Monte Carlo simulation; lines: the approximations
%   eq:Rm and eq:Re of main.tex. R26 (2026-12-17): the legend names carry no equation numbers, which
%   appear only in the caption via \eqref, so renumbering main.tex requires no new figure.
%   R29 (2026-12-17): the legend uses the LaTeX interpreter, as in plot_fig4a/plot_fig4b.
%   res.vsP / res.vsK columns: [LU MC, LU closed form, Eve MC, Eve closed form, ...].
%   variant: '' (default; the files of main.tex) or 'gapnote' (rev-33 candidate for the author, not
%   used by main.tex): panel (b) additionally marks the gap of the LUs at the largest Rician factor
%   with a double arrow and its high-SNR limit M log2(N/(N-M)) of Section III-B; axes unchanged;
%   saved as fig3a/fig3b_..._gapnote. The limit is passed as res.luLimit (bps/Hz).
if nargin < 2 || isempty(variant), variant = ''; end
note = strcmpi(variant, 'gapnote');
s = fig_style();  c = fig_palette();
xl = {'Transmit SNR $P_{\mathrm{tot}}/\sigma^2$ (dB)', 'Rician factor $\kappa$ (dB)'};
data = {res.vsP, res.vsK};  xv = {res.Pvec, res.Kvec};
files = {'fig3a_accuracy_snr', 'fig3b_accuracy_kappa'};
ylims = {[0 40], [0 25]};  yt = {0:5:40, 0:5:25};
lu  = struct('name', 'LUs: Monte Carlo',  'color', c.blue, 'ls', 'none', 'marker', 'v',    'lw', 1.0, 'mfc', 'w');
luA = struct('name', 'LUs: approximation', 'color', c.blue, 'ls', '-',    'marker', 'none', 'lw', 1.0, 'mfc', 'w');
ev  = struct('name', 'Eve: Monte Carlo',  'color', c.red,  'ls', 'none', 'marker', '^',    'lw', 1.0, 'mfc', 'w');
evA = struct('name', 'Eve: approximation', 'color', c.red,  'ls', '--',   'marker', 'none', 'lw', 1.0, 'mfc', 'w');
for sweep = 1:2
    X = xv{sweep};  Y = data{sweep};
    ax = new_figure();
    plot_curve(ax, X, Y(:,2), luA);  plot_curve(ax, X, Y(:,1), lu);
    plot_curve(ax, X, Y(:,4), evA);  plot_curve(ax, X, Y(:,3), ev);
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{sweep}, 'YTick', yt{sweep});
    label_axes(ax, xl{sweep}, 'Ergodic sum rate (bps/Hz)');
    set([ax.XLabel, ax.YLabel], 'Interpreter', 'latex');
    if sweep == 1                                  % one-column legend in the empty upper-left area
        place_legend(ax, {{lu}, {luA}, {ev}, {evA}}, 'nw');
    else                                           % between the curves of the LUs and Eve
        place_legend(ax, {{lu}, {luA}, {ev}, {evA}}, 'sw', 0.05, 0.42);
    end
    fig = ancestor(ax, 'figure');                  % R29: LaTeX legend text, as in plot_fig4a/plot_fig4b
    set(findall(fig, 'Type', 'text'), 'Interpreter', 'latex');
    set(findall(fig, 'Type', 'legend'), 'Interpreter', 'latex');
    if note && sweep == 2                         % rev-33 candidate: gap of the LUs and its limit
        x0 = X(end) - 0.04*(X(end) - X(1));  y1 = Y(end, 2) + 0.12;  y2 = Y(end, 1) - 0.12;
        plot(ax, [x0 x0], [y1 y2], '-', 'Color', c.blue, 'LineWidth', 0.6);
        plot(ax, x0, y2, 'Marker', '^', 'MarkerSize', 3, 'MarkerFaceColor', c.blue, 'Color', c.blue, 'LineStyle', 'none');
        plot(ax, x0, y1, 'Marker', 'v', 'MarkerSize', 3, 'MarkerFaceColor', c.blue, 'Color', c.blue, 'LineStyle', 'none');
        text(ax, x0 + 0.2, Y(end, 2) - 1.4, {'LUs: gap $\rightarrow M \log_2(N/(N - M))$', ...
             sprintf('$= %.2f$ bps/Hz', res.luLimit)}, 'HorizontalAlignment', 'right', ...
             'VerticalAlignment', 'top', 'FontSize', s.fsLegend, 'Color', c.blue, ...
             'Interpreter', 'latex');
    end
    if note, save_figure([files{sweep} '_gapnote']); else, save_figure(files{sweep}); end
end
end

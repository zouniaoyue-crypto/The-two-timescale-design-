function plot_fig3(res, Psel)
%PLOT_FIG3  Fig. 3 of main.tex (rev-37, Section III-D): accuracy of the closed-form ergodic
%   rates for random feasible antenna positions, equal LU powers, and the AN power fraction
%   res.anFrac (fig3_accuracy.m). Two panels drawn with the preset 'pair' of fig_style.m, which
%   main.tex places side by side in one column at 0.48\columnwidth (as Fig. 4):
%     file fig3a_accuracy_lu : ergodic sum rate of the LUs (main.tex eq:Rm)
%     file fig3b_accuracy_eve: ergodic wiretap sum rate of Eve (main.tex eq:Re)
%   both versus kappa = kappa_m = kappa_e for the transmit SNRs Psel (default [10 20] dB).
%   Lines: closed-form approximations; hollow circles: Monte Carlo estimates. Color = SNR
%   (navy: 10 dB, red: 20 dB), labeled next to the curves in the same color (the label of the
%   upper curve above it, that of the lower curve below it, centered at kappa = 2.5 dB); the
%   legend below the curves has one black entry per line type (a four-entry legend would cover
%   the curves of the LUs). The legend names carry no equation numbers (main.tex cites the
%   equations in the caption).
if nargin < 2 || isempty(Psel), Psel = [10 20]; end
setenv('MA_FIG_PRESET', 'pair');
cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));
s = fig_style();  c = fig_palette();
col = {c.blue, c.red};
lw = 1.2;  ms = 5;                                % lines as in Fig. 4 (plot_fig4a.m)
X = res.Kvec;
qty   = {res.lu, res.eve};
files = {'fig3a_accuracy_lu', 'fig3b_accuracy_eve'};
ylab  = {'Ergodic sum rate (bps/Hz)', 'Ergodic wiretap sum rate (bps/Hz)'};
ylims = {[0 25], [0 4]};  ytk = {0:5:25, 0:1:4};
xLab = 2.5;                                       % kappa (dB) at which the SNR labels are centered
for k = 1:2
    ax = new_figure();
    lo = inf(1, numel(Psel));  hi = -inf(1, numel(Psel));
    for j = 1:numel(Psel)
        jj = find(res.Pvec == Psel(j), 1);
        assert(~isempty(jj), 'plot_fig3: SNR %g dB not in res.Pvec', Psel(j));
        Yj = [qty{k}(:, jj, 2), qty{k}(:, jj, 1)];   % closed form, Monte Carlo
        plot_curve(ax, X, Yj(:, 1), struct('color', col{j}, 'ls', '-', 'marker', 'none', 'lw', lw));
        plot_curve(ax, X, Yj(:, 2), struct('color', col{j}, 'ls', 'none', 'marker', 'o', 'lw', lw, 'ms', ms, 'mfc', 'w'));
        near = abs(X - xLab) <= 2.5 + 1e-9;           % the two Rician factors next to the label
        lo(j) = min(min(Yj(near, :)));  hi(j) = max(max(Yj(near, :)));
    end
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{k}, 'YTick', ytk{k});
    dy = 0.07*diff(ylims{k});
    [~, top] = max(hi);                               % upper curve: label above, lower curve: below
    for j = 1:numel(Psel)
        if j == top, y = hi(j) + dy;  va = 'bottom';  else, y = lo(j) - dy;  va = 'top'; end
        text(ax, xLab, y, sprintf('%d dB', Psel(j)), 'Color', col{j}, 'FontName', s.font, ...
             'FontSize', s.fsLegend, 'HorizontalAlignment', 'center', 'VerticalAlignment', va, ...
             'Interpreter', s.interp);
    end
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', ylab{k});
    items = {{struct('name', 'Approximation', 'color', c.black, 'ls', '-', 'marker', 'none', 'lw', lw)}, ...
             {struct('name', 'Monte Carlo', 'color', c.black, 'ls', 'none', 'marker', 'o', 'lw', lw, 'ms', ms, 'mfc', 'w')}};
    place_legend(ax, items, 'se', 0.05*s.scale, 0.05*s.scale);
    save_figure(files{k});
end
end

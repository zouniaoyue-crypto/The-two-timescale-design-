function plot_fig3(res, Psel)
%PLOT_FIG3  Fig. 3 of main.tex (Section III-D): accuracy of the closed-form ergodic rates for
%   random feasible antenna positions, equal LU powers, and the AN power fraction res.anFrac
%   (fig3_accuracy.m). Two panels drawn with the preset 'pair' of fig_style.m, which main.tex
%   places side by side in one column at 0.48\columnwidth (as Fig. 4):
%     file fig3a_accuracy_eve: ergodic wiretap sum rate of Eve (main.tex eq:Re)
%     file fig3b_accuracy_lu : ergodic sum rate of the LUs (main.tex eq:Rm)
%   both versus kappa = kappa_m = kappa_e for the transmit SNRs Psel (default [10 20] dB).
%   rev-38: Monte Carlo estimates are solid lines with hollow markers and the approximations are
%   dashed lines in the same color (10 dB: navy, squares; 20 dB: red, circles), so that each
%   approximation reads as an estimate of the Monte Carlo curve above or below it. The legend
%   (four entries, ordered as the curves from top to bottom) is placed below the curves of panel
%   (a) and applies to both panels; panel (b) has no legend (stated in the caption of main.tex).
%   Eve is panel (a) since rev-38 (before: (b)), so that the legend appears in the first panel.
if nargin < 2 || isempty(Psel), Psel = [10 20]; end
setenv('MA_FIG_PRESET', 'pair');
cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));
s = fig_style();  c = fig_palette();
col = {c.blue, c.red};  mk = {'s', 'o'};          % per SNR in Psel: color and Monte Carlo marker
lw = 1.2;  ms = 6;                                % line width as in Fig. 4 (plot_fig4a.m, plot_fig4b.m)
X = res.Kvec;
qty   = {res.eve, res.lu};
files = {'fig3a_accuracy_eve', 'fig3b_accuracy_lu'};
ylab  = {'Ergodic wiretap sum rate (bps/Hz)', 'Ergodic sum rate (bps/Hz)'};
ylims = {[0 4], [0 25]};  ytk = {0:1:4, 0:5:25};
for k = 1:2
    ax = new_figure();
    for j = 1:numel(Psel)
        jj = find(res.Pvec == Psel(j), 1);
        assert(~isempty(jj), 'plot_fig3: SNR %g dB not in res.Pvec', Psel(j));
        stA = struct('color', col{j}, 'ls', '--', 'marker', 'none', 'lw', lw);   % approximation
        plot_curve(ax, X, qty{k}(:, jj, 2), stA);
    end
    for j = 1:numel(Psel)
        jj = find(res.Pvec == Psel(j), 1);
        stM = struct('color', col{j}, 'ls', '-', 'marker', mk{j}, 'lw', lw, 'ms', ms, 'mfc', 'w');   % Monte Carlo
        plot_curve(ax, X, qty{k}(:, jj, 1), stM);
    end
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{k}, 'YTick', ytk{k});
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', ylab{k});
    if k == 1
        items = cell(1, 2*numel(Psel));
        for j = numel(Psel):-1:1                      % highest SNR first (top curves first)
            r = 2*(numel(Psel) - j);
            items{r + 1} = {struct('name', sprintf('Monte Carlo, %d dB', Psel(j)), 'color', col{j}, ...
                                   'ls', '-', 'marker', mk{j}, 'lw', lw, 'ms', ms, 'mfc', 'w')};
            items{r + 2} = {struct('name', sprintf('Approximation, %d dB', Psel(j)), 'color', col{j}, ...
                                   'ls', '--', 'marker', 'none', 'lw', lw)};
        end
        place_legend(ax, items, 'se', 0.05*s.scale, 0.05*s.scale);
    end
    save_figure(files{k});
end
end

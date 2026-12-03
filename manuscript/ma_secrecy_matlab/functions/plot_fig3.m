function plot_fig3(res)
%PLOT_FIG3  Fig. 4: accuracy of the closed-form ergodic rates at the designs of the proposed
%   scheme, (a) versus the transmit SNR and (b) versus the Rician factor. Each panel shows
%   the ergodic sum rate of the LUs (blue, main.tex eq:Rm) and the ergodic wiretap sum rate of Eve
%   (red, eq:Re); hollow markers without lines: Monte Carlo simulation; lines: approximations (20) and (30)
%   of main.tex (rev-23, V-11; rev-27: (19)/(29) -> (20)/(30) after the new eq:ue; update if main.tex is renumbered).
%   rev-29: legend names 'LUs: simulation', 'LUs: approximation (20)', 'Eve: simulation', and
%   'Eve: approximation (30)' (the panels keep the sweep grouping, option A2 of review/rev29_plan.txt).
%   res.vsP / res.vsK columns: [LU MC, LU closed form, Eve MC, Eve closed form, ...].
s = fig_style();  c = fig_palette();
xl = {'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)', 'Rician factor {\it\kappa} (dB)'};
data = {res.vsP, res.vsK};  xv = {res.Pvec, res.Kvec};
files = {'fig3a_accuracy_snr', 'fig3b_accuracy_kappa'};
ylims = {[0 40], [0 25]};  yt = {0:5:40, 0:5:25};
lu  = struct('name', 'LUs: simulation',   'color', c.blue, 'ls', 'none', 'marker', 's',    'lw', 1.0, 'mfc', 'w');
luA = struct('name', 'LUs: approximation (20)', 'color', c.blue, 'ls', '-',    'marker', 'none', 'lw', 1.0, 'mfc', 'w');
ev  = struct('name', 'Eve: simulation',   'color', c.red,  'ls', 'none', 'marker', '^',    'lw', 1.0, 'mfc', 'w');
evA = struct('name', 'Eve: approximation (30)', 'color', c.red,  'ls', '--',   'marker', 'none', 'lw', 1.0, 'mfc', 'w');
for sweep = 1:2
    X = xv{sweep};  Y = data{sweep};
    ax = new_figure();
    plot_curve(ax, X, Y(:,2), luA);  plot_curve(ax, X, Y(:,1), lu);
    plot_curve(ax, X, Y(:,4), evA);  plot_curve(ax, X, Y(:,3), ev);
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{sweep}, 'YTick', yt{sweep});
    label_axes(ax, xl{sweep}, 'Ergodic sum rate (bps/Hz)');
    if sweep == 1                                  % one-column legend in the empty upper-left area
        place_legend(ax, {{lu}, {luA}, {ev}, {evA}}, 'nw');
    else                                           % between the curves of the LUs and Eve
        place_legend(ax, {{lu}, {luA}, {ev}, {evA}}, 'sw', 0.05, 0.42);
    end
    save_figure(files{sweep});
end
end

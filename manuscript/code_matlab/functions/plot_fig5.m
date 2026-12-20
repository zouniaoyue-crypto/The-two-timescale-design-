function plot_fig5(res, supp)
%PLOT_FIG5  Fig. 5 of main.tex (rev-38: a single-column figure): ESSR versus the transmit SNR
%   for the schemes in main_schemes.m (five since rev-38), with the two-column legend of
%   scheme_legend_rows.m (MA schemes | fixed arrays) inside the axes; file fig5_essr_snr.
%   rev-39 (author choice F2): only 10-30 dB are drawn (the stored results also hold 0 and
%   5 dB), with the y-axis 8-34 bps/Hz, which separates the curves about 35% more than 0-35.
%   rev-38: the former Fig. 5(b) (optimized AN power fraction q/P_tot versus the SNR) was removed
%   from main.tex; the optimized AN power fractions at 20 dB are the stars of Fig. 6
%   (plot_an_fraction.m). With supp = true, the former Fig. 5(b) is drawn as the supplementary
%   file supp_an_fraction_snr (not in main.tex).
if nargin < 2 || isempty(supp), supp = false; end
xl = 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)';
keys = main_schemes();
in = res.values >= 10;                                       % rev-39: 10-30 dB
[Y, keysA] = pick_schemes(res, 'essr', keys);
ax = plot_schemes(res.values(in), Y(in, :), keysA);
label_axes(ax, xl, 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', [10 30], 'XTick', 10:5:30, 'YLim', [8 34], 'YTick', 10:5:30);   % rev-39: F2
place_legend(ax, scheme_legend_rows(keysA), 'nw');
save_figure('fig5_essr_snr');
if ~supp, return; end
[Y, keysB] = pick_schemes(res, 'anfrac', keys);              % supplementary (former Fig. 5(b))
ax = plot_schemes(res.values, Y, keysB);
label_axes(ax, xl, 'AN power fraction {\itq}/{\itP}_{tot}');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 0.7], 'YTick', 0:0.1:0.7);
place_legend(ax, scheme_legend_rows(keysB), 'nw');
save_figure('supp_an_fraction_snr');
end

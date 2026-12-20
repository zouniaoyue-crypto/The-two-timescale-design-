function plot_fig5(res)
%PLOT_FIG5  Fig. 5: (a) ESSR and (b) optimized AN power fraction q/P_tot versus the transmit
%   SNR for the schemes in main_schemes.m (six since rev-37), each panel with a one-column legend
%   inside the axes. rev-37 (decision B3): main.tex places the two 3.5-in panels side by side at
%   their design size in a two-column figure (\columnwidth each), and the ESSR versus the AN power
%   fraction is a separate one-column figure (Fig. 6, plot_an_fraction.m), so that all text is
%   printed at 9/8 pt and the six-row legends fit without covering the curves.
xl = 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)';
keys = main_schemes();

% (a) ESSR
[Y, keysA] = pick_schemes(res, 'essr', keys);
ax = plot_schemes(res.values, Y, keysA);
label_axes(ax, xl, 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 35], 'YTick', 0:5:35);   % rev-33: max 32 bps/Hz
place_legend(ax, legend_rows(cellfun(@scheme_style, keysA, 'UniformOutput', false), 1), 'nw');
save_figure('fig5a_essr_snr');

% (b) AN power fraction
[Y, keysB] = pick_schemes(res, 'anfrac', keys);
ax = plot_schemes(res.values, Y, keysB);
st = cellfun(@scheme_style, keysB, 'UniformOutput', false);
rows = legend_rows(st, 1);
label_axes(ax, xl, 'AN power fraction {\itq}/{\itP}_{tot}');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 0.7], 'YTick', 0:0.1:0.7);
place_legend(ax, rows, 'nw');
save_figure('fig5b_an_fraction');
end

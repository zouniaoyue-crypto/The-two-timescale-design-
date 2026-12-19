function plot_fig5(res)
%PLOT_FIG5  Fig. 5: (a) ESSR and (b) optimized AN power fraction q/P_tot versus the transmit
%   SNR for the schemes in main_schemes.m, each panel with a one-column legend inside the axes.
xl = 'Transmit SNR $P_{\mathrm{tot}}/\sigma^2$ (dB)';
keys = main_schemes();

% (a) ESSR
[Y, keysA] = pick_schemes(res, 'essr', keys);
ax = plot_schemes(res.values, Y, keysA);
label_axes(ax, xl, 'Ergodic secrecy sum rate (bps/Hz)');
set([ax.XLabel, ax.YLabel], 'Interpreter', 'latex');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 35], 'YTick', 0:5:35);   % rev-33: max 32 bps/Hz
place_legend(ax, legend_rows(cellfun(@scheme_style, keysA, 'UniformOutput', false), 1), 'nw');
fig = ancestor(ax, 'figure');                  % R29: LaTeX legend text, as in plot_fig4a/plot_fig4b
set(findall(fig, 'Type', 'text'), 'Interpreter', 'latex');
set(findall(fig, 'Type', 'legend'), 'Interpreter', 'latex');
save_figure('fig5a_essr_snr');

% (b) AN power fraction
[Y, keysB] = pick_schemes(res, 'anfrac', keys);
ax = plot_schemes(res.values, Y, keysB);
st = cellfun(@scheme_style, keysB, 'UniformOutput', false);
rows = legend_rows(st, 1);
label_axes(ax, xl, 'AN power fraction $q/P_{\mathrm{tot}}$');
set([ax.XLabel, ax.YLabel], 'Interpreter', 'latex');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 0.7], 'YTick', 0:0.1:0.7);
place_legend(ax, rows, 'nw');
fig = ancestor(ax, 'figure');                  % R29: LaTeX legend text, as in plot_fig4a/plot_fig4b
set(findall(fig, 'Type', 'text'), 'Interpreter', 'latex');
set(findall(fig, 'Type', 'legend'), 'Interpreter', 'latex');
save_figure('fig5b_an_fraction');
end

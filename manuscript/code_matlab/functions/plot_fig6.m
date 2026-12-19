function plot_fig6(res, ~)
%PLOT_FIG6  Supplementary figure (removed from main.tex in rev-27; its numbers are quoted in the
%   text of Section V-C): ESSR versus the transmit SNR for the
%   proposed design and the FPA with the power allocation of Section IV-A and with equal power
%   on the M confidential signals and the AN (res of fig5_snr.m, keys of pa_schemes.m, all with
%   steered AN), file fig6_essr_power_eq. The former Fig. 6(b) (without AN) was removed in
%   rev-27. The y-axis extends to 40 bps/Hz (as in Fig. 5(a)), so that the legend clears the
%   curves.
xl = 'Transmit SNR $P_{\mathrm{tot}}/\sigma^2$ (dB)';
keys = pa_schemes();
x = res.values;
Y = zeros(numel(x), numel(keys));
for k = 1:numel(keys)
    j = find(strcmp(res.schemes, keys{k}), 1);
    if isempty(j), error('plot_fig6: scheme %s not found', keys{k}); end
    Y(:, k) = res.essr(:, j);
end
ax = plot_schemes(x, Y, keys);
label_axes(ax, xl, 'ESSR (bps/Hz)');
set(ax.XLabel, 'Interpreter', 'latex');
set(ax, 'XLim', [x(1) x(end)], 'XTick', x, 'YLim', [0 40], 'YTick', 0:5:40);
items = cellfun(@scheme_style, keys, 'UniformOutput', false);
place_legend(ax, legend_rows(items, 1), 'nw');
save_figure('fig6_essr_power_eq');
end

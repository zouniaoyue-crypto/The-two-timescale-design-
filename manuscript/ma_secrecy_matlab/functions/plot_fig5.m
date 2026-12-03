function plot_fig5(res, limKeys)
%PLOT_FIG5  Fig. 5: (a) ESSR and (b) optimized AN power fraction versus the transmit SNR
%   for the schemes in main_schemes.m, each panel with a one-column legend (four rows)
%   inside the axes (rev-14: the inset of (a) is removed). Panel (b) also shows the
%   high-SNR prediction 1 - alpha* of the AN power fraction (eq. (35) of main.tex since rev-27,
%   an_highsnr.m) for the design at the highest SNR, i.e., the predicted saturation
%   level, as a thin dotted horizontal line over the whole axis in the color of the
%   scheme (explained in the caption, no legend entry). Since rev-17, only the prediction
%   of the proposed design is drawn by default (limKeys = {'MA_ean'} since rev-27); the predictions of
%   the other schemes are quoted in the text. The equal-power schemes of Fig. 6 are
%   plotted by plot_fig6.m.
if nargin < 2 || isempty(limKeys), limKeys = {'MA_ean'}; end
xl = 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)';
keys = main_schemes();
s = fig_style();
% (a) ESSR
[Y, keysA] = pick_schemes(res, 'essr', keys);
ax = plot_schemes(res.values, Y, keysA);
label_axes(ax, xl, 'ESSR (bps/Hz)');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 40], 'YTick', 0:5:40);
place_legend(ax, legend_rows(cellfun(@scheme_style, keysA, 'UniformOutput', false), 1), 'nw');
save_figure('fig5a_essr_snr');
% (b) AN power fraction
[Y, keysB] = pick_schemes(res, 'anfrac', keys);
ax = plot_schemes(res.values, Y, keysB);
st = cellfun(@scheme_style, keysB, 'UniformOutput', false);
rows = legend_rows(st, 1);
if isfield(res, 'anpred')
    [P, keysP] = pick_schemes(res, 'anpred', limKeys);   % predictions for the designs at 30 dB
    xr = res.values([1 end]);                            % asymptotes over the whole axis
    for k = 1:numel(keysP)                               % dotted, in the color of each scheme
        sk = scheme_style(keysP{k});
        plot(ax, xr, P(end, k)*[1 1], 'LineStyle', ':', 'Color', sk.color, 'LineWidth', 1.0);
    end
end
label_axes(ax, xl, 'AN power fraction');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 0.6], 'YTick', 0:0.1:0.6);   % rev-27: max fraction 0.36
place_legend(ax, rows, 'nw');
save_figure('fig5b_an_fraction');
end

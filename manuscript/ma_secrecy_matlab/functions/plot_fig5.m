function plot_fig5(res, limKeys)
%PLOT_FIG5  Fig. 5: (a) ESSR and (b) optimized AN power fraction versus the transmit SNR
%   for the schemes in main_schemes.m, each panel with a one-column legend inside the axes.
%   Panel (b) also marks the high-SNR limit 1 - alpha* of the AN power fraction (eq. (35) of
%   main.tex, an_highsnr.m, res.anpred) evaluated at the optimized positions of each scheme
%   at the same SNR, as crosses in the color of the scheme at the SNRs in hiSNR (rev-29: all
%   four schemes at 20, 25, and 30 dB, explained by one black legend entry; before rev-29,
%   a dotted horizontal line for the proposed design only, explained in the caption).
%   limKeys: schemes whose limits are marked (default: all schemes of the figure).
if nargin < 2 || isempty(limKeys), limKeys = main_schemes(); end
hiSNR = [20 25 30];                                     % high-SNR regime (dB)
star = char([226 139 134]);  minus = char([226 136 146]);  % UTF-8 of U+22C6 and U+2212
xl = 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)';
keys = main_schemes();
s = fig_style();  c = fig_palette();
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
    [P, keysP] = pick_schemes(res, 'anpred', limKeys);
    iHi = find(ismember(res.values, hiSNR));
    limSt = struct('name', ['High-SNR limit 1 ' minus ' {\it\alpha}^{' star '} by (35)'], ...
                   'color', c.black, 'ls', 'none', 'marker', 'x', 'lw', 1.0, 'mfc', 'none', 'ms', s.ms + 1);
    for k = numel(keysP):-1:1                            % crosses in the color of each scheme
        sk = scheme_style(keysP{k});
        sk = setfield(limSt, 'color', sk.color);
        plot_curve(ax, res.values(iHi), P(iHi, k), sk);
    end
    rows = legend_rows([st, {limSt}], 1);
end
label_axes(ax, xl, 'AN power fraction');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 0.6], 'YTick', 0:0.1:0.6);   % rev-27: max fraction 0.36
place_legend(ax, rows, 'nw');
save_figure('fig5b_an_fraction');
end

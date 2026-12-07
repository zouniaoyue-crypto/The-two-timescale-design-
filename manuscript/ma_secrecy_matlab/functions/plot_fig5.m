function plot_fig5(res)
%PLOT_FIG5  Fig. 5: (a) ESSR and (b) optimized AN power fraction q/P_tot versus the transmit
%   SNR for the schemes in main_schemes.m, each panel with a one-column legend inside the axes.
%   rev-30 (decision D3): panel (b) shows the high-SNR approximation 1 - alpha* of the AN power
%   fraction (eq:alphastar of main.tex, numbered (34) since rev-30; an_highsnr.m, res.anpred)
%   for the proposed design only, as a thin red dotted line over the whole SNR axis at its
%   value for the positions optimized at the highest SNR (30 dB), drawn below the curves
%   (rev-29 marked all four schemes with crosses at 20, 25, and 30 dB).
xl = 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)';
keys = main_schemes();
s = fig_style();  c = fig_palette();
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
if isfield(res, 'anpred')                               % rev-30: proposed design only, as a line
    P = res.anpred(:, strcmp(res.schemes, 'MA_ean'));
    yHi = P(end);                                        % 1 - alpha* at the highest SNR
    apSt = struct('name', 'Proposed: high-SNR approx. (34)', 'color', c.red, 'ls', ':', ...
                  'marker', 'none', 'lw', 0.8, 'mfc', 'none');
    h = plot_curve(ax, res.values([1 end]), [yHi yHi], apSt);
    ch = get(ax, 'Children');  set(ax, 'Children', [ch(ch ~= h); h]);   % below the curves
    rows = legend_rows([st, {apSt}], 1);
end
label_axes(ax, xl, 'AN power fraction {\itq}/{\itP}_{tot}');
set(ax, 'XLim', [res.values(1) res.values(end)], 'XTick', res.values, 'YLim', [0 0.7], 'YTick', 0:0.1:0.7);   % max fraction 0.36; the five-row legend needs the range up to 0.7 (rev-33: 0.6 lets it touch the FPA marker at 20 dB)
place_legend(ax, rows, 'nw');
save_figure('fig5b_an_fraction');
end

function sv_plot()
%SV_PLOT  Figures of the simulation-verification document (sim_verification.tex; not in
%   main.tex). The comparison figures of main.tex (Figs. 5, 7 and 8) are redrawn with
%     - the MA with steered AN ('MA_ean', sv_two_timescale.m), on the same drops as the
%       stored curves of main.tex, and
%     - the single-stage (instantaneous-CSI) design (sv_single_stage.m) as an upper bound,
%       black solid line without markers, in the ESSR figures only (not in Fig. 5(b): the AN
%       power fraction is not a performance measure),
%   and a robustness figure versus the AoD error of Eve at the BS is added (sv_aod.mat).
%   Writes results/sv_*.png. Run with the qt toolkit: xvfb-run -a octave --no-gui --eval sv_plot
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
keys = {'MA_full', 'MA_ean', 'MA_rate', 'FPA_ean', 'FPA_full'};
xlP = 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)';
% Fig. 5(a) and 5(b): versus the transmit SNR
f5 = load_results('fig5_snr');  s5 = load_results('sv_fig5');
ub = cat_ub({'sv_ub_fig5lo', 'sv_ub_fig5hi'}, f5.values);
draw(f5.values, combine(f5, s5, keys, 'essr'), keys, ub, xlP, 'ESSR (bps/Hz)', 5, 'nw', 'sv_fig5a_essr_snr', [0 NaN]);
draw(f5.values, combine(f5, s5, keys, 'anfrac'), keys, [], xlP, 'AN power fraction', 0.1, 'nw', 'sv_fig5b_an_fraction', [0 0.8]);
% Fig. 7(a): versus the side length of the movable region
r = load_results('fig7_region');  s = load_results('sv_fig7a');
ub = cat_ub({'sv_ub_fig7a'}, r.values);
draw(r.values, combine(r, s, keys, 'essr'), keys, ub, 'Side length of the movable region {\itA}/{\it\lambda}', ...
     'ESSR (bps/Hz)', 2, 'nw', 'sv_fig7a_essr_region', [14 NaN]);
% Fig. 7(b): versus the number of antennas
r = load_results('extra_num_antennas');  s = load_results('sv_fig7b');
ub = cat_ub({'sv_ub_fig7b'}, r.values);
draw(r.values, combine(r, s, keys, 'essr'), keys, ub, 'Number of antennas {\itN}', 'ESSR (bps/Hz)', 2, 'se', ...
     'sv_fig7b_essr_antennas', [6 NaN]);
% Fig. 8(a): versus the number of LUs
r = load_results('extra_num_users');  s = load_results('sv_fig8a');
ub = cat_ub({'sv_ub_fig8a'}, r.values);
draw(r.values, combine(r, s, keys, 'essr'), keys, ub, 'Number of LUs {\itM}', 'ESSR (bps/Hz)', 5, 'nw', ...
     'sv_fig8a_essr_users', [0 NaN]);
% Fig. 8(b): versus the Rician factor of Eve
r = load_results('fig8_rician_b');  s = load_results('sv_fig8b');
ub = cat_ub({'sv_ub_fig8b'}, r.values);
draw(r.values, combine(r, s, keys, 'essr'), keys, ub, 'Rician factor of Eve {\it\kappa}_e (dB)', 'ESSR (bps/Hz)', 2, ...
     'sw', 'sv_fig8b_essr_kappae', [10 NaN]);
% robustness: versus the AoD error of Eve at the BS (designs for the erroneous AoD)
r = load_results('sv_aod');
draw(r.values, combine(r, r, keys, 'essr'), keys, [], 'AoD error of Eve at the BS (rad)', 'ESSR (bps/Hz)', 2, ...
     'sw', 'sv_fig9_essr_aod_error', [10 NaN]);
end

% ------------------------------------------------------------------------------------------
function Y = combine(resMain, resSV, keys, field)
% columns in the order of keys: from the stored sweep of main.tex if available, else from
% the verification sweep (same values and drops)
assert(isequal(resMain.values(:), resSV.values(:)), 'sweep values differ');
Y = nan(numel(resMain.values), numel(keys));
for k = 1:numel(keys)
    j = find(strcmp(resMain.schemes, keys{k}), 1);
    if ~isempty(j) && ~all(isnan(resMain.(field)(:, j)))
        Y(:, k) = resMain.(field)(:, j);
    else
        j = find(strcmp(resSV.schemes, keys{k}), 1);
        assert(~isempty(j), 'scheme %s missing', keys{k});
        Y(:, k) = resSV.(field)(:, j);
    end
end
end

function ub = cat_ub(names, values)
% mean ESSR of the single-stage design (better AN type per drop) for the given values
v = [];  y = [];
for i = 1:numel(names)
    r = load_results(names{i});
    if isempty(r), continue; end
    v = [v, r.values(:).'];  y = [y, mean(r.essrUB, 2).'];     %#ok<AGROW>
end
ub = nan(size(values));
for i = 1:numel(values)
    j = find(abs(v - values(i)) < 1e-9, 1);
    if ~isempty(j), ub(i) = y(j); end
end
if all(isnan(ub)), ub = []; end
end

function draw(x, Y, keys, ub, xl, yl, ystep, where, name, ylim)
st = cellfun(@scheme_style, keys, 'UniformOutput', false);
ax = new_figure();
items = st;
if ~isempty(ub)
    su = scheme_style('UB_single');
    plot_curve(ax, x, ub, su);                     % bottom layer
    items{end+1} = su;
    Y = [Y, ub(:)];
end
for k = numel(keys):-1:1                           % proposed design on top
    plot_curve(ax, x, Y(:, k), st{k});
end
ymax = max(Y(:));
if isnan(ylim(2)), ylim(2) = ystep*ceil((ymax + 0.15*(ymax - ylim(1)))/ystep); end
label_axes(ax, xl, yl);
set(ax, 'XLim', [x(1) x(end)], 'XTick', x, 'YLim', ylim, 'YTick', ylim(1):ystep:ylim(2));
place_legend(ax, legend_rows(items, 1), where);
save_figure(name);
close all;
end

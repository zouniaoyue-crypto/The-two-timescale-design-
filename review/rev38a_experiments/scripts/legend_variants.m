% rev-38a item 6: legend naming and layout variants on Figs. 5(a) and 9 (five schemes, RAP removed)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  R = '/tmp/claude-0/s/991760004660/scratchpad/rev38';
addpath(CM);  addpath(fullfile(CM, 'functions'));
setenv('MA_RESULTS_DIR', fullfile(R, 'leg'));
ld = @(f) getfield(load(fullfile(CM, 'results', [f '.mat'])), 'res');
f5 = ld('fig5_snr');  f9 = ld('fig8_rician_b');
keys = {'MA_ean', 'MA_full', 'MA_rate_ean', 'AS_ean', 'FPA_ean'};
names = struct();
names.L0 = {'Proposed', 'MA with isotropic AN', 'Rate-oriented MA', 'AS', 'FPA'};
names.L1 = {'Proposed', 'Isotropic-AN MA', 'Rate-oriented MA', 'AS', 'FPA'};
names.L4 = {'Proposed design', 'Isotropic-AN MA', 'Rate-oriented MA', 'AS', 'FPA'};
variants = {'L0', 'L0', 1; 'L1', 'L1', 1; 'L2', 'L0', 2; 'L3', 'L1', 2; 'L4', 'L4', 2};
for v = 1:size(variants, 1)
    nm = names.(variants{v, 2});  layout = variants{v, 3};
    st = cellfun(@scheme_style, keys, 'UniformOutput', false);
    for k = 1:5, st{k}.name = nm{k}; end
    if layout == 1, rows = legend_rows(st, 1); else, rows = {{st{1}, st{4}}, {st{2}, st{5}}, {st{3}, []}}; end
    % Fig. 5(a)
    [Y, kk] = pick_schemes(f5, 'essr', keys);
    ax = plot_schemes(f5.values, Y, kk, nm);
    label_axes(ax, 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)', 'Ergodic secrecy sum rate (bps/Hz)');
    set(ax, 'XLim', [0 30], 'XTick', 0:5:30, 'YLim', [0 35], 'YTick', 0:5:35);
    place_legend(ax, rows, 'nw');  save_figure(['fig5a_' variants{v, 1}]);  close all;
    % Fig. 9
    [Y, kk] = pick_schemes(f9, 'essr', keys);
    ax = plot_schemes(f9.values, Y, kk, nm);
    label_axes(ax, 'Rician factor of Eve {\it\kappa}_e (dB)', 'Ergodic secrecy sum rate (bps/Hz)');
    set(ax, 'XLim', [-10 20], 'XTick', -10:5:20, 'YLim', [12 24], 'YTick', 12:2:24);
    place_legend(ax, rows, 'se');  save_figure(['fig9_' variants{v, 1}]);  close all;
end
disp('LEG DONE');

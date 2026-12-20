% rev-38a item 6: L4 legend on Figs. 7 and 8 (five schemes, RAP removed)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  R = '/tmp/claude-0/s/991760004660/scratchpad/rev38';
addpath(CM);  addpath(fullfile(CM, 'functions'));
setenv('MA_RESULTS_DIR', fullfile(R, 'leg'));
ld = @(f) getfield(load(fullfile(CM, 'results', [f '.mat'])), 'res');
fA = ld('fig7_region');  fN = ld('extra_num_antennas');
keys = {'MA_ean', 'MA_full', 'MA_rate_ean', 'AS_ean', 'FPA_ean'};
nm = {'Proposed design', 'Isotropic-AN MA', 'Rate-oriented MA', 'AS', 'FPA'};
st = cellfun(@scheme_style, keys, 'UniformOutput', false);
for k = 1:5, st{k}.name = nm{k}; end
rows = {{st{1}, st{4}}, {st{2}, st{5}}, {st{3}, []}};
[Y, kk] = pick_schemes(fA, 'essr', keys);  ax = plot_schemes(fA.values, Y, kk, nm);
label_axes(ax, 'Side length of the movable region {\itA}/{\it\lambda}', 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', fA.values([1 end]), 'XTick', fA.values, 'YLim', [16 26], 'YTick', 16:2:26);
place_legend(ax, rows, 'nw');  save_figure('fig7_L4');  close all;
[Y, kk] = pick_schemes(fN, 'essr', keys);  ax = plot_schemes(fN.values, Y, kk, nm);
label_axes(ax, 'Number of antennas {\itN}', 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', fN.values([1 end]), 'XTick', fN.values, 'YLim', [10 26], 'YTick', 10:2:26);
place_legend(ax, rows, 'se');  save_figure('fig8_L4');  close all;
disp('L78 DONE');

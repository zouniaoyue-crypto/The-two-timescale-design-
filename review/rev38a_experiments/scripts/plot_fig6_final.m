CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  R = '/tmp/claude-0/s/991760004660/scratchpad/rev38';
addpath(CM);  addpath(fullfile(CM, 'functions'));  setenv('MA_RESULTS_DIR', fullfile(R, 'leg'));
res = getfield(load(fullfile(CM, 'results', 'fig6_an_fraction.mat')), 'res');
keys = {'MA_ean', 'MA_full', 'MA_rate_ean', 'AS_ean', 'FPA_ean'};  nm = {'Proposed design', 'Isotropic-AN MA', 'Rate-oriented MA', 'AS', 'FPA'};
c = fig_palette();  idx = cellfun(@(k) find(strcmp(res.schemes, k), 1), keys);
ax = new_figure();  onGrid = abs(res.fr/0.1 - round(res.fr/0.1)) < 1e-9;  st = cell(1, 5);
for k = 5:-1:1
    st{k} = scheme_style(keys{k});  st{k}.name = nm{k};
    a = st{k};  a.marker = 'none';  b = st{k};  b.ls = 'none';
    plot_curve(ax, res.fr, res.essr(:, idx(k)), a);  plot_curve(ax, res.fr(onGrid), res.essr(onGrid, idx(k)), b);
end
for k = 5:-1:1
    o = struct('name', '', 'color', st{k}.color, 'ls', 'none', 'marker', 'p', 'lw', 0.5, 'mfc', st{k}.color, 'ms', 10, 'mec', [1 1 1]);
    plot_curve(ax, res.opt(1, idx(k)), res.opt(2, idx(k)), o, 'MarkerEdgeColor', [1 1 1], 'LineWidth', 0.5);
end
label_axes(ax, 'AN power fraction {\itq}/{\itP}_{tot}', 'Ergodic secrecy sum rate (bps/Hz)');
set(ax, 'XLim', [0 0.8], 'XTick', 0:0.1:0.8, 'YLim', [4 24], 'YTick', 4:4:24);
place_legend(ax, {{st{1}, st{4}}, {st{2}, st{5}}, {st{3}, []}}, 'se');
save_figure('fig6_final_L4');  close all;  disp('F6 DONE');

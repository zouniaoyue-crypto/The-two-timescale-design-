CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));  addpath('/tmp/claude-0/s/991760004660/scratchpad/rev41a');
C = load(fullfile(CM, 'results', 'fig4_convergence.mat'));  A = load(fullfile(CM, 'results', 'fig4a_mm_only.mat'));
R5 = load_results('fig5_snr');
setenv('MA_RESULTS_DIR', '/tmp/claude-0/s/991760004660/scratchpad/rev41a/fig');
plot_fig4a_K(C.res, A.res, 50, 'f4a_K50');  close all;
V = {'eq_both', {'MA_ean', 'MA_full', 'MA_rate_ean', 'MA_eq_ean', 'AS_ean', 'FPA_ean', 'FPA_eq_ean'}; ...
     'eq_ma',   {'MA_ean', 'MA_eq_ean', 'MA_full', 'MA_rate_ean', 'AS_ean', 'FPA_ean'}};
for v = 1:size(V, 1)
    keys = V{v, 2};  in = R5.values >= 10;
    r = R5;  r.values = R5.values(in);  r.essr = R5.essr(in, :);
    [Y, kk] = pick_schemes(r, 'essr', keys);
    nm = cellfun(@(k) getfield(scheme_style(k), 'name'), kk, 'UniformOutput', false);
    nm(strcmp(kk, 'MA_eq_ean')) = {'Equal-power MA'};  nm(strcmp(kk, 'FPA_eq_ean')) = {'Equal-power FPA'};
    ax = plot_schemes(r.values, Y, kk, nm);
    label_axes(ax, 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)', 'Ergodic secrecy sum rate (bps/Hz)');
    set(ax, 'XLim', [10 30], 'XTick', 10:5:30, 'YLim', [8 34], 'YTick', 10:5:30);
    rows = scheme_legend_rows(kk);
    for i = 1:numel(rows), for j = 1:numel(rows{i}), if ~isempty(rows{i}{j}), k = find(strcmp(kk, ''), 1); end, end, end
    st = cellfun(@scheme_style, kk, 'UniformOutput', false);  for i = 1:numel(st), st{i}.name = nm{i}; end
    isMA = strncmp(kk, 'MA_', 3);  L = st(isMA);  R = st(~isMA);  nr = max(numel(L), numel(R));  rows = cell(1, nr);
    for i = 1:nr, rows{i} = {[], []}; if i <= numel(L), rows{i}{1} = L{i}; end; if i <= numel(R), rows{i}{2} = R{i}; end; end
    place_legend(ax, rows, 'nw');
    save_figure(['f5_' V{v, 1}]);  close all;
end
disp('F5EQ DONE');

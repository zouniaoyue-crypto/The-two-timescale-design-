CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));
o = '/tmp/claude-0/s/991760004660/scratchpad/rev41a/';  setenv('MA_RESULTS_DIR', [o 'fig']);
s = load([o 'out/grid_all.mat']);  keys = s.sch;  A = s.Avals;  D = size(s.F, 4);
Fm = mean(s.F, 4);                                          % A x step x scheme
% (a) objective versus A: lambda/10 = scheme style, lambda/4 = filled markers on top
ax = new_figure();
for k = numel(keys):-1:1
    st = scheme_style(keys{k});  plot_curve(ax, A, Fm(:, 1, k), st);
    st2 = st;  st2.ls = 'none';  st2.mfc = st.color;  plot_curve(ax, A, Fm(:, 2, k), st2);
end
label_axes(ax, 'Side length of the movable region {\itA}/{\it\lambda}', 'Objective value of (P3) (bps/Hz)');
set(ax, 'XLim', [1.5 6], 'XTick', A, 'YLim', [14 24], 'YTick', 14:2:24);
items = cellfun(@scheme_style, keys, 'UniformOutput', false);
fill4 = items{1};  fill4.name = 'Filled: {\it\lambda}/4 grid';  fill4.color = [0 0 0];  fill4.ls = 'none';  fill4.mfc = [0 0 0];  fill4.marker = 'o';
place_legend(ax, legend_rows([items, {fill4}], 1), 'se');
save_figure('grid_a');
% (b) F(lambda/10) - F(lambda/4): mean and 95% interval over the drops
ax = new_figure();  hold(ax, 'on');
plot(ax, [1 6.5], [0 0], '-', 'Color', [0.6 0.6 0.6], 'LineWidth', 0.5);
off = [-0.08 0 0.08];
for k = 1:numel(keys)
    st = scheme_style(keys{k});  d = squeeze(s.F(:, 1, k, :) - s.F(:, 2, k, :));
    m = mean(d, 2);  e = 1.96*std(d, 0, 2)/sqrt(D);
    for a = 1:numel(A), plot(ax, A(a) + off(k)*[1 1], m(a) + e(a)*[-1 1], '-', 'Color', st.color, 'LineWidth', 0.8); end
    st2 = st;  st2.ls = 'none';  plot_curve(ax, A + off(k), m, st2);
end
label_axes(ax, 'Side length of the movable region {\itA}/{\it\lambda}', 'Objective difference (bps/Hz)');
set(ax, 'XLim', [1.2 6.3], 'XTick', A, 'YLim', [-0.6 0.4], 'YTick', [-0.6 -0.4 -0.2 0 0.2 0.4], 'YTickLabel', {'-0.6','-0.4','-0.2','0','0.2','0.4'});
place_legend(ax, legend_rows(cellfun(@(k) setfield(scheme_style(k), 'ls', 'none'), keys, 'UniformOutput', false), 1), 'sw');
save_figure('grid_b');

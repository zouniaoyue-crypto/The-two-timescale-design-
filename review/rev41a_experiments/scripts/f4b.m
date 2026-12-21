CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));
B8 = load(fullfile(CM, 'results', 'fig4b_grid_N8.mat'));  B12 = load(fullfile(CM, 'results', 'fig4b_grid_N12.mat'));
s = load('/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/mm_all.mat');
setenv('MA_RESULTS_DIR', '/tmp/claude-0/s/991760004660/scratchpad/rev41a/fig');
plot_fig4b(B8.res, B12.res, 'full', 'dashed', 'f4b_now');  close all;
b8 = B8.res;  b12 = B12.res;  b8.Fmm = s.L.N8.H(:, end).';  b12.Fmm = s.L.N12.H(:, end).';
plot_fig4b(b8, b12, 'full', 'dashed', 'f4b_mm200');  close all;
disp('F4B DONE');

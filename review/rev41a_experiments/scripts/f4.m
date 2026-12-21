CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));  addpath('/tmp/claude-0/s/991760004660/scratchpad/rev41a');
C = load(fullfile(CM, 'results', 'fig4_convergence.mat'));  A = load(fullfile(CM, 'results', 'fig4a_mm_only.mat'));
setenv('MA_RESULTS_DIR', '/tmp/claude-0/s/991760004660/scratchpad/rev41a/fig');
plot_fig4a_K(C.res, A.res, 20, 'f4a_K20');  close all;
plot_fig4a_K(C.res, A.res, 50, 'f4a_K50');  close all;
disp('F4 DONE');

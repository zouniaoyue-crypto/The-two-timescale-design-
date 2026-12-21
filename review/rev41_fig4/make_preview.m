CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
W = '/tmp/claude-0/s/991760004660/scratchpad/rev41/';
% preview data: first 100 of the 200 MM-only iterations of the rev-41a check (same seeds and code path)
s = load('/home/user/The-two-timescale-design-/review/rev41a_experiments/results/mm_all.mat');  L = s.L;
res = struct('Nlist', [8 12], 'P_dB', 20, 'nIt', 100);
res.histMM = zeros(2, 100, 101);  res.histMM(1, :, :) = reshape(L.N8.H(:, 1:101), [1 100 101]);  res.histMM(2, :, :) = reshape(L.N12.H(:, 1:101), [1 100 101]);
res.time = nan(2, 100);  res.note = 'preview built from the rev-41a check (first 100 of 200 iterations)';
old = load([W 'res_prev/fig4a_mm_only.mat']);  d50 = max(abs(reshape(res.histMM(:, :, 1:51) - old.res.histMM, [], 1)));
fprintf('preview vs stored 50-iteration file: max |diff| %.2e\n', d50);
prm = default_params();  save('-v7', [W 'res_prev/fig4a_mm_only.mat'], 'res', 'prm');
setenv('MA_RESULTS_DIR', [W 'res_prev']);
fig4_redesign_replot();  close all;
disp('--- fallback test with the stored 50-iteration file ---');
setenv('MA_RESULTS_DIR', [W 'res_old']);
fig4_redesign_replot();  close all;

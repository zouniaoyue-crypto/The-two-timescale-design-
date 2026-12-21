function job_mm(N, d1, d2, nIt)
%JOB_MM  rev-41a check: MM-only trajectories of fig4a_mm_only.m extended to nIt iterations
%   (same drops, seeds, UPA start and settings; aoTol = 0 records the full trajectory).
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
setenv('MA_RESULTS_DIR', '');
prm = default_params();
pr = prm;  pr.N = N;  pr.P_dB = 20;  pr.aoTol = 0;  pr.aoMaxIter = nIt;  pr.gridStep = 0;
H = zeros(d2 - d1 + 1, nIt + 1);  T = zeros(d2 - d1 + 1, 1);
for dI = d1:d2
    sc = gen_scenario(pr, prm.seed + dI);  sc.anDir = true;
    T0 = upa_positions(sc.N, 2, N/2, 0.5);
    t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pr, 'full');  T(dI - d1 + 1) = toc(t1);
    H(dI - d1 + 1, :) = h;
    fprintf('N = %d: drop %d done (%.1f s)\n', N, dI, T(dI - d1 + 1));
end
save(sprintf('/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/mm_N%d_%d.mat', N, d1), 'H', 'T', 'N', 'd1', 'd2', 'nIt', '-v7');
fprintf('JOBDONE\n');
end

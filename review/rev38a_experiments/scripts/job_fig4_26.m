function job_fig4_26(d1, d2)
% rev-38a: Fig. 4 for N = 12 from a centered 2 x 6 lambda/2 UPA (instead of 3 x 4): Algorithm 1 and
% MM-only trajectories (50 iterations, no stopping) and the grid sweep (default stopping rule)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();  N = 12;
steps = [2 1 1/2 1/4 1/8 1/10 1/16 4/99];
D = d2 - d1 + 1;  S = numel(steps);  nIt = 50;
R.hist = zeros(D, nIt + 1);  R.histMM = zeros(D, nIt + 1);  R.itStop = zeros(D, 1);
R.F = zeros(S, D);  R.it = zeros(S, D);  R.Fmm = zeros(1, D);  R.itmm = zeros(1, D);  R.G = zeros(1, S);
for ii = 1:D
    dI = d1 + ii - 1;
    pr = prm;  pr.N = N;  pr.P_dB = 20;
    sc = gen_scenario(pr, prm.seed + dI);  sc.anDir = true;
    T0 = upa_positions(N, 2, 6, 0.5);
    pt = pr;  pt.aoTol = 0;  pt.aoMaxIter = nIt;
    [~, ~, ~, h] = ao_optimize(sc, T0, pt, 'full');  R.hist(ii, :) = h;
    stop = find(diff(h) < prm.aoTol*max(1, abs(h(2:end))), 1);  if isempty(stop), stop = nIt; end
    R.itStop(ii) = stop;
    pm = pt;  pm.gridStep = 0;
    [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');  R.histMM(ii, :) = h;
    for s = 1:S
        R.G(s) = numel(-sc.A/2 : steps(s) : sc.A/2)^2;
        pa = pr;  pa.gridStep = steps(s);
        [~, ~, ~, h] = ao_optimize(sc, T0, pa, 'full');  R.F(s, ii) = h(end);  R.it(s, ii) = numel(h) - 1;
    end
    pm = pr;  pm.gridStep = 0;
    [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');  R.Fmm(ii) = h(end);  R.itmm(ii) = numel(h) - 1;
end
save('-v7', sprintf('/tmp/claude-0/s/991760004660/scratchpad/rev38/out/fig4_26_%d.mat', d1), 'R', 'steps');
fprintf('JOBDONE %d\n', d1);
end

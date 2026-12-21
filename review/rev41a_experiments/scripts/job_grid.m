function job_grid(d1, d2)
% rev-41a: lightweight check of the Stage-1 grid spacing on the drops of Fig. 7 (sweep over A):
% lambda/10 (default, |G| = 1681 at A = 4 lambda) versus lambda/4 (|G| = 289 at A = 4 lambda),
% for the three MA schemes that use the grid search; same seeds and code path as sweep_schemes.m.
% The objective of (P3) (r.F) is compared; S is reduced since the Monte Carlo ESSR is not used.
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();  prm.S = 20;
Avals = [1.5 2 3 4 5 6];  steps = [0.1 0.25];  schemes = {'MA_ean', 'MA_full', 'MA_rate_ean'};
D = d2 - d1 + 1;  F = zeros(numel(Avals), numel(steps), numel(schemes), D);  T = zeros(numel(Avals), numel(steps), D);
for ii = 1:D
    dI = d1 + ii - 1;
    for a = 1:numel(Avals)
        for s = 1:numel(steps)
            pr = prm;  pr.A = Avals(a);  pr.gridStep = steps(s);
            sc  = gen_scenario(pr, prm.seed + dI);
            scD = design_scenario(pr, sc, prm.seed + dI);
            t0 = tic;  out = evaluate_schemes(scD, pr, schemes, prm.seed + dI, sc);  T(a, s, ii) = toc(t0);
            for k = 1:numel(schemes), F(a, s, k, ii) = out.(schemes{k}).F; end
        end
    end
    fprintf('part %d: drop %d done\n', d1, dI);
end
save('-v7', sprintf('/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/grid_%d.mat', d1), 'F', 'T', 'Avals', 'steps', 'schemes');
fprintf('JOBDONE %d\n', d1);
end

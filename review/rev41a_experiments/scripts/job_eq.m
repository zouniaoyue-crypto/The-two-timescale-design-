function job_eq(d1, d2)
% rev-41a: lightweight check of the equal-power benchmark over the region size A (Fig. 7 drops):
% proposed design vs. MA with equal power (p_m = q = P_tot/(M+1), positions by Algorithm 1),
% plus the FPA with and without equal power; default S, same seeds and code path as sweep_schemes.m.
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));  setenv('MA_RESULTS_DIR', '');
prm = default_params();
Avals = [1.5 3 4 6];  schemes = {'MA_ean', 'MA_eq_ean', 'FPA_ean', 'FPA_eq_ean'};
D = d2 - d1 + 1;  E = zeros(numel(Avals), numel(schemes), D);  F = E;  Q = E;
for ii = 1:D
    dI = d1 + ii - 1;
    for a = 1:numel(Avals)
        pr = prm;  pr.A = Avals(a);
        sc  = gen_scenario(pr, prm.seed + dI);
        scD = design_scenario(pr, sc, prm.seed + dI);
        out = evaluate_schemes(scD, pr, schemes, prm.seed + dI, sc);
        for k = 1:numel(schemes), E(a, k, ii) = out.(schemes{k}).essr;  F(a, k, ii) = out.(schemes{k}).F;  Q(a, k, ii) = out.(schemes{k}).anfrac; end
    end
    fprintf('part %d: drop %d done\n', d1, dI);
end
save('-v7', sprintf('/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/eq_%d.mat', d1), 'E', 'F', 'Q', 'Avals', 'schemes');
fprintf('JOBDONE %d\n', d1);
end

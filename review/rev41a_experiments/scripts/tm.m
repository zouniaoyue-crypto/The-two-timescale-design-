CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();
% (1) one full drop of the default evaluation (all five schemes, S = 1000, 3 initializations)
sc = gen_scenario(prm, prm.seed + 1);
t0 = tic;  out = evaluate_schemes(sc, prm, main_schemes(), prm.seed + 1, sc);  t1 = toc(t0);
fprintf('one drop, five schemes, default settings: %.1f s\n', t1);
% (2) Algorithm 1 alone (one start) for lambda/10 and lambda/4 at A = 4 and 6 lambda
for A = [4 6]
    pr = prm;  pr.A = A*1;  s2 = gen_scenario(pr, prm.seed + 1);  s2.anDir = true;  T0 = upa_positions(pr.N, 2, pr.N/2, 0.5);
    for st = [0.1 0.25]
        pa = pr;  pa.gridStep = st;  t0 = tic;  [~, ~, ~, h] = ao_optimize(s2, T0, pa, 'full');  t = toc(t0);
        fprintf('A = %g lambda, step %.2f: |G| = %d, %.2f s, %d its, F = %.4f\n', A, st, numel(-s2.A/2:st:s2.A/2)^2, t, numel(h) - 1, h(end));
    end
end
% (3) Monte Carlo evaluation alone (S = 1000) for one design
t0 = tic;  [~, ~, es] = mc_rates(sc, upa_positions(prm.N, 2, prm.N/2, 0.5), ones(prm.M, 1)*10^(prm.P_dB/10)/(prm.M + 1), 10^(prm.P_dB/10)/(prm.M + 1)/(prm.N - prm.M), prm.S, 1);  t = toc(t0);
fprintf('one Monte Carlo evaluation (S = %d): %.2f s\n', prm.S, t);
fprintf('prm.A = %g, prm.lambda field? %d\n', prm.A, isfield(prm, 'lambda'));

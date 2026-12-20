% rev-38a: option E at 10 dB (ESSR versus the AN power fraction, random positions, kappa = 10 dB)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();  N = prm.N;  M = prm.M;  S = 1e4;  D = prm.numDrops;
pr = prm;  pr.P_dB = 10;  P = 10^(pr.P_dB/10);
fr = 0:0.025:0.8;  E10.fr = fr;  E10.mc = zeros(numel(fr), D);  E10.cf = zeros(numel(fr), D);
for d = 1:D
    sd = prm.seed + d;  s2 = gen_scenario(pr, sd);  rng(sd + 7919);  T2 = random_positions(s2);
    scE = s2;  scE.anDirG = exp(1j*2*pi/s2.lambda*(T2*s2.ae));  scA = s2;  scA.anDir = true;
    [eta, xi, psi] = rate_coeffs(scA, T2);
    for j = 1:numel(fr)
        qc = fr(j)*P/(N - M);  th = xi ./ (qc*psi + scA.sbe);
        pw = secrecy_wf(eta, th, P - (N - M)*qc, prm.nBisect);
        [~, ~, es] = mc_rates(scE, T2, pw, qc, S, sd);
        E10.mc(j, d) = es;  E10.cf(j, d) = objective_F(scA, T2, pw, qc, true);
    end
end
save('-v7', '/tmp/claude-0/s/991760004660/scratchpad/rev38/out/accE10.mat', 'E10');
disp('JOBDONE');

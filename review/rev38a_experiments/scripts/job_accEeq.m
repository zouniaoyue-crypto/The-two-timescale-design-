% rev-38a: ESSR versus the AN power fraction with EQUAL LU powers (no Sec. IV-A), random positions, kappa = 10 dB
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();  N = prm.N;  M = prm.M;  S = 1e4;  D = prm.numDrops;  fr = 0:0.025:0.8;
for P_dB = [20 10]
    pr = prm;  pr.P_dB = P_dB;  P = 10^(P_dB/10);
    Q.fr = fr;  Q.mc = zeros(numel(fr), D);  Q.cf = Q.mc;
    for d = 1:D
        sd = prm.seed + d;  s2 = gen_scenario(pr, sd);  rng(sd + 7919);  T2 = random_positions(s2);
        scE = s2;  scE.anDirG = exp(1j*2*pi/s2.lambda*(T2*s2.ae));  scA = s2;  scA.anDir = true;
        for j = 1:numel(fr)
            qc = fr(j)*P/(N - M);  pw = (1 - fr(j))*P/M*ones(M, 1);
            [~, ~, es] = mc_rates(scE, T2, pw, qc, S, sd);
            Q.mc(j, d) = es;  Q.cf(j, d) = objective_F(scA, T2, pw, qc, true);
        end
    end
    eval(sprintf('Q%d = Q;', P_dB));
end
save('-v7', '/tmp/claude-0/s/991760004660/scratchpad/rev38/out/accEeq.mat', 'Q20', 'Q10');
disp('JOBDONE');

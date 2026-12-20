% rev-38a: option F of the accuracy figure: rates versus the SNR for kappa = 0, 10, 20 dB (random positions)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();  N = prm.N;  M = prm.M;  f = 0.2;  S = 1e4;  D = prm.numDrops;
F.Pv = 0:5:30;  F.Kv = [0 10 20];
F.lu = zeros(numel(F.Kv), numel(F.Pv), 2);  F.eve = F.lu;
for k = 1:numel(F.Kv)
    pk = prm;  pk.kappa_dB = F.Kv(k);  pk.kappae_dB = F.Kv(k);
    for d = 1:D
        sd = prm.seed + d;  s2 = gen_scenario(pk, sd);  rng(sd + 7919);  T2 = random_positions(s2);
        scE = s2;  scE.anDirG = exp(1j*2*pi/s2.lambda*(T2*s2.ae));  scA = s2;  scA.anDir = true;
        for j = 1:numel(F.Pv)
            P = 10^(F.Pv(j)/10);  p = (1 - f)*P/M*ones(M, 1);  q = f*P/(N - M);
            [Rb, Re] = mc_rates(scE, T2, p, q, S, sd);  [Rba, Rea] = analytic_rates(scA, T2, p, q);
            F.lu(k, j, :) = F.lu(k, j, :) + reshape([sum(Rb), sum(Rba)], 1, 1, 2)/D;
            F.eve(k, j, :) = F.eve(k, j, :) + reshape([sum(Re), sum(Rea)], 1, 1, 2)/D;
        end
    end
    fprintf('F: kappa %d done\n', F.Kv(k));
end
save('-v7', '/tmp/claude-0/s/991760004660/scratchpad/rev38/out/accF.mat', 'F');
disp('JOBDONE');

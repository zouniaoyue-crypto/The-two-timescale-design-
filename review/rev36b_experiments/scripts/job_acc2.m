function job_acc2(P_dB)
% rev36b scratch: accuracy versus kappa (kappa_m = kappa_e) at a given SNR, random feasible positions,
% equal LU powers, AN fraction 0.2 (generic configuration independent of Algorithm 1)
prm = default_params();  M = prm.M;  N = prm.N;  D = prm.numDrops;  alpha = 0.2;  vals = -5:5:20;
A.rand = zeros(numel(vals), 6);
for i = 1:numel(vals)
    pr = prm;  pr.P_dB = P_dB;  pr.kappa_dB = vals(i);  pr.kappae_dB = vals(i);
    for dI = 1:D
        sc = gen_scenario(pr, prm.seed + dI);
        rng(prm.seed + dI + 7919);  T = random_positions(sc);
        p = (1 - alpha)*sc.P/M*ones(M, 1);  q = alpha*sc.P/(N - M);
        scA = sc;  scA.anDir = true;  [Rba, Rea] = analytic_rates(scA, T, p, q);
        scE = sc;  scE.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
        [Rb, Re, essr] = mc_rates(scE, T, p, q, pr.S, prm.seed + dI);
        A.rand(i,:) = A.rand(i,:) + [sum(Rb), sum(Rba), sum(Re), sum(Rea), essr, sum(max(Rba - Rea, 0))]/D;
    end
end
A.vals = vals;  A.P_dB = P_dB;  A.alpha = alpha;
save('-v7', sprintf('out/acc_K_P%02d.mat', P_dB), 'A');
end

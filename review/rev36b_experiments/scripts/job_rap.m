function job_rap(P_dB)
% rev36b scratch: RAP benchmark (random antenna positions, best of K realizations, cf. [HuTMC2024])
% with the steered AN and the power allocation of Sec. IV-A; K = 100, 1000, 10000 (nested)
prm = default_params();  pr = prm;  pr.P_dB = P_dB;  N = pr.N;  Ks = [100 1000 10000];  D = prm.numDrops;
R.essr = nan(D, numel(Ks));  R.F = R.essr;  R.anfrac = R.essr;  R.Ks = Ks;  R.P_dB = P_dB;  R.time = nan(D,1);
for dI = 1:D
    t0 = tic;
    sc  = gen_scenario(pr, prm.seed + dI);
    scD = design_scenario(pr, sc, prm.seed + dI);
    scO = scD;  scO.anDir = true;
    rng(prm.seed + dI + 104729);
    TT  = rand_sets(Ks(end), N, scD.A, scD.Dmin);
    Tc  = reshape(permute(TT, [2 1 3]), [], 2);           % set k in rows (k-1)N+1 : kN
    idx = reshape(1:N*Ks(end), N, Ks(end)).';
    f   = as_metric(scO, pr, Tc, idx);                     % proxy: secrecy water-filling on a q grid
    for j = 1:numel(Ks)
        [~, ord] = sort(f(1:Ks(j)), 'descend');
        best = -inf;
        for c = ord(1:min(10, Ks(j)))
            T = reshape(TT(c, :, :), N, 2);
            [p, q] = power_opt(scO, T, pr, 'full');
            Fv = objective_F(scO, T, p, q, false);
            if Fv > best, best = Fv;  Tb = T;  pb = p;  qb = q; end
        end
        scE = sc;  scE.anDirG = exp(1j*2*pi/scD.lambda*(Tb*scD.ae));
        [~, ~, R.essr(dI, j)] = mc_rates(scE, Tb, pb, qb, pr.S, prm.seed + dI);
        R.F(dI, j) = best;  R.anfrac(dI, j) = (N - pr.M)*qb/scD.P;
    end
    R.time(dI) = toc(t0);
end
save('-v7', sprintf('out/rap_P%02d.mat', P_dB), 'R');
end

function job_kd(ke_dB)
% rev36b scratch: per-LU diagnostics of the FPA and the proposed design versus kappa_e (kappa_m = 10 dB)
prm = default_params();  pr = prm;  pr.kappae_dB = ke_dB;  M = pr.M;  N = pr.N;  D = prm.numDrops;
names = {'FPA_ean', 'MA_ean'};
for k = 1:2
    R.(names{k}) = struct('p', nan(D,M), 'q', nan(D,1), 'Rb', nan(D,M), 'Re', nan(D,M), 'essr', nan(D,1), ...
        'c', nan(D,M), 'd', nan(D,1), 'xi', nan(D,M), 'psi', nan(D,1), 'eta', nan(D,M), 'corr', nan(D,M), ...
        'Rba', nan(D,M), 'Rea', nan(D,M), 'P', nan);
end
for dI = 1:D
    sc  = gen_scenario(pr, prm.seed + dI);
    scD = design_scenario(pr, sc, prm.seed + dI);
    out = evaluate_schemes(scD, pr, names, prm.seed + dI, sc);
    for k = 1:2
        r = out.(names{k});  T = r.T;
        scO = scD;  scO.anDir = true;
        g = geo_quantities(scO, T);  [eta, xi, psi] = rate_coeffs(scO, T);
        [Rba, Rea] = analytic_rates(scO, T, r.p, r.q);
        k0 = 2*pi/scD.lambda;  Hb = exp(1j*k0*(T*scD.au));  gb = exp(1j*k0*(T*scD.ae));
        Q = R.(names{k});
        Q.p(dI,:) = r.p(:).';  Q.q(dI) = r.q;  Q.Rb(dI,:) = r.Rb(:).';  Q.Re(dI,:) = r.Re(:).';  Q.essr(dI) = r.essr;
        Q.c(dI,:) = g.c(:).';  Q.d(dI) = g.d;  Q.xi(dI,:) = xi(:).';  Q.psi(dI) = psi;  Q.eta(dI,:) = eta(:).';
        Q.corr(dI,:) = (abs(Hb'*gb)/N).';  Q.Rba(dI,:) = Rba(:).';  Q.Rea(dI,:) = Rea(:).';  Q.P = scD.P;
        R.(names{k}) = Q;
    end
end
R.ke_dB = ke_dB;
save('-v7', sprintf('out/kd_%+03d.mat', ke_dB), 'R');
end

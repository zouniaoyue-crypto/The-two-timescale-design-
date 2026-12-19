function job_acc(kind)
% rev36b scratch: accuracy of (Rm) and (Re) for generic configurations independent of Algorithm 1:
% random feasible positions ('rand') and the centered UPA ('upa'), equal LU powers, AN fraction 0.2
prm = default_params();  M = prm.M;  N = prm.N;  D = prm.numDrops;  alpha = 0.2;
if kind == 'P', vals = 0:5:30; else, vals = -5:5:20; end
cfg = {'rand', 'upa'};
for c = 1:2, A.(cfg{c}) = zeros(numel(vals), 6); end      % [LU mc, LU ap, Eve mc, Eve ap, ESSR mc, ESSR ap]
for i = 1:numel(vals)
    pr = prm;
    if kind == 'P', pr.P_dB = vals(i); else, pr.kappa_dB = vals(i);  pr.kappae_dB = vals(i); end
    for dI = 1:D
        sc = gen_scenario(pr, prm.seed + dI);
        rng(prm.seed + dI + 7919);
        Ts = {random_positions(sc), upa_positions(N, pr.upaRows, pr.upaCols, 0.5)};
        p = (1 - alpha)*sc.P/M*ones(M, 1);  q = alpha*sc.P/(N - M);
        for c = 1:2
            T = Ts{c};
            scA = sc;  scA.anDir = true;  [Rba, Rea] = analytic_rates(scA, T, p, q);
            scE = sc;  scE.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
            [Rb, Re, essr] = mc_rates(scE, T, p, q, pr.S, prm.seed + dI);
            A.(cfg{c})(i,:) = A.(cfg{c})(i,:) + [sum(Rb), sum(Rba), sum(Re), sum(Rea), essr, sum(max(Rba - Rea, 0))]/D;
        end
    end
end
A.vals = vals;  A.kind = kind;  A.alpha = alpha;
save('-v7', sprintf('out/acc_%s.mat', kind), 'A');
end

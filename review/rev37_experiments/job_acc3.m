function job_acc3(d1, d2)
% rev-37 B7: accuracy of (Rm), (Re) for generic configurations; per drop: random positions
% (first random initialization of Algorithm 1) and the lambda/2 UPA; equal LU powers.
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(fullfile(CM, 'functions'));  addpath(CM);
prm = default_params();  N = prm.N;  M = prm.M;  S = 1e4;
Kv = -5:5:25;  Pv = [10 20 30];  Fv = [0.2 0.25];
nd = d2 - d1 + 1;
% R(cfg, k, iP, iF, quantity, drop): quantities 1 LU MC, 2 LU CF, 3 Eve MC, 4 Eve mean-value (exact means), 5 Eve CF,
% 6 ESSR MC, 7 ESSR CF ([.]^+), 8 E[an] MC, 9 E[an] CF, 10 sum E[leak] MC, 11 sum E[leak] CF
R = nan(2, numel(Kv), numel(Pv), numel(Fv), 11, nd);
dd = nan(2, numel(Kv), nd);
for ii = 1:nd
    dI = d1 + ii - 1;  seed = prm.seed + dI;
    for ik = 1:numel(Kv)
        pr = prm;  pr.kappa_dB = Kv(ik);  pr.kappae_dB = Kv(ik);
        sc = gen_scenario(pr, seed);
        rng(seed + 7919);  Trand = random_positions(sc);      % first random init of Algorithm 1
        Tupa = upa_positions(N, prm.upaRows, prm.upaCols, 0.5);
        Ts = {Trand, Tupa};
        for c = 1:2
            T = Ts{c};
            scE = sc;  scE.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
            [dg, leak, an] = mc_raw(scE, T, S, seed);
            scA = sc;  scA.anDir = true;
            [eta, xi, psi, g] = rate_coeffs(scA, T);
            dd(c, ik, ii) = g.d;
            bt = sc.beta_e/(sc.kappa_e + 1);
            for iP = 1:numel(Pv)
                P = 10^(Pv(iP)/10);
                for iF = 1:numel(Fv)
                    p = (1 - Fv(iF))*P/M*ones(M, 1);  q = Fv(iF)*P/(N - M);
                    Rb = mean(log2(1 + repmat(p ./ sc.sigma2, 1, S) ./ dg), 2);
                    Re = mean(log2(1 + repmat(p, 1, S) .* leak ./ repmat(q*an + sc.sigma2e, M, 1)), 2);
                    Remv = log2(1 + p .* mean(leak, 2) ./ (q*mean(an) + sc.sigma2e));
                    sc2 = scA;  sc2.P = P;
                    Rba = log2(1 + eta .* p);  Rea = log2(1 + xi .* p / (q*psi + sc.sbe));
                    R(c, ik, iP, iF, :, ii) = [sum(Rb), sum(Rba), sum(Re), sum(Remv), sum(Rea), ...
                        sum(max(Rb - Re, 0)), sum(max(Rba - Rea, 0)), mean(an), bt*psi, sum(mean(leak, 2)), sum(bt*xi)];
                end
            end
        end
    end
    fprintf('acc3 drop %d done\n', dI);
end
save('-v7', sprintf('/tmp/claude-0/s/991760004660/scratchpad/rev37/acc/acc3_%d.mat', d1), 'R', 'dd', 'Kv', 'Pv', 'Fv', 'S');
end

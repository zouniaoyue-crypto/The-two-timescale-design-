function res = fig3_accuracy(prm)
%FIG3_ACCURACY  Fig. 3 of main.tex (rev-37, Section III-D): accuracy of the closed-form ergodic
%   rates eq:Rm (LUs) and eq:Re (Eve) for a configuration that does not depend on Algorithm 1:
%   in each drop, random feasible antenna positions (random_positions.m after rng(seed + 7919),
%   i.e., the first random initialization of Algorithm 1), equal LU powers
%   p_m = (1 - f) P_tot / M with the AN power fraction f = res.anFrac = 0.2, and the AN steered
%   toward the LoS component of Eve (eq:ue). Versus kappa = kappa_m = kappa_e (res.Kvec) for the
%   transmit SNRs res.Pvec; averaged over prm.numDrops drops; Monte Carlo (mc_rates.m) with
%   max(prm.S, 1e4) channel realizations per drop; other parameters as in Section V-A.
%   res.lu(i, j, :)  = [Monte Carlo, closed form] ergodic sum rate of the LUs (kappa i, SNR j)
%   res.eve(i, j, :) = [Monte Carlo, closed form] ergodic wiretap sum rate of Eve
%   res.eveMean(i, j) = eq:Remean evaluated with the Monte Carlo means of X_m and Y, i.e., the
%                      mean-value approximation without the closed-form means (decomposition of
%                      the error of eq:Re into the mean-value step and the closed-form means)
%   res.d(i) = average AN gain d(t) of eq:d. main.tex plots the SNRs 10 and 20 dB (plot_fig3.m).

if nargin < 1, prm = default_params(); end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
res.Kvec = -5:5:20;  res.Pvec = [10 20 30];  res.anFrac = 0.2;
S = max(prm.S, 10000);  res.S = S;
N = prm.N;  M = prm.M;  D = prm.numDrops;  f = res.anFrac;
nK = numel(res.Kvec);  nP = numel(res.Pvec);
res.lu = zeros(nK, nP, 2);  res.eve = zeros(nK, nP, 2);  res.eveMean = zeros(nK, nP);  res.d = zeros(nK, 1);
for i = 1:nK
    pr = prm;  pr.kappa_dB = res.Kvec(i);  pr.kappae_dB = res.Kvec(i);
    for dI = 1:D
        seed = prm.seed + dI;
        sc = gen_scenario(pr, seed);
        rng(seed + 7919);  T = random_positions(sc);       % first random initialization of Algorithm 1
        scE = sc;  scE.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));   % steered AN (Monte Carlo)
        scA = sc;  scA.anDir = true;                                % steered AN (closed forms)
        [~, ~, ~, g] = rate_coeffs(scA, T);
        res.d(i) = res.d(i) + g.d/D;
        for j = 1:nP
            P = 10^(res.Pvec(j)/10);
            p = (1 - f)*P/M*ones(M, 1);  q = f*P/(N - M);       % q: AN power per null-space dimension
            [Rb, Re, ~, st] = mc_rates(scE, T, p, q, S, seed);
            [Rba, Rea] = analytic_rates(scA, T, p, q);
            ReMean = log2(1 + p .* st.leak(:) ./ (q*st.an + sc.sigma2e));
            res.lu(i, j, :)  = res.lu(i, j, :)  + reshape([sum(Rb), sum(Rba)], 1, 1, 2)/D;
            res.eve(i, j, :) = res.eve(i, j, :) + reshape([sum(Re), sum(Rea)], 1, 1, 2)/D;
            res.eveMean(i, j) = res.eveMean(i, j) + sum(ReMean)/D;
        end
    end
    fprintf('fig3: kappa = %d dB done\n', res.Kvec(i));
end
save(fullfile(results_dir(), 'fig3_accuracy.mat'), 'res', 'prm', '-v7');
plot_fig3(res);
end

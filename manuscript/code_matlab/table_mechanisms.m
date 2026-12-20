function res = table_mechanisms(prm, schemesRun)
%TABLE_MECHANISMS  Section V-C of main.tex (text; rev-30: rho1 of the FPA, the rate-oriented MA, and the
%   proposed design is quoted): secrecy mechanisms of the designs at the default
%   point (N = 8, M = 3, A = 4 lambda, 20 dB; the same drops as fig5_snr.m; the text quotes
%   rho1, xi of LU 1, and psi for the FPA, the rate-oriented MA, and the proposed design;
%   the other quantities are stored for reference). For each scheme
%   of main_schemes.m and each drop, the designed positions T are evaluated in terms of the
%   quantities of Section III-D:
%     rho1   normalized LoS correlation between Eve and LU 1, |hbar_1^H gbar|/N
%     etaN   effective ZF gain eta_m(t) normalized by its upper bound zeta_m (N-M)(kappa_m+1)
%            in (eq:etabound), averaged over the LUs (LoS decorrelation of the LUs)
%     xi     normalized confidential signal power received by Eve, xi_m(t) = kappa_e c_m(t) + 1 (per LU)
%     psi    normalized AN power received by Eve in code units: kappa_e d(t) + N - M for the
%            isotropic AN and (N - M)(kappa_e d(t) + 1) for the steered AN (rev-30: all schemes
%            of main_schemes.m except 'MA_full' use the steered AN)
%     Xi     leakage-to-AN ratio Xi_m(t) = (N-M) xi_m(t) / (M psi(t)) of (eq:highsnr) (per LU)
%     (for the FPA with steered AN, psi = psi_dir; rate_coeffs.m)
%     ReMC / ReApprox  Eve sum rate by Monte Carlo / by (eq:Re) (accuracy of the approximation)
%   The Monte Carlo ESSR of each drop is stored as well (res.essr) and compared with
%   fig5_snr.mat at 20 dB as a consistency check (identical designs). Saved in
%   results/table_mechanisms.mat (about 12 min in Octave).
%   schemesRun (optional, rev-37): subset of main_schemes() to compute, e.g.,
%   table_mechanisms([], {'RAP_ean', 'AS_ean'}); the new columns are merged into the stored
%   results/table_mechanisms.mat (same drops and seeds, identical to a joint run).

if nargin < 1 || isempty(prm), prm = default_params(); end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
if nargin < 2 || isempty(schemesRun), schemesRun = main_schemes(); end
schemes = schemesRun;
D = prm.numDrops;  K = numel(schemes);  M = prm.M;
res.schemes = schemes;
res.rho1 = zeros(D, K);  res.etaN = zeros(D, K);  res.psi = zeros(D, K);
res.xi = zeros(D, K, M);  res.Xi = zeros(D, K, M);  res.essr = zeros(D, K);  res.anfrac = zeros(D, K);
res.ReMC = zeros(D, K);  res.ReApprox = zeros(D, K);  res.F = zeros(D, K);   % Eve sum rates: Monte Carlo / (eq:Re)
t0 = tic;
for dI = 1:D
    sc  = gen_scenario(prm, prm.seed + dI);                    % as in sweep_schemes.m
    scD = design_scenario(prm, sc, prm.seed + dI);
    out = evaluate_schemes(scD, prm, schemes, prm.seed + dI, sc);
    k0 = 2*pi/sc.lambda;
    for k = 1:K
        r = out.(schemes{k});  T = r.T;  N = size(T, 1);
        scK = sc;  if ~strcmp(schemes{k}, 'MA_full'), scK.anDir = true; end   % steered AN (all but MA_full): psi_dir
        [eta, xi, psi] = rate_coeffs(scK, T);
        res.rho1(dI, k) = abs(exp(1j*k0*(T*sc.au(:, 1)))' * exp(1j*k0*(T*sc.ae))) / N;
        res.etaN(dI, k) = mean(eta(:) ./ (sc.zeta(:) * (N - M) .* (sc.kappa(:) + 1)));
        res.xi(dI, k, :) = xi;  res.psi(dI, k) = psi;
        res.Xi(dI, k, :) = (N - M) * xi / (M * psi);
        res.essr(dI, k) = r.essr;  res.anfrac(dI, k) = r.anfrac;
        res.ReMC(dI, k) = sum(r.Re);  res.ReApprox(dI, k) = sum(r.ReApprox);  res.F(dI, k) = r.F;
    end
end
fprintf('table_mechanisms: %d drops (%.1f min)\n', D, toc(t0)/60);
f = fullfile(results_dir(), 'table_mechanisms.mat');
if exist(f, 'file') && ~isequal(schemes, main_schemes())     % merge into the stored schemes
    S = load(f);  r0 = S.res;
    for k = 1:K
        j = find(strcmp(r0.schemes, schemes{k}), 1);
        if isempty(j), j = numel(r0.schemes) + 1;  r0.schemes{j} = schemes{k}; end
        for fld = {'rho1', 'etaN', 'psi', 'essr', 'anfrac', 'ReMC', 'ReApprox', 'F'}
            r0.(fld{1})(:, j) = res.(fld{1})(:, k);
        end
        r0.xi(:, j, :) = res.xi(:, k, :);  r0.Xi(:, j, :) = res.Xi(:, k, :);
    end
    res = r0;  schemes = res.schemes;  K = numel(schemes);
end
save(f, 'res', 'prm', '-v7');
fprintf('%-18s %7s %7s %7s %7s %7s %7s %7s %7s\n', 'scheme', 'rho1', 'etaN', 'xi1', 'xi', 'psi', 'Xi1', 'Xi', 'ESSR');
for k = 1:K
    fprintf('%-18s %7.3f %7.3f %7.2f %7.2f %7.2f %7.3f %7.3f %7.2f\n', schemes{k}, mean(res.rho1(:, k)), ...
            mean(res.etaN(:, k)), mean(res.xi(:, k, 1)), mean(mean(res.xi(:, k, :))), mean(res.psi(:, k)), ...
            mean(res.Xi(:, k, 1)), mean(mean(res.Xi(:, k, :))), mean(res.essr(:, k)));
end
end

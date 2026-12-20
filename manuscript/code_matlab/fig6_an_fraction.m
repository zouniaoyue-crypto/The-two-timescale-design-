function res = fig6_an_fraction(prm, drops, schemesRun)
%FIG6_AN_FRACTION  Fig. 6 of main.tex (rev-29): ESSR versus the AN power fraction q/P_tot
%   at P_tot/sigma^2 = 20 dB for the schemes of Fig. 5 (main_schemes(), six since rev-37).
%   For every drop, each scheme is first designed exactly as in fig5_snr.m (same drops,
%   seeds, and evaluate_schemes.m call). Then its antenna positions are kept fixed, and for
%   each AN power fraction in res.fr the powers of the LUs are given by secrecy
%   water-filling (main.tex eq:wf, secrecy_wf.m) under sum_m p_m = P_tot - q, and the ESSR
%   is evaluated by Monte Carlo simulation with the exact SINRs (mc_rates.m, prm.S
%   realizations, the same seed as the design evaluation, i.e., common random numbers).
%   The optimized operating point of each scheme (its AN power fraction and ESSR from
%   Algorithm 1 / the Sec. IV-A power allocation) is stored for the filled markers.
%
%   res.fr          : AN power fractions q/P_tot
%   res.essr        : numel(fr) x K average ESSR (bps/Hz)
%   res.opt         : 2 x K average optimized [AN power fraction; ESSR]
%   res.essrDrops, res.optDrops : per-drop values
%   drops (optional): subset of drop indices for parallel parts; a subset is saved to
%   results/fig6_an_fraction_part<first drop>.mat and merged by fig6_an_fraction_merge.m.
%   In code units, q is the AN power per null-space dimension, so the AN power fraction
%   is (N - M) q / P_tot (see power_opt.m).
%   schemesRun (optional, rev-37): subset of main_schemes() to compute, e.g.,
%   fig6_an_fraction([], [], {'RAP_ean', 'AS_ean'}); the new columns are merged into the
%   stored results/fig6_an_fraction.mat (or into the part file of the given drops). Since the
%   drops and seeds are the same for every scheme, the merged columns are identical to those
%   of a joint run.

if nargin < 1 || isempty(prm), prm = default_params(); end
if nargin < 2 || isempty(drops), drops = 1:prm.numDrops; end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
pr = prm;  pr.P_dB = 20;
if nargin < 3 || isempty(schemesRun), schemesRun = main_schemes(); end
schemes = schemesRun;
fr = 0:0.025:0.8;
K = numel(schemes);  D = numel(drops);
res.fr = fr;  res.schemes = schemes;  res.P_dB = pr.P_dB;  res.drops = drops;
res.essrDrops = zeros(numel(fr), K, D);
res.optDrops = zeros(2, K, D);
t0 = tic;
for ii = 1:D
    dI = drops(ii);
    sc  = gen_scenario(pr, prm.seed + dI);                % true statistical CSI
    scD = design_scenario(pr, sc, prm.seed + dI);         % statistical CSI at the BS
    out = evaluate_schemes(scD, pr, schemes, prm.seed + dI, sc);
    N = scD.N;  M = scD.M;  P = scD.P;
    for k = 1:K
        r = out.(schemes{k});  T = r.T;
        scObj = scD;  scEval = sc;
        if ~strcmp(schemes{k}, 'MA_full')               % all schemes but MA_full steer the AN
            scObj.anDir = true;
            scEval.anDirG = exp(1j*2*pi/scD.lambda*(T*scD.ae));
        end
        [eta, xi, psi] = rate_coeffs(scObj, T);
        for j = 1:numel(fr)
            qc = fr(j)*P/(N - M);                       % AN power per null-space dimension
            th = xi ./ (qc*psi + scD.sbe);
            p = secrecy_wf(eta, th, P - (N - M)*qc, prm.nBisect);
            [~, ~, es] = mc_rates(scEval, T, p, qc, prm.S, prm.seed + dI);
            res.essrDrops(j, k, ii) = es;
        end
        res.optDrops(:, k, ii) = [r.anfrac; r.essr];
    end
    fprintf('fig6: drop %d done (%.0f s)\n', dI, toc(t0));
end
res.essr = mean(res.essrDrops, 3);
res.opt = mean(res.optDrops, 3);
if isequal(drops, 1:prm.numDrops)
    f = fullfile(results_dir(), 'fig6_an_fraction.mat');
else
    f = fullfile(results_dir(), sprintf('fig6_an_fraction_part%d.mat', drops(1)));
end
if exist(f, 'file') && ~isequal(schemes, main_schemes())  % merge into the stored schemes
    S = load(f);  res = merge_columns(S.res, res);
end
save(f, 'res', 'prm', '-v7');
if isequal(drops, 1:prm.numDrops), plot_an_fraction(res); end
end

function r = merge_columns(r, rn)
% adds (or replaces) the schemes of rn in r (same AN power fractions and drops)
assert(isequal(r.fr, rn.fr) && isequal(r.drops, rn.drops), 'fig6: different fractions or drops');
for k = 1:numel(rn.schemes)
    j = find(strcmp(r.schemes, rn.schemes{k}), 1);
    if isempty(j), j = numel(r.schemes) + 1;  r.schemes{j} = rn.schemes{k}; end
    r.essrDrops(:, j, :) = rn.essrDrops(:, k, :);
    r.optDrops(:, j, :) = rn.optDrops(:, k, :);
end
r.essr = mean(r.essrDrops, 3);
r.opt = mean(r.optDrops, 3);
end

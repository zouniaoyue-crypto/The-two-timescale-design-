function res = extra_rap_budget(prm, Kvals, drops)
%EXTRA_RAP_BUDGET  Sensitivity of the RAP benchmark (evaluate_schemes.m, 'RAP_ean') to the
%   number K of random feasible placements at the default parameters (Section V-C of main.tex,
%   rev-37): for each K in Kvals (default [100 1000]), RAP keeps the placement with the largest
%   objective value of (P3) after the Sec. IV-A power allocation. The placements of a smaller K
%   are the first ones of a larger K (same random stream), so that the objective value of the
%   selected placement is nondecreasing in K. The drops are those of Fig. 5 (sweep_schemes.m).
%   res.essrDrops(d, k), res.FDrops(d, k): Monte Carlo ESSR and approximate ESSR of drop d;
%   res.essr, res.F: averages over the drops. drops (optional): subset of drop indices for
%   parallel parts, saved to results/extra_rap_budget_part<first drop>.mat; without it, the
%   result is saved to results/extra_rap_budget.mat (merge parts with extra_rap_budget_merge).

if nargin < 1 || isempty(prm), prm = default_params(); end
if nargin < 2 || isempty(Kvals), Kvals = [100 1000]; end
if nargin < 3 || isempty(drops), drops = 1:prm.numDrops; end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
res.Kvals = Kvals;  res.drops = drops;  res.P_dB = prm.P_dB;
res.essrDrops = zeros(numel(drops), numel(Kvals));  res.FDrops = res.essrDrops;
for ii = 1:numel(drops)
    dI = drops(ii);
    sc  = gen_scenario(prm, prm.seed + dI);
    scD = design_scenario(prm, sc, prm.seed + dI);
    for k = 1:numel(Kvals)
        pr = prm;  pr.rapK = Kvals(k);
        out = evaluate_schemes(scD, pr, {'RAP_ean'}, prm.seed + dI, sc);
        res.essrDrops(ii, k) = out.RAP_ean.essr;  res.FDrops(ii, k) = out.RAP_ean.F;
    end
end
res.essr = mean(res.essrDrops, 1);  res.F = mean(res.FDrops, 1);
if isequal(drops, 1:prm.numDrops)
    save(fullfile(results_dir(), 'extra_rap_budget.mat'), 'res', 'prm', '-v7');
    fprintf('RAP: K = %s, ESSR = %s bps/Hz\n', mat2str(Kvals), mat2str(res.essr, 4));
else
    save(fullfile(results_dir(), sprintf('extra_rap_budget_part%d.mat', drops(1))), 'res', 'prm', '-v7');
end
end

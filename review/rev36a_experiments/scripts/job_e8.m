function job_e8(P_dB)
% rev36a scratch: Algorithm 1 from a single deterministic, region-spanning initialization
% (sparse 2 x (N/2) UPA spanning C), compared with the paper's best of three
prm = default_params();  pr = prm;  pr.P_dB = P_dB;  N = pr.N;
R.essr = nan(100,1); R.F = nan(100,1); R.its = nan(100,1);
for dI = 1:100
    sc  = gen_scenario(pr, prm.seed + dI);
    scD = design_scenario(pr, sc, prm.seed + dI);
    T0 = upa_positions(N, pr.upaRows, pr.upaCols, scD.A/(pr.upaCols - 1), scD.A/(pr.upaRows - 1));
    scObj = scD;  scObj.anDir = true;
    [Ti, pi_, qi, hi] = ao_optimize(scObj, T0, pr, 'full');
    scEval = sc;  scEval.anDirG = exp(1j*2*pi/scD.lambda*(Ti*scD.ae));
    [~, ~, R.essr(dI)] = mc_rates(scEval, Ti, pi_, qi, pr.S, prm.seed + dI);
    R.F(dI) = hi(end);  R.its(dI) = numel(hi) - 1;
end
save('-v7', sprintf('out/e8_P%02d.mat', P_dB), 'R');
end

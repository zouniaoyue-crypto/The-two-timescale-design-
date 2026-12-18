function job_e2(N, P_dB, nInit, drops, tag)
% rev36a scratch: Algorithm 1 (MA_ean) run separately from each initialization
prm = default_params();  pr = prm;  pr.P_dB = P_dB;  pr.N = N;
if N ~= 8, pr.upaCols = N/2; end
D = numel(drops);
R.F = nan(D, nInit); R.essr = nan(D, nInit); R.its = nan(D, nInit); R.time = nan(D, nInit); R.F0 = nan(D, nInit);
R.drops = drops; R.N = N; R.P_dB = P_dB; R.nInit = nInit;
for j = 1:D
    dI = drops(j);
    sc  = gen_scenario(pr, prm.seed + dI);
    scD = design_scenario(pr, sc, prm.seed + dI);
    Tupa = upa_positions(N, pr.upaRows, pr.upaCols, 0.5);
    assert(all(abs(Tupa(:)) <= scD.A/2 + 1e-12));
    rng(prm.seed + dI + 7919);
    inits = {Tupa};
    while numel(inits) < nInit, inits{end+1} = random_positions(scD); end %#ok<AGROW>
    for i = 1:nInit
        scObj = scD;  scObj.anDir = true;
        t0 = tic;  [Ti, pi_, qi, hi] = ao_optimize(scObj, inits{i}, pr, 'full');  R.time(j, i) = toc(t0);
        scEval = sc;  scEval.anDirG = exp(1j*2*pi/scD.lambda*(Ti*scD.ae));
        [~, ~, essr] = mc_rates(scEval, Ti, pi_, qi, pr.S, prm.seed + dI);
        R.F(j, i) = hi(end);  R.F0(j, i) = hi(1);  R.essr(j, i) = essr;  R.its(j, i) = numel(hi) - 1;
    end
end
save('-v7', sprintf('out/e2_%s.mat', tag), 'R');
end

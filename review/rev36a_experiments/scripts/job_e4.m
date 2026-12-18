function job_e4(N, mode, drops, tag)
% rev36a scratch: MM only (no Stage 1) with backtracking ('s0') or fixed Hessian bound ('s1best')
prm = default_params();  pm = prm;  pm.N = N;  pm.P_dB = 20;
pm.aoTol = 0;  pm.aoMaxIter = 50;  pm.gridStep = 0.1;       % grid only for the curvature oracle
opt = struct('stage1', false, 'mode', mode);
D = numel(drops);
R.hist = nan(D, 51); R.mmIt = nan(D,1); R.evals = nan(D,1); R.time = nan(D,1); R.tOr = nan(D,1); R.viol = nan(D,1);
R.curvMed = nan(D,1); R.drops = drops; R.N = N; R.mode = mode;
for j = 1:D
    dI = drops(j);
    sc = gen_scenario(pm, prm.seed + dI);  sc.anDir = true;
    T0 = upa_positions(N, ceil(N/4), 4, 0.5);
    t0 = tic;  [~, ~, ~, h, st] = mmcmp_ao(sc, T0, pm, opt);  R.time(j) = toc(t0);
    R.hist(j, 1:numel(h)) = h;  R.mmIt(j) = st.mmIt;  R.evals(j) = st.evals;  R.tOr(j) = st.tOr;  R.viol(j) = st.viol;
    if ~isempty(st.curv), R.curvMed(j) = median(st.curv); end
end
save('-v7', sprintf('out/e4_%s.mat', tag), 'R');
end

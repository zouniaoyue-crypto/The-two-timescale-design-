function job_cons(cm, drops, tag)
% rev36b scratch: MM only (no Stage 1) with a fixed curvature cm x (numerical sup of ||Hess F||)
prm = default_params();  pm = prm;  pm.N = 8;  pm.P_dB = 20;
pm.aoTol = 0;  pm.aoMaxIter = 50;  pm.gridStep = 0.1;
opt = struct('stage1', false, 'mode', 's1best', 'cmult', cm);
D = numel(drops);  R.hist = nan(D, 51);  R.mmIt = nan(D,1);  R.time = nan(D,1);  R.tOr = nan(D,1);  R.viol = nan(D,1);
for j = 1:D
    dI = drops(j);
    sc = gen_scenario(pm, prm.seed + dI);  sc.anDir = true;
    T0 = upa_positions(8, 2, 4, 0.5);
    t0 = tic;  [~, ~, ~, h, st] = mmcmp_ao(sc, T0, pm, opt);  R.time(j) = toc(t0);
    R.hist(j, 1:numel(h)) = h;  R.mmIt(j) = st.mmIt;  R.tOr(j) = st.tOr;  R.viol(j) = st.viol;
end
R.cm = cm;  R.drops = drops;
save('-v7', sprintf('out/cons_%s.mat', tag), 'R');
end

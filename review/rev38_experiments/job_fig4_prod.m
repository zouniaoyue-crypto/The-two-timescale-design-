function job_fig4_prod(d1, d2)
% rev-38: production rerun of the N = 12 parts of Fig. 4 from a centered 2 x 6 lambda/2 UPA.
% Same loops and settings as fig4_convergence.m (N = 12, 10 and 20 dB), fig4a_mm_only.m (N = 12)
% and fig4b_grid.m (N = 12), for drops d1..d2; merged by merge_fig4_prod.m.
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();  N = 12;  rc = [2, N/2];  nIt = 50;  Plist = [10 20];
steps = [2 1 1/2 1/4 1/8 1/10 1/16 4/99];  S = numel(steps);  D = d2 - d1 + 1;
C.hist = zeros(numel(Plist), D, nIt + 1);  C.itStop = zeros(numel(Plist), D);
A.histMM = zeros(D, nIt + 1);  A.time = zeros(1, D);
B.G = zeros(1, S);
[B.F, B.it, B.time, B.Fgrid, B.itgrid, B.timegrid] = deal(zeros(S, D));
[B.Fmm, B.itmm, B.timemm] = deal(zeros(1, D));
for ii = 1:D
    dI = d1 + ii - 1;
    for iP = 1:numel(Plist)                                   % fig4_convergence.m
        pr = prm;  pr.N = N;  pr.P_dB = Plist(iP);  pr.aoTol = 0;  pr.aoMaxIter = nIt;
        sc = gen_scenario(pr, prm.seed + dI);  sc.anDir = true;
        T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
        [~, ~, ~, h] = ao_optimize(sc, T0, pr, 'full');
        C.hist(iP, ii, :) = h;
        stop = find(diff(h) < prm.aoTol*max(1, abs(h(2:end))), 1);
        if isempty(stop), stop = nIt; end
        C.itStop(iP, ii) = stop;
    end
    pr = prm;  pr.N = N;  pr.P_dB = 20;  pr.aoTol = 0;  pr.aoMaxIter = nIt;  pr.gridStep = 0;   % fig4a_mm_only.m
    sc = gen_scenario(pr, prm.seed + dI);  sc.anDir = true;
    T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
    t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pr, 'full');  A.time(ii) = toc(t1);  A.histMM(ii, :) = h;
    pr = prm;  pr.N = N;  pr.P_dB = 20;                       % fig4b_grid.m
    sc = gen_scenario(pr, prm.seed + dI);  sc.anDir = true;
    T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
    for s = 1:S
        B.G(s) = numel(-sc.A/2 : steps(s) : sc.A/2)^2;
        pa = pr;  pa.gridStep = steps(s);
        t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pa, 'full');
        B.time(s, ii) = toc(t1);  B.F(s, ii) = h(end);  B.it(s, ii) = numel(h) - 1;
        pg = pa;  pg.mmMaxIter = 0;
        t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pg, 'full');
        B.timegrid(s, ii) = toc(t1);  B.Fgrid(s, ii) = h(end);  B.itgrid(s, ii) = numel(h) - 1;
    end
    pm = pr;  pm.gridStep = 0;
    t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');
    B.timemm(ii) = toc(t1);  B.Fmm(ii) = h(end);  B.itmm(ii) = numel(h) - 1;
    fprintf('part %d: drop %d done\n', d1, dI);
end
save('-v7', sprintf('/tmp/claude-0/s/991760004660/scratchpad/rev38b/out/fig4_prod_%d.mat', d1), 'C', 'A', 'B', 'steps');
fprintf('JOBDONE %d\n', d1);
end

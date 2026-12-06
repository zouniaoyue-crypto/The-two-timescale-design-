function res = fig4b_grid(prm, N)
%FIG4B_GRID  Fig. 3(b) of main.tex, redesign candidate (rev-32c; not yet in main.tex):
%   converged objective value of (P3) versus the number of grid points |G| of Stage 1 of
%   Algorithm 1, for N MAs at P_tot/sigma^2 = 20 dB. The grid spacings res.steps (in lambda)
%   run from the 4 x 4 grid (spacing 4 lambda/3) through lambda, lambda/2 and its fractions to
%   lambda/20, i.e., |G| = 16 ... 6561 for A = 4 lambda, so that all points lie within the
%   x-axis [10, 10^4] of Fig. 3(b) (rev-32d; rev-32c used 2 lambda ... lambda/32, |G| = 9 ...
%   16641); lambda/10 is the setting of Sec. V-A.
%   Every run uses the default stopping rule (prm.aoTol, prm.aoMaxIter), the UPA
%   initialization with lambda/2 spacing and the steered AN, on the drops of all figures.
%   One file per N (results/fig4b_grid_N<N>.mat), so that N = 8 and N = 12 can run in
%   parallel; plot_fig4b.m reads both.
%     res.G, res.steps            : number of grid points and spacing (lambda) per column
%     res.F, res.it, res.time     : Algorithm 1 per spacing and drop (objective value of
%                                   (P3), AO iterations, run time in s)
%     res.Fmm, res.itmm, res.timemm : MM only (prm.gridStep = 0), independent of |G|
%     res.Fgrid, res.itgrid, res.timegrid : grid search only (prm.mmMaxIter = 0); not plotted,
%                                   kept for reference (rev-32b analysis, I725)

if nargin < 1 || isempty(prm), prm = default_params(); end
if nargin < 2 || isempty(N), N = prm.N; end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
res.N     = N;
res.P_dB  = 20;
res.steps = [4/3 1 1/2 1/4 1/8 1/10 1/16 1/20];
D = prm.numDrops;  S = numel(res.steps);
pr = prm;  pr.N = N;  pr.P_dB = res.P_dB;
rc = [ceil(N/4), 4];                                             % 2 x 4 or 3 x 4 UPA
res.G = zeros(1, S);
[res.F, res.it, res.time, res.Fgrid, res.itgrid, res.timegrid] = deal(zeros(S, D));
[res.Fmm, res.itmm, res.timemm] = deal(zeros(1, D));
t0 = tic;
for dI = 1:D
    sc = gen_scenario(pr, prm.seed + dI);
    sc.anDir = true;                                             % proposed design (steered AN)
    T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
    for s = 1:S
        res.G(s) = numel(-sc.A/2 : res.steps(s) : sc.A/2)^2;
        pa = pr;  pa.gridStep = res.steps(s);                    % Algorithm 1
        t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pa, 'full');
        res.time(s, dI) = toc(t1);  res.F(s, dI) = h(end);  res.it(s, dI) = numel(h) - 1;
        pg = pa;  pg.mmMaxIter = 0;                              % grid search only
        t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pg, 'full');
        res.timegrid(s, dI) = toc(t1);  res.Fgrid(s, dI) = h(end);  res.itgrid(s, dI) = numel(h) - 1;
    end
    pm = pr;  pm.gridStep = 0;                                   % MM only
    t1 = tic;  [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');
    res.timemm(dI) = toc(t1);  res.Fmm(dI) = h(end);  res.itmm(dI) = numel(h) - 1;
    if mod(dI, 10) == 0
        fprintf('fig4b_grid: N = %d, %d of %d drops (%.0f s)\n', N, dI, D, toc(t0));
    end
end
fprintf('fig4b_grid: N = %d: Algorithm 1 %.3f (coarsest grid) -> %.3f (lambda/10), MM only %.3f\n', ...
        N, mean(res.F(1, :)), mean(res.F(res.steps == 1/10, :)), mean(res.Fmm));
save(fullfile(results_dir(), sprintf('fig4b_grid_N%d.mat', N)), 'res', 'prm', '-v7');
end

function res = fig4_convergence(prm)
%FIG4_CONVERGENCE  Fig. 3(a) of main.tex: convergence of Algorithm 1 (since rev-32 the figure
%   shows the 20 dB trajectories for N = 8 and 12, together with the MM-only trajectories of
%   fig4a_mm_only.m; Fig. 3(b) comes from fig4b_grid.m; both panels are drawn by
%   fig4_redesign_replot.m. The 10 dB runs and the random initializations stay in the results.)
%   Objective value of (P3) versus the number of AO iterations, averaged over
%   prm.numDrops random drops (the same drops as in Figs. 5-7), for four settings
%   (N, P_tot/sigma^2) in {8, 12} x {10, 20} dB, with the UPA initialization. To show the
%   complete trajectories, the stopping criterion is disabled (aoTol = 0) and every run
%   performs res.nIt iterations. In addition, the script stores
%     res.itStop  : iteration at which Algorithm 1 with the default tolerance prm.aoTol
%                   terminates (per setting and drop);
%     res.histRnd : trajectories from two random initializations (N = 8, 20 dB);
%     res.histMM  : trajectories without the grid search of Stage 1, i.e., pure
%                   element-wise MM updates (prm.gridStep = 0; N = 8), stored as
%                   numel(res.Plist) x numDrops x (nIt + 1), i.e., for 10 and 20 dB (rev-17;
%                   result files before rev-17 hold the 20 dB trajectories only, as a
%                   numDrops x (nIt + 1) array; extra_fig4_mm10.m adds the 10 dB ones).
%   (Result files of rev-7 also contain res.essrIt, the Monte Carlo ESSR of the iterates for
%   N = 8, 20 dB, which was removed from Fig. 3 in rev-8 and is no longer computed.)
%   The UPA initialization is the centered 2 x (N/2) UPA with lambda/2 spacing, i.e., the FPA
%   positions (2 x 6 for N = 12 since rev-38; a 3 x 4 UPA before).
%   Since rev-27, all runs use the objective of the proposed design with steered AN
%   (sc.anDir = true).

if nargin < 1, prm = default_params(); end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
res.Nlist = [8 12];
res.Plist = [10 20];
res.nIt   = 50;
D = prm.numDrops;
res.hist   = zeros(numel(res.Nlist), numel(res.Plist), D, res.nIt + 1);
res.itStop = zeros(numel(res.Nlist), numel(res.Plist), D);
res.histRnd = zeros(2, D, res.nIt + 1);
res.histMM  = zeros(numel(res.Plist), D, res.nIt + 1);
for iN = 1:numel(res.Nlist)
    for iP = 1:numel(res.Plist)
        pr = prm;  pr.N = res.Nlist(iN);  pr.P_dB = res.Plist(iP);
        pr.aoTol = 0;  pr.aoMaxIter = res.nIt;                 % complete trajectories
        rc = [2, pr.N/2];                                      % 2 x (N/2) UPA = FPA (rev-38)
        t0 = tic;
        for dI = 1:D
            sc = gen_scenario(pr, prm.seed + dI);
            sc.anDir = true;                                   % proposed design (rev-27)
            T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
            [~, ~, ~, h] = ao_optimize(sc, T0, pr, 'full');
            res.hist(iN, iP, dI, :) = h;
            stop = find(diff(h) < prm.aoTol*max(1, abs(h(2:end))), 1);
            if isempty(stop), stop = res.nIt; end
            res.itStop(iN, iP, dI) = stop;
            if pr.N == 8 && pr.P_dB == 20
                rng(prm.seed + dI + 7919);                     % as in evaluate_schemes.m
                for i = 1:2
                    [~, ~, ~, h] = ao_optimize(sc, random_positions(sc), pr, 'full');
                    res.histRnd(i, dI, :) = h;
                end
            end
            if pr.N == 8                                       % MM only (no grid search)
                pm = pr;  pm.gridStep = 0;
                [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');
                res.histMM(iP, dI, :) = h;
            end
        end
        hm = squeeze(mean(res.hist(iN, iP, :, :), 3));
        fprintf('fig4: N = %d, P = %d dB (%.0f s): F = %.3f -> %.3f (1 it: %.3f), stop at %.1f its on average\n', ...
                pr.N, pr.P_dB, toc(t0), hm(1), hm(end), hm(2), mean(res.itStop(iN, iP, :)));
    end
end
save(fullfile(results_dir(), 'fig4_convergence.mat'), 'res', 'prm', '-v7');
% Fig. 3 is drawn by fig4_redesign_replot.m (rev-32), which also needs fig4a_mm_only.mat and
% fig4b_grid_N8.mat, fig4b_grid_N12.mat; the single-panel plot_fig4.m was removed.
end

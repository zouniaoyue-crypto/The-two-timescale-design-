function res = fig4a_mm_only(prm)
%FIG4A_MM_ONLY  Fig. 4 of main.tex (rev-32; 100 iterations since rev-41):
%   trajectories of the MM-only variant, i.e., Algorithm 1 without the grid search of
%   Stage 1 (prm.gridStep = 0), for N in {8, 12} at P_tot/sigma^2 = 20 dB. The settings are
%   those of fig4_convergence.m (same drops, UPA initialization with lambda/2 spacing, steered
%   AN, aoTol = 0, res.nIt iterations), whose res.hist provides the Algorithm 1 curves of
%   Fig. 4(a). Fig. 4(a) draws the first 50 iterations; Fig. 4(b) draws the mean objective after
%   res.nIt = 100 iterations as the MM-only reference (rev-41: the MM-only curves level off only
%   after about 100 iterations; with the AO stopping criterion and at most 50 iterations, 23-32%
%   of the runs stopped at the iteration limit). The first 50 iterations equal those of the
%   rev-38 file (50 iterations). Run time: about 4 s per drop and N in Octave.
%   The first 51 values for N = 8 equal res.histMM(2, :, :) of fig4_convergence.mat
%   (checked to 1e-14 in rev-32b); fig4_convergence.m computes MM only for N = 8 alone.
%     res.histMM : numel(res.Nlist) x numDrops x (nIt + 1) objective values of (P3)
%     res.time   : numel(res.Nlist) x numDrops run times (s)

if nargin < 1, prm = default_params(); end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
res.Nlist = [8 12];
res.P_dB  = 20;
res.nIt   = 100;                                    % rev-41 (was 50)
D = prm.numDrops;
res.histMM = zeros(numel(res.Nlist), D, res.nIt + 1);
res.time   = zeros(numel(res.Nlist), D);
for iN = 1:numel(res.Nlist)
    pr = prm;  pr.N = res.Nlist(iN);  pr.P_dB = res.P_dB;
    pr.aoTol = 0;  pr.aoMaxIter = res.nIt;  pr.gridStep = 0;     % complete MM-only trajectories
    rc = [2, pr.N/2];                                            % 2 x (N/2) UPA = FPA (rev-38)
    t0 = tic;
    for dI = 1:D
        sc = gen_scenario(pr, prm.seed + dI);
        sc.anDir = true;                                         % proposed design (steered AN)
        T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
        t1 = tic;
        [~, ~, ~, h] = ao_optimize(sc, T0, pr, 'full');
        res.time(iN, dI) = toc(t1);
        res.histMM(iN, dI, :) = h;
    end
    hm = squeeze(mean(res.histMM(iN, :, :), 2));
    fprintf('fig4a_mm_only: N = %d (%.0f s): F = %.3f -> %.3f (20 its), %.3f (50 its), %.3f (%d its)\n', ...
            pr.N, toc(t0), hm(1), hm(21), hm(51), hm(end), res.nIt);
end
save(fullfile(results_dir(), 'fig4a_mm_only.mat'), 'res', 'prm', '-v7');
end

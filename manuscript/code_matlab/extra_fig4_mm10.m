function res = extra_fig4_mm10(prm)
%EXTRA_FIG4_MM10  Adds the "MM only" trajectories at 10 dB to the Fig. 3 results (rev-17).
%   Result files of fig4_convergence.m before rev-17 contain the trajectories of Algorithm 1
%   without the grid search of Stage 1 (prm.gridStep = 0; N = 8) only for 20 dB, as a
%   numDrops x (nIt + 1) array res.histMM. This script computes the same trajectories for
%   10 dB with the identical drops, UPA initialization and settings, stores res.histMM as
%   numel(res.Plist) x numDrops x (nIt + 1) (the format of fig4_convergence.m since rev-17),
%   and replots Fig. 3. As a check, it recomputes the 20 dB trajectories of the first drops
%   and compares them with the stored ones (ao_optimize.m is deterministic).

if nargin < 1, prm = default_params(); end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
f = fullfile(results_dir(), 'fig4_convergence.mat');
S = load(f);  res = S.res;  prmF = S.prm;
if ndims(res.histMM) == 3
    fprintf('extra_fig4_mm10: %s already holds the MM-only trajectories for all SNRs\n', f);
    return;
end
D = size(res.histMM, 1);
iP20 = find(res.Plist == 20);  iP10 = find(res.Plist == 10);
hMM = zeros(numel(res.Plist), D, res.nIt + 1);
hMM(iP20, :, :) = reshape(res.histMM, [1, D, res.nIt + 1]);
pr = prmF;  pr.N = 8;  pr.aoTol = 0;  pr.aoMaxIter = res.nIt;
T0 = upa_positions(pr.N, 2, 4, 0.5);
% check: recompute the 20 dB trajectories of the first two drops
for dI = 1:2
    pm = pr;  pm.P_dB = 20;  pm.gridStep = 0;
    sc = gen_scenario(pm, prmF.seed + dI);
    [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');
    fprintf('check drop %d (20 dB): max |recomputed - stored| = %.2e\n', dI, max(abs(h(:).' - res.histMM(dI, :))));
end
t0 = tic;
for dI = 1:D
    pm = pr;  pm.P_dB = 10;  pm.gridStep = 0;
    sc = gen_scenario(pm, prmF.seed + dI);
    [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');
    hMM(iP10, dI, :) = h;
end
res.histMM = hMM;
fprintf('extra_fig4_mm10: 10 dB MM only, %d drops (%.0f s): F = %.3f -> %.3f\n', D, toc(t0), ...
        mean(hMM(iP10, :, 1)), mean(hMM(iP10, :, end)));
prm = prmF;                                      % keep the parameters of the original run
save(f, 'res', 'prm', '-v7');
% Fig. 3 is drawn by fig4_redesign_replot.m since rev-32 (plot_fig4.m removed).
end

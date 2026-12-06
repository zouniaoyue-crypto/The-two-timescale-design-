function out = pilot_mm(drops, N, outfile)
%PILOT_MM  Scratch experiment (not part of the repository): 50-iteration trajectories of the
%   MM-only variant (no grid search in Stage 1) at 20 dB, with the settings of
%   fig4_convergence.m (UPA initialization with lambda/2 spacing, steered AN, aoTol = 0).
%   Repository functions are used read-only; nothing is written to results/.
repo = '/home/user/The-two-timescale-design-/manuscript/ma_secrecy_matlab';
addpath(repo);  addpath(fullfile(repo, 'functions'));
prm = default_params();
nIt = 50;
pr = prm;  pr.N = N;  pr.P_dB = 20;  pr.aoTol = 0;  pr.aoMaxIter = nIt;  pr.gridStep = 0;
rc = [ceil(N/4), 4];
out.drops = drops;  out.N = N;  out.hist = nan(numel(drops), nIt + 1);  out.time = nan(numel(drops), 1);
for d = 1:numel(drops)
    sc = gen_scenario(pr, prm.seed + drops(d));  sc.anDir = true;
    T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
    t0 = tic;
    [~, ~, ~, h] = ao_optimize(sc, T0, pr, 'full');
    out.time(d) = toc(t0);
    out.hist(d, 1:numel(h)) = h;
    if mod(d, 10) == 0, fprintf('MM-only N=%d: %d drops done\n', N, d); end
    save('-v7', outfile, 'out');
end
end

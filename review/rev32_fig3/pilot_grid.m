function out = pilot_grid(drops, steps, Plist, Nlist, outfile)
%PILOT_GRID  Scratch pilot (not part of the repository): converged objective of (P3),
%   AO iterations and run time of Algorithm 1 versus the Stage-1 grid spacing, with and
%   without the MM refinement of Stage 2, plus the MM-only variant (no grid search).
%   Same drops, initialization (UPA, lambda/2) and steered AN as fig4_convergence.m.
%   Repository functions are used read-only; nothing is written to results/.
repo = '/home/user/The-two-timescale-design-/manuscript/ma_secrecy_matlab';
addpath(repo);  addpath(fullfile(repo, 'functions'));
prm = default_params();
nS = numel(steps);  nD = numel(drops);  nP = numel(Plist);  nN = numel(Nlist);
out.steps = steps;  out.drops = drops;  out.Plist = Plist;  out.Nlist = Nlist;
out.G = zeros(1, nS);
out.F = nan(nN, nP, nS, 2, nD);  out.it = out.F;  out.time = out.F;   % 2: with MM / grid only
out.Fmm = nan(nN, nP, nD);  out.itmm = out.Fmm;  out.timemm = out.Fmm;
for iN = 1:nN
  for iP = 1:nP
    pr = prm;  pr.N = Nlist(iN);  pr.P_dB = Plist(iP);
    rc = [ceil(pr.N/4), 4];
    for d = 1:nD
      sc = gen_scenario(pr, prm.seed + drops(d));
      sc.anDir = true;
      T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
      for s = 1:nS
        out.G(s) = numel(-sc.A/2 : steps(s) : sc.A/2)^2;
        for v = 1:2
          pv = pr;  pv.gridStep = steps(s);
          if v == 2, pv.mmMaxIter = 0; end
          t0 = tic;
          [~, ~, ~, h] = ao_optimize(sc, T0, pv, 'full');
          out.time(iN, iP, s, v, d) = toc(t0);
          out.F(iN, iP, s, v, d) = h(end);  out.it(iN, iP, s, v, d) = numel(h) - 1;
        end
      end
      pm = pr;  pm.gridStep = 0;
      t0 = tic;
      [~, ~, ~, h] = ao_optimize(sc, T0, pm, 'full');
      out.timemm(iN, iP, d) = toc(t0);
      out.Fmm(iN, iP, d) = h(end);  out.itmm(iN, iP, d) = numel(h) - 1;
      fprintf('N=%d P=%d drop %d done\n', Nlist(iN), Plist(iP), drops(d));
      save('-v7', outfile, 'out');
    end
  end
end
end

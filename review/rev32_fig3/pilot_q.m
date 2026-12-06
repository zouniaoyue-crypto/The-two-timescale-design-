function out = pilot_q(drops, Qlist, P_dB, N, outfile)
%PILOT_Q  Scratch pilot (not part of the repository): sensitivity of the AN-power search
%   to its grid size Q. For each drop, Algorithm 1 (default settings, UPA initialization,
%   steered AN) gives the antenna positions; for these fixed positions, the optimal value of
%   (P3.1) over q is computed (i) by a single uniform grid of Q points (as described in the
%   text), (ii) by the coarse-to-fine search of power_opt.m with Q points per level (as
%   implemented), and (iii) by a reference grid of 20001 points. In addition, Algorithm 1
%   is rerun end to end with prm.nGrid = Q.
repo = '/home/user/The-two-timescale-design-/manuscript/ma_secrecy_matlab';
addpath(repo);  addpath(fullfile(repo, 'functions'));
prm = default_params();  prm.N = N;  prm.P_dB = P_dB;
rc = [ceil(N/4), 4];
nQ = numel(Qlist);  nD = numel(drops);
out.Qlist = Qlist;  out.single = nan(nD, nQ);  out.c2f = out.single;  out.ref = nan(nD, 1);
out.aoF = nan(nD, nQ);  out.aoIt = out.aoF;  out.aoTime = out.aoF;  out.qfrac = nan(nD, 1);
for d = 1:nD
    sc = gen_scenario(prm, prm.seed + drops(d));  sc.anDir = true;
    T0 = upa_positions(sc.N, rc(1), rc(2), 0.5);
    [T, ~, q] = ao_optimize(sc, T0, prm, 'full');
    [eta, xi, psi] = rate_coeffs(sc, T);
    M = sc.M;  P = sc.P;  qmax = P/(N - M);
    G = @(qv) sum(log2(1 + repmat(eta, 1, numel(qv)) .* secrecy_wf(eta, xi ./ (qv*psi + sc.sbe), P - (N - M)*qv, prm.nBisect)) ...
                - log2(1 + (xi ./ (qv*psi + sc.sbe)) .* secrecy_wf(eta, xi ./ (qv*psi + sc.sbe), P - (N - M)*qv, prm.nBisect)), 1);
    out.ref(d) = max(G(linspace(0, qmax, 20001)));
    out.qfrac(d) = (N - M)*q/P;
    for k = 1:nQ
        out.single(d, k) = max(G(linspace(0, qmax, Qlist(k))));
        pq = prm;  pq.nGrid = Qlist(k);
        [~, ~, Gb] = power_opt(sc, T, pq, 'full');
        out.c2f(d, k) = Gb;
        t0 = tic;
        [~, ~, ~, h] = ao_optimize(sc, T0, pq, 'full');
        out.aoTime(d, k) = toc(t0);  out.aoF(d, k) = h(end);  out.aoIt(d, k) = numel(h) - 1;
    end
    fprintf('Q pilot drop %d done\n', drops(d));
    save('-v7', outfile, 'out');
end
end

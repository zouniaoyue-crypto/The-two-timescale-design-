function res = extra_inst_csi(prm, Pvec, drops, nCI, nEve, tag)
%EXTRA_INST_CSI  Candidate result for the author (rev-23, review item V-13; not in main.tex):
%   ESSR of an ideal instantaneous-CSI MA design (performance upper bound) versus the
%   proposed two-timescale design (Algorithm 1 of main.tex).
%
%   Channel model used for BOTH designs in this study. The paper models the NLoS components
%   as spatially uncorrelated, which defines the channel only at the antenna positions. A
%   design that re-optimizes the positions in every CI needs the channel at every candidate
%   position, i.e., a spatially consistent field; with a white field the per-CI search
%   would pick ever better NLoS values on finer grids. Hence, the NLoS component of each
%   LU and of Eve is modeled here as an independent 3D-isotropic scattering field over the
%   movable region with correlation sinc(2 d / lambda) (zero at multiples of lambda/2,
%   i.e., the paper's model for half-wavelength-spaced antennas), drawn independently in
%   every CI. The LoS components, path losses and Rician factors are those of the paper.
%
%   Ideal instantaneous-CSI MA design (per CI, no CSI overhead or movement delay): the BS
%   knows the LU channels at all points of the grid over C (spacing prm.gridStep) and the
%   statistical CSI of Eve. In every CI, starting from the proposed design (positions
%   snapped to the grid), it maximizes
%       sum_m log2(1 + p_m / (sigma^2 [(H^H H)^{-1}]_mm))
%            - log2(1 + p_m (kappa_e Xbar_m + 1) / (q (kappa_e Ybar + N - M) + zeta_e^{-1}))
%   (instantaneous LU rates; conditional means of Lemma 1 for Eve, as in (24)) by AO:
%   per-MA exhaustive search over the feasible grid points and secrecy water-filling with
%   the one-dimensional search over q. Its ESSR uses the exact LU rates and the exact
%   ergodic wiretap rates (Monte Carlo over the NLoS field of Eve, nEve samples per CI).
%
%   Proposed design: Algorithm 1 (statistical CSI, same drops/seeds as Fig. 5), evaluated
%   (i) under the same correlated field model (essrPropCorr) and (ii) under the i.i.d.
%   NLoS model of the paper (essrPropIid, as in Fig. 5(a)).
%
%   res = extra_inst_csi(prm, Pvec, drops, nCI, nEve, tag) saves results/extra_inst_csi<tag>.mat

if nargin < 1 || isempty(prm),   prm = default_params(); end
if nargin < 2 || isempty(Pvec),  Pvec = 0:5:30; end
if nargin < 3 || isempty(drops), drops = 1:20; end
if nargin < 4 || isempty(nCI),   nCI = 100; end
if nargin < 5 || isempty(nEve),  nEve = 64; end
if nargin < 6, tag = ''; end

lam = prm.lambda;  N = prm.N;  M = prm.M;
xs = -prm.A/2 : prm.gridStep : prm.A/2;
[GX, GY] = meshgrid(xs, xs);
Gp = [GX(:), GY(:)];                       % K x 2 grid points
K = size(Gp, 1);
Dg = sqrt((Gp(:,1) - Gp(:,1).').^2 + (Gp(:,2) - Gp(:,2).').^2);
Rg = sinc(2*Dg/lam);                       % 3D-isotropic correlation over the grid
[V, L] = eig((Rg + Rg')/2);
l = real(diag(L));  keep = l > 1e-9*max(l);
Rh = V(:, keep) * diag(sqrt(l(keep)));     % K x r, Rg ~= Rh Rh^H
fprintf('extra_inst_csi%s: grid %d points, field rank %d\n', tag, K, nnz(keep));

D = numel(drops);  nP = numel(Pvec);
res.Pvec = Pvec;  res.drops = drops;  res.nCI = nCI;  res.nEve = nEve;
res.essrInst = zeros(nP, D);  res.essrPropCorr = zeros(nP, D);  res.essrPropIid = zeros(nP, D);
res.Finst = zeros(nP, D);     res.Fprop = zeros(nP, D);
res.anfracInst = zeros(nP, D);  res.moveDist = zeros(nP, D);
for iP = 1:nP
    pr = prm;  pr.P_dB = Pvec(iP);
    for iD = 1:D
        t0 = tic;
        dI = drops(iD);
        sc = gen_scenario(pr, prm.seed + dI);
        out = evaluate_schemes(sc, pr, {'MA_full'}, prm.seed + dI);   % proposed design
        Tp = out.MA_full.T;  pp = out.MA_full.p;  qp = out.MA_full.q;
        res.essrPropIid(iP, iD) = out.MA_full.essr;
        rng(prm.seed + 7*dI + 1000*iP + 99991);
        res.essrPropCorr(iP, iD) = mc_corr(sc, Tp, pp, qp, prm.S, lam);
        % ---------------- ideal instantaneous-CSI MA design ----------------
        idx0 = snap_idx(Tp, Gp, sc);
        k0 = 2*pi/lam;
        HbarG = exp(1j*k0*(Gp*sc.au));          % K x M LoS of the LUs over the grid
        gbarG = exp(1j*k0*(Gp*sc.ae));          % K x 1 LoS of Eve over the grid
        aL = sqrt(sc.beta.*sc.kappa./(sc.kappa + 1)).';   aN = sqrt(sc.beta./(sc.kappa + 1)).';
        ke = sc.kappa_e;
        Rb = zeros(M, 1);  Re = zeros(M, 1);  Fs = 0;  af = 0;  mv = 0;
        for c = 1:nCI
            W = (randn(size(Rh, 2), M) + 1j*randn(size(Rh, 2), M))/sqrt(2);
            HG = HbarG.*aL + (Rh*W).*aN;        % K x M LU channels over the grid
            idx = idx0;  p = pp;  q = qp;
            Fcur = inst_obj(HG, gbarG, idx, p, q, sc);
            for it = 1:2
                for n = 1:N
                    [idx, Fcur] = inst_sweep_n(HG, gbarG, Gp, idx, n, p, q, sc);
                end
                [p2, q2, F2] = inst_power(HG, gbarG, idx, sc, pr);
                if F2 >= Fcur, p = p2;  q = q2;  Fcur = F2; end
            end
            Fs = Fs + Fcur;  af = af + (N - M)*q/sc.P;
            mv = mv + mean(sqrt(sum((Gp(idx,:) - Gp(idx0,:)).^2, 2)));
            % exact rates for this CI
            H = HG(idx, :);
            Gi = inv(H'*H);
            dg = real(diag(Gi));
            Rb = Rb + log2(1 + p(:)./(sc.sigma2(:).*dg));
            Rsel = Rg(idx, idx);
            C = chol(Rsel + 1e-12*eye(N), 'lower');
            gt = C*((randn(N, nEve) + 1j*randn(N, nEve))/sqrt(2));
            g = sqrt(sc.beta_e)*(sqrt(ke/(ke + 1))*repmat(gbarG(idx), 1, nEve) + sqrt(1/(ke + 1))*gt);
            u = H'*g;                            % M x nEve
            w = Gi*u;                            % (H^H H)^{-1} H^H g
            X = abs(w).^2 ./ dg;                 % |g^H wbar_m|^2
            Y = real(sum(abs(g).^2, 1) - sum(conj(u).*w, 1));
            Re = Re + mean(log2(1 + (p(:)*ones(1, nEve)).*X ./ (q*ones(M, 1)*Y + sc.sigma2e)), 2);
        end
        Rb = Rb/nCI;  Re = Re/nCI;
        res.essrInst(iP, iD) = sum(max(Rb - Re, 0));
        res.Finst(iP, iD) = Fs/nCI;  res.Fprop(iP, iD) = out.MA_full.F;
        res.anfracInst(iP, iD) = af/nCI;  res.moveDist(iP, iD) = mv/nCI;
        fprintf('  P = %2d dB, drop %3d: inst %.3f | proposed corr %.3f, iid %.3f (%.0f s)\n', ...
                Pvec(iP), dI, res.essrInst(iP, iD), res.essrPropCorr(iP, iD), ...
                res.essrPropIid(iP, iD), toc(t0));
    end
    save(fullfile(results_dir(), ['extra_inst_csi' tag '.mat']), 'res', 'prm');
end
end

% ------------------------------------------------------------------------------------------
function F = inst_obj(HG, gbarG, idx, p, q, sc)
% per-CI objective (instantaneous LU rates, conditional-mean wiretap rates)
H = HG(idx, :);  gb = gbarG(idx);
Gi = inv(H'*H);  dg = real(diag(Gi));
u = H'*gb;  w = Gi*u;
Xb = abs(w).^2 ./ dg;
Yb = real(numel(idx) - u'*w);
[xi, psi] = deal(sc.kappa_e*Xb + 1, sc.kappa_e*Yb + numel(idx) - sc.M);
F = sum(log2(1 + p(:)./(sc.sigma2(:).*dg)) - log2(1 + p(:).*xi ./ (q*psi + sc.sbe)));
end

function [idx, Fbest] = inst_sweep_n(HG, gbarG, Gp, idx, n, p, q, sc)
% exhaustive search of MA n over the feasible grid points (rank-one updates, vectorized)
N = numel(idx);  M = sc.M;
oth = idx([1:n-1, n+1:N]);
Ho = HG(oth, :);  go = gbarG(oth);
A = inv(Ho'*Ho);                           % (H_{-n}^H H_{-n})^{-1}
uo = Ho'*go;                               % M x 1
dist = sqrt((Gp(:,1) - Gp(oth,1).').^2 + (Gp(:,2) - Gp(oth,2).').^2);
feas = all(dist >= sc.Dmin - 1e-9, 2);
feas(idx(n)) = true;
cand = find(feas);
Rc = HG(cand, :);                          % rows r_k (Kc x M)
B = A*Rc';                                 % A r_k^H  (M x Kc)
s = 1 + real(sum(Rc.' .* B, 1));           % 1 + r_k A r_k^H
dg = real(diag(A)) - abs(B).^2 ./ s;       % [(G_{-n} + r^H r)^{-1}]_mm
uk = uo + Rc' .* gbarG(cand).';            % u = H^H gbar (M x Kc)
v = A*uk;
cc = sum(conj(B).*uk, 1);
w = v - B.*(cc ./ s);                      % Gi u
Xb = abs(w).^2 ./ dg;
Yb = real(N - sum(conj(uk).*w, 1));
xi = sc.kappa_e*Xb + 1;  psi = sc.kappa_e*Yb + N - M;
F = sum(log2(1 + p(:)./(sc.sigma2(:).*dg)) - log2(1 + p(:).*xi ./ (q*psi + sc.sbe)), 1);
[Fbest, j] = max(F);
Fcur = F(cand == idx(n));
if Fcur >= Fbest, Fbest = Fcur; else, idx(n) = cand(j); end
end

function [p, q, Fbest] = inst_power(HG, gbarG, idx, sc, prm)
% secrecy water-filling + one-dimensional search over q with the per-CI gains
H = HG(idx, :);  gb = gbarG(idx);  N = numel(idx);  M = sc.M;  P = sc.P;
Gi = inv(H'*H);  dg = real(diag(Gi));
u = H'*gb;  w = Gi*u;
xi = sc.kappa_e*abs(w).^2 ./ dg + 1;
psi = sc.kappa_e*real(N - u'*w) + N - M;
eta = 1 ./ (sc.sigma2(:).*dg);
qmax = P/(N - M);
f = @(qv) Gq(qv);
x = linspace(0, qmax, prm.nGrid);  y = f(x);
[f1, i] = max(y);
x2 = linspace(x(max(i-1, 1)), x(min(i+1, numel(x))), prm.nGrid);  y2 = f(x2);
[Fbest, j] = max(y2);  q = x2(j);
if f1 > Fbest, Fbest = f1;  q = x(i); end
th = xi ./ (q*psi + sc.sbe);
p = secrecy_wf(eta, th, P - (N - M)*q, prm.nBisect);
    function val = Gq(qv)
        qv = reshape(qv, 1, []);
        thq = xi ./ (qv*psi + sc.sbe);
        pq = secrecy_wf(eta, thq, P - (N - M)*qv, prm.nBisect);
        val = sum(log2(1 + repmat(eta, 1, numel(qv)).*pq) - log2(1 + thq.*pq), 1);
    end
end

function idx = snap_idx(T, Gp, sc)
% nearest feasible grid points for the positions T, one MA after the other
N = size(T, 1);  idx = zeros(N, 1);
for n = 1:N
    d = sum((Gp - T(n,:)).^2, 2);
    [~, ord] = sort(d);
    for k = ord.'
        if n == 1 || all(sqrt(sum((Gp(idx(1:n-1),:) - Gp(k,:)).^2, 2)) >= sc.Dmin - 1e-9)
            idx(n) = k;  break;
        end
    end
end
end

function essr = mc_corr(sc, T, p, q, S, lam)
% Monte Carlo ESSR of fixed positions T under the correlated NLoS field model
N = sc.N;  M = sc.M;  k0 = 2*pi/lam;
Dt = sqrt((T(:,1) - T(:,1).').^2 + (T(:,2) - T(:,2).').^2);
C = chol(sinc(2*Dt/lam) + 1e-12*eye(N), 'lower');
Hbar = exp(1j*k0*(T*sc.au));  gbar = exp(1j*k0*(T*sc.ae));
aL = sqrt(sc.beta.*sc.kappa./(sc.kappa + 1)).';  aN = sqrt(sc.beta./(sc.kappa + 1)).';
ke = sc.kappa_e;
Rb = zeros(M, 1);  Re = zeros(M, 1);
for s = 1:S
    H = Hbar.*aL + (C*((randn(N, M) + 1j*randn(N, M))/sqrt(2))).*aN;
    g = sqrt(sc.beta_e)*(sqrt(ke/(ke + 1))*gbar + sqrt(1/(ke + 1))*(C*((randn(N, 1) + 1j*randn(N, 1))/sqrt(2))));
    Gi = inv(H'*H);  dg = real(diag(Gi));
    u = H'*g;  w = Gi*u;
    X = abs(w).^2 ./ dg;  Y = real(norm(g)^2 - u'*w);
    Rb = Rb + log2(1 + p(:)./(sc.sigma2(:).*dg));
    Re = Re + log2(1 + p(:).*X ./ (q*Y + sc.sigma2e));
end
essr = sum(max((Rb - Re)/S, 0));
end

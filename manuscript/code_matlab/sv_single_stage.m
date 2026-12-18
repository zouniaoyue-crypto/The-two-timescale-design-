function res = sv_single_stage(prm, field, values, drops, nCI, nEve, tag)
%SV_SINGLE_STAGE  Simulation-verification document (sim_verification.tex; not in main.tex):
%   ideal single-stage (single-timescale) MA design, i.e., antenna positions and power
%   allocation re-optimized in every CI from the instantaneous CSI of the LUs, used as a
%   performance upper bound of the two-timescale designs. It generalizes extra_inst_csi.m
%   (rev-23) to the sweeps of Figs. 5, 7 and 8 and to the steered AN.
%
%   field/values: 'P_dB' (Fig. 5), 'A' (Fig. 7(a)), 'N' (Fig. 7(b)), 'M' (Fig. 8(a)) or
%   'kappae_dB' (Fig. 8(b)); drops: drop indices (seeds prm.seed + drop, as in sweep_schemes.m);
%   nCI: CIs per drop; nEve: NLoS samples of Eve per CI for the exact wiretap rates.
%
%   Channel model. The paper models the NLoS components as spatially uncorrelated, which
%   defines the channel only at the antenna positions; a design that re-selects the positions
%   in every CI needs the channel at every candidate position (with a white field the per-CI
%   search would select ever better NLoS values on finer grids). Hence, the NLoS components
%   of the LUs and of Eve are drawn here from independent spatially consistent fields with the
%   3D-isotropic correlation sinc(2 d / lambda) over the lambda/10 grid of the region (zero
%   correlation at multiples of lambda/2, as in the paper), independently in every CI; LoS
%   components, path losses and Rician factors are those of the paper.
%
%   Single-stage design in every CI (no CSI overhead, no movement delay; Eve is passive, so
%   only its statistical CSI is used, as in the paper): starting from the corresponding
%   two-timescale design snapped to the grid, two AO rounds of (i) exhaustive search of each
%   MA over the feasible grid points and (ii) secrecy water-filling with the one-dimensional
%   search over q maximize
%     sum_m log2(1 + p_m/(sigma_m^2 [(H^H H)^{-1}]_mm))
%         - log2(1 + p_m (kappa_e Xbar_m + 1) / (q Psi + zeta_e^{-1})),
%   with Psi = kappa_e Ybar + N - M (isotropic AN) or (N - M)(kappa_e Ybar + 1) (AN steered
%   toward the LoS component of Eve within the null space), where Xbar_m and Ybar are the
%   conditional means of Lemma 1 for the instantaneous H (exact for the given H).
%   Both AN types are designed (from 'MA_full' and 'MA_ean', respectively) and evaluated with
%   the exact LU rates and the exact wiretap rates (Monte Carlo over the NLoS field of Eve,
%   the same samples for both types); the upper bound of a drop is the better of the two.
%   The two-timescale designs 'MA_full' and 'MA_ean' are also evaluated under this field
%   (S = prm.S samples) for a paired comparison; their i.i.d.-model values equal the sweeps.
%
%   Saves results/sv_ub<tag>.mat with res.values, drops, essrIso, essrDir, essrUB (values x
%   drops), essrPropCorr, essrEanCorr, essrPropIid, essrEanIid, anfracIso, anfracDir,
%   moveIso, moveDir (mean distance per MA and CI from the two-timescale positions, lambda).

if nargin < 1 || isempty(prm),   prm = default_params(); end
if nargin < 4 || isempty(drops), drops = 1:30; end
if nargin < 5 || isempty(nCI),   nCI = 100; end
if nargin < 6 || isempty(nEve),  nEve = 64; end
if nargin < 7, tag = ''; end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
lam = prm.lambda;
nV = numel(values);  D = numel(drops);
Z = zeros(nV, D);
res = struct('field', field, 'values', values, 'drops', drops, 'nCI', nCI, 'nEve', nEve, ...
             'essrIso', Z, 'essrDir', Z, 'essrUB', Z, 'essrPropCorr', Z, 'essrEanCorr', Z, ...
             'essrPropIid', Z, 'essrEanIid', Z, 'anfracIso', Z, 'anfracDir', Z, ...
             'moveIso', Z, 'moveDir', Z);
fieldCache = struct('A', NaN);
for iV = 1:nV
    pr = prm;
    if strcmp(field, 'N')
        pr.N = values(iV);  pr.upaCols = values(iV)/2;  pr.asCols = values(iV)/2;
    else
        pr.(field) = values(iV);
    end
    if fieldCache.A ~= pr.A                          % grid and field factor for this region
        xs = -pr.A/2 : pr.gridStep : pr.A/2;
        [GX, GY] = meshgrid(xs, xs);
        Gp = [GX(:), GY(:)];
        Dg = sqrt((Gp(:,1) - Gp(:,1).').^2 + (Gp(:,2) - Gp(:,2).').^2);
        [V, L] = eig((sinc(2*Dg/lam) + sinc(2*Dg/lam)')/2);
        l = real(diag(L));  keep = l > 1e-9*max(l);
        Rh = V(:, keep) * diag(sqrt(l(keep)));       % K x r, field covariance ~ Rh Rh^H
        clear Dg V L
        fieldCache = struct('A', pr.A, 'Gp', Gp, 'Rh', Rh);
        fprintf('sv_single_stage%s: A = %g lambda, grid %d points, field rank %d\n', ...
                tag, pr.A, size(Gp, 1), size(Rh, 2));
    end
    Gp = fieldCache.Gp;  Rh = fieldCache.Rh;  r = size(Rh, 2);
    for iD = 1:D
        t0 = tic;
        dI = drops(iD);
        sc = gen_scenario(pr, prm.seed + dI);
        out = evaluate_schemes(sc, pr, {'MA_full', 'MA_ean'}, prm.seed + dI);
        des = {out.MA_full, out.MA_ean};
        res.essrPropIid(iV, iD) = des{1}.essr;  res.essrEanIid(iV, iD) = des{2}.essr;
        rng(prm.seed + 7*dI + 1000*iV + 99991);
        res.essrPropCorr(iV, iD) = mc_corr(sc, des{1}.T, des{1}.p, des{1}.q, prm.S, lam, false);
        res.essrEanCorr(iV, iD)  = mc_corr(sc, des{2}.T, des{2}.p, des{2}.q, prm.S, lam, true);
        % ---------------- single-stage design in every CI ----------------
        N = sc.N;  M = sc.M;  k0 = 2*pi/lam;  ke = sc.kappa_e;
        HbarG = exp(1j*k0*(Gp*sc.au));               % K x M LoS of the LUs over the grid
        gbarG = exp(1j*k0*(Gp*sc.ae));               % K x 1 LoS of Eve over the grid
        aL = sqrt(sc.beta.*sc.kappa./(sc.kappa + 1)).';  aN = sqrt(sc.beta./(sc.kappa + 1)).';
        idx0 = {snap_idx(des{1}.T, Gp, sc), snap_idx(des{2}.T, Gp, sc)};
        Rb = zeros(M, 2);  Re = zeros(M, 2);  af = [0 0];  mv = [0 0];
        for c = 1:nCI
            HG = HbarG.*aL + (Rh*((randn(r, M) + 1j*randn(r, M))/sqrt(2))).*aN;
            GT = Rh*((randn(r, nEve) + 1j*randn(r, nEve))/sqrt(2));   % NLoS field of Eve
            for a = 1:2                                % a = 1: isotropic AN, a = 2: steered AN
                dirF = (a == 2);
                idx = idx0{a};  p = des{a}.p;  q = des{a}.q;
                Fcur = inst_obj(HG, gbarG, idx, p, q, sc, dirF);
                for it = 1:2
                    for n = 1:N
                        [idx, Fcur] = inst_sweep_n(HG, gbarG, Gp, idx, n, p, q, sc, dirF);
                    end
                    [p2, q2, F2] = inst_power(HG, gbarG, idx, sc, pr, dirF);
                    if F2 >= Fcur, p = p2;  q = q2;  Fcur = F2; end
                end
                af(a) = af(a) + (N - M)*q/sc.P;
                mv(a) = mv(a) + mean(sqrt(sum((Gp(idx,:) - Gp(idx0{a},:)).^2, 2)));
                % exact rates of this CI
                H = HG(idx, :);  Gi = inv(H'*H);  dg = real(diag(Gi));
                Rb(:, a) = Rb(:, a) + log2(1 + p(:)./(sc.sigma2(:).*dg));
                gb = gbarG(idx);
                g = sqrt(sc.beta_e)*(sqrt(ke/(ke + 1))*repmat(gb, 1, nEve) + sqrt(1/(ke + 1))*GT(idx, :));
                u = H'*g;  w = Gi*u;
                X = abs(w).^2 ./ dg;                   % |g^H wbar_m|^2
                if dirF
                    pd = gb - H*(Gi*(H'*gb));  ud = pd/norm(pd);
                    Y = (N - M)*abs(ud'*g).^2;         % steered AN (per unit q)
                else
                    Y = real(sum(abs(g).^2, 1) - sum(conj(u).*w, 1));   % g^H P g
                end
                Re(:, a) = Re(:, a) + mean(log2(1 + (p(:)*ones(1, nEve)).*X ./ (q*ones(M, 1)*Y + sc.sigma2e)), 2);
            end
        end
        es = sum(max((Rb - Re)/nCI, 0), 1);
        res.essrIso(iV, iD) = es(1);  res.essrDir(iV, iD) = es(2);  res.essrUB(iV, iD) = max(es);
        res.anfracIso(iV, iD) = af(1)/nCI;  res.anfracDir(iV, iD) = af(2)/nCI;
        res.moveIso(iV, iD) = mv(1)/nCI;    res.moveDir(iV, iD) = mv(2)/nCI;
        fprintf('  %s = %g, drop %3d: single-stage iso %.3f dir %.3f | two-timescale corr: prop %.3f, MA-ean %.3f | iid: prop %.3f, MA-ean %.3f (%.0f s)\n', ...
                field, values(iV), dI, es(1), es(2), res.essrPropCorr(iV, iD), res.essrEanCorr(iV, iD), ...
                res.essrPropIid(iV, iD), res.essrEanIid(iV, iD), toc(t0));
    end
    save(fullfile(results_dir(), ['sv_ub' tag '.mat']), 'res', 'prm', '-v7');
end
end

% ------------------------------------------------------------------------------------------
function psi = psi_of(sc, Yb, N, dirF)
if dirF
    psi = (N - sc.M)*(sc.kappa_e*Yb + 1);           % steered AN
else
    psi = sc.kappa_e*Yb + N - sc.M;                 % isotropic null-space AN
end
end

function F = inst_obj(HG, gbarG, idx, p, q, sc, dirF)
% per-CI objective (instantaneous LU rates, conditional-mean wiretap rates)
H = HG(idx, :);  gb = gbarG(idx);  N = numel(idx);
Gi = inv(H'*H);  dg = real(diag(Gi));
u = H'*gb;  w = Gi*u;
xi = sc.kappa_e*abs(w).^2 ./ dg + 1;
psi = psi_of(sc, real(N - u'*w), N, dirF);
F = sum(log2(1 + p(:)./(sc.sigma2(:).*dg)) - log2(1 + p(:).*xi ./ (q*psi + sc.sbe)));
end

function [idx, Fbest] = inst_sweep_n(HG, gbarG, Gp, idx, n, p, q, sc, dirF)
% exhaustive search of MA n over the feasible grid points (rank-one updates, vectorized)
N = numel(idx);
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
xi = sc.kappa_e*abs(w).^2 ./ dg + 1;
psi = psi_of(sc, real(N - sum(conj(uk).*w, 1)), N, dirF);
F = sum(log2(1 + p(:)./(sc.sigma2(:).*dg)) - log2(1 + p(:).*xi ./ (q*psi + sc.sbe)), 1);
[Fbest, j] = max(F);
Fcur = F(cand == idx(n));
if Fcur >= Fbest, Fbest = Fcur; else, idx(n) = cand(j); end
end

function [p, q, Fbest] = inst_power(HG, gbarG, idx, sc, prm, dirF)
% secrecy water-filling + one-dimensional search over q with the per-CI gains
H = HG(idx, :);  gb = gbarG(idx);  N = numel(idx);  M = sc.M;  P = sc.P;
Gi = inv(H'*H);  dg = real(diag(Gi));
u = H'*gb;  w = Gi*u;
xi = sc.kappa_e*abs(w).^2 ./ dg + 1;
psi = psi_of(sc, real(N - u'*w), N, dirF);
eta = 1 ./ (sc.sigma2(:).*dg);
qmax = P/(N - M);
x = linspace(0, qmax, prm.nGrid);  y = Gq(x);
[f1, i] = max(y);
x2 = linspace(x(max(i-1, 1)), x(min(i+1, numel(x))), prm.nGrid);  y2 = Gq(x2);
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

function essr = mc_corr(sc, T, p, q, S, lam, dirF)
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
    X = abs(w).^2 ./ dg;
    if dirF
        pd = gbar - H*(Gi*(H'*gbar));  ud = pd/norm(pd);
        Y = (N - M)*abs(ud'*g)^2;
    else
        Y = real(norm(g)^2 - u'*w);
    end
    Rb = Rb + log2(1 + p(:)./(sc.sigma2(:).*dg));
    Re = Re + log2(1 + p(:).*X ./ (q*Y + sc.sigma2e));
end
essr = sum(max((Rb - Re)/S, 0));
end

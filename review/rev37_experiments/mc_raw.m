function [dg, leak, an] = mc_raw(sc, T, S, seed)
% per-realization quantities of mc_rates.m (same random stream): dg = [(H^H H)^{-1}]_mm,
% leak = |g^H wbar_m|^2, an = AN gain at Eve (steered AN if sc.anDirG is set)
rng(seed);
N = sc.N;  M = sc.M;  k0 = 2*pi/sc.lambda;
Hbar = exp(1j*k0*(T*sc.au));  gbar = exp(1j*k0*(T*sc.ae));
aL = sqrt(sc.beta .* sc.kappa ./ (sc.kappa + 1)).';  aN = sqrt(sc.beta ./ (sc.kappa + 1)).';
Ht = (randn(N, M, S) + 1j*randn(N, M, S))/sqrt(2);
H  = repmat(Hbar .* aL, [1 1 S]) + Ht .* repmat(aN, [N 1 S]);
ke = sc.kappa_e;
gt = (randn(N, 1, S) + 1j*randn(N, 1, S))/sqrt(2);
g  = sqrt(sc.beta_e)*(sqrt(ke/(ke+1))*repmat(gbar, [1 1 S]) + sqrt(1/(ke+1))*gt);
G = zeros(M, M, S);  u = zeros(M, S);
for i = 1:M
    Hi = conj(H(:, i, :));
    for j = i:M
        G(i, j, :) = sum(Hi .* H(:, j, :), 1);
        if j > i, G(j, i, :) = conj(G(i, j, :)); end
    end
    u(i, :) = reshape(sum(Hi .* g, 1), 1, S);
end
Gi = batch_inv_hpd(G);
dg = zeros(M, S);  uG = zeros(M, S);  uc = conj(u);
for m = 1:M
    dg(m, :) = real(reshape(Gi(m, m, :), 1, S));
    uG(m, :) = sum(uc .* reshape(Gi(:, m, :), M, S), 1);
end
leak = abs(uG).^2 ./ dg;
an   = real(reshape(sum(abs(g).^2, 1), 1, S) - sum(uG .* u, 1));
if isfield(sc, 'anDirG') && ~isempty(sc.anDirG)
    gb = sc.anDirG(:);  w = zeros(M, S);
    for i = 1:M
        w(i, :) = reshape(sum(conj(H(:, i, :)) .* repmat(gb, [1 1 S]), 1), 1, S);
    end
    wG = zeros(M, S);
    for m = 1:M
        wG(m, :) = sum(conj(w) .* reshape(Gi(:, m, :), M, S), 1);
    end
    gHgb = reshape(sum(conj(g) .* repmat(gb, [1 1 S]), 1), 1, S);
    ga   = gHgb - sum(uG .* w, 1);
    aa   = real(sum(abs(gb).^2) - sum(wG .* w, 1));
    an   = (N - M) * abs(ga).^2 ./ aa;
end
end

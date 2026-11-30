function [Rb, Re, essr, stats] = mc_rates(sc, T, p, q, S, seed)
%MC_RATES  Monte Carlo evaluation of the exact ergodic rates under ZF precoding and
%   null-space AN (main.tex eq:zf, eq:an, eq:snr, eq:sinre), with S channel realizations.
%   Rb(m)  = E{ log2(1 + p_m / (sigma_m^2 [(H^H H)^{-1}]_mm)) }
%   Re(m)  = E{ log2(1 + p_m |g^H wbar_m|^2 / (q g^H P_H^perp g + sigma_e^2)) }
%   essr   = sum_m [Rb(m) - Re(m)]^+
%   stats.leak(m) = E{|g^H wbar_m|^2},  stats.an = E{g^H P_H^perp g}  (for validation)
%   If sc.anDirG (N x 1) is given, the AN is steered toward the null-space projection of
%   sc.anDirG (the LoS steering vector of Eve known at the BS; benchmark "FPA with
%   steered AN"), i.e., Sigma = (N-M) q a a^H / ||a||^2 with a = P_H^perp gbar_BS, and
%   g^H P_H^perp g is replaced by (N-M) |g^H a|^2 / ||a||^2 (same AN power, no
%   interference to the LUs).
%   stats.Re_tin, stats.essr_tin: the same rates for an eavesdropper that treats the
%   signals of the other LUs as noise (TIN), i.e., without the worst-case assumption
%   of Section II-C:  p_m |g^H wbar_m|^2 / (sum_{i~=m} p_i |g^H wbar_i|^2 + q g^H P_H^perp g + sigma_e^2).

if nargin < 6, seed = 1; end
rng(seed);
N = sc.N;  M = sc.M;  k0 = 2*pi/sc.lambda;
p = p(:);
Hbar = exp(1j*k0*(T*sc.au));                  % N x M
gbar = exp(1j*k0*(T*sc.ae));                  % N x 1
aL = sqrt(sc.beta .* sc.kappa ./ (sc.kappa + 1)).';   % 1 x M
aN = sqrt(sc.beta ./ (sc.kappa + 1)).';
Ht = (randn(N, M, S) + 1j*randn(N, M, S))/sqrt(2);
H  = repmat(Hbar .* aL, [1 1 S]) + Ht .* repmat(aN, [N 1 S]);          % N x M x S
ke = sc.kappa_e;
gt = (randn(N, 1, S) + 1j*randn(N, 1, S))/sqrt(2);
g  = sqrt(sc.beta_e)*(sqrt(ke/(ke+1))*repmat(gbar, [1 1 S]) + sqrt(1/(ke+1))*gt);   % N x 1 x S

% Gram matrices G = H^H H (M x M x S) and u = H^H g (M x S)
G = zeros(M, M, S);
u = zeros(M, S);
for i = 1:M
    Hi = conj(H(:, i, :));
    for j = i:M
        G(i, j, :) = sum(Hi .* H(:, j, :), 1);
        if j > i, G(j, i, :) = conj(G(i, j, :)); end
    end
    u(i, :) = reshape(sum(Hi .* g, 1), 1, S);
end
Gi = batch_inv_hpd(G);                            % (H^H H)^{-1}
dg = zeros(M, S);
uG = zeros(M, S);                                  % [u^H (H^H H)^{-1}]_m = g^H H (H^H H)^{-1} e_m
uc = conj(u);
for m = 1:M
    dg(m, :) = real(reshape(Gi(m, m, :), 1, S));
    uG(m, :) = sum(uc .* reshape(Gi(:, m, :), M, S), 1);
end
leak = abs(uG).^2 ./ dg;                                     % |g^H wbar_m|^2
an   = real(reshape(sum(abs(g).^2, 1), 1, S) - sum(uG .* u, 1));   % g^H P_H^perp g
if isfield(sc, 'anDirG') && ~isempty(sc.anDirG)                % steered AN (toward the LoS component of Eve)
    gb = sc.anDirG(:);
    w  = zeros(M, S);                                            % w = H^H gbar_BS
    for i = 1:M
        w(i, :) = reshape(sum(conj(H(:, i, :)) .* repmat(gb, [1 1 S]), 1), 1, S);
    end
    wG = zeros(M, S);                                            % [w^H (H^H H)^{-1}]_m
    for m = 1:M
        wG(m, :) = sum(conj(w) .* reshape(Gi(:, m, :), M, S), 1);
    end
    gHgb = reshape(sum(conj(g) .* repmat(gb, [1 1 S]), 1), 1, S);   % g^H gbar_BS
    ga   = gHgb - sum(uG .* w, 1);                                  % g^H P_H^perp gbar_BS
    aa   = real(sum(abs(gb).^2) - sum(wG .* w, 1));                 % ||P_H^perp gbar_BS||^2
    an   = (N - M) * abs(ga).^2 ./ aa;
end
snr  = repmat(p ./ sc.sigma2, 1, S) ./ dg;
sinr = repmat(p, 1, S) .* leak ./ repmat(q*an + sc.sigma2e, M, 1);
Rb = mean(log2(1 + snr), 2);
Re = mean(log2(1 + sinr), 2);
essr = sum(max(Rb - Re, 0));
stats.leak = mean(leak, 2);
stats.an   = mean(an);
rx  = repmat(p, 1, S) .* leak;                                    % received power of each stream
itf = repmat(sum(rx, 1), M, 1) - rx;                               % inter-user interference at Eve
stats.Re_tin   = mean(log2(1 + rx ./ (itf + repmat(q*an + sc.sigma2e, M, 1))), 2);
stats.essr_tin = sum(max(Rb - stats.Re_tin, 0));
end

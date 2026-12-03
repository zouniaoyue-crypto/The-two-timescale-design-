function [p, q, Gbest] = power_opt(sc, T, prm, mode)
%POWER_OPT  Long-term power allocation for given antenna positions (Sec. IV-A power allocation).
%   mode = 'full'  : {p_m} by secrecy water-filling, q by one-dimensional search (proposed)
%   mode = 'noan'  : q = 0 (no AN), {p_m} by secrecy water-filling
%   mode = 'epa'   : equal power p_m = alpha P/M, q = (1-alpha) P/(N-M), alpha by 1-D search
%   mode = 'fix'   : equal power with the fixed power-splitting factor alpha = prm.alphaFix
%                    (no power optimization; supplementary benchmark)
%   mode = 'eq'    : equal power on all N spatial streams, p_m = q = P_tot/N, i.e.,
%                    alpha = M/N (no power optimization; isotropic-AN benchmarks before rev-27)
%   mode = 'eq1'   : equal power on the M confidential signals and the AN, i.e., p_m = P_tot/(M+1)
%                    and total AN power (N - M) q = P_tot/(M+1), alpha = M/(M+1) (no power
%                    optimization; equal-power benchmarks with steered AN in Fig. 6, rev-27)
%
%   The one-dimensional search uses a coarse grid followed by a fine grid around the
%   best coarse point (both with prm.nGrid points).

if nargin < 4, mode = 'full'; end
[eta, xi, psi] = rate_coeffs(sc, T);
N = sc.N;  M = sc.M;  P = sc.P;
switch mode
    case 'full'
        qmax = P/(N - M);
        G = @(qv) Gfull(qv);
        [q, Gbest] = search1d(G, 0, qmax, prm.nGrid);
        [~, p] = Gfull(q);
    case 'noan'
        q = 0;
        p = secrecy_wf(eta, xi/sc.sbe, P, prm.nBisect);
        Gbest = sum(log2(1 + eta.*p) - log2(1 + xi.*p/sc.sbe));
    case 'epa'
        G = @(av) Gepa(av);
        [alpha, Gbest] = search1d(G, 0, 1, prm.nGrid);
        p = alpha*P/M*ones(M,1);
        q = (1 - alpha)*P/(N - M);
    case {'fix', 'eq', 'eq1'}
        switch mode
            case 'eq',  alpha = M/N;
            case 'eq1', alpha = M/(M + 1);
            otherwise,  alpha = prm.alphaFix;
        end
        Gbest = Gepa(alpha);
        p = alpha*P/M*ones(M,1);
        q = (1 - alpha)*P/(N - M);
    otherwise
        error('unknown mode');
end

    function [val, pp] = Gfull(qv)          % G(q) = optimal objective for given q (vectorized)
        qv = reshape(qv, 1, []);
        th = xi ./ (qv*psi + sc.sbe);        % M x Q, vartheta_m(q)
        pp = secrecy_wf(eta, th, P - (N - M)*qv, prm.nBisect);
        val = sum(log2(1 + repmat(eta,1,numel(qv)).*pp) - log2(1 + th.*pp), 1);
    end
    function val = Gepa(av)                  % objective of the equal-power baselines (vectorized):
        av = reshape(av, 1, []);              % sum of [.]^+ terms, since with equal user power an
        pp = repmat(av*P/M, M, 1);            % LU with a negative term cannot be switched off
        qq = (1 - av)*P/(N - M);
        val = sum(max(log2(1 + repmat(eta,1,numel(av)).*pp) ...
                      - log2(1 + xi.*pp ./ repmat(qq*psi + sc.sbe, M, 1)), 0), 1);
    end
end

function [xbest, fbest] = search1d(f, a, b, n)
% Retain both grids; prefer the original fine-grid result on a tie.
validateattributes(n, {'numeric'}, {'scalar','integer','>=',2});
x = linspace(a, b, n);
y = reshape(f(x), 1, []);
[fcoarse, i] = max(y);
lo = x(max(i-1, 1));
hi = x(min(i+1, n));
x2 = linspace(lo, hi, n);
y2 = reshape(f(x2), 1, []);
[fbest, j] = max(y2);
xbest = x2(j);
if fcoarse > fbest
    fbest = fcoarse;
    xbest = x(i);
end
end

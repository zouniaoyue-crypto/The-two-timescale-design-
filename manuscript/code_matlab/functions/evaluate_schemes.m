function out = evaluate_schemes(sc, prm, schemes, seed, scTrue)
%EVALUATE_SCHEMES  Optimizes the given schemes for one scenario (statistical CSI only)
%   and evaluates them by Monte Carlo simulation of the exact ZF/null-space-AN rates.
%   sc is the statistical CSI available at the BS, which is used for the design. The
%   optional scTrue (default: sc) is the true scenario used for the Monte Carlo
%   evaluation, e.g., when the AoD of Eve known at the BS is erroneous (design_scenario.m).
%
%   schemes : cell array with entries among
%     (rev-27: the proposed design of main.tex is 'MA_ean'; its benchmarks are 'MA_full',
%      'MA_rate_ean', 'FPA_ean', 'MA_eq_ean', and 'FPA_eq_ean'; rev-37 adds 'RAP_ean' and
%      'AS_ean')
%     'MA_full'  - MA with isotropic AN (proposed design before rev-27): MA positions +
%                  long-term power allocation {p_m}, q (Algorithm 1 with the isotropic AN,
%                  best of prm.numInit initializations)
%     'MA_rate'  - rate-oriented MA [ZhengTCOM2025]: positions maximize the ergodic sum
%                  rate (Eve ignored), then {p_m}, q optimized by the Sec. IV-A power allocation
%     'MA_null'  - Eve-nulling MA (rev-8e, not in main.tex): positions minimize the LoS
%                  correlations between Eve and the LUs (eve_nulling_positions.m), then
%                  the Sec. IV-A power allocation
%     'APS'      - discrete-position ablation (rev-8e, not in main.tex; nearly identical
%                  to MA_full in the 2-D region): Algorithm 1 with the MAs restricted to the
%                  grid over C with spacing prm.apsStep (lambda/2), i.e., Stage 1 only, no MM
%                  refinement (rev-37: the earlier attribution to [HuTVT2025] was wrong; that
%                  work uses projected gradient ascent)
%     'MA_noAN'  - MA positions + {p_m}, no AN (q = 0)
%     'MA_EPA'   - MA positions + equal user power, power-splitting factor alpha optimized
%     'MA_fix'   - MA positions + equal user power, fixed alpha = prm.alphaFix
%     'MA_eq'    - MA positions designed by Algorithm 1 under equal power p_m = q = P_tot/N
%                  (best of prm.numInit initializations)
%     'FPA_full' - compact lambda/2 UPA + {p_m}, q optimized (Sec. IV-A power allocation)
%     'FPA_eq'   - compact lambda/2 UPA + equal power p_m = q = P_tot/N
%     'FPA_noAN' - compact lambda/2 UPA + {p_m}, no AN (q = 0)
%     'MA_ean'   - proposed design of main.tex (since rev-27), MA with steered AN:
%                  Algorithm 1 run with the steered-AN objective psi_dir (sc.anDir = true in
%                  rate_coeffs.m, objective_F_n.m, grad_F_n.m), i.e., positions and {p_m}, q
%                  jointly optimized for the AN steered toward the LoS component of Eve within
%                  the null space (best of the same initializations as 'MA_full')
%     'MA_eanP'  - positions of 'MA_full' (listed before it in schemes) + steered AN; {p_m}, q
%                  by the Sec. IV-A power allocation with psi_dir (verification document only)
%     'FPA_ean'  - compact lambda/2 UPA with steered AN (AN steered toward the LoS
%                  component of Eve within the null space; rate_coeffs.m, mc_rates.m),
%                  {p_m}, q by the Sec. IV-A power allocation with psi_dir ("FPA" in main.tex)
%     'MA_rate_ean' - rate-oriented positions of 'MA_rate' + steered AN, {p_m}, q by the
%                  Sec. IV-A power allocation with psi_dir ("rate-oriented MA" in main.tex)
%     'MA_eq_ean'  - MA with steered AN and equal power on the M confidential signals and the
%                  AN, p_m = P_tot/(M+1) and total AN power P_tot/(M+1) (power_opt.m mode
%                  'eq1'); positions by Algorithm 1 under this power allocation (best of
%                  prm.numInit initializations)
%     'FPA_eq_ean' - compact lambda/2 UPA with steered AN and the equal power of 'MA_eq_ean'
%     'SPA_full' - sparse UPA spanning the region C + {p_m}, q optimized
%     'AS'       - antenna selection: N of the 2N antennas of a lambda/2 UPA are selected
%                  by exhaustive search based on the statistical CSI (as_select.m),
%                  then {p_m}, q optimized by the Sec. IV-A power allocation
%     'AS_region'- antenna selection as 'AS', but the 2N candidate antennas form a UPA that
%                  spans the movable region C (spacing A/(asCols-1) x A/(asRows-1))
%     'RAP_ean'  - random antenna positions (RAP) [HuTMC2024], benchmark of main.tex (rev-37):
%                  prm.rapK feasible placements are generated at random (random_positions.m,
%                  fixed stream seed + 104729), each with the steered AN and the Sec. IV-A power
%                  allocation, and the placement with the largest objective value of (P3) is kept
%     'AS_ean'   - antenna selection (AS), benchmark of main.tex (rev-37): N of the 2N antennas
%                  of a centered prm.asRows x prm.asCols UPA with lambda/2 spacing are selected
%                  by the swap search on the objective of (P3) with the steered AN (as_select.m,
%                  as_metric.m), then the Sec. IV-A power allocation with the steered AN
%   out.<scheme> has fields essr (Monte Carlo ESSR, worst-case Eve), essr_tin (Eve treating
%   the other LUs' signals as noise), Rb, Re, F (approximate ESSR),
%   anfrac ((N-M) q / P_tot), anpred (high-SNR prediction 1 - alpha* of the AN power
%   fraction for the designed positions, an_highsnr.m), T, p, q, hist.

if nargin < 4, seed = 1; end
if nargin < 5, scTrue = sc; end
N = sc.N;
Tupa = upa_positions(N, prm.upaRows, prm.upaCols, 0.5);
upaFits = all(abs(Tupa(:)) <= sc.A/2 + 1e-12);
% initial positions of Algorithm 1: UPA (if it fits in C) + random feasible positions
rng(seed + 7919);
inits = {};
if upaFits, inits{end+1} = Tupa; end
while numel(inits) < prm.numInit
    inits{end+1} = random_positions(sc); %#ok<AGROW>
end
for k = 1:numel(schemes)
    name = schemes{k};
    hist = [];
    scObj = sc;  scEval = scTrue;             % scenario for the objective / the evaluation
    switch name
        case {'MA_full', 'MA_EPA', 'MA_noAN', 'MA_fix', 'MA_eq'}
            mode = lower(name(4:end));          % 'full', 'epa', 'noan', 'fix' or 'eq'
            best = -inf;
            for i = 1:numel(inits)
                [Ti, pi_, qi, hi] = ao_optimize(sc, inits{i}, prm, mode);
                if hi(end) > best
                    best = hi(end);  T = Ti;  p = pi_;  q = qi;  hist = hi;
                end
            end
        case 'MA_ean'
            % MA with steered AN: Algorithm 1 with the steered-AN objective (psi_dir)
            scObj = sc;  scObj.anDir = true;
            best = -inf;
            for i = 1:numel(inits)
                [Ti, pi_, qi, hi] = ao_optimize(scObj, inits{i}, prm, 'full');
                if hi(end) > best
                    best = hi(end);  T = Ti;  p = pi_;  q = qi;  hist = hi;
                end
            end
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
        case 'MA_eanP'
            % proposed positions + steered AN (power allocation re-optimized with psi_dir)
            assert(exist('out', 'var') && isfield(out, 'MA_full'), 'MA_eanP requires MA_full first');
            T = out.MA_full.T;
            scObj = sc;  scObj.anDir = true;
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
            [p, q] = power_opt(scObj, T, prm, 'full');
        case 'MA_rate'
            T = rate_oriented_positions(sc, inits, prm);
            [p, q] = power_opt(sc, T, prm, 'full');
        case 'MA_rate_ean'
            % rate-oriented positions (Eve ignored) + steered AN
            T = rate_oriented_positions(sc, inits, prm);
            scObj = sc;  scObj.anDir = true;
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
            [p, q] = power_opt(scObj, T, prm, 'full');
        case 'MA_eq_ean'
            % positions by Algorithm 1 under equal power on the M + 1 streams, steered AN
            scObj = sc;  scObj.anDir = true;
            best = -inf;
            for i = 1:numel(inits)
                [Ti, pi_, qi, hi] = ao_optimize(scObj, inits{i}, prm, 'eq1');
                if hi(end) > best
                    best = hi(end);  T = Ti;  p = pi_;  q = qi;  hist = hi;
                end
            end
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
        case 'FPA_eq_ean'
            T = Tupa;
            scObj = sc;  scObj.anDir = true;
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
            [p, q] = power_opt(scObj, T, prm, 'eq1');
        case 'MA_null'
            T = eve_nulling_positions(sc, inits, prm);
            [p, q] = power_opt(sc, T, prm, 'full');
        case 'APS'
            % discrete-position ablation: Algorithm 1 restricted to the lambda/2 grid over C
            % (Stage 1 only, no MM refinement), initializations snapped to the grid
            prA = prm;  prA.gridStep = prm.apsStep;  prA.mmMaxIter = 0;
            best = -inf;
            for i = 1:numel(inits)
                [Ti, pi_, qi, hi] = ao_optimize(sc, snap_to_grid(inits{i}, sc, prA.gridStep), prA, 'full');
                if hi(end) > best
                    best = hi(end);  T = Ti;  p = pi_;  q = qi;  hist = hi;
                end
            end
        case 'FPA_full'
            T = Tupa;
            [p, q] = power_opt(sc, T, prm, 'full');
        case 'FPA_eq'
            T = Tupa;
            [p, q] = power_opt(sc, T, prm, 'eq');
        case 'FPA_noAN'
            T = Tupa;
            [p, q] = power_opt(sc, T, prm, 'noan');
        case 'FPA_ean'
            % FPA with steered AN: AN steered toward the LoS component of Eve (as known
            % at the BS) within the null space; the Sec. IV-A power allocation with psi_dir (rate_coeffs.m)
            T = Tupa;
            scObj = sc;  scObj.anDir = true;
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
            [p, q] = power_opt(scObj, T, prm, 'full');
        case 'AS'
            T = as_select(sc, prm);
            [p, q] = power_opt(sc, T, prm, 'full');
        case 'AS_ean'
            % antenna selection with the steered AN: swap search on the objective of (P3)
            % (as_metric.m uses psi_dir for scObj.anDir = true; as_swap.m uses a fixed stream)
            scObj = sc;  scObj.anDir = true;
            T = as_select(scObj, prm);
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
            [p, q] = power_opt(scObj, T, prm, 'full');
        case 'RAP_ean'
            % random antenna positions [HuTMC2024]: best of prm.rapK random feasible
            % placements by the objective value of (P3) after the Sec. IV-A power allocation
            scObj = sc;  scObj.anDir = true;
            st = rng;  rng(seed + 104729);         % own stream: independent of the scheme order
            best = -inf;
            for i = 1:prm.rapK
                Ti = random_positions(sc);
                [pi_, qi, Fi] = power_opt(scObj, Ti, prm, 'full');
                if Fi > best
                    best = Fi;  T = Ti;  p = pi_;  q = qi;
                end
            end
            rng(st);
            scEval.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae));
        case 'AS_region'
            Tc = upa_positions(prm.asRows*prm.asCols, prm.asRows, prm.asCols, ...
                               sc.A/(prm.asCols - 1), sc.A/(prm.asRows - 1));
            T = as_select(sc, prm, Tc);
            [p, q] = power_opt(sc, T, prm, 'full');
        case 'SPA_full'
            T = upa_positions(N, prm.upaRows, prm.upaCols, sc.A/(prm.upaCols - 1), sc.A/(prm.upaRows - 1));
            [p, q] = power_opt(sc, T, prm, 'full');
        otherwise
            error('unknown scheme %s', name);
    end
    % Reject invalid designs before exact-SINR evaluation.
    assert(isequal(size(T), [sc.N, 2]) && all(isfinite(T(:))) && isreal(T));
    assert(all(abs(T(:)) <= sc.A/2 + 1e-8));
    D2 = (T(:,1) - T(:,1).').^2 + (T(:,2) - T(:,2).').^2;
    D2(1:sc.N+1:end) = inf;
    assert(all(D2(:) >= sc.Dmin^2 - 1e-8));
    assert(numel(p) == sc.M && all(isfinite(p(:))) && all(p(:) >= -1e-10));
    assert(isscalar(q) && isfinite(q) && q >= -1e-10);
    assert(sum(p) + (sc.N - sc.M)*q <= sc.P + 1e-8*max(1, sc.P));
    [Rb, Re, essr, st] = mc_rates(scEval, T, p, q, prm.S, seed);
    assert(all(isfinite([Rb(:); Re(:); essr; st.an])));
    assert(all(Rb >= -1e-10) && all(Re >= -1e-10) && st.an >= -1e-8);
    r = struct();
    r.essr = essr;  r.Rb = Rb;  r.Re = Re;
    r.leak = st.leak; r.an = st.an;
    r.evaluationSamples = prm.S;
    r.seed = seed;
    r.essr_tin = st.essr_tin;                  % eavesdropper treating interference as noise
    [r.F, ~, r.ReApprox] = objective_F(scObj, T, p, q, true);   % approximate ESSR (and Eve rates) at the BS
    r.anfrac = (sc.N - sc.M)*q/sc.P;
    r.anpred = an_highsnr(scObj, T);           % high-SNR prediction of r.anfrac (Section III-D)
    r.T = T;  r.p = p;  r.q = q;  r.hist = hist;
    out.(name) = r;
end
end

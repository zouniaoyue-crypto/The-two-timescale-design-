function st = scheme_style(key)
%SCHEME_STYLE  Legend name, color, line style, line width, marker, and marker face of each
%   scheme. The same scheme is drawn identically in all figures. Since rev-30, the four
%   schemes of main.tex follow the color, line-style, and marker pairs of reference [24]
%   (fig_palette.m): proposed design (red, solid 1.3 pt, hollow triangle up), MA with
%   isotropic AN (magenta, dash-dotted, hollow square), rate-oriented MA (navy, dashed,
%   hollow triangle down), and FPA (near-black, dotted, hollow circle). The two benchmarks
%   added in rev-37 are RAP (teal, dashed, hollow diamond) and AS (ochre, dash-dotted, cross).
%   The remaining keys keep their earlier styles and are used only by the supplementary scripts.
%   Since rev-27, the proposed design is the MA with steered AN ('MA_ean'); the benchmark
%   schemes of main.tex are 'MA_full' (MA with isotropic AN, the proposed design before
%   rev-27), 'MA_rate_ean' (rate-oriented MA), 'FPA_ean' (FPA), and, in Fig. 6, 'MA_eq_ean'
%   and 'FPA_eq_ean' (equal power). All of them except 'MA_full' use the steered AN. The
%   remaining keys (isotropic-AN variants and supplementary schemes) are not in main.tex.
c = fig_palette();
switch key
    % schemes of main.tex (rev-27)
    case 'MA_ean',    st = mk('Proposed',               c.red,    '-',  '^', 1.3);
    case 'MA_full',   st = mk('MA with isotropic AN',   c.magenta, '-.', 's', 1.0);
    case 'MA_rate_ean', st = mk('Rate-oriented MA',     c.blue,   '--', 'v', 1.0);
    case 'RAP_ean',   st = mk('RAP',                    c.teal,   '--', 'd', 1.0);   % rev-37
    case 'AS_ean',    st = mk('AS',                     c.ochre,  '-.', 'x', 1.0);   % rev-37
    case 'FPA_ean',   st = mk('FPA',                    c.gray,   ':',  'o', 1.0);
    case 'MA_eq_ean', st = mk('MA with equal power',    c.red,    ':',  'o', 1.0);  st.mfc = c.red;
    case 'FPA_eq_ean', st = mk('FPA with equal power',  c.gray,   ':',  'd', 1.0);  st.mfc = c.gray;
    % isotropic-AN variants and supplementary schemes (not in main.tex since rev-27)
    case 'MA_rate',   st = mk('Rate-oriented MA, isotropic AN', c.blue, ':', 's', 1.0);
    case 'MA_null',   st = mk('Eve-nulling MA',         c.ochre,  '-',  'v', 1.0);
    case 'APS',       st = mk('APS',                    c.teal,   '-.', '^', 1.0);
    case 'AS',        st = mk('AS',                     c.teal,   '-.', '^', 1.0);
    case 'SPA_full',  st = mk('Sparse FPA',             c.ochre,  '--', 'v', 1.0);
    case 'FPA_full',  st = mk('FPA with isotropic AN',  c.ochre,  '--', 'v', 1.0);
    case 'MA_eq',     st = mk('MA with isotropic AN, equal power', c.teal, ':', '^', 1.0);  st.mfc = c.teal;
    case 'FPA_eq',    st = mk('FPA with isotropic AN, equal power', c.ochre, ':', 'v', 1.0);  st.mfc = c.ochre;
    % simulation-verification document only (sim_verification.tex, rev-25 labels differ)
    case 'MA_eanP',   st = mk('Proposed positions, steered AN', c.purple, ':', 'v', 1.0);
    case 'UB_single', st = mk('Single-stage (inst. CSI)', c.black, '-', 'none', 1.0);
    case 'AS_region', st = mk('AS, region-wide',        c.teal,   ':',  '>', 1.2);
    case 'MA_noAN',   st = mk('MA without AN',          c.red,    ':',  'x', 1.0);
    case 'FPA_noAN',  st = mk('FPA without AN',         c.gray,   ':',  '+', 1.0);
    % supplementary power-allocation study (former Fig. 8)
    case 'MA_EPA',    st = mk('Equal power, opt. {\it\alpha}', c.purple, '-', 'p', 1.0);
    case 'MA_fix',    st = mk('Equal power, {\it\alpha} = 0.5', c.dark,  '-', '>', 1.0);
    otherwise, error('scheme_style: unknown scheme %s', key);
end
end

function st = mk(name, color, ls, marker, lw)
st = struct('name', name, 'color', color, 'ls', ls, 'marker', marker, 'lw', lw, 'mfc', 'w');
end

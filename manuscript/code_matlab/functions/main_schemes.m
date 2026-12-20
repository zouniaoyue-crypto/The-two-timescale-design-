function s = main_schemes()
%MAIN_SCHEMES  Schemes of Figs. 5-9 of main.tex (rev-38): the proposed design (MA with steered
%   AN), the isotropic-AN MA, the rate-oriented MA, antenna selection (AS), and the FPA (all
%   benchmarks except the isotropic-AN MA use the steered AN). The first entry is drawn on top.
%   The legends list the three MA schemes in the left column and the two fixed arrays (AS, FPA)
%   in the right column (scheme_legend_rows.m). The RAP benchmark of rev-37 was removed in
%   rev-38.
s = {'MA_ean', 'MA_full', 'MA_rate_ean', 'AS_ean', 'FPA_ean'};
end

function res = fig6_an_fraction_merge(parts)
%FIG6_AN_FRACTION_MERGE  Merges the parallel parts of fig6_an_fraction.m (rev-29), saved as
%   results/fig6_an_fraction_part<first drop>.mat, into results/fig6_an_fraction.mat and
%   draws Fig. 6 (plot_an_fraction.m). parts: first drop indices of the parts in order.

addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
if nargin < 1, parts = [1 26 51 76]; end
for i = 1:numel(parts)
    S = load(fullfile(results_dir(), sprintf('fig6_an_fraction_part%d.mat', parts(i))));
    if i == 1
        res = S.res;  prm = S.prm;
    else
        assert(isequal(S.res.fr, res.fr) && isequal(S.res.schemes, res.schemes));
        res.drops = [res.drops, S.res.drops];
        res.essrDrops = cat(3, res.essrDrops, S.res.essrDrops);
        res.optDrops = cat(3, res.optDrops, S.res.optDrops);
    end
end
assert(isequal(sort(res.drops), 1:prm.numDrops), 'missing or duplicate drops');
res.essr = mean(res.essrDrops, 3);
res.opt = mean(res.optDrops, 3);
save(fullfile(results_dir(), 'fig6_an_fraction.mat'), 'res', 'prm', '-v7');
plot_an_fraction(res);
end

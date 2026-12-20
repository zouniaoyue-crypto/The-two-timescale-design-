function res = fig6_an_fraction_merge(parts)
%FIG6_AN_FRACTION_MERGE  Merges the parallel parts of fig6_an_fraction.m (rev-29), saved as
%   results/fig6_an_fraction_part<first drop>.mat, into results/fig6_an_fraction.mat and
%   draws Fig. 6 (plot_an_fraction.m). parts: first drop indices of the parts in order.
%   If the parts hold only some schemes (rev-37, e.g., {'RAP_ean', 'AS_ean'}), their columns
%   are added to the stored results/fig6_an_fraction.mat. The part files are deleted.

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
[~, o] = sort(res.drops);                       % drops in increasing order
res.drops = res.drops(o);  res.essrDrops = res.essrDrops(:, :, o);  res.optDrops = res.optDrops(:, :, o);
res.essr = mean(res.essrDrops, 3);
res.opt = mean(res.optDrops, 3);
f = fullfile(results_dir(), 'fig6_an_fraction.mat');
if ~isequal(res.schemes, main_schemes()) && exist(f, 'file')   % add the columns to the stored file
    S = load(f);  r = S.res;
    assert(isequal(r.fr, res.fr) && isequal(r.drops, res.drops));
    for k = 1:numel(res.schemes)
        j = find(strcmp(r.schemes, res.schemes{k}), 1);
        if isempty(j), j = numel(r.schemes) + 1;  r.schemes{j} = res.schemes{k}; end
        r.essrDrops(:, j, :) = res.essrDrops(:, k, :);
        r.optDrops(:, j, :) = res.optDrops(:, k, :);
    end
    r.essr = mean(r.essrDrops, 3);  r.opt = mean(r.optDrops, 3);
    res = r;
end
save(f, 'res', 'prm', '-v7');
for i = 1:numel(parts)
    delete(fullfile(results_dir(), sprintf('fig6_an_fraction_part%d.mat', parts(i))));
end
plot_an_fraction(res);
end

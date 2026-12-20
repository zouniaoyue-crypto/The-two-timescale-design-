function res = extra_rap_budget_merge(parts)
%EXTRA_RAP_BUDGET_MERGE  Merges the parallel parts of extra_rap_budget.m (first drop indices
%   in parts) into results/extra_rap_budget.mat and deletes the part files.
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
for i = 1:numel(parts)
    S = load(fullfile(results_dir(), sprintf('extra_rap_budget_part%d.mat', parts(i))));
    if i == 1
        res = S.res;  prm = S.prm;
    else
        assert(isequal(S.res.Kvals, res.Kvals));
        res.drops = [res.drops, S.res.drops];
        res.essrDrops = [res.essrDrops; S.res.essrDrops];  res.FDrops = [res.FDrops; S.res.FDrops];
    end
end
[res.drops, o] = sort(res.drops);
assert(isequal(res.drops, 1:prm.numDrops), 'missing or duplicate drops');
res.essrDrops = res.essrDrops(o, :);  res.FDrops = res.FDrops(o, :);
res.essr = mean(res.essrDrops, 1);  res.F = mean(res.FDrops, 1);
save(fullfile(results_dir(), 'extra_rap_budget.mat'), 'res', 'prm', '-v7');
for i = 1:numel(parts)
    delete(fullfile(results_dir(), sprintf('extra_rap_budget_part%d.mat', parts(i))));
end
fprintf('RAP: K = %s, ESSR = %s bps/Hz\n', mat2str(res.Kvals), mat2str(res.essr, 4));
end

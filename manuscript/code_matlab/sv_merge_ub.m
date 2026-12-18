function sv_merge_ub(target, parts)
%SV_MERGE_UB  Merges result files of sv_single_stage.m for the same sweep and drops that were
%   computed in separate sessions (e.g., after an interrupted run) into results/<target>.mat.
%   The parts are applied in order; a value of a later part replaces the same value of an
%   earlier part (e.g., an incomplete all-zero row) or is appended (values sorted).
%   Used for the simulation-verification document (rev-25):
%     sv_merge_ub('sv_ub_fig8a', {'sv_ub_fig8a', 'sv_ub_fig8a_m6'})
%     sv_merge_ub('sv_ub_fig8b', {'sv_ub_fig8b1', 'sv_ub_fig8b2', 'sv_ub_fig8b3'})
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
flds = {'essrIso', 'essrDir', 'essrUB', 'essrPropCorr', 'essrEanCorr', 'essrPropIid', ...
        'essrEanIid', 'anfracIso', 'anfracDir', 'moveIso', 'moveDir'};
S = load(fullfile(results_dir(), [parts{1} '.mat']));  res = S.res;  prm = S.prm;
for i = 2:numel(parts)
    S = load(fullfile(results_dir(), [parts{i} '.mat']));  r = S.res;
    assert(strcmp(r.field, res.field) && isequal(r.drops, res.drops), 'incompatible parts');
    for v = 1:numel(r.values)
        j = find(abs(res.values - r.values(v)) < 1e-12, 1);
        if isempty(j), j = numel(res.values) + 1;  res.values(j) = r.values(v); end
        for f = flds
            res.(f{1})(j, :) = r.(f{1})(v, :);
        end
    end
end
[res.values, o] = sort(res.values);
for f = flds
    res.(f{1}) = res.(f{1})(o, :);
end
assert(all(res.essrUB(:) > 0), 'incomplete values remain');
save(fullfile(results_dir(), [target '.mat']), 'res', 'prm', '-v7');
fprintf('sv_merge_ub: %s <- %s (values %s)\n', target, strjoin(parts, ', '), mat2str(res.values));
end

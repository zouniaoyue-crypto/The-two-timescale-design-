% rev-38: removes the RAP benchmark (scheme key 'RAP_ean', dimension 2 of every per-scheme field)
% from the stored results; all other columns are kept unchanged (checked below).
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
files = {'extra_num_antennas', 'fig5_snr', 'fig6_an_fraction', 'fig7_region', 'fig8_rician_b', 'table_mechanisms'};
skip = {'schemes', 'values', 'fr', 'P_dB', 'drops'};
for i = 1:numel(files)
    f = fullfile(CM, 'results', [files{i} '.mat']);
    S = load(f);  res = S.res;  prm = S.prm;  old = res;
    k = find(strcmp(res.schemes, 'RAP_ean'));  n = numel(res.schemes);
    keep = setdiff(1:n, k);
    fn = fieldnames(res);
    for j = 1:numel(fn)
        if any(strcmp(fn{j}, skip)), continue; end
        v = res.(fn{j});
        if isnumeric(v) && ndims(v) >= 2 && size(v, 2) == n
            idx = repmat({':'}, 1, ndims(v));  idx{2} = keep;  res.(fn{j}) = v(idx{:});
        else
            fprintf('  %s: field %s left unchanged (size %s)\n', files{i}, fn{j}, mat2str(size(v)));
        end
    end
    res.schemes = old.schemes(keep);
    % check: every remaining scheme keeps its data
    for j = 1:numel(fn)
        if any(strcmp(fn{j}, skip)), continue; end
        v = old.(fn{j});
        if isnumeric(v) && ndims(v) >= 2 && size(v, 2) == n
            for kk = 1:numel(keep)
                a = v(:, keep(kk), :);  b = res.(fn{j})(:, kk, :);
                if ~isequaln(a, b), error('mismatch %s %s', files{i}, fn{j}); end
            end
        end
    end
    save(f, 'res', 'prm', '-v7');
    fprintf('%s: removed RAP (column %d of %d); schemes now %s\n', files{i}, k, n, strjoin(res.schemes, ', '));
end

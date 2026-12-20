% rev-37: merges the part files of job_add.m (RAP_ean, AS_ean per parameter value) into the
% stored results of code_matlab (same as extra_add_schemes.m, run in parallel parts)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
PD = '/tmp/claude-0/s/991760004660/scratchpad/rev37/parts';
cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
spec = {'fig5', 'fig5_snr'; 'fig7a', 'fig7_region'; 'fig8b', 'fig8_rician_b'};
for i = 1:size(spec, 1)
    f = fullfile(results_dir(), [spec{i, 2} '.mat']);
    S = load(f);  vals = S.res.values;  D = size(S.res.essrDrops, 3);
    rn = struct('schemes', {{'RAP_ean', 'AS_ean'}});
    for fld = {'essr', 'essr_tin', 'anfrac', 'F', 'anpred'}, rn.(fld{1}) = nan(numel(vals), 2); end
    rn.essrDrops = nan(numel(vals), 2, D);
    for j = 1:numel(vals)
        P = load(fullfile(PD, sprintf('%s_%g.mat', spec{i, 1}, vals(j))));
        assert(isequal(P.rn.schemes, rn.schemes) && P.rn.values == vals(j));
        for fld = {'essr', 'essr_tin', 'anfrac', 'F', 'anpred'}, rn.(fld{1})(j, :) = P.rn.(fld{1}); end
        rn.essrDrops(j, :, :) = P.rn.essrDrops;
    end
    res = merge_schemes(S.res, rn);  prm = S.prm;  prm.rapK = 100;  %#ok<NASGU>
    save(f, 'res', 'prm', '-v7');
    fprintf('merged %s: %s\n', spec{i, 2}, strjoin(res.schemes, ', '));
end
Nall = [4 6 8 10 12 14 16];
for N = Nall
    f = fullfile(results_dir(), sprintf('extra_num_antennas_N%d.mat', N));
    S = load(f);  P = load(fullfile(PD, sprintf('fig7b_%d.mat', N)));
    r = merge_schemes(S.r, P.rn);  pr = S.pr;  pr.rapK = 100;  %#ok<NASGU>
    save(f, 'r', 'pr', '-v7');
end
S0 = load(fullfile(results_dir(), 'extra_num_antennas.mat'));  prm = S0.prm;  prm.rapK = 100;
schemes = main_schemes();  K = numel(schemes);  I = numel(Nall);
res = struct('values', Nall, 'schemes', {schemes});
res.essr = nan(I, K);  res.essr_tin = nan(I, K);  res.anfrac = nan(I, K);  res.F = nan(I, K);
res.essrDrops = nan(I, K, prm.numDrops);
for i = 1:I
    S = load(fullfile(results_dir(), sprintf('extra_num_antennas_N%d.mat', Nall(i))));
    [in, k] = ismember(S.r.schemes, schemes);
    res.essr(i, k(in)) = S.r.essr(in);  res.essr_tin(i, k(in)) = S.r.essr_tin(in);
    res.anfrac(i, k(in)) = S.r.anfrac(in);  res.F(i, k(in)) = S.r.F(in);
    res.essrDrops(i, k(in), :) = S.r.essrDrops(:, in, :);
end
assert(~any(isnan(res.essr(:))));
save(fullfile(results_dir(), 'extra_num_antennas.mat'), 'res', 'prm', '-v7');
fprintf('merged extra_num_antennas: %s\n', strjoin(res.schemes, ', '));

function job_add(tag, value)
% rev-37: adds RAP_ean and AS_ean for one parameter value of a stored sweep (part file)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(fullfile(CM, 'functions'));  addpath(CM);
if ischar(value), value = str2double(value); end
schemes = {'RAP_ean', 'AS_ean'};
switch tag
    case 'fig5',  S = load(fullfile(CM, 'results', 'fig5_snr.mat'));       prm = S.prm;  field = 'P_dB';
    case 'fig7a', S = load(fullfile(CM, 'results', 'fig7_region.mat'));    prm = S.prm;  field = 'A';
    case 'fig8b', S = load(fullfile(CM, 'results', 'fig8_rician_b.mat'));  prm = S.prm;  field = 'kappae_dB';
    case 'fig7b', S = load(fullfile(CM, 'results', sprintf('extra_num_antennas_N%d.mat', value)));  prm = S.pr;  field = 'N';
    otherwise, error('tag');
end
prm.rapK = 100;
d = default_params();  f = fieldnames(d);
for k = 1:numel(f)
    if any(strcmp(f{k}, {'N', 'upaCols', 'asCols'})) && strcmp(tag, 'fig7b'), continue; end
    assert(isequal(prm.(f{k}), d.(f{k})), ['prm mismatch: ' f{k}]);
end
rn = sweep_schemes(prm, field, value, schemes);
save('-v7', sprintf('/tmp/claude-0/s/991760004660/scratchpad/rev37/parts/%s_%g.mat', tag, value), 'rn', 'prm');
fprintf('JOBDONE %s %g\n', tag, value);
end

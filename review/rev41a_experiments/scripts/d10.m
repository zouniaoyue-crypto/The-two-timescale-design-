CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
f6 = getfield(load(fullfile('results', 'fig6_an_fraction.mat')), 'res');  k = find(strcmp(f6.schemes, 'MA_ean'));
[~, i] = max(f6.essr(:, k));  j = max(1, i-3):min(numel(f6.fr), i+3);
fprintf('Fig.6 proposed near peak: fr %s\n  essr %s\n', mat2str(f6.fr(j)', 3), mat2str(f6.essr(j, k)', 4));
f5 = getfield(load(fullfile('results', 'fig5_snr.mat')), 'res');  c = @(s) find(strcmp(f5.schemes, s), 1);
ks = {'MA_ean','MA_eq_ean','MA_full','MA_rate_ean','AS_ean','FPA_ean','FPA_eq_ean'};
for q = 1:numel(ks), fprintf('%-11s %s\n', ks{q}, mat2str(f5.essr(:, c(ks{q}))', 4)); end
fprintf('SNR %s\n', mat2str(f5.values));
% post hoc default rule with cap 50 on the 200-iteration MM-only runs vs fig4b Fmm/itmm
s = load('/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/mm_all.mat');  g = {getfield(load(fullfile('results', 'fig4b_grid_N8.mat')), 'res'), getfield(load(fullfile('results', 'fig4b_grid_N12.mat')), 'res')};  fn = {'N8','N12'};
for iN = 1:2
    H = s.L.(fn{iN}).H;  st = zeros(size(H,1),1);  Fs = st;
    for d = 1:size(H,1), kk = find(H(d,2:51) - H(d,1:50) < 1e-4*max(1, abs(H(d,2:51))), 1); if isempty(kk), kk = 50; end; st(d) = kk; Fs(d) = H(d, kk+1); end
    fprintf('%s post hoc cap 50: its %.1f F %.4f | fig4b: its %.1f F %.4f | max|dF| per drop %.2e\n', fn{iN}, mean(st), mean(Fs), mean(g{iN}.itmm), mean(g{iN}.Fmm), max(abs(Fs(:) - g{iN}.Fmm(:))));
end

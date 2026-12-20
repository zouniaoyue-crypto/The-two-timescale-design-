CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
f5 = getfield(load(fullfile('results', 'fig5_snr.mat')), 'res');  col = @(k) find(strcmp(f5.schemes, k), 1);
d = f5.essr(:, col('MA_full')) - f5.essr(:, col('MA_rate_ean'));  fprintf('isotropic - rate-oriented: %s\n', mat2str(d', 4));

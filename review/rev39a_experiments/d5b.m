CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
ld = @(f) getfield(load(fullfile('results', [f '.mat'])), 'res');
f5 = ld('fig5_snr');  keys = main_schemes();  col = @(r, k) find(strcmp(r.schemes, k), 1);
Y = cell2mat(cellfun(@(k) f5.essr(:, col(f5, k)), keys, 'UniformOutput', false));
A = cell2mat(cellfun(@(k) f5.anfrac(:, col(f5, k)), keys, 'UniformOutput', false));
g = Y(:, 1) - Y(:, 2);  fprintf('proposed - isotropic-AN MA per SNR %s: %s\n', mat2str(f5.values), mat2str(g', 4));
fprintf('proposed AN fraction: %s ; isotropic: %s\n', mat2str(A(:, 1)', 3), mat2str(A(:, 2)', 3));
s = fig_style();  H = (s.height - s.margins(2) - s.margins(4))*25.4;
opts = {'F0', [0 30], [0 35]; 'F1', [10 30], [5 35]; 'F2', [10 30], [8 34]; 'F3', [5 30], [4 34]};
for o = 1:size(opts, 1)
    in = f5.values >= opts{o, 2}(1) & f5.values <= opts{o, 2}(2);  sy = H/diff(opts{o, 3});
    Z = sort(Y(in, :), 2);  gap = diff(Z, 1, 2)*sy;  mins = min(gap, [], 2);
    fprintf('%s x %s y %s: min adjacent gap per SNR %s mm; smallest %.2f mm; at 20 dB %.2f mm; scale vs F0 %.2f\n', opts{o, 1}, mat2str(opts{o, 2}), mat2str(opts{o, 3}), mat2str(mins', 2), min(mins), mins(f5.values(in) == 20), 35/diff(opts{o, 3}));
end

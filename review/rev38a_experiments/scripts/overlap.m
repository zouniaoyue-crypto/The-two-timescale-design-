CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
cd(CM); addpath(CM); addpath(fullfile(CM, 'functions'));
ld = @(f) getfield(load(fullfile('results', [f '.mat'])), 'res');
keys = main_schemes();  names = {'Prop', 'Iso', 'Rate', 'RAP', 'AS', 'FPA'};
f5 = ld('fig5_snr');  f6 = ld('fig6_an_fraction');  f7 = ld('fig7_region');  f8 = ld('extra_num_antennas');  f9 = ld('fig8_rician_b');
col = @(r, k) find(strcmp(r.schemes, k), 1);
Y5a = cell2mat(cellfun(@(k) f5.essr(:, col(f5, k)), keys, 'UniformOutput', false));
Y5b = cell2mat(cellfun(@(k) f5.anfrac(:, col(f5, k)), keys, 'UniformOutput', false));
Y6  = cell2mat(cellfun(@(k) f6.essr(:, col(f6, k)), keys, 'UniformOutput', false));
Y7  = cell2mat(cellfun(@(k) f7.essr(:, col(f7, k)), keys, 'UniformOutput', false));
Y8  = cell2mat(cellfun(@(k) f8.essr(:, col(f8, k)), keys, 'UniformOutput', false));
Y9  = cell2mat(cellfun(@(k) f9.essr(:, col(f9, k)), keys, 'UniformOutput', false));
figs = {'Fig5a', Y5a, [0 35]; 'Fig5b', Y5b, [0 0.7]; 'Fig6', Y6(Y6(:,1) > 0, :), [4 24]; 'Fig7', Y7, [16 28]; 'Fig8', Y8, [10 26]; 'Fig9', Y9, [10 24]};
H = 2.23*25.4;   % plot-area height (mm) at print size
fprintf('%-6s | RAP: median/min gap to nearest curve (mm), share of x with gap < 1 mm | 5 schemes without RAP: min gap (mm), share < 1 mm\n', 'fig');
for i = 1:size(figs, 1)
    Y = figs{i, 2};  yl = figs{i, 3};  s = H/diff(yl);
    others = setdiff(1:6, 4);
    gR = min(abs(Y(:, 4) - Y(:, others)), [], 2)*s;          % RAP to nearest other curve
    Z = Y(:, others);  g5 = inf(size(Z, 1), 1);
    for a = 1:5, for b = a+1:5, g5 = min(g5, abs(Z(:, a) - Z(:, b))*s); end, end
    g6 = inf(size(Y, 1), 1);
    for a = 1:6, for b = a+1:6, g6 = min(g6, abs(Y(:, a) - Y(:, b))*s); end, end
    fprintf('%-6s | %5.2f / %5.2f mm, %3.0f%% | all six: min %5.2f, %3.0f%% < 1 mm | five: min %5.2f, %3.0f%% < 1 mm\n', figs{i, 1}, median(gR), min(gR), 100*mean(gR < 1), min(g6), 100*mean(g6 < 1), min(g5), 100*mean(g5 < 1));
    % crossings of RAP with others
    cr = 0;  for b = others, d = sign(Y(:, 4) - Y(:, b));  cr = cr + nnz(diff(d(d ~= 0)) ~= 0); end
    fprintf('        RAP crossings with other curves: %d\n', cr);
end

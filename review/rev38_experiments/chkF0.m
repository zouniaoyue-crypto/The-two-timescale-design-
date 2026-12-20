CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
ld = @(f) getfield(load(fullfile('results', [f '.mat'])), 'res');
cv = ld('fig4_convergence');  f5 = ld('fig5_snr');  f7b = ld('extra_num_antennas');
iP = find(cv.Plist == 20);
for iN = 1:2
    N = cv.Nlist(iN);  F0 = mean(cv.hist(iN, iP, :, 1));
    k = find(strcmp(f7b.schemes, 'FPA_ean'));  r = find(f7b.values == N);
    fprintf('N = %d: Fig. 4 F(0) = %.6f, Fig. 8 FPA objective F = %.6f\n', N, F0, f7b.F(r, k));
end
k = find(strcmp(f5.schemes, 'FPA_ean'));  fprintf('Fig. 5 FPA F at 20 dB (N = 8): %.6f\n', f5.F(f5.values == 20, k));

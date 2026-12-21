CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));  addpath('/tmp/claude-0/s/991760004660/scratchpad/rev41a');
o = '/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/';
cv = getfield(load(fullfile('results', 'fig4_convergence.mat')), 'res');  iP = find(cv.Plist == 20);
s = load([o 'mm_all.mat']);  Nl = [8 12];
conv = struct('Nlist', [8 12], 'Plist', 20, 'nIt', 100);  conv.hist = zeros(2, 1, 100, 101);
mm = struct('Nlist', [8 12], 'nIt', 200);  mm.histMM = zeros(2, 100, 201);
for iN = 1:2
    N = Nl(iN);  a = load([o sprintf('a1_N%d_1.mat', N)]);  b = load([o sprintf('a1_N%d_51.mat', N)]);  H = [a.H; b.H];
    d50 = max(max(abs(H(:, 1:51) - squeeze(cv.hist(iN, iP, :, :)))));
    h = mean(H, 1);  m = mean(s.L.(sprintf('N%d', N)).H, 1);
    fprintf('N = %d: max |diff| to stored 50-its Alg1 %.2e ; Alg1 at 1/10/50/100: %s ; rise 50->100 %.4f ; mean time %.1f s\n', N, d50, mat2str(h([2 11 51 101]), 4), h(101) - h(51), mean([a.T; b.T]));
    fprintf('   gap at 100: %.3f ; gap MM200 vs Alg1 at 100: %.3f\n', h(101) - m(101), h(101) - m(201));
    conv.hist(iN, 1, :, :) = reshape(H, [1 1 100 101]);  mm.histMM(iN, :, :) = reshape(s.L.(sprintf('N%d', N)).H, [1 100 201]);
end
setenv('MA_RESULTS_DIR', '/tmp/claude-0/s/991760004660/scratchpad/rev41a/fig');
plot_fig4a_K(conv, mm, 100, 'f4a_K100');  close all;
C = load(fullfile('results', 'fig4_convergence.mat'));  A = load(fullfile('results', 'fig4a_mm_only.mat'));
disp('A1 DONE');

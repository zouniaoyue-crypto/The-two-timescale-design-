CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  R = '/tmp/claude-0/s/991760004660/scratchpad/rev38/out';
cd(CM); addpath(CM); addpath(fullfile(CM, 'functions'));
H = []; HM = []; ST = []; F = []; IT = []; FM = []; ITM = [];
for d1 = [1 26 51 76]
    S = load(fullfile(R, sprintf('fig4_26_%d.mat', d1)));  r = S.R;
    H = [H; r.hist];  HM = [HM; r.histMM];  ST = [ST; r.itStop];  F = [F, r.F];  IT = [IT, r.it];  FM = [FM, r.Fmm];  ITM = [ITM, r.itmm];  G = r.G;
end
C = load('results/fig4_convergence.mat');  c = C.res;  M = load('results/fig4a_mm_only.mat');  m = M.res;  B = load('results/fig4b_grid_N12.mat');  b = B.res;
h34 = squeeze(mean(c.hist(2, 2, :, :), 3));  h26 = mean(H, 1).';
m34 = squeeze(mean(m.histMM(2, :, :), 2));  m26 = mean(HM, 1).';
fprintf('Algorithm 1, N = 12, 20 dB:      F(0)    F(1)    F(5)    F(20)   F(50) | share after 1 it | mean stop it\n');
fprintf('  3 x 4 start            %7.3f %7.3f %7.3f %7.3f %7.3f | %.3f | %.2f\n', h34([1 2 6 21 51]), (h34(2)-h34(1))/(h34(end)-h34(1)), mean(c.itStop(2, 2, :)));
fprintf('  2 x 6 start            %7.3f %7.3f %7.3f %7.3f %7.3f | %.3f | %.2f\n', h26([1 2 6 21 51]), (h26(2)-h26(1))/(h26(end)-h26(1)), mean(ST));
fprintf('MM only, N = 12:  F(0) F(20) F(50)\n  3 x 4 %7.3f %7.3f %7.3f\n  2 x 6 %7.3f %7.3f %7.3f\n', m34([1 21 51]), m26([1 21 51]));
fprintf('MM below Algorithm 1 at iterations 1-20 (2 x 6): %d\n', all(m26(2:21) < h26(2:21)));
fprintf('Grid sweep, |G| = %s\n', mat2str(G));
fprintf('  3 x 4: F %s, it %s, MM %.3f (%.1f its)\n', mat2str(mean(b.F, 2).', 4), mat2str(mean(b.it, 2).', 3), mean(b.Fmm), mean(b.itmm));
fprintf('  2 x 6: F %s, it %s, MM %.3f (%.1f its)\n', mat2str(mean(F, 2).', 4), mat2str(mean(IT, 2).', 3), mean(FM), mean(ITM));
a34 = mean(b.F, 2).';  a26 = mean(F, 2).';
fprintf('  default grid minus MM: 3 x 4 %.3f, 2 x 6 %.3f\n', a34(6) - mean(b.Fmm), a26(6) - mean(FM));
fprintf('  coarsest grid minus lambda/10: 3 x 4 %.3f, 2 x 6 %.3f\n', a34(6) - a34(1), a26(6) - a26(1));
fprintf('  coarsest grid minus MM: 3 x 4 %.3f, 2 x 6 %.3f\n', a34(1) - mean(b.Fmm), a26(1) - mean(FM));
fprintf('  spread for |G| >= 289: 3 x 4 %.4f, 2 x 6 %.4f\n', max(a34(G >= 289)) - min(a34(G >= 289)), max(a26(G >= 289)) - min(a26(G >= 289)));
fprintf('  final objective difference (2x6 - 3x4) per drop at lambda/10: mean %.3f, SE %.3f\n', mean(F(6, :) - b.F(6, :)), std(F(6, :) - b.F(6, :))/10);
fprintf('  FPA objective (2 x 6 UPA) = F(0) of the 2 x 6 trajectory: %.3f\n', h26(1));
save(fullfile(R, 'fig4_26_merged.mat'), 'H', 'HM', 'ST', 'F', 'IT', 'FM', 'ITM', 'G');

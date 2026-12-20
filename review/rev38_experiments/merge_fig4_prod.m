% rev-38: merges the N = 12 parts (2 x 6 UPA initialization) into the stored Fig. 4 results
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  R = '/tmp/claude-0/s/991760004660/scratchpad/rev38b/out';
starts = [1 26 51 76];
C1 = load(fullfile(CM, 'results', 'fig4_convergence.mat'));  A1 = load(fullfile(CM, 'results', 'fig4a_mm_only.mat'));
B1 = load(fullfile(CM, 'results', 'fig4b_grid_N12.mat'));
iNc = find(C1.res.Nlist == 12);  iNa = find(A1.res.Nlist == 12);
assert(isequal(C1.res.Plist, [10 20]) && B1.res.N == 12);
for i = 1:numel(starts)
    P = load(fullfile(R, sprintf('fig4_prod_%d.mat', starts(i))));
    d = starts(i) + (0:size(P.A.histMM, 1) - 1);
    for iP = 1:2
        C1.res.hist(iNc, iP, d, :) = reshape(P.C.hist(iP, :, :), [1 1 numel(d) size(P.C.hist, 3)]);
        C1.res.itStop(iNc, iP, d) = reshape(P.C.itStop(iP, :), [1 1 numel(d)]);
    end
    A1.res.histMM(iNa, d, :) = reshape(P.A.histMM, [1 numel(d) size(P.A.histMM, 2)]);
    A1.res.time(iNa, d) = P.A.time;
    assert(isequal(P.steps, B1.res.steps));
    B1.res.G = P.B.G;
    for f = {'F', 'it', 'time', 'Fgrid', 'itgrid', 'timegrid'}
        B1.res.(f{1})(:, d) = P.B.(f{1});
    end
    for f = {'Fmm', 'itmm', 'timemm'}
        B1.res.(f{1})(d) = P.B.(f{1});
    end
end
res = C1.res;  prm = C1.prm;  save(fullfile(CM, 'results', 'fig4_convergence.mat'), 'res', 'prm', '-v7');
res = A1.res;  prm = A1.prm;  save(fullfile(CM, 'results', 'fig4a_mm_only.mat'), 'res', 'prm', '-v7');
res = B1.res;  prm = B1.prm;  save(fullfile(CM, 'results', 'fig4b_grid_N12.mat'), 'res', 'prm', '-v7');
hc = squeeze(mean(C1.res.hist(iNc, 2, :, :), 3));  hm = squeeze(mean(A1.res.histMM(iNa, :, :), 2));
fprintf('N = 12, 20 dB: F(0) %.3f F(1) %.3f F(20) %.3f F(50) %.3f | share 1st it %.3f | stop %.2f its\n', hc(1), hc(2), hc(21), hc(51), (hc(2)-hc(1))/(hc(end)-hc(1)), mean(C1.res.itStop(iNc, 2, :)));
fprintf('N = 12, 10 dB: stop %.2f its | share 1st it %.3f\n', mean(C1.res.itStop(iNc, 1, :)), (mean(C1.res.hist(iNc,1,:,2)) - mean(C1.res.hist(iNc,1,:,1)))/(mean(C1.res.hist(iNc,1,:,end)) - mean(C1.res.hist(iNc,1,:,1))));
fprintf('MM only N = 12: F(20) %.3f F(50) %.3f\n', hm(21), hm(51));
fprintf('grid: G %s\n F %s\n it %s\n Fmm %.3f itmm %.1f\n', mat2str(B1.res.G), mat2str(mean(B1.res.F, 2)', 4), mat2str(mean(B1.res.it, 2)', 3), mean(B1.res.Fmm), mean(B1.res.itmm));

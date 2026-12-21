CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
o = '/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/';
mo = getfield(load(fullfile('results', 'fig4a_mm_only.mat')), 'res');
cv = getfield(load(fullfile('results', 'fig4_convergence.mat')), 'res');  iP = find(cv.Plist == 20);
Nl = [8 12];  L = struct();
for iN = 1:2
    N = Nl(iN);  a = load([o sprintf('mm_N%d_1.mat', N)]);  b = load([o sprintf('mm_N%d_51.mat', N)]);
    H = [a.H; b.H];  T = [a.T; b.T];
    d50 = max(max(abs(H(:, 1:51) - squeeze(mo.histMM(iN, :, :)))));
    h = mean(H, 1);  A1 = squeeze(mean(cv.hist(iN, iP, :, :), 3));  a1 = A1(end);
    % post hoc default stopping rule (aoTol = 1e-4) with caps 50 / 200
    stopIt = zeros(size(H, 1), 1);  Fstop = stopIt;
    for d = 1:size(H, 1)
        k = find(H(d, 2:end) - H(d, 1:end-1) < 1e-4*max(1, abs(H(d, 2:end))), 1);
        if isempty(k), k = size(H, 2) - 1; end
        stopIt(d) = k;  Fstop(d) = H(d, k + 1);
    end
    fprintf('N = %d: max |diff| to stored 50-its data %.2e ; Alg1 at 50 its %.3f\n', N, d50, a1);
    its = [20 50 100 150 200];
    fprintf('  MM mean at %s: %s ; gap to Alg1: %s\n', mat2str(its), mat2str(h(its + 1), 4), mat2str(a1 - h(its + 1), 3));
    fprintf('  rise 100->200: %.3f ; 150->200: %.3f\n', h(201) - h(101), h(201) - h(151));
    fprintf('  default rule, cap 200: mean its %.1f (median %g, q75 %g), at cap %d ; mean F at stop %.3f ; gap %.3f\n', mean(stopIt), median(stopIt), quantile(stopIt, 0.75), sum(stopIt >= 200), mean(Fstop), a1 - mean(Fstop));
    fprintf('  run time per drop for 200 its: %.1f s\n', mean(T));
    % iterations needed by MM-only on average to reach X% of its 200-its gain
    g = (h - h(1))/(h(end) - h(1));  fprintf('  MM reaches 90/95/99%% of its 200-its gain at its %d/%d/%d\n', find(g >= 0.9, 1) - 1, find(g >= 0.95, 1) - 1, find(g >= 0.99, 1) - 1);
    L.(sprintf('N%d', N)) = struct('H', H, 'T', T, 'a1', a1, 'A1', A1, 'stopIt', stopIt, 'Fstop', Fstop);
end
save('-v7', [o 'mm_all.mat'], 'L');

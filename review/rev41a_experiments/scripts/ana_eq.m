o = '/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/';  E = [];  F = [];  Q = [];
for d1 = [1 6 11 16], s = load([o sprintf('eq_%d.mat', d1)]);  E = cat(3, E, s.E);  F = cat(3, F, s.F);  Q = cat(3, Q, s.Q); end
D = size(E, 3);  A = s.Avals;  sch = s.schemes;
fprintf('drops %d, A %s, schemes %s\n', D, mat2str(A), strjoin(sch, ' '));
for k = 1:numel(sch), fprintf('%-11s ESSR %s | AN frac %s\n', sch{k}, mat2str(mean(E(:, k, :), 3)', 4), mat2str(mean(Q(:, k, :), 3)', 3)); end
d = squeeze(E(:, 1, :) - E(:, 2, :));  fprintf('proposed - equal-power MA: mean %s SE %s ; rel %s %%\n', mat2str(mean(d, 2)', 3), mat2str(std(d, 0, 2)'/sqrt(D), 2), mat2str(100*mean(d, 2)'./mean(squeeze(E(:, 1, :)), 2)', 2));
d = squeeze(E(:, 3, :) - E(:, 4, :));  fprintf('FPA - equal-power FPA: mean %s SE %s\n', mat2str(mean(d, 2)', 3), mat2str(std(d, 0, 2)'/sqrt(D), 2));
d = squeeze(F(:, 1, :) - F(:, 2, :));  fprintf('objective F: proposed - equal-power MA %s\n', mat2str(mean(d, 2)', 3));
save('-v7', [o 'eq_all.mat'], 'E', 'F', 'Q', 'A', 'sch');

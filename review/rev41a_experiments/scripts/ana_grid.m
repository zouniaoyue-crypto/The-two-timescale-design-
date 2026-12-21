o = '/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/';  F = [];  T = [];
for d1 = [1 6 11 16], s = load([o sprintf('grid_%d.mat', d1)]);  F = cat(4, F, s.F);  T = cat(3, T, s.T); end
Avals = s.Avals;  sch = s.schemes;  D = size(F, 4);
fprintf('drops %d\n', D);
G = @(A, st) (round(A/st) + 1).^2;
for k = 1:numel(sch)
    dF = squeeze(F(:, 1, k, :) - F(:, 2, k, :));        % lambda/10 minus lambda/4, A x D
    fprintf('%-12s F(l/10): %s\n', sch{k}, mat2str(mean(squeeze(F(:, 1, k, :)), 2)', 4));
    fprintf('%-12s dF mean: %s  SE: %s  max: %s  min: %s\n', sch{k}, mat2str(mean(dF, 2)', 3), mat2str(std(dF, 0, 2)'/sqrt(D), 2), mat2str(max(dF, [], 2)', 3), mat2str(min(dF, [], 2)', 3));
end
fprintf('|G| l/10: %s ; l/4: %s\n', mat2str(G(Avals, 0.1)), mat2str(G(Avals, 0.25)));
fprintf('time per drop (3 MA schemes x 3 inits) l/10: %s  l/4: %s  ratio %s\n', mat2str(mean(squeeze(T(:, 1, :)), 2)', 3), mat2str(mean(squeeze(T(:, 2, :)), 2)', 3), mat2str((mean(squeeze(T(:, 2, :)), 2)./mean(squeeze(T(:, 1, :)), 2))', 2));
% gap proposed - each MA benchmark, for both grids
for k = 2:3
    g1 = mean(squeeze(F(:, 1, 1, :) - F(:, 1, k, :)), 2);  g2 = mean(squeeze(F(:, 2, 1, :) - F(:, 2, k, :)), 2);
    fprintf('gap proposed - %s: l/10 %s ; l/4 %s\n', sch{k}, mat2str(g1', 3), mat2str(g2', 3));
end
save('-v7', [o 'grid_all.mat'], 'F', 'T', 'Avals', 'sch');

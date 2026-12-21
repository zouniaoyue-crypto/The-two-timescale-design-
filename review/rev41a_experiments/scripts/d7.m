CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
ld = @(f) getfield(load(fullfile('results', [f '.mat'])), 'res');
mo = ld('fig4a_mm_only');  g = {ld('fig4b_grid_N8'), ld('fig4b_grid_N12')};
for iN = 1:2
    r = g{iN};  H = squeeze(mo.histMM(iN, :, :));    % drops x 51
    rel = (H(:, 51) - H(:, 41)) ./ H(:, 41);
    fprintf('N = %d: MM-only drops at the 50-iteration cap: %d of %d; its quartiles %s\n', mo.Nlist(iN), sum(r.itmm >= 50), numel(r.itmm), mat2str(quantile(r.itmm(:), [0.25 0.5 0.75])', 3));
    fprintf('        50-it run: drops still rising >1e-3 rel. over its 40-50: %d; mean rise 40-50 %.3f; rise 45-50 %.3f\n', sum(rel > 1e-3), mean(H(:, 51) - H(:, 41)), mean(H(:, 51) - H(:, 46)));
end

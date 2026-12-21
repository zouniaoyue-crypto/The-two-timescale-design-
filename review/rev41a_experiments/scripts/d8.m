CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
mo = getfield(load(fullfile('results', 'fig4a_mm_only.mat')), 'res');
fprintf('MM-only 50 its: mean time per drop N=8 %.2f s, N=12 %.2f s; total %.0f s\n', mean(mo.time(1, :)), mean(mo.time(2, :)), sum(mo.time(:)));
cv = getfield(load(fullfile('results', 'fig4_convergence.mat')), 'res');  if isfield(cv, 'time'), fprintf('conv time fields: %s\n', mat2str(size(cv.time))); fprintf('Alg1 conv mean time %.2f\n', mean(cv.time(:))); end

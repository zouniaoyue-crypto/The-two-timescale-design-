CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
f6 = getfield(load(fullfile('results', 'fig6_an_fraction.mat')), 'res');  k = find(strcmp(f6.schemes, 'MA_ean'));
i25 = find(abs(f6.fr - 0.25) < 1e-9);
fprintf('Fig. 6 proposed: ESSR at q/P = 0.25: %.3f ; curve max %.3f at %.3f ; optimized point %.3f at %.3f\n', f6.essr(i25, k), max(f6.essr(:, k)), f6.fr(f6.essr(:, k) == max(f6.essr(:, k))), f6.opt(2, k), f6.opt(1, k));
f7 = getfield(load(fullfile('results', 'fig7_region.mat')), 'res');  k7 = find(strcmp(f7.schemes, 'MA_ean'));
fprintf('Fig. 7 proposed AN fraction vs A %s: %s\n', mat2str(f7.values), mat2str(f7.anfrac(:, k7)', 3));
p = default_params(); fprintf('aoMaxIter %d, aoTol %g\n', p.aoMaxIter, p.aoTol);

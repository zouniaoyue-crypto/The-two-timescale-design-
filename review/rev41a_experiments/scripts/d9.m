CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
o = '/tmp/claude-0/s/991760004660/scratchpad/rev41a/out/';  s = load([o 'mm_all.mat']);  L = s.L;
g = {getfield(load(fullfile('results', 'fig4b_grid_N8.mat')), 'res'), getfield(load(fullfile('results', 'fig4b_grid_N12.mat')), 'res')};
fn = {'N8', 'N12'};
for iN = 1:2
    r = g{iN};  l = L.(fn{iN});  mm200 = mean(l.H(:, end));
    st = unique(r.steps(:))';  st = sort(st, 'descend');
    fprintf('%s: MM-only 200 its %.3f, MM at cap-50 stop %.3f\n', fn{iN}, mm200, mean(r.Fmm));
    for k = 1:numel(st)
        m = r.steps == st(k);  Fk = r.F(m, :);  itk = r.it(m, :);
        G = (round(4/st(k)) + 1)^2;
        fprintf('  step %.4f |G| %5d: Alg1 %.3f (its %.1f) ; minus MM200 %+.3f ; minus MM50 %+.3f\n', st(k), G, mean(Fk(:)), mean(itk(:)), mean(Fk(:)) - mm200, mean(Fk(:)) - mean(r.Fmm));
    end
end
fprintf('fields: %s\n', strjoin(fieldnames(g{1})', ', '));

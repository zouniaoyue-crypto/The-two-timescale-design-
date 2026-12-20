function job_fig6(first)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(fullfile(CM, 'functions'));  addpath(CM);
S = load(fullfile(CM, 'results', 'fig6_an_fraction.mat'));  prm = S.prm;  prm.rapK = 100;
fig6_an_fraction(prm, first:first+24, {'RAP_ean', 'AS_ean'});
fprintf('JOBDONE fig6 %d\n', first);
end

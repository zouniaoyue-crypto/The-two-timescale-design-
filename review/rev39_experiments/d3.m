CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
a = load_results('fig3_accuracy');
fprintf('kappa: %s ; P: %s ; anFrac %.2f ; S %d\n', mat2str(a.Kvec), mat2str(a.Pvec), a.anFrac, a.S);
for j = 1:numel(a.Pvec)
  fprintf('%g dB  LU MC %s\n        LU CF %s\n        LU gap %s (rel %s)\n', a.Pvec(j), mat2str(a.lu(:, j, 1)', 4), mat2str(a.lu(:, j, 2)', 4), mat2str((a.lu(:, j, 1) - a.lu(:, j, 2))', 3), mat2str(((a.lu(:, j, 1) - a.lu(:, j, 2))./a.lu(:, j, 1))', 2));
  fprintf('        Eve MC %s\n        Eve CF %s\n        Eve gap %s (rel %s)\n        Eve with MC means %s\n', mat2str(a.eve(:, j, 1)', 4), mat2str(a.eve(:, j, 2)', 4), mat2str((a.eve(:, j, 1) - a.eve(:, j, 2))', 3), mat2str(((a.eve(:, j, 1) - a.eve(:, j, 2))./a.eve(:, j, 1))', 2), mat2str(a.eveMean(:, j)', 4));
end
fprintf('M log2(N/(N-M)) = %.4f\n', 3*log2(8/5));

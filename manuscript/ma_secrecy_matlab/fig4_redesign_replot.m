function fig4_redesign_replot()
%FIG4_REDESIGN_REPLOT  Redesign candidate of Fig. 3 (rev-32c; not yet in main.tex): draws
%   both panels from the stored results, in the figure* layout (one-column panels with
%   their own legends: fig4a_convergence, fig4b_grid) and in the compact single-column
%   layout (fig4a_convergence_sc, fig4b_grid_sc, shared legend fig4ab_legend_sc), and writes
%   the numbers of the draft text of Sec. V-B to results/fig4_redesign_numbers.txt.
%   Inputs: fig4_convergence.mat (Algorithm 1), fig4a_mm_only.mat (MM only, N = 8, 12),
%   fig4b_grid_N8.mat and fig4b_grid_N12.mat (grid sweep). The existing Fig. 3 files
%   (fig4_convergence.png, plot_fig4.m) are not touched.
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
d = results_dir();
C = load(fullfile(d, 'fig4_convergence.mat'));  conv = C.res;
A = load(fullfile(d, 'fig4a_mm_only.mat'));     mm = A.res;
B8 = load(fullfile(d, 'fig4b_grid_N8.mat'));    b8 = B8.res;
B12 = load(fullfile(d, 'fig4b_grid_N12.mat'));  b12 = B12.res;
plot_fig4a(conv, mm, 'full');   plot_fig4a(conv, mm, 'compact');
plot_fig4b(b8, b12, 'full');    plot_fig4b(b8, b12, 'compact');
plot_fig4_legend();
% ------------------------------ numbers of the draft text ------------------------------
fid = fopen(fullfile(d, 'fig4_redesign_numbers.txt'), 'w');
out = @(varargin) cellfun(@(h) fprintf(h, varargin{:}), {1, fid});
iP = find(conv.Plist == 20);
out('Fig. 3(a), P_tot/sigma^2 = 20 dB, %d drops\n', size(conv.hist, 3));
for iN = 1:2
    h = squeeze(mean(conv.hist(iN, iP, :, :), 3));  g = squeeze(mean(mm.histMM(iN, :, :), 2));
    out('  N = %2d: Algorithm 1 share of the 50-iteration increase after 1 iteration %.3f; mean stop iteration (eps = 1e-4) %.1f\n', ...
        conv.Nlist(iN), (h(2) - h(1))/(h(end) - h(1)), mean(conv.itStop(iN, iP, :)));
    out('          after 20 iterations: Algorithm 1 %.3f, MM only %.3f, gap %.3f; MM-only share after 1 iteration %.3f\n', ...
        h(21), g(21), h(21) - g(21), (g(2) - g(1))/(g(end) - g(1)));
end
out('Fig. 3(b), P_tot/sigma^2 = 20 dB, %d drops; spacings (lambda):%s\n', size(b8.F, 2), sprintf(' %g', b8.steps));
R = {b8, b12};
for iN = 1:2
    r = R{iN};  a = mean(r.F, 2).';  m = mean(r.Fmm);  i10 = find(r.steps == 1/10);  i2 = find(r.steps == 2);
    pl = a(r.steps <= 1/4 + 1e-12);
    out('  N = %2d: |G| %s\n          Algorithm 1 %s\n          MM only %.3f\n', r.N, sprintf('%7d', r.G), sprintf('%7.3f', a), m);
    out('          spread for spacings <= lambda/4: %.4f (%.3f to %.3f)\n', max(pl) - min(pl), min(pl), max(pl));
    for sp = [1 1/2 1/4 1/8]
        j = find(abs(r.steps - sp) < 1e-12);
        out('          share of the rise from 2 lambda to lambda/10 reached at %g lambda: %.3f\n', sp, (a(j) - a(i2))/(a(i10) - a(i2)));
    end
    out('          Algorithm 1 minus MM only: %.3f (2 lambda), %.3f (lambda/10)\n', a(i2) - m, a(i10) - m);
    out('          AO iterations of Algorithm 1: %s\n', sprintf('%6.1f', mean(r.it, 2).'));
    out('          grid search only (not plotted): %s\n', sprintf('%7.3f', mean(r.Fgrid, 2).'));
    out('          run time of Algorithm 1 (s, this machine): %s\n', sprintf('%6.2f', mean(r.time, 2).'));
end
fclose(fid);
end

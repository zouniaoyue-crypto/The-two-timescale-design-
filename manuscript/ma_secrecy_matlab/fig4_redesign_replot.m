function fig4_redesign_replot(mmStyleA, mmStyleB)
%FIG4_REDESIGN_REPLOT  Fig. 3 of main.tex (rev-32): draws both panels from the stored results
%   as one-column panels with their own legends (fig4a_convergence, fig4b_grid), which main.tex
%   places side by side at full size in a two-column figure (rev-34), the one-column version of
%   rev-35b (plot_fig4_column.m: panels side by side at their final size with a shared legend
%   strip, variants 'grid' and 'direct'), and writes the numbers of the
%   text of Sec. V-B to results/fig4_redesign_numbers.txt (checked by verify_numbers.m).
%   mmStyleA, mmStyleB: styles of the MM-only curves in (a) and (b) (see plot_fig4a.m and
%   plot_fig4b.m; default 'dashed' for both, the style of main.tex).
%   Inputs: fig4_convergence.mat (Algorithm 1), fig4a_mm_only.mat (MM only, N = 8, 12),
%   fig4b_grid_N8.mat and fig4b_grid_N12.mat (grid sweep). The single-panel Fig. 3 of rev-31
%   (plot_fig4.m, fig4_convergence.png) was removed in rev-32.
if nargin < 1 || isempty(mmStyleA), mmStyleA = 'dashed'; end
if nargin < 2 || isempty(mmStyleB), mmStyleB = 'dashed'; end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
d = results_dir();
C = load(fullfile(d, 'fig4_convergence.mat'));  conv = C.res;
A = load(fullfile(d, 'fig4a_mm_only.mat'));     mm = A.res;
B8 = load(fullfile(d, 'fig4b_grid_N8.mat'));    b8 = B8.res;
B12 = load(fullfile(d, 'fig4b_grid_N12.mat'));  b12 = B12.res;
plot_fig4a(conv, mm, 'full', mmStyleA);
plot_fig4b(b8, b12, 'full', mmStyleB);
% rev-35b: Fig. 3 for one column, panels side by side at their final size (8-pt text) with a
% shared legend strip; two variants for the author: 2 x 2 legend ('grid', files *_col) and N
% written on the curves with a one-row legend ('direct', files *_col_dir)
plot_fig4_column(conv, mm, b8, b12, 'grid');
plot_fig4_column(conv, mm, b8, b12, 'direct');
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
out('Fig. 3(b), P_tot/sigma^2 = 20 dB, %d drops; spacings (lambda):%s\n', size(b8.F, 2), sprintf(' %.4g', b8.steps));
R = {b8, b12};
for iN = 1:2
    r = R{iN};  a = mean(r.F, 2).';  m = mean(r.Fmm);  i10 = find(r.steps == 1/10);  i1 = 1;   % i1: coarsest grid
    pl = a(r.steps <= 1/4 + 1e-12);
    out('  N = %2d: |G| %s\n          Algorithm 1 %s\n          MM only %.3f (AO iterations %.1f)\n', ...
        r.N, sprintf('%7d', r.G), sprintf('%7.3f', a), m, mean(r.itmm));
    out('          spread for spacings <= lambda/4: %.4f (%.3f to %.3f)\n', max(pl) - min(pl), min(pl), max(pl));
    for sp = [1 1/2 1/4 1/8]
        j = find(abs(r.steps - sp) < 1e-12);
        out('          share of the rise from the coarsest grid to lambda/10 reached at %g lambda: %.3f\n', sp, (a(j) - a(i1))/(a(i10) - a(i1)));
    end
    out('          Algorithm 1 minus MM only: %.3f (coarsest grid, |G| = %d), %.3f (lambda/10)\n', a(i1) - m, r.G(i1), a(i10) - m);
    out('          AO iterations of Algorithm 1: %s\n', sprintf('%6.1f', mean(r.it, 2).'));
    out('          grid search only (not plotted): %s\n', sprintf('%7.3f', mean(r.Fgrid, 2).'));
    out('          run time of Algorithm 1 (s, this machine): %s\n', sprintf('%6.2f', mean(r.time, 2).'));
end
fclose(fid);
end

function fig4_redesign_replot(mmStyleA, mmStyleB)
%FIG4_REDESIGN_REPLOT  Fig. 4 of main.tex (rev-32): draws both panels from the stored results
%   as one-column panels with their own legends (fig4a_convergence, fig4b_grid), which main.tex
%   places side by side in one column at 0.48\columnwidth (rev-35d, preset 'fig3' of
%   fig_style.m), and writes the numbers of the
%   text of Sec. V-B to results/fig4_redesign_numbers.txt (checked by verify_numbers.m).
%   mmStyleA, mmStyleB: styles of the MM-only curves in (a) and (b) (see plot_fig4a.m and
%   plot_fig4b.m; default 'dashed' for both, the style of main.tex).
%   Inputs: fig4_convergence.mat (Algorithm 1), fig4a_mm_only.mat (MM only, N = 8, 12),
%   fig4b_grid_N8.mat and fig4b_grid_N12.mat (grid sweep). The single-panel Fig. 3 of rev-31
%   (plot_fig4.m, fig4_convergence.png) was removed in rev-32.
%   rev-41: (a) shows 50 iterations; (b) draws MM only at its value after K_REF = 100
%   iterations (fig4a_mm_only.m stores 100 iterations since rev-41). If fig4a_mm_only.mat still
%   holds fewer iterations (results of rev-40 or earlier), (b) is not redrawn and a warning
%   asks for a rerun of fig4a_mm_only.
if nargin < 1 || isempty(mmStyleA), mmStyleA = 'dashed'; end
if nargin < 2 || isempty(mmStyleB), mmStyleB = 'dashed'; end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
d = results_dir();
C = load(fullfile(d, 'fig4_convergence.mat'));  conv = C.res;
A = load(fullfile(d, 'fig4a_mm_only.mat'));     mm = A.res;
B8 = load(fullfile(d, 'fig4b_grid_N8.mat'));    b8 = B8.res;
B12 = load(fullfile(d, 'fig4b_grid_N12.mat'));  b12 = B12.res;
K_REF = 100;                                       % rev-41: reference iteration of MM only in (b)
nMM = size(mm.histMM, 3) - 1;                      % stored MM-only iterations
plot_fig4a(conv, mm, 'full', mmStyleA);
mmRef = [];
if nMM >= K_REF
    mmRef = squeeze(mean(mm.histMM(:, :, K_REF + 1), 2)).';     % N = 8 and N = 12
    plot_fig4b(b8, b12, 'full', mmStyleB, [], mmRef);
else
    warning('fig4_redesign_replot:mmOnly', ['fig4a_mm_only.mat holds %d iterations, but Fig. 4(b) ' ...
            'draws MM only after %d iterations: run fig4a_mm_only(default_params()) and ' ...
            'fig4_redesign_replot again. Fig. 4(b) was not redrawn.'], nMM, K_REF);
end
% ------------------------------ numbers of the draft text ------------------------------
fid = fopen(fullfile(d, 'fig4_redesign_numbers.txt'), 'w');
% rev-35f: each line goes to the screen and to the file through the subfunction say (the former
% cellfun(@(h) fprintf(h, ...), {1, fid}) works in Octave but fails in MATLAB)
iP = find(conv.Plist == 20);
say(fid, 'Fig. 4(a), P_tot/sigma^2 = 20 dB, %d drops\n', size(conv.hist, 3));
for iN = 1:2
    h = squeeze(mean(conv.hist(iN, iP, :, :), 3));  g = squeeze(mean(mm.histMM(iN, :, :), 2));
    say(fid, '  N = %2d: Algorithm 1 share of the 50-iteration increase after 1 iteration %.3f; mean stop iteration (eps = 1e-4) %.1f\n', ...
        conv.Nlist(iN), (h(2) - h(1))/(h(end) - h(1)), mean(conv.itStop(iN, iP, :)));
    say(fid, '          after 20 iterations: Algorithm 1 %.3f, MM only %.3f, gap %.3f; MM-only share of its %d-iteration increase after 1 iteration %.3f\n', ...
        h(21), g(21), h(21) - g(21), nMM, (g(2) - g(1))/(g(end) - g(1)));
    say(fid, '          after 50 iterations (right end of Fig. 4(a)): Algorithm 1 %.3f, MM only %.3f, gap %.3f\n', ...
        h(51), g(51), h(51) - g(51));
    if nMM >= K_REF
        say(fid, '          MM only after %d iterations (reference of Fig. 4(b)) %.3f; increase from 50 to %d iterations %.3f; gap to Algorithm 1 after 50 iterations %.3f\n', ...
            K_REF, g(K_REF + 1), K_REF, g(K_REF + 1) - g(51), h(51) - g(K_REF + 1));
    end
end
say(fid, 'Fig. 4(b), P_tot/sigma^2 = 20 dB, %d drops; spacings (lambda):%s\n', size(b8.F, 2), sprintf(' %.4g', b8.steps));
R = {b8, b12};
for iN = 1:2
    r = R{iN};  a = mean(r.F, 2).';  m = mean(r.Fmm);  i10 = find(r.steps == 1/10);  i1 = 1;   % i1: coarsest grid
    pl = a(r.steps <= 1/4 + 1e-12);
    say(fid, '  N = %2d: |G| %s\n          Algorithm 1 %s\n          MM only at termination, at most 50 iterations: %.3f (AO iterations %.1f)\n', ...
        r.N, sprintf('%7d', r.G), sprintf('%7.3f', a), m, mean(r.itmm));
    say(fid, '          spread for spacings <= lambda/4: %.4f (%.3f to %.3f)\n', max(pl) - min(pl), min(pl), max(pl));
    for sp = [1 1/2 1/4 1/8]
        j = find(abs(r.steps - sp) < 1e-12);
        say(fid, '          share of the rise from the coarsest grid to lambda/10 reached at %g lambda: %.3f\n', sp, (a(j) - a(i1))/(a(i10) - a(i1)));
    end
    say(fid, '          Algorithm 1 minus MM only at termination (at most 50 iterations): %.3f (coarsest grid, |G| = %d), %.3f (lambda/10)\n', a(i1) - m, r.G(i1), a(i10) - m);
    if ~isempty(mmRef)
        say(fid, '          Algorithm 1 minus MM only after %d iterations (Fig. 4(b) since rev-41): %.3f (coarsest grid), %.3f (5 x 5 grid), %.3f (lambda/10)\n', ...
            K_REF, a(i1) - mmRef(iN), a(2) - mmRef(iN), a(i10) - mmRef(iN));
    end
    say(fid, '          AO iterations of Algorithm 1: %s\n', sprintf('%6.1f', mean(r.it, 2).'));
    say(fid, '          grid search only (not plotted): %s\n', sprintf('%7.3f', mean(r.Fgrid, 2).'));
    say(fid, '          run time of Algorithm 1 (s, this machine): %s\n', sprintf('%6.2f', mean(r.time, 2).'));
end
fclose(fid);
end

function say(fid, varargin)
%SAY  Prints one formatted line to the command window and to the file fid.
fprintf(1, varargin{:});
if fid > 0, fprintf(fid, varargin{:}); end
end

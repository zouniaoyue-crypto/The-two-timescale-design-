function cand_plots()
%CAND_PLOTS  Scratch candidate panels for Fig. 3 (not part of the repository).
%   (a) from results/fig4_convergence.mat (100 drops) and e1_mm12.mat (MM only, N = 12);
%   (b) from the 100-drop sweep e2_n8_*.mat, e2_n12_*.mat (drops 1-100, 20 dB).
%   Encoding in all panels: color = N (red: 8, navy: 12); Algorithm 1 solid with hollow
%   up-triangles, MM only dotted with hollow circles, grid search only dashed with hollow
%   diamonds. Uses the repository style helpers read-only and prints to this folder.
repo = '/home/user/The-two-timescale-design-/manuscript/ma_secrecy_matlab';
addpath(repo);  addpath(fullfile(repo, 'functions'));
here = fileparts(mfilename('fullpath'));
c = fig_palette();  col = {c.red, c.blue};  Nl = [8 12];
% ------------------------------- data (a) -------------------------------
S = load(fullfile(repo, 'results', 'fig4_convergence.mat'));  r = S.res;
iP = find(r.Plist == 20);  K = 20;  it = 0:K;
alg = zeros(2, K+1);
for iN = 1:2, alg(iN, :) = squeeze(mean(r.hist(iN, iP, :, 1:K+1), 3)).'; end
mm = zeros(2, K+1);
mm(1, :) = squeeze(mean(r.histMM(iP, :, 1:K+1), 2)).';
E1 = load(fullfile(here, 'e1_mm12.mat'));  mm(2, :) = mean(E1.out.hist(:, 1:K+1), 1);
% ------------------------------- data (b) -------------------------------
B = cell(1, 2);
for iN = 1:2
    A1 = load(fullfile(here, sprintf('e2_n%d_a.mat', Nl(iN))));  A2 = load(fullfile(here, sprintf('e2_n%d_b.mat', Nl(iN))));
    o1 = A1.out;  o2 = A2.out;
    B{iN}.G = o1.G;  B{iN}.steps = o1.steps;
    F = cat(5, o1.F, o2.F);  B{iN}.alg = squeeze(mean(F(1, 1, :, 1, :), 5)).';  B{iN}.grid = squeeze(mean(F(1, 1, :, 2, :), 5)).';
    B{iN}.mm = mean([squeeze(o1.Fmm(1, 1, :)); squeeze(o2.Fmm(1, 1, :))]);
    B{iN}.nd = size(F, 5);
end
fine = B{1}.steps <= 0.5 + 1e-12;           % lambda/2 ... lambda/32
crs  = B{1}.steps <= 2 + 1e-12;             % 2 lambda (3 x 3 grid) ... lambda/32; the 4-corner grid is excluded
% ------------------------------- panels -------------------------------
panel_a(alg, mm, it, col, [1 1; 1 0], 'cand_a3.png', here);       % 3 curves
panel_a(alg, mm, it, col, [1 1; 1 1], 'cand_a4.png', here);       % 4 curves
% b1: previous plan with 100 drops (N = 8: Algorithm 1, grid only, MM-only level)
ax = new_figure();  set(ax, 'XScale', 'log');
g = B{1}.G(fine);
plot(ax, [50 3e4], B{1}.mm*[1 1], ':', 'Color', col{1}, 'LineWidth', 1.2);
plot(ax, g, B{1}.grid(fine), '--', 'Color', col{1}, 'LineWidth', 1.2, 'Marker', 'd', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
plot(ax, g, B{1}.alg(fine),  '-',  'Color', col{1}, 'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
yl = nice_lim([B{1}.mm, B{1}.alg(fine), B{1}.grid(fine)], 0.1);
finish_b(ax, [50 3e4], yl, {{ent(col{1}, '-', '^', 'Algorithm 1')}, {ent(col{1}, '--', 'd', 'Grid search only')}, {ent(col{1}, ':', 'none', 'MM only')}}, 'se', 'cand_b1.png', here, true);
% b2: Algorithm 1 for N = 8, 12 (lambda/2 ... lambda/32)
ax = new_figure();  set(ax, 'XScale', 'log');
for iN = 1:2
    plot(ax, B{iN}.G(fine), B{iN}.alg(fine), '-', 'Color', col{iN}, 'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
end
yl = nice_lim([B{1}.alg(fine), B{2}.alg(fine)], 0.5);
finish_b(ax, [50 3e4], yl, {{ent(col{1}, '-', '^', 'Algorithm 1, {\itN} = 8')}, {ent(col{2}, '-', '^', 'Algorithm 1, {\itN} = 12')}}, 'se', 'cand_b2.png', here, true);
% b3: Algorithm 1 for N = 8, 12, including coarse grids (spacing up to 4 lambda)
ax = new_figure();  set(ax, 'XScale', 'log');
for iN = 1:2
    plot(ax, B{iN}.G(crs), B{iN}.alg(crs), '-', 'Color', col{iN}, 'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
end
yl = nice_lim([B{1}.alg(crs), B{2}.alg(crs)], 0.5);
finish_b(ax, [6 3e4], yl, {{ent(col{1}, '-', '^', 'Algorithm 1, {\itN} = 8')}, {ent(col{2}, '-', '^', 'Algorithm 1, {\itN} = 12')}}, 'se', 'cand_b3.png', here, true, true, '', 21.75, 0.86);
% b4: b3 plus grid search only
ax = new_figure();  set(ax, 'XScale', 'log');
for iN = 1:2
    plot(ax, B{iN}.G(crs), B{iN}.grid(crs), '--', 'Color', col{iN}, 'LineWidth', 1.2, 'Marker', 'd', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
    plot(ax, B{iN}.G(crs), B{iN}.alg(crs),  '-',  'Color', col{iN}, 'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
end
yl = nice_lim([B{1}.alg(crs), B{2}.alg(crs), B{1}.grid(crs), B{2}.grid(crs)], 0.5);
finish_b(ax, [6 3e4], yl, {{ent(col{1}, '-', '^', 'Algorithm 1, {\itN} = 8'), ent(col{2}, '-', '^', '{\itN} = 12')}, ...
         {ent(col{1}, '--', 'd', 'Grid only, {\itN} = 8'), ent(col{2}, '--', 'd', '{\itN} = 12')}}, 'se', 'cand_b4.png', here, true, true, '', 21.2);
% b5: normalized (relative change with respect to the finest grid), Algorithm 1, N = 8, 12
ax = new_figure();  set(ax, 'XScale', 'log');
for iN = 1:2
    rel = 100*(B{iN}.alg(crs) / B{iN}.alg(end) - 1);
    plot(ax, B{iN}.G(crs), rel, '-', 'Color', col{iN}, 'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
end
yl = nice_lim([100*(B{1}.alg(crs)/B{1}.alg(end)-1), 100*(B{2}.alg(crs)/B{2}.alg(end)-1)], 0.5);
finish_b(ax, [6 3e4], yl, {{ent(col{1}, '-', '^', 'Algorithm 1, {\itN} = 8')}, {ent(col{2}, '-', '^', 'Algorithm 1, {\itN} = 12')}}, 'se', 'cand_b5.png', here, true, true, ...
         'Change relative to \lambda/32 (%)');
% b6: Algorithm 1, N = 8 only (zoomed), as in D3
ax = new_figure();  set(ax, 'XScale', 'log');
plot(ax, B{1}.G(crs), B{1}.alg(crs), '-', 'Color', col{1}, 'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', 5, 'MarkerFaceColor', 'w');
yl = nice_lim(B{1}.alg(crs), 0.1);
finish_b(ax, [6 3e4], yl, {{ent(col{1}, '-', '^', 'Algorithm 1, {\itN} = 8')}}, 'se', 'cand_b6.png', here, true, true);
% table for the report
fid = fopen(fullfile(here, 'cand_table.txt'), 'w');
for iN = 1:2
    fprintf(fid, 'N = %d (%d drops): MM only %.4f\n', Nl(iN), B{iN}.nd, B{iN}.mm);
    for s = 1:numel(B{iN}.G)
        fprintf(fid, '  spacing %8.4f  |G| %6d  Algorithm 1 %.4f  grid only %.4f\n', B{iN}.steps(s), B{iN}.G(s), B{iN}.alg(s), B{iN}.grid(s));
    end
end
fprintf(fid, '(a) at iteration 20: Alg1 N=8 %.4f, N=12 %.4f; MM N=8 %.4f, N=12 %.4f\n', alg(:, end), mm(:, end));
fclose(fid);
end

function panel_a(alg, mm, it, col, use, name, here)
ax = new_figure();  ms = 4;  items = {};
lab = {'8', '12'};
for iN = 1:2
    if use(iN, 1)
        plot(ax, it, alg(iN, :), '-', 'Color', col{iN}, 'LineWidth', 1.2, 'Marker', '^', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
    end
end
for iN = 1:2
    if use(iN, 2)
        plot(ax, it, mm(iN, :), ':', 'Color', col{iN}, 'LineWidth', 1.2, 'Marker', 'o', 'MarkerSize', ms, 'MarkerFaceColor', 'w');
    end
end
for iN = 1:2, if use(iN, 1), items{end+1} = {ent(col{iN}, '-', '^', ['Algorithm 1, {\itN} = ' lab{iN}])}; end, end %#ok<AGROW>
for iN = 1:2, if use(iN, 2), items{end+1} = {ent(col{iN}, ':', 'o', ['MM only, {\itN} = ' lab{iN}])}; end, end %#ok<AGROW>
xlim(ax, [0 it(end)]);  set(ax, 'XTick', 0:5:it(end));
set(ax, 'YLim', [16 24], 'YTick', 16:2:24);
label_axes(ax, 'Number of iterations', 'Objective value of (P3) (bps/Hz)');
place_legend(ax, items, 'se');
drawnow;  print(gcf, fullfile(here, name), '-dpng', '-r300');  close(gcf);
end

function finish_b(ax, xl, yl, items, where, name, here, mark10, mark2, ylab, labY, legDy)
s = fig_style();
if nargin < 9, mark2 = false; end
if nargin < 10 || isempty(ylab), ylab = 'Objective value of (P3) (bps/Hz)'; end
if nargin < 11 || isempty(labY), labY = yl(2) - 0.03*(yl(2)-yl(1)); end
if nargin < 12, legDy = 0.05; end
xlim(ax, xl);  set(ax, 'XTick', 10.^(0:4));
set(ax, 'YLim', yl(1:2), 'YTick', yl(1):yl(3):yl(2));
gray = [0.6 0.6 0.6];
if mark10
    plot(ax, [1681 1681], yl(1:2), '-', 'Color', gray, 'LineWidth', 0.5);
    text(1681*1.08, labY, '\lambda/10', 'Parent', ax, 'FontName', s.font, 'FontSize', s.fsLegend, ...
         'Color', [0.35 0.35 0.35], 'VerticalAlignment', 'top');
end
if mark2
    plot(ax, [81 81], yl(1:2), '-', 'Color', gray, 'LineWidth', 0.5);
    text(81*1.08, labY, '\lambda/2', 'Parent', ax, 'FontName', s.font, 'FontSize', s.fsLegend, ...
         'Color', [0.35 0.35 0.35], 'VerticalAlignment', 'top');
end
label_axes(ax, 'Number of grid points in Stage 1', ylab);
place_legend(ax, items, where, 0.05, legDy);
% keep the guide lines and curves above the grid: redraw order is fine for a mock-up
drawnow;  print(gcf, fullfile(here, name), '-dpng', '-r300');  close(gcf);
end

function e = ent(color, ls, marker, name)
e = struct('color', color, 'ls', ls, 'marker', marker, 'lw', 1.2, 'name', name);
end

function yl = nice_lim(v, step)
% limits on multiples of step with some headroom; third entry is the tick step
lo = floor((min(v) - 0.15*step)/step)*step;  hi = ceil((max(v) + 0.15*step)/step)*step;
n = round((hi - lo)/step);
while n > 6, step = 2*step;  lo = floor(lo/step)*step;  hi = ceil(hi/step)*step;  n = round((hi - lo)/step); end
yl = [lo hi step];
end

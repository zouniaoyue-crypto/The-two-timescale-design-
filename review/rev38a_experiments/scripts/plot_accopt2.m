% rev-38a: refined candidates B2 (LU/Eve vs kappa), C2 (position sweep), G (Eve vs kappa + ESSR vs AN fraction)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  R = '/tmp/claude-0/s/991760004660/scratchpad/rev38';
addpath(CM);  addpath(fullfile(CM, 'functions'));
setenv('MA_RESULTS_DIR', fullfile(R, 'accfig'));  setenv('MA_FIG_PRESET', 'pair');
s = fig_style();  c = fig_palette();
acc = getfield(load(fullfile(CM, 'results', 'fig3_accuracy.mat')), 'res');
O = load(fullfile(R, 'out', 'accopt.mat'));  E10 = getfield(load(fullfile(R, 'out', 'accE10.mat')), 'E10');
lw = 1.2;  ms = 6.5;
A_ = @(name, col) struct('name', name, 'color', col, 'ls', '-', 'marker', 'none', 'lw', lw);
M_ = @(name, col, mk) struct('name', name, 'color', col, 'ls', 'none', 'marker', mk, 'lw', lw, 'ms', ms, 'mfc', 'w');
four = @() {{A_('Approximation, 10 dB', c.blue)}, {A_('Approximation, 20 dB', c.red)}, {M_('Monte Carlo, 10 dB', c.blue, 's')}, {M_('Monte Carlo, 20 dB', c.red, 'o')}};
X = acc.Kvec;  j10 = find(acc.Pvec == 10);  j20 = find(acc.Pvec == 20);
% ---------------- B2: refined LU/Eve panels ----------------
qty = {acc.lu, acc.eve};  yl = {'Ergodic sum rate (bps/Hz)', 'Ergodic wiretap sum rate (bps/Hz)'};
lim = {[0 40], [0 4]};  tk = {0:10:40, 0:1:4};  where = {'nw', 'se'};  fn = {'B2_a', 'B2_b'};
for k = 1:2
    ax = new_figure();
    plot_curve(ax, X, qty{k}(:, j10, 2), A_('', c.blue));  plot_curve(ax, X, qty{k}(:, j20, 2), A_('', c.red));
    plot_curve(ax, X, qty{k}(:, j10, 1), M_('', c.blue, 's'));  plot_curve(ax, X, qty{k}(:, j20, 1), M_('', c.red, 'o'));
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', lim{k}, 'YTick', tk{k});
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', yl{k});
    place_legend(ax, four(), where{k}, 0.05*s.scale, 0.05*s.scale);
    save_figure(fn{k});  close all;
end
% ---------------- C2: position sweep (drop 1, 20 dB, kappa = 10 dB) ----------------
C = O.C;  xs = C.xs;  ok = ~isnan(C.lu(:, 1));  sub = find(ok);  sub = sub(1:8:end);
qty = {C.lu, C.eve};  lim = {[18 24], [2 5]};  tk = {18:1:24, 2:0.5:5};  fn = {'C2_a', 'C2_b'};
for k = 1:2
    ax = new_figure();
    plot_curve(ax, xs, qty{k}(:, 2), A_('', c.red));
    plot_curve(ax, xs(sub), qty{k}(sub, 1), M_('', c.red, 'o'));
    set(ax, 'XLim', [-2 2], 'XTick', -2:1:2, 'YLim', lim{k}, 'YTick', tk{k});
    label_axes(ax, '{\itx}-coordinate of MA 1 ({\it\lambda})', yl{k});
    place_legend(ax, {{A_('Approximation', c.black)}, {M_('Monte Carlo', c.black, 'o')}}, 'se', 0.05*s.scale, 0.05*s.scale);
    save_figure(fn{k});  close all;
end
% ---------------- G: (a) Eve vs kappa, (b) ESSR vs AN power fraction (random positions, kappa = 10 dB) ----------------
ax = new_figure();
plot_curve(ax, X, acc.eve(:, j10, 2), A_('', c.blue));  plot_curve(ax, X, acc.eve(:, j20, 2), A_('', c.red));
plot_curve(ax, X, acc.eve(:, j10, 1), M_('', c.blue, 's'));  plot_curve(ax, X, acc.eve(:, j20, 1), M_('', c.red, 'o'));
set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', [0 4], 'YTick', 0:1:4);
label_axes(ax, 'Rician factor {\it\kappa} (dB)', 'Ergodic wiretap sum rate (bps/Hz)');
place_legend(ax, four(), 'se', 0.05*s.scale, 0.05*s.scale);  save_figure('G_a');  close all;
E20 = O.E;  fr = E20.fr;  on = abs(fr/0.05 - round(fr/0.05)) < 1e-9;
ax = new_figure();
EE = {E10, E20};  cols = {c.blue, c.red};  mks = {'s', 'o'};
for i = 1:2
    mc = mean(EE{i}.mc, 2);  cf = mean(EE{i}.cf, 2);  [~, ic] = max(cf);
    plot(ax, fr(ic)*[1 1], [0 cf(ic)], ':', 'Color', cols{i}, 'LineWidth', 0.9);
    plot_curve(ax, fr, cf, A_('', cols{i}));
    plot_curve(ax, fr(on), mc(on), M_('', cols{i}, mks{i}));
    [~, im] = max(mc);  fprintf('G(b) %d dB: argmax approx %.3f, argmax MC %.3f\n', 10*i, fr(ic), fr(im));
end
set(ax, 'XLim', [0 0.8], 'XTick', 0:0.2:0.8, 'YLim', [0 20], 'YTick', 0:4:20);
label_axes(ax, 'AN power fraction {\itq}/{\itP}_{tot}', 'Ergodic secrecy sum rate (bps/Hz)');
place_legend(ax, four(), 'se', 0.05*s.scale, 0.05*s.scale);  save_figure('G_b');  close all;
for i = 1:2
    D = size(EE{i}.mc, 2);  loss = zeros(1, D);
    for d = 1:D, [mx, ~] = max(EE{i}.mc(:, d)); [~, icd] = max(EE{i}.cf(:, d)); loss(d) = mx - EE{i}.mc(icd, d); end
    fprintf('G(b) %d dB: loss of choosing q by the approximation: mean %.4f, max %.4f bps/Hz\n', 10*i, mean(loss), max(loss));
end
disp('PLOTS2 DONE');

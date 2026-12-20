% rev-38a: candidate designs of the accuracy figure (Fig. 3); preset 'pair' (two panels side by side
% in one column, each drawn 3.5 x 3.2 in and printed at 0.49\columnwidth)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  R = '/tmp/claude-0/s/991760004660/scratchpad/rev38';
addpath(CM);  addpath(fullfile(CM, 'functions'));
setenv('MA_RESULTS_DIR', fullfile(R, 'accfig'));  setenv('MA_FIG_PRESET', 'pair');
s = fig_style();  c = fig_palette();
acc = getfield(load(fullfile(CM, 'results', 'fig3_accuracy.mat')), 'res');
O = load(fullfile(R, 'out', 'accopt.mat'));  Fd = load(fullfile(R, 'out', 'accF.mat'));  F = Fd.F;
lw = 1.2;  ms = 7;
mkA = @(name, col) struct('name', name, 'color', col, 'ls', '-', 'marker', 'none', 'lw', lw);
mkM = @(name, col, mk) struct('name', name, 'color', col, 'ls', 'none', 'marker', mk, 'lw', lw, 'ms', ms, 'mfc', 'w');
% ---------------- Option B: refined kappa sweep (4-entry legend in each panel) ----------------
X = acc.Kvec;  j10 = find(acc.Pvec == 10);  j20 = find(acc.Pvec == 20);
qty = {acc.lu, acc.eve};  yl = {'Ergodic sum rate (bps/Hz)', 'Ergodic wiretap sum rate (bps/Hz)'};
lim = {[0 35], [0 4]};  tk = {0:5:35, 0:1:4};  where = {'nw', 'se'};  fn = {'B_a', 'B_b'};
for k = 1:2
    ax = new_figure();
    it = {};
    for jj = [j10 j20]
        if jj == j10, col = c.blue; mk = 's'; lab = '10 dB'; else, col = c.red; mk = 'o'; lab = '20 dB'; end
        stA = mkA(['Approximation, ' lab], col);  stM = mkM(['Monte Carlo, ' lab], col, mk);
        plot_curve(ax, X, qty{k}(:, jj, 2), stA);  plot_curve(ax, X, qty{k}(:, jj, 1), stM);
        it = [it, {{stA}}, {{stM}}];
    end
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', lim{k}, 'YTick', tk{k});
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', yl{k});
    place_legend(ax, it([1 3 2 4]), where{k}, 0.05*s.scale, 0.05*s.scale);
    save_figure(fn{k});  close all;
end
% ---------------- Option C: position sweep of MA 1 (one AoD realization, kappa = 10 dB, 20 dB) ----------------
C = O.C;  xs = C.xs;  ok = ~isnan(C.lu(:, 1));  sub = find(ok);  sub = sub(1:4:end);
qty = {C.lu, C.eve};  lim = {[16 26], [0 6]};  tk = {16:2:26, 0:1:6};  fn = {'C_a', 'C_b'};
for k = 1:2
    ax = new_figure();
    y = qty{k}(:, 2);  y(~ok) = NaN;
    plot_curve(ax, xs, y, mkA('Approximation', c.red));
    plot_curve(ax, xs(sub), qty{k}(sub, 1), mkM('Monte Carlo', c.red, 'o'));
    set(ax, 'XLim', [-2 2], 'XTick', -2:1:2, 'YLim', lim{k}, 'YTick', tk{k});
    label_axes(ax, '{\itx}-coordinate of MA 1 ({\it\lambda})', yl{k});
    place_legend(ax, {{mkA('Approximation', c.black)}, {mkM('Monte Carlo', c.black, 'o')}}, 'se', 0.05*s.scale, 0.05*s.scale);
    save_figure(fn{k});  close all;
end
% ---------------- Option D: per-realization scatter at 20 dB ----------------
Dd = O.Dd;  kSel = [1 4 6];  cols = {c.blue, c.magenta, c.red};  mks = {'s', 'd', 'o'};
qty = {Dd.lu, Dd.eve};  lim = {[16 26], [0 6]};  tk = {16:2:26, 0:1:6};  fn = {'D_a', 'D_b'};
xl = {'Monte Carlo (bps/Hz)', 'Monte Carlo (bps/Hz)'};  yl2 = {'Approximation (bps/Hz)', 'Approximation (bps/Hz)'};
for k = 1:2
    ax = new_figure();
    plot(ax, lim{k}, lim{k}, '-', 'Color', [0.6 0.6 0.6], 'LineWidth', 0.8);
    it = {};
    for i = 1:numel(kSel)
        st = struct('name', sprintf('{\\it\\kappa} = %d dB', Dd.Kv(kSel(i))), 'color', cols{i}, 'ls', 'none', 'marker', mks{i}, 'lw', 0.8, 'ms', 4.5, 'mfc', 'w');
        plot_curve(ax, squeeze(qty{k}(kSel(i), :, 1)), squeeze(qty{k}(kSel(i), :, 2)), st);
        it{end+1} = {st};
    end
    set(ax, 'XLim', lim{k}, 'YLim', lim{k}, 'XTick', tk{k}, 'YTick', tk{k});
    label_axes(ax, xl{k}, yl2{k});
    place_legend(ax, it, 'se', 0.05*s.scale, 0.05*s.scale);
    save_figure(fn{k});  close all;
end
% ---------------- Option E: ESSR versus the AN power fraction (surrogate maximizer), kappa = 10 dB, 20 dB ----------------
E = O.E;  fr = E.fr;  mc = mean(E.mc, 2);  cf = mean(E.cf, 2);
[~, imc] = max(mc);  [~, icf] = max(cf);
setenv('MA_FIG_PRESET', '');  s1 = fig_style();
ax = new_figure();
plot_curve(ax, fr, cf, mkA('Approximate ESSR', c.red));
on = abs(fr/0.05 - round(fr/0.05)) < 1e-9;
plot_curve(ax, fr(on), mc(on), mkM('Monte Carlo ESSR', c.red, 'o'));
plot(ax, fr(icf)*[1 1], [0 cf(icf)], ':', 'Color', c.red, 'LineWidth', 0.8);
plot(ax, fr(imc)*[1 1], [0 mc(imc)], ':', 'Color', c.gray, 'LineWidth', 0.8);
set(ax, 'XLim', [0 0.8], 'XTick', 0:0.1:0.8, 'YLim', [0 20], 'YTick', 0:4:20);
label_axes(ax, 'AN power fraction {\itq}/{\itP}_{tot}', 'Ergodic secrecy sum rate (bps/Hz)');
place_legend(ax, {{mkA('Approximation', c.black)}, {mkM('Monte Carlo', c.black, 'o')}}, 'se');
save_figure('E_single');  close all;
fprintf('E: argmax MC %.3f, argmax approx %.3f; MC at approx argmax %.3f vs MC max %.3f\n', fr(imc), fr(icf), mc(icf), mc(imc));
% ---------------- Option F: rates versus the SNR for kappa = 0, 10, 20 dB ----------------
setenv('MA_FIG_PRESET', 'pair');
cols = {c.blue, c.magenta, c.red};  mks = {'s', 'd', 'o'};
qty = {F.lu, F.eve};  lim = {[0 35], [0 4]};  tk = {0:5:35, 0:1:4};  where = {'nw', 'se'};  fn = {'F_a', 'F_b'};
for k = 1:2
    ax = new_figure();
    for i = 1:numel(F.Kv)
        plot_curve(ax, F.Pv, squeeze(qty{k}(i, :, 2)), mkA('', cols{i}));
        plot_curve(ax, F.Pv, squeeze(qty{k}(i, :, 1)), mkM('', cols{i}, mks{i}));
    end
    set(ax, 'XLim', [0 30], 'XTick', 0:5:30, 'YLim', lim{k}, 'YTick', tk{k});
    label_axes(ax, 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)', yl{k});
    it = arrayfun(@(i) {struct('name', sprintf('{\\it\\kappa} = %d dB', F.Kv(i)), 'color', cols{i}, 'ls', '-', 'marker', mks{i}, 'lw', lw, 'ms', ms, 'mfc', 'w')}, 1:numel(F.Kv), 'UniformOutput', false);
    place_legend(ax, it, where{k}, 0.05*s.scale, 0.05*s.scale);
    save_figure(fn{k});  close all;
end
disp('PLOTS DONE');

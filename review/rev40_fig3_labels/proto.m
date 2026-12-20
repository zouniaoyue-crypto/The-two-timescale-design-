function proto(tag, labfmt, xc)
% label-only variant of Fig. 3 (no ellipses): legend for the line styles, SNR labels in the colors
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));
setenv('MA_RESULTS_DIR', '');  res = load_results('fig3_accuracy');
setenv('MA_RESULTS_DIR', fullfile('/tmp/claude-0/s/991760004660/scratchpad/rev40/fig', tag));
if ~exist(getenv('MA_RESULTS_DIR'), 'dir'), mkdir(getenv('MA_RESULTS_DIR')); end
setenv('MA_FIG_PRESET', 'pair');
s = fig_style();  c = fig_palette();  lw = 1.2;  ms = 6;
Psel = [10 20];  col = {c.blue, c.red};  mk = {'s', 'o'};
X = res.Kvec;  qty = {res.lu, res.eve};  files = {'fig3a_accuracy_lu', 'fig3b_accuracy_eve'};
ylab = {'Ergodic sum rate (bps/Hz)', 'Ergodic wiretap sum rate (bps/Hz)'};
ylims = {[0 25], [0 4]};  ytk = {0:5:25, 0:1:4};
for k = 1:2
    ax = new_figure();
    for j = 1:2, jj = find(res.Pvec == Psel(j)); plot_curve(ax, X, qty{k}(:, jj, 2), struct('color', col{j}, 'ls', '--', 'marker', 'none', 'lw', lw)); end
    for j = 1:2, jj = find(res.Pvec == Psel(j)); plot_curve(ax, X, qty{k}(:, jj, 1), struct('color', col{j}, 'ls', '-', 'marker', mk{j}, 'lw', lw, 'ms', ms, 'mfc', 'w')); end
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{k}, 'YTick', ytk{k});
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', ylab{k});
    MC = struct('name', 'Monte Carlo', 'color', c.black, 'ls', '-', 'marker', 'none', 'lw', lw);
    AP = struct('name', 'Approximation', 'color', c.black, 'ls', '--', 'marker', 'none', 'lw', lw);
    d = 0.05*s.scale;  place_legend(ax, {{MC}, {AP}}, 'se', d, d);
    p = get(ax, 'Position');  ux = diff(get(ax, 'XLim'))/p(3);  uy = diff(get(ax, 'YLim'))/p(4);
    for j = 1:2
        jj = find(res.Pvec == Psel(j));  lab = strrep(labfmt, '%d', num2str(Psel(j)));
        w = text_width(lab, s.fsLegend)*ux;  xs = linspace(xc(k) - w/2, xc(k) + w/2, 60);
        ys = [interp1(X, qty{k}(:, jj, 1), xs), interp1(X, qty{k}(:, jj, 2), xs)];
        if Psel(j) == max(Psel), y = max(ys) + 0.06*s.scale*uy;  va = 'bottom';
        else,                    y = min(ys) - 0.06*s.scale*uy;  va = 'top'; end
        text(ax, xc(k), y, lab, 'Color', col{j}, 'FontName', s.font, 'FontSize', s.fsLegend, ...
             'HorizontalAlignment', 'center', 'VerticalAlignment', va, 'Interpreter', s.interp);
    end
    save_figure(files{k});
end
close all;
end

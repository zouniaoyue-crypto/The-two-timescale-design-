function fig3var(variant)
% rev-39a previews of Fig. 3: variant 'P1' (4-row legends, LU y-axis 0-40), 'P2' (factorized
% 2 x 2 legends in both panels), 'P3' (no legends; strip drawn separately), 'P4' (average rate
% per LU in (a)); all with (a) LUs, (b) Eve, Monte Carlo solid + markers, approximations dashed.
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));
res = load_results('fig3_accuracy');
setenv('MA_RESULTS_DIR', '/tmp/claude-0/s/991760004660/scratchpad/rev39a/fig');
setenv('MA_FIG_PRESET', 'pair');
s = fig_style();  c = fig_palette();
Psel = [10 20];  col = {c.blue, c.red};  mk = {'s', 'o'};  lw = 1.2;  ms = 6;  M = 3;
X = res.Kvec;
lu = res.lu;  if strcmp(variant, 'P4'), lu = lu/M; end
qty = {lu, res.eve};
ylab = {'Ergodic sum rate (bps/Hz)', 'Ergodic wiretap sum rate (bps/Hz)'};
if strcmp(variant, 'P4'), ylab{1} = 'Average ergodic rate per LU (bps/Hz)'; end
ylims = {[0 25], [0 4]};  ytk = {0:5:25, 0:1:4};
if strcmp(variant, 'P1'), ylims{1} = [0 40]; ytk{1} = 0:10:40; end
if strcmp(variant, 'P4'), ylims{1} = [0 25/3]; ytk{1} = 0:2:8; end
MC  = struct('name', 'Monte Carlo', 'color', c.black, 'ls', '-', 'marker', 'none', 'lw', lw);
AP  = struct('name', 'Approximation', 'color', c.black, 'ls', '--', 'marker', 'none', 'lw', lw);
S20 = struct('name', '20 dB', 'color', col{2}, 'ls', '-', 'marker', mk{2}, 'lw', lw, 'ms', ms, 'mfc', 'w');
S10 = struct('name', '10 dB', 'color', col{1}, 'ls', '-', 'marker', mk{1}, 'lw', lw, 'ms', ms, 'mfc', 'w');
full = {};
for j = numel(Psel):-1:1
    full{end+1} = {struct('name', sprintf('Monte Carlo, %d dB', Psel(j)), 'color', col{j}, 'ls', '-', 'marker', mk{j}, 'lw', lw, 'ms', ms, 'mfc', 'w')}; %#ok<AGROW>
    full{end+1} = {struct('name', sprintf('Approximation, %d dB', Psel(j)), 'color', col{j}, 'ls', '--', 'marker', 'none', 'lw', lw)}; %#ok<AGROW>
end
for k = 1:2
    ax = new_figure();
    for j = 1:2
        jj = find(res.Pvec == Psel(j), 1);
        plot_curve(ax, X, qty{k}(:, jj, 2), struct('color', col{j}, 'ls', '--', 'marker', 'none', 'lw', lw));
    end
    for j = 1:2
        jj = find(res.Pvec == Psel(j), 1);
        plot_curve(ax, X, qty{k}(:, jj, 1), struct('color', col{j}, 'ls', '-', 'marker', mk{j}, 'lw', lw, 'ms', ms, 'mfc', 'w'));
    end
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{k}, 'YTick', ytk{k});
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', ylab{k});
    switch variant
        case 'P1'
            if k == 1, place_legend(ax, full, 'ne', 0.05*s.scale, 0.05*s.scale);
            else,      place_legend(ax, full, 'se', 0.05*s.scale, 0.05*s.scale); end
        case {'P2', 'P4'}
            place_legend(ax, {{MC, S20}, {AP, S10}}, 'se', 0.05*s.scale, 0.05*s.scale);
    end
    save_figure(sprintf('%s_%c', variant, 'a' + k - 1));
end
if strcmp(variant, 'P3')                       % legend strip: one row, drawn on an empty panel
    ax = new_figure(2*s.width, 1.2);  set(ax, 'Visible', 'off');
    place_legend(ax, {{MC, AP, S20, S10}}, 'nw', 0, 0);
    save_figure('P3_strip');
end
close all;
end

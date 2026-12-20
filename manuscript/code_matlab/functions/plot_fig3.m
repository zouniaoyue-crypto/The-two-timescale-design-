function plot_fig3(res, Psel, style)
%PLOT_FIG3  Fig. 3 of main.tex (Section III-D): accuracy of the closed-form ergodic rates for
%   random feasible antenna positions, equal LU powers, and the AN power fraction res.anFrac
%   (fig3_accuracy.m). Two panels drawn with the preset 'pair' of fig_style.m, which main.tex
%   places side by side in one column at 0.48\columnwidth (as Fig. 4):
%     file fig3a_accuracy_lu : ergodic sum rate of the LUs (main.tex eq:Rm)
%     file fig3b_accuracy_eve: ergodic wiretap sum rate of Eve (main.tex eq:Re)
%   both versus kappa = kappa_m = kappa_e for the transmit SNRs Psel (default [10 20] dB).
%   Monte Carlo estimates: solid lines with hollow markers; approximations: dashed lines in the
%   same color (10 dB: navy, squares; 20 dB: red, circles). rev-39 (author choice P2): the LUs
%   are panel (a) again, and both panels have the same legend in the lower-right corner.
%   style selects the legend (rev-39, under the author's evaluation):
%     'factorized' (default, option P2): 2 x 2 legend, line styles in black (Monte Carlo,
%                  Approximation) and colors with markers (20 dB, 10 dB);
%     'table'    : table with one row per method and one column per SNR, each cell showing
%                  the line sample of that curve (table_legend.m);
%     'ellipse'  : two-entry legend for the line styles; each SNR pair of curves is enclosed
%                  by an ellipse in its color and labeled with the SNR;
%     'single'   : only 20 dB (red) with a two-entry legend.
if nargin < 2 || isempty(Psel), Psel = [10 20]; end
if nargin < 3 || isempty(style), style = 'factorized'; end
if strcmp(style, 'single'), Psel = 20; end
setenv('MA_FIG_PRESET', 'pair');
cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));
s = fig_style();  c = fig_palette();
lw = 1.2;  ms = 6;                                % line width as in Fig. 4 (plot_fig4a.m, plot_fig4b.m)
X = res.Kvec;
qty   = {res.lu, res.eve};
files = {'fig3a_accuracy_lu', 'fig3b_accuracy_eve'};
ylab  = {'Ergodic sum rate (bps/Hz)', 'Ergodic wiretap sum rate (bps/Hz)'};
ylims = {[0 25], [0 4]};  ytk = {0:5:25, 0:1:4};
xEll  = [5 15];                                   % 'ellipse': kappa (dB) of the ellipses per panel
nP = numel(Psel);
col = cell(1, nP);  mk = cell(1, nP);
for j = 1:nP                                      % 10 dB: navy squares; otherwise red circles
    if Psel(j) == 10, col{j} = c.blue;  mk{j} = 's'; else, col{j} = c.red;  mk{j} = 'o'; end
end
stMC = @(j) struct('name', '', 'color', col{j}, 'ls', '-', 'marker', mk{j}, 'lw', lw, 'ms', ms, 'mfc', 'w');
stAP = @(j) struct('name', '', 'color', col{j}, 'ls', '--', 'marker', 'none', 'lw', lw);
for k = 1:2
    ax = new_figure();
    for j = 1:nP
        jj = find(res.Pvec == Psel(j), 1);
        assert(~isempty(jj), 'plot_fig3: SNR %g dB not in res.Pvec', Psel(j));
        plot_curve(ax, X, qty{k}(:, jj, 2), stAP(j));
    end
    for j = 1:nP
        jj = find(res.Pvec == Psel(j), 1);
        plot_curve(ax, X, qty{k}(:, jj, 1), stMC(j));
    end
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{k}, 'YTick', ytk{k});
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', ylab{k});
    MC = struct('name', 'Monte Carlo', 'color', c.black, 'ls', '-', 'marker', 'none', 'lw', lw);
    AP = struct('name', 'Approximation', 'color', c.black, 'ls', '--', 'marker', 'none', 'lw', lw);
    d = 0.05*s.scale;
    switch style
        case 'factorized'
            [~, o] = sort(Psel, 'descend');            % higher SNR in the first row (upper curves)
            rows = cell(1, nP);
            for r = 1:nP
                sj = stMC(o(r));  sj.name = sprintf('%d dB', Psel(o(r)));
                if r == 1, m = MC; elseif r == 2, m = AP; else, m = []; end
                rows{r} = {m, sj};
            end
            place_legend(ax, rows, 'se', d, d);
        case 'table'
            sty = cell(2, nP);
            for j = 1:nP, sty{1, j} = stMC(j);  sty{2, j} = stAP(j); end
            table_legend(ax, {'Monte Carlo', 'Approximation'}, ...
                         arrayfun(@(P) sprintf('%d dB', P), Psel, 'UniformOutput', false), sty, 'se', d, d);
        case 'ellipse'
            place_legend(ax, {{MC}, {AP}}, 'se', d, d);
            p = get(ax, 'Position');                   % axes size (in), for round ellipses in print
            ux = diff(get(ax, 'XLim'))/p(3);  uy = diff(get(ax, 'YLim'))/p(4);
            [~, top] = max(Psel);
            t = linspace(0, 2*pi, 121);
            for j = 1:nP
                jj = find(res.Pvec == Psel(j), 1);
                yv = [interp1(X, qty{k}(:, jj, 1), xEll(k)), interp1(X, qty{k}(:, jj, 2), xEll(k))];
                yc = mean(yv);  b = abs(diff(yv))/2 + 0.08*s.scale*uy;  a = 0.16*s.scale*ux;
                plot(ax, xEll(k) + a*cos(t), yc + b*sin(t), '-', 'Color', col{j}, 'LineWidth', 0.8);
                if j == top, yl = yc + b + 0.03*s.scale*uy;  va = 'bottom';
                else,        yl = yc - b - 0.03*s.scale*uy;  va = 'top'; end
                text(ax, xEll(k), yl, sprintf('%d dB', Psel(j)), 'Color', col{j}, 'FontName', s.font, ...
                     'FontSize', s.fsLegend, 'HorizontalAlignment', 'center', 'VerticalAlignment', va, ...
                     'Interpreter', s.interp);
            end
        case 'single'
            m1 = stMC(1);  m1.name = 'Monte Carlo';  a1 = stAP(1);  a1.name = 'Approximation';
            place_legend(ax, {{m1}, {a1}}, 'se', d, d);
        otherwise
            error('plot_fig3: unknown legend style %s', style);
    end
    save_figure(files{k});
end
end

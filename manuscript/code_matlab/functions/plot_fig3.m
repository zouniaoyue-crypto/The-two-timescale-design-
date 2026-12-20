function plot_fig3(res, Psel)
%PLOT_FIG3  Fig. 3 of main.tex (Section III-D): accuracy of the closed-form ergodic rates for
%   random feasible antenna positions, equal LU powers, and the AN power fraction res.anFrac
%   (fig3_accuracy.m). Two panels drawn with the preset 'pair' of fig_style.m, which main.tex
%   places side by side in one column at 0.48\columnwidth (as Fig. 4):
%     file fig3a_accuracy_lu : ergodic sum rate of the LUs (main.tex eq:Rm)
%     file fig3b_accuracy_eve: ergodic wiretap sum rate of Eve (main.tex eq:Re)
%   both versus kappa = kappa_m = kappa_e for the transmit SNRs Psel (default [10 20] dB).
%   Monte Carlo estimates: solid lines with hollow markers; approximations: dashed lines in the
%   same color (10 dB: navy, squares; 20 dB: red, circles).
%   rev-40 (author choice L2 without ellipses): each panel has the same two-entry legend for
%   the line styles (Monte Carlo, Approximation) in the lower-right corner, and the SNR of each
%   pair of curves is written next to it in the color of the pair ('P_tot/sigma^2 = 20 dB'
%   above the upper pair, '... = 10 dB' below the lower pair), so that one label covers both
%   the solid and the dashed curve. Each label is centered at kappa = xLab(k) and placed just
%   above (below) the highest (lowest) point of its pair over the width of the label.
if nargin < 2 || isempty(Psel), Psel = [10 20]; end
setenv('MA_FIG_PRESET', 'pair');
cl = onCleanup(@() setenv('MA_FIG_PRESET', ''));
s = fig_style();  c = fig_palette();
lw = 1.2;  ms = 6;                                % line width as in Fig. 4 (plot_fig4a.m, plot_fig4b.m)
X = res.Kvec;
qty   = {res.lu, res.eve};
files = {'fig3a_accuracy_lu', 'fig3b_accuracy_eve'};
ylab  = {'Ergodic sum rate (bps/Hz)', 'Ergodic wiretap sum rate (bps/Hz)'};
ylims = {[0 25], [0 4]};  ytk = {0:5:25, 0:1:4};
xLab  = [7.5 10];                                 % kappa (dB) at which the SNR labels are centered
nP = numel(Psel);
col = cell(1, nP);  mk = cell(1, nP);
for j = 1:nP                                      % 10 dB: navy squares; otherwise red circles
    if Psel(j) == 10, col{j} = c.blue;  mk{j} = 's'; else, col{j} = c.red;  mk{j} = 'o'; end
end
MC = struct('name', 'Monte Carlo', 'color', c.black, 'ls', '-', 'marker', 'none', 'lw', lw);
AP = struct('name', 'Approximation', 'color', c.black, 'ls', '--', 'marker', 'none', 'lw', lw);
for k = 1:2
    ax = new_figure();
    jj = zeros(1, nP);
    for j = 1:nP
        jj(j) = find(res.Pvec == Psel(j), 1);
        plot_curve(ax, X, qty{k}(:, jj(j), 2), struct('color', col{j}, 'ls', '--', 'marker', 'none', 'lw', lw));
    end
    for j = 1:nP
        plot_curve(ax, X, qty{k}(:, jj(j), 1), struct('color', col{j}, 'ls', '-', 'marker', mk{j}, ...
                   'lw', lw, 'ms', ms, 'mfc', 'w'));
    end
    set(ax, 'XLim', [X(1) X(end)], 'XTick', X, 'YLim', ylims{k}, 'YTick', ytk{k});
    label_axes(ax, 'Rician factor {\it\kappa} (dB)', ylab{k});
    place_legend(ax, {{MC}, {AP}}, 'se', 0.05*s.scale, 0.05*s.scale);
    p = get(ax, 'Position');                      % axes size (in), to convert label sizes
    ux = diff(get(ax, 'XLim'))/p(3);  uy = diff(get(ax, 'YLim'))/p(4);
    for j = 1:nP
        lab = ['{\itP}_{tot}/{\it\sigma}^2 = ' num2str(Psel(j)) ' dB'];
        w = text_width(lab, s.fsLegend)*ux;       % label width in kappa units
        xs = linspace(xLab(k) - w/2, xLab(k) + w/2, 60);
        ys = [interp1(X, qty{k}(:, jj(j), 1), xs), interp1(X, qty{k}(:, jj(j), 2), xs)];
        if Psel(j) == max(Psel), y = max(ys) + 0.06*s.scale*uy;  va = 'bottom';
        else,                    y = min(ys) - 0.06*s.scale*uy;  va = 'top'; end
        text(ax, xLab(k), y, lab, 'Color', col{j}, 'FontName', s.font, 'FontSize', s.fsLegend, ...
             'HorizontalAlignment', 'center', 'VerticalAlignment', va, 'Interpreter', s.interp);
    end
    save_figure(files{k});
end
end

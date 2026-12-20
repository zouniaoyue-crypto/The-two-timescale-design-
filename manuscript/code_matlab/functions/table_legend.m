function pos = table_legend(ax, rowNames, colNames, styles, where, dx, dy)
%TABLE_LEGEND  Legend arranged as a table (rev-39, option for Fig. 3): one row per entry of
%   rowNames (e.g., Monte Carlo and Approximation), one column per entry of colNames (e.g.,
%   the transmit SNRs) with the column names as a header row, and in each cell the line
%   sample of styles{r, c} (struct with the fields color, ls, marker, lw and optionally ms,
%   mfc), centered under its header, so that every curve is identified by its row and column.
%   Drawn like manual_legend.m in an invisible overlay axes in inches, so that MATLAB and
%   Octave give the same layout; where ('nw', 'ne', 'sw', 'se'), dx, dy as in place_legend.m.
s = fig_style();
if nargin < 5 || isempty(where), where = 'se'; end
if nargin < 6 || isempty(dx), dx = 0.05*s.scale; end
if nargin < 7 || isempty(dy), dy = 0.05*s.scale; end
fig = get(ax, 'Parent');
pad = 0.06*s.scale;  gap = s.legGap;  tok = s.legTok;
nr = numel(rowNames);  nc = numel(colNames);
wRow = max(cellfun(@(t) text_width(t, s.fsLegend), rowNames));
wCol = max(tok, cellfun(@(t) text_width(t, s.fsLegend), colNames));
width = pad + wRow + sum(gap + wCol) + pad;
height = (nr + 1)*s.legRow + pad;
p = get(ax, 'Position');                          % axes position (in)
switch where(2)
    case 'w', x = p(1) + dx;
    case 'e', x = p(1) + p(3) - dx - width;
    otherwise, x = p(1) + (p(3) - width)/2 + dx;
end
if where(1) == 'n', y = p(2) + p(4) - dy - height; else, y = p(2) + dy; end
pos = [x, y, width, height];
fp = get(fig, 'Position');  W = fp(3);  H = fp(4);
lax = axes('Parent', fig, 'Units', 'inches', 'Position', [0 0 W H], 'Visible', 'off', ...
           'XLim', [0 W], 'YLim', [0 H], 'Tag', 'maLegendOverlay');
hold(lax, 'on');
rectangle('Parent', lax, 'Position', pos, 'EdgeColor', s.legEdge, 'LineWidth', s.axLw, 'FaceColor', 'w');
yRow = pos(2) + pos(4)/2 + nr*s.legRow/2 - (0:nr)*s.legRow;   % centers of the header and the rows
xc = pos(1) + pad + wRow + cumsum(gap + wCol) - wCol/2;        % centers of the columns
yb = @(yy) yy - 0.33*s.fsLegend/72;                            % baseline (as in manual_legend.m)
for c = 1:nc
    text(xc(c), yb(yRow(1)), colNames{c}, 'Parent', lax, 'HorizontalAlignment', 'center', ...
         'FontName', s.font, 'FontSize', s.fsLegend, 'Color', s.text, 'VerticalAlignment', 'baseline', ...
         'Interpreter', s.interp);
end
for r = 1:nr
    text(pos(1) + pad, yb(yRow(r + 1)), rowNames{r}, 'Parent', lax, 'HorizontalAlignment', 'left', ...
         'FontName', s.font, 'FontSize', s.fsLegend, 'Color', s.text, 'VerticalAlignment', 'baseline', ...
         'Interpreter', s.interp);
    for c = 1:nc
        it = styles{r, c};
        [lw, mfc, ms] = curve_style(it, s);
        if ~strcmp(it.ls, 'none')
            plot(lax, xc(c) + tok*[-0.5 0.5], yRow(r + 1)*[1 1], 'LineStyle', it.ls, 'Color', it.color, 'LineWidth', lw);
        end
        if ~strcmp(it.marker, 'none')
            plot(lax, xc(c), yRow(r + 1), 'LineStyle', 'none', 'Marker', it.marker, 'Color', it.color, ...
                 'MarkerSize', ms, 'LineWidth', lw, 'MarkerFaceColor', mfc, 'MarkerEdgeColor', it.color);
        end
    end
end
k = findall(lax);                                 % the overlay passes mouse clicks to the data axes
for j = 1:numel(k)
    try, set(k(j), 'HitTest', 'off', 'PickableParts', 'none'); catch, end %#ok<CTCH>
end
try, disableDefaultInteractivity(lax); catch, end %#ok<CTCH>   MATLAB R2019a+
try, set(get(lax, 'Toolbar'), 'Visible', 'off'); catch, end %#ok<CTCH>   MATLAB R2018b+
set(fig, 'CurrentAxes', ax);                      % gca returns the data axes, not the legend overlay
end

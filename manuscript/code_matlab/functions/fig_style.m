function s = fig_style()
%FIG_STYLE  Common style of all figures, following the IEEE Author Center guidelines for
%   journal graphics: every panel is exported at the final size of one IEEE column
%   (3.5 in wide; two-column figures place two such panels side by side within the
%   7.16-in text width) and included with \includegraphics[width=\columnwidth], so that
%   all text appears at its nominal size in the article. Tick and axis labels are 9 pt
%   (IEEE: "approximately 9-10 point when viewed at full size"); legends and in-plot
%   labels are 8 pt with compact rows, so that the legends, which are drawn inside the
%   axes in two columns in all figures, cover less of the curves. Font: Times (Liberation
%   Serif, which is metric-compatible, is used when Times New Roman is not installed). Raster output: 600 dpi (IEEE: > 600 dpi for
%   line art); MATLAB additionally exports vector PDF/EPS with embedded fonts.
%   Every series has its own color, marker, and line style, so that the figures remain
%   readable in grayscale.
s.width     = 3.5;                 % inches (one IEEE column)
s.height    = 2.75;                % inches (rev-34: aspect ratio 1.27, plotting area
                                   % 2.90 x 2.23 in; Octave's qt toolkit does not render
                                   % figures lower than about 2.4 in correctly)
s.font      = 'Times New Roman';
% Optional family override for headless renderers; numerical data are unchanged.
plotFont = getenv('MA_PLOT_FONT');
if ~isempty(plotFont), s.font = plotFont; end
s.fsTick    = 9;                   % tick labels
s.fsLabel   = 9;                   % axis labels
s.fsLegend  = 8;                   % legends and in-plot labels
s.lw        = 1.0;                 % default line width of the curves (pt)
s.ms        = 5.5;                   % marker size (hollow markers)
s.squareScale = 4.5/5.5;            % rev-35d: square markers one size smaller (4.5 pt), since they
                                   % look larger than triangles and circles of the same size
s.axLw      = 0.5;                 % axes and legend box line width (pt)
s.gridAlpha = 1;                   % grid drawn in a light gray (s.gridColor)
s.gridColor = [225 226 227]/255;    % faint solid grid
s.legEdge   = [0 0 0];             % legend box color (rev-35a: pure black, was #4C4D4E)
s.edge      = [0 0 0];             % axes lines, ticks and tick labels (rev-35a: pure black, was
                                   % #4C4D4E, which MATLAB also applies to the tick labels and
                                   % axis labels, so that they looked gray next to the black
                                   % legend text)
s.text      = [0 0 0];             % axis labels, legend text and in-plot labels
s.margins   = [0.48 0.44 0.12 0.08];   % axes margins [left bottom right top] (in)
s.legRow    = 0.15;                % legend row height (in)
s.legTok    = 0.22;                % length of the line samples in legends (in)
s.legGap    = 0.10;                % horizontal gap between legend columns (in)
% Optional preset (rev-32c), off by default and not used by main.tex (Fig. 3 uses the preset
% 'fig3' below since rev-35d): MA_FIG_PRESET = 'compact' gives panels for two
% subfigures side by side within one column (final size 1.72 x 1.6 in, 7-pt text). Since
% Octave's qt toolkit does not render figures lower than about 2.4 in correctly, such a panel
% is drawn at s.scale = 2 times its final size (all lengths, fonts, lines and markers scaled)
% and included at half the drawn width, e.g., \includegraphics[width=0.49\columnwidth].
% Preset 'fig3' (rev-35d, author's choice O2; plot_fig4a.m and plot_fig4b.m): the 3.5-in panels of
% Fig. 3, which main.tex places side by side at 0.48\columnwidth, with text enlarged for that
% reduction (13.5-pt ticks and labels and 12-pt legend, i.e., 6.5 and 5.8 pt in print, instead of
% 9/8 pt, i.e., 4.4/3.9 pt) and a taller panel (3.2 in) so that the full axis labels and the legends
% inside the panels fit; lines and markers are set in the plot functions (as before).
s.scale = 1;
preset = getenv('MA_FIG_PRESET');
if strcmpi(preset, 'fig3')
    k = 12/8;  s.scale = k;                      % legend paddings relative to the 8-pt legend
    s.height = 3.2;
    s.fsTick = 13.5;  s.fsLabel = 13.5;  s.fsLegend = 12;
    s.margins = [0.55 0.62 0.16 0.12];
    s.legRow = 1.3*s.fsLegend/72;  s.legTok = 0.22*k;  s.legGap = 0.10*k;
elseif strcmpi(preset, 'compact')
    k = 2;  s.scale = k;
    s.width = k*1.72;  s.height = k*1.60;
    s.fsTick = k*7;  s.fsLabel = k*7;  s.fsLegend = k*7;
    s.lw = k*0.9;  s.ms = k*3.4;  s.axLw = k*0.4;
    s.margins = k*[0.36 0.32 0.09 0.05];
    s.legRow = k*0.12;  s.legTok = k*0.17;  s.legGap = k*0.08;
end
end

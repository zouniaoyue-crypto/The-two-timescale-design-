function s = fig_style_base()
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
% Optional preset (rev-32c), off by default and not used by main.tex (since rev-34, Fig. 3 is a
% two-column figure with full-size panels, like Figs. 4 and 5): MA_FIG_PRESET = 'compact' gives panels for two
% subfigures side by side within one column (final size 1.72 x 1.6 in, 7-pt text). Since
% Octave's qt toolkit does not render figures lower than about 2.4 in correctly, such a panel
% is drawn at s.scale = 2 times its final size (all lengths, fonts, lines and markers scaled)
% and included at half the drawn width, e.g., \includegraphics[width=0.49\columnwidth].
% Preset 'column' (rev-35b; plot_fig4_column.m): Fig. 3 for one column, i.e., panels (a) and (b)
% side by side, each at its final size of 0.48\columnwidth (1.68 x 1.75 in, leaving a 0.14-in gap
% between the two-line subcaptions) with 8-pt text, the size of the captions, instead of a 3.5-in
% panel reduced to 49% (about 4.4-pt text in rev-32/33), and one legend strip for both panels.
% Also drawn at s.scale = 2 times the final size.
s.scale = 1;
preset = getenv('MA_FIG_PRESET');
if strcmpi(preset, 'column')
    k = 2;  s.scale = k;
    s.width = k*1.68;  s.height = k*1.75;
    s.fsTick = k*8;  s.fsLabel = k*8;  s.fsLegend = k*8;
    s.lw = k*1.0;  s.ms = k*3.6;  s.axLw = k*0.5;
    s.margins = k*[0.36 0.32 0.08 0.06];
    s.legRow = k*0.14;  s.legTok = k*0.22;  s.legGap = k*0.16;
elseif strcmpi(preset, 'compact')
    k = 2;  s.scale = k;
    s.width = k*1.72;  s.height = k*1.60;
    s.fsTick = k*7;  s.fsLabel = k*7;  s.fsLegend = k*7;
    s.lw = k*0.9;  s.ms = k*3.4;  s.axLw = k*0.4;
    s.margins = k*[0.36 0.32 0.09 0.05];
    s.legRow = k*0.12;  s.legTok = k*0.17;  s.legGap = k*0.08;
end
end

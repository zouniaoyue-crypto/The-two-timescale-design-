function save_figure(name, fig)
%SAVE_FIGURE  Exports a figure to results/<name>.{pdf,eps,png,fig} (MATLAB) or
%   results/<name>.png (Octave) at its design size (fig_style.m; e.g., 3.5 x 2.75 in), and
%   then releases the figure for interactive use.
%   Design size: if the window was resized, its size is first restored to the size stored by
%   new_figure.m (application data 'maFigSize'), so that the exported files always have the
%   design size and all text has its nominal size in the article. MATLAB uses print with the
%   paper size of the figure (vector PDF and EPS with embedded fonts, 600-dpi PNG, exactly
%   3.5 in wide), since exportgraphics crops the white margins and thereby changes the
%   scale at which main.tex includes the figure. main.tex picks the .pdf first.
%   Octave writes only a 600-dpi PNG (its vector export lays out the text on a 96-dpi pixel
%   grid, which shrinks or drops word spaces, and its legend keys do not scale). Run Octave
%   with the qt toolkit, e.g., xvfb-run -a octave --no-gui --eval replot_all
%   Release (rev-35a): after the export, all axes switch to normalized units, so that the
%   content follows the window when it is resized for inspection; the .fig file is saved in
%   this state. To export again after editing a figure interactively, e.g., after changing
%   axis limits or line widths, call save_figure(name) (or save_figure(name, fig)): the
%   design size is restored before the export. File > Save As also uses the design size.
if nargin < 2, fig = gcf; end
f = fullfile(results_dir(), name);
sz = [];
try, sz = getappdata(fig, 'maFigSize'); catch, end %#ok<CTCH>
if ~isempty(sz)                                   % restore the design size
    set(fig, 'Units', 'inches');
    p = get(fig, 'Position');
    if any(abs(p(3:4) - sz(:).') > 1e-3), set(fig, 'Position', [p(1:2), sz(:).']); end
end
lo = findall(fig, 'Tag', 'maLegendOverlay');      % legend overlays visible while printing
set(lo, 'HandleVisibility', 'on');
drawnow;
if exist('OCTAVE_VERSION', 'builtin')
    print(fig, [f '.png'], '-dpng', '-r600');
    % Octave records 72 dpi in the PNG header; record the true 600 dpi (3.5 in wide), so
    % that the resolution is read correctly, e.g., by the IEEE graphics checker, and drop
    % the ancillary chunks (color, background, text, and time chunks), which carry no image
    % data, so that each PNG holds only the pixels and the resolution and is identical
    % between identical runs. Needs ImageMagick; the pixels are unchanged, and the step is
    % skipped if ImageMagick is missing.
    system(sprintf(['convert "%s.png" -define png:exclude-chunk=bKGD,cHRM,gAMA,iCCP,sRGB,tIME,tEXt,zTXt,iTXt,date ' ...
                    '-units PixelsPerInch -density 600 "%s.png" 2>/dev/null'], f, f));
else
    vector_print(fig, [f '.pdf'], '-dpdf');
    vector_print(fig, [f '.eps'], '-depsc');
    print(fig, [f '.png'], '-dpng', '-r600');
end
release_figure(fig);
if ~exist('OCTAVE_VERSION', 'builtin'), savefig(fig, [f '.fig']); end
end

function vector_print(fig, file, fmt)
% '-vector' since MATLAB R2022a; '-painters' in earlier releases
try
    print(fig, file, fmt, '-vector');
catch
    print(fig, file, fmt, '-painters');
end
end

function release_figure(fig)
% all axes (including the legend overlay of manual_legend.m) in normalized units, so that
% the content scales with the window; the overlay is then hidden from gca and findobj
ax = findall(fig, 'Type', 'axes');
for k = 1:numel(ax)
    set(ax(k), 'Units', 'normalized');
end
set(findall(fig, 'Tag', 'maLegendOverlay'), 'HandleVisibility', 'off');
end

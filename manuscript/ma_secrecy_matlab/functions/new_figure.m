function ax = new_figure(width, height)
%NEW_FIGURE  Opens a figure of the given size (inches, default: one IEEE column, fig_style.m)
%   and returns styled axes with fixed margins (s.margins), so that all figures share the
%   same layout and no label is clipped. The axes are laid out in inches at this design size;
%   save_figure.m exports at the design size and then switches all axes to normalized units,
%   so that the content follows the window when it is resized (rev-35a).
%   rev-35a: in MATLAB, the figure has the standard menu bar and toolbar (File > Save As,
%   Export Setup, zoom, pan, data tips, property editor) and can be resized freely; the
%   design size is stored in the application data 'maFigSize' and restored by save_figure.m.
%   In Octave, menu bar and toolbar stay off, because the qt toolkit shifts the canvas of
%   some figures otherwise.
s = fig_style();
if nargin < 1 || isempty(width),  width  = s.width;  end
if nargin < 2 || isempty(height), height = s.height; end
if exist('OCTAVE_VERSION', 'builtin')
    bars = {'MenuBar', 'none', 'ToolBar', 'none'};
else
    bars = {'MenuBar', 'figure', 'ToolBar', 'auto', 'Resize', 'on'};
end
f = figure('Color', 'w', 'Units', 'inches', 'Position', [1 1 width height], bars{:});
set(f, 'PaperUnits', 'inches', 'PaperPosition', [0 0 width height], 'PaperSize', [width height], ...
       'PaperPositionMode', 'manual');           % File > Save As and print use the design size
setappdata(f, 'maFigSize', [width height]);
m = s.margins;                                            % [left bottom right top] (in)
ax = axes('Parent', f, 'Units', 'inches', ...
          'Position', [m(1), m(2), width - m(1) - m(3), height - m(2) - m(4)]);
style_axes(ax);
end

function label_axes(ax, xl, yl)
%LABEL_AXES  Axis labels with the common font (TeX markup, e.g. '{\itP}_{tot}').
%   rev-37: all text of all figures (tick labels, axis labels, legends, in-plot labels) uses
%   the TeX interpreter and the Times font of fig_style.m, set explicitly so that a different
%   default interpreter (e.g., groot 'DefaultTextInterpreter' = 'latex') does not mix fonts.
s = fig_style();
if ~isempty(xl), xlabel(ax, xl, 'FontName', s.font, 'FontSize', s.fsLabel, 'Color', s.text, 'Interpreter', s.interp); end
if ~isempty(yl), ylabel(ax, yl, 'FontName', s.font, 'FontSize', s.fsLabel, 'Color', s.text, 'Interpreter', s.interp); end
end

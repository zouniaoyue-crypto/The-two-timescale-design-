function s = fig_style()
%FIG_STYLE  (rev-35c scratch preview) repository style, with fields overridden by the global
%   struct PREV_STYLE when it is set (preview code only; not in the repository).
global PREV_STYLE
s = fig_style_base();
if ~isempty(PREV_STYLE)
    f = fieldnames(PREV_STYLE);
    for i = 1:numel(f), s.(f{i}) = PREV_STYLE.(f{i}); end
end
end

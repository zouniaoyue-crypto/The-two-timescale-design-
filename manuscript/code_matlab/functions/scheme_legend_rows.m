function rows = scheme_legend_rows(keys)
%SCHEME_LEGEND_ROWS  Legend rows of Figs. 5-9 of main.tex (rev-38, option L4) for place_legend.m:
%   two columns grouped by array type, the MA schemes (keys starting with 'MA_': proposed design,
%   isotropic-AN MA, rate-oriented MA) in the left column and the fixed arrays (AS, FPA) in the
%   right column, each in the order of keys (main_schemes.m). The shorter column is padded with
%   empty entries. If one of the two groups is empty, the legend has one column.
items = cellfun(@scheme_style, keys, 'UniformOutput', false);
isMA = strncmp(keys, 'MA_', 3);
L = items(isMA);  R = items(~isMA);
if isempty(L) || isempty(R)
    rows = legend_rows(items, 1);
    return;
end
nr = max(numel(L), numel(R));
rows = cell(1, nr);
for r = 1:nr
    rows{r} = cell(1, 2);
    if r <= numel(L), rows{r}{1} = L{r}; else, rows{r}{1} = []; end
    if r <= numel(R), rows{r}{2} = R{r}; else, rows{r}{2} = []; end
end
end

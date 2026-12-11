function C = prev_cands()
%PREV_CANDS  rev-35a style candidates (scratch preview code, not in the repository).
%   Each candidate: name, and per scheme (order: proposed, MA with isotropic AN,
%   rate-oriented MA, FPA) color, line style, line width, marker, marker face ('w' hollow,
%   'c' filled in the curve color); star: style of the optimized-q* marker of Fig. 6.
h = @(x) [hex2dec(x(1:2)) hex2dec(x(3:4)) hex2dec(x(5:6))]/255;
mk = @(col, ls, lw, m, f) struct('color', col, 'ls', ls, 'lw', lw, 'marker', m, 'fill', f);
% C1: refined current (same hues and line-style families; heavier lines, filled proposed)
C(1).name = 'C1 refined current';
C(1).st = {mk(h('ED1C24'), '-', 1.6, '^', 'c'), mk(h('B94D9D'), '-.', 1.2, 's', 'w'), ...
           mk(h('2151A3'), '--', 1.2, 'v', 'w'), mk(h('231F20'), ':', 1.2, 'o', 'w')};
% C2: all solid, shape-coded (red / teal / navy / black; lightness 47 / 62 / 32 / 0, so that the
% curves also differ in grayscale; robust for color-vision deficiencies)
C(2).name = 'C2 all solid, shape-coded';
C(2).st = {mk(h('D62728'), '-', 1.6, '^', 'c'), mk(h('27A69A'), '-', 1.2, 's', 'w'), ...
           mk(h('1D4A8C'), '-', 1.2, 'v', 'w'), mk(h('000000'), '-', 1.2, 'o', 'w')};
% C3: proposed solid, benchmarks dashed (Okabe-Ito colors)
C(3).name = 'C3 proposed solid, benchmarks dashed';
C(3).st = {mk(h('D55E00'), '-', 1.6, '^', 'c'), mk(h('CC79A7'), '--', 1.2, 's', 'w'), ...
           mk(h('0072B2'), '--', 1.2, 'v', 'w'), mk(h('000000'), '--', 1.2, 'o', 'w')};
% C4: red accent, black benchmarks coded by line style and marker
C(4).name = 'C4 red accent, black benchmarks';
C(4).st = {mk(h('D62728'), '-', 1.6, '^', 'c'), mk(h('000000'), '-.', 1.1, 's', 'w'), ...
           mk(h('000000'), '--', 1.1, 'v', 'w'), mk(h('000000'), ':', 1.1, 'o', 'w')};
end

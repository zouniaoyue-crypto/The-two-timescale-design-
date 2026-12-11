function c = fig_palette()
%FIG_PALETTE  Colors of all figures (rev-30). The four series colors of main.tex follow the
%   vector figures of reference [24] of main.tex (ZhangICC2026): red #ED1C24, navy #2151A3,
%   near-black #231F20, and magenta #B94D9D. Each color is paired with one line style and
%   one hollow marker (scheme_style.m), as in [24], so that every curve stays distinguishable
%   in grayscale print: proposed design (red, solid, triangle up), rate-oriented MA (navy,
%   dashed, triangle down), FPA (near-black, dotted, circle), MA with isotropic AN (magenta,
%   dash-dotted, square). In Fig. 4 the LUs are navy and Eve is red; in Fig. 3 the transmit
%   SNRs of 10 and 20 dB are navy and red. Teal, ochre, purple, and dark gray are used only
%   by the supplementary scripts, which are not in main.tex.
c.red    = hex('ED1C24');     % proposed design, Eve (Fig. 4), 20 dB (Fig. 3)
c.blue   = hex('2151A3');     % navy: rate-oriented MA, LUs (Fig. 4), 10 dB (Fig. 3)
c.magenta = hex('FF00FF');    % rev-35c preview: standard magenta (MATLAB 'm')
c.teal   = hex('2A9D8F');     % FPA with steered AN (APS, AS in the supplementary scripts)
c.ochre  = hex('C7852B');     % supplementary scripts only (Eve-nulling MA, sparse FPA)
c.gray   = hex('231F20');     % near-black: FPA, legend samples of Fig. 3
c.black  = [0 0 0];           % marker edges and the legend star (Fig. 6)
c.purple = hex('7B5EA7');     % supplementary only: equal power, optimized alpha
c.dark   = [0.23 0.23 0.23];  % supplementary only: equal power, alpha = 0.5
end

function rgb = hex(h)
rgb = [hex2dec(h(1:2)) hex2dec(h(3:4)) hex2dec(h(5:6))]/255;
end

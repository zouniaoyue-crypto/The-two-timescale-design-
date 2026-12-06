#!/bin/bash
# Assemble candidate comparison sheets (scratch; ImageMagick).
set -e
cd "$(dirname "$0")"
title() {  # title in.png out.png "text"
  convert "$1" -gravity north -splice 0x60 -font Liberation-Serif-Bold -pointsize 30 -annotate +0+12 "$3" "$2"
}
sp() { convert -size ${1}x10 xc:white "$2"; }
sp 40 _sp.png
# (a) options
title cand_a3.png _a3.png "(a-i) 3 curves: current plan"
title cand_a4.png _a4.png "(a-ii) 4 curves: + MM only, N = 12"
convert _a3.png _sp.png _a4.png +append -bordercolor white -border 20 sheet_a_options.png
# (b) options, 2 x 3
title cand_b1.png _b1.png "(b1) Previous plan: N = 8, three variants"
title cand_b2.png _b2.png "(b2) Your idea: N = 8, 12, lambda/2 to lambda/32"
title cand_b3.png _b3.png "(b3) Your idea + coarse grids (recommended)"
title cand_b4.png _b4.png "(b4) b3 + grid search only"
title cand_b5.png _b5.png "(b5) b3 normalized to lambda/32"
title cand_b6.png _b6.png "(b6) N = 8 only, zoomed (D3 as confirmed)"
convert _b1.png _sp.png _b2.png _sp.png _b3.png +append _r1.png
convert _b4.png _sp.png _b5.png _sp.png _b6.png +append _r2.png
convert _r1.png \( -size 10x40 xc:white \) _r2.png -append -bordercolor white -border 20 sheet_b_options.png
# recommended pair at figure* width with subcaptions
cap() { convert "$1" -gravity south -splice 0x64 -font Liberation-Serif -pointsize 32 -annotate +0+10 "$3" "$2"; }
cap cand_a4.png _ca.png "(a) Objective value versus the number of iterations"
cap cand_b3.png _cb.png "(b) Converged objective value versus the number of grid points"
convert _ca.png _sp.png _cb.png +append -bordercolor white -border 20 sheet_recommended_pair.png
rm -f _*.png
identify sheet_*.png

import re, subprocess, sys
def fill(pdf):
    n = int(re.search(r'Pages:\s+(\d+)', subprocess.run(['pdfinfo', pdf], capture_output=True, text=True).stdout).group(1))
    out = subprocess.run(['pdftotext', '-f', str(n), '-l', str(n), '-bbox', pdf, '-'], capture_output=True, text=True).stdout
    H = float(re.search(r'<page width="([\d.]+)" height="([\d.]+)"', out).group(2))
    W = float(re.search(r'<page width="([\d.]+)"', out).group(1))
    words = [(float(a), float(b), float(c), float(d)) for a, b, c, d in re.findall(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)"', out)]
    top, bot = 0.075*H, 0.94*H          # text block of IEEEtran journal (approx.)
    cols = [[w for w in words if w[2] < W/2 and w[1] > top], [w for w in words if w[0] > W/2 and w[1] > top]]
    f = [((max(w[3] for w in c) - top)/(bot - top)) if c else 0.0 for c in cols]
    return n, f
for v in sys.argv[1:]:
    n, f = fill(v + '.pdf')
    print(f'{v}: {n} pages; last page column fill {f[0]:.2f} / {f[1]:.2f}  -> about {n - 1 + (f[0] + f[1])/2:.2f} pages')

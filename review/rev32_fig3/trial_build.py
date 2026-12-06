"""Trial builds of the manuscript with the redesigned Fig. 3 (scratch; main.tex is not modified).

Creates copies of main.tex in this folder with absolute paths, replaces the Fig. 3 environment
by option D (figure*, two one-column panels) or S1 (one column, compact panels with a shared
legend), replaces the convergence paragraph of Sec. V-B by the draft text, compiles each copy
twice, and reports the number of pages and the pages of Figs. 3 and 4.
"""
import os
import re
import subprocess

MS = '/home/user/The-two-timescale-design-/manuscript'
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(MS, 'main.tex'), encoding='utf-8').read()
src = src.replace(r'\graphicspath{{ma_secrecy_matlab/results/}}',
                  r'\graphicspath{{' + MS + '/ma_secrecy_matlab/results/}}')
src = src.replace(r'\input{notation}', r'\input{' + MS + '/notation}')

old_fig = src[src.index(r'\begin{figure}[t]' + '\n\\centering\n\\includegraphics[width=\\columnwidth]{fig4_convergence}'):]
old_fig = old_fig[:old_fig.index(r'\end{figure}') + len(r'\end{figure}')]
assert r'\label{fig:conv}' in old_fig

cap = (r'\caption{Convergence of Algorithm~\ref{alg:ao} and impact of the grid resolution in Stage~1 for '
       r'$\Ptot/\sigma^2=20$~dB.}' '\n' r'\label{fig:conv}')
fig = {
    'D': '\\begin{figure*}[t]\n\\centering\n'
         '\\subfloat[Objective value versus the number of iterations]{\\includegraphics[width=\\columnwidth]{fig4a_convergence}}\\hfil\n'
         '\\subfloat[Converged objective value versus the number of grid points]{\\includegraphics[width=\\columnwidth]{fig4b_grid}}\n'
         + cap + '\n\\end{figure*}',
    'S3': '\\begin{figure}[t]\n\\centering\n'
          '\\subfloat[Objective value versus the number of iterations]{\\includegraphics[width=\\columnwidth]{fig4a_convergence}}\\\\\n'
          '\\subfloat[Converged objective value versus the number of grid points]{\\includegraphics[width=\\columnwidth]{fig4b_grid}}\n'
          + cap + '\n\\end{figure}',
    'S1': '\\begin{figure}[t]\n\\centering\n'
          '\\includegraphics[width=0.66\\columnwidth]{fig4ab_legend_sc}\\\\[-2pt]\n'
          '\\subfloat[Convergence]{\\includegraphics[width=0.49\\columnwidth]{fig4a_convergence_sc}}\\hfil\n'
          '\\subfloat[Grid resolution]{\\includegraphics[width=0.49\\columnwidth]{fig4b_grid_sc}}\n'
          + cap + '\n\\end{figure}',
}

par_start = src.index(r'Fig.~\ref{fig:conv} shows the objective value of (P3)')
par_end = src.index('\n', par_start)
draft = (
    r"Fig.~\ref{fig:conv}(a) shows the objective value of (P3) versus the number of iterations of Algorithm~\ref{alg:ao} for $\Ptot/\sigma^2=20$~dB. "
    r"For both $N=8$ and $N=12$, the objective value averaged over the AoD realizations increases monotonically and attains more than $90\%$ of its total increase in the first iteration, "
    r"because the grid search in Stage~1 moves each MA directly to the best feasible grid point. With $\epsilon=10^{-4}$, Algorithm~\ref{alg:ao} terminates after about $10$ iterations on average. "
    r"In contrast, the MM-only variant, obtained by Algorithm~\ref{alg:ao} without the grid search, increases more slowly and remains $0.84$ and $0.58$~bps/Hz lower after $20$ iterations for $N=8$ and $N=12$, respectively, "
    r"because the MM updates stop at a nearby local maximum." "\n\n"
    r"Fig.~\ref{fig:conv}(b) shows the converged objective value versus the number of grid points $|\mathcal G|$ in Stage~1, where the grid spacing decreases from $2\lambda$ to $\lambda/32$ and the horizontal lines indicate the MM-only variant. "
    r"Even the $3\times3$ grid with the spacing $2\lambda$ yields a higher objective value than the MM-only variant, and the objective value increases with $|\mathcal G|$ until the spacing reaches $\lambda/4$, "
    r"which samples each period of the phases in~\eqref{eq:corrLU} and~\eqref{eq:corrEve} at least twice. "
    r"For spacings between $\lambda/4$ and $\lambda/32$, the objective value changes by less than $0.02$~bps/Hz for both $N=8$ and $N=12$. "
    r"Although a coarser grid reduces the complexity of Stage~1, which grows linearly with $|\mathcal G|$, it requires more AO iterations, e.g., about $13$ and $22$ for the spacing $2\lambda$ compared with about $10$ for $\lambda/10$, and attains a lower objective value. "
    r"Hence, any spacing of at most $\lambda/4$ attains the saturated objective value, and the spacing $\lambda/10$ adopted in this section is a conservative choice."
)

for key, env in fig.items():
    t = src.replace(old_fig, env).replace(src[par_start:par_end], draft)
    name = f'trial_{key}'
    open(os.path.join(HERE, name + '.tex'), 'w', encoding='utf-8').write(t)
    for _ in range(2):
        subprocess.run(['pdflatex', '-interaction=nonstopmode', name + '.tex'], cwd=HERE,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    log = open(os.path.join(HERE, name + '.log'), encoding='latin-1').read()
    pages = re.search(r'Output written on .*?\((\d+) pages', log)
    errs = len(re.findall(r'^!', log, re.M))
    over = len(re.findall(r'Overfull', log))
    txt = subprocess.run(['pdftotext', '-layout', name + '.pdf', '-'], cwd=HERE, capture_output=True, text=True).stdout.split('\f')
    p3 = [i + 1 for i, p in enumerate(txt) if 'impact of the grid resolution' in p]
    p4 = [i + 1 for i, p in enumerate(txt) if 'Accuracy of the approximations' in p]
    print(f'{key}: pages {pages.group(1) if pages else "?"}, errors {errs}, overfull {over}, Fig. 3 on page {p3}, Fig. 4 on page {p4}')

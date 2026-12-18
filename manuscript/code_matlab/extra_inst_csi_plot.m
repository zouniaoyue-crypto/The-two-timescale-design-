function T = extra_inst_csi_plot()
%EXTRA_INST_CSI_PLOT  Candidate figure for review item V-13 (rev-23; not in main.tex):
%   ESSR versus the transmit SNR of the ideal instantaneous-CSI MA design (upper bound)
%   and of the proposed two-timescale design, from results/extra_inst_csi_{a,b,c,d}.mat
%   (extra_inst_csi.m, drops 1-20 of Fig. 5). The rate-oriented MA and the FPA of
%   Fig. 5(a) (i.i.d. NLoS model) on the same drops are shown for reference.
%   Writes results/extra_inst_csi.png and returns the plotted values in the table T
%   (columns: SNR, upper bound, proposed (correlated), proposed (i.i.d.), rate-oriented
%   MA, FPA, AN power fraction of the upper bound, mean MA displacement per CI).
%   Run with the qt toolkit: xvfb-run -a octave --no-gui --eval extra_inst_csi_plot
addpath('functions');
tags = {'_a', '_b', '_c', '_d'};
P = [];  I = [];  C = [];  D = [];  AF = [];  MV = [];
for k = 1:numel(tags)
    s = load(fullfile(results_dir(), ['extra_inst_csi' tags{k} '.mat']));  r = s.res;
    P = [P, r.Pvec(:).'];                                         %#ok<AGROW>
    I = [I; mean(r.essrInst, 2)];  C = [C; mean(r.essrPropCorr, 2)];  %#ok<AGROW>
    D = [D; mean(r.essrPropIid, 2)];  AF = [AF; mean(r.anfracInst, 2)];  %#ok<AGROW>
    MV = [MV; mean(r.moveDist, 2)];                               %#ok<AGROW>
end
[P, o] = sort(P);  I = I(o);  C = C(o);  D = D(o);  AF = AF(o);  MV = MV(o);
s = load(fullfile(results_dir(), 'fig5_snr.mat'));  f5 = s.res;
assert(isequal(f5.values(:).', P));
E = f5.essrDrops;                                 % values x schemes x drops
dr = r.drops;
R  = mean(E(:, strcmp(f5.schemes, 'MA_rate'), dr), 3);
Fp = mean(E(:, strcmp(f5.schemes, 'FPA_full'), dr), 3);
T = [P(:), I, C, D, R(:), Fp(:), AF, MV];

c = fig_palette();
st = cell(1, 5);
st{1} = scheme_style('MA_full');  st{1}.color = c.dark;  st{1}.marker = 'p';  st{1}.lw = 1.2;
st{1}.name = 'Instantaneous-CSI MA (upper bound)';
st{2} = scheme_style('MA_full');  st{2}.name = 'Proposed (correlated NLoS)';
st{3} = scheme_style('MA_full');  st{3}.ls = ':';  st{3}.marker = 'x';  st{3}.lw = 1.0;
st{3}.name = 'Proposed (i.i.d. NLoS)';
st{4} = scheme_style('MA_rate');  st{4}.name = 'Rate-oriented MA (i.i.d. NLoS)';
st{5} = scheme_style('FPA_full'); st{5}.name = 'FPA (i.i.d. NLoS)';
Y = [I, C, D, R(:), Fp(:)];
ax = new_figure();
for k = numel(st):-1:1
    plot_curve(ax, P, Y(:, k), st{k});
end
label_axes(ax, 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)', 'ESSR (bps/Hz)');
set(ax, 'XLim', [P(1) P(end)], 'XTick', P, 'YLim', [0 45], 'YTick', 0:5:45);
place_legend(ax, legend_rows(st, 1), 'nw');
save_figure('extra_inst_csi');
fprintf(' SNR  upper  prop(corr) prop(iid)  rate-MA   FPA   ANfrac(UB) move(lambda)\n');
fprintf('%4d %7.3f %9.3f %9.3f %8.3f %7.3f %9.3f %9.3f\n', T.');
end

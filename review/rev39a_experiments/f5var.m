CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));
R5 = load_results('fig5_snr');
setenv('MA_RESULTS_DIR', '/tmp/claude-0/s/991760004660/scratchpad/rev39a/fig');
V = {'E0', [0 30], [0 35], 0:5:35; 'E1', [10 30], [5 35], 5:5:35; 'E2', [10 30], [8 34], 10:5:30; 'E3', [5 30], [4 34], 5:5:30};
keys = main_schemes();
for v = 1:size(V, 1)
    in = R5.values >= V{v, 2}(1) & R5.values <= V{v, 2}(2);
    r = R5;  r.values = R5.values(in);  r.essr = R5.essr(in, :);
    [Y, kk] = pick_schemes(r, 'essr', keys);
    ax = plot_schemes(r.values, Y, kk);
    label_axes(ax, 'Transmit SNR {\itP}_{tot}/{\it\sigma}^2 (dB)', 'Ergodic secrecy sum rate (bps/Hz)');
    set(ax, 'XLim', V{v, 2}, 'XTick', r.values, 'YLim', V{v, 3}, 'YTick', V{v, 4});
    place_legend(ax, scheme_legend_rows(kk), 'nw');
    save_figure(['f5_' V{v, 1}]);  close all;
end
disp('F5 DONE');

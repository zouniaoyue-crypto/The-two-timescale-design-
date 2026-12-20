CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  addpath(CM);  addpath(fullfile(CM, 'functions'));
r = load_results('fig3_accuracy');  R5 = load_results('fig5_snr');
st = {'factorized', 'table', 'ellipse', 'single'};
for i = 1:numel(st)
    setenv('MA_RESULTS_DIR', fullfile('/tmp/claude-0/s/991760004660/scratchpad/rev39/fig', st{i}));
    if ~exist(getenv('MA_RESULTS_DIR'), 'dir'), mkdir(getenv('MA_RESULTS_DIR')); end
    plot_fig3(r, [], st{i});  close all;
end
setenv('MA_RESULTS_DIR', '/tmp/claude-0/s/991760004660/scratchpad/rev39/fig');  plot_fig5(R5);  close all;
disp('STYLES DONE');

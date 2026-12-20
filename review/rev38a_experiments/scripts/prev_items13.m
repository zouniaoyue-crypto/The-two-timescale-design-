CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
P = '/tmp/claude-0/s/991760004660/scratchpad/rev38/prev';
addpath(CM);  addpath(fullfile(CM, 'functions'));
ld = @(f) getfield(load(fullfile(CM, 'results', [f '.mat'])), 'res');
f5 = ld('fig5_snr');  f6 = ld('fig6_an_fraction');  f7 = ld('fig7_region');  f8 = ld('extra_num_antennas');  f9 = ld('fig8_rician_b');
setenv('MA_RESULTS_DIR', fullfile(P, 'out'));
addpath(P);
plot_an_fraction_v(f6, 'all', 'fig6_six_stars_with_rap');  close all;      % reference: current (six schemes)
addpath(fullfile(P, 'no_rap_fun'));                                          % five schemes (no RAP) from here on
plot_an_fraction_v(f6, 'all', 'fig6_five_stars');  close all;
plot_an_fraction_v(f6, 'proposed', 'fig6_one_star');  close all;
plot_fig5(f5);  close all;
plot_fig7(f7, f8);  close all;
plot_fig8([], f9);  close all;
disp(main_schemes());

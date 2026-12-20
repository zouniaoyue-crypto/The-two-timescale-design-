%REPLOT_ALL  Re-creates all figures from the saved results (results/*.mat) without
%   re-running the simulations, e.g., after changing the plot styles (fig_style.m,
%   scheme_style.m). In Octave, run under a display with the qt toolkit, e.g.,
%   xvfb-run -a octave --no-gui --eval replot_all
%   Set SUPPLEMENTARY = true to also redraw the supplementary figures (AoD offset, power
%   allocation versus the fading spread, and the rev-8 candidate comparisons of
%   plot_candidates.m: number of LUs, AoD error and large-scale fading of Eve, AN ablation).
%   KEEP_OPEN: true (default in MATLAB since rev-35f) keeps the figure windows open after their
%   files are written, so that they can be resized, zoomed and edited; save_figure(name)
%   exports an edited figure again at its design size. false (default in Octave) closes them.
%   rev-39: Figs. 3-9 of main.tex = files fig3a_accuracy_lu, fig3b_accuracy_eve (Fig. 3),
%   fig4a_convergence, fig4b_grid (Fig. 4), fig5_essr_snr (Fig. 5), fig6_an_fraction (Fig. 6),
%   fig7a_essr_region (Fig. 7), fig7b_essr_antennas (Fig. 8), and fig8b_essr_kappae (Fig. 9);
%   main.tex includes them from its folder Figures. With SUPPLEMENTARY = true, the former
%   Fig. 5(b) (AN power fraction versus the SNR) is drawn as file supp_an_fraction_snr.

if ~exist('SUPPLEMENTARY', 'var'), SUPPLEMENTARY = false; end
if ~exist('KEEP_OPEN', 'var')               % rev-35f: MATLAB keeps the windows open by default
    KEEP_OPEN = ~exist('OCTAVE_VERSION', 'builtin');   % (Octave batch runs close them)
end
here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(here);  addpath(fullfile(here, 'functions'));
R = struct();
for f = {'fig3_accuracy', 'fig4_convergence', 'fig5_snr', 'fig6_an_fraction', 'fig7_region', ...
         'extra_num_antennas', 'fig8_rician_b', 'extra_single_user', 'extra_pa_spread_10dB', ...
         'extra_num_users', 'extra_eve_aod_error', 'extra_eve_beta', 'extra_no_an'}
    R.(f{1}) = load_results(f{1});
end
if ~isempty(R.fig3_accuracy),    plot_fig3(R.fig3_accuracy);    if ~KEEP_OPEN, close all; end; disp('replotted Fig. 3 (files fig3a_accuracy_lu, fig3b_accuracy_eve)'); end
if ~isempty(R.fig4_convergence) && exist(fullfile(results_dir(), 'fig4a_mm_only.mat'), 'file') ...
        && exist(fullfile(results_dir(), 'fig4b_grid_N12.mat'), 'file')
    fig4_redesign_replot();  if ~KEEP_OPEN, close all; end;  disp('replotted Fig. 4 (files fig4a_convergence, fig4b_grid)');
end
if ~isempty(R.fig5_snr)
    plot_fig5(R.fig5_snr, SUPPLEMENTARY);  if ~KEEP_OPEN, close all; end;  disp('replotted Fig. 5 (file fig5_essr_snr)');
    if SUPPLEMENTARY, plot_fig6(R.fig5_snr);  if ~KEEP_OPEN, close all; end;  disp('replotted the equal-power figure'); end
end
if ~isempty(R.fig6_an_fraction), plot_an_fraction(R.fig6_an_fraction); if ~KEEP_OPEN, close all; end; disp('replotted Fig. 6 (file fig6_an_fraction)'); end
if ~isempty(R.fig7_region)
    plot_fig7(R.fig7_region, R.extra_num_antennas);  if ~KEEP_OPEN, close all; end;  disp('replotted Figs. 7 and 8 (files fig7*)');
end
if ~isempty(R.fig8_rician_b)                   % rev-30: Fig. 9 (the figure on M was removed)
    plot_fig8([], R.fig8_rician_b);  if ~KEEP_OPEN, close all; end;  disp('replotted Fig. 9 (file fig8b_essr_kappae)');
end
if SUPPLEMENTARY && ~isempty(R.extra_num_users)
    plot_fig8(R.extra_num_users, []);  if ~KEEP_OPEN, close all; end;  disp('replotted the figure on M (not in main.tex since rev-30)');
end
if SUPPLEMENTARY && ~isempty(R.extra_single_user)
    plot_offset(R.extra_single_user);  if ~KEEP_OPEN, close all; end;  disp('replotted the AoD-offset figure');
end
if SUPPLEMENTARY && ~isempty(R.extra_pa_spread_10dB)
    plot_pa_spread(R.extra_pa_spread_10dB);  if ~KEEP_OPEN, close all; end;  disp('replotted the fading-spread figure');
end
if SUPPLEMENTARY
    plot_candidates(R.extra_num_users, R.extra_eve_aod_error, R.extra_eve_beta, R.extra_no_an, R.fig5_snr);
    if ~KEEP_OPEN, close all; end;  disp('replotted the candidate comparisons');
end

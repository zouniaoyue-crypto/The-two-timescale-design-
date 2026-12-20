%RUN_ALL  Reproduces all numerical results of main.tex (Figs. 3-9 and the numbers quoted in
%   Section V; see readme.pdf for the run times). Set SUPPLEMENTARY = true to also run the
%   supplementary results that are not reported in main.tex (Eve treating interference as
%   noise, AoDs of Eve independent of the LUs for M = 1, the AoD-offset and power-allocation
%   studies removed from main.tex in rev-7, and the rev-8 candidate comparisons that were
%   not adopted: errors in the AoD of Eve and large-scale fading of Eve).
%   Set QUICK = true for a fast functional test (few drops, few Monte Carlo samples).
%   Results (.mat) and figures (.pdf/.eps/.png/.fig in MATLAB, .png in Octave) are
%   written to ./results. To re-draw the figures without re-running, use replot_all.
%   The scripts are independent and can be run in parallel MATLAB sessions.
%   Since rev-27, the proposed design is the MA with steered AN ('MA_ean'); the benchmark
%   schemes are listed in main_schemes.m (Figs. 5-9; rev-37 adds RAP and AS). To add schemes to
%   stored results without re-running the others, see extra_add_schemes.m. The former
%   Fig. 6(b) (without AN) and the text checks of the isotropic-AN design (grid spacing, Eve
%   independent of the LUs, mechanisms) moved to the supplementary part.

QUICK = false;
SUPPLEMENTARY = false;

here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(here);  addpath(fullfile(here, 'functions'));
prm = default_params();
if QUICK
    prm.numDrops = 3;  prm.S = 2000;  prm.numInit = 2;  prm.aoMaxIter = 20;
end
t0 = tic;
fig3_accuracy(prm);                 % Fig. 3 (rev-37): accuracy of the closed-form rates, random positions
accuracy_proposed(prm);             % Sec. V-B text: accuracy at the designs of the proposed scheme
fig4_convergence(prm);              % Fig. 4(a): Algorithm 1 trajectories (proposed design)
fig4a_mm_only(prm);                 % Fig. 4(a): MM-only trajectories, N = 8 and 12 (rev-32)
fig4b_grid(prm, 8);  fig4b_grid(prm, 12);   % Fig. 4(b): objective vs. number of grid points (rev-32)
fig4_redesign_replot();             % Fig. 4: draws both panels (files fig4a_convergence, fig4b_grid)
fig5_snr(prm);                      % Fig. 5 and Sec. V-C text: ESSR and AN power fraction vs. SNR
extra_rap_budget(prm);              % Sec. V-C text (rev-37): RAP with 100 and 1000 random placements, 20 dB
fig6_an_fraction(prm);              % Fig. 6 (rev-29): ESSR vs. the AN power fraction at 20 dB (same drops as Fig. 5;
                                    %   parallel parts: fig6_an_fraction(prm, 1:25), ..., then fig6_an_fraction_merge)
fig7_region(prm);                   % Fig. 7 (file fig7a_essr_region): ESSR vs. region size
extra_num_antennas(prm);            % Fig. 8 (file fig7b_essr_antennas): ESSR vs. number of MAs
fig8_rician(prm, 'b');              % Fig. 9 (file fig8b_essr_kappae): ESSR vs. the Rician factor of Eve
if SUPPLEMENTARY                    % not reported in main.tex (isotropic-AN design before rev-27)
    extra_num_users(prm);           %   ESSR vs. the number of LUs (file fig8a_essr_users; not in main.tex since rev-30)
    extra_grid_check(prm);          %   Stage-1 grid spacing halved (20 drops)
    extra_mm_compare(prm);          %   Stage 2 vs. the surrogate of [ZhengTCOM2025]
    extra_no_an(prm);               %   former Fig. 6(b): ESSR without AN vs. SNR
    extra_ean_check(prm);           %   AN power of the FPA with steered AN vs. an oracle search
    table_mechanisms(prm);          %   LoS correlation, leakage, and AN at Eve of the designs (20 dB)
    extra_random_eve(prm, 3);       %   AoDs of Eve independent of the LUs, M = 3
    fig8_rician(prm, 'a');          %   ESSR vs. the common Rician factor
    extra_as_region(prm);           %   AS with candidates spanning the region
    extra_as_swap_check(prm);       %   AS swap search vs. exhaustive search, N <= 10 (rev-7 footnote)
    extra_random_eve(prm, 1);       %   AoDs of Eve independent of the LUs, M = 1
    print_table_eve(load_results('fig5_snr'), [10 20 30]);   % Eve treating interference as noise
    extra_angle_offset(prm);        %   ESSR vs. AoD offset, M = 3 (former Sec. V-F)
    extra_single_user(prm);         %   ESSR vs. AoD offset, M = 1 (former Fig. 7)
    extra_pa_spread(prm, 10);       %   power allocation vs. fading spread (former Fig. 8)
    extra_pa_spread(prm, 0);
    extra_pa_hetero(prm, 20);       %   power allocation vs. SNR, spread 20 dB (former Sec. V-G)
    extra_eve_aod_error(prm);       %   rev-8 candidates not adopted (plot_candidates.m): errors in
    extra_eve_beta(prm);            %     the AoD of Eve and large-scale fading of Eve
end
close all;
replot_all;                         % Figs. 6-8 combine several result files
fprintf('All simulations finished in %.1f min.\n', toc(t0)/60);

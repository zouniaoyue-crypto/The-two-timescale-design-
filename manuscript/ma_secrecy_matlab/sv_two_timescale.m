function sv_two_timescale(prm, which)
%SV_TWO_TIMESCALE  Simulation-verification document (sim_verification.tex; not in main.tex):
%   runs the MA with steered AN ('MA_ean', evaluate_schemes.m) on the values and drops of the
%   sweeps of Figs. 5, 7 and 8, and a robustness sweep versus the AoD error of Eve at the BS.
%   The drops (seeds) are those of sweep_schemes.m, so the new curves are paired with the
%   stored curves of main.tex. Results are saved in results/sv_<which>.mat; the result files
%   of main.tex are not modified.
%     'fig5'  P_dB = 0:5:30; 'MA_full' (recomputed, must equal fig5_snr.mat), 'MA_eanP'
%             (proposed positions + steered AN) and 'MA_ean'
%     'fig7a' A = [1.5 2 3 4 5 6] lambda;   'fig7b' N = 4:2:16 (2 x N/2 UPA for the FPA)
%     'fig8a' M = 1:6;                      'fig8b' kappa_e = -10:5:20 dB
%     'aod'   AoD error of Eve at the BS in {0, 0.05, 0.1, 0.2, 0.3, 0.5} rad (random direction,
%             design_scenario.m) at 20 dB for the proposed design, the MA with steered AN, the
%             rate-oriented MA, the FPA and the FPA with steered AN
%   Example (parallel sessions): sv_two_timescale([], 'fig5'); sv_two_timescale([], {'fig7a', 'fig8a'}).

if nargin < 1 || isempty(prm), prm = default_params(); end
if ischar(which), which = {which}; end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
for w = which
    switch w{1}
        case 'fig5',  res = sweep_schemes(prm, 'P_dB', 0:5:30, {'MA_full', 'MA_eanP', 'MA_ean'});
        case 'fig7a', res = sweep_schemes(prm, 'A', [1.5 2 3 4 5 6], {'MA_ean'});
        case 'fig8a', res = sweep_schemes(prm, 'M', 1:6, {'MA_ean'});
        case 'fig8b', res = sweep_schemes(prm, 'kappae_dB', -10:5:20, {'MA_ean'});
        case 'aod',   res = sweep_schemes(prm, 'eveAoDErr', [0 0.05 0.1 0.2 0.3 0.5], ...
                                          {'MA_full', 'MA_ean', 'MA_rate', 'FPA_full', 'FPA_ean'});
        case 'fig7b'
            Nall = 4:2:16;
            for i = 1:numel(Nall)
                pr = prm;  pr.N = Nall(i);  pr.upaCols = Nall(i)/2;  pr.asCols = Nall(i)/2;
                r = sweep_schemes(pr, 'N', Nall(i), {'MA_ean'});
                if i == 1, res = r; res.values = Nall; continue; end
                for fn = {'essr', 'anfrac', 'F', 'essr_tin', 'anpred'}
                    res.(fn{1})(i, :) = r.(fn{1});
                end
                res.essrDrops(i, :, :) = r.essrDrops;
            end
        otherwise
            error('unknown sweep %s', w{1});
    end
    save(fullfile(results_dir(), ['sv_' w{1} '.mat']), 'res', 'prm', '-v7');
    fprintf('sv_two_timescale: results/sv_%s.mat saved\n', w{1});
end
end

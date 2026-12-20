function res = accuracy_proposed(prm)
%ACCURACY_PROPOSED  Accuracy of the closed-form ergodic rates at the designs of the proposed
%   scheme (Algorithm 1), averaged over prm.numDrops drops (rev-37: renamed from fig3_accuracy.m,
%   results/accuracy_proposed.mat; this was Fig. 4 of main.tex before rev-37, and it is now
%   quoted only in the text of Section V-B, verify_numbers.m; the figure of main.tex on the
%   accuracy is drawn by fig3_accuracy.m for a configuration independent of Algorithm 1):
%     res.vsP: versus P_tot/sigma^2 (kappa_m = kappa_e = 10 dB)
%     res.vsK: versus kappa = kappa_m = kappa_e (P_tot/sigma^2 = 20 dB)
%   Monte Carlo with max(prm.S, 1e4) channel realizations; closed forms main.tex eq:Rm, eq:Re
%   (see accuracy_point.m).
%   res.vsP(i, :) and res.vsK(i, :) = [LU MC, LU closed form, Eve MC, Eve closed form,
%   ESSR MC, approximate ESSR] for the i-th SNR and Rician factor, respectively.

if nargin < 1, prm = default_params(); end
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
res.Pvec = 0:5:30;
res.Kvec = -5:5:20;
S = max(prm.S, 10000);
res.vsP = zeros(numel(res.Pvec), 6);
res.vsK = zeros(numel(res.Kvec), 6);
for i = 1:numel(res.Pvec)
    pr = prm;  pr.P_dB = res.Pvec(i);
    r = accuracy_point(pr, prm.numDrops, S);
    res.vsP(i, :) = [r.lu, r.eve, r.essr];
    fprintf('accuracy_proposed: P = %d dB done\n', res.Pvec(i));
end
for i = 1:numel(res.Kvec)
    pr = prm;  pr.kappa_dB = res.Kvec(i);  pr.kappae_dB = res.Kvec(i);
    r = accuracy_point(pr, prm.numDrops, S);
    res.vsK(i, :) = [r.lu, r.eve, r.essr];
    fprintf('accuracy_proposed: kappa = %d dB done\n', res.Kvec(i));
end
save(fullfile(results_dir(), 'accuracy_proposed.mat'), 'res', 'prm', '-v7');
end

function verify_numbers()
%VERIFY_NUMBERS  Recomputes the numbers quoted in Section V of main.tex from the stored
%   results (results/*.mat, schemes matched by name) and prints each of them next to the
%   value stated in the text. No simulation is run (a few seconds).
%   Rewritten in rev-27, where the MA with steered AN ('MA_ean') became the proposed design
%   and the benchmark schemes became 'MA_full' (MA with isotropic AN), 'MA_rate_ean'
%   (rate-oriented MA), 'FPA_ean' (FPA), 'MA_eq_ean', and 'FPA_eq_ean' (equal power). The
%   version of rev-26 is in the git history.
%   Part 1 prints the complete tables of Figs. 3-8 (for drafting and review); Part 2 prints
%   every number and every comparison quoted in the text.

here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(here);  addpath(fullfile(here, 'functions'));
R   = results_dir();
ld  = @(f) getfield(load(fullfile(R, [f '.mat'])), 'res');
col = @(res, key) find(strcmp(res.schemes, key), 1);
row = @(res, v) find(abs(res.values - v) < 1e-9, 1);
E   = @(res, v, key) res.essr(row(res, v), col(res, key));
dd  = @(res, v, a, b) squeeze(res.essrDrops(row(res, v), col(res, a), :) - res.essrDrops(row(res, v), col(res, b), :));
show = @(sec, what, x, txt) fprintf('%-5s %-70s %10.4f   text: %s\n', sec, what, x, txt);
prm = default_params();

f5 = ld('fig5_snr');  f7a = ld('fig7_region');  f7b = ld('extra_num_antennas');
f8a = ld('extra_num_users');  f8b = ld('fig8_rician_b');
acc = ld('fig3_accuracy');  cv = ld('fig4_convergence');
sw = {f5, 'P_tot/sigma^2 (dB)'; f7a, 'A/lambda'; f7b, 'N'; f8a, 'M'; f8b, 'kappa_e (dB)'};
keys = main_schemes();

% =============================== Part 1: tables ===============================
fprintf('\n=== Part 1: ESSR of the schemes (bps/Hz) and paired differences of the proposed design ===\n');
for i = 1:size(sw, 1)
    r = sw{i, 1};
    fprintf('\n%s\n%10s', sw{i, 2}, 'value');  fprintf('%14s', keys{:});
    fprintf('%14s%14s%14s\n', 'Prop-iso', '(SE, wins)', 'Prop-FPA');
    for v = r.values(:).'
        fprintf('%10g', v);  fprintf('%14.3f', cellfun(@(k) E(r, v, k), keys));
        d = dd(r, v, 'MA_ean', 'MA_full');
        fprintf('%14.3f   (%.3f, %3d)%14.3f\n', mean(d), std(d)/sqrt(numel(d)), nnz(d > 1e-9), ...
                E(r, v, 'MA_ean') - E(r, v, 'FPA_ean'));
    end
end
fprintf('\nAN power fraction q/P_tot (Fig. 5(b))\n%10s', 'SNR');  fprintf('%14s', keys{:});  fprintf('%14s\n', 'pred.(prop.)');
for v = f5.values(:).'
    fprintf('%10g', v);  fprintf('%14.3f', cellfun(@(k) f5.anfrac(row(f5, v), col(f5, k)), keys));
    fprintf('%14.3f\n', f5.anpred(row(f5, v), col(f5, 'MA_ean')));
end
pk = pa_schemes();
fprintf('\nFig. 6 (power allocation)\n%10s', 'SNR');  fprintf('%14s', pk{:});  fprintf('\n');
for v = f5.values(:).'
    fprintf('%10g', v);  fprintf('%14.3f', cellfun(@(k) E(f5, v, k), pk));  fprintf('\n');
end
fprintf('\nFig. 4 (accuracy; columns: LU MC, LU CF, Eve MC, Eve CF, ESSR MC, ESSR CF)\n');
fprintf('versus SNR:\n');    disp([acc.Pvec(:), acc.vsP]);
fprintf('versus kappa:\n');  disp([acc.Kvec(:), acc.vsK]);
fprintf('Fig. 3 (convergence): mean objective after 0, 1, 2, 3, 5, 10, 15, 30, 50 iterations\n');
its = [0 1 2 3 5 10 15 30 50];
for iN = 1:numel(cv.Nlist)
    for iP = 1:numel(cv.Plist)
        h = squeeze(mean(cv.hist(iN, iP, :, :), 3));
        fprintf('N = %2d, %2d dB: %s | stop: mean %.1f, max %d\n', cv.Nlist(iN), cv.Plist(iP), ...
                mat2str(h(its + 1).', 4), mean(cv.itStop(iN, iP, :)), max(cv.itStop(iN, iP, :)));
    end
end
for iP = 1:numel(cv.Plist)
    h = squeeze(mean(cv.histMM(iP, :, :), 2));
    fprintf('N =  8, %2d dB, MM only: %s\n', cv.Plist(iP), mat2str(h(its + 1).', 4));
end

% ========================= Part 2: numbers quoted in the text =========================
fprintf('\n=== Part 2: numbers and comparisons quoted in Section V ===\n');
end

function out = extra_fig8_diag(Dtest)
%EXTRA_FIG8_DIAG  Diagnostics for the trends of the FPA schemes in Fig. 8 (rev-14; about 25 min).
%   (a) Fig. 8(a), M = 4, 5, 6: ESSR of the FPA and the FPA with steered AN with
%       the power allocation of the Sec. IV-A power allocation and with the AN power fraction chosen by a
%       Monte Carlo grid search (oracle, secrecy water-filling for each candidate), the
%       LU and Eve sum rates, and the ergodic sum rate of the LUs with equal power and
%       no AN (ZF only, no Eve).
%   (b) Fig. 8(b), kappa_e = -10:5:20 dB: the same quantities, plus the average
%       confidential signal power and AN power received by Eve.
%   Same drops and channel realizations as in the paper (prm.numDrops, prm.S, seeds).
here = fileparts(mfilename('fullpath'));
addpath(here);  addpath(fullfile(here, 'functions'));
prm0 = default_params();
fr = 0:0.05:0.95;
cfg = [arrayfun(@(m) struct('name', sprintf('M = %d', m), 'field', 'M', 'v', m), 4:6), ...
       arrayfun(@(k) struct('name', sprintf('kappa_e = %d dB', k), 'field', 'kappae_dB', 'v', k), -10:5:20)];
lab = {'FPA_full', 'FPA_ean'};
out = struct('cfg', {{cfg.name}}, 'labels', {lab});
C = numel(cfg);  D = prm0.numDrops;  if nargin >= 1 && ~isempty(Dtest), D = Dtest; end
out.alg1 = zeros(C, 2, D);  out.oracle = zeros(C, 2, D);  out.frac1 = zeros(C, 2, D);  out.fracO = zeros(C, 2, D);
out.Rb = zeros(C, 2, D);  out.Re = zeros(C, 2, D);  out.leak = zeros(C, 2, D);  out.an = zeros(C, 2, D);
out.zfSum = zeros(C, D);
for c = 1:C
    prm = prm0;  prm.(cfg(c).field) = cfg(c).v;
    for dI = 1:D
        sc = gen_scenario(prm, prm.seed + dI);
        T = upa_positions(sc.N, prm.upaRows, prm.upaCols, 0.5);
        Rz = mc_rates(sc, T, sc.P/sc.M*ones(sc.M, 1), 0, prm.S, prm.seed + dI);
        out.zfSum(c, dI) = sum(Rz);
        for k = 1:2
            scO = sc;  scE = sc;
            if k == 2, scO.anDir = true;  scE.anDirG = exp(1j*2*pi/sc.lambda*(T*sc.ae)); end
            [p, q] = power_opt(scO, T, prm, 'full');
            [Rb, Re, e, st] = mc_rates(scE, T, p, q, prm.S, prm.seed + dI);
            out.alg1(c, k, dI) = e;  out.Rb(c, k, dI) = sum(Rb);  out.Re(c, k, dI) = sum(Re);
            out.frac1(c, k, dI) = (sc.N - sc.M)*q/sc.P;
            out.leak(c, k, dI) = st.leak(1);  out.an(c, k, dI) = st.an;
            [eta, xi, psi] = rate_coeffs(scO, T);
            best = -inf;
            for f = fr
                qq = f*sc.P/(sc.N - sc.M);
                pp = secrecy_wf(eta, xi./(qq*psi + sc.sbe), sc.P - (sc.N - sc.M)*qq, prm.nBisect);
                [~, ~, e2] = mc_rates(scE, T, pp, qq, prm.S, prm.seed + dI);
                if e2 > best, best = e2;  out.fracO(c, k, dI) = f; end
            end
            out.oracle(c, k, dI) = best;
        end
    end
    fprintf('%s done\n', cfg(c).name);
end
res = out;  save(fullfile(results_dir(), 'extra_fig8_diag.mat'), 'res', '-v7');
fid = fopen(fullfile(results_dir(), 'extra_fig8_diag.txt'), 'w');
for f = [1 fid]
    fprintf(f, '%-16s %-9s %8s %8s %8s %8s %8s %8s %8s %8s %8s\n', 'setting', 'scheme', 'ESSR_A1', 'SE', 'ESSR_or', ...
            'LUsum', 'Evesum', 'frac_A1', 'frac_or', 'leak1', 'ANeve');
    for c = 1:C
        for k = 1:2
            a = squeeze(out.alg1(c, k, :));
            fprintf(f, '%-16s %-9s %8.3f %8.3f %8.3f %8.3f %8.3f %8.3f %8.3f %8.3f %8.3f\n', cfg(c).name, lab{k}, ...
                    mean(a), std(a)/sqrt(D), mean(out.oracle(c, k, :)), mean(out.Rb(c, k, :)), mean(out.Re(c, k, :)), ...
                    mean(out.frac1(c, k, :)), mean(out.fracO(c, k, :)), mean(out.leak(c, k, :)), mean(out.an(c, k, :)));
        end
        fprintf(f, '%-16s %-9s %8.3f   (ergodic sum rate of the LUs, ZF, equal power, no AN)\n', cfg(c).name, 'ZF only', mean(out.zfSum(c, :)));
    end
end
fclose(fid);
end

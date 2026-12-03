% Pilot (plan only, not for the manuscript): ESSR versus the AN power fraction q/P_tot
% for the proposed design (MA_ean) and the FPA (FPA_ean), positions fixed at their designs.
cd('/home/user/The-two-timescale-design-/manuscript/ma_secrecy_matlab');
addpath('functions');
prm = default_params();
fr = [0 0.05 0.1 0.15 0.2 0.25 0.3 0.4 0.5 0.6 0.8];
Pd = [10 20 30];  K = 6;  S = 500;
sch = {'MA_ean', 'FPA_ean'};
E = zeros(numel(Pd), numel(sch), numel(fr));  Eopt = zeros(numel(Pd), numel(sch));  Fopt = Eopt;
for i = 1:numel(Pd)
  pr = prm;  pr.P_dB = Pd(i);
  for d = 1:K
    sc = gen_scenario(pr, prm.seed + d);  scD = design_scenario(pr, sc, prm.seed + d);
    out = evaluate_schemes(scD, pr, sch, prm.seed + d, sc);
    for k = 1:numel(sch)
      r = out.(sch{k});  T = r.T;
      scObj = scD;  scObj.anDir = true;
      [eta, xi, psi] = rate_coeffs(scObj, T);
      scE = sc;  scE.anDirG = exp(1j*2*pi/scD.lambda*(T*scD.ae));
      N = scD.N;  M = scD.M;  P = scD.P;
      for j = 1:numel(fr)
        qc = fr(j)*P/(N - M);
        th = xi ./ (qc*psi + scD.sbe);
        p = secrecy_wf(eta, th, P - (N - M)*qc, prm.nBisect);
        [~, ~, es] = mc_rates(scE, T, p, qc, S, prm.seed + d);
        E(i, k, j) = E(i, k, j) + es/K;
      end
      Eopt(i, k) = Eopt(i, k) + r.essr/K;  Fopt(i, k) = Fopt(i, k) + r.anfrac/K;
    end
  end
  fprintf('P = %d dB done\n', Pd(i));
end
save('-v7', '/tmp/claude-0/-home-user-The-two-timescale-design-/2bd5d91c-8b71-5f88-a5c6-5644b1f5f497/scratchpad/r29/pilot_pa.mat', 'E', 'Eopt', 'Fopt', 'fr', 'Pd', 'sch');
for i = 1:numel(Pd), for k = 1:2
  fprintf('P=%d %s: opt frac %.3f ESSR %.2f | ', Pd(i), sch{k}, Fopt(i,k), Eopt(i,k)); fprintf('%.2f ', squeeze(E(i,k,:))); fprintf('\n');
end, end

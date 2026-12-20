% rev-38a: data for alternative designs of the accuracy figure (Fig. 3)
CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';
addpath(CM);  addpath(fullfile(CM, 'functions'));
prm = default_params();  N = prm.N;  M = prm.M;  f = 0.2;  S = 1e4;
% ---------- C: position sweep of MA 1 along x (drop 1, kappa = 10 dB, 20 dB) ----------
pr = prm;  pr.P_dB = 20;  P = 10^(pr.P_dB/10);
dI = 1;  seed = prm.seed + dI;
sc = gen_scenario(pr, seed);  rng(seed + 7919);  T = random_positions(sc);
xs = linspace(-sc.A/2, sc.A/2, 161);
C.xs = xs;  C.T = T;  C.lu = nan(numel(xs), 2);  C.eve = nan(numel(xs), 2);  C.essr = nan(numel(xs), 2);
p = (1 - f)*P/M*ones(M, 1);  q = f*P/(N - M);
for i = 1:numel(xs)
    Tn = T;  Tn(1, 1) = xs(i);
    dmin = min(sqrt(sum((Tn(2:end, :) - Tn(1, :)).^2, 2)));
    if dmin < sc.Dmin, continue; end
    scE = sc;  scE.anDirG = exp(1j*2*pi/sc.lambda*(Tn*sc.ae));  scA = sc;  scA.anDir = true;
    [Rb, Re, essr] = mc_rates(scE, Tn, p, q, S, seed);
    [Rba, Rea] = analytic_rates(scA, Tn, p, q);
    C.lu(i, :) = [sum(Rb), sum(Rba)];  C.eve(i, :) = [sum(Re), sum(Rea)];
    C.essr(i, :) = [essr, sum(max(Rba - Rea, 0))];
end
fprintf('C done\n');
% ---------- D: per-drop values at 20 dB versus kappa ----------
Kv = -5:5:20;  D = prm.numDrops;
Dd.Kv = Kv;  Dd.eve = zeros(numel(Kv), D, 2);  Dd.lu = zeros(numel(Kv), D, 2);
for k = 1:numel(Kv)
    pk = pr;  pk.kappa_dB = Kv(k);  pk.kappae_dB = Kv(k);
    for d = 1:D
        sd = prm.seed + d;  s2 = gen_scenario(pk, sd);  rng(sd + 7919);  T2 = random_positions(s2);
        scE = s2;  scE.anDirG = exp(1j*2*pi/s2.lambda*(T2*s2.ae));  scA = s2;  scA.anDir = true;
        [Rb, Re] = mc_rates(scE, T2, p, q, S, sd);  [Rba, Rea] = analytic_rates(scA, T2, p, q);
        Dd.eve(k, d, :) = [sum(Re), sum(Rea)];  Dd.lu(k, d, :) = [sum(Rb), sum(Rba)];
    end
end
fprintf('D done\n');
% ---------- E: ESSR versus the AN power fraction at random positions (kappa = 10 dB, 20 dB) ----------
fr = 0:0.025:0.8;  E.fr = fr;  E.mc = zeros(numel(fr), D);  E.cf = zeros(numel(fr), D);
for d = 1:D
    sd = prm.seed + d;  s2 = gen_scenario(pr, sd);  rng(sd + 7919);  T2 = random_positions(s2);
    scE = s2;  scE.anDirG = exp(1j*2*pi/s2.lambda*(T2*s2.ae));  scA = s2;  scA.anDir = true;
    [eta, xi, psi] = rate_coeffs(scA, T2);
    for j = 1:numel(fr)
        qc = fr(j)*P/(N - M);  th = xi ./ (qc*psi + scA.sbe);
        pw = secrecy_wf(eta, th, P - (N - M)*qc, prm.nBisect);
        [~, ~, es] = mc_rates(scE, T2, pw, qc, S, sd);
        E.mc(j, d) = es;  E.cf(j, d) = objective_F(scA, T2, pw, qc, true);
    end
end
fprintf('E done\n');
save('-v7', '/tmp/claude-0/s/991760004660/scratchpad/rev38/out/accopt.mat', 'C', 'Dd', 'E');
disp('JOBDONE');

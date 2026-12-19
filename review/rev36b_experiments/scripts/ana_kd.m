RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; OUT = 'out';
s = load(fullfile(RES, 'fig8_rician_b.mat')); f8 = s.res;
K = -10:5:20; nm = {'FPA_ean', 'MA_ean'}; col = [4 1];
for k = 1:2
  printf('\n%s: ke | ESSR (check) | sec LU1, sec LU2+3 | Re1, Re2+3 | Rb1, Rb2+3 | p1/P, p23/P, AN | p1=0 drops | c1, c23, d | corr1, corr23\n', nm{k});
  T = zeros(numel(K), 16);
  for i = 1:numel(K)
    s = load(fullfile(OUT, sprintf('kd_%+03d.mat', K(i)))); Q = s.R.(nm{k}); P = Q.P;
    sec = max(Q.Rb - Q.Re, 0);
    T(i,:) = [mean(Q.essr), mean(sec(:,1)), mean(sum(sec(:,2:3),2)), mean(Q.Re(:,1)), mean(sum(Q.Re(:,2:3),2)), mean(Q.Rb(:,1)), mean(sum(Q.Rb(:,2:3),2)), ...
              mean(Q.p(:,1))/P, mean(sum(Q.p(:,2:3),2))/P, mean((8-3)*Q.q)/P, sum(Q.p(:,1) < 1e-6*P), mean(Q.c(:,1)), mean(mean(Q.c(:,2:3),2)), mean(Q.d), mean(Q.corr(:,1)), mean(mean(Q.corr(:,2:3),2))];
    printf('%3d | %6.3f (%6.3f) | %5.2f %5.2f | %5.2f %5.2f | %5.2f %5.2f | %.3f %.3f %.3f | %3d | %6.2f %6.2f %6.2f | %.2f %.2f\n', K(i), T(i,1), f8.essr(i,col(k)), T(i,2:10), T(i,11), T(i,12:16));
  end
  D.(nm{k}) = T;
end
save('-v7', fullfile(OUT, 'ana_kd.mat'), 'D', 'K');

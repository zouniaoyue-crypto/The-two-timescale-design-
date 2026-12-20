A = load('acc3_1.mat'); B = load('acc3_51.mat');
R = cat(6, A.R, B.R); dd = cat(3, A.dd, B.dd); Kv = A.Kv; Pv = A.Pv; Fv = A.Fv;
M = mean(R, 6);
cn = {'random', 'UPA'};
printf('mean d: random %s | UPA %s\n', mat2str(mean(dd(1,:,:),3),3), mat2str(mean(dd(2,:,:),3),3));
for c = 1:2
 for iF = 1:2
  printf('\n== %s positions, AN fraction %.2f ==\n', cn{c}, Fv(iF));
  for iP = 1:3
    printf('SNR %d dB\n kappa:      %s\n', Pv(iP), sprintf('%7d', Kv));
    q = squeeze(M(c, :, iP, iF, :));   % K x 11
    printf(' LU MC     : %s\n', sprintf('%7.2f', q(:,1)));
    printf(' LU CF     : %s\n', sprintf('%7.2f', q(:,2)));
    printf(' LU gap    : %s\n', sprintf('%7.2f', q(:,1)-q(:,2)));
    printf(' Eve MC    : %s\n', sprintf('%7.2f', q(:,3)));
    printf(' Eve meanv : %s\n', sprintf('%7.2f', q(:,4)));
    printf(' Eve CF    : %s\n', sprintf('%7.2f', q(:,5)));
    printf(' Eve gap   : %s   (Jensen %s | means %s)\n', sprintf('%6.2f', q(:,3)-q(:,5)), sprintf('%5.2f', q(:,3)-q(:,4)), sprintf('%5.2f', q(:,4)-q(:,5)));
    printf(' Eve rel%%  : %s\n', sprintf('%7.1f', 100*(q(:,3)-q(:,5))./q(:,3)));
    printf(' ESSR MC/CF: %s / %s\n', sprintf('%6.2f', q(:,6)), sprintf('%6.2f', q(:,7)));
    printf(' E[an] MC/CF: %s / %s ; leak MC/CF %s / %s\n', sprintf('%6.2f', q(:,8)), sprintf('%6.2f', q(:,9)), sprintf('%6.2f', q(:,10)), sprintf('%6.2f', q(:,11)));
  end
 end
end

RES = '/home/user/The-two-timescale-design-/manuscript/code_matlab/results'; OUT = 'out';
s = load(fullfile(RES, 'fig3_accuracy.mat')); a4 = s.res;
for kind = 'PK'
  s = load(fullfile(OUT, sprintf('acc_%s.mat', kind))); A = s.A;
  if kind == 'P', ref = a4.vsP; else, ref = a4.vsK; end
  printf('\n%s sweep: val | rand: LUmc LUap gap | Eve mc ap gap | ESSR mc ap | upa: Eve mc ap gap | proposed (Fig. 4): Eve mc ap gap\n', kind);
  for i = 1:numel(A.vals)
    r = A.rand(i,:); u = A.upa(i,:);
    printf('%3d | %6.2f %6.2f %5.2f | %5.3f %5.3f %+6.3f | %6.2f %6.2f | %5.3f %5.3f %+6.3f | %5.3f %5.3f %+6.3f\n', A.vals(i), r(1), r(2), r(1)-r(2), r(3), r(4), r(3)-r(4), r(5), r(6), u(3), u(4), u(3)-u(4), ref(i,3), ref(i,4), ref(i,3)-ref(i,4));
  end
end

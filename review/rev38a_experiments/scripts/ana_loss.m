function ana_loss(f, fld)
% loss of choosing the AN fraction by the approximation, per drop
S = load(f);  Q = S.(fld);  fr = Q.fr(:);
[mx, imc] = max(Q.mc, [], 1);  [~, icf] = max(Q.cf, [], 1);
D = size(Q.mc, 2);  loss = mx - Q.mc(sub2ind(size(Q.mc), icf, 1:D));
mmc = mean(Q.mc, 2);  mcf = mean(Q.cf, 2);  [~, a] = max(mmc);  [~, b] = max(mcf);
printf('%s %s: loss mean %.4f, max %.4f, median %.4f, share zero %.2f | mean-curve argmax MC %.3f, approx %.3f | peak MC %.2f, approx %.2f | same index in %d/%d drops\n', ...
       f(end-10:end), fld, mean(loss), max(loss), median(loss), mean(loss < 1e-12), fr(a), fr(b), mmc(a), mcf(b), nnz(imc == icf), D);
end

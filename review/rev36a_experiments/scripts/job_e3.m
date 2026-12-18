function job_e3(kind, val)
% rev36a scratch: Fig. 4 accuracy with 10^3 channel realizations per AoD realization
prm = default_params();  pr = prm;
if kind == 'P', pr.P_dB = val; else, pr.kappa_dB = val;  pr.kappae_dB = val; end
r = accuracy_point(pr, prm.numDrops, 1000);
row = [r.lu, r.eve, r.essr];
save('-v7', sprintf('out/e3_%s%d.mat', kind, val), 'row', 'kind', 'val');
end

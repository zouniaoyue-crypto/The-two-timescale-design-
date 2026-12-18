function job_e5(field, val)
% rev36a scratch: APS with steered AN on the region-size and antenna-number sweeps
prm = default_params();
if strcmp(field, 'N'), prm.N = val;  prm.upaCols = val/2;  prm.asCols = val/2; end
res = sweep_schemes(prm, field, val, {'FPA_ean', 'APS_ean'});
save('-v7', sprintf('out/e5_%s%g.mat', field, val*10), 'res');
end

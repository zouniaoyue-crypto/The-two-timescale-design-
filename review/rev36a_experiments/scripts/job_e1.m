function job_e1(P_dB)
% rev36a scratch: new benchmarks (steered AN) on the drops of fig5_snr
prm = default_params();
res = sweep_schemes(prm, 'P_dB', P_dB, {'FPA_ean','APS_ean','AS_ean','SPA_ean','MA_rand_ean','MA_rate_noAN'});
save('-v7', sprintf('out/e1_P%02d.mat', P_dB), 'res');
end

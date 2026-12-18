function job_e6(P_dB)
% rev36a scratch: single-initialization (UPA) designs for the two closest schemes at low SNR
prm = default_params();  prm.numInit = 1;
res = sweep_schemes(prm, 'P_dB', P_dB, {'MA_ean', 'MA_full', 'MA_rate_ean'});
save('-v7', sprintf('out/e6_P%02d.mat', P_dB), 'res');
end

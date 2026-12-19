function job_mm(P_dB)
% rev36b scratch: Algorithm 1 without Stage 1 (pure MM, backtracking), best of the three initializations
prm = default_params();
res = sweep_schemes(prm, 'P_dB', P_dB, {'MA_mm_ean'});
save('-v7', sprintf('out/mm_P%02d.mat', P_dB), 'res');
end

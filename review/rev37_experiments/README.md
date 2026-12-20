# rev-37 run scripts (parallel parts; the production code is in manuscript/code_matlab)

| File | Purpose |
|---|---|
| job_add.m, runjob.sh, jobs2.txt | RAP_ean and AS_ean for one parameter value of a stored sweep (fig5_snr, fig7_region, fig8_rician_b, extra_num_antennas_N<N>), run as 27 parallel Octave jobs; equivalent to `extra_add_schemes([], {'fig5','fig7a','fig7b','fig8b'}, {'RAP_ean','AS_ean'})` |
| job_fig6.m | `fig6_an_fraction(prm, drops, {'RAP_ean','AS_ean'})` in four drop parts, merged by `fig6_an_fraction_merge([1 26 51 76])` |
| merge_parts.m | merges the part files into the stored results (merge_schemes.m) and rebuilds extra_num_antennas.mat |
| mc_raw.m, job_acc3.m, ana3.m, acc3_1.mat, acc3_51.mat | B7 diagnostics: accuracy of (21) and (35) for random positions and the λ/2 UPA, AN fractions 0.2 and 0.25, SNR 10/20/30 dB, κ = −5…25 dB, with the decomposition of the Eve gap into the mean-value step (Jensen) and the closed-form means |

The RAP sensitivity (extra_rap_budget.m) and the mechanisms table (table_mechanisms([], {'RAP_ean','AS_ean'})) were run directly with the production code. Paths in the scripts point to the scratch folder of this session; adjust them before rerunning.

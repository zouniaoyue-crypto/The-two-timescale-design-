function sv_numbers()
%SV_NUMBERS  Numbers of the simulation-verification document (sim_verification.tex; not in
%   main.tex), recomputed from the result files: prints them to results/sv_numbers.txt and
%   writes the LaTeX rows of its tables to results/sv_table_steered.tex,
%   results/sv_table_single.tex and results/sv_table_aod.tex.
addpath(fullfile(fileparts(mfilename('fullpath')), 'functions'));
fout = fullfile(results_dir(), 'sv_numbers.txt');
if exist(fout, 'file'), delete(fout); end
diary(fout);
sweeps = {
  % label           main file              sv file      ub files                       unit
  {'Fig. 5',  'fig5_snr',            'sv_fig5',  {'sv_ub_fig5lo', 'sv_ub_fig5hi'}, '$P_{\rm tot}/\sigma^2=%g$\,dB'}
  {'Fig. 7(a)', 'fig7_region',       'sv_fig7a', {'sv_ub_fig7a'},                  '$A=%g\lambda$'}
  {'Fig. 7(b)', 'extra_num_antennas', 'sv_fig7b', {'sv_ub_fig7b'},                 '$N=%g$'}
  {'Fig. 8(a)', 'extra_num_users',    'sv_fig8a', {'sv_ub_fig8a'},                 '$M=%g$'}
  {'Fig. 8(b)', 'fig8_rician_b',      'sv_fig8b', {'sv_ub_fig8b'},                 '$\kappa_{\rm e}=%g$\,dB'}};
T1 = {};  T2 = {};
fprintf('MA with steered AN vs proposed (two-timescale, 100 drops, i.i.d. NLoS as in main.tex)\n');
fprintf('%-10s %8s %9s %9s %8s %7s %6s %9s\n', 'sweep', 'value', 'proposed', 'MA-ean', 'diff', 'SE', 'wins', 'MA-eanP');
for i = 1:numel(sweeps)
    sw = sweeps{i};
    rm = load_results(sw{2});  rs = load_results(sw{3});
    jp = find(strcmp(rm.schemes, 'MA_full'));  je = find(strcmp(rs.schemes, 'MA_ean'));
    jP = find(strcmp(rs.schemes, 'MA_eanP'));
    for v = 1:numel(rm.values)
        dp = squeeze(rm.essrDrops(v, jp, :));  de = squeeze(rs.essrDrops(v, je, :));
        dd = de - dp;
        eP = NaN;  if ~isempty(jP), eP = rs.essr(v, jP); end
        fprintf('%-10s %8g %9.3f %9.3f %8.3f %7.3f %6d %9.3f\n', sw{1}, rm.values(v), mean(dp), mean(de), ...
                mean(dd), std(dd)/sqrt(numel(dd)), nnz(dd > 0), eP);
        T1{end+1} = sprintf('%s & %s & %.2f & %.2f & %+.2f & %d\\%% \\\\', sw{1}, strrep(sw{5}, '%g', sprintf('%g', rm.values(v))), ...
                            mean(dp), mean(de), mean(dd), round(100*nnz(dd > 0)/numel(dd)));  %#ok<AGROW>
    end
end
fprintf('\nSingle-stage (instantaneous-CSI) upper bound, correlated NLoS field (paired on its drops)\n');
fprintf('%-10s %8s %5s %8s %8s %8s %8s %8s %7s %7s %7s %7s\n', 'sweep', 'value', 'drops', 'UB', 'UBiso', 'UBdir', ...
        'UB-prop', 'UB-ean', 'dirBest', 'move', 'dProp', 'dEan');
for i = 1:numel(sweeps)
    sw = sweeps{i};
    for f = sw{4}
        r = load_results(f{1});
        if isempty(r), fprintf('%-10s (missing %s)\n', sw{1}, f{1}); continue; end
        for v = 1:numel(r.values)
            ubv = r.essrUB(v, :);
            g1 = ubv - r.essrPropCorr(v, :);  g2 = ubv - r.essrEanCorr(v, :);
            dirBest = mean(r.essrDir(v, :) >= r.essrIso(v, :));
            mv = mean(r.moveDir(v, :).*(r.essrDir(v, :) >= r.essrIso(v, :)) + r.moveIso(v, :).*(r.essrDir(v, :) < r.essrIso(v, :)));
            dP = mean(r.essrPropCorr(v, :) - r.essrPropIid(v, :));  dE = mean(r.essrEanCorr(v, :) - r.essrEanIid(v, :));
            fprintf('%-10s %8g %5d %8.3f %8.3f %8.3f %8.3f %8.3f %7.2f %7.2f %7.3f %7.3f\n', sw{1}, r.values(v), ...
                    numel(r.drops), mean(ubv), mean(r.essrIso(v, :)), mean(r.essrDir(v, :)), mean(g1), mean(g2), ...
                    dirBest, mv, dP, dE);
            T2{end+1} = sprintf('%s & %s & %.2f & %.2f & %+.2f & %+.2f & %+.2f & %d\\%% & %.2f \\\\', sw{1}, strrep(sw{5}, '%g', sprintf('%g', r.values(v))), ...
                                mean(ubv), mean(r.essrIso(v, :)), mean(r.essrIso(v, :) - r.essrPropCorr(v, :)), mean(g1), mean(g2), round(100*dirBest), mv);  %#ok<AGROW>
        end
    end
end
r = load_results('sv_aod');
fprintf('\nRobustness: ESSR versus the AoD error of Eve at the BS (20 dB, 100 drops)\n');
fprintf('%-8s', 'err');  fprintf('%12s', r.schemes{:});  fprintf('\n');
T3 = {};
order = {'MA_full', 'MA_ean', 'MA_rate', 'FPA_ean', 'FPA_full'};
for v = 1:numel(r.values)
    fprintf('%-8g', r.values(v));  fprintf('%12.3f', r.essr(v, :));  fprintf('\n');
    row = sprintf('%g', r.values(v));
    for k = 1:numel(order)
        row = [row, sprintf(' & %.2f', r.essr(v, strcmp(r.schemes, order{k})))]; %#ok<AGROW>
    end
    T3{end+1} = [row ' \\']; %#ok<AGROW>
end
jp = strcmp(r.schemes, 'MA_full');  je = strcmp(r.schemes, 'MA_ean');
for v = 1:numel(r.values)
    dd = squeeze(r.essrDrops(v, je, :) - r.essrDrops(v, jp, :));
    fprintf('err %g: MA-ean - proposed %.3f (SE %.3f, wins %d/100)\n', r.values(v), mean(dd), std(dd)/sqrt(numel(dd)), nnz(dd > 0));
end
% consistency: the recomputed proposed design equals the stored Fig. 5 curve
f5 = load_results('fig5_snr');  s5 = load_results('sv_fig5');
fprintf('\nmax |recomputed - stored| proposed ESSR over Fig. 5 (bps/Hz): %.2e\n', ...
        max(abs(s5.essr(:, strcmp(s5.schemes, 'MA_full')) - f5.essr(:, strcmp(f5.schemes, 'MA_full')))));
fprintf('AoD error 0: proposed ESSR %.4f vs stored Fig. 5 at 20 dB %.4f\n', r.essr(1, jp), ...
        f5.essr(f5.values == 20, strcmp(f5.schemes, 'MA_full')));
diary off;
write_rows('sv_table_steered.tex', T1);  write_rows('sv_table_single.tex', T2);  write_rows('sv_table_aod.tex', T3);
end

function write_rows(name, rows)
fid = fopen(fullfile(results_dir(), name), 'w');
fprintf(fid, '%s\n', rows{:});
fclose(fid);
end

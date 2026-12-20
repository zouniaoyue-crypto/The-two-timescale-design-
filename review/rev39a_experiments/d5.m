CM = '/home/user/The-two-timescale-design-/manuscript/code_matlab';  cd(CM);  addpath(CM);  addpath(fullfile(CM, 'functions'));
ld = @(f) getfield(load(fullfile('results', [f '.mat'])), 'res');
f5 = ld('fig5_snr');  keys = main_schemes();  col = @(r, k) find(strcmp(r.schemes, k), 1);
Y = cell2mat(cellfun(@(k) f5.essr(:, col(f5, k)), keys, 'UniformOutput', false));
A = cell2mat(cellfun(@(k) f5.anfrac(:, col(f5, k)), keys, 'UniformOutput', false));
fprintf('SNR | %s\n', strjoin(keys, ' '));
for i = 1:numel(f5.values), fprintf('%3g | %s | AN %s\n', f5.values(i), mat2str(Y(i, :), 4), mat2str(A(i, :), 3)); end
s = fig_style();  W = (s.width - s.margins(1) - s.margins(3))*25.4;  H = (s.height - s.margins(2) - s.margins(4))*25.4;
fprintf('plot area %.1f x %.1f mm (margins %s)\n', W, H, mat2str(s.margins));
opts = {[0 30], [0 35]; [10 30], [5 35]; [10 30], [6 34]; [10 30], [8 34]; [5 30], [0 35]};
for o = 1:size(opts, 1)
    xl = opts{o, 1};  yl = opts{o, 2};  in = f5.values >= xl(1) & f5.values <= xl(2);
    sy = H/diff(yl);  sx = W/diff(xl);
    Z = sort(Y(in, :), 2);  g = diff(Z, 1, 2)*sy;               % vertical gaps between adjacent curves (mm)
    % perpendicular gap: vertical gap times cos(angle) of the local slope (mean slope of the curves)
    sl = gradient(mean(Y, 2), f5.values);  ang = atan(sl(in)*sy/sx);
    gp = g.*cos(ang);
    x20 = find(f5.values(in) == 20);
    fprintf('x %s y %s: min adjacent gap per SNR (mm) %s | at 20 dB: %s mm | perp. at 20 dB min %.2f | proposed-isotropic at 20 dB %.2f mm\n', ...
        mat2str(xl), mat2str(yl), mat2str(min(g, [], 2)', 2), mat2str(g(x20, :), 2), min(gp(x20, :)), (Y(f5.values == 20, 1) - Y(f5.values == 20, 2))*sy);
end

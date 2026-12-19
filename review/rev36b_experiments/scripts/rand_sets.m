function TT = rand_sets(K, N, A, Dmin)
% rev36b scratch: K random feasible placements of N antennas in [-A/2, A/2]^2 with minimum
% distance Dmin (sequential uniform placement with rejection, as random_positions.m), K x N x 2
TT = nan(K, N, 2);
for n = 1:N
    pend = (1:K).';
    for it = 1:100000
        c = (rand(numel(pend), 2) - 0.5) * A;
        ok = true(numel(pend), 1);
        for j = 1:n-1
            P = reshape(TT(pend, j, :), [], 2);
            ok = ok & (sum((P - c).^2, 2) >= Dmin^2);
        end
        TT(pend(ok), n, :) = reshape(c(ok, :), [], 1, 2);
        pend = pend(~ok);
        if isempty(pend), break; end
    end
    assert(isempty(pend), 'rand_sets: placement failed');
end
end

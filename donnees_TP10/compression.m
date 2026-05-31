function [Y_modifie, taux_compression] = compression(Y, K)
    [Nf, Nt] = size(Y);
    K = max(1, min(Nf, round(K)));
    Y_modifie = zeros(size(Y));
    nb_gardes = 0;
    for t = 1:Nt
        a = abs(Y(:,t));
        idx = maxk(a, K);
        thr = idx(end);
        m = (a >= thr);
        Y_modifie(:,t) = Y(:,t) .* m;
        nb_gardes = nb_gardes + nnz(m);
    end
    taux_compression = 1 - nb_gardes / numel(Y);
end
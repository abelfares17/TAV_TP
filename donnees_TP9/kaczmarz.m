function f = kaczmarz(s,W,n_boucles)
    % Initialisation de f
    [n_u,n_theta] = size(s);
    N_S = n_u*n_theta;
    f=sparse(size(W,2),1);
    
    % Calcul des normes au carré des lignes avant la boucle
    w_l = full(sum(W.^2, 2));
    % Vectorisation du sinogramme
    svec = s(:);

    for k=1:n_boucles
        for i=1:N_S

            if w_l(i) == 0
                continue;
            else
                wi = W(i,:);
                % Mise à jour
                f = f + ((svec(i) - W(i,:)*f)*(wi.'))/(w_l(i));
            end

        end
    end

end
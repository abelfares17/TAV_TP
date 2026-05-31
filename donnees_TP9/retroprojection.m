function f = retroprojection(S, theta, n_u, n_lignes, n_colonnes)
    n_theta = length(theta);
    % Conversion en degrés
    theta = theta * pi/180;
    % Origine de l'axe u au centre
    u0 = (n_u + 1) / 2;

    % Centres de l'image
    cx = (n_colonnes + 1) / 2;
    cy = (n_lignes   + 1) / 2;

    f = zeros(n_lignes, n_colonnes);

    for k = 1:n_theta
        ct = cos(theta(k));
        st = sin(theta(k));

        for l = 1:n_lignes
            for c = 1:n_colonnes

                % Coordonnées centrées
                x = c - cx;
                y = -(l - cy);

                % Coordonnée u pour l'angle theta(k)
                u = x*ct + y*st;

                % Conversion u
                u_idx = u + u0;

                % Interpolation linéaire sur u
                u1 = floor(u_idx);
                u2 = u1 + 1;
                a  = u_idx - u1;

                % Gestion des bords
                if (u1 < 1) || (u2 > n_u)
                    continue;
                end

                % Accumulation rétroprojection
                f(l,c) = f(l,c) + (1-a)*S(u1,k) + a*S(u2,k);
            end
        end
    end

    % Normalisation
    f = f / n_theta;
end
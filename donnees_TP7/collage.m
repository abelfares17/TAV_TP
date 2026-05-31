function u = collage(r,s,interieur)
    u = r;
    nb_lignes = size(r,1);
    nb_colonnes = size(r,2);
    N = nb_lignes * nb_colonnes;
    e = ones(N,1);
    Dx = spdiags([-e e],[0 nb_lignes],N,N);
    Dx(end-nb_lignes+1:end,:) = 0;
    Dy = spdiags([-e e],[0 1],N,N);
    Dy(nb_lignes:nb_lignes:end,:) = 0;
    A = -(Dx')*Dx - (Dy')*Dy;
    bord_r = true(nb_lignes, nb_colonnes);
    bord_r(2:end-1, 2:end-1) = false;
    
    idx_bord = find(bord_r(:));
    n_bord = numel(idx_bord);
    
    A(idx_bord,:) = 0;
    A = sparse(A);
    A(idx_bord, idx_bord) = speye(n_bord);   % impose u = r sur le bord
    for k = 1:size(r,3)
        r_k = r(:,:,k);
        r_k = r_k(:);
        g_k_x = Dx * r_k;
        g_k_y = Dy * r_k; 
        s_k = s(:,:,k);
        s_k = s_k(:);
        s_x = Dx*s_k;
        s_y = Dy*s_k;
        g_k_x(interieur) = s_x(interieur);
        g_k_y(interieur) = s_y(interieur);
        b_k = -(Dx')*g_k_x - (Dy')*g_k_y;
        b_k(idx_bord) = r_k(idx_bord);
        u_k = A\b_k;
        u(:,:,k) = reshape(u_k, nb_lignes, nb_colonnes);
    end
end
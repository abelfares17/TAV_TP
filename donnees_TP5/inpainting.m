function u_kp1 = inpainting(b, u_k, D, lambda, Dx, Dy, epsilon)
    % b, u_k : Mx3
    M = size(u_k,1);

    % gradients pour chaque canal (Mx3)
    gx = Dx * u_k;
    gy = Dy * u_k;

    % TV vectorielle : un poids par pixel (Mx1)
    g2 = sum(gx.^2 + gy.^2, 2);
    w = 1 ./ sqrt(g2 + epsilon);

    W = spdiags(w, 0, M, M);

    % A_k = D + lambda*(Dx'*W*Dx + Dy'*W*Dy)
    A_k = D + lambda * (Dx' * W * Dx + Dy' * W * Dy);

    % solve pour les 3 canaux en une fois
    u_kp1 = A_k \ (D * b);
end
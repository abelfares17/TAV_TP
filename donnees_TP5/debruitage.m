function u_kp1 = debruitage(b,u_k,lambda,Dx,Dy,epsilon)
    N = length(u_k);
    gx = Dx * u_k;
    gy = Dy * u_k;

    w = 1 ./ sqrt(gx.^2 + gy.^2 + epsilon);
    W = spdiags(w,0,N,N);
    A_k = speye(N) - lambda*(-(Dx')*W*Dx -(Dy')*W*Dy); 
    u_kp1 = A_k \ b;
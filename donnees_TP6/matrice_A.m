function A = matrice_A(N,alpha,beta,gamma)
    I = speye(N);
    D2 = spdiags(-2,0,N,N)+spdiags(1,-1,N,N) + spdiags(1,1,N,N);
    D2(1,N) = 1;
    D2(N,1) = 1;
    A = I + gamma*(alpha*D2 - beta*(D2')*D2);
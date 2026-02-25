function k = recuit_simule(k,AD,beta,T)
[H,W,N] = size(AD);
for i=1:H
    for j=1:W
        k_rand = randi(N);
        while (k_rand == k(i,j))
            k_rand = randi(N);
        end
        Vois = (k(max(1,i-1):min(H,i+1),max(1,j-1):min(W,j+1))~=k(i,j));
        U = AD(i,j,k(i,j)) + beta * (sum(Vois,"all"));
        Vois_rand = (k(max(1,i-1):min(H,i+1),max(1,j-1):min(W,j+1))~=k_rand);
        U_rand = AD(i,j,k_rand) + beta * (sum(Vois_rand,"all")-1);
        if U_rand < U
            k(i,j)=k_rand;
        else
            proba = exp(-(U_rand-U)/T);
            if rand < proba
                k(i,j)=k_rand;
            end
        end
    end
end

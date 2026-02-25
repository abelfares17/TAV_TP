function AD = attache_aux_donnees(I,moyennes,variances)
H = size(I,1);
W = size(I,2);
N = length(moyennes);
AD = zeros(H,W,N);
for i= 1:N
    AD(:,:,i) = (1/2)*(log(variances(i)) + (1/variances(i)) * (I-moyennes(i)).^2);
end
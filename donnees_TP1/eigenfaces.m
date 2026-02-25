function W = eigenfaces(X_c)
n = size(X_c,2);
p = size(X_c,1);
sigma_2 = (1/n)*X_c'*X_c;
[V,D] = eig(sigma_2);
[~,I] = sort(diag(D), 'descend');
V_sorted = V(:,I);
V_sorted = V_sorted(:, 1:end-1);
V_sorted = X_c*V_sorted;
norme = sqrt(sum(V_sorted.^2));
W = V_sorted./repmat(norme,p,1);
end

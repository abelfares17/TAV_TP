function parametres_estim = max_vraisemblance_2(D_app,parametres_test,sigma)

n = size(parametres_test,1);
vraissemblance = zeros(n,1);
P = 0.5;
for i=1:n
    residus_1 = calcul_r(D_app, parametres_test(i,1,:));
    residus_2 = calcul_r(D_app, parametres_test(i,2,:));
    vraissemblance(i,1) = sum(log((P/sigma)*exp(-(1/(2*sigma^2))*residus_1.^2) + (P/sigma)*exp(-(1/(2*sigma^2))*residus_2.^2)));
end
[~, ind] = max(vraissemblance);
parametres_estim = [parametres_test(ind,1,:);parametres_test(ind,2,:)];
end
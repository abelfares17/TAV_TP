function parametres_MV = max_vraisemblance(D_app,parametres_test)
n = size(parametres_test,1);
vraissemblance = zeros(n,1);
for i=1:n
    residus = calcul_r(D_app, parametres_test(i,:));
    residus_carre = residus.^2;
    vraissemblance(i,1) = sum(residus_carre);
end
[~, ind] = min(vraissemblance);
parametres_MV = parametres_test(ind,:);
end
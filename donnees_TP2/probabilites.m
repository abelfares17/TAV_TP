function probas = probabilites(D_app,parametres_estim,sigma)
residus_1 = calcul_r(D_app, parametres_estim(1,:));
residus_2 = calcul_r(D_app, parametres_estim(2,:));
row_1 = 1/(2*sigma)*exp(-residus_1.^2/(2*sigma^2));
row_2 = 1/(2*sigma)*exp(-residus_2.^2/(2*sigma^2));
probas = [row_1;row_2];

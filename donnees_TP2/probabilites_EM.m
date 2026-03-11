function probas = probabilites_EM(D_app,parametres_estim,proportion_1,proportion_2,sigma)
residus_1 = calcul_r(D_app, parametres_estim(1,:));
residus_2 = calcul_r(D_app, parametres_estim(2,:));
row_1 = proportion_1/(2*sigma)*exp(-residus_1.^2/(2*sigma^2));
row_2 = proportion_2/(2*sigma)*exp(-residus_2.^2/(2*sigma^2));
total = row_1 + row_2;
probas = [row_1./total;row_2./total];

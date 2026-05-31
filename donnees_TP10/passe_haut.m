function Y_modifie = passe_haut(Y, valeurs_f, fc)
    Y_modifie = Y;
    idx_stop = (valeurs_f < fc);
    Y_modifie(idx_stop, :) = 0;
end
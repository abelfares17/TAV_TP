function y_modifie = etirement_temporel(y, vitesse)
    N = 2048;
    D = 512;
    fenetre = 'hann';	
    Y = TFCT(y,N,D,fenetre);
    Da = D;
    alpha = 1/vitesse;
    Ds = round(alpha * Da);
    mag = abs(Y);
    phi = angle(Y);
    
end
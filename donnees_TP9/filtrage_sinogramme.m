function S_f = filtrage_sinogramme(S)
    [n_u, n_theta] = size(S);

    % Grille de fréquences normalisées centrée
    nu = linspace(-0.5, 0.5, n_u).';
    H  = abs(nu);

    S_f = zeros(n_u, n_theta);

    for k = 1:n_theta
        p = S(:,k);

        % FFT centrée
        P = fftshift(fft(p));

        % Filtrage Ram-Lak
        P_f = H .* P;

        % Retour domaine spatial
        S_f(:,k) = real(ifft(ifftshift(P_f)));
    end
end
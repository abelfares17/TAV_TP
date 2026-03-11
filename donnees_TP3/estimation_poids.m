function [poids,argument] = estimation_poids(mu,sigma,liste_nvg,F)
    mu = mu(:).';                 % 1xN
    sigma = sigma(:).';           % 1xN
    x = liste_nvg(:);             % 256x1
    F = F(:);                     % 256x1
    N = numel(mu);

    % Construire A (256xN) : A(x,i) = g_i(x)
    A = zeros(numel(x), N);
    for i = 1:N
        A(:,i) = (1./(sigma(i)*sqrt(2*pi))) .* exp(-(x-mu(i)).^2 ./ (2*sigma(i)^2));
    end

    % Estimation des poids
    p = A \ F;

    % Normalisation pour obtenir sum(p)=1 (melange)
    s = sum(p);
    if s > 0
        p = p / s;
    else
        % cas A tres mauvais -> uniforme
        p = ones(N,1)/N;
    end

    residu = A*p - F;
    argument = sum(residu.^2);

    poids = p(:).';
end
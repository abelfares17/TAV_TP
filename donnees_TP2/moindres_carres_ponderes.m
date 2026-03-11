function X = moindres_carres_ponderes(D_app,w)
x = D_app(1,:).';
y = D_app(2,:).';
N = numel(x);
%matrice A
A = [x.^2, x.*y, y.^2, x, y, ones(N,1)];
%racine carre des poids
w = w(:);
sw = sqrt(w);
%matrice A ponderee
Aw = A .* sw;
%contrainte
C = [1 0 1 0 0 0];
%Systeme final
A_aug = [Aw; C];
b_aug = [zeros(N,1); 1];

X = A_aug \ b_aug;
end
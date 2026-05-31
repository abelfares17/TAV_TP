clear;
close all;

% Lecture de l'image u :
u = imread('Images/Barbara.png');
if ndims(u) == 3
    u = rgb2gray(u);      % cas RGB
else
    u = im2gray(u);       % cas déjà 2D (ou indexée)
end

u = double(u);
[nb_lignes,nb_colonnes] = size(u);

% Calcul du spectre s de l'image u :
s = fft2(u);
s = fftshift(s);			% Permet de positionner l'origine (0,0) au centre

% Partition de s :
[nu_x,nu_y] = meshgrid(1:nb_colonnes,1:nb_lignes);
nu_x = nu_x/nb_colonnes-0.5;
nu_y = nu_y/nb_lignes-0.5;

nu = 0.05;
rho = sqrt(nu_x.^2 + nu_y.^2);
phi = 1 ./ (1 + rho/nu);

% Calcul du spectre filtre :
s_filtre = phi.*s;

% Calcul de l'image filtree :
u_filtre = real(ifft2(ifftshift(s_filtre)));

% Mise en place de la figure pour affichage :
taille_ecran = get(0,'ScreenSize');
L = taille_ecran(3);
H = taille_ecran(4);
figure('Name','Decomposition par modification du spectre','Position',[0.2*L,0,0.8*L,H]);

% Affichage des images u, u_filtre et u-u_filtre :
subplot(2,3,1);
affichage(u,'$x$','$y$','Image');
subplot(2,3,2);
affichage(u_filtre,'$x$','$y$','Image filtree');
subplot(2,3,3);
affichage(u-u_filtre,'$x$','$y$','Image complementaire');

% Affichage du logarithme du module des spectres s, s_filtre et s-s_filtre :
subplot(2,3,4);
affichage(log(abs(s)),'$\nu_x$','$\nu_y$','Spectre');
subplot(2,3,5);
affichage(log(abs(s_filtre)),'$\nu_x$','$\nu_y$','Spectre filtre');
subplot(2,3,6);
affichage(log(abs(s-s_filtre)),'$\nu_x$','$\nu_y$','Spectre complementaire');

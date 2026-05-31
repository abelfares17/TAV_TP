clear;
close all;
taille_ecran = get(0,'ScreenSize');
L = taille_ecran(3);
H = taille_ecran(4);

% Lecture de l'image a segmenter :
I = imread('IRM.png');
[nb_lignes,nb_colonnes,nb_canaux] = size(I);
if nb_canaux==3
	I = rgb2gray(I);
end
I = double(I);
I = I/max(I(:));

% Affichage de l'image non filtree :
figure('Name','Champ de force externe','Position',[0.1*L,0.1*H,0.9*L,0.7*H]);
subplot(1,2,1);
imagesc(I);
colormap gray;
axis image off;
title('Image a segmenter','FontSize',20);
drawnow;

% Paramètres de l'itération
mu_GVF = 0.2;
gamma_GVF = 0.15;

% Champ de force externe :
[Ix,Iy] = gradient(I);
Eext = Ix.^2 + Iy.^2;
[Fx,Fy] = gradient(Eext);
Fx_0 = Fx;
Fy_0 = Fy;
norme2 = Fx_0.^2 + Fy_0.^2;
norme2 = norme2 / (max(norme2(:)) + eps);
% Diffusion du champ de force externe GVF
for iter=1:300
    Fx = Fx + gamma_GVF*(mu_GVF*del2(Fx) - norme2.*(Fx - Fx_0));
    Fy = Fy + gamma_GVF*(mu_GVF*del2(Fy) - norme2.*(Fy - Fy_0));
end
% Normalisation du champ de force externe pour l'affichage :
norme = sqrt(Fx.*Fx+Fy.*Fy);
Fx_normalise = Fx./(norme+eps);
Fy_normalise = Fy./(norme+eps);

% Affichage du champ de force externe :
subplot(1,2,2);
imagesc(I);
colormap gray;
axis image off;
hold on;
pas_fleches = 5;
taille_fleches = 1;
[x,y] = meshgrid(1:pas_fleches:nb_colonnes,1:pas_fleches:nb_lignes);
Fx_normalise_quiver = Fx_normalise(1:pas_fleches:nb_lignes,1:pas_fleches:nb_colonnes);
Fy_normalise_quiver = Fy_normalise(1:pas_fleches:nb_lignes,1:pas_fleches:nb_colonnes);
hq = quiver(x,y,Fx_normalise_quiver,Fy_normalise_quiver,taille_fleches);
set(hq,'LineWidth',1,'Color',[1,0,0]);
title('Champ de force externe elementaire','FontSize',20);

save force_externe;

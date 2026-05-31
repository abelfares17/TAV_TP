clear;
close all;

taille_ecran = get(0,'ScreenSize');
L = taille_ecran(3);
H = taille_ecran(4);

% Lecture de rose.jpg et conversion en Lab
img_rgb = im2double(imread('Images/rose.jpg'));
img_lab = rgb2lab(img_rgb);

% Initialisation de la source s
s = img_lab;
[nb_lignes_s, nb_colonnes_s, nb_canaux] = size(s);

% Initialisation de la cible c et annulation des canaux a et b
c = img_lab;
c(:,:,2) = 0;
c(:,:,3) = 0;
[nb_lignes_c, nb_colonnes_c, ~] = size(c);

% Mise en place figure
figure('Name','Photomontage naif','Position',[0.1*L,0.1*H,0.9*L,0.7*H]);

% Affichage source
subplot(1,2,1);
imagesc(lab2rgb(s));
axis image off;
title('Image source (rose, Lab)','FontSize',20);
hold on;

% Selection et affichage d'un polygone p dans s
disp('Selectionnez un polygone (double-clic pour valider)');
[p, x_p, y_p] = roipoly(lab2rgb(s));
for k = 1:length(x_p)-1
    line([x_p(k) x_p(k+1)], [y_p(k) y_p(k+1)], 'Color','r','LineWidth',2);
end

% Bornes du rectangle englobant de p
i_p = min(max(round(y_p),1), nb_lignes_s);
j_p = min(max(round(x_p),1), nb_colonnes_s);
i_p_min = min(i_p(:));
i_p_max = max(i_p(:));
j_p_min = min(j_p(:));
j_p_max = max(j_p(:));

% Affichage cible
subplot(1,2,2);
imagesc(lab2rgb(c));
axis image off;
title('Image cible (rose, Lab avec a=b=0)','FontSize',20);
hold on;

% Selection et affichage d'un rectangle r dans c
disp('Cliquez les deux extremites de la zone cible');
[x_r, y_r] = ginput(2);
i_r = min(max(round(y_r),1), nb_lignes_c);
j_r = min(max(round(x_r),1), nb_colonnes_c);
j_r_min = min(j_r(:));
j_r_max = max(j_r(:));
i_r_min = min(i_r(:));
i_r_max = max(i_r(:));

line([j_r_min j_r_max],[i_r_min,i_r_min],'Color','r','LineWidth',2);
line([j_r_min j_r_max],[i_r_max,i_r_max],'Color','r','LineWidth',2);
line([j_r_min j_r_min],[i_r_min,i_r_max],'Color','r','LineWidth',2);
line([j_r_max j_r_max],[i_r_min,i_r_max],'Color','r','LineWidth',2);

% Sous-matrice de c correspondant au rectangle r
r = c(i_r_min:i_r_max, j_r_min:j_r_max, :);

% Conserver s et p dans le rectangle englobant de p
s = s(i_p_min:i_p_max, j_p_min:j_p_max, :);
p = p(i_p_min:i_p_max, j_p_min:j_p_max);

% Redimensionnement de s et p aux dimensions de r
[nb_lignes_r, nb_colonnes_r, nb_canaux] = size(r);
s = imresize(s, [nb_lignes_r, nb_colonnes_r]);
p = imresize(p, [nb_lignes_r, nb_colonnes_r], 'nearest') > 0.5;

% Calcul et affichage de l'image resultat u
u = c;
interieur = find(p(:) > 0);
u(i_r_min:i_r_max, j_r_min:j_r_max, :) = collage(double(r), double(s), interieur);

% Affichage final
hold off;
imagesc(lab2rgb(u));
axis image off;
title('Resultat du photomontage (Lab)','FontSize',20);
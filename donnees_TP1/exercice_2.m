clear;
close all;

load clusters;

% Affichage d'une image par individu de l'ensemble d'apprentissage :
figure('Name','Individus de EA','Position',[0.2*L,0.2*H,0.2*L,0.8*H]);
colormap gray;
for j = 1:n_ind
	img = reshape(X(:,(j-1)*n_pos+1),n_lig,n_col);
	subplot(n_ind,1,j);
	imagesc(img);
	axis image;
	axis off;
	title({['Individu numero ' num2str(numeros_individus(j))]},'FontSize',20);
end
drawnow;

% Tirage aleatoire d'une image de test :
individu = randi(15);
posture = randi(6);
fichier = [chemin '/i' num2str(individu,'%02d') num2str(posture,'%1d') '.mat'];
load(fichier);
img = eval(['i' num2str(individu,'%02d') num2str(posture,'%1d')]);

% Affichage de l'image de test :
figure('Name','Image tiree aleatoirement','Position',[0.4*L,0.2*H,0.6*L,0.5*H]);
colormap gray;
imagesc(img);
axis image;
axis off;


% Tirage aleatoire d'une image de test (parmi les 90 images)

individu = randi(15);   % 15 individus au total
posture  = randi(6);    % 6 postures au total

fichier = [chemin '/i' num2str(individu,'%02d') num2str(posture,'%1d') '.mat'];
load(fichier);
img = double(eval(['i' num2str(individu,'%02d') num2str(posture,'%1d')]));

% Vectorisation :
x_test = img(:);

% Affichage de l'image de test
figure('Name','Image tiree aleatoirement','Position',[0.4*L,0.2*H,0.6*L,0.5*H]);
colormap gray;
imagesc(img);
axis image;
axis off;
title(sprintf('Test : individu %02d, posture %d', individu, posture), 'FontSize', 18);

% Projection sur les 3 premieres composantes principales
y = W(:,1:3)' * (x_test - X_moyen);

% Distances aux centroïdes des clusters EA
d = sqrt(sum((C_3 - y(:)').^2, 2));
[dmin, kmin] = min(d);

% Decision connu / inconnu
% Seuil : on en construit un simple et cohérent a partir de la dispersion des clusters
seuil = 3 * mean([ecart_x, ecart_y, ecart_z]);

if dmin < seuil
    msg = sprintf('Reconnu (EA) : cluster %d | dmin = %.3f < seuil = %.3f', kmin, dmin, seuil);
else
    msg = sprintf('Inconnu : dmin = %.3f >= seuil = %.3f', dmin, seuil);
end

disp(msg);
title({sprintf('Test : individu %02d, posture %d', individu, posture), msg}, 'FontSize', 14);

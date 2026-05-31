%--------------------------------------------------------------------------
% ENSEEIHT - 2SN MM - Traitement des donnees audio-visuelles
% TP5 - Restauration d'images
% exercice_2_bis : debruitage avec inpainting (image RVB)
%--------------------------------------------------------------------------

clear
close all
clc

% Mise en place de la figure pour affichage :
taille_ecran = get(0,'ScreenSize');
L = taille_ecran(3);
H = taille_ecran(4);

% Lecture de l'image :
%u_0 = double(imread('Images/cameraman_avec_bruit.tif'));
u_0 = double(imread('Images/grenouille_avec_texte.png'));
[nb_lignes,nb_colonnes,nb_canaux] = size(u_0);
u_max = max(u_0(:));

% --- Détection automatique du défaut (jaune) pour construire D ---

I_rgb = u_0;  % nb_lignes x nb_colonnes x 3, déjà en double

R = I_rgb(:,:,1);
G = I_rgb(:,:,2);
B = I_rgb(:,:,3);

% Score "jaune" simple : (R et G grands) et (B petit)
yellow_score = min(R,G) - B;

% Seuil automatique (robuste) : quantile élevé
thr = prctile(yellow_score(:), 99.5);     % ajuste 99..99.9 si besoin

mask_hole = (yellow_score >= thr);        % 1 = défaut à inpaint
mask_known = ~mask_hole;                  % 1 = connu

% (Option) Nettoyage morphologique pour enlever les faux positifs
mask_hole = bwareaopen(mask_hole, 20);    % supprime petits blobs (à ajuster)
mask_hole = imdilate(mask_hole, strel('disk',1));
mask_hole = imerode(mask_hole, strel('disk',1));
mask_known = ~mask_hole;

% Construction de d et D = diag(d)
d = double(mask_known(:));
M = nb_lignes * nb_colonnes;
D = spdiags(d, 0, M, M);

% Affichage de l'image :
subplot(1,3,1)
	imagesc(max(0,min(1,u_0/u_max)),[0 1])
	if nb_canaux==1
		colormap gray
	end
	axis image off
	title('Image bruitee','FontSize',20)

% Affichage de l'image restauree a l'iteration 0 :
subplot(1,3,2)
	imagesc(max(0,min(1,u_0/u_max)),[0 1])
	if nb_canaux==1
		colormap gray
	end
	axis image off
	title('Image restauree (iteration 0)','FontSize',20)
drawnow nocallbacks

% Vectorisation des canaux de u_0 :
nb_pixels = nb_lignes*nb_colonnes;
u_0 = reshape(u_0,[nb_pixels nb_canaux]);

% Parametre pour garantir la differentiabilite de la variation totale :
epsilon = 0.01;

% Operateur gradient :
e = ones(nb_pixels,1);
Dx = spdiags([-e e],[0 nb_lignes],nb_pixels,nb_pixels);
Dx(end-nb_lignes+1:end,:) = 0;
Dy = spdiags([-e e],[0 1],nb_pixels,nb_pixels);
Dy(nb_lignes:nb_lignes:end,:) = 0;

% Second membre b du systeme :
b = u_0;
		
% Point fixe :
lambda = 15;			% Poids de la regularisation
u_k = u_0;
convergence = +Inf;
iteration = 0;

while convergence > 1e-3

	% Incrementation du nombre d'iterations :
	iteration = iteration + 1;

	% Iteration (6) :
	u_kp1 = inpainting(b,u_k,D,lambda,Dx,Dy,epsilon);

	% Test de convergence :
	convergence = norm(u_kp1(:)-u_k(:))/norm(u_k(:));

	% Mise a jour de l'image courante u_k :
	u_k = u_kp1;

	% Affichage de l'image restauree a chaque iteration :
	subplot(1,3,2)
		imagesc(max(0,min(1,reshape(u_k,[nb_lignes nb_colonnes nb_canaux])/u_max)),[0 1])
		if nb_canaux==1
			colormap gray
		end
		axis image off
		title(['Image restauree (iteration ' num2str(iteration) ')'],'FontSize',20)
        
    subplot(1,3,3)
        imagesc(max(0,min(1,(reshape(u_0-u_k,[nb_lignes nb_colonnes nb_canaux])/u_max+1)/2)),[0 1])
        if nb_canaux==1
			colormap gray
        end
		axis image off
        title(['Soustraction de la solution (iteration ' num2str(iteration) ')'],'FontSize',20)    
        
	drawnow nocallbacks
	pause(0.1)

end

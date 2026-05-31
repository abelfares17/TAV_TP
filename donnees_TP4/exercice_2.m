clear;
close all;

taille_ecran = get(0,'ScreenSize');
L = taille_ecran(3);
H = taille_ecran(4);

% Parametres :
N = 50;					% Nombre de disques d'une configuration
R = 7;					% Rayon des disques
seuil = 2*R^2;
beta = 1;
S = 140;
gamma = 5;
%T = 0.1;
lambda = 100;
alpha = 0.99;
nb_points_affichage_disque = 30;
increment_angulaire = 2*pi/nb_points_affichage_disque;
theta = 0:increment_angulaire:2*pi;
rose = [253 108 158]/255;
q_max = 75;
nb_affichages = 1000;
pas_entre_affichages = max(1,floor(q_max/nb_affichages));
temps_pause = 0.0001;

% Lecture et affichage de l'image :
I = imread('colonie.png');
I = rgb2ycbcr(I);
I = double(I(:,:,1));
[nb_lignes,nb_colonnes] = size(I);
figure('Position',[0,0,L,0.58*H]);

liste_q = [];
liste_I = [];
liste_U = [];
U = [];
c = [];

% Recherche de la configuration optimale :
for q = 1:q_max
    %Naissances
    N_alea = poissrnd(lambda);
    % Tirage aleatoire de N nouveaux disques
    for i=1:N_alea
        c_alea = [nb_colonnes*rand nb_lignes*rand];
        c = [c ; c_alea];
        I_i = calcul_I_moyen(I,c_alea,R);
        liste_I = [liste_I ; I_i];
        U = [U; 1 - 2/(1 + exp(-gamma*((I_i/S)-1)))];
    end
    %Tri décroissant
    [U,ind] = sort(U,'descend');
    c = c(ind,:);
    liste_I = liste_I(ind);
    %Calcul des delta d'énergie/Mort
    indice = 1;
    while indice <= size(c,1)
        %Calculer le nombre de recouvrement
        c_sans_ind = c([1:indice-1, indice+1:end], :);
        nb_rec = 0;
         
        if ~isempty(c_sans_ind)
            distances_carrees = sum((c_sans_ind - c(indice, :)).^2, 2);
            nb_rec = sum(distances_carrees <= 2* R^2);
        end
        %Calculer le delta d'energie
        delta = -U(indice) -beta * nb_rec;
        if delta < 0
            c(indice,:) = [];
            U(indice) = [];
            liste_I(indice) = [];
        else
            indice = indice + 1;
        end
    end

    %Update du paramètre de boucle
    lambda = lambda * alpha;
    %Calcul de l'énergie totale
    U_totale = sum(U);
    nb_rec_tot = 0;
    for i = 1:size(c, 1)-1
        distances_carrees = sum((c(i+1:end, :) - c(i, :)).^2, 2);
        nb_rec_tot = nb_rec_tot + sum(distances_carrees <= 2 * R^2);
    end
    U_totale = U_totale + beta * nb_rec_tot;
    %Affichage des centres
    hold off;
    subplot(1,2,1);
    imagesc(I);
	axis image;
    axis off;
	colormap gray;
	hold on;
	for j = 1:size(c,1)
		x_affich = c(j,1)+R*cos(theta);
		y_affich = c(j,2)+R*sin(theta);
		indices = find(x_affich>0 & x_affich<nb_colonnes & y_affich>0 & y_affich<nb_lignes);
		plot(x_affich(indices),y_affich(indices),'Color',rose,'LineWidth',3);
    end
    title(['Iteration ', num2str(q), ' : ', num2str(size(c, 1)), ' flamants trouves']);
    drawnow;
	
	% Courbe d'evolution de l'énergie totale :
	if rem(q,pas_entre_affichages)==0
		liste_q = [liste_q q];
		subplot(1,2,2);
        liste_U = [liste_U ; U_totale];
		plot(liste_q,liste_U,'.-','Color',rose,'LineWidth',3);
		axis([0 q_max -400 0]);
		set(gca,'FontSize',20);
		xlabel('Nombre d''iterations','FontSize',20);
		ylabel('Energie Totale','FontSize',20);
	end
end

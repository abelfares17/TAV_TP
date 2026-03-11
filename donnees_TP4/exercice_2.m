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
T = 0.1;
lambda = 100;
alpha = 0.99;
nb_points_affichage_disque = 30;
increment_angulaire = 2*pi/nb_points_affichage_disque;
theta = 0:increment_angulaire:2*pi;
rose = [253 108 158]/255;
q_max = 75;
nb_affichages = 1000;
pas_entre_affichages = floor(q_max/nb_affichages);
temps_pause = 0.0001;

% Lecture et affichage de l'image :
I = imread('colonie.png');
I = rgb2ycbcr(I);
I = double(I(:,:,1));
[nb_lignes,nb_colonnes] = size(I);
figure('Name',['Detection de ' num2str(N) ' flamants roses'],'Position',[0,0,L,0.58*H]);

liste_q = 0;
I_moyen_config;
liste_I_moyen_config;
I_moyen;
c;

% Affichage de la configuration initiale :
subplot(1,2,1);
imagesc(I);
axis image;
axis off;
colormap gray;
hold on;
for i = 1:N
	x_affich = c(i,1)+R*cos(theta);
	y_affich = c(i,2)+R*sin(theta);
	indices = find(x_affich>0 & x_affich<nb_colonnes & y_affich>0 & y_affich<nb_lignes);
	plot(x_affich(indices),y_affich(indices),'Color',rose,'LineWidth',3);
end
pause(temps_pause);

% Courbe d'evolution du niveau de gris moyen :
subplot(1,2,2);
plot(liste_q,liste_I_moyen_config,'.','Color',rose);
axis([0 q_max 0 255]);
set(gca,'FontSize',20);
xlabel('Nombre d''iterations','FontSize',20);
ylabel('Niveau de gris moyen','FontSize',20);

% Recherche de la configuration optimale :
for q = 1:q_max
    %Naissances
    N = poissrnd(lambda);
    % Tirage aleatoire de N nouveaux disques
    for i=1:N
        fini = false;
        while ~fini
	        c_alea = [nb_colonnes*rand nb_lignes*rand];
            c_dist = c - c_alea;
            c_dist = sum(c_dist.^2,2);
            seuils = sum(c_dist < seuil);
            if seuils == 0
                fini = true;
            end
        end
        c = [c ; c_alea];
        I_moyen = [I_moyen ;calcul_I_moyen(I,c_alea,R)];
    end
    %Calcul de l'energie de chaque disque
    U = 1 - 2/(1 + exp(-gamma * ((I_moyen/S)-1)));
    %Tri décroissant
    [~,ind] = sort(U,'descend');
    c = c(ind);
    %Calcul des delta d'énergie
    taille = size(c,1);
    for i=1:taille
        %Calculer le nombre de recouvrement
        c_dist = c - c(i);
        c_dist = sum(c_dist.^2);
        nb_recouvrements = sum(c_dist < seuil);
        %Calculer le delta d'energie
        delta_i = -U(i) -beta * nb_recouvrements;
        if delta_i < 0
           %Supprimer le centre
           c = [c(1:i-1,:);c(i+1:end,:)];
        end
    end

	% Si le disque propose est "meilleur", mises a jour :
	if I_moyen_nouv>I_moyen_cour
		c(i,:) = c_alea;
		I_moyen(i) = I_moyen_nouv;

		hold off;
		subplot(1,2,1);
		imagesc(I);
		axis image;
		axis off;
		colormap gray;
		hold on;
		for j = 1:N
			x_affich = c(j,1)+R*cos(theta);
			y_affich = c(j,2)+R*sin(theta);
			indices = find(x_affich>0 & x_affich<nb_colonnes & y_affich>0 & y_affich<nb_lignes);
			plot(x_affich(indices),y_affich(indices),'Color',rose,'LineWidth',3);
		end
		pause(temps_pause);
	end

	% Courbe d'evolution du niveau de gris moyen :
	if rem(q,pas_entre_affichages)==0
		liste_q = [liste_q q];
		I_moyen_config = mean(I_moyen);
		liste_I_moyen_config = [liste_I_moyen_config I_moyen_config];
		subplot(1,2,2);
		plot(liste_q,liste_I_moyen_config,'.-','Color',rose,'LineWidth',3);
		axis([0 q_max 0 255]);
		set(gca,'FontSize',20);
		xlabel('Nombre d''iterations','FontSize',20);
		ylabel('Niveau de gris moyen','FontSize',20);
	end
end

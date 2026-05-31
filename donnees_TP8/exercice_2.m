clear; close all; clc;

% --- Lecture image ---
f = imread('Images/Barbara.png');
if ndims(f)==3
    f = rgb2gray(f);
end
f = im2double(f);
[H,W] = size(f);
M = H*W;

% Vectorisation
b = f(:);

% --- Opérateurs gradient (comme TP5) ---
e = ones(M,1);

Dx = spdiags([-e e],[0 H], M, M);
Dx(end-H+1:end,:) = 0;

Dy = spdiags([-e e],[0 1], M, M);
Dy(H:H:end,:) = 0;

% --- Paramètres ROF ---
lambda = 0.08;
epsilon = 1e-3;
tol = 1e-4;
maxIter = 200;

% --- ROF ---
u = b;
for it = 1:maxIter
    u_new = rof_step(b, u, lambda, Dx, Dy, epsilon);

    rel = norm(u_new-u) / (norm(u)+eps);
    u = u_new;

    if rel < tol
        break;
    end
end

u_img = reshape(u, H, W);
v_img = f - u_img;

% --- Affichage ---
figure('Name','Décomposition ROF : cartoon + texture', 'Position',[100 100 1200 600]);

subplot(1,3,1);
imagesc(f); axis image off; colormap gray;
title('Image f','FontSize',18);

subplot(1,3,2);
imagesc(u_img); axis image off; colormap gray;
title(sprintf('Cartoon u (ROF) it=%d', it),'FontSize',18);

subplot(1,3,3);
% pour bien visualiser la texture : recentrage et normalisation
v_vis = v_img - min(v_img(:));
v_vis = v_vis / (max(v_vis(:)) + eps);
imagesc(v_vis); axis image off; colormap gray;
title('Texture (normalisée)','FontSize',18);

fprintf('ROF terminé : it=%d, rel=%.2e\n', it, rel);


function u_kp1 = rof_step(b, u_k, lambda, Dx, Dy, epsilon)
    gx = Dx*u_k;
    gy = Dy*u_k;

    w = 1 ./ sqrt(gx.^2 + gy.^2 + epsilon);
    W = spdiags(w, 0, length(u_k), length(u_k));

    A = speye(length(u_k)) + lambda*(Dx'*W*Dx + Dy'*W*Dy);
    u_kp1 = A \ b;
end
function X = moindres_carres(D_app)
n = size(D_app,2);
b = zeros(n,1);
b(n+1) = 1;
A = [D_app(1,:).^2',(D_app(1,:).*D_app(2,:))' ,D_app(2,:).^2',D_app(1,:)',D_app(2,:)',ones(n,1);[1,0,1,0,0,0]];
X = A\b;
end
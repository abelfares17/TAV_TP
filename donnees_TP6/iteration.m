function [x,y] = iteration(x,y,Fx,Fy,gamma,A)
    xi = round(x);
    yi = round(y);
    ind = sub2ind(size(Fy),yi,xi);
    B_x = + gamma * Fx(ind);
    B_y = + gamma * Fy(ind);
    x = A*x + B_x;
    y = A*y + B_y;
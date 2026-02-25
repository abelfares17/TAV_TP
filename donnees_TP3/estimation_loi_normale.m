function [moyenne,variance] = estimation_loi_normale(echantillons)
n = length(echantillons);
moyenne = (1/n) * (sum(echantillons,2));
variance = (1/n) * (sum((echantillons-moyenne).^2,2));
end
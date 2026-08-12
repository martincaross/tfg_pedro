function [n] = giro(rho, V_a, S, CL_max, W, eta_hor, g, L_t)

n_carga = sqrt(((2*V_a^2*sin(eta_hor))/(g*L_t))^2+1);
n_carga_max = 1/cos(40*pi/180); %phi 40º, alabeo maximo
n_carga = min(n_carga,n_carga_max);
%n_min = 1;
n_cl = (rho*V_a^2*S*CL_max)/(2*W); %pérdida
n_max = min(n_carga,n_cl);
n_max = max(1,n_max);

n = n_max;

end
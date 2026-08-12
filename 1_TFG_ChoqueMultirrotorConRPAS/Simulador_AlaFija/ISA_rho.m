function rho=ISA_rho(h)

g      = 9.8;
lambda = -6.5e-3;
R      = 287;
T0     = 288.15;
% P0     = 101325;
rho0   = 1.225;
c      = -g/(R*lambda);

T      = T0+lambda.*h;
rho    = rho0.*(T/T0).^(c-1);

end
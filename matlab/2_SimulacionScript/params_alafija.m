% PARAMS_ALAFIJA Parámetros del dron objetivo Céfiro
% Basado en los datos de la Tesis (masa 23 kg, etc.)

% Masa del ala fija Céfiro (kg)
m_c = 23.0;

% Tensor de Inercia del Céfiro (kg*m^2)
% I_xx = 2.496, I_yy = 4.451, I_zz = 6.509, I_xz = I_zx = -0.373
I_c = [ 2.496,  0.000, -0.373;
        0.000,  4.451,  0.000;
       -0.373,  0.000,  6.509];

% Velocidad nominal de crucero (m/s)
V_crucero = 20.0;

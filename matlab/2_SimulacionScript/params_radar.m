% PARAMS_RADAR Parámetros del sistema de radar terrestre

% Frecuencia de muestreo (Hz)
f_radar = 10;
Ts_radar = 1 / f_radar;

% Ruido gaussiano de medición (varianzas en m^2)
% Se asume un error estándar de desviación de 2 metros en cada eje
sigma2_x = 2.0^2;
sigma2_y = 2.0^2;
sigma2_z = 2.0^2;

% Matriz de covarianza del ruido de medición
R_radar = diag([sigma2_x, sigma2_y, sigma2_z]);

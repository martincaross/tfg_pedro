% PARAMS_INIT Script principal de inicialización
% Carga todos los parámetros del sistema y del entorno

clear; clc;

% 1. Parámetros Ambientales Universales
g = 9.81; % Gravedad (m/s^2)
rho = 1.225; % Densidad del aire (kg/m^3) a nivel del mar

% 2. Modelo de viento (Común)
% Vector de viento medio constante [v_wx; v_wy; v_wz] en m/s
V_wind = [2.0; 1.5; 0.0]; 
% Amplitud de ráfagas estocásticas (para perturbaciones)
wind_gust_amp = 0.5;

% 3. Cargar subsistemas
run('params_multirrotor.m');
run('params_alafija.m');
run('params_radar.m');

% 4. Condiciones Iniciales de Simulación
% Posición inicial del cuadricóptero [x, y, z] (m)
pos0_q = [0; 0; 0];
% Posición inicial del Céfiro [x, y, z] (m) - a cierta distancia
pos0_c = [1000; 500; 200];

disp('Parámetros de simulación inicializados correctamente.');

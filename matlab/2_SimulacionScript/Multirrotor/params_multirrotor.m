% PARAMS_MULTIRROTOR Parámetros del cuadricóptero interceptor
% Contiene la masa, inercia y otras constantes mecánicas.

% Masa base del cuadricóptero (kg)
m_q_base = 0.66; 
% Masa de la carga explosiva (kg) - Configurable
m_carga = 0.2; 
% Masa total
m_q = m_q_base + m_carga;

% Tensor de Inercia (kg*m^2) - Valores aproximados basados en Dinamica.m original
I_q = diag([0.007, 0.007, 0.012]); 

% Dimensiones geométricas (m)
L_q = 0.25; % Distancia del centro a los motores

% Constantes aerodinámicas de los rotores
k_t = 3e-6; % Coeficiente de empuje
k_q = 1e-7; % Coeficiente de torque

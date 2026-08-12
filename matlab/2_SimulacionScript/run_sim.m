% RUN_SIM Script principal de prueba y ejecución
% Permite simular el sistema completo (Céfiro + Quad + Radar)
% puramente mediante código, sin necesidad de Simulink.

clear; clc; close all;

% 1. Inicialización de parámetros
disp('Inicializando parámetros...');
params_init;

% Parámetros de simulación
t_final = 10; % Segundos
dt = 0.01; % Paso de integración (100 Hz)
t_vec = 0:dt:t_final;
N_steps = length(t_vec);

% 2. Reservar memoria para resultados
% state = [x y z dx dy dz phi theta psi p q r]
state_c_history = zeros(12, N_steps);
state_q_history = zeros(12, N_steps);

% Condiciones iniciales (definidas en params_init)
% Asignar estado inicial completo (12x1)
state_c = [pos0_c; V_crucero; 0; 0; zeros(6,1)];
state_q = [pos0_q; zeros(9,1)];

state_c_history(:,1) = state_c;
state_q_history(:,1) = state_q;

% Variables de radar
meas_pos_c = pos0_c; 
t_last_radar = 0;

disp('Iniciando simulación en texto plano...');

% 3. Bucle de Simulación (Método de Euler simple)
for k = 1:(N_steps-1)
    t = t_vec(k);
    
    % --- A. RADAR (Muestreo a 10 Hz) ---
    if (t - t_last_radar) >= Ts_radar
        % Tomar medida con ruido
        meas_pos_c = radar_sim(state_c(1:3), struct('R_radar', R_radar));
        t_last_radar = t;
    end
    
    % --- B. LEY DE GUIADO (Navegación Proporcional) ---
    % En la realidad vendría de un EKF. Aquí usamos la vel real para el test
    vel_c_est = state_c(4:6); 
    a_c = guidance_pn(state_q(1:3), state_q(4:6), meas_pos_c, vel_c_est, 4.0);
    
    % --- C. CONTROLADOR (Simplificado / Placeholder) ---
    % Asumimos que el cuadricóptero puede lograr a_c perfectamente:
    U1 = m_q * (g + a_c(3)); % Compensar gravedad + aceleración en Z
    u_q = [U1; 0; 0; 0]; 
    
    % Comandos para Céfiro (Vuelo recto)
    u_c = [0; 0; 0; 0; 0; 0];
    
    % --- D. DINÁMICA DE PLANTAS ---
    wind_params.V_wind = V_wind;
    wind_params.wind_gust_amp = wind_gust_amp;
    
    params_c.m_c = m_c; params_c.I_c = I_c;
    state_dot_c = cefiro_plant(state_c, u_c, params_c, wind_params);
    
    params_q.m_q = m_q; params_q.I_q = I_q;
    state_dot_q = quad_plant(state_q, u_q, params_q, wind_params);
    
    % --- E. INTEGRACIÓN (Euler) ---
    state_c = state_c + state_dot_c * dt;
    state_q = state_q + state_dot_q * dt;
    
    % Guardar historial
    state_c_history(:, k+1) = state_c;
    state_q_history(:, k+1) = state_q;
end

disp('Simulación finalizada.');

% 4. Visualización rápida
figure;
plot3(state_c_history(1,:), state_c_history(2,:), state_c_history(3,:), 'b-', 'LineWidth', 2); hold on;
plot3(state_q_history(1,:), state_q_history(2,:), state_q_history(3,:), 'r-', 'LineWidth', 2);
grid on;
xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');
legend('Céfiro (Objetivo)', 'Cuadricóptero (Interceptor)');
title('Prueba de Vuelo y Plantas Físicas (Scripts)');
view(3);

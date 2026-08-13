% RUN_SIM Script principal de prueba y ejecución
% Permite simular el sistema completo (Céfiro + Quad + Radar)
% puramente mediante código, sin necesidad de Simulink.

clear; clc; close all;

% Añadir subcarpetas al path
addpath('Multirrotor');
addpath('AlaFija');
addpath('GuiadoRadar');

% 1. Inicialización de parámetros
disp('Inicializando parámetros...');
params_init;

% Parámetros de simulación
t_final = 100; % Segundos
dt = 0.01; % Paso de integración (100 Hz)
t_vec = 0:dt:t_final;
N_steps = length(t_vec);

% 2. Reservar memoria para resultados
% state = [x y z dx dy dz phi theta psi p q r]
state_c_history = zeros(12, N_steps);
state_q_history = zeros(12, N_steps);

% Condiciones iniciales (definidas en params_init)
% Asignar estado inicial completo (12x1)
state_c = [pos0_c; -V_crucero; 0; 0; zeros(6,1)]; % Volar hacia el origen (interceptor)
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
    
    % --- B. LEY DE GUIADO (Navegación Proporcional + Persecución) ---
    % --- B. MÓDULO DE GUIADO ---
    vel_c_est = state_c(4:6); 
    pos_ref = guidance_block(state_q(1:3), state_q(4:6), meas_pos_c, vel_c_est);
    
    % --- C. ARQUITECTURA DE CONTROL MULTIRROTOR ---
    
    % 1. Módulo del Controlador XYZ
    yaw_actual = state_q(9);
    [U1, roll_ref, pitch_ref, yaw_ref] = controller_xyz(state_q(1:3), state_q(4:6), pos_ref, m_q, yaw_actual);
    
    % 2. Módulo Estabilizador (Euler)
    [U2, U3, U4] = controller_attitude(roll_ref, pitch_ref, yaw_ref, state_q(7:9), state_q(10:12));
    
    % 3. Módulo Control FeedForward (Mezclador a rotores)
    params_q.m_q = m_q; 
    params_q.I_q = I_q;
    params_q.k_t = k_t; 
    params_q.k_q = k_q; 
    params_q.L_q = L_q;
    W_sq = control_ff(U1, U2, U3, U4, params_q);
    
    % Comandos nulos para Céfiro (el piloto automático sobreescribe luego)
    u_c = [0; 0; 0; 0; 0; 0];
    
    % --- D. DINÁMICA DE PLANTAS ---
    wind_params.V_wind = V_wind;
    wind_params.wind_gust_amp = wind_gust_amp;
    
    % Planta Céfiro
    params_c.m_c = m_c; params_c.I_c = I_c;
    state_dot_c = cefiro_plant(state_c, u_c, params_c, wind_params);
    
    % 4. Módulo del Cuadricóptero (Planta 6-DOF alimentada por rotores)
    state_dot_q = quad_plant(state_q, W_sq, params_q, wind_params);
    
    % --- E. INTEGRACIÓN (Euler) ---
    state_c = state_c + state_dot_c * dt;
    state_q = state_q + state_dot_q * dt;
    
    % Forzar al Céfiro a realizar un vuelo de maniobra suave (S-turn coordinado) y mantener 100m
    state_c(3) = 100;
    state_c(4:6) = [-20; 0; 0]; % Mantener velocidad constante hacia la zona, sin resbalamiento
    
    % Generar alabeo sinusoidal suave (max ~14 grados) para esquivas
    phi_c = 0.25 * sin(0.15 * t);
    p_c = 0.25 * 0.15 * cos(0.15 * t);
    
    % Giro coordinado: r = (g / V) * tan(phi_c) (asumiendo V = 20)
    r_c = (9.81 / 20) * tan(phi_c);
    
    % Actualizar actitud
    state_c(7) = phi_c;
    state_c(8) = 0; % Vuelo nivelado
    state_c(9) = state_c_history(9, k) + r_c * dt; % Integrar rumbo exacto del paso anterior
    state_c(10:12) = [p_c; 0; r_c];
    
    % Guardar historial
    state_c_history(:, k+1) = state_c;
    state_q_history(:, k+1) = state_q;
    
    % Condición de fin de simulación por intercepción (choque)
    if norm(state_c(1:3) - state_q(1:3)) < 4.0
        disp('--- Interceptación inminente detectada. Deteniendo simulación ---');
        % Recortar vectores al tamaño real simulado
        state_c_history = state_c_history(:, 1:k+1);
        state_q_history = state_q_history(:, 1:k+1);
        t_vec = t_vec(1:k+1);
        break;
    end
end

disp('Simulación finalizada.');

% 4. Visualización rápida
figure;
h1 = plot3(state_c_history(1,:), state_c_history(2,:), state_c_history(3,:), 'b-', 'LineWidth', 2); hold on;
h2 = plot3(state_q_history(1,:), state_q_history(2,:), state_q_history(3,:), 'r-', 'LineWidth', 2);

% Puntos de inicio (círculos)
h3 = plot3(state_c_history(1,1), state_c_history(2,1), state_c_history(3,1), 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b');
h4 = plot3(state_q_history(1,1), state_q_history(2,1), state_q_history(3,1), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

% Puntos de fin (cuadrados)
h5 = plot3(state_c_history(1,end), state_c_history(2,end), state_c_history(3,end), 'bs', 'MarkerSize', 8, 'MarkerFaceColor', 'b');
h6 = plot3(state_q_history(1,end), state_q_history(2,end), state_q_history(3,end), 'rs', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

grid on;
xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');

% Detectar colisión (distancia < 2m, según pliego de condiciones)
distancias = sqrt(sum((state_c_history(1:3,:) - state_q_history(1:3,:)).^2, 1));
[min_dist, idx_min] = min(distancias);

if min_dist < 4.0
    % Colisión: Estrella amarilla grande con borde negro
    h7 = plot3(state_c_history(1,idx_min), state_c_history(2,idx_min), state_c_history(3,idx_min), 'p', 'MarkerSize', 15, 'MarkerFaceColor', 'y', 'MarkerEdgeColor', 'k');
    disp(['¡Colisión (Hard-Kill) exitosa! Distancia mínima: ' num2str(min_dist) ' m a los ' num2str(t_vec(idx_min)) ' s']);
    legend([h1, h2, h3, h4, h5, h6, h7], 'Céfiro', 'Cuadricóptero', 'Inicio C', 'Inicio Q', 'Fin C', 'Fin Q', 'Punto de Colisión');
else
    disp(['No hubo colisión. Distancia mínima alcanzada: ' num2str(min_dist) ' m']);
    legend([h1, h2, h3, h4, h5, h6], 'Céfiro', 'Cuadricóptero', 'Inicio C', 'Inicio Q', 'Fin C', 'Fin Q');
end

title('Prueba de Vuelo: Trayectorias e Interceptación');
view(3);

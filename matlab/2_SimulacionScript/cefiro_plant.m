function [state_dot] = cefiro_plant(state, u, params, wind_params)
    % CEFIRO_PLANT Ecuaciones de movimiento 6-DOF del dron Céfiro
    % state: [x y z u_b v_b w_b phi theta psi p q r]' (12x1)
    % u: Entradas de control (Fuerzas y momentos [Fx Fy Fz Mx My Mz]')
    % params: Estructura con masa m_c, inercia I_c
    % wind_params: Estructura con V_wind y wind_gust_amp
    
    % Extraer estados
    vel_b = state(4:6); % Velocidades lineales en body
    euler = state(7:9); % Ángulos de Euler [phi, theta, psi]
    omega = state(10:12); % Velocidades angulares [p, q, r]
    
    m = params.m_c;
    I = params.I_c;
    g = 9.81;
    
    phi = euler(1); theta = euler(2); psi = euler(3);
    
    % Matriz de rotación Body a Earth (Z-Y-X)
    R_b2e = [cos(theta)*cos(psi), sin(phi)*sin(theta)*cos(psi) - cos(phi)*sin(psi), cos(phi)*sin(theta)*cos(psi) + sin(phi)*sin(psi);
             cos(theta)*sin(psi), sin(phi)*sin(theta)*sin(psi) + cos(phi)*cos(psi), cos(phi)*sin(theta)*sin(psi) - sin(phi)*cos(psi);
            -sin(theta),          sin(phi)*cos(theta),                              cos(phi)*cos(theta)];
            
    pos_dot = R_b2e * vel_b;
    
    % Cinemática de actitud
    R_omega2euler = [1, sin(phi)*tan(theta), cos(phi)*tan(theta);
                     0, cos(phi),           -sin(phi);
                     0, sin(phi)/cos(theta), cos(phi)/cos(theta)];
    euler_dot = R_omega2euler * omega;
    
    % Efecto del viento común
    wind_gust = wind_params.wind_gust_amp * randn(3,1);
    V_wind_total = wind_params.V_wind + wind_gust;
    V_wind_b = R_b2e' * V_wind_total;
    
    % Dinámica de traslación
    F_aero = u(1:3); 
    F_gravity = R_b2e' * [0; 0; m*g];
    vel_dot = (1/m) * (F_aero + F_gravity) - cross(omega, vel_b);
    
    % Dinámica de rotación
    M_aero = u(4:6);
    % Perturbación simple debida a ráfagas en asimetrías
    M_wind = 0.1 * cross(V_wind_b, [1;0;0]); 
    
    omega_dot = I \ (M_aero + M_wind - cross(omega, I * omega));
    
    % Derivada del estado
    state_dot = [pos_dot; vel_dot; euler_dot; omega_dot];
end

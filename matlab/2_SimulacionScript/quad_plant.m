function [state_dot] = quad_plant(state, u, params, wind_params)
    % QUAD_PLANT Ecuaciones de movimiento 6-DOF del cuadricóptero interceptor
    % Basado en las dinámicas originales pero estructurado limpiamente
    % state: [x y z dx dy dz phi theta psi p q r]' (12x1)
    % u: Entradas de control [Empuje(U1) Roll(U2) Pitch(U3) Yaw(U4)]'
    % params: Estructura con m_q (incluye m_carga), I_q
    % wind_params: Estructura con V_wind y wind_gust_amp
    
    vel_e = state(4:6); 
    euler = state(7:9);
    omega = state(10:12);
    
    m = params.m_q; 
    I = params.I_q;
    g = 9.81;
    
    phi = euler(1); theta = euler(2); psi = euler(3);
    
    % Matriz de rotación Earth a Body transpuesta (Body a Earth)
    R = [cos(theta)*cos(psi), sin(phi)*sin(theta)*cos(psi) - cos(phi)*sin(psi), cos(phi)*sin(theta)*cos(psi) + sin(phi)*sin(psi);
         cos(theta)*sin(psi), sin(phi)*sin(theta)*sin(psi) + cos(phi)*cos(psi), cos(phi)*sin(theta)*sin(psi) - sin(phi)*cos(psi);
        -sin(theta),          sin(phi)*cos(theta),                              cos(phi)*cos(theta)];
        
    % Efecto del viento (Modelo común)
    wind_gust = wind_params.wind_gust_amp * randn(3,1);
    V_wind_total = wind_params.V_wind + wind_gust;
    
    % Fuerzas externas (Drag aerodinámico)
    V_rel = vel_e - V_wind_total;
    Cd = 0.25; 
    F_drag = -Cd * V_rel;
    
    % Traslación
    U1 = u(1);
    % Convenio Z hacia arriba en Ejes Inerciales, Empuje en Body-Z
    T_body = [0; 0; U1];
    accel_e = [0; 0; -g] + (1/m) * (R * T_body + F_drag); 
    
    % Cinemática de actitud
    R_omega2euler = [1, sin(phi)*tan(theta), cos(phi)*tan(theta);
                     0, cos(phi),           -sin(phi);
                     0, sin(phi)/cos(theta), cos(phi)/cos(theta)];
    euler_dot = R_omega2euler * omega;
    
    % Rotación
    Tau = u(2:4);
    % Perturbación angular por viento asimétrico
    M_wind = 0.05 * cross(R'*V_wind_total, [0;0;1]);
    
    omega_dot = I \ (Tau + M_wind - cross(omega, I * omega));
    
    state_dot = [vel_e; accel_e; euler_dot; omega_dot];
end

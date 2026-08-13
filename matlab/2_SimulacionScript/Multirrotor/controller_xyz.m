function [U1, roll_ref, pitch_ref, yaw_ref] = controller_xyz(pos_q, vel_q, pos_ref, m_q, yaw_actual)
    % CONTROLLER_XYZ Módulo del Controlador XY Z
    % Calcula la tracción deseada y los ángulos de Euler de referencia
    
    g = 9.81;
    
    % PID de Posición
    err_pos = pos_ref - pos_q;
    err_vel = -vel_q; % Derivada del error (asumiendo vel_ref aprox 0 o constante)
    
    % Ganancias PID (Tuned for ~15 m/s max velocity)
    kp = 2.0;
    kd = 1.5;
    
    % Limitar el error de posición para no saturar el PID desde muy lejos
    err_pos_xy = err_pos(1:2);
    if norm(err_pos_xy) > 20
        err_pos(1:2) = 20 * (err_pos_xy / norm(err_pos_xy));
    end
    err_pos(3) = max(min(err_pos(3), 10), -10);
    
    a_c = kp * err_pos + kd * err_vel;
    
    % 1. Limitar aceleración horizontal
    norm_ac_xy = norm(a_c(1:2));
    if norm_ac_xy > 15
        a_c(1:2) = a_c(1:2) * (15 / norm_ac_xy);
    end
    
    % 2. Convertir aceleración en comandos de actitud (considerando el yaw actual)
    ax_body = a_c(1) * cos(yaw_actual) + a_c(2) * sin(yaw_actual);
    ay_body = -a_c(1) * sin(yaw_actual) + a_c(2) * cos(yaw_actual);
    
    theta_des =  ax_body / g;
    phi_des   = -ay_body / g;
    
    % Limitar ángulos a 45 grados (pi/4)
    roll_ref   = max(min(phi_des, pi/4), -pi/4);
    pitch_ref  = max(min(theta_des, pi/4), -pi/4);
    yaw_ref    = 0; % En este TFG se asume yaw=0 o apuntando al objetivo
    
    % 3. Lazo de Control Vertical (Tracción U1)
    % Usar roll y pitch real o de referencia para compensar pérdida de sustentación
    cos_terms = cos(roll_ref) * cos(pitch_ref); 
    U1 = m_q * (g + a_c(3)) / max(cos_terms, 0.5); 
    U1 = max(min(U1, 35), 0); % Aumentar el límite a 35N para maniobras agresivas
end

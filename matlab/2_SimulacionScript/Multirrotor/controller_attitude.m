function [U2, U3, U4] = controller_attitude(roll_ref, pitch_ref, yaw_ref, euler_actual, omega_actual)
    % CONTROLLER_ATTITUDE Módulo Estabilizador
    % Controlador PID para los ángulos de Euler
    
    % Errores
    err_euler = [roll_ref; pitch_ref; yaw_ref] - euler_actual;
    err_omega = [0; 0; 0] - omega_actual;
    
    % Ganancias PID
    kp_att = 0.7; 
    kd_att = 0.14;
    kp_yaw = 1.4; 
    kd_yaw = 0.28;
    
    % Momentos de control
    U2 = kp_att * err_euler(1) + kd_att * err_omega(1);
    U3 = kp_att * err_euler(2) + kd_att * err_omega(2);
    U4 = kp_yaw * err_euler(3) + kd_yaw * err_omega(3);
end

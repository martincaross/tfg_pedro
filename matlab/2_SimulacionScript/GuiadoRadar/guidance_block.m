function pos_ref = guidance_block(pos_q, vel_q, pos_c, vel_c)
    % GUIDANCE_BLOCK Módulo de Guiado
    % Calcula la posición objetivo (Waypoint) para el interceptor
    
    % Vector director y distancia
    dir_vec = pos_c - pos_q;
    dist = norm(dir_vec);
    
    % Asumir que el interceptor volará a unos 24 m/s para calcular el T-go
    V_q_est = 24.0;
    t_go = dist / V_q_est;
    
    % Limitar el tiempo de adelanto a 5 segundos máximo para evitar
    % apuntar detrás del interceptor cuando están muy lejos.
    t_go = min(t_go, 5.0);
    
    % Posición predicha del objetivo en t_go (Punto de Intercepción / Waypoint)
    pos_ref = pos_c + vel_c * t_go;
end

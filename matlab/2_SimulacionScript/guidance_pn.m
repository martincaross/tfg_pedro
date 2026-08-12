function [a_c] = guidance_pn(pos_q, vel_q, pos_c, vel_c, N)
    % GUIDANCE_PN Ley de Navegación Proporcional
    % Calcula la aceleración comandada para el interceptor
    % N: Constante de navegación (ej. 3 a 5)
    
    % Vector LOS (Line of Sight)
    R_vec = pos_c - pos_q;
    R_norm = norm(R_vec);
    
    % Velocidad de cierre
    V_rel = vel_c - vel_q;
    V_c = -dot(V_rel, R_vec) / R_norm; 
    
    % Rotación de la LOS
    Omega = cross(R_vec, V_rel) / (R_norm^2);
    
    % Aceleración comandada
    a_c = N * V_c * cross(Omega, R_vec/R_norm);
end

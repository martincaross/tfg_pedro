function W_sq = control_ff(U1, U2, U3, U4, params)
    % CONTROL_FF Módulo del Control FeedForward
    % Convierte los comandos U [Tracción, Roll, Pitch, Yaw] en 
    % velocidades de giro al cuadrado (W_sq) de cada motor.
    
    k_t = params.k_t;
    k_q = params.k_q;
    L   = params.L_q;
    
    % Matriz de mezcla (Mixer Matrix) M para configuración en X
    % U = M * W_sq
    M = [ k_t,       k_t,       k_t,       k_t;
         -k_t*L,     k_t*L,     k_t*L,    -k_t*L;
          k_t*L,    -k_t*L,     k_t*L,    -k_t*L;
         -k_q,      -k_q,       k_q,       k_q ];
         
    % Inversa de la matriz M
    M_inv = inv(M);
    
    % Calcular velocidades al cuadrado de los 4 rotores
    W_sq = M_inv * [U1; U2; U3; U4];
    
    % Si algún motor pide velocidad negativa (imaginaria), subimos todos 
    % para preservar los momentos (U2, U3, U4) sin perder tracción (U1).
    min_w = min(W_sq);
    if min_w < 0
        W_sq = W_sq - min_w;
    end
end

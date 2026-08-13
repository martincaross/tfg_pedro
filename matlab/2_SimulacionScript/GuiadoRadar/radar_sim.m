function [meas_pos] = radar_sim(true_pos, params)
    % RADAR_SIM Simula la medida de posición mediante radar terrestre
    % true_pos: Posición real tridimensional del objetivo [x; y; z]
    % params: Estructura con matriz de covarianza R_radar
    
    % Generación de ruido blanco gaussiano para las mediciones
    % En la simulación real se llamaría a f_radar = 10Hz
    noise = mvnrnd([0 0 0], params.R_radar)';
    meas_pos = true_pos + noise;
end

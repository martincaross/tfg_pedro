%ganancias PID

kp.V = 1; % kp.V = 10;
ki.V = 1; % ki.V = 1;
kd.V = 0; %No tocar

kp.gamma = 1; %5;
ki.gamma = 1; %1;
kd.gamma = 0; %0.1;

kp.alpha = 1;
ki.alpha = 0.1;
kd.alpha = 0; %No tocar

kp.phi = 0.5; %1
ki.phi = 2.5; %1
kd.phi = 0; %1

kp.beta = 1; %1
ki.beta = -1; %-1
kd.beta = 0; %No tocar

kp.windup1 = 0.1; %0.1 No se si lo he colocado bien en el simulink. Hacer pruebas
ki.windup1 = 1; % 1
kd.windup1 = 0; %No tocar

kp.windup = 1; %1
ki.windup = 0.1; %0.1
kd.windup = 0; %No tocar

Gains = [kp.V ki.V kd.V kp.gamma ki.gamma kd.gamma kp.alpha ki.alpha kd.alpha kp.phi ki.phi kd.phi kp.beta ki.beta kd.beta kp.windup1 ki.windup1 kd.windup1 kp.windup ki.windup kd.windup]; 


% kp.V = 1;
% ki.V = 1;
% 
% kp.gamma = 1;
% ki.gamma = 0.05;
% 
% kp.alpha = 1;
% ki.alpha = 0.1;
% 
% kp.phi = 0.5;
% ki.phi = 0;
% 
% kp.beta = 0.1;
% ki.beta = 0.01;
% 
% 
% 
% 
% kp.windup1 = 0; %El de arriba
% ki.windup1 = 1;
% 
% kp.windup = 1;
% ki.windup = 0.1;





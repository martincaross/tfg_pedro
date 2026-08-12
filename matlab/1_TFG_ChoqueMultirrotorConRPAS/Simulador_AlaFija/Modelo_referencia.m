k = 0.035;    %Parámetro de resistencia inducida.
Cd0 = 0.028; %Coeficiente de resistencia parásita. 
CLmax = 1.4; %Máximo coeficiente de sustentación. 
S = 2.2; %Superficie ala [m^2]. 
Pmax = 1000*5.82;    %Potencia Máxima a nivel del mar Kw. Está ahora mismo en W
etah1 = -0.05; %rendimiento de hélice a bajas rpm
etah2 = 0.75; %rendimiento de hélice a medias rpm
etah3 = 0.5; %rendimiento de hélice a altas rpm
Vmin_SF = 0; %V min SAFETY FACTOR (%) 0-50 Inventado
Phi_max_pref = 30; %Máximo ángulo de roll (preferencia usuario)	
n_max = 4; %Máximo factor de carga. Inventado
Vne = 46; %velocidad maxima. Inventado
R_esp = 125; % radio helix? [m] %inventado 
MTOW = 74.5; %Masa máxima al despegue Kg. Inventado
Fuel_weight = 0.5; %Masa de combustible [Kg]
Ce = 0.55; %en Kg/(Kw·h) Inventado
OP = 1; %1=motor combustión; 0= motor electrico.
PL_weight = 8; %Masa de PL util Kg
OEW = 51.4; %Peso en vacío Kg
Vmax_SF = 0; %V max SAFETY FACTOR (%) 0-50. Inventado
Min_safety_fuel = 0.2; % Minimo fuel (seguridad) Kg
CL_max_T = 1; %CL maximo despegue. Inventado
CL_max_L = 1.5; %CL maximo aterrizaje. Inventado 
	


% V_ref = 28;    %Velocidad de referencia para los coeficientes aerodinámicos
% Mass = OEW + Fuel + Payload; %mass = 74;
% n_min = 30; % 1800 RPM %188.5 rad/s
% n_max = 108.33; %6500 RPM %680.65 rad/s
% Ce0 = 1.2060e-07;
% Ce1 = 4.9670e-10;
% n_Pmax = 100; % 6000 RPM
% n_Pzero = 30; % 1800 RPM
% 
% eta_h1 = -0.05; %Modelo(6)
% eta_h = 0.75; %Modelo(7) 
% eta = 0.65; %Puede que solape con otra variable
% eta_h3 = 0.5; %Modelo(8)
% phi_max = 30;%Modelo(10)
% Vne = 46; %Modelo(12)
% R_helix = 125;%Modelo(13)
% MTOW = 74.5; %Modelo(14)
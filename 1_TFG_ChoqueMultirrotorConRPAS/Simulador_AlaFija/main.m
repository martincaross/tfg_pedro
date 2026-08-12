close all
clearvars
clc

% load dt_out.mat
% load de_out.mat
% load da_out.mat
% load df_out.mat
% load dr_out.mat

%Pasos de tiempo

    dt = 0.01;
    %Ts = 0.1;
    Tc = 0.02;
    Tg = 0.02;

%% Waypoints %Necesito un generador que me calcule distancias aleatorias nuevas siempre positivas y que varien poco

    WP_cart = [0 0 1000;
        250 0 1000;
        500 0 1000;
        1000 0 1000;];     
   
    % Inicializar el número de WP y la columna de 1
    num_wp = size(WP_cart, 1); % Número de waypoints
    WP = zeros(num_wp, 5);   % Inicializar la matriz WP con 4 columnas
    
    % Rellenar la matriz WP con el número de WP y la columna de 1
    for i = 1:num_wp
        WP(i, 1) = i;        % Asignar el número de WP en la primera columna
        WP(i, 3:5) = WP_cart(i, :);  % Copiar las coordenadas (x, y, z) de WP33 a WP
        WP(i, 2) = 1;        % Asignar el valor de 1 en la segunda columna
    end

    % WP = [0 0 1000;
    %     3000 0 1020;
    %     3000 1500 1020;
    %     3000 2000 1040;
    %     1800 2000 1020;
    %     1800 1200 1020;
    %     1200 1200 1040;
    %     1200 2200 1040;
    %     -1200 2200 1040;
    %     -1200 500 950;
    %     0 -500 1000]; %Mision completa




%% Constantes

    gananciasPID
    mass = 74;
    b_ref = 5.2;
    S_ref = 2.2;
    c_ref = 0.421;
    V_ref = 28;
    R = 0.3; %0.2794;%% inventado
    Iner_matrix = [27.62,0,0.867;0,43.2,0;0.867,0,69.75];
    g = 9.80655;

%% Modelo

%Modelo propulsivo
%Pm_max   = 1000*5.82; %1000*Modelo(5); %1000*5.82; 
% etah     = Modelo(7); 0.75;
% S_ref = Modelo(4); 2.2;
n_min = 30;
n_max = 108.33;
Ce0 = 0.0000001206; %1.20600000000000e-07;
Ce1 = 4.967000000000000e-10;
n_Pmax = 100; % 6000 RPM
n_Pzero = 30; % 1800 RPM

%Modelo
k = 0.035; %Modelo(1) %parametro k de la ec de la resistencia. 
CD0 = 0.028; %Modelo(2)
CL_max = 1.4; %Modelo(3)
S = 2.2; %Modelo(4)
Pm_max = 1000*5.82;%Modelo(5) = 1000*Modelo(5); 1000*5.82; %W
eta_h1 = -0.05; %Modelo(6)
eta_h = 0.75; %Modelo(7) 
eta_h3 = 0.5; %Modelo(8)
%Modelo(9) = 0;
phi_max = 30;%Modelo(10)
%n_max = 4;%Modelo(11) parece que el que usa es el del cefiro, no el del
%modelo
Vne = 46; %Modelo(12)
R_helix = 125;%Modelo(13)
MTOW = 74.5; %Modelo(14)
%Modelo(15) = 0.5; algo de masa
%Modelo(16) = 0.55;
%Modelo(17) = 1;
%Modelo(18) = 8; algo de masa
%Modelo(19) = 51.4; algo de masa
%Modelo(20) = 0;
%Modelo(21) = 0.2;
%Modelo(22) = ;
%CLmaxL = ;%Modelo(23) = ; %CLmaxL

%% Limites de actuadores
    %lim_sc = 60/30; %valor fijo
    lim_sc_max = (60*Tc)/30; %ademas de ser la sensibilidad de la sc, es la velocidad máxima en cada dt
    lim_deltaTcmax = 60*Tc/30; %2*Tc
    lim_deltaTcmin = Tc*1/30;
    sensibilidad = 1.2/30;
    %lim_thr = 0.4;
    lim_omega_min = 1800*(2*pi/60); %cambiar
    lim_omega_max = 6500*(2*pi/60);
    lim_omega_dot = 650*(2*pi/60); %cambiar
    wn = 500; %rad/s
    epsilon = 1; %amortiguacion
    def_max = 30; %25 
    lim_omega = 1;

%Valores iniciales de actuadores
    rev_ini = lim_omega_max; %maximo %cambiar
    dt_ini = rev_ini/(lim_omega_max); %cambiar
    de_ini = -3/30;%-7.6/30; %-7.6/30;
    da_ini = 0.35/30;%0.51/30;
    dr_ini = 0/30;
    df_ini = 0;
    Torque = 1;
    Control = 0; % PID = 1    CA = 0

% Variables iniciales
    V_referencia = 28; %En Tierra
    alpha_ini = 1*(pi/180);
    V_ini = [V_referencia*cos(alpha_ini),0,V_referencia*sin(alpha_ini)]; %Cuerpo  %%
    V_ini_geo = [28,0,0]; %Tierra %%
    phi_theta_psi_ini = [0,alpha_ini,0]; %%
    pos_ini = [0,0,1000]; %Tierra 
    rho_ini = 1.11164; %habría que poner la ec en funcion de la altura inicial
    pqr_ini = [0,0,0];
    pqr_dot_ini = [0,0,0]; 
    Gamma_ref_ini = 0;
    Gamma_ini = 0;
    phi_ini = 0;
    CYb_ini = 0;  
    Phi_ref_ini = 0;


%% Ganancias
%Ganancias control de velocidad
    kv = 40;%4%150
    Gamma_CT0 = 10^(-7); %10^(-7)
    CT0min = (pi*rho_ini*R^4*0.064249)/mass;%0;%0.00005658;
    CT0ini = (pi*rho_ini*R^4*0.064249)/mass;%0.00005936;
    Gamma_theta_V = 0.001*[1 0 0 0;0 1 0 0; 0 0 1 0; 0 0 0 1];%0.001

    condV1 = 0.325;%0; %0.002342; %cambiar
    condV2 = 0.04;%0; %0.00144; 
    condV3 = 0.005;%0; %0.00133;
    condV4 = 0.325;%0 %0.000014233; 

%Ganancias control de altitud
    c1 = 4;%4
    beta2_ini = (rho_ini*V_ini(1)^2*S_ref*c_ref)/(2*Iner_matrix(2,2));
    kgamma3 = (8*c1)/beta2_ini;%2
    coef_Kgamma3 = 1;
    Gamma_gamma_de = 1*[0.1 0 0 0;0 1 0 0; 0 0 1 0; 0 0 0 1];%1]; %1 %1*[0.01 0 0 0;0 0.1 0 0; 0 0 1 0; 0 0 0 1];%1]; %1

    condG1 = 0.14;%0;
    condG2 = -0.15;%0.04;
    condG3 = -5;% -0.84
    condG4 = -4;%-0.84

%Ganancias control rudder
    Gamma_b1 = 0.01*[0.01 0 0 0;0 1 0 0; 0 0 1 0; 0 0 0 1];
    Kb1 = 1; %3
    Kb2 = 100; %30
    %kCndr = 0.01;
    %Cndr = -0.5; %-0.5

    % condR1 = 0;
    % condR2 = 0.1;
    % condR3 = 0.01;
    % condR4 = -0.5;
    % beta_ref = 0;

    condR1 = 0;
    condR2 = 0;%0.2076;
    condR3 = 0; %0.04241;
    condR4 = 0;%-0.2276;
    beta_ref = 0;

%Ganancias control alerones
    Gamma_da = 0.001*[0.001 0 0 0;0 1 0 0; 0 0 0.1 0; 0 0 0 0.1];
    Kp = 1; %200
    K_zp1 = 1;
    Kcla = 1;
    K_pref =-0.001;

    condA1 = 0; %buscar condiciones iniciales en el bloque aerodinamica
    condA2 = 0;%-0.1261;
    condA3 = -0.65539;%-0.5094;
    condA4 = 0.24064;%0.07212;


    % Gamma_da = 0.001*[0.001 0 0 0;0 1 0 0; 0 0 0.1 0; 0 0 0 0.1];
    % Kp = 1; %200
    % K_zp1 = 1;
    % Kcla = 1;
    % K_pref = 0.01;
    % 
    % condA1 = 0; %buscar condiciones iniciales en el bloque aerodinamica
    % condA2 = 0;%-0.1261;
    % condA3 = -0.65539;%-0.5094;
    % condA4 = 0.24064;%0.07212;

%% Resultados

%load coesf.mat %Estructura con coeficientes necesarios
pos_ini(3) = -pos_ini(3);
sim("Simulador_AlaFija.slx")

% x = pos.Data(:,1);
% y = pos.Data(:,2);
% h = pos.Data(:,3);
% 
% plot2
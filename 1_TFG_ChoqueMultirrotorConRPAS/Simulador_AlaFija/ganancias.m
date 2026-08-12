%-------------------------------------------------------------------------%
%   CONVERSIÓN DEL CONTROLADOR DE ACTITUD A TIEMPO DISCRETO
%-------------------------------------------------------------------------%
%
%   DESCRIPCIÓN:
%       Este script transforma los controladores diseñados en tiempo
%       contínuo en sus análogos en tiempo discreto, con un tiempo de
%       muestreo determinado.
%       Se usan redes de avance para aproximar las acciones derivativas de
%       los controladores formulados en tiempo contínuo.
%
%   FECTsA CREACIÓN: 21/09/2011
%
%   MOFIFICACIONES:     29/05/2012 - Corrección de errores


Ts  = 1/100;
T_G = 1/50;

%Tiempo de muestreo
    % Este valor depende de la frecuencia de muestreo del computador usado
    % en la implementación. El valor inicial era Ts=0.02; pero se tuvo que
    % aumentar por problemas en la implementación en VxWorks.


% Funciones de transferencia en tiempo contínuo:
    % Nota: se Tsan aproximado las acciones derivativas mediante redes de
    % avance.

% Controlador longitudinal


kp_v_t          = 0.4;
ki_v_t          = 0.08;
kd_v_t          = 0.15;
N_v_t           = 10;
g_v_t           = [kp_v_t ki_v_t kd_v_t N_v_t];

kp_theta_e      = -1.5;
ki_theta_e      = -1.6;
kd_theta_e      = -0.4;
N_theta_e       = 10;
g_theta_e       = [kp_theta_e ki_theta_e kd_theta_e N_theta_e];

kp_windup       = -0.5;
ki_windup       = -0.02;
kd_windup       = 0;
N_windup        = 0;
g_windup        = [kp_windup ki_windup kd_windup N_windup];

kp_acop         = -2;
ki_acop         = -0.004;
kd_acop         = -1.5;
N_acop          = 10;
g_acop          = [kp_acop ki_acop kd_acop N_acop];

% Controlador lateral-direccional

kp_phi_a        = 1.5;
ki_phi_a        = 0.3;
kd_phi_a        = 0.8;
N_phi_a         = 10;
g_phi_a         = [kp_phi_a ki_phi_a kd_phi_a N_phi_a];

% Constante feed forward

k_feed_forward  = 0.05;

% K adap

k_adap          = 0.5;

K               = [g_phi_a k_feed_forward k_adap];

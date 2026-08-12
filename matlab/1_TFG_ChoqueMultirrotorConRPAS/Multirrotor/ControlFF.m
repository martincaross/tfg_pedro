function W1234ref=ControlFF(in)

Tref = in(1);
Tau_Roll_ref = in(2);
Tau_Pitch_ref = in(3);
Tau_Yaw_ref = in(4);

L = 0.180; % brazo (m)

%% Calculo prop
b = 2;                       % numero de palas
Cl_alpha = 5.73;             % coeficiente de sustentación de la pala
Cdo = 0.01;                  % coeficiente de resistencia de la pala
rho = 1.225;                 % densidad del aire (kg/m^3)
R = 0.1;                     % radio de la pala (m)
c = 0.01;                    % cuerda de la pala (m)
pitch_angle = 14*2*pi/360;   % ángulo de paso de la pala (rad)
g = 9.81;                    % aceleración de la gravedad (m/s2)
m =0.66;                     % masa (kg)
k = (b*c*Cl_alpha)/(4*pi*R);
A = pi*R^2;                  % área de la pala (m2)
T = 0.66*9.81/4;             % Empuje para hovering de cada rotor (N)
OmegaR_2 = T/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)); %rad/s
Omega = sqrt(OmegaR_2)/R;    % (rad/s)

Fuerza_Omega = rho*A*(Omega*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*pitch_angle))));
tau_Omega = (Fuerza_Omega*sqrt(Fuerza_Omega/(2*rho*A))+ ...
    0.125*rho*Omega^3*R^4*b*c*Cdo)/Omega;
prop = Fuerza_Omega/tau_Omega;

f1ref = Tref/4 - Tau_Pitch_ref/(2*L) + Tau_Yaw_ref*prop/4;
if f1ref < 0
    f1ref = 0;
end
f2ref = Tref/4 + Tau_Roll_ref/(2*L) - Tau_Yaw_ref*prop/4;
if f2ref < 0
    f2ref = 0;
end
f3ref = Tref/4 + Tau_Pitch_ref/(2*L) + Tau_Yaw_ref*prop/4;
if f3ref < 0
    f3ref = 0;
end
f4ref = Tref/4 - Tau_Roll_ref/(2*L) - Tau_Yaw_ref*prop/4;
if f4ref < 0
    f4ref = 0;
end

b = 2;                       
k = (b*c*Cl_alpha)/(4*pi*R); 
A = pi*R^2;                  
w1ref = sqrt(f1ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;
w2ref = sqrt(f2ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;
w3ref = sqrt(f3ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;
w4ref = sqrt(f4ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;

W1234ref = [w1ref w2ref w3ref w4ref]';
function FT1234=ModeloPropulsivo(in)

w1 = in(1);
w2 = in(2);
w3 = in(3);
w4 = in(4);
Vx = in(5);
Vy = in(6);
Vz = in(7);
Roll = in(8);
Pitch = in(9);
Yaw = in(10);
rho = in(11);

b = 2;                     % numero de palas
Cl_alpha = 5.73;           % coeficiente de sustentación de la pala
Cdo = 0.01;                % coeficiente de resistencia de la pala
R = 0.1;                   % radio de la pala (m)
c = 0.01;                  % cuerda de la pala (m)
theta = 14*2*pi/360;       % ángulo de paso de la pala (rad)

k = b*c*Cl_alpha/(4*pi*R); % 
A = pi*R^2;                % área de la pala (m2)

%Calculo de Vc (Velocidad vertical en ejes cuerpo);
sRoll=sin(Roll);    cRoll=cos(Roll);    tRoll=tan(Roll);
sPitch=sin(Pitch);  cPitch=cos(Pitch);  tPitch=tan(Pitch);
sYaw=sin(Yaw);      cYaw=cos(Yaw);      tYaw=tan(Yaw);

%Rotation Matrix
Rb=   [cPitch*cYaw, sRoll*sPitch*cYaw-cRoll*sYaw, cRoll*sPitch*cYaw+sRoll*sYaw;...
       cPitch*sYaw, sRoll*sPitch*sYaw+cRoll*cYaw, cRoll*sPitch*sYaw-sRoll*cYaw;...
       -sPitch,     sRoll*cPitch,                 cRoll*cPitch];

Vxyz = [Vx Vy Vz]';
Vxyz_body = inv(Rb)*Vxyz;
Vc = Vxyz_body(3);

Vxyz = [Vx Vy Vz];
Vc = Vxyz(3); %Velocidad vertical en ejes cuerpo

lambda_c1 = Vc/(w1*R); 
lambda_c2 = Vc/(w2*R); 
lambda_c3 = Vc/(w3*R); 
lambda_c4 = Vc/(w4*R); 

T1 = rho*A*(w1*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
    lambda_c1^2/k-lambda_c1)))^2-lambda_c1^2/2);
T2 = rho*A*(w2*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
    lambda_c2^2/k-lambda_c2)))^2-lambda_c2^2/2);
T3 = rho*A*(w3*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
    lambda_c3^2/k-lambda_c3)))^2-lambda_c3^2/2);
T4 = rho*A*(w4*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
    lambda_c4^2/k-lambda_c4)))^2-lambda_c4^2/2);

P1 = T1*(0.5*Vc+sqrt(0.25*Vc^2+T1/(2*rho*A)))+0.125*rho*w1^3*R^4*b*c*Cdo;
P2 = T2*(0.5*Vc+sqrt(0.25*Vc^2+T2/(2*rho*A)))+0.125*rho*w2^3*R^4*b*c*Cdo;
P3 = T3*(0.5*Vc+sqrt(0.25*Vc^2+T3/(2*rho*A)))+0.125*rho*w3^3*R^4*b*c*Cdo;
P4 = T4*(0.5*Vc+sqrt(0.25*Vc^2+T4/(2*rho*A)))+0.125*rho*w4^3*R^4*b*c*Cdo;

F1 = [0 0 T1]';
F2 = [0 0 T2]';
F3 = [0 0 T3]';
F4 = [0 0 T4]';

Tau1 = [0 0 P1/w1]';
Tau2 = [0 0 P2/w2]';
Tau3 = [0 0 P3/w3]';
Tau4 = [0 0 P4/w4]';

FT1234 = [F1; F2; F3; F4; Tau1; Tau2; Tau3; Tau4];
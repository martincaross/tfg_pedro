function qpp=Dinamica(in)

X        = in(1);
Y        = in(2);
Z        = in(3);
Vx       = in(4);
Vy       = in(5);
Vz       = in(6);
Roll     = in(7);
Pitch    = in(8);
Yaw      = in(9);
Wx       = in(10);
Wy       = in(11);
Wz       = in(12);
Fx       = in(13);
Fy       = in(14);
Fz       = in(15);
TauRoll  = in(16);
TauPitch = in(17);
TauYaw   = in(18);
rho      = in(19);

g = 9.81; % m/s2

%% Parametros mecanicos
m = 0.66;     % masa (kg)
mr = 0.05;    % masa de un rotor (kg)
R = 0.1;      % radio (m)
L = 0.18;     % brazo (m)
f = 0.08;     % superficie de placa plana equivalente (m)
Ixx = 0.0037; % (kg.m2)
Iyy = 0.0037; % (kg.m2)
Izz = 0.0075; % (kg.m2)
Ixy = 0;      % (kg.m2)
Ixz = 0;      % (kg.m2)
Iyz = 0;      % (kg.m2)

% Variables intermedias
sRoll=sin(Roll); cRoll=cos(Roll);
sPitch=sin(Pitch); cPitch=cos(Pitch); tgPitch=tan(Pitch); 
sYaw=sin(Yaw); cYaw=cos(Yaw);

% Matriz de inercia
I = [Ixx -Ixy -Ixz; -Ixy Iyy -Iyz; -Ixz -Iyz Izz];

% Matriz de rotacion
Rb = [cPitch*cYaw , sRoll*sPitch*cYaw-cRoll*sYaw , cRoll*sPitch*cYaw+sRoll*sYaw ;
      cPitch*sYaw , sRoll*sPitch*sYaw+cRoll*cYaw , cRoll*sPitch*sYaw-sRoll*cYaw ;
      -sPitch   , sRoll*cPitch          ,   cRoll*cPitch        ];
  
Wn_1=[1 , sRoll*tgPitch , cRoll*tgPitch ;
      0 ,  cRoll    , -sRoll    ;
      0 , sRoll/cPitch  , cRoll/cPitch  ];

Vxyz = [Vx; Vy; Vz]; %Velocidad lineal
Wxyz = [Wx; Wy; Wz]; %Velocidad angular


%% Ecuaciones lineales del movimiento

Xp = Vx; 
Yp = Vy;
Zp = Vz;

XYZp=[Xp; Yp; Zp]; %Velocidad lineal

F = [Fx; Fy; Fz];       % Fuerza resultante de los rotores
Vp_grav = g*[0;0;-1];   % Aceleración de la gravedad
F_aero = -0.5*rho*f*[Vx Vy Vz]'; %Fuerza de resistencia (perpendicular)

% Aceleración lineal (ejes inerciales)
Vxyzp =  1/m*Rb*(F+F_aero) + Vp_grav;

%% Ecuaciones angulares del movimiento

% Derivadas de los angulos de Euler
Etap=Wn_1*Wxyz;

TauRPY = [TauRoll; TauPitch; TauYaw];
Tau_aero = [0 ; 0; 0]; %Torque de resistencia (lateral)

% Aceleración angular
Wxyzp = inv(I)*(TauRPY + Tau_aero - cross(Wxyz,I*Wxyz) );

qpp = [XYZp; Vxyzp ; Etap ; Wxyzp];
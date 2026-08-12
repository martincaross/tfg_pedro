function RP_ref=Fxy(in)

Fx  = in(1);
Fy  = in(2);
Yaw = in(3);

g = 9.81;  % acelerción de la gravedad (m/s2)
m = 0.66;  % masa (kg)
T = g*m;   % peso (N)

Ux=Fx/T;
Uy=Fy/T;

if (abs(Ux))> 0.6 ; Ux=sign(Ux)*0.6; end
if (abs(Uy))> 0.6 ; Uy=sign(Uy)*0.6; end

sYaw = sin(Yaw);
cYaw = cos(Yaw);

sRoll_ref=sYaw*Ux-cYaw*Uy;
cRoll_ref=sqrt(1-sRoll_ref^2);

sPitch_ref = (cYaw*Ux+sYaw*Uy)/cRoll_ref;

Roll_ref = asin(sRoll_ref);
Pitch_ref = asin(sPitch_ref);

RP_ref = [Roll_ref; Pitch_ref];


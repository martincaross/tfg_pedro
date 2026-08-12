function XYZYref=Trayectoria(in)

t = in(1);  %s
V = 1;      %m/s

Xref = V*t; %m
Yref = V*t; %m
Zref = V*t; %m
Yaw_ref = 0;%rad

XYZYref = [Xref; Yref; Zref; Yaw_ref];
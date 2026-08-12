function XYZYref=TrayectoriaESI(in)

t = in(1);  %s
V = 1;      %m/s

%Iniciación de las variables
Xref = 0;
Yref = 0;
Zref = 0;

%Trayectoria sobre el tejado de la ESI
if t >= 0 & t < 5
    Zref = V*t;
    Xref = 0;
    Yref = 0;
end
if t >= 5 & t < 105
    Zref = 5;
    Xref = V*t-5;
    Yref = 0;
end
if t >= 105 & t < 145
    Zref = 5;
    Xref = 100;
    Yref = -V*t+105;
end
if t >= 145 & t < 245
    Zref = 5;
    Xref = -V*t+245;
    Yref = -40;
end
if t >= 245 & t < 285
    Zref = 5;
    Xref = 0;
    Yref = -V*t+205;
end
if t >= 285 & t < 385
    Zref = 5;
    Xref = V*t-285;
    Yref = -80;
end
if t >= 385 & t < 425
    Zref = 5;
    Xref = 100;
    Yref = -V*t+305;
end
if t >= 425 & t < 565
    Zref = 5;
    Xref = -V*t+525;
    Yref = -120;
end
if t >= 565 & t < 685
    Zref = 5;
    Xref = -40;
    Yref = V*t-685;
end
if t >= 685 & t < 705
    Zref = 5;
    Xref = V*t-725;
    Yref = 0;
end
if t >= 705 & t < 785
    Zref = 5;
    Xref = -20;
    Yref = -V*t+705;
end
if t >= 785 & t < 805
    Zref = 5;
    Xref = V*t-805;
    Yref = -80;
end
if t >= 805 & t < 885
    Zref = 5;
    Xref = 0;
    Yref = V*t-885;
end
if t >= 885 & t < 890
    Zref = -V*t+890;
    Xref = 0;
    Yref = 0;
end

Yaw_ref = 0;

XYZYref = [Xref; Yref; Zref; Yaw_ref];
function [ref] = referencia(WPinicial, WPfinal, L_t, X)

x_ref = 0;
y_ref = 0;
x_intersections = zeros(2,1);
y_intersections = zeros(2,1);
m = 0;
m1 = 0;
m2 = 0;
b1 = 0;
b2 = 0;
a = 0;
b = 0;
c = 0;
X1 = 0;
X2 = 0;
y = 0;

x1 = WPinicial(1);
y1 = WPinicial(2);
z1 = WPinicial(3);
x2 = WPfinal(1);
y2 = WPfinal(2);
z2 = WPfinal(3);

xc = X(1);
yc = X(2);


if (x2-x1) == 0

    x1 = WPinicial(2);
    y1 = WPinicial(1);
    x2 = WPfinal(2);
    y2 = WPfinal(1);
    
    xc = X(2);
    yc = X(1);

    m = 0;
    b1 = y1 - m*x1;   
    a = 1 + m^2;
    b = 2*(-xc+m*(b1-yc));
    c = xc^2 + (b1-yc)^2-L_t^2;
    
    x_intersections = roots([a,b,c]);
    y_intersections = m*x_intersections + b1;

    if imag(x_intersections) ~= 0
        x_intersections = [(x2+x1)/2;0];
        y_intersections = [m*x_intersections + b1;0];
    end
    x_intersections = real(x_intersections);
    y_intersections = real(y_intersections);

    X1 = norm([x_intersections(1)-WPfinal(2),y_intersections(1)-WPfinal(1)]);
    X2 = norm([x_intersections(2)-WPfinal(2),y_intersections(2)-WPfinal(1)]);
    if X1 < X2
        x_intersections = x_intersections(1);
        y_intersections = y_intersections(1);
    else
        x_intersections = x_intersections(2);
        y_intersections = y_intersections(2);
    end
    y_ref = x_intersections;
    x_ref = y_intersections;

else

    m = (y2 - y1) / (x2 - x1);
    b1 = y1 - m*x1;
    a = 1 + m^2;
    b = 2*(-xc+m*(b1-yc));
    c = xc^2 + (b1-yc)^2-L_t^2;
    x_intersections = roots([a,b,c]);
    y_intersections = m*x_intersections + b1;
    
    if imag(x_intersections(1)) ~= 0
    x_ref = (x2-x1)/32 + WPinicial(1);
    y_ref = m*x_ref + b1;
    else 
    x_intersections = real(x_intersections);
    y_intersections = real(y_intersections);
        X1 = norm([x_intersections(1)-WPfinal(1),y_intersections(1)-WPfinal(2)]);
        X2 = norm([x_intersections(2)-WPfinal(1),y_intersections(2)-WPfinal(2)]);
            if X1 < X2
                x_ref = x_intersections(1);
                y_ref = y_intersections(1);
            else
                x_ref = x_intersections(2);
                y_ref = y_intersections(2);
            end
    end
end

%% Aproximacion con el radio
% r = WPfinal-WPinicial;
% distWP = norm(r); %Distancia entre los dos wp en 3D
% r1 = WPfinal-X;
% distWPX = norm(r1);
% disth = abs(WPfinal(3)-WPinicial(3));
% porcentaje = 1 - distWPX/distWP;
% z_ref = WPinicial(3) + disth*porcentaje;
% 
% if WPinicial(3) > WPfinal(3)
%     z_ref = WPinicial(3) - disth*porcentaje;
% end

%% Solucion analitica
x1 = WPinicial(1);
y1 = WPinicial(2);
z1 = WPinicial(3);
x2 = WPfinal(1);
y2 = WPfinal(2);
z2 = WPfinal(3);

y = (x2*y1-x1*y2+x_ref*(y2-y1))/(x2-x1);
z_ref = (y2*z1-y1*z2+y*(z2-z1))/(y2-y1);

if (x2-x1) == 0
    m1 = (z2-z1)/(y2-y1);
    b2 = z1 - m1*y1; 
    z_ref = m1*y_ref+b2;
end

if (y2-y1) == 0
    m2 = (z2-z1)/(x2-x1);
    b2 = z1 - m2*x1; 
    z_ref = m2*x_ref+b2;
end

ref = [x_ref, y_ref,z_ref];

end
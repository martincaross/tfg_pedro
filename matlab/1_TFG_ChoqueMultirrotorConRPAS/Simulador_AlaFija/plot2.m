close all
figure(1) %Grafica 2D de la posicion de la aeronave frente a las trayectorias de referencia en el plano XY
plot(y,x,'r')
hold on

plot(WPvert(1,1),'*g')

for i=1:(numWPvert-1)

    plot(WPvert(2,1+i),WPvert(1,1+i),'*b')
    hold on
    %plot([WPvert(1,i) WPvert(1,i+1)],[WPvert(2,i) WPvert(2,i+1)],'b')
    %hold on
    if i == (numWPvert-1)
        plot(WPvert(2,i+1),WPvert(1,i+1),'*y')
    end
    plot(WPvert(1,1),'*g')
end
xlabel('Position in Y (m)')
ylabel('Position in X (m)')
axis equal


figure(2) %Grafica 3D de la posicion de la aeronave frente a las trayectorias de referencia
plot3(y,x,-h,'r')
hold on

for i=1:(numWPvert-1)

    plot3(WPvert(2,1+i),WPvert(1,1+i),WPvert(3,1+i),'*b')
    hold on
    %plot3(WPvert(1,1),WPvert(2,1),WPvert(3,1),'*g')
    %plot3(WPvert(1,numWPvert),WPvert(2,numWPvert),WPvert(3,numWPvert),'*g')
    if i == (numWPvert-1)
        plot3(WPvert(2,1+i),WPvert(1,1+i),WPvert(3,1+i),'*y')
    end
    plot3(WPvert(2,1),WPvert(1,1),WPvert(3,1),'*g')

end
xlim([-1300 3100]); ylim([-500 2300]); zlim([940 1060])
xlabel('Position in Y (m)')
ylabel('Position in X (m)')
zlabel('Position in Z (m)')
%axis equal


figure(3) %Grafica 2D de la posicion de la aeronave frente a las trayectorias de referencia en el plano XZ
plot(x,-h)
hold on

for i=1:(numWPvert-1)

    plot(WPvert(1,i),WPvert(3,i),'*r')
    hold on
    plot([WPvert(1,i) WPvert(1,i+1)],[WPvert(3,i) WPvert(3,i+1)],'b')
    hold on

end
axis equal

close all
figure(1);
subplot(4,1,1);
plot(t,Wref(:,1),t,Wreal(:,1)); xlabel('t (s)'); ylabel('Wref1 (rad/s)'); grid;
title('Wref');
subplot(4,1,2);
plot(t,Wref(:,2),t,Wreal(:,2)); xlabel('t (s)'); ylabel('Wref2 (rad/s)'); grid;
subplot(4,1,3);
plot(t,Wref(:,3),t,Wreal(:,3)); xlabel('t (s)'); ylabel('Wref3 (rad/s)'); grid;
subplot(4,1,4);
plot(t,Wref(:,4),t,Wreal(:,4)); xlabel('t (s)'); ylabel('Wref4 (rad/s)'); grid;

figure(2);
subplot(3,1,1);
plot(t,XYZ(:,1),t,Xref); xlabel('t (s)'); ylabel('X vs Xref (m)'); grid;
title('Posición 3D');
subplot(3,1,2);
plot(t,XYZ(:,2),t,Yref); xlabel('t (s)'); ylabel('Y vs Yref (m)'); grid;
subplot(3,1,3);
plot(t,XYZ(:,3),t,Zref); xlabel('t (s)'); ylabel('Z vs Zref (m)'); grid;

figure(3);
subplot(3,1,1);
plot(t,Vxyz(:,1)); xlabel('t (s)'); ylabel('Vx (m/s)'); grid;
title('Velocidades lineales');
subplot(3,1,2);
plot(t,Vxyz(:,2)); xlabel('t (s)'); ylabel('Vy (m/s)'); grid;
subplot(3,1,3);
plot(t,Vxyz(:,3)); xlabel('t (s)'); ylabel('Vz (m/s)'); grid;

figure(4);
subplot(3,1,1);
plot(t,RPY(:,1),t,RPYref(:,1)); xlabel('t (s)'); ylabel(['Roll and' ...
    ' Roll ref (rad)']); grid;
title('Ángulos de Euler');
subplot(3,1,2);
plot(t,RPY(:,2),t,RPYref(:,2)); xlabel('t (s)'); ylabel(['Pitch and' ...
    ' Pitch ref (rad)']); grid;
subplot(3,1,3);
plot(t,RPY(:,3),t,RPYref(:,3)); xlabel('t (s)'); ylabel(['Yaw and' ...
    ' Yaw ref (rad)']); grid;

figure(5);
subplot(3,1,1);
plot(t,Wxyz(:,1)); xlabel('t (s)'); ylabel('Wx (rad/s)'); grid;
title('Velocidades angulares');
subplot(3,1,2);
plot(t,Wxyz(:,2)); xlabel('t (s)'); ylabel('Wy (rad/s)'); grid;
subplot(3,1,3);
plot(t,Wxyz(:,3)); xlabel('t (s)'); ylabel('Wz (rad/s)'); grid;

figure(6);
plot(t,Thrust_ref); xlabel('t (s)'); ylabel('Thrust (N)'); grid;

figure(7);
plot3(XYZ(:,1),XYZ(:,2),XYZ(:,3),Xref,Yref,Zref); grid;
xlim([-50 105]); ylim([-125 5]); zlim([0 50])
xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');
title('Trayectoria 3D');
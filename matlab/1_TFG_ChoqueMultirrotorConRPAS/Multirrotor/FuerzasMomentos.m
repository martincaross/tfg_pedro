function FTres=FuerzasMomentos(in)

F1x = in(1); %Fuerzas generadas por el rotor 1
F1y = in(2);
F1z = in(3);

F2x = in(4);
F2y = in(5);
F2z = in(6);

F3x = in(7);
F3y = in(8);
F3z = in(9);

F4x = in(10);
F4y = in(11);
F4z = in(12);

Tau1x = in(13);
Tau1y = in(14);
Tau1z = in(15);

Tau2x = in(16);
Tau2y = in(17);
Tau2z = in(18);

Tau3x = in(19);
Tau3y = in(20);
Tau3z = in(21);

Tau4x = in(22);
Tau4y = in(23);
Tau4z = in(24);

%%
F1 = [F1x; F1y; F1z];
F2 = [F2x; F2y; F2z];
F3 = [F3x; F3y; F3z];
F4 = [F4x; F4y; F4z];

Tau1 = [Tau1x; Tau1y; Tau1z];
Tau2 = [Tau2x; Tau2y; Tau2z];
Tau3 = [Tau3x; Tau3y; Tau3z];
Tau4 = [Tau4x; Tau4y; Tau4z];

L = 0.180; %m
L1 = [L; 0; 0];
L2 = [0; L; 0];
L3 = [-L; 0; 0];
L4 = [0; -L; 0];

Fres = F1 + F2 + F3 + F4;

Taures = Tau1 - Tau2 + Tau3 - Tau4 + ...
    cross(L1,F1) + cross(L2,F2) + cross(L3,F3) + cross(L4,F4);

FTres =[Fres ; Taures];
function Thrust=Fz(in)

Fz = in(1);
Roll = in(2);
Pitch = in(3);

Thrust = Fz/(cos(Roll)*cos(Pitch));


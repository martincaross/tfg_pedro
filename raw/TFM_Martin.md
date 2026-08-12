# Design, Modelling and Simulation of the Flight Control System for a Fixed-Wing UAV

## **Master RPAS**

Author: Martín José Caro Sanz

#### University of Huelva Master RPAS


# **Summary**

The exponential growth of Unmanned Aerial Vehicles (UAVs) in recent years has led

to an increasing need to develop highly efficient guidance and control systems to en

sure mission success. These systems, ranging from advanced sensors to precise control


algorithms, are essential for maintaining stability and flight accuracy of UAVs, re

gardless of mission complexity. To develop and refine these systems, it has become


necessary to have flight simulators that accurately replicate real-world conditions and


challenges. These simulators enable operators and designers to test and fine-tune their


systems before implementing them in real UAVs, thus ensuring optimal performance


and enhancing safety in the deployment of these unmanned aircraft in a wide range of


applications, from surveillance to logistics and scientific research.


The focus of this document is on the development of a flight simulator for a spe

cific aircraft, the Céfiro, designed by the University of Seville, with the key objective


of allowing the adaptation of its parameters to represent a wide range of fixed-wing


aircraft. This versatility is essential, as different aircraft may have unique flight char

acteristics and require specific guidance and control systems. The ultimate goal is to


apply this simulator to any fixed-wing aircraft.


This document will cover both a theoretical part of the subject and a practical


part by applying the concepts to the problem. Specifically, the implementation con

sists of a sequential system involving different modules within the tool, starting from


the generation of a reference trajectory and ending with the adaptation of the aircraft


to it, obtaining all the kinematic and dynamic data collected during the flight.


The developed simulator has yielded satisfactory results, as demonstrated in the


Page I of 126


simulations carried out. The consistency and robustness of the simulator have been


shown under different trajectories and abrupt maneuvers, confirming its functionality.


Furthermore, the simulator allows the modification of the necessary parameters to


adapt it to any fixed-wing aircraft.


Page II of 126


# **Resumen**

El crecimiento exponencial de los Vehículos Aéreos No Tripulados (UAVs) en los úl

timos años ha provocado una creciente necesidad de desarrollar sistemas de guiado y


control altamente eficientes para garantizar el éxito de las misiones. Estos sistemas,


que abarcan desde sensores avanzados hasta algoritmos de control precisos, son esen

ciales para mantener la estabilidad y la precisión en vuelo de los UAVs, sin importar


la complejidad de la misión. Para desarrollar y perfeccionar estos sistemas, se ha


vuelto necesario contar con simuladores de vuelo que reproduzcan con precisión las


condiciones y desafíos del mundo real. Estos simuladores permiten a los operadores


y diseñadores probar y ajustar sus sistemas antes de implementarlos en UAVs reales,


garantizando así un rendimiento óptimo y mejorando la seguridad en el despliegue de


estas aeronaves no tripuladas en una amplia variedad de aplicaciones, desde la vigi

lancia hasta la logística y la investigación científica.


El enfoque de este documento se centra en el desarrollo de un simulador de vuelo


para una aeronave específica, el Céfiro, diseñada por la Universidad de Sevilla, con


el objetivo clave de permitir la adaptación de sus parámetros para representar una


amplia gama de aeronaves de ala fija. Esta versatilidad es esencial, ya que diferentes


aeronaves pueden tener características de vuelo únicas y requerir sistemas de guiado


y control específicos. Y el objetivo final es poder aplicar este simulador a cualquier


aeronave de ala fija.


Este documento abarcará tanto una parte teórica sobre la materia, como una parte


práctica mediante la aplicación de los conceptos al problema. Concretamente, la puesta


en práctica consiste en un sistema secuencial en el que participan distintos módulos


dentro de la herramienta, partiendo desde la generación de una trayectoria de refer

Page III of 126


encia, y acabando con la adaptación de la aeronave a la misma, obteniendo todos los


datos cinemáticos y dinámicos recopilados durante el recorrido.


El simulador desarrollado ha permitido obtener resultados satisfactorios, mostradas


en las simulaciones llevadas a cabo. Se ha demostrado la consistencia y robustez


del simulador ante distintas trayectorias y operaciones bruscas, confirmando el fun

cionamiento del mismo. Además, el simulador permite modificar los parámetros nece

sarios para poder adaptarlo a cualquier aeronave de ala fija.


Page IV of 126


# **Acknowledgements**

I would like to express my gratitude to all those who have collaborated and made it


possible for me to successfully complete this project. To my mentor and colleague,


Ignacio, whose contribution has been instrumental in turning this achievement into a


reality. He taught me how to simplify and overcome every challenge, supporting me


with each new idea. To Juan José, for providing me with the opportunity to undertake


this project and remain with the company. To all my fellow colleagues, for their daily


interest in my work.


I extend my heartfelt thanks to my parents, without whom this would not have


been possible, for their unwavering support at every moment and their words of encour

agement. To my partner, Ana, for uplifting me every day and having such unwavering


belief in me.


To my professors in the Master’s program, who opened my eyes with their vast


knowledge of the subjects and the professional world.


Lastly, I want to express my gratitude to Álvaro and Benito, for guiding me into the


professional world, not only from the perspective of knowledge but also with kindness


and humanity.


Page V of 126


# **Contents**

**List of Figures** **V**


**List of Tables** **IX**


**List of Acronyms** **XI**


**List of Symbols** **XIII**

#### **I Report 1**


**1** **Introduction** **2**


1.1 Motivation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


1.2 Objectives . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5


1.3 Procedure . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6


1.4 Scheme . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7


**2** **State of Art** **11**


**3** **Theoretical Basis** **19**


3.1 Model . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


3.1.1 Earth model . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


3.1.2 Atmosphere model . . . . . . . . . . . . . . . . . . . . . . . . . 29


3.1.3 Aerodynamic model . . . . . . . . . . . . . . . . . . . . . . . . . 30


3.1.4 Propulsion model . . . . . . . . . . . . . . . . . . . . . . . . . . 32


3.2 Controller . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


3.2.1 PID . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34


Page I of 126


_Contents_


3.3 Navigation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


3.3.1 Sensors . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36


3.4 Guidance . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39


3.4.1 Proportional guidance . . . . . . . . . . . . . . . . . . . . . . . 39


3.4.2 Proportional guidance based on forces . . . . . . . . . . . . . . 40


**4** **Methodology** **45**


4.1 Model . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47


4.1.1 6DOF model . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48


4.1.2 Aerodynamic model . . . . . . . . . . . . . . . . . . . . . . . . . 49


4.1.3 Propulsion model . . . . . . . . . . . . . . . . . . . . . . . . . . 54


4.1.4 Earth model . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57


4.1.5 Atmosphere model . . . . . . . . . . . . . . . . . . . . . . . . . 58


4.2 Navigation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


4.3 Controller . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


4.3.1 PID . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62


4.4 Guidance . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64


4.4.1 Proportional guidance . . . . . . . . . . . . . . . . . . . . . . . 64


4.4.2 Proportional guidance based on forces . . . . . . . . . . . . . . 65


**5** **Results** **69**


5.1 Mission . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71


5.2 Extreme situations . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80


**6** **Conclusions and future work** **91**


6.1 Conclusions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93


6.2 Future work . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95


Page II of 126


Martín José Caro Sanz Master RPAS

#### **II Bibliography 99** **III Blueprints 103** **IV Annexes 107**


**A Aerodynamic data** **109**


**B Project Planning** **115**


**C Project Budget** **121**


Page III of 126


# **List of Figures**

1.1 The simulated aircraft: The Céfiro [1] . . . . . . . . . . . . . . . . . . . 4


1.2 Global System Model [16] . . . . . . . . . . . . . . . . . . . . . . . . . 9


2.1 Illustration of a hot air balloon in 1783 [3]. . . . . . . . . . . . . . . . . 14

2.2 Photo of the Breguet-Richet brothers with the first aircraft with rotating


wings [4]. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14


2.3 The Curtiss-Wright VZ-7 [8]. . . . . . . . . . . . . . . . . . . . . . . . . 14


2.4 General scheme of the simulator [16] . . . . . . . . . . . . . . . . . . . 17


3.1 Global System Model [16] . . . . . . . . . . . . . . . . . . . . . . . . . 21


3.2 Body Axes of an aircraft [15] . . . . . . . . . . . . . . . . . . . . . . . . 23


3.3 Relation between boda axes and wind axes [15] . . . . . . . . . . . . . 25


3.4 Relation between stability axes and body axes [15] . . . . . . . . . . . . 26


3.5 Topocentric system [15] . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

3.6 Diagram of a fixed-wing aircraft with 6 Degrees of Freedom (DOF) [15] 30


3.7 Diagram of the proportional guidance [16] . . . . . . . . . . . . . . . . 39


3.8 Diagram of the proportional guidance based on forces [16] . . . . . . . 41


4.1 Plant Block . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48


4.2 6DoF block based in Euler Angles . . . . . . . . . . . . . . . . . . . . . 49


4.3 Aerodynamic and Propulsion Model Subsystem . . . . . . . . . . . . . 50


4.4 The Céfiro built in XFLR5 . . . . . . . . . . . . . . . . . . . . . . . . . 51


4.5 Subsystem of the aerodynamic model . . . . . . . . . . . . . . . . . . . 52


4.6 Subsystem with the aerodynamic coefficients . . . . . . . . . . . . . . . 53


4.7 Subsystem with the aerodynamic coefficient of CXs . . . . . . . . . . . 54

4.8 Experimental curve of the propeller traction coefficient [16] . . . . . . . 55


Page V of 126


_List of Figures_


4.9 Experimental curve of the propeller power coefficient [16] . . . . . . . . 55


4.10 Propulsion subsystem . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56


4.11 Subsystem for the calculation of _F_ _T_ . . . . . . . . . . . . . . . . . . . . 57


4.12 Subsystem for the Earth model . . . . . . . . . . . . . . . . . . . . . . 57


4.13 First subsystem for the Earth model . . . . . . . . . . . . . . . . . . . 58


4.14 Gravity model subsystem . . . . . . . . . . . . . . . . . . . . . . . . . . 58


4.15 Atmosphere model subsystem . . . . . . . . . . . . . . . . . . . . . . . 59


4.16 Navigation Block . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60


4.17 Navigation subsystem (ground velocity) . . . . . . . . . . . . . . . . . . 61


4.18 PID longitudinal controller . . . . . . . . . . . . . . . . . . . . . . . . . 62


4.19 PID lateral-directional controller . . . . . . . . . . . . . . . . . . . . . . 63


4.20 Diagram of the proportional guidance based on forces [16] . . . . . . . 66


4.21 Block of the guidance based on forces . . . . . . . . . . . . . . . . . . . 66


5.1 Full mission in 2D dimension with the proportional guidance. In green,


the initial point of the aircraft. In yellow, the final waypoint. . . . . . . 73


5.2 Full mission in 3D dimension with the proportional guidance. In green,


the initial point of the aircraft. In yellow, the final waypoint. . . . . . . 74


5.3 Full mission in 2D dimension with the proportional guidance based in


forces. In green, the initial point of the aircraft. In yellow, the final


waypoint. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75


5.4 Full mission in 3D dimension with the proportional guidance based in


forces. In green, the initial point of the aircraft. In yellow, the final


waypoint. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76


5.5 Full mission comparison in 2D dimension with the proportional guidance


(orange) and proportional guidance based in forces (blue). . . . . . . . 77


5.6 Full mission comparison in 3D dimension with the proportional guidance


(orange) and proportional guidance based in forces (blue). . . . . . . . 78


5.7 Full mission (with wind) comparison in 2D dimension with the pro

portional guidance (orange) and proportional guidance based in forces


(blue). . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79


Page VI of 126


Martín José Caro Sanz Master RPAS


5.8 Full mission (with wind) comparison in 3D dimension with the pro

portional guidance (orange) and proportional guidance based in forces


(blue). . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80


5.9 Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guid

ance (orange) and the proportional guidance based in forces with no


change in altitude (2D) . . . . . . . . . . . . . . . . . . . . . . . . . . . 81


5.10 Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guid

ance (orange) and the proportional guidance based in forces with and


uphill of 100 m (2D) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82


5.11 Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guid

ance (orange) and the proportional guidance based in forces with an


uphill of 100 m (3D) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83


5.12 Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guid

ance (orange) and the proportional guidance based in forces with a


downhill of 100 m (2D) . . . . . . . . . . . . . . . . . . . . . . . . . . . 84


5.13 Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guid

ance (orange) and the proportional guidance based in forces with a


downhill of 100 m (3D) . . . . . . . . . . . . . . . . . . . . . . . . . . . 85


5.14 Mission comparison of a sharp turn of 180 _[◦]_ with wind with the propor

tional guidance (orange) and the proportional guidance based in forces


with no change in altitude (2D) . . . . . . . . . . . . . . . . . . . . . . 86


5.15 Mission comparison of a sharp turn of 180 _[◦]_ with wind with the propor

tional guidance (orange) and the proportional guidance based in forces


with an uphill of 100 m (2D) . . . . . . . . . . . . . . . . . . . . . . . . 87


5.16 Mission comparison of a sharp turn of 180 _[◦]_ with wind with the propor

tional guidance (orange) and the proportional guidance based in forces


with an uphill of 100 m (3D) . . . . . . . . . . . . . . . . . . . . . . . . 88


5.17 Mission comparison of a sharp turn of 180 _[◦]_ with wind with the propor

tional guidance (orange) and the proportional guidance based in forces


with a downhill of 100 m (2D) . . . . . . . . . . . . . . . . . . . . . . . 89


5.18 Mission comparison of a sharp turn of 180 _[◦]_ with wind with the propor

tional guidance (orange) and the proportional guidance based in forces


with a downhill of 100 m (3D) . . . . . . . . . . . . . . . . . . . . . . . 90


Page VII of 126


# **List of Tables**

3.1 ISA parameters by layers . . . . . . . . . . . . . . . . . . . . . . . . . . 29


3.2 Parameters of ISA model in function of the gradient . . . . . . . . . . . 30


5.1 Waypoints for the mission (in meters). . . . . . . . . . . . . . . . . . . 72


A.1 Stability coefficients as function of _α_ . . . . . . . . . . . . . . . . . . . 111


A.2 Stability coefficients in dependence of _δ_ . . . . . . . . . . . . . . . . . . 112

A.3 Stability coefficients in dependence of _δ_ _f_ . . . . . . . . . . . . . . . . . 112

A.4 Stability coefficients in dependence of _δ_ _e_ and _α_ . . . . . . . . . . . . . . 112

A.5 Stability coefficients in dependence of _δ_ _f_ and _α_ . . . . . . . . . . . . . . 113

A.6 Stability coefficients in dependence of _δ_ _a_ and _α_ . . . . . . . . . . . . . . 113


B.1 Duration of the activities. . . . . . . . . . . . . . . . . . . . . . . . . . 119


C.1 Cost of material resources . . . . . . . . . . . . . . . . . . . . . . . . . 123


C.2 License costs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124


C.3 Cost of human resources . . . . . . . . . . . . . . . . . . . . . . . . . . 124


C.4 Total cost . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125


C.5 Economic breakdown . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125


Page IX of 126


# **List of Acronyms**

DATCOM DATa COMpendium


IMU Inertial Measurement Unit


ISA International Standard Atmosphere


GPS Global Positioning System


MTOW Maximum Takeoff Weight


PID Proportional, Integral, Derivative


RPM Revolutions Per Minute


UAV Unmanned Aerial Vehicle


Page XI of 126


# **List of Symbols**

_C_ _T_ Propeller traction coefficient


_C_ _P_ Propeller power coefficient


_g_ Acceleration of gravity


_I_ _xx_ Inertia in the _X_ axis


_I_ Inertia in the _XY_ axis
_xy_


_I_ _xz_ Inertia in the _XZ_ axis


_I_ Inertia in the _Y_ axis
_yy_


_I_ Inertia in the _Y Z_ axis
_yz_


_I_ _zz_ Inertia in the _Z_ axis


_J_ Propeller advance parameter


_m_ Total aircraft mass


_p_ Atmospheric pressure


_R_ Individual air constant
_g_


_T_ Air temperature


_R_ Propeller radius


_F_ _T_ Thrust


_F_ _T_ _max_ Maximum propeller thrust


_F_ _T_ _min_ Minimum propeller thrust


_ρ_ Air density


Ω Rotor angular speed in RPM


Page XIII of 126


_List of Tables_


_X_, _Y_, _Z_ Components of resultant aerodynamic forces acting on the airplane


_L_, _M_, _N_ Rolling, pitching and yawing moments acting on the aircraft


_θ_ Pitch angle


_θ_ ˙, _q_ Pitch angle speed


¨
_θ_, ˙ _q_ Pitch angle acceleration


_ϕ_ Roll angle


˙
_ϕ_, _p_ Roll angle speed


¨
_ϕ_, ˙ _q_ Roll angle acceleration


_ψ_ Yaw angle


˙
_ψ_, _r_ Yaw angle speed


¨
_ψ_, ˙ _q_ Yaw angle acceleration


_C_ _L_ Lift coefficient of the aircraft.


_C_ _D_ Drag coefficient of the aircraft.


_C_ _C_ Lateral force coefficient.


_δ_ _e_ Elevator deflection


_δ_ _a_ Aileron deflection


_δ_ _r_ Rudder deflection


_δ_ _f_ Flap deflection


_C_ _X_ _α_ Variation of X forces with _α_


_C_ _X_ _δe_ Variation of X forces with the elevator deflection


_C_ _X_ Variation of X forces with the flaps deflection
_δf_


_C_ _Y_ _α_ Variation of Y forces with _α_


_C_ _Y_ _β_ Variation of Y forces with _β_


_C_ _Y_ _p_ Variation of Y forces with pitch rate


_C_ _Y_ _r_ Variation of Y forces with roll rate


_C_ _Y_ _δr_ Variation of Y forces with the rudder deflection


_C_ _Z_ _α_ Variation of Z forces with _α_


Page XIV of 126


Martín José Caro Sanz Master RPAS


_C_ _Z_ _α_ ˙ Variation of Z forces with the rate of _α_


_C_ _Z_ _q_ Variation of Z forces with the pitch rate


_C_ _Z_ _δe_ Variation of Z forces with the elevator deflection


_C_ _Z_ Variation of Z forces with the rudder deflection
_δf_


_C_ _l_ _β_ Variation of roll moment with _β_


_C_ _l_ _p_ Variation of roll moment with roll rate


_C_ _l_ _r_ Variation of roll moment with yaw rate


_C_ _l_ _δa_ Variation of roll moment with the aileron deflection


_C_ _l_ _δr_ Variation of roll moment with the rudder deflection


_C_ _m_ _α_ Rate of change of _C_ _m_ with respect to alpha.


_C_ _m_ _α_ ˙ Rate of change of _C_ _m_ with respect the rate of alpha.


_C_ _m_ _q_ Rate of change of _C_ _m_ with respect the rate of pitch.


_C_ _m_ _δe_ Variation of pitch moment with the elevator deflection


_C_ _m_ Variation of pitch moment with the flaps deflection
_δf_


_C_ _n_ _β_ Variation of yaw moment with _β_


_C_ _n_ _p_ Variation of yaw moment with roll rate


_C_ _n_ _r_ Variation of yaw moment with yaw rate


_C_ _n_ _δr_ Variation of yaw moment with the rudder deflection


_C_ _n_ _δa_ Variation of yaw moment with the aileron deflection


Page XV of 126


# **Document I** **Report**

Page 1 of 126


# **Chapter 1** **Introduction**



Page 2 of 126


Martín José Caro Sanz Master RPAS


The design and development of drones represent a highly complex process char

acterized by the need to overcome rigorous requirements and comply with specific


regulations. This is due to the importance of ensuring a high level of safety in flight


operations, a challenge that becomes even more complex when there is no human pilot


on board. Drones must adhere to a wide range of regulations, ranging from max

imum flight altitudes to airspace restrictions, and they must have highly advanced


autonomous navigation and control systems to fly safely and accurately without con

stant human intervention. Additionally, real-time obstacle detection and avoidance,


as well as the implementation of robust communication and cybersecurity measures,


are essential elements to ensure the integrity and reliability of drones in various oper

ational scenarios, especially in urban or low-altitude environments.


The development of simulators before implementation in drones is essential for


reasons of safety, efficiency, and cost. These simulators allow testing systems and al

gorithms in a virtual environment, reducing the risk of costly and dangerous real-world


accidents while saving resources by avoiding tests on real aircraft. Furthermore, they


provide the opportunity to optimize performance and validate the design of guidance


and control systems, facilitate operator training, and are crucial tools in the research


and development of drone technologies, ensuring that these systems function reliably


and effectively before being deployed in operational situations.


The basic scheme of a simulator consists of a guidance system that provides the


trajectory to be followed by the aircraft, a controller that, by moving control surfaces


and varying thrust, is capable of bringing the aircraft to the reference provided by


the guidance system, a model that simulates behavior with resulting forces and mo

ments when varying control surfaces and thrust, and finally a navigation system that


simulates the acquisition of aerodynamic data necessary for the proper flight of the


aircraft. In this document, the aim is to provide a solution to this problem through


the development of a modular simulator defined in this section.


Within this context, it is relevant to highlight the aircraft that will serve as the


subject of simulation in this project: the Céfiro, Figure 1.1, an aircraft designed by the

University of Seville [1]. The Céfiro is a model aircraft propelled by a single-cylinder


Page 3 of 126


Report _1. Introduction_


two-stroke engine. Its technical specifications include a MTOW (Maximum Takeoff


Weight) of 25.6 kilograms.


Figure 1.1: The simulated aircraft: The Céfiro [1]


The specific geometry of this aircraft is detailed in the attached blueprint, provid

ing a comprehensive view of its design and dimensions. Regarding its performance, the


Céfiro is capable of maintaining a cruising speed ranging from 90 to 140 kilometers per


hour, equivalent to a speed range of 25 to 40 meters per second. These characteristics


make the Céfiro an ideal subject for simulation and the development of control and


guidance systems in the field of unmanned aerial vehicles.


The technical specifications required to develop the simulator are as follows:


  - Aerodynamic Data: Stability coefficients as a function of angle of attack and


control surface deflections. Defined in Annex A.


  - Weight: 23 kg


  - Wingspan: 2.9320 m


  - Reference Area: 1.088 m [2]


  - Reference Chord: 0.3923 m


  - Propeller Radius: 0.2794 m


Page 4 of 126


Martín José Caro Sanz Master RPAS


  - Reference Speed: 19 m/s


  - Moments if Inertia: _I_ _xx_ = 2.496 kg _·_ m [2], _I_ _yy_ = 4.451 kg _·_ m [2], _I_ _zz_ = 6.509 kg _·_ m [2],

_I_ _xz_ = -0.373 kg _·_ m [2], _I_ _xy_ = 0 kg _·_ m [2], _I_ _yz_ = 0 kg _·_ m [2]

### **1.1 Motivation**


The main motivation behind this project is to develop a parametric flight control sys

tem for fixed wing aircraft. Through this preliminary project it is intended to lay

the foundations for a flight simulator based on a fixed-wing aircraft, the Céfiro [1] (a


drone from the University of Seville), with the intention of implementing the developed


system in any plane by adjusting certain parameters. Furthermore, its development


precedes the future expansion of both control and guidance systems. For instance, go

ing from the PID control to the adaptive control to be able to adapt to different flight


conditions, failures during the mission, sudden changes, etc. And predictive guidance


that improves the force-based proportional guidance developed in this document, so


that it is capable of predicting the position of the trajectory and therefore improving


the trajectory of the aircraft, as well as being able to adapt the flight speed to meet


the time requirement.


The development of a simulator is a meticulous process and is specific to each air

craft. Therefore, there is also an objective to create a modular architecture that can


be customized for various fixed-wing aircraft by varying certain parameters.


Additionally, on a personal level, the goal is to deepen knowledge in the field of


UAVs (Unmanned Aerial Vehicles), as it represents an activity at the forefront of

modern aviation with significant future prospects.

### **1.2 Objectives**


The final objective of this project is to develop a tool based on MATLAB and Simulink

to simulate the trajectories of a fixed-wing UAV (Unmanned Aerial Vehicle). The pur
pose is to make it flexible and quickly adaptable to any type of fixed-wing UAV.


Page 5 of 126


Report _1. Introduction_


At a more detailed level, there are certain objectives that need to be achieved to


reach the main goal. These objectives include:


  - Create a flight simulation tool using the Céfiro as the default aircraft.


  - Implement proportional guidance.


  - Enhance proportional guidance to incorporate the aerodynamic and structural


limitations present in real-world scenarios.


  - Develop a PID controller capable of faithfully adapting to the trajectory.


  - Create a navigation module capable of measuring the necessary variables and


providing the system with information about speed, attitude, and position.


  - Conduct a series of missions to test various guidance variants.


  - Ensure that the simulator can simulate complex missions, including maneuvers


such as sharp turns.


  - Generate graphical results in both 2D and 3D for visualizing simulations and


comparing parameters, such as flight time.

### **1.3 Procedure**


Within the development of the simulator, a series of steps must be followed to achieve


an optimal result. The steps that have been taken are as follows:


  - State of the art of UAVs today.


  - State of the art of flight simulators.


  - In-depth research on flight simulators.


  - Breaking down the problem into submodules: guidance, control, dynamics, and


navigation. Research on each submodule.


Page 6 of 126


Martín José Caro Sanz Master RPAS


  - Investigating the relationship between modules and starting with the simplest


one.


  - Researching the inputs and outputs of each module.


  - Creating the dynamics module or plant in MATLAB/Simulink.


  - Developing the navigation module in MATLAB/Simulink.


  - Developing the controller module in MATLAB/Simulink.


  - Developing the guidance module in MATLAB/Simulink.


  - Establishing connections and conducting checks between modules while keeping

certain parameters fixed and conducting simple simulations (such as level flight,


gliding, etc.).


  - Checking simple missions (level path, gentle turns, climb without turning).


  - Checking and improving each module.


  - Checking complex missions (multiple waypoints, climbing turns, etc.).


  - Simulating a complete mission.


  - Fine-tuning and addressing details.

### **1.4 Scheme**


Below is a brief summary of each section to be developed within the report, aimed at


facilitating the reader’s understanding and comprehension of the document:


  - **State of Art:** This section provides the context in which the simulator is devel

oped, including predecessors for each subsystem within the tool. It also briefly


covers the history of UAVs.


  - **Theoretical Basis:** In this section, you will cover the theoretical foundations


of each subsystem within each block, laying the groundwork for practical imple

mentation.


Page 7 of 126


Report _1. Introduction_


  **Methodology:** The methodology section comprehensively details the creation


of all simulator code, both in MATLAB and Simulink. It explains everything


needed to develop the simulator from scratch.


  - **Results:** In this section, you will define a series of missions for the simulator’s


aircraft. The aim is to test the software’s functionality and compare two types


of guidance.


  - **Conclusions and future work:** The conclusions section discusses the results


and addresses the objectives set in the introduction. In the future work sec

tion, you will explore further improvements, such as predictive guidance and the


introduction of adaptive control to enhance the PID controller.


  - **Annexes:** In the annexes, you will find the contracted party’s project plan, the


final budget, and the aerodynamic data of the aircraft.


Below is a brief introduction to each block of the simulator, providing an initial


overview of the content of each module.


  - **Model**


The model is the system that contains the physics of the aircraft. It takes input


variables from the controller, such as _δ_ _T_, _δ_ _e_, _δ_ _a_, and _δ_ _r_, calculates the resulting


forces and moments on the aircraft, and provides outputs like velocity, position,


and attitude.


Internally, the model can be divided into several components, including the Earth


model, atmospheric model, aerodynamic and propulsion model, and dynamic


model, as illustrated in Figure 1.2.


Page 8 of 126


Martín José Caro Sanz Master RPAS


Figure 1.2: Global System Model [16]


The outputs from this block feed into the navigation block and provide feedback


to the other blocks.


  - **Controller**


The controller is an essential part of simulators, and the type of controller used


can significantly impact the results. One of the most basic controllers is the PID


controller, which aims to reach the reference value of the input. This is achieved


using a proportional part, an integral part, and in some cases, a derivative part.


Delving deeper into the controller, it can be divided into longitudinal control


and lateral-directional control. Longitudinal control handles speed and flight


path angle (gamma) using throttle input ( _δ_ _T_ ) and elevator input ( _δ_ _e_ ). Lateral

directional control manages roll angle and yaw angle with aileron input ( _δ_ _a_ )


and rudder input ( _δ_ _r_ ). The variables fed into the controller from the guidance

system include flight path angle ( _γ_ ), course angle ( _χ_ ), and reference speed ( _V_ _ref_ ).


  **Navigation**


The navigation block is responsible for obtaining the variables that the air

craft would acquire in real life to determine its speed, attitude, and other flight


variables necessary for feedback to make the aircraft controllable. Specifically,


Gaussian noise is applied to introduce a small white noise in the output variables


Page 9 of 126


Report _1. Introduction_


of the block.


  - **Guidance**


When defining the trajectory for the aircraft to follow, a series of waypoints that


the aircraft must pass through are established. The line connecting each way

point with the next is known as a segment, and it represents the path for the


aircraft to follow.


Once the trajectory is generated, the controller needs to be provided with values


for the reference variables, which include the flight path angle, roll angle, and


velocity.


Various strategies can be employed for the guidance system, and this project ex

plores two: the proportional guidance and the force-based proportional guidance.


The former is simpler than the latter.


Page 10 of 126


# **Chapter 2** **State of Art**



Page 11 of 126


Martín José Caro Sanz Master RPAS


The motivation for this work is based on the significant growth of UAVs in recent


years and the prospects for further growth in the future [2]. This boom has been


driven by the decreasing costs of electronic systems and the accessibility to advanced


technologies. This situation has led to more companies, including smaller ones, en

tering the field of UAV development and competing with the established market giants.


It is important to note that UAVs also pose challenges in terms of safety, as they


can be used for both peaceful and potentially dangerous applications, including mil

itary situations. This underscores the importance of having appropriate tools and


technologies for the design, control, and simulation of these devices.


In this context, the motivation behind this work arises with the goal of designing


and developing a UAV simulator. This document details the step-by-step process of


creating a computer tool that allows for the simulation of trajectories for a fixed-wing


drone, encompassing aspects such as the dynamics and control of the drone, trajec

tory generation, and the required sensors for its operation. The resulting tool could


then be translated into suitable programming code for implementation on a baseboard.


It is therefore advisable to highlight the origin of UAVs. According to historical


data, the first unmanned aerial vehicle was the hydrogen and hot air balloon in 1783

[3], Figure 2.1, although they were not specifically referred to as UAVs because the


term did not exist at that time. However, it can be recognized that these balloons


represented an early form of UAVs since they did not rely on the presence of a crew


on board to fly.


Focusing on multirotor UAVs, it can observe some important milestones in their


early development. One example dates back to 1907 when the Breguet-Richet broth
ers developed the first aircraft with rotating wings [4], Figure 2.2. Another significant


advancement was made by Etienne Oehmichen in the 1920s, who designed a helicopter


with four rotors and eight propellers [5]. In 1923, Dr. George de Bothezat and Ivan


Jerome created an aircraft with six "X"-shaped rotors, using two small propellers for


thrust and directional control [6]. In 1956, Convertawings designed a quadrotor that


served as a prototype for future civil and military helicopters [7]. Another example is


Page 13 of 126


Report _2. State of Art_


the Curtiss-Wright VZ-7, Figure 2.3, a VTOL aircraft developed in 1958 for the U.S.

Army, which controlled flight by adjusting the thrust of its four propellers [8].


Figure 2.1: Illustration of a hot air balloon in 1783 [3].


Figure 2.2: Photo of the Breguet-Richet brothers with the first aircraft with rotating
wings [4].


Figure 2.3: The Curtiss-Wright VZ-7 [8].


Page 14 of 126


Martín José Caro Sanz Master RPAS


With the development and refinement of drone technology, especially in the mili

tary sector, the path was opened for their use in non-military applications. In 2006,


the United States Federal Aviation Administration issued the first commercial permits

for drone use, marking a significant milestone in the history of commercial drones [9].


Today, multirotor UAVs have a wide range of civilian applications that have proven


their utility in various industries. Some of the most common uses include photography,


photogrammetry, infrastructure inspection, precision agriculture, search and rescue,


cargo delivery, surveillance, and more.


Focusing on fixed-wing UAVs, it can observe some significant milestones in their


early development. Historically, it was the military industry that drove the develop

ment of unmanned aircraft. In the 1960s, these vehicles were already used as aerial


targets for training and testing anti-aircraft defense systems. It was during the Viet

nam War that the potential of unmanned aircraft in wartime scenarios began to be


exploited. An example is the "Ryan Firebee," which was used for reconnaissance mis

sions in hostile areas. These aircraft allowed the USAF to increase its operational


capability because with these vehicles, there was no risk of losing any lives, enabling


the execution of missions considered too risky for manned aviation.


In addition to these military applications, there has been a growing interest in


the use of these aircraft in civilian missions over the last decade. In particular, there

has been significant development of lightweight and medium-sized UAVs (weighing

between 5 and 200 kilograms), which have significantly lower construction and de

velopment costs compared to manned aviation. They can also be easily deployed in


various scenarios and have much lower operating costs. This has allowed these air

craft to be used in fields such as crop monitoring, border surveillance, wildfire control,


monitoring of natural parks, and many other applications.


The term "UAVs" as the name suggests, stands for Unmanned Aerial Vehicles.


Therefore, robust control and guidance systems are required to ensure their safe flight.


This is where simulators come into play – these are systems capable of simulating the


behavior of an aircraft as closely to reality as possible.


Page 15 of 126


Report _2. State of Art_


Simulators have their origins in the field of control engineering, where the concept


of adapting a system to a mathematical model was born. The goal is to generate an


input and obtain an output that closely resembles reality. Aircraft simulators can be


divided into four essential modules: guidance, control, plant, and navigation.


With the advancement and improvement of drones, especially in their military ap

plications, flight simulation systems have been developed over time. These systems are


designed for both manned aircraft, as seen in real-time simulators like Flight Simula

tor, and unmanned aircraft, where algorithms can be implemented in various software


programs. In the case of unmanned aircraft, the vehicle performs a series of missions


based on predefined guidance and control parameters within the software.


Guidance and control tools are essential when it comes to flying a UAV. In the


literature, there are various cases where these systems are studied. Starting with a


more basic level, there are approaches based on missile guidance and control [10] and


[11]. In these approaches, the guidance system calculates the acceleration that the


aircraft must have to adapt to the reference trajectory.


There are also works where guidance and control are developed together as an in

tegral system [12], although this approach complicates the problem by not separating


guidance and control. Therefore, it is better to separate these problems to have a


modular structure.


In [13], a structure is proposed where, starting from a generated trajectory, head
ing, altitude, and speed references are generated based on the differences with the


aircraft’s trajectory. Then, the controller is responsible for reaching these references


by adjusting the control surface deflections.


After the review, it has been chosen to create an architecture that includes separate


modules for guidance, control, plant, and navigation. In other words, a modular archi

tecture where each module is independent of the others but requires their outputs to


conduct a flight simulation. Specifically for guidance and control, a guidance approach


Page 16 of 126


Martín José Caro Sanz Master RPAS


similar to that of a missile has been chosen, with variations to adapt the required ac

celerations to the limits of an aircraft. For control, a PID controller has been chosen, a


basic controller capable of controlling the speed, heading, and altitude of the reference


trajectory by adjusting the aircraft’s speed, roll angle, and path angle. All of this is


done to adapt to the reference trajectory, and when combined with sensors, it forms the


complete simulator. Figure 2.4 shows the schematic representation of this architecture.


Figure 2.4: General scheme of the simulator [16]


Page 17 of 126


# **Chapter 3** **Theoretical Basis**

Page 19 of 126


Martín José Caro Sanz Master RPAS


In this section, the goal is to establish the foundations of the simulator, specifically


concerning reference systems and the models employed. Furthermore, this project will


be delved into the physics underlying the controller, guidance, and navigation systems.

### **3.1 Model**


The aircraft model comprises a set of equations that define its physical behavior. This


model can be divided into the Earth model, Atmosphere model, Aerodynamic and


Propulsion model, and Dynamic model. The schematic representation of this division


is illustrated in Figure 3.1.


Figure 3.1: Global System Model [16]

#### **3.1.1 Earth model**


The Earth model relates the aircraft to the Earth’s shape, forces, and reference frames


it uses. It starts by defining the ensemble of reference systems employed within the


simulator.


**Reference Systems**


A reference system is a set of coordinates and rules used to describe and analyze the


motion of an aircraft in three-dimensional space. This system provides a reference


basis for measuring the position, velocity, and orientation of the aircraft during its


flight.


Page 21 of 126


Report _3. Theoretical Basis_


There are several reference systems used in flight mechanics, and the choice of


which one to use depends on the specific objectives. The following are definitions of


some of the systems commonly used [15]:


  - Earth Axes:


Earth axes are a reference system used to describe the position and motion of


an aircraft in relation to the Earth’s surface. This reference system takes the


Earth as its starting point and is used to measure the aircraft’s position and


orientation based on its relative position to the Earth’s surface. Earth axes are


typically defined as follows:


**–**
North Axis (N): This axis points toward the geographic North Pole and is


perpendicular to the plane of the Earth’s surface. It indicates the north

south direction.


**–**
East Axis (E): This axis is perpendicular to the north axis and points


eastward. It indicates the east-west direction.


**–**
Vertical Axis (V or Z): This axis is perpendicular to the horizontal plane


formed by the north and east axes and points upward, away from the Earth’s


surface. It indicates altitude or vertical distance relative to sea level.


  - Body Axes


Body axes, Figure 3.2 are a reference system used to describe the motion and at

titude of an aircraft in relation to its own structure. Unlike Earth axes, which are


fixed to the Earth’s surface, body axes move with the aircraft and are anchored


to its structure. Body axes are typically defined as follows:


**–**
Longitudinal Axis (X or Roll Axis): This axis extends along the aircraft’s

fuselage, from nose to tail. It is perpendicular to the flight path and is


used to measure roll movements of the aircraft. Roll movements involve a


rotation around the longitudinal axis and occur when the aircraft’s wings


tilt up or down.


**–**
Lateral Axis (Y or Pitch Axis): This axis is perpendicular to the longitu

dinal axis and runs from wingtip to wingtip. It is used to measure pitch


Page 22 of 126


Martín José Caro Sanz Master RPAS


movements of the aircraft. Pitch movements involve a rotation around the


lateral axis and occur when the aircraft’s nose pitches up or down.


**–**
Vertical Axis (Z or Yaw Axis): This axis is perpendicular to both the longi

tudinal and lateral axes and points downward from the top of the aircraft. It


is used to measure yaw movements of the aircraft. Yaw movements involve


a rotation around the vertical axis and occur when the aircraft horizontally


rotates around its central axis.


Figure 3.2: Body Axes of an aircraft [15]


  - Local Horizon Axes


Local horizon axes are a reference system used to describe the position, orien

tation, and movement of an aircraft in relation to its immediate environment,


specifically with respect to the Earth’s surface. Unlike Earth-fixed axes, which


are stationary relative to the Earth, local horizon axes move with the aircraft and


align with the nearby horizon. These axes are essential for pilots to understand


the attitude and orientation of the aircraft during flight. Local horizon axes are


typically defined as follows:


**–**
Forward Horizontal Axis (X or local longitudinal axis): This axis is aligned


with the aircraft’s nose and points forward in the direction of its relative


motion. It is parallel to the aircraft’s longitudinal axis and is used to


describe pitch movements of the aircraft, i.e., when the nose pitches up or


down relative to the local horizon.


Page 23 of 126


Report _3. Theoretical Basis_


**–**
Right Horizontal Axis (Y or local lateral axis): This axis is perpendicular


to the forward longitudinal axis and points to the right of the aircraft. It is


used to describe roll movements of the aircraft, i.e., when the aircraft tilts


its wings to one side or the other relative to the local horizon.


**–**
Downward Vertical Axis (Z or local vertical axis): This axis is perpendicular


to both the forward longitudinal and lateral axes and points downward from


the bottom of the aircraft. It is used to describe yaw movements of the


aircraft, i.e., when the aircraft rotates around its vertical axis relative to


the local horizon.


  - Wind Axes


Wind axes, Figure 3.3, are a set of coordinates used in meteorology and aerody

namics to describe the direction and speed of the wind in relation to an aircraft


or object moving in the atmosphere. These axes are essential for understanding


how the wind affects the performance and navigation of the aircraft. Wind axes


are typically defined as follows:


**–**
Relative Wind Axis (WR): This axis is aligned with the direction of the


relative wind incident on the aircraft. In other words, it points in the


opposite direction to the relative wind. The relative wind is the speed and


direction of the wind experienced by the aircraft due to its motion through


the air. The relative wind axis is used to describe how the wind affects the


aircraft’s airspeed and lift.


**–**
Crosswind Axis (WT): This axis is perpendicular to the relative wind axis


and points to one side of the aircraft. It is used to describe the component of


the wind that acts laterally on the aircraft, known as crosswind. Crosswind


can affect the aircraft’s lateral trajectory during takeoff, landing, and flight.


**–**
Upwind Axis (WW): This axis is perpendicular to the relative wind axis


and points upward. It is used to describe the component of the wind that


acts vertically on the aircraft, known as updraft or downdraft. Updraft or


downdraft can affect the aircraft’s altitude and stability during flight.


Page 24 of 126


Martín José Caro Sanz Master RPAS


Figure 3.3: Relation between boda axes and wind axes [15]


  - Stability Axes


Stability axes, Figure 3.4 are an imaginary set of three axes used in aerodynamics


and flight mechanics to describe how an aircraft behaves and balances during its


flight. These axes are essential for understanding the stability and control of an


aircraft in the air. The stability axes are typically defined as follows:


**–**
Longitudinal Axis: This axis extends along the length of the aircraft, from


nose to tail. It is used to describe roll movements of the aircraft, i.e., when


the aircraft rotates around its longitudinal axis. Stability along this axis


relates to lateral stability of the aircraft.


**–**
Lateral Axis: This axis is perpendicular to the longitudinal axis and passes


through the aircraft from wingtip to wingtip. It is used to describe pitch


movements of the aircraft, i.e., when the nose of the aircraft rises or de

scends. Stability along this axis relates to longitudinal stability of the air

craft.


**–**
Vertical Axis: This axis is perpendicular to both the longitudinal and lat

eral axes and points downward from the top of the aircraft. It is used


to describe yaw movements of the aircraft, i.e., when the aircraft rotates


horizontally around its vertical axis. Stability along this axis relates to


directional stability of the aircraft.


Page 25 of 126


Report _3. Theoretical Basis_


Figure 3.4: Relation between stability axes and body axes [15]


  - Topocentric System


The topocentric system, Figure 3.5, is a reference frame used to describe the


position of objects in relation to an observer on the surface of the Earth. This


system is based on the location of the observer as the primary reference point and


aims to provide coordinates that describe the position of objects in the sky from


the perspective of that specific observer. Coordinates in a topocentric system


typically include:


**–**
Altitude (Altitude or Elevation): Altitude measures the vertical angle from


the horizon to the celestial object, measured in degrees. It is the angular


distance from the horizon to the object in the sky, passing through the


zenith (the point directly above the observer).


**–**
Azimuth (Azimuth or Azimuth): Azimuth measures the horizontal angle


from true north clockwise to the direction of the object. It is measured in


degrees and provides the direction in which the object is located relative to


true north.


**–**
Zenith Distance (Zenith Distance): It is the complement of altitude and is


measured in degrees. It represents the angular distance from the zenith to


the celestial object and is useful for determining the exact position in the


sky.


Page 26 of 126


Martín José Caro Sanz Master RPAS


Figure 3.5: Topocentric system [15]


  - Transformation Matrices


Rotation transformation matrices are used in flight mechanics and aviation to


describe how an aircraft is oriented or rotates in three-dimensional space. These


matrices allow for the representation and calculation of changes in the aircraft’s


orientation after a rotation around one or more axes. The main rotations con

sidered in flight mechanics are:


**–**
From Earth axes to topocentric system:



_−_ sin _ϕ_ cos _λ_ _−_ sin _ϕ_ sin _λ_ cos _ϕ_



_R_ _TE_ =









_−_ sin _λ_ cos _λ_ 0







 (3.1)



_−_ cos _ϕ_ cos _λ_ _−_ cos _ϕ_ sin _λ_ sin _ϕ_



**–**
From local horizon system to body axis system:



cos _θ_ cos _ψ_ cos _θ_ sin _ψ_ _−_ sin _θ_



_R_ _BH_ =









sin _θ_ sin _ϕ_ cos _ψ −_ sin _ψ_ cos _ϕ_ sin _ψ_ sin _θ_ sin _ϕ_ + cos _ψ_ cos _ϕ_ sin _ϕ_ cos _θ_


sin _θ_ cos _ϕ_ cos _ψ_ + sin _ψ_ sin _ϕ_ sin _θ_ cos _ϕ_ sin _ψ −_ cos _ψ_ sin _ϕ_ cos _ϕ_ cos _θ_

(3.2)


Page 27 of 126








Report _3. Theoretical Basis_


**–**
From wind axis system to body axis system:



cos _α_ cos _β_ _−_ cos _α_ sin _β_ _−_ sin _α_





 (3.3)



_R_ _BW_ =









sin _β_ cos _β_ 0


sin _α_ cos _β_ _−_ sin _α_ sin _β_ cos _α_



**Terrain model**


For the Earth model, certain considerations must be made:


  - A flat Earth model is adopted, neglecting the curvature of the Earth.


  - Position is described by topocentric coordinates x, y, and z.


  - The initial position of the aircraft is taken as the origin of the topocentric coor

dinate system, at the average sea level altitude.


Based on this, in the Earth model, the altitude at which the aircraft is located


is calculated, as well as how gravity acts on it. To do this, it is necessary to know


that topocentric coordinates are defined as follows with respect to the origin of the


reference system:


  - Coordinate x measures the displacement of the aircraft to the North.


  - Coordinate y measures the displacement of the aircraft to the East.


  - Coordinate z measures the vertical displacement toward the center of the Earth.


Since the origin is at sea level altitude, z can be equated to altitude above sea


level. To measure height above the ground level (also known as AGL height), a terrain


model is required.


For the terrain model, _h_ _G_ ( _x, y_ ), knowledge of the geographical shape of the terrain

over which the aircraft is flying is necessary. It is related to the altitude above sea


level as follows:


_h_ _AGL_ = _−z −_ _h_ _G_ ( _x, y_ ) (3.4)


Finally, in this project, the terrain is assumed to be at sea level at all times, so:


_h_ _G_ ( _x, y_ ) is equal to 0.


Page 28 of 126


Martín José Caro Sanz Master RPAS

#### **3.1.2 Atmosphere model**


The atmosphere model is a mathematical and theoretical representation of how atmo

spheric conditions such as pressure, temperature, density, wind speed, and chemical


composition vary with altitude in the Earth’s atmosphere. These models are essential


in aviation, astronautics, meteorology, and various scientific disciplines to understand


and predict the behavior of the atmosphere in different situations and geographical


locations.


There are several atmosphere models used for different applications and altitudinal


ranges. In this project, the most commonly used one will be applied, the International


Standard Atmosphere (ISA). This is a widely used standard model that describes

typical atmospheric conditions worldwide. ISA is divided into layers with specific


temperature, pressure, and density profiles for each layer. The lowest layer, known as


the troposphere, is where most weather and commercial aviation occur.


The Table 3.1 below shows the different layers with their properties:


Layer _h_ 0 (m) _a_ (K/km) _T_ 0 (K) _p_ 0 (Pa) _ρ_ 0


Troposphere 0.0 -6.5 288.15 101325 1.2250


Tropopause 11000 0.0 216.65 22632 0.3639


Stratosphere 20000 1.0 216.65 5474.9 0.0880


Stratosphere 32000 2.8 228.65 868.02 0.0132


Stratopause 47000 0.0 270.65 110.91 0.0020


Mesosphere 51000 -2.8 270.65 66.939


Mesosphere 71000 -2.0 214.65 3.9564


Mesopause 84852 0.0 186.87 0.3734


Tabla 3.1: ISA parameters by layers


Each layer has a different value for the thermal gradient (a value that determines


how temperature changes with altitude). Depending on whether this gradient is equal

to or different from zero, different equations will be used to obtain the results. The


Page 29 of 126


Report _3. Theoretical Basis_


Table 3.2 illustrates these concepts, where _R_ _g_ is 287 _m_ [2] _/_ ( _s_ [2] _K_ ).












|Gradient a = 0|Gradient a ̸= 0|
|---|---|
|_T_(_h_) =_ T_0<br>_p_(_h_) =_ p_0_ · e_<br>_−_<br>_g_<br>_RgT_ _·_(_h−h_0)<br>_ρ_(_h_) =_ ρ_0_ · e_<br>_−_<br>_g_<br>_RgT_ _·_(_h−h_0)|_T_(_h_) =_ T_0 +_ a ·_ (_h −h_0)<br>_p_(_h_) =_ p_0<br><br>_T_(_h_)<br>_T_0<br>_−_<br>_g_<br>_aRg_<br>_ρ_(_h_) =_ ρ_0<br><br>_T_(_h_)<br>_T_0<br>_−_1_−_<br>_g_<br>_aRg_|



Tabla 3.2: Parameters of ISA model in function of the gradient

#### **3.1.3 Aerodynamic model**


An aerodynamic model is a mathematical or physical representation used to describe


and predict the behavior of an object in motion through the air or any other fluid.


These models are fundamental in aerodynamics, a branch of physics that studies the


interaction between objects and the flow of air or other fluids.


Aerodynamic models can vary in complexity from simple approximations to highly


detailed computational simulations. For this aerodynamic model, the equations of the

6-DOF (Degrees of Freedom) model in body axes have been defined first. Figure 3.6


shows the schematic of the system.


Figure 3.6: Diagram of a fixed-wing aircraft with 6 Degrees of Freedom (DOF) [15]


Page 30 of 126


Martín José Caro Sanz Master RPAS


Here are the equations obtained when developing the force diagram:


_X −_ _mg_ 0 sin _θ_ = _m_ ( ˙ _u −_ _rv_ + _qw_ ) _,_ (3.5)


_Y_ + _mg_ 0 cos _θ_ sin _ϕ_ = _m_ (˙ _v_ + _ru −_ _pw_ ) _,_ (3.6)


_Z_ + _mg_ 0 cos _θ_ cos _ϕ_ = _m_ ( ˙ _w −_ _qu_ + _pv_ ) _,_ (3.7)


_L_ = _I_ _x_ ˙ _p −_ _I_ _xz_ ˙ _r_ + ( _I_ _z_ _−_ _I_ _y_ ) _qr −_ _I_ _xz_ _pq,_ (3.8)


_M_ = _I_ _y_ ˙ _q_ + ( _I_ _x_ _−_ _I_ _z_ ) _pr −_ _I_ _xz_ ( _p_ [2] _−_ _r_ [2] ) _,_ (3.9)


_N_ = _I_ _z_ ˙ _r −_ _I_ _xz_ ˙ _p_ + ( _I_ _y_ _−_ _I_ _x_ ) _pq_ + _I_ _xz_ _qr._ (3.10)


It is necessary to convert the system from body axes to wind axes since the aircraft


has the necessary sensors for parameters such as _α_, _β_, and _V_ _a_ . Similarly, to determine


the forces and moments on the aircraft based on control surface deflections, the co

efficients of drag, lift, and side force must be obtained, which are easier to obtain by


changing to stability axes, where they can be decomposed into stability coefficients.


These stability coefficients can be obtained using software such as DATCOM or Tor

nado [14]. The following equations show how to obtain the aerodynamic forces and

moments based on the absolute stability coefficients, as well as the coefficients _C_ _D_, _C_ _C_

and _C_ _L_ .











 =













0 1 0


sin _α_ 0 cos _α_













12 _[ρV]_ _a_ [ 2] _[SC]_ _[X]_ _S_
12 _[ρV]_ _a_ [ 2] _[SC]_ _[Y]_ _S_
12 _[ρV]_ _a_ [ 2] _[SC]_ _[Z]_ _S_





 (3.11)



_X_ _A_

_Y_ _A_

_Z_ _A_



cos _α_ 0 _−_ sin _α_



















21 _[ρV]_ _a_ [ 2] _[SbC]_ _[l]_ _S_
21 _[ρV]_ _a_ [ 2] _[S][cC]_ [¯] _[m]_ _S_
12 _[ρV]_ _a_ [ 2] _[SbC]_ _[n]_ _S_











 =













0 1 0


sin _α_ 0 cos _α_





 (3.12)



_L_ _A_

_M_ _A_

_N_ _A_



cos _α_ 0 _−_ sin _α_













_C_ _D_



_C_ _C_

 _C_ _L_





 =















_−_
_C_ _X_ _S_



_C_ _Y_ _S_

_−_

 _C_ _Z_ _S_





 (3.13)



cos _β_ _−_ sin _β_ 0


sin _β_ cos _β_ 0



0 0 1



Page 31 of 126


Report _3. Theoretical Basis_


Finally, the final equations to obtain the necessary coefficients are:


_C_ _X_ _S_ = _C_ _X_ _α_ ( _α_ ) + _C_ _X_ _δe_ ( _α, δ_ _e_ ) + _C_ _X_ _δf_ ( _α, δ_ _f_ ) _,_ (3.14)



_C_ _Z_ _S_ = _C_ _Z_ _α_ ( _α_ ) + _C_ _Z_ _α_ ˙ ( _α_ ) _[α]_ [˙] _[c]_ [¯]



2 _u_ _s_ + _C_ _Z_ _δe_ ( _δ_ _e_ ) + _C_ _Z_ _δf_ ( _δ_ _f_ ) _,_ (3.15)



2 _[α]_ _u_ _[c]_ [¯] _s_ + _C_ _Z_ _q_ ( _α_ )2 _[q]_ _u_ _[c]_ [¯] _s_




_[p][b]_ + _C_ _Y_ _r_ ( _α_ ) _[rb]_

2 _u_ _s_ 2 _u_



_C_ _Y_ _S_ = _C_ _Y_ _β_ ( _α_ ) _β_ + _C_ _Y_ _p_ ( _α_ ) _[p][b]_



2 _u_ _s_ + _C_ _Y_ _δr_ ( _δ_ _r_ ) _,_ (3.16)



_C_ _l_ _S_ = _C_ _l_ _β_ ( _α_ ) _β_ + _C_ _l_ _p_ ( _α_ ) _[p][b]_




_[p][b]_ + _C_ _l_ _r_ ( _α_ ) _[rb]_

2 _u_ _s_ 2 _u_



2 _u_ _s_ + _C_ _l_ _δa_ ( _δ_ _a_ ) + _C_ _l_ _δr_ ( _δ_ _r_ ) _,_ (3.17)



_C_ _m_ _S_ = _C_ _m_ _α_ ( _α_ ) + _C_ _m_ _α_ ˙ ( _α_ ) _[α]_ [˙] _[c]_ [¯]



2 _u_ _s_ + _C_ _m_ _δe_ ( _δ_ _e_ ) + _C_ _m_ _δf_ ( _δ_ _f_ ) _,_ (3.18)



2 _[α]_ _u_ _[c]_ [¯] _s_ + _C_ _m_ _q_ ( _α_ )2 _[q]_ _u_ _[c]_ [¯]




_[p][b]_ + _C_ _n_ _r_ ( _α_ ) _[rb]_

2 _u_ _s_ 2 _u_



_C_ _n_ _S_ = _C_ _n_ _β_ ( _α_ ) _β_ + _C_ _n_ _p_ ( _α_ ) _[p][b]_



2 _u_ _s_ + _C_ _n_ _δa_ ( _α, δ_ _a_ ) + _C_ _n_ _δr_ ( _δ_ _r_ ) _,_ (3.19)



Where:


  - _δ_ _e_  - 0 implies pitch moment.


  - _δ_ _a_  - 0 implies positive roll moment.


  - _δ_ _r_  - 0 implies positive yaw moment.


  - _δ_ _f_  - 0 implies an increase in the coefficient of lift.


**Mass model**


In the development of this work, mass has been considered constant. However, it is


a parameter that can be modified. In a future evolution of the model, the goal is to


incorporate a variable mass model and an electric propulsion model.

#### **3.1.4 Propulsion model**


A propulsion model is a mathematical or physical representation that describes the


operation of a propulsion system, such as an engine or a set of engines, that propels a


vehicle.


Page 32 of 126


Martín José Caro Sanz Master RPAS


The propulsion model for the aircraft in this simulator consists of a combustion


engine and a propeller at the front of the aircraft. When the propeller rotates, it


generates a force aligned with the X-axis of the aircraft and creates a rolling moment


around this axis in the form of torque.


The thrust generated by the propeller depends on the aircraft’s speed in the X-axis,


the number of propeller revolutions, and the air density. So _F_ _T_ is the propulsion force


applied in the X axis in N, and Ω is the revolutions of the propellers in rad/s, applied


also around the X axis.


The propulsion system has the following limitations:


  - Ω _max_ = 523.58 rad/s


  - Ω _min_ = 52.358 rad/s


  - _F_ _T_ _min_ = 0 N


  - _F_ _T_ _max_ = 100 N


Page 33 of 126


Report _3. Theoretical Basis_

### **3.2 Controller**


A controller is a device, software, or system used to manage, regulate, or manipulate


a process or system based on a series of input signals or inputs in order to achieve a


desired outcome or maintain a specific state. It is an essential component in fields such


as industrial automation, electronics, robotics, control engineering, computer science,


aviation, and more. There are various types of controllers, but the one used in this


document is the PID controller.


A PID (Proportional-Integral-Derivative) controller is a type of controller used


in closed-loop control systems to maintain a variable at a desired value. The PID


controller adjusts the proportional, integral, and derivative actions to achieve stability


and precision

#### **3.2.1 PID**


One of the most commonly used procedures in control is the PID (Proportional

Integral-Derivative) controller, as described by Gavilan [16]. It is used to adapt a

variable to a reference value. The error is defined as the reference value minus the


variable value at that moment.


In every control system, there is an input variable, _u_, and a controlled variable, _x_ .


When applying the Laplace transform, this relationship can be expressed as:


_X_ ( _s_ ) = _G_ ( _s_ ) _U_ ( _s_ ) _,_ (3.20)


Where _G_ ( _s_ ) is the transfer function of that system. Applying these concepts leads


to the general PID control law, which can be written as:



_u_ ( _t_ ) = _k_ _P_ _e_ ( _t_ ) + _k_ _I_



� 0 _t_



_de_ ( _t_ )
_dτ_ + _k_ _D_
0 _dt_



(3.21)
_dt_



When applying the Laplace transform, it would be as follows:


_E_ ( _s_ )
_U_ ( _s_ ) = _k_ _P_ _E_ ( _s_ ) + _k_ _I_ + _sk_ _D_ _E_ ( _s_ ) _,_ (3.22)

_s_


Page 34 of 126


Martín José Caro Sanz Master RPAS


The constants _k_ _P_, _k_ _I_, and _k_ _D_ define the behavior of the PID. There are various


methods to obtain these constants, but one of the most commonly used methods is to


select them experimentally, although this procedure is sometimes challenging. In this


project, the integral part will be primarily used to eliminate steady-state error.


Page 35 of 126


Report _3. Theoretical Basis_

### **3.3 Navigation**


The navigation system of a UAV is a set of components and software designed to


enable the unmanned aircraft to autonomously and accurately navigate in airspace,


reach specific destinations, or carry out predefined missions. In this project, the navi

gation system is responsible for measuring the necessary variables. It uses sensors such


as GPS (Global Positioning System), IMU (Inertial Measurement Unit), and magne

tometers to determine its position, velocity, and orientation in three-dimensional space.


These sensors provide information about the drone’s location in terms of geographical


coordinates and its orientation with respect to specific axes.

#### **3.3.1 Sensors**


Among the necessary sensors, it can be find the GPS, the Pitot tube, the IMU, the


altimeter, and the vanes.


 - GPS


The Global Positioning System (GPS) of a drone is an essential component that


allows for precise determination of the three-dimensional location of the aircraft


based on signals received from a constellation of satellites in Earth’s orbit. By


triangulating signals from multiple satellites, the drone’s GPS receiver constantly


calculates its latitude, longitude, and altitude in real-time.


In this project, GPS is used to determine the position in Earth axes and the


ground speed.


  - Pitot Tube


A Pitot tube is a device used in aviation and aerodynamics to measure the


relative airspeed in relation to an object in motion, such as an aircraft. It


consists of two main parts:


**–**
Pitot Tube: It is a thin, long tube strategically positioned on the aircraft to


expose it to the surrounding airflow. The end of the Pitot tube has a small


opening that directly faces the airflow and captures the dynamic pressure


of the air as the aircraft moves through it.


Page 36 of 126


Martín José Caro Sanz Master RPAS


**–**
Stagnation Tube: It is a smaller second tube located inside the Pitot tube.


This inner tube is used to measure the static pressure of the air, which


remains constant due to a lateral opening that is not exposed to direct


airflow.


The principle of operation of the Pitot tube is based on the difference in pressure


between dynamic pressure (captured at the end opening of the tube) and static


pressure (captured at the lateral opening of the Stagnation tube). This pressure

difference is used to calculate the relative airspeed using Bernoulli’s equation,


which relates fluid velocity to fluid pressure.


The Pitot tube is fundamental in aviation as it provides crucial data about air

speed, which is used to calculate indicated airspeed (IAS), true airspeed (TAS),


equivalent airspeed (EAS), and ground speed (GS). This data is essential for

navigation, flight safety, and aircraft performance.


In this project, the Pitot tube is used to measure aerodynamic speed..


 - IMU


An Inertial Measurement Unit (IMU) is an electronic device used to measure


and record data related to acceleration, angular velocity (rate of rotation), and


in some cases, the orientation of an object in motion..


A typical IMU consists of several key components:


**–**
Accelerometers: These sensors measure linear acceleration in all three spa

tial directions (x, y, z). Accelerometer data is used to determine the velocity


and position of the moving object.


**–**
Gyroscopes: Gyroscopes measure angular velocity or the rate of rotation in


all three spatial directions. These sensors are crucial for determining the


orientation and angular movement of the object.


**–**
Magnetometers (in some IMUs): Magnetometers measure the intensity and

direction of the Earth’s magnetic field. They help correct errors in orienta

tion that may accumulate over time due to gyroscopic drift.


In this project, the IMU is used to calculate Euler angles, angular velocities,


and accelerations, and indirectly the body-to-Earth axis conversion matrix.


Page 37 of 126


Report _3. Theoretical Basis_


  - Altimeter


An altimeter is a device used to measure the altitude or height of an object with


respect to a specific reference, usually altitude above sea level.


The principle of operation of an altimeter is based on the measurement of at

mospheric pressure, as air pressure decreases with altitude. As an aircraft or an


individual ascends in altitude, atmospheric pressure decreases, and the altimeter


records this change in pressure to calculate the corresponding altitude.


In this project, the altimeter is used to measure the altitude of the aircraft


relative to the ground or sea level (as they are the same in this simulator).


  - Van’s


In an aircraft, vanes are used as part of the wind direction measurement and


control system. These vanes are aerodynamic instruments located on the exterior


surface of the aircraft, usually on the top and tail of the fuselage.


In this project, vanes are used to measure the angle of attack and sideslip angle.


**Gaussian Noise**


When making measurements, there are certain errors in sensors. These errors result in


data loss, corrupted information, noise, etc. In this project, the only estimated error


is noise.


Noise in sensors refers to random fluctuations or errors in the measurements pro

vided by a sensor. These errors can be due to a variety of factors and can affect the


accuracy and reliability of the data obtained by the sensor. Here are some common


causes of noise in sensors: electromagnetic interference, temperature variations, vi

brations and movements, quantization noise, calibration errors, environmental noise,


response time.


That’s why this noise is simulated with Gaussian noise. Gaussian noise is a type of


noise or interference that follows a normal distribution, also known as a Gaussian or


bell curve distribution. In the context of measurements and signal processing, Gaus

sian noise is a commonly used mathematical model to represent random errors or


Page 38 of 126


Martín José Caro Sanz Master RPAS


disturbances in measurements.


The key characteristics of Gaussian noise are: normal distribution, independence


and randomness of each deviation, zero mean, and known variance.

### **3.4 Guidance**


Guidance refers to the process of controlling and directing the virtual unmanned air

craft during a flight simulation. Guidance involves making decisions and taking actions


to achieve specific objectives, such as following a predefined flight path, maintaining


a constant altitude, avoiding obstacles, or carrying out specific tasks according to the


simulated mission.


In this project, guidance provides the necessary velocity, path angle, and roll angle


to adapt to the reference trajectory. Two types of guidance are proposed: proportional


guidance and force-based proportional guidance.

#### **3.4.1 Proportional guidance**


First, proportional guidance is defined, which is nothing more than the demand for an


acceleration according to the distance from the aircraft to a point on the trajectory,


_L_ _t_, the angle it forms with the aircraft’s velocity, _η_, a gain factor _N_, and the aircraft’s


velocity itself:


Figure 3.7: Diagram of the proportional guidance [16]


_V_ [2]
_a_ _hor_ = _N_ _hor_ sin _η_ _hor_ (3.23)

_L_ _t_


Page 39 of 126


Report _3. Theoretical Basis_


The same for the vertical:


_V_ [2]
_a_ _ver_ = _N_ _ver_ sin _η_ _ver_ (3.24)

_L_ _t_


With low values of _L_ _t_ and _N_, the system is unresponsive. When they are high, it


generates high oscillations and unstable flight.


Every _T_ _G_ seconds, a command for changing the heading, trajectory, and speed is


generated as follows:


_V_

∆ _χ ≈_ _[a]_ _V_ _[hor]_ _[T]_ _[G]_ [ =] _[ N]_ _[hor]_ _L_ _t_ sin _η_ _hor_ _T_ _G_ (3.25)


_V_

∆ _γ ≈_ _[a]_ _V_ _[ver]_ _[T]_ _[G]_ [ =] _[ N]_ _[ver]_ _L_ _t_ sin _η_ _ver_ _T_ _G_ (3.26)


∆ _V_ = _V_ _ref_ _−_ _V_ (3.27)


However, this guidance has a series of drawbacks:


  - The gains of this classical guidance law are static. Since flight speed significantly


influences turn radii, it would be desirable to include a means of dynamically

varying these gains (especially _N_ _hor_ ) to account for different flight conditions.


  - Similarly, it would be desirable for the following distance to change based on


the speed. It has been found that this distance is critical for the stability of


the guidance system because if the aircraft gets too close to the reference point,


excessive oscillations can occur, leading to system instability. This minimum


following distance should be greater as the aircraft flies faster.


  - With this guidance law, the aircraft exhibits unpredictable behavior when instant


180° turns are demanded, which may be necessary, for example, in emergencies


that require aborting the mission.

#### **3.4.2 Proportional guidance based on forces**


Proportional guidance based on forces, Figure 4, has a somewhat different scheme than


the previous one. Here, the limitations of the aircraft are taken into account, with the


aircraft’s radius emerging as a new geometric parameter when obtaining the result.


Page 40 of 126


Martín José Caro Sanz Master RPAS


Figure 3.8: Diagram of the proportional guidance based on forces [16]


The equations of flight mechanics are used, and the calculation shifts from accel

eration to force calculation to meet the conditions and limitations of the aircraft.


The equations for the 3 degrees of freedom model without slip, applying uniform


circular turn in the horizontal plane, small angle of attack, and roll angle equal to yaw


angle, are as follows:


_T_ = _D_ (3.28)



_V_ [2]

_g_ _R_



_W_



(3.29)
_R_ [=] _[ L]_ [ sin] _[ ϕ]_



Now:


It must satisfy:



_W_ = _L_ cos _ϕ_ (3.30)


_a_ _hor_ = _[V]_ [ 2] (3.31)

_R_



_V_ [2]

_g_ _R_



_W_



(3.32)
_R_ [=] _[ L]_ [ sin] _[ ϕ]_



And the equation for the load factor is:


1

_n_ = _[L]_ (3.33)

_W_ [=] cos _ϕ_


Page 41 of 126


Report _3. Theoretical Basis_


Dividing (3.32) by (3.33):



_W_ _V_ [2]

_g_ _R_



_W_



_R_ [=] _[ L]_ [ sin] _[ ϕ]_



_√_
_gR_ [=]



_n_ [2] _−_ 1 (3.34)



_g_ _R_ [=] _[ L]_ [ sin] _[ ϕ]_ = _[V]_ [ 2]

_W_ = _L_ cos _ϕ_ _gR_



Obtaining _n_ :



_n_ =



_V_ 2
~~��~~ _gR_



2
+ 1 (3.35)
~~�~~



_n_ =



2 _V_ 2 sin _η_ _hor_
~~��~~ _gL_ _t_



2
+ 1 (3.36)
~~�~~



_ϕ_ = _arccos_ [1] (3.37)

_n_


The necessary angle for the turn remains as:



1
_ϕ_ = _arccos_

2 _V_ [2] sin _η_ _hor_

_gL_ _t_

~~��~~


Load factor:


- Structural limit: _n_ _max_ = 1.3054 ( _ϕ_ = 40º)


- Aerodynamic limit: With _C_ _L_ _max_ :


**–** _nW_ = [1]

2 _[ρV]_ [ 2] _[SC]_ _[L]_


**–**
n < _[ρ][V]_ [ 2] _[SC]_ _[L][max]_

2 _W_


Now, with the previous equation:



2
+ 1
~~�~~



(3.38)



_n_ =



2 _V_ 2 sin _η_ _hor_
~~��~~ _gL_ _t_



2
+ 1 (3.39)
~~�~~



There is a limit for 90º and -90º. So, if cos _η_ _hor_ < 0, then _n_ = _n_ _max_ .


The steps to correctly apply the maximum load factor are:


Page 42 of 126


Martín José Caro Sanz Master RPAS


  - Step 1: Given _V_, _L_ _t_, and _η_ _hor_, calculate _n_ using the formula:



_n_ =



2 _V_ 2 sin _η_ _hor_
� ~~�~~ _gL_ _t_



2
+ 1 (3.40)
~~�~~




- Step 2: Verify that no structural or aerodynamic constraints are violated.


- Step 3: If cos _η_ _hor_ < 0, impose _n_ _max_ as the smaller of the two previous limits.


- Step 4: Calculate the necessary roll angle as _ϕ_ = sgn(sin _η_ _hor_ _arccos_ _n_ [1] [).]


- Step 5: Send _ϕ_ to control.


For _L_ _t_ as a design parameter, there are certain limits:



_V_ [2]
_R_ _min_ =



(3.41)
_n_ [2] _max_ _[−]_ [1]



_g_ ~~�~~



_V_ [2]
_L_ _min_ = 2 (3.42)
~~�~~ _gn_ [2] _max_ _[−]_ [1]



_L_ _max_ = ( _n_ = 1 _._ 1) (3.43)


These limits ensure that the aircraft does not approach the trajectory too slowly


or too quickly. If it were too slow, it would never establish itself within acceptable


limits. Conversely, if it were too fast, it would oscillate excessively around the reference


trajectory.


Page 43 of 126


# **Chapter 4** **Methodology**



Page 45 of 126


Martín José Caro Sanz Master RPAS


In this section, the complete development process of creating the simulator is in

tended to be explained. Each block (guidance, control, plant, and navigation) is


independent of the others, and only when combined do they form the complete simu

lator. To achieve the full development of each block, they need to be interconnected.


However, for the individual creation of each one, certain constant variables can be


provided as input to see how the system functions.


Therefore, following the development process carried out when creating the com

plete simulator, the creation of each block will be explained in the order proposed:


plant (or aircraft model), navigation, control, and guidance.

### **4.1 Model**


The first block to be developed is the aircraft model block, which contains the equa

tions governing its dynamics. The blocks constantly feedback to each other. The


natural way to begin is by developing the 6-degrees-of-freedom block, where, in broad


terms, the forces and moments acting on the aircraft are input, and the aircraft’s ve

locities and attitude are output.


The block of this model is depicted in Figure 4.1.


Page 47 of 126


Report _4. Methodology_


Figure 4.1: Plant Block

#### **4.1.1 6DOF model**


This model is based on body axes and receives forces and moments in all three axes,


which is why the model has 6 degrees of freedom. From it, as can be seen in Figure 4.2,


the following variables are obtained: velocity, position in Earth axes, Euler angles, the


rotation matrix from Earth axes to body axes, velocity in body axes, angular velocity in


each axis, angular acceleration in each axis, acceleration in body axes, and acceleration


in Earth axes.


Page 48 of 126


Martín José Caro Sanz Master RPAS


Figure 4.2: 6DoF block based in Euler Angles


Within this block are the equations for 6 degrees of freedom for a fixed-wing aircraft.


These are:


_X −_ _mg_ 0 sin _θ_ = _m_ ( ˙ _u −_ _rv_ + _qw_ ) _,_ (4.1)


_Y_ + _mg_ 0 cos _θ_ sin _ϕ_ = _m_ (˙ _v_ + _ru −_ _pw_ ) _,_ (4.2)


_Z_ + _mg_ 0 cos _θ_ cos _ϕ_ = _m_ ( ˙ _w −_ _qu_ + _pv_ ) _,_ (4.3)


_L_ = _I_ _x_ ˙ _p −_ _I_ _xz_ ˙ _r_ + ( _I_ _z_ _−_ _I_ _y_ ) _qr −_ _I_ _xz_ _pq,_ (4.4)


_M_ = _I_ _y_ ˙ _q_ + ( _I_ _x_ _−_ _I_ _z_ ) _pr −_ _I_ _xz_ ( _p_ [2] _−_ _r_ [2] ) _,_ (4.5)


_N_ = _I_ _z_ ˙ _r −_ _I_ _xz_ ˙ _p_ + ( _I_ _y_ _−_ _I_ _x_ ) _pq_ + _I_ _xz_ _qr._ (4.6)

#### **4.1.2 Aerodynamic model**


The next block is the aerodynamic and propulsion block, which is nothing more than


the forces that result from the interaction of the control surfaces with the air. This


block can be seen in 4.3


Page 49 of 126


Report _4. Methodology_


Figure 4.3: Aerodynamic and Propulsion Model Subsystem


To develop it, the forces in body axes resulting from the interaction of the aircraft’s


surfaces with the air are required. To do this, the equations of 6 degrees of freedom


are used and transformed into stability axes to obtain the coefficients more easily.


_C_ _X_ _S_ = _C_ _X_ _α_ ( _α_ ) + _C_ _X_ _δe_ ( _α, δ_ _e_ ) + _C_ _X_ _δf_ ( _α, δ_ _f_ ) _,_ (4.7)



_C_ _Z_ _S_ = _C_ _Z_ _α_ ( _α_ ) + _C_ _Z_ _α_ ˙ ( _α_ ) _[α]_ [˙] _[c]_ [¯]



2 _u_ _s_ + _C_ _Z_ _δe_ ( _δ_ _e_ ) + _C_ _Z_ _δf_ ( _δ_ _f_ ) _,_ (4.8)



2 _[α]_ _u_ _[c]_ [¯] _s_ + _C_ _Z_ _q_ ( _α_ )2 _[q]_ _u_ _[c]_ [¯]




_[p][b]_ + _C_ _Y_ _r_ ( _α_ ) _[rb]_

2 _u_ _s_ 2 _u_



_C_ _Y_ _S_ = _C_ _Y_ _β_ ( _α_ ) _β_ + _C_ _Y_ _p_ ( _α_ ) _[p][b]_



2 _u_ _s_ + _C_ _Y_ _δr_ ( _δ_ _r_ ) _,_ (4.9)



_C_ _l_ _S_ = _C_ _l_ _β_ ( _α_ ) _β_ + _C_ _l_ _p_ ( _α_ ) _[p][b]_




_[p][b]_ + _C_ _l_ _r_ ( _α_ ) _[rb]_

2 _u_ _s_ 2 _u_



2 _u_ _s_ + _C_ _l_ _δa_ ( _δ_ _a_ ) + _C_ _l_ _δr_ ( _δ_ _r_ ) _,_ (4.10)



_C_ _m_ _S_ = _C_ _m_ _α_ ( _α_ ) + _C_ _m_ _α_ ˙ ( _α_ ) _[α]_ [˙] _[c]_ [¯]



2 _u_ _s_ + _C_ _m_ _δe_ ( _δ_ _e_ ) + _C_ _m_ _δf_ ( _δ_ _f_ ) _,_ (4.11)



2 _[α]_ _u_ _[c]_ [¯] _s_ + _C_ _m_ _q_ ( _α_ )2 _[q]_ _u_ _[c]_ [¯]



_C_ _n_ _S_ = _C_ _n_ _β_ ( _α_ ) _β_ + _C_ _n_ _p_ ( _α_ ) _[p][b]_




_[p][b]_ + _C_ _n_ _r_ ( _α_ ) _[rb]_

2 _u_ _s_ 2 _u_



2 _u_ _s_ + _C_ _n_ _δa_ ( _α, δ_ _a_ ) + _C_ _n_ _δr_ ( _δ_ _r_ ) _,_ (4.12)



To calculate the coefficients, the geometric parameters of the aircraft must be input


into a calculation program such as DATCOM, Tornado, or XFLR5. Control surface

deflections should be taken into account. The coefficients were obtained from [16] and


Page 50 of 126


Martín José Caro Sanz Master RPAS


are shown in the Annex A. The Cefiro was created in XFLR5 to carry out aerodynamic


coefficient checks, shown in Figure 4.4.


Figure 4.4: The Céfiro built in XFLR5


Once the tables with all the coefficient values based on alpha and deflection values


are obtained, the equations are constructed in Simulink, as shown in Figure 4.5, Figure


4.6, and Figure 4.7.


Page 51 of 126


Report _4. Methodology_


Figure 4.5: Subsystem of the aerodynamic model


Page 52 of 126


Martín José Caro Sanz Master RPAS


Figure 4.6: Subsystem with the aerodynamic coefficients


Page 53 of 126


Report _4. Methodology_


Figure 4.7: Subsystem with the aerodynamic coefficient of CXs

#### **4.1.3 Propulsion model**


As for the propulsion model, it provides the force and moment on the X-axis of the


aircraft generated by the interaction of the propeller and the air. The is a relation


between the thrust and the revolutions of the propeller. Basically, the revolution of


the propeller at a specific altitude and a specific velocity generates a determined thrust


in the propeller. Therefore, the goal of this block is to obtain the force and moment


generated by the propeller based on the propeller’s rotational speed and the aircraft’s


velocity along its X-axis (body axes). This is done using propeller curves ( _C_ _T_ and

_C_ _P_ ), obtained through wind tunnel testing [16]. The propeller used is of fixed pitch,


so there is only one curve for thrust and one for power. These curves are as follows:


Page 54 of 126


Martín José Caro Sanz Master RPAS


Figure 4.8: Experimental curve of the propeller traction coefficient [16]


Figure 4.9: Experimental curve of the propeller power coefficient [16]


The procedure to obtain thrust and moment based on these curves is as follows:


Page 55 of 126


Report _4. Methodology_


  - First, the input parameters, the airspeed in the X-axis, and the propeller’s rev

olutions per second in rad/s are entered.


  - The advance ratio J is calculated, and along with the equations, _C_ _T_ and _C_ _P_ are


obtained.


  - The next step is to use the thrust and moment equations to calculate them:


_F_ _T_ = [4] (4.13)

_π_ [2] _[ρR]_ [4] [Ω] [2] _[C]_ _[T]_ [(] _[J]_ [)]


_M_ _T_ = [4] (4.14)

_π_ [3] _[ρR]_ [5] [Ω] [2] _[C]_ _[P]_ [(] _[J]_ [)]


  - Finally, a filter is applied to the thrust to ensure it does not exceed 100 N, does


not become negative, and does not change at a rate greater than 40 N/s.


Figure 4.10: Propulsion subsystem


Page 56 of 126


Martín José Caro Sanz Master RPAS


Figure 4.11: Subsystem for the calculation of _F_ _T_

#### **4.1.4 Earth model**


For the Earth model, the input is the aircraft’s position on the Earth, which comes


from the output of the 6-DOF block, and the output is the altitude in _h_ _ASL_ (Above Sea


Level), as shown in Figure 4.12. The value of _h_ _AGL_ (Above Ground Level) is the same


as _h_ _ASL_ but with a negative sign since there is no topography information provided.


Figure 4.12: Subsystem for the Earth model


Page 57 of 126


Report _4. Methodology_


Figure 4.13: First subsystem for the Earth model


Figure 4.14: Gravity model subsystem

#### **4.1.5 Atmosphere model**


For the atmosphere model, the ISA (International Standard Atmosphere) model is

used, which takes the outgoing altitude _h_ _ASL_ from the Earth model as input. The first


block converts the wind to its components in body axes. The ISA block provides the


density, which will be used for guidance, aerodynamics, and propulsion, as shown in


Figure 4.15.


Page 58 of 126


Martín José Caro Sanz Master RPAS


Figure 4.15: Atmosphere model subsystem


Page 59 of 126


Report _4. Methodology_

### **4.2 Navigation**


The navigation block is responsible for measuring the necessary variables for the air

craft to "know" its state. To implement it in the model, Gaussian noise should only be


added to the output variables of the 6DoF block, specifically for GPS, ground speed,


altitude, and aerodynamic speed.


Figure 4.16: Navigation Block


Page 60 of 126


Martín José Caro Sanz Master RPAS


Figure 4.17: Navigation subsystem (ground velocity)


The sampling time for each block is equal to that of Simulink, which is 0.01 s. The


variance and saturation limits for each variable are as follows:


  - Position: Variance = 1, Saturation = _±_ 10


  - Ground speed: Variance = 0.1 _[◦]_, Saturation = _±_ 2 _[◦]_


  - Altitude: Variance = 0.01, Saturation = _±_ 1


  - Aerodynamic speed: Variance = 0.1, Saturation = _±_ 1


Page 61 of 126


Report _4. Methodology_

### **4.3 Controller**

#### **4.3.1 PID**


The controller is responsible for ensuring that the controlled variables reach the refer

ence values provided by the guidance system through the deflection of control surfaces


and thrust. It does this with the help of PID controllers, most of which use a propor

tional and integral component. The controller’s outputs are limited to the range of -1


to 1.


The following variables are inputs to the controller: _V_ _ref_, _V_ _pitot_, _γ_ _ref_, _γ_, _ϕ_ _ref_, _ϕ_, _β_,


_α_, _β_ _ref_ . The controller produces outputs: _δ_ _t_, _δ_ _e_, _δ_ _a_, _δ_ _r_, _δ_ _f_ . The controller is divided

into longitudinal control, as shown in Figure 4.18, where speed and flight path angle


are coupled, and lateral-directional control, where sideslip angle and roll angle are not


coupled, as shown in Figure 4.19.


Figure 4.18: PID longitudinal controller


Page 62 of 126


Martín José Caro Sanz Master RPAS


Figure 4.19: PID lateral-directional controller


To control the speed, gamma, phi, and beta, several PID controllers have been


used. Specifically, the PID values that have allowed for stable and controlled flight are


as follows:


  - _k_ _v_ _P_ = 10, _k_ _v_ _I_ = 10, _k_ _v_ _D_ = 0


  - _k_ _γ_ _P_ = 10, _k_ _γ_ _I_ = 1 _._ 5, _k_ _γ_ _D_ = 1


  - _k_ _αP_ = 1, _k_ _αI_ = 0 _._ 1, _k_ _αD_ = 0


  - _k_ _ϕ_ _P_ = 3, _k_ _ϕ_ _I_ = 0, _k_ _ϕ_ _D_ = 5


  - _k_ _β_ _P_ = 0, _k_ _β_ _I_ = 0, _k_ _β_ _D_ = 0


  - _k_ _windup_ 1 _P_ = 0 _._ 1, _k_ _windup_ 1 _I_ = 1, _k_ _windup_ 1 _D_ = 0


  - _k_ _windup_ 2 _P_ = 1, _k_ _windup_ 2 _I_ = 0 _._ 1, _k_ _windup_ 2 _D_ = 0


At the end of this block, it is necessary to include the physical limitations of the


control surfaces and the propulsion system. Specifically, the control surfaces cannot


vary beyond 30 degrees, and they cannot change faster than 60 degrees/s. In the


propulsion system, the propulsion force must not be negative, exceed 100 N, or change


at a rate greater than 40 N/s. The propeller’s RPM should be between 500 RPM and


5000 RPM, and its rate of change should not exceed 500 RPM/s. Control of the rate


of change is achieved by storing the variable’s value from the previous step and adding


the limited variation.


Page 63 of 126


Report _4. Methodology_

### **4.4 Guidance**


The guidance system is responsible for providing the reference variables that the air

craft should follow. It determines the reference point on the trajectory, taking into


account the heading of the trajectory and the heading of the aircraft, as well as the pa

rameter that defines the distance above the trajectory and the aircraft. The guidance


block takes as inputs the waypoints, the number of waypoints, the mass, the aircraft’s


position, ground speed, aerodynamic speed, density, and reference speed. It outputs


the reference speed, reference flight path angle, and reference roll angle.


The intention is to provide a certain number of waypoints, and the guidance block


generates the reference values for gamma and phi at each moment so that, with the


control system, the aircraft can be directed towards the desired trajectory point. The


development begins with a proportional guidance system and is later improved to a


proportional guidance system based on forces.


At this point, both guidance methods are developed.

#### **4.4.1 Proportional guidance**


Proportional guidance does not take into account the limitations of the aircraft, so it


forces the aircraft to reach its reference values as quickly as possible.


In proportional guidance, the distance to the virtual target, _L_ _t_, remains fixed, as


do the constants _N_ _hor_ and _N_ _ver_ . The procedure within the block is as follows:


  - Calculate the reference point on the trajectory using _L_ _t_ . Calculate _X_ _ref_ using a


code that intersects the circle with center at the aircraft’s position and radius _L_ _t_

with the trajectory line at that moment. Once this point is calculated, perform


another line intersection to determine the altitude of this reference point.


  - The next step is to calculate _γ_ _ref_ and limit it:


∆ _h_
_γ_ _ref_ = arctan (4.15)
_V · dt_
_γ_


Page 64 of 126


Martín José Caro Sanz Master RPAS


  - Finally, the last step is to calculate _ϕ_ _ref_ :


_[η]_ _[hor]_ _[ ·][ V]_ _[g]_
_ϕ_ _ref_ = arctan _[P]_ _[g][ain]_ _[ ·]_ (4.16)

_g ·_ cos ( _χ −_ _ψ_ )


The proportional guidance presents some disadvantages:


  - It dynamics is defined by two gains: _N_ _hor_ and _N_ _ver_ . They govern the movement


of the aircraft, similar to the kp gain of a PID. If they are very large they make


the guidance very unstable, if they are small it will be excessively smooth. So


they are removed in the proportional guidance based on forces, introducing a


variable _L_ _t_ parameter. This means that the distance from the aircraft to the


point on the trajectory varies with speed. This prevents the adaptation from


being too smooth or too abrupt.


  - Abrupt maneuvers, previously managed with unpredictable guidance behavior,


are now improved with the proportional guidance based on forces.

#### **4.4.2 Proportional guidance based on forces**


The proportional guidance takes into account the limitations of the aircraft. This


is why it may seem that in some situations it yields worse results than proportional


guidance, but the reality is that this guidance does not respect the physical limita

tions, performing operations that can compromise the integrity of the aircraft and


flight safety.


In the proportional guidance based on forces, the turn radius is introduced, which


is related to the load factor. This changes the geometry of the problem, as shown in


Figure 4.20.


Page 65 of 126


Report _4. Methodology_


Figure 4.20: Diagram of the proportional guidance based on forces [16]


Once this is understood, the steps within the block in Figure 4.21 are described.


Figure 4.21: Block of the guidance based on forces


Within the guidance block, the algorithm to follow is as follows:


Page 66 of 126


Martín José Caro Sanz Master RPAS


  - First, calculate the distance to the reference point to be followed along the tra

jectory, _L_ _t_ as:

_L_ _t_ = _[L]_ _[t]_ _[max]_ [+] _[ L]_ _[t]_ _[min]_ (4.17)

3


Calculating _L_ _t_ maximum and y _L_ _t_ minimum with the equation:



2 _· V_ [2]
_L_ _t_ _max/min_ =



(4.18)
_n_ [2]
_max/min_ _[−]_ [1]



_g ·_
~~�~~




  - Once _L_ _t_ is calculated, proceed to calculate _X_ _ref_, which is the point in _x_, _y_ and


_z_ that the aircraft must follow along the trajectory. There are two parts to this:


first, the horizontal part where _x_ and _y_ are calculated, and a vertical part where


_z_ is calculated.


For the horizontal part, apply the physics of the problem. By knowing the


heading of the aircraft, the heading of the trajectory, and _L_ _t_, you can determine


_η_ _hor_, which is the heading error angle that the aircraft must correct. You should


use code that provides the coordinates of the intersection between a circle with


a radius of _L_ _t_ and its center at the current position of the aircraft, with the


trajectory of the aircraft to calculate the virtual point, and thus obtain _η_ _hor_ .


Next, for the vertical part, calculate the altitude of the virtual target.


Set the limits for _ϕ_ and _γ_, calculate the load factor, both for stall entry and


for maximum structural load (40 degrees in _ϕ_ ), and obtain the most limiting n


between these two values, also limiting the lower limit to n = 1.


Finally, calculate _ϕ_ _ref_ and _γ_ _ref_ as:


∆ _h_
_γ_ _ref_ = arctan (4.19)
_V · dt_
_γ_

_ϕ_ _ref_ = _−sign_ (sin _η_ _hor_ ) _·_ arccos( [1] (4.20)

_n_ [)]


In the last equation, the sign function simply determines the direction of the turn,


depending on whether the turn should be to the right or left. This is determined by


the sign of _η_ _hor_ .


Page 67 of 126


# **Chapter 5** **Results**



Page 69 of 126


Martín José Caro Sanz Master RPAS


In this section, a series of simulations will be conducted to test the system. Ad

ditionally, the effectiveness of the proportional guidance block will be compared with


the force-based proportional guidance. The simulations will start by defining a set of


waypoints so that the aircraft has to follow the trajectory connecting each of them


as closely as possible. Then, the simulator’s capabilities will be pushed to the limit


by making sharp turns in various situations to observe how the aircraft adapts. It’s


worth noting that in the mission, the green waypoint is the initial one, and the yellow


one is the final destination. In every simulation, the time step is set to 0.01 s.


The initial conditions are always the same:


  - Initial position in earth axes (m): [X,Y,Z] = [0,20,-1000]


  - Initial velocity in body axes (m/s): [V _X_,V _Y_,V _Z_ ] = [19, 11, 0]


  - Initial Euler orientation (rad): [ _ϕ_, _θ_, _ψ_ ] = [0, 0, 0]


  - Initial body rotation rates (rad/s): [ _ϕ_ [˙], _θ_ [˙], _ψ_ [˙] ] = [0,0,0]


  - Initial mass (kg): 23


  - Initial Inertia (kg _·_ m [2] ): _I_ _xx_ = 2 _._ 496, _I_ _yy_ = 4 _._ 451, _I_ _zz_ = 6 _._ 509, _I_ _xz_ = _−_ 0 _._ 373,


_I_ _xy_ = 0, _I_ _yz_ = 0


This section has the following main objectives:


  - Compare proportional guidance with waypoint lines.


  - Compare force-based proportional guidance with waypoint lines.


  - Compare both types of guidance without waypoint lines.


  - Perform sharp turns (including climbs and descents).

### **5.1 Mission**


In this section, the aim is to present the results obtained when conducting a complete


mission with the aircraft. First, the mission will be performed without wind, and then


Page 71 of 126


Report _5. Results_


it will be compared to the same mission but with moderate wind. In all the simula

tions, the reference velocity is 25 m/s.


The waypoints to be followed are shown in the Table 5.1:

|Waypoint|X Y Z|
|---|---|
|0<br>1<br>2<br>3<br>4<br>5<br>6<br>7<br>8<br>9<br>10|0<br>0<br>1000<br>3000<br>0<br>1020<br>3000<br>1500<br>1020<br>3000<br>2000<br>1040<br>1800<br>2000<br>1020<br>1800<br>1200<br>1020<br>1200<br>1200<br>1040<br>1200<br>2200<br>1040<br>-1200<br>2200<br>1040<br>-1200<br>500<br>950<br>0<br>-500<br>1000|



Tabla 5.1: Waypoints for the mission (in meters).


Once the simulation is completed, the results are obtained. First, in Figure 5.1, a


2D graph in the XY plane shows how the aircraft with proportional guidance adapts


to the trajectory defined by the waypoints.


Page 72 of 126


Martín José Caro Sanz Master RPAS


Figure 5.1: Full mission in 2D dimension with the proportional guidance. In green,
the initial point of the aircraft. In yellow, the final waypoint.


As it can be seen in Figure 5.2, this time in 3D, the aircraft also adapts to the


three-dimensional space. The aircraft does not pass just above the waypoints. But


that is normal, since the aircraft flies at a considerable speed.


Page 73 of 126


Report _5. Results_


Figure 5.2: Full mission in 3D dimension with the proportional guidance. In green,
the initial point of the aircraft. In yellow, the final waypoint.


It can be seen how in the uphill and downhill turns the aircraft is not able to


adapt as well to the trajectory. This is because at these points a large change in the


necessary forces and moments is required, which translate into abrupt changes in the


control surfaces, which are physically limited, both in rate of change and in physical


limits. It can also be observed, especially in the 3D graph, how sensor noise affects


the trajectory. The time it took to complete the mission is 630.8 s.


The next step is to carry out the same simulations but with force-based propor

tional guidance, where notable changes will be seen.


In Figure 5.3 it can be seen how great changes are obtained compared to the first


case. First of all, it must known that this guidance model does take into account the


Page 74 of 126


Martín José Caro Sanz Master RPAS


physical limitations of the aircraft with the load factor, so it is limited by the stall


load factor. So in some cases proportional guidance may seem to offer better results,


but ignoring the limitations of the aircraft.


Figure 5.3: Full mission in 2D dimension with the proportional guidance based in
forces. In green, the initial point of the aircraft. In yellow, the final waypoint.


In Figure 5.4 the same trajectory is observed in 3D, this time with slightly less


noise than the proportional guidance as the guidance and control are better adapted.


This is because the guidance is more detailed and better results are obtained. The


mission time this time takes 553.3 s, lower than the proportional guidance.


Page 75 of 126


Report _5. Results_


Figure 5.4: Full mission in 3D dimension with the proportional guidance based in
forces. In green, the initial point of the aircraft. In yellow, the final waypoint.


Finally, in Figures 5.5 and 5.6 it can see the differences between these two types


of guidance. It can be observed how the proportional guidance based on forces (blue)


has a cleaner performance and with fewer vibrations, while the proportional (orange)


seems not to adapt correctly to the trajectory in general, although the turns make


them closer to the ideal trajectory.


Page 76 of 126


Martín José Caro Sanz Master RPAS


Figure 5.5: Full mission comparison in 2D dimension with the proportional guidance
(orange) and proportional guidance based in forces (blue).


Page 77 of 126


Report _5. Results_


Figure 5.6: Full mission comparison in 3D dimension with the proportional guidance
(orange) and proportional guidance based in forces (blue).


The simulator is prepared to add wind. So a wind of 5 m/s coming from the north


is added. The addition of wind gives the model the opportunity to show its robustness


in the face of various conditions, specifically wind is a common variable in the flight


of an aircraft, so it is convenient to do tests with it.


In Figure 5.7 and Figure 5.8 it can be seen how the wind affects the trajectory. It


is easy to see that the blue one (proportional guidance based on forces) make it better


than the orange one.


Page 78 of 126


Martín José Caro Sanz Master RPAS


Figure 5.7: Full mission (with wind) comparison in 2D dimension with the proportional
guidance (orange) and proportional guidance based in forces (blue).


Page 79 of 126


Report _5. Results_


Figure 5.8: Full mission (with wind) comparison in 3D dimension with the proportional
guidance (orange) and proportional guidance based in forces (blue).


It can be seen that in the case of wind, the proportional guidance (orange) seems to


have better results in the horizontal plane, compared to force-based guidance (blue),


but fails in the vertical plane, especially at the beginning of the mission. But the


force-based one is capable of reaching a truer and smoother compromise between the


two dimensions throughout the mission.

### **5.2 Extreme situations**


This section aims to test the model. Specifically, different short missions have been


proposed in which the aircraft makes 180 _[◦]_ turns at different heights. To do this, the


results of the two guidance are directly compared, with the proportional guidance al

ways being orange, and the proportional guidance based on forces being blue. North


Page 80 of 126


Martín José Caro Sanz Master RPAS


wind at 5 m/s is also introduced later to make the comparison.


In Figure 5.9, the turn of 180 _[◦]_ at constant height is simulated. It can be seen in the


horizontal plane how both make a fairly decent approximation of the turn. Although


proportional guidance (orange) seems to make it faster, the reality is that it does not


respect the physical limitations of the aircraft. Both maintain practically constant


height during the turn.


Figure 5.9: Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guidance
(orange) and the proportional guidance based in forces with no change in altitude (2D)


An uphill turn is now introduced (from 1000 m to 1100 m). In Figure 5.10 it can

be seen the result in the horizontal plane, where it does not differ much from the turn


without change in height.


Page 81 of 126


Report _5. Results_


Figure 5.10: Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guidance (orange) and the proportional guidance based in forces with and uphill of 100 m
(2D)


Figure 5.11 shows this mission in 3D, where it can be seen how the force-based one


makes a cleaner climb by not overshooting the trajectory in the horizontal plane.


Page 82 of 126


Martín José Caro Sanz Master RPAS


Figure 5.11: Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guidance
(orange) and the proportional guidance based in forces with an uphill of 100 m (3D)


The same thing happens with the downhill turn, Figure 5.12 and Figure 5.13.


Where there are some priceless differences respect to the previous simulation with no


change in altitude.


Page 83 of 126


Report _5. Results_


Figure 5.12: Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guidance
(orange) and the proportional guidance based in forces with a downhill of 100 m (2D)


Page 84 of 126


Martín José Caro Sanz Master RPAS


Figure 5.13: Mission comparison of a sharp turn of 180 _[◦]_ with the proportional guidance (orange) and the proportional guidance based in forces with a downhill of 100 m
(3D)


The next point is to check what happens when wind is introduced in these sharp


turns. As mentioned, the wind comes from the North with a speed of 5 m/s.


Figure 5.14 shows the turn without change in height with wind. This time, it can be


seen how in both cases, the wind generates a bigger trajectory in both cases, resulting


in a better solution in horizontal plane for the proportional guidance (orange).


Page 85 of 126


Report _5. Results_


Figure 5.14: Mission comparison of a sharp turn of 180 _[◦]_ with wind with the proportional guidance (orange) and the proportional guidance based in forces with no change
in altitude (2D)


Figure 5.15 and Figure 5.16 show the uphill turn with wind. It seems to be the


same simulation as the previous one in the horizontal plane, but the truth is that in


the vertical plane there are some big differences.


Page 86 of 126


Martín José Caro Sanz Master RPAS


Figure 5.15: Mission comparison of a sharp turn of 180 _[◦]_ with wind with the proportional guidance (orange) and the proportional guidance based in forces with an uphill
of 100 m (2D)


Page 87 of 126


Report _5. Results_


Figure 5.16: Mission comparison of a sharp turn of 180 _[◦]_ with wind with the proportional guidance (orange) and the proportional guidance based in forces with an uphill
of 100 m (3D)


In Figure 5.17 and Figure 5.18 the downhill turn with wind is observed. Again,


very similar results in the horizontal plane, while in the vertical plane, the proportional


guidance based on forces makes it smoother.


Page 88 of 126


Martín José Caro Sanz Master RPAS


Figure 5.17: Mission comparison of a sharp turn of 180 _[◦]_ with wind with the proportional guidance (orange) and the proportional guidance based in forces with a downhill
of 100 m (2D)


Page 89 of 126


Report _5. Results_


Figure 5.18: Mission comparison of a sharp turn of 180 _[◦]_ with wind with the proportional guidance (orange) and the proportional guidance based in forces with a downhill
of 100 m (3D)


In all the figures it is observed how the aircraft takes longer to adapt to the trajec

tory. Although horizontally it seems that the proportional guidance does a better job,


the reality is that it has a much worse performance in the vertical plane, leaving again


the proportional guidance based on forces as the approach with the best performance


overall.


Page 90 of 126


# **Chapter 6** **Conclusions and future work**

Page 91 of 126


Martín José Caro Sanz Master RPAS

### **6.1 Conclusions**


In this section, the objective is to draw some conclusions regarding the developments


presented in this document, with a special focus on the obtained results.


Firstly, a set of assumptions were considered during the simulator’s development


to achieve a balance between simplicity and accuracy. This approach ensured that the


essential aspects of flight mechanics were taken into account, simplifying the model as


much as possible to achieve satisfactory results without leaving significant gaps.


Among the hypotheses and simplifications made, the following ones should be


commented:


  - **Constant mass:** This assumption is valid due to the short flight duration, which


does not exceed 15 minutes. Therefore, it would be suitable for an electric-type


aircraft or an aircraft with a nearly constant mass similar to the Céfiro.


  - **Flat Earth:** The assumption of a flat Earth is also valid because of the short


flight time and the aircraft’s proximity to the starting point. Thus, it is reason

able to neglect Earth’s curvature.


  - **ISA model:** The use of the ISA (International Standard Atmosphere) model is

appropriate, as it represents typical atmospheric conditions for normal flight.


  - **Sea level terrain model:** Assuming a terrain model at sea level is valid since


flying at such low altitudes does not significantly affect air density.


  **Propulsive model limitations:** Certain limitations are applied to the propul

sive model to prevent unrealistic values, as mathematical models can sometimes


generate values outside the expected range.


  **Navigation systems and noise:** The systems implemented in the model are


commonly used in UAVs as well as the introduction of noise into the system,


mimicking real-world conditions.


  - _N_ _hor_ **and** _N_ _ver_ **values:** The values chosen for the proportional guidance were


Page 93 of 126


Report _6. Conclusions and future work_


suitable and they provided similar results to the force-based proportional guid

ance, which does not require these constants.


  - **Wind:** it is a factor affecting all types of flights and it should be simulated and


added to the model, as it has already been done. Future improvements may


include gusts or variable wind.


The objectives set in the introduction chapter have been achieved, as demonstrated


throughout this thesis. Some comments about these results are commented below:


  - **Create a flight simulation tool using the Céfiro** : The simulator has been


successfully developed for this aircraft. The main challenge was to obtain the


aerodynamic and stability coefficients, which is a complex and study-worthy


task.


  **Implement proportional guidance:** Proportional guidance is relatively sim

ple to implement but has limitations, such as not considering the aircraft’s phys

ical constraints. Nevertheless, it is a functional guidance method suitable for


various types of aircraft and missions.


  **Implement load factor limitation:** evolving the proportional guidance to


the force-based proportional guidance that considers the aircraft’s physical lim

itations broadens the simulator’s applicability by accommodating the aircraft’s


physical constraints.


  **Create a navigation module:** The navigation module is crucial for aircraft


flight, as it provides essential information. Simulating the navigation systems


with added noise in the model makes it more realistic in this context.


  **Develop a PID controller:** PID controllers are simple and widely used in


engineering. However, they typically work well for specific operating modes or


conditions and can be challenging to tune. Adjusting the PID variables to adapt


to the defined flight condition proved to be difficult in this project.


  - **Test the simulator:** During mission simulations, some imprecisions were ob

served, which could be attributed to the PID and guidance actions. Further


improvements, such as adaptive control and predictive guidance, can enhance


the simulator’s performance.


Page 94 of 126


Martín José Caro Sanz Master RPAS


  **Simulate complex missions:** The aircraft successfully adapted to challenging


flight conditions, pushing the simulator’s limits with sharp turns, climbs, and


descents in windy conditions. The results were satisfactory, highlighting the


simulator’s robustness.


  **Visual comparison and flight times:** Results indicated that the proportional


guidance appeared to provide more accurate trajectories in certain situations


compared to force-based proportional guidance. However, it’s essential to note


that the first guidance method doesn’t consider the aircraft’s structural limits


and may compromise its integrity and mission objectives. Moreover, the en

hanced guidance method resulted in considerably shorter flight times. Further


improvements can be made, such as predictive guidance, to increase precision


and consider the time to reach each waypoint.

### **6.2 Future work**


The task of developing a simulator is a complex task and one in which there are in

finite possibilities regarding the accuracy of the model. Even so, the models can be


improved to a certain extent so that the time spent on it is sufficient and not exceeded.


In this project, a series of considerations have been considered in each block, which


may affect the accuracy and robustness of the system.


Specifically, three of the most improvable blocks are guidance, control, and nav

igation. The guidance is responsible for giving the references to the control, so the


better it is, the better the results will be. The control is responsible for receiving the


guidance references, so the closer it is to reality, the better results will be obtained.


Navigation is responsible for measuring the measurable variables, with a certain error,


so the greater the error it is able to eradicate, the better the model will be. The


improvement of these two blocks is then proposed with predictive guidance, replacing


the proportional one, an adaptive control, replacing the PID controller, and a Kalman


filter for the navigation block.


Page 95 of 126


Report _6. Conclusions and future work_


Predictive guidance is a control strategy used in aircraft navigation and other mo

bile systems to anticipate and plan future actions based on available information and


possible scenarios. Unlike reactive control, which responds to current conditions, pre

dictive guidance considers how current actions will affect the future state of the system


and makes decisions accordingly.


Some key concepts related to predictive guidance:


  - Prediction Model: Predictive guidance is based on a mathematical model that


describes how the system will evolve in the future based on the actions taken.


This model takes into account system dynamics and operational constraints.


  - Prediction Horizon: The predictive guidance system defines a prediction horizon


that represents a period of time into the future. During this horizon, multiple


possible scenarios are simulated based on planned actions and uncertainties in


the environment.


  - Cost Function: A cost function is used to evaluate how desirable each future


scenario is. The cost function may include objectives such as minimizing arrival


time, maximizing fuel efficiency, or obstacle avoidance.


  - Optimization: Predictive guidance uses optimization techniques to find the se

quence of actions that minimizes or maximizes the cost function within the


prediction horizon. These planned actions are executed sequentially as time


progresses.


  - Continuous Update: As the system moves over time, predictive guidance is con

tinually updated. As new measurements are obtained and uncertainty is reduced,


future actions are recalculated to optimize system performance.


  - Time synchronization: This type of guidance, in addition to adapting the aircraft


in a very precise way, is capable of adapting the speed so that it passes over the


objectives at the exact moment.


Adaptive control is a control technique used in aeronautics and a variety of appli

cations to maintain the performance and stability of dynamic systems, such as aircraft


Page 96 of 126


Martín José Caro Sanz Master RPAS


and space vehicles, in the presence of disturbances or changes in system characteristics.


The primary goal of adaptive control is to automatically adjust controller parameters


in real time to maintain optimal performance as operating conditions change. This


contains certain concepts to mention:


  - Plant Model: Adaptive control generally begins with a mathematical model of


the plant or system to be controlled. This model describes how the system


responds to control inputs and external disturbances.


  - Parameter Identification: Adaptive control involves the real-time identification


of the plant model parameters. Adaptive algorithms estimate these parameters


using sensor data and system response measurements.


  - Adaptive Controller: The adaptive controller continuously adjusts its gains or


control parameters based on parameter estimates from the plant model. This


allows the controller to adapt to variations in system characteristics.


  - Adaptive Feedback: The adaptive controller uses real-time feedback to adjust


control actions and maintain the system in a desired state, even when unmodeled


disturbances or changes occur in the system.


  - Robustness and Safety: Adaptive control is often used to make systems more


robust and secure, as they can automatically adjust to deal with unforeseen


conditions or variations in the system.


In aeronautics, adaptive control is used to improve the stability and performance


of aircraft, especially in critical flight situations or in the presence of atmospheric dis

turbances. It can improve an aircraft’s ability to maintain its flight path, maintain


desired altitude, and respond to changes in wind conditions.


The Kalman filter is an estimation and prediction technique that is widely used in


aeronautics and navigation to improve the accuracy of estimating the position, speed,


orientation and other states of an aircraft or space vehicle. It is based on statistical and


mathematical principles to combine real measurements with dynamic system models


to obtain more precise estimates.


Page 97 of 126


Report _6. Conclusions and future work_


The most interesting points within the Kalman filter are:


  - Inertial Navigation: The Kalman filter is used to fuse data from inertial sensors,


such as accelerometers and gyroscopes, with information from GPS and other


sensors to accurately estimate the position, speed and orientation of a moving


aircraft. This is especially important in aircraft and drone navigation, where


high precision is required.


  - Flight Control: The Kalman filter is used in advanced flight control systems to


estimate aircraft states and provide accurate feedback to adjust aircraft control


and maintain it in safe and desired flight conditions.


To make a significant improvement to the simulator, the implementation of these


three additional techniques within the model is proposed.


Page 98 of 126


# **Document II** **Bibliography**

Page 99 of 126


# **Bibliography**


[1] Damián Rivas Rivas. _El UAV “Céfiro” de la ETSI de Sevilla:_ _Proyecto,_


_Construcción y Primeros Vuelos_ . `[http://aero.us.es/sesteban/pdf/Charlas/](http://aero.us.es/sesteban/pdf/Charlas/Foro_Aeronautico/Cefiro%20Final%20Foro%20Aeronautico%20(Spanish).pdf)`

```
  Foro_Aeronautico/Cefiro%20Final%20Foro%20Aeronautico%20(Spanish)

```

`[.pdf](http://aero.us.es/sesteban/pdf/Charlas/Foro_Aeronautico/Cefiro%20Final%20Foro%20Aeronautico%20(Spanish).pdf)` . _Departamento de Ingeniería Aeroespacial y Mecánica de Fluidos_ .


[2] Juan Luis Omeñana. _Los vehículos aéreos no tripulados (UAV) tendrán un valor_


_de 72320 millones para 2028_ . _Página web_ . `[https://valenciacars.blogspot.](https://valenciacars.blogspot.com/2023/01/vehiculos-aereos-no-tripulados-uav.2028-mercado.html)`


`[com/2023/01/vehiculos-aereos-no-tripulados-uav.2028-mercado.html](https://valenciacars.blogspot.com/2023/01/vehiculos-aereos-no-tripulados-uav.2028-mercado.html)` .


Consultado por última vez el día 10/10/2023.


[3] John F. Guilmartin. _Unmanned aerial vehicle_ . `[https://www.britannica.](https://www.britannica.com/technology/unmanned-aerial-vehicle)`


`[com/technology/unmanned-aerial-vehicle](https://www.britannica.com/technology/unmanned-aerial-vehicle)` . _Página web_ . Consultado por úl

tima vez el día 10/10/2023.


[4] Sandglass Patrol. _Quadcopter steampunk de 1907_ . `[https://blog.](https://blog.sandglasspatrol.com/quadcopter-steampunk-de-1907/)`


`[sandglasspatrol.com/quadcopter-steampunk-de-1907/](https://blog.sandglasspatrol.com/quadcopter-steampunk-de-1907/)` . _Página web_ . Con

sultado por última vez el día 10/10/2023.


[5] Bryan Swopes. _4 May 1924_ `[https://www.thisdayinaviation.com/4-1924/](https://www.thisdayinaviation.com/4-1924/)` .


_Página web_ . Consultado por última vez el día 10/10/2023.


[6] Jakob Oréjov. _Así volaba el ‘Pulpo volador’ del diseñador ruso ru-_


_mano estadounidense Georgui Bothezat_ `[https://es.rbth.com/technologias/](https://es.rbth.com/technologias/86326-asi-volaba-pulpo-volador-disenador-georgui-bothezat)`


`[86326-asi-volaba-pulpo-volador-disenador-georgui-bothezat](https://es.rbth.com/technologias/86326-asi-volaba-pulpo-volador-disenador-georgui-bothezat)` . _Página_


_web_ .


Page 101 of 126


Bibliography _Bibliography_


[7] C.Gablehouse. _Convertawings Model A_ . `[http://www.aviastar.org/](http://www.aviastar.org/helicopters_eng/convertawings.php)`


`[helicopters_eng/convertawings.php](http://www.aviastar.org/helicopters_eng/convertawings.php)` . _Página web_ . Consultado por última vez


el día 10/10/2023.


[8] S.Harding. _Curtiss-Wright VZ-7_ . _Página web_ . `[http://www.aviastar.org/](http://www.aviastar.org/helicopters_eng/curtiss_vz-7.php)`


`[helicopters_eng/curtiss_vz-7.php](http://www.aviastar.org/helicopters_eng/curtiss_vz-7.php)` .


[9] Chloe Guitiérrez. _Cómo_ _los_ _drones_ _han_ _superado_ _a_ _‘Regreso_


_al_ _Futuro’_ . _Página_ _web_ . `[https://elmercantil.com/2020/10/24/](https://elmercantil.com/2020/10/24/como-los-drones-han-superado-a-regreso-al-futuro/)`


`[como-los-drones-han-superado-a-regreso-al-futuro/](https://elmercantil.com/2020/10/24/como-los-drones-han-superado-a-regreso-al-futuro/)` . Consultado por


última vez el día 10/10/2023.


[10] D. Boyle and G. Chamitoff. _Autonomous maneuver tracking for self-piloted_


_vehicles_ . Journal of Guidance, Control, and Dynamics, Vol. 22, No. 1, pp. 58–67,


1999.


[11] I. K. Peddle. _Acceleration Based Manoeuvre Flight Control System for Un-_


_manned Aerial Vehicles_ . PhD thesis, Stellenbosch University, December 2008


[12] I. Kaminer, A. Pascoal, E. Hallberg, and C. Silvestre. _Trajectory_


_tracking for autonomous vehicles: An integrated approach to guidance and control_ .


Journal of Guidance, Control, and Dynamics, Vol. 21, No. 1, pp. 29–38, 1998.


[13] R. Beard, D. Kingston, M. Quigley, D. Snyder, R. Christiansen, W.


Johnson, T. McLain, and M. Goodrich.. _Autonomous vehicle technologies_


_for small fixed-wing UAVs_ . Journal of Aerospace Computing, Information and


Communication, pp. 92–108, 2005.


[14] _Página web_ . `[https://www.tornadoweb.org/en/stable/](https://www.tornadoweb.org/en/stable/)` . Consultado por última


vez el día 10/10/2023.


[15] Thomas R Yechout, Steven L. Morris, David E. Bossert, Wayne F.


Hallgreen. _Introduction to Aircraft Flight Mechanics: Performance, Static Sta-_


_bility, Dynamic Stability, and Classical Feedback Control_ . Book.


[16] Francisco Gavilán. _Sistemas de Control y Guiado para Vehículos Aéreos No_


_Tripulados: Diseño de Algoritmos y Sistemas Embarcados_ . _Tesis doctoral_ . 2012.


Page 102 of 126


# **Document III** **Blueprints**

Page 103 of 126


# **Document IV** **Annexes**

Page 107 of 126


# **Annex A** **Aerodynamic data**

Page 109 of 126


Martín José Caro Sanz Master RPAS


This annex shows the aerodynamic coefficients of the Céfiro. These data have been


obtained with the DATCOM program [16].


_α_ -4 2 6 10 15


_C_ _X_ _α_ -0.021 -0.021 -0.04 -0.08 -0.140


_C_ _Z_ _α_ -0.200 -0.250 -0.600 -1.200 -1.500


_C_ _Z_ _α_ ˙ -1.150 -1.260 -1.260 -1.100 -0.800


_C_ _Z_ _q_ -4.490 -4.490 -4.490 -4.490 -4.490


_C_ _m_ _α_ 0.020 -0.025 -0.080 -0.160 -0.250


_C_ _m_ _α_ ˙ -3.700 -4.200 -4.210 -3.700 -2.700


_C_ _m_ _q_ -9.000 -9.000 -9.000 -9.000 -9.000


_C_ _Y_ _β_ -0.567 -0.582 -0.585 -0.582 -0.567


_C_ _Y_ _p_ 0.010 -0.100 -0.170 -0.230 -0.300


_C_ _Y_ _r_ 0.439 0.442 0.4455 0.447 0.444


_C_ _l_ _β_ -0.060 -0.100 -0.120 -0.1375 -0.150


_C_ _l_ _p_ -0.425 -0.470 -0.500 -0.510 -0.325


_C_ _l_ _r_ 0.071 0.0715 0.072 0.07225 0.072


_C_ _n_ _β_ 0.201 0.209 0.209 0.203 0.195


_C_ _n_ _p_ -0.020 -0.030 -0.040 -0.046 -0.051


_C_ _n_ _r_ -0.210 -0.215 -0.225 -0.2325 -0.250


Tabla A.1: Stability coefficients as function of _α_


Page 111 of 126


Annexes _A. Aerodynamic data_


_δ_ -30 -22.5 -15 -7.5 0 7.5 15 22.5 30


_C_ _Z_ _δe_ 0.115 0.090 0.050 0.030 0 -0.030 -0.050 -0.090 -0.115


_C_ _m_ _δe_ 0.4 0.3 0.2 0.1 0 0.1 -0.2 -0.3 -0.4


_C_ _Y_ _δr_ 0.125 0.115 0.08 0.05 0 -0.05 -0.08 -0.115 -0.125


_C_ _l_ _δa_ -0.06 -0.05 -0.03 -0.02 0 0.02 0.03 0.05 0.06


_C_ _l_ _δr_ 0.01 0.0075 0.005 0.0025 0 -0.0025 -0.005 -0.0075 -0.01


_C_ _n_ _δr_ -0.06 -0.05 -0.03 -0.02 0 0.02 0.03 0.05 0.06


Tabla A.2: Stability coefficients in dependence of _δ_


_δ_ -20 -15 -10 -5 0 5 10 15 20
_f_


_C_ _Z_ _δf_ 0.005 0.005 0.0040 0.001699 0 -0.001699 -0.0040 -0.005 -0.005

_C_ _m_ _δf_ 0.0125 0.02 0.0125 0.005 0 -0.005 -0.0125 -0.0175 -0.02


Tabla A.3: Stability coefficients in dependence of _δ_ _f_

|C<br>Xδe|α<br>-4 2 6 10 15|
|---|---|
|-30<br>-22.5<br>-15<br>-7.5<br>_δe_<br>0<br>7.5<br>15<br>22.5<br>30|-0.0030<br>-0.0010<br>0.0005<br>0.0018<br>0.0041<br>-0.0025<br>-0.0007<br>0.0007<br>0.0019<br>0.0039<br>-0.0010<br>-0.0006<br>0.0009<br>0.0017<br>0.0030<br>0.0001<br>0.0001<br>0.0008<br>0.0010<br>0.0018<br>0<br>0<br>0<br>0<br>0<br>-0.0006<br>-0.0006<br>-0.0008<br>-0.0010<br>-0.0020<br>-0.0010<br>-0.0010<br>-0.0030<br>-0.0030<br>-0.0060<br>-0.0012<br>-0.0030<br>-0.0042<br>-0.0060<br>-0.0078<br>-0.0018<br>-0.0040<br>-0.0055<br>-0.0070<br>-0.0090|



Tabla A.4: Stability coefficients in dependence of _δ_ _e_ and _α_


Page 112 of 126


Martín José Caro Sanz Master RPAS

|C<br>Xδf|α<br>-4 2 6 10 15|
|---|---|
|-20<br>-15<br>-10<br>-5<br>_δf_<br>0<br>5<br>10<br>15<br>20|-0.000105<br>0.000040<br>0.000120<br>0.000220<br>0.000400<br>-0.000100<br>0.000040<br>0.000117<br>0.000210<br>0.000390<br>-0.000050<br>0.000030<br>0.000040<br>0.000117<br>0.000280<br>-0.000020<br>0.000020<br>0.000010<br>0.000070<br>0.000150<br>0<br>0<br>0<br>0<br>0<br>-0.000010<br>-0.000040<br>-0.000050<br>-0.000060<br>-0.000100<br>-0.000010<br>-0.000080<br>-0.000120<br>-0.000200<br>-0.000300<br>0<br>-0.000130<br>-0.000220<br>-0.000310<br>-0.000480<br>0<br>-0.000140<br>-0.000230<br>-0.000320<br>-0.000500|



Tabla A.5: Stability coefficients in dependence of _δ_ _f_ and _α_

|C<br>nδa|α<br>-4 2 6 10 15|
|---|---|
|-30<br>-22.5<br>-15<br>-7.5<br>_δa_<br>0<br>7.5<br>15<br>22.5<br>30|0<br>0.0025<br>0.0050<br>0.0070<br>0.0125<br>0<br>0.0025<br>0.0050<br>0.0075<br>0.0090<br>0<br>0.0020<br>0.0040<br>0.0060<br>0.0060<br>0<br>0.0010<br>0.0020<br>0.0030<br>0.0040<br>0<br>0<br>0<br>0<br>0<br>0<br>-0.0010<br>-0.0020<br>-0.0030<br>-0.0040<br>0<br>-0.0020<br>-0.0040<br>-0.0060<br>-0.0060<br>0<br>-0.0025<br>-0.0050<br>-0.0075<br>-0.0090<br>0<br>-0.0025<br>-0.0050<br>-0.0070<br>-0.0125|



Tabla A.6: Stability coefficients in dependence of _δ_ _a_ and _α_


Page 113 of 126


# **Annex B** **Project Planning**

Page 115 of 126


Martín José Caro Sanz Master RPAS


The project has been organized so that it can be completed in a period of 2 and


a half months, with a total of 408 hours of work dedicated by the technician. A work


day of 8 hours a day will be followed, for 5 days a week. Below is the list of activities


to be carried out, along with the estimated time assigned to each one:


1. **Research on the topic:** Extensive research would be carried out on drone


simulators, including academic studies, scientific and technological publications,


as well as a review of tools and software available on the market.


2. **Study of software capabilities:** Its main objective is to collect relevant infor

mation to select the programs and the way in which the simulator will be carried


out.


3. **Preliminary design:** It is based on the study of the models implemented in


each module, the equations that govern the dynamics of each one, and the initial


sketch of the simulator.


4. **Market study:** At this point, the different strategies are analyzed when it


comes to addressing the problem once the bases of the tool to be developed have


been established. You decide between several options within each module.


5. **Design, implementation, and testing of the aircraft model block:** Fo

cuses on developing and implementing the aircraft behavior and movement model.


This involves designing the algorithms and equations that describe their dynam

ics, implementing them in the software, and conducting extensive testing to


verify their accuracy and effectiveness.


6. **Design, implementation, and testing of the controller block:** Focuses


on developing and implementing the system component that calculates and sim

ulates the deflections of the control surfaces, as well as the revolutions of the


propeller. This involves designing a controller, in this case of the PID type, to


take the aircraft to the reference variables.


7. **Design, implementation, and verification of the navigation block:** It


focuses on developing and validating the system component that is responsible


for measuring the position, speeds, and attitude of the aircraft.


Page 117 of 126


Annexes _B. Project Planning_


8. **Design, implementation, and verification of the guidance block:** It


focuses on developing and validating the system responsible for determining the


roll and pitch movements of the aircraft.


9. **Mission simulation:** The objective is to demonstrate the results obtained by


implementing all the components of the tool. In particular, the aim is to generate


a mission with several abrupt changes in trajectory and altitude.


10. **Overview and improvements of the tool:** The main objective of this stage


is to identify possible deficiencies, errors or areas of improvement in the system.


The results obtained in the previous stages are analyzed, compared with the


established objectives and opportunities are sought to optimize the performance,


efficiency or precision of the tool. During the overhaul, adjustments can be made


to the control algorithms to improve stability, real-time response or precision of


aircraft movements. Modifications can also be made to the simulator blocks to


optimize performance or add additional functionality. In addition, improvements


can be considered in the user interface, explanatory documentation, visualization


of results and other aspects related to usability and user experience.


11. **Explanatory document:** Refers to the preparation of a detailed document


that describes the operation, the methodology and the results obtained during


the development of the project. This document’s main objective is to provide


a clear and complete explanation of the developed tool, its implementation and


its capabilities.


12. **Delivery of work:** Refers to the moment in which the developed project is


completed and officially delivered. It involves verifying the completeness and


quality of the work performed, organizing the necessary materials and following


established procedures. The delivery may include a formal presentation, meeting


with those responsible and obtaining approval of the project from those involved.


Page 118 of 126


Martín José Caro Sanz Master RPAS


**Task** **Duration (hours)**


Research on the topic 80


Study of software capabilities 24


Preliminary design 48


Market study 48


Aircraft model block 48


Controller block 24


Navigation block 24


Guide block 24


Mission Simulation 8


General review and improvements 8


Explanatory document 64


Delivery of work 8


Tabla B.1: Duration of the activities.


Below is the project planning implemented in a Gantt chart.


Page 119 of 126


# **Annex C** **Project Budget**



Page 121 of 126


Martín José Caro Sanz Master RPAS


This document provides an exhaustive breakdown of all the costs that are asso

ciated with carrying out the project. Each of these costs has been identified and


analyzed, in order to offer a clear and precise vision of the financial resources neces

sary to carry out all the activities and achieve the established objectives.


Special attention will be paid to direct costs, indirect costs, company profit and


the total project budget.

### **Direct costs**


Direct costs include those expenses that are specifically attributed to the execution


of the project. These costs include, for example, the costs of necessary materials


and equipment, as well as the costs of acquiring licenses and software, and salaries of


personnel directly involved in the project.

#### **Material resources**


In the context of this project, the use of a laptop has been required as a fundamental


tool for its implementation. It is estimated that the useful life of this equipment will be


approximately 4 years. Table C.1 shows the estimated computer expenditure during


the project.


**Material** **Cost** **Use time** **Total price**


PC 900 e 2.5 months 46.88 e


**Total** **46.88** e


Tabla C.1: Cost of material resources

#### **Software**


During the execution of the project, two software have been used, MATLAB and


Simulink. It is important to keep in mind that for use in a business environment the


Page 123 of 126


Annexes _C. Project Budget_


acquisition of the corresponding licenses is required. These costs can be seen in Table


C.2.


**Material** **Cost** **Use time** **Total price**


MATLAB License 800 e/year 2.5 months 166.66 e


**Total** **166.66** e


Tabla C.2: License costs

#### **Human Resources**


The hours worked by an Aeronautical Technical Engineer in the development of the

program have been estimated at 50 e/hour. These hours are directly related to specific


project activities, such as aircraft trajectory design, programming, simulation, and


validation. Table C.3 shows the total expenses of this resource.


**Personal** **Salary** **Time** **Total price**


Aerospace Technical Engineer 50.00 e/h 408 horas 20,400.00 e


**Total** **20,400.00** e


Tabla C.3: Cost of human resources

### **Indirect costs**


The costs related to travel, electricity consumption, internet connection, and other


consumables have not been considered, due to the nature of the project that is car

ried out, most of the time, in the family home, which makes it difficult to accurate


estimation of these aspects.

### **Total costs**


The total costs, which include direct and indirect costs, are shown in Table C.4.


Page 124 of 126


Martín José Caro Sanz Master RPAS


**Concept** **Cost**


Human Resources 20,400.00 e


Material resources 46.88 e


Software 166.66 e


**Total** **20,613.54** e


Tabla C.4: Total cost

#### **Benefit**


The benefit that the company will obtain is estimated at 20% of the total costs of


the project. This percentage reflects the additional profit that the company expects


to obtain as a result of its participation in the project. In addition, although they


have not been determined, the profit can also be used to cover the indirect costs of the


project, as well as investment in future development and growth. The total benefit is


therefore 4,122.71e

### **Total project budget**


The total budget of the project is the sum of the direct costs, which represent the


expenses necessary for its execution, its taxes (with the inclusion of 21% of the Value

Added Tax), and the profit, which reflects the expected profit for part of the company.


In Table C.5 you can see the economic breakdown and the total budget of the project.


**Concept** **Cost**


Direct costs 20,613.54 e


IVA 4,328.84 e


Benefit 4,122.71 e


**Total** **29065.09** e


Tabla C.5: Economic breakdown


Page 125 of 126


Annexes _C. Project Budget_


**The total budget of the project is twenty-nine thousand and sixty-five**


**euros and nine cents.**


Page 126 of 126



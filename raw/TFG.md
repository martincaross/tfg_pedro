### TRABAJO DE FIN DE GRADO GRADO EN INGENIERÍA AEROESPACIAL

## **HERRAMIENTA INFORMÁTICA PARA LA** **SIMULACIÓN DE TRAYECTORIAS DE UN** **CUADRICÓPTERO**

### AUTOR: MARTÍN JOSÉ CARO SANZ Puerto Real, Julio 2023


### TRABAJO DE FIN DE GRADO GRADO EN INGENIERÍA AEROESPACIAL

## **HERRAMIENTA INFORMÁTICA PARA LA** **SIMULACIÓN DE TRAYECTORIAS DE UN** **CUADRICÓPTERO**

### DIRECTOR: PABLO MORENO GARCÍA AUTOR: MARTÍN JOSÉ CARO SANZ Puerto Real, Julio 2023


### DECLARACIÓN PERSONAL DE AUTORIA Martín José Caro Sanz con DNI 77174195-H, estudiante del Grado en Ingeniería Aeroespacial en la Escuela Superior de Ingeniería de la Univer- sidad de Cádiz, como autor de este documento académico titulado Herra- mienta informática para la simulación de trayectorias de un cuadricóptero y presentado como Trabajo Final de Grado. DECLARO QUE Es un trabajo original, que no copio ni utilizo parte de obra alguna sin mencionar de forma clara y precisa su origen tanto en el cuerpo del texto como en su bibliografía y que no empleo datos de terceros sin la debida au- torización, de acuerdo con la legislación vigente. Asimismo, declaro que soy plenamente consciente de que no respetar esta obligación podrá implicar la aplicación de sanciones académicas, sin perjuicio de otras actuaciones que pudieran iniciarse. En Puerto Real, a 3 de Julio de 2023

### Fdo: Martín José Caro Sanz


A mi familia.


# **Agradecimientos**

A mis padres, por siempre apoyarme en cada decisión y cada etapa de mi vida, por
guiarme siempre por el mejor camino, y por estar ahí siempre que lo necesito. A mis
amigos, por hacerme disfrutar tanto del camino que no sabía que tanto disfrutaría. A
mi pareja, por aportarme los mejores ánimos cuando me faltaron, y por estar siempre
para mí.


Por último, agradecer todo el apoyo aportado a mi tutor, Pablo Moreno, quien supe
desde el primer momento que sería indispensable para la realización de este proyecto.
A mi profesor del Máster en RPAS, Manuel Gil, por enseñarme y darme las bases para
este proyecto de forma tan amena. A todo el profesorado que ha aportado su granito
de arena y al que le pertenece parte de este proyecto.


Página VII de 162


# **Resumen**

Este proyecto describe una herramienta informática desarrollada que engloba las
distintas partes requeridas para el diseño de un simulador de trayectorias para un cuadricóptero.


El TFG, que será redactado de acuerdo con las directrices de la norma UNE 157001,
abarcará tanto una parte teórica sobre la materia, como una parte práctica mediante la aplicación de los conceptos al problema. Concretamente, la puesta en práctica
consiste en un sistema secuencial en el que participan distintos módulos dentro de la
herramienta, partiendo desde la generación de una trayectoria de referencia, y acabando con la adaptación del multirrotor a la misma y la obtención de todos los datos
cinemáticos y dinámicos recopilados durante el recorrido.


El proyecto se compone de una descripción preliminar del mismo donde se recoge
un esquema interno del funcionamiento del programa informático desarrollado. Dicho
diagrama se compone de distintos bloques que funcionan de forma secuencial, desde
el más bajo nivel, como son los rotores, hasta el más alto, que es la posición del multirrotor. Se parte de un bloque que aporta las coordenadas de referencia, seguido de
otro bloque que obtiene las respuestas de los controladores, seguidamente se llega a
otro subsistema que calcula la rotación necesaria de cada rotor, seguido del cálculo de
las fuerzas y momentos generados por los rotores, y finalmente se aplican estas fuerzas
a la dinámica del multirrotor para obtener los datos pertinentes.


Para conocer a fondo todo el procedimiento llevado a cabo para crear la herramienta, a la misma vez que se van realizando las validaciones, la forma de proceder
con el documento se basa en la adición de los módulos paso a paso, de forma que se
comenzará con la dinámica de la aeronave, modificando en cada paso las entradas de
referencia hasta llegar a obtener como referencia las coordenadas.


Página IX de 162


# **Abstract**

This project describes the development of a computer tool that includes the different parts required for the design of a trajectory simulator for a quadcopter.


The Final Degree Project, which will be written in accordance with the guidelines of the UNE 157001 standard, will cover a theoretical part on the subject, as well
as a practical part by applying the concepts to the problem. Specifically, the implementation consists of a sequential system in which different modules within the tool
participate, starting from the generation of a reference trajectory and ending with
the adaptation of the multirotor to it and obtaining all the kinematic and dynamics
collected during the traversal.


The project consists of a preliminary description of it, where an internal diagram
of the operation of the developed computer program is collected. This diagram is made
up of different blocks that work sequentially, from the lowest level, such as the rotors,
to the highest, which is the position of the multirotor. It starts with a block that provides the reference coordinates, followed by another block that obtains the responses
from the controllers, then another subsystem that calculates the necessary rotation of
each rotor, followed by the calculation of the forces and moments generated by the
rotors, and finally these forces are applied to the dynamics of the multirotor to obtain
the pertinent data.


In order to fully understand the entire procedure carried out to create the tool, at
the same time that the validations are carried out, the way to proceed with the document is based on adding the modules step by step, so it will start with the dynamics
of the aircraft, modifying the reference inputs at each step until the coordinates are
obtained as a reference.


Página XI de 162


# **Documento I** **Índice**

Página 1 de 162


# **Índice general**

**Portada** **a**


**Agradecimientos** **VII**


**Resumen** **IX**


**Abstract** **XI**

### **I Índice 1**


**Índice general** **3**


**Índice de figuras** **7**


**Índice de tablas** **9**

### **II Memoria 11**


**Índice de la memoria** **13**


**1. Objeto** **17**


**2. Alcance** **19**


**3. Antecedentes** **21**


**4. Normas y referencias** **27**
4.1. Disposiciones legales y normas aplicadas . . . . . . . . . . . . . . . . . 27
4.2. Programas de cálculo . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27
4.2.1. MATLAB . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

4.2.2. Simulink . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27


Página 3 de 162


Índice _Índice general_


4.2.3. UgCS . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28
4.2.4. Gantt Project . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28
4.3. Bibliografía . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


**5. Definiciones y abreviaturas** **33**
5.1. Abreviaturas . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

5.2. Símbolos . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


**6. Requisitos de diseño** **37**


**7. Análisis de soluciones** **41**


**8. Resultados finales** **43**
8.1. Implementación de la herramienta . . . . . . . . . . . . . . . . . . . . . 43
8.2. Módulo del cuadricóptero . . . . . . . . . . . . . . . . . . . . . . . . . 44
8.2.1. Módulo del Control FeedForward . . . . . . . . . . . . . . . . . 50

8.2.2. Módulo Estabilizador . . . . . . . . . . . . . . . . . . . . . . . . 53

8.2.3. Módulo del Controlador en Z . . . . . . . . . . . . . . . . . . . 57

8.2.4. Módulo del Controlador _XY Z_ . . . . . . . . . . . . . . . . . . . 60

8.2.5. Módulo Trayectoria . . . . . . . . . . . . . . . . . . . . . . . . . 63
8.3. Trayectorias . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66
8.4. Variación de parámetros . . . . . . . . . . . . . . . . . . . . . . . . . . 72
8.4.1. Primera simulación . . . . . . . . . . . . . . . . . . . . . . . . . 72

8.4.2. Segunda simulación . . . . . . . . . . . . . . . . . . . . . . . . . 74
8.4.3. Tercera simulación . . . . . . . . . . . . . . . . . . . . . . . . . 76

8.4.4. Cuarta simulación . . . . . . . . . . . . . . . . . . . . . . . . . . 78
8.4.5. Conclusiones finales . . . . . . . . . . . . . . . . . . . . . . . . . 80
8.5. Trabajos futuros . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81


**9. Planificación** **83**


**10.Orden de prioridad entre los documentos básicos** **89**

### **III Anexos 91**


**Índice de Anexos** **93**


**A. Marco teórico** **95**

A.1. Dinámica del sólido rígido . . . . . . . . . . . . . . . . . . . . . . . . . 98
A.1.1. Velocidad lineal . . . . . . . . . . . . . . . . . . . . . . . . . . . 98

A.1.2. Aceleración lineal . . . . . . . . . . . . . . . . . . . . . . . . . . 98

A.1.3. Aceleración angular . . . . . . . . . . . . . . . . . . . . . . . . . 99


Página 4 de 162


Martín José Caro Sanz Trabajo Fin de Grado


A.1.4. Derivadas de los ángulos de Euler . . . . . . . . . . . . . . . . . 100
A.1.5. Generación de Fuerzas y Momentos . . . . . . . . . . . . . . . . 101
A.1.6. Modelo Propulsivo . . . . . . . . . . . . . . . . . . . . . . . . . 101
A.1.7. Control de actuadores . . . . . . . . . . . . . . . . . . . . . . . 102

A.2. Control FeedForward . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102


A.2.1. Calculo de parámetro _prop_ . . . . . . . . . . . . . . . . . . . . . 103
A.3. Controlador de RP . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

A.4. Fz . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

A.5. Fxy . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106
A.6. Trayectoria . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106
A.7. Gráficos . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107


**B. Controladores** **109**

B.1. Controlador de la velocidad angular . . . . . . . . . . . . . . . . . . . . 110
B.2. Controlador de los ángulos de Euler . . . . . . . . . . . . . . . . . . . . 112
B.3. Controlador de la altura . . . . . . . . . . . . . . . . . . . . . . . . . . 116

B.4. Controlador de la posición . . . . . . . . . . . . . . . . . . . . . . . . . 117


**C. Funciones de la herramienta** **119**

C.1. Códigos de programación . . . . . . . . . . . . . . . . . . . . . . . . . . 119

C.1.1. Dinamica . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119

C.1.2. Fuerzas y Momentos . . . . . . . . . . . . . . . . . . . . . . . . 122
C.1.3. Modelo Propulsivo . . . . . . . . . . . . . . . . . . . . . . . . . 124
C.1.4. Control FeedForward . . . . . . . . . . . . . . . . . . . . . . . . 126

C.1.5. Controlador de Z . . . . . . . . . . . . . . . . . . . . . . . . . . 128

C.1.6. Controlador de XY . . . . . . . . . . . . . . . . . . . . . . . . . 129

C.1.7. Trayectoria . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130
C.1.8. Gráficos Dinámica . . . . . . . . . . . . . . . . . . . . . . . . . 131
C.1.9. Gráficos Control FF . . . . . . . . . . . . . . . . . . . . . . . . 133
C.1.10.Gráficos Estabilizador . . . . . . . . . . . . . . . . . . . . . . . 135
C.1.11.Gráficos Controlador Z . . . . . . . . . . . . . . . . . . . . . . . 137
C.1.12.Gráficos Controlador XYZ . . . . . . . . . . . . . . . . . . . . . 139
C.1.13.Gráficos Trayectoria ESI . . . . . . . . . . . . . . . . . . . . . . 141
C.1.14.Trayectoria ESI . . . . . . . . . . . . . . . . . . . . . . . . . . . 143


Página 5 de 162


Índice _Índice general_

### **IV Planos 147** **V Pliego de condiciones 149** **VI Presupuesto 157**


Página 6 de 162


# **Índice de figuras**

3.1. Diagrama de bloques de la dinámica de un multirrotor [19] . . . . . . . 25


8.1. Diagrama de bloques de la dinámica de un multirrotor . . . . . . . . . 44
8.2. Módulo Cuadricoptero . . . . . . . . . . . . . . . . . . . . . . . . . . . 44
8.3. Subsistema del bloque Cuadricoptero . . . . . . . . . . . . . . . . . . . 45
8.4. Subsistema de la dinámica del sólido rígido . . . . . . . . . . . . . . . . 46
8.5. Subsistema Generación de Fuerzas y Momentos . . . . . . . . . . . . . 46
8.6. Subsistema del Modelo Propulsivo . . . . . . . . . . . . . . . . . . . . . 47
8.7. Subsistema del control de actuadores . . . . . . . . . . . . . . . . . . . 48

8.8. Resultado de la posición del bloque Cuadricoptero . . . . . . . . . . . . 49
8.9. Resultado de los ángulos de Euler del bloque Cuadricoptero . . . . . . 49
8.10. Vista general del Modulo Controll FF . . . . . . . . . . . . . . . . . . . 50
8.11. Subsistema Controll FF . . . . . . . . . . . . . . . . . . . . . . . . . . 51

8.12. Resultado de la posición del bloque Control FF . . . . . . . . . . . . . 51
8.13. Resultado de los ángulos de Euler del bloque Control FF . . . . . . . . 52
8.14. Vista general del bloque Estabilizador . . . . . . . . . . . . . . . . . . . 53
8.15. Subsistema del Controlador Estabilizador . . . . . . . . . . . . . . . . . 54

8.16. Resultado de la posición del bloque Estabilizador . . . . . . . . . . . . 54
8.17. Resultado de los ángulos de Euler del bloque Estabilizador . . . . . . . 55
8.18. Resultado de los ángulos de Euler del bloque Estabilizador con Yaw = 1 55
8.19. Resultado de la posición del bloque Estabilizador con Yaw = 1 . . . . . 56
8.20. Vista general del bloque Controlador en Z . . . . . . . . . . . . . . . . 57
8.21. Subsistema Controlador Z . . . . . . . . . . . . . . . . . . . . . . . . . 58

8.22. Resultado de la posición del bloque Controlador en Z . . . . . . . . . . 58
8.23. Resultado de los ángulos de Euler del bloque Controlador en Z . . . . . 59
8.24. Vista general del bloque Controlador en _XY Z_ . . . . . . . . . . . . . . 60
8.25. Subsistema del Controlador _XY_ . . . . . . . . . . . . . . . . . . . . . . 61

8.26. Resultado de la posición del bloque Controlador en _XY Z_ . . . . . . . . 62
8.27. Resultado de los Ángulos de Euler del bloque Controlador en _XY Z_ . . 62
8.28. Vista general del Modulo Trayectoria . . . . . . . . . . . . . . . . . . . 63
8.29. Vista general del bloque Trayectoria . . . . . . . . . . . . . . . . . . . . 63


Página 7 de 162


Índice _Índice de figuras_


8.30. Trayectoria helicoidal . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64
8.31. Ángulos de Euler de la trayectoria helicoidal . . . . . . . . . . . . . . . 65
8.32. Trayectoria en UgCS sobre el tejado de la ESI . . . . . . . . . . . . . . 67
8.33. Resultado de la posición de la trayectoria definida . . . . . . . . . . . . 69
8.34. Resultado de los ángulos de Euler de la trayectoria definida . . . . . . . 70
8.35. Resultado del empuje de la trayectoria definida . . . . . . . . . . . . . 71
8.36. Gráfica 3D de la trayectoria del dron de la primera simulación . . . . . 73
8.37. Gráficas 2D de la trayectoria del dron de la primera simulación . . . . . 74
8.38. Gráfica 3D de la trayectoria del dron de la segunda simulación . . . . . 75
8.39. Gráficas 2D de la trayectoria del dron de la segunda simulación . . . . 76
8.40. Gráfica 3D de la trayectoria del dron de la tercera simulación . . . . . . 77
8.41. Gráficas 2D de la trayectoria del dron de la tercera simulación . . . . . 78
8.42. Gráfica 3D de la trayectoria del dron de la cuarta simulación . . . . . . 79
8.43. Gráfica 2D de la trayectoria del dron de la cuarta simulación . . . . . . 80


A.1. Ejes inerciales, ejes cuerpo, y ángulos de Euler [19] . . . . . . . . . . . 99
A.2. Esquema del movimiento del dron según la rotación de sus rotores [32] 105


B.1. Subsistema controlador de los actuadores . . . . . . . . . . . . . . . . . 111

B.2. Convolución . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112

B.3. Respuesta sin controlar de los ángulos de Roll y Phi . . . . . . . . . . . 114
B.4. Respuesta sin controlar de los ángulos de Roll y Phi con cero real . . . 114
B.5. Respuesta del controlador de los ángulos de Roll y Pitch . . . . . . . . 115


Página 8 de 162


# **Índice de tablas**

8.1. Longitud entre cada waypoint . . . . . . . . . . . . . . . . . . . . . . . 68


9.1. Duración de las actividades definidas . . . . . . . . . . . . . . . . . . . 86


VI.1.Coste de los recursos materiales . . . . . . . . . . . . . . . . . . . . . . 159

VI.2.Coste de las licencias . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160

VI.3.Coste de los recursos humanos . . . . . . . . . . . . . . . . . . . . . . . 160

VI.4.Coste total . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161

VI.5.Desglose económico . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162


Página 9 de 162


# **Documento II** **Memoria**

Página 11 de 162


# **Índice de la memoria**

**Índice de la memoria** **13**


**1. Objeto** **17**


**2. Alcance** **19**


**3. Antecedentes** **21**


**4. Normas y referencias** **27**
4.1. Disposiciones legales y normas aplicadas . . . . . . . . . . . . . . . . . 27
4.2. Programas de cálculo . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27
4.2.1. MATLAB . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

4.2.2. Simulink . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

4.2.3. UgCS . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28
4.2.4. Gantt Project . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28
4.3. Bibliografía . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29


**5. Definiciones y abreviaturas** **33**
5.1. Abreviaturas . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

5.2. Símbolos . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35


**6. Requisitos de diseño** **37**


**7. Análisis de soluciones** **41**


**8. Resultados finales** **43**
8.1. Implementación de la herramienta . . . . . . . . . . . . . . . . . . . . . 43
8.2. Módulo del cuadricóptero . . . . . . . . . . . . . . . . . . . . . . . . . 44
8.2.1. Módulo del Control FeedForward . . . . . . . . . . . . . . . . . 50

8.2.2. Módulo Estabilizador . . . . . . . . . . . . . . . . . . . . . . . . 53

8.2.3. Módulo del Controlador en Z . . . . . . . . . . . . . . . . . . . 57

8.2.4. Módulo del Controlador _XY Z_ . . . . . . . . . . . . . . . . . . . 60

8.2.5. Módulo Trayectoria . . . . . . . . . . . . . . . . . . . . . . . . . 63


Página 13 de 162


Memoria _Índice de la memoria_


8.3. Trayectorias . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66
8.4. Variación de parámetros . . . . . . . . . . . . . . . . . . . . . . . . . . 72
8.4.1. Primera simulación . . . . . . . . . . . . . . . . . . . . . . . . . 72

8.4.2. Segunda simulación . . . . . . . . . . . . . . . . . . . . . . . . . 74
8.4.3. Tercera simulación . . . . . . . . . . . . . . . . . . . . . . . . . 76

8.4.4. Cuarta simulación . . . . . . . . . . . . . . . . . . . . . . . . . . 78
8.4.5. Conclusiones finales . . . . . . . . . . . . . . . . . . . . . . . . . 80
8.5. Trabajos futuros . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81


**9. Planificación** **83**


**10.Orden de prioridad entre los documentos básicos** **89**


Página 14 de 162


# **Capítulo 1** **Objeto**

El objetivo de este proyecto se basa en dotar a la Escuela Superior de Ingeniería
de la Universidad de Cádiz de una herramienta informática basada en MATLAB y
Simulink para la simulación de trayectorias de un UAV del tipo cuadricóptero. La
finalidad es proporcionar dicha herramienta para permitir su aplicación a cualquier
tipo de UAV multirrotor. Esto es debido a que esta herramienta puede ser adaptada
a otro tipo de drones cambiando ciertas líneas de código y parámetros de este.


Se trata, por lo tanto, de desarrollar un simulador de trayectorias de un UAV para
su uso en un amplio rango de aplicaciones, incluyendo vuelos didácticos, agricultura
de precisión, vigilancia, asistencia, inspección de infraestructuras, etc.


Por otro lado, como objetivo personal, se pretende profundizar los conocimientos
en el ámbito de los UAV, ya que se trata de una actividad en la vanguardia de la
aviación moderna y con gran perspectiva de futuro.


Página 17 de 162


# **Capítulo 2** **Alcance**

El alcance que se propone para este trabajo abarca los siguientes documentos y
aspectos:


Antecedentes: Motivación del trabajo. Visión general de los UAV y de su evolución hasta la actualidad. Estudio del control de los UAV con herramientas

informáticas similares desarrolladas anteriormente.


Requisitos de diseño y análisis de soluciones: Como objetivo principal, se busca
establecer los requisitos para el diseño de la herramienta y recabar información
para escoger el dron como base adecuado, priorizando encontrar los parámetros
físicos y aerodinámicos para desarrollar la herramienta.


Implementación y validación de la herramienta en MATLAB y Simulink.


Análisis de distintas trayectorias.


Estudio basado en la variación de ciertos parámetros físicos y su influencia en
los controladores y trayectoria.


Resultados finales y conclusiones.


Trabajos futuros.


Planificación.


Pliego de condiciones.


Presupuesto.


Marco teórico: Desarrollo de las bases de la aerodinámica del cuadricóptero, y
estudio de los controladores.


Funcionamiento del código.


Página 19 de 162


# **Capítulo 3** **Antecedentes**

La motivación de este trabajo se basa en el crecimiento significativo de los UAV
en los últimos años y las perspectivas de un mayor crecimiento en el futuro. Este auge
ha sido impulsado por la reducción de costos de los sistemas electrónicos y la accesibilidad a tecnologías avanzadas. Esta situación ha dado lugar a que más empresas,
incluso de pequeño tamaño, se adentren en la creación de UAVs y compitan con las
grandes compañías establecidas en el mercado [1].


Además, es importante tener en cuenta que los UAVs también plantean desafíos
en términos de seguridad, ya que pueden ser utilizados tanto para fines pacíficos como para aplicaciones potencialmente peligrosas, incluso en situaciones militares. Esto
resalta la importancia de contar con herramientas y tecnologías adecuadas para el diseño, control y simulación de estos dispositivos.


En este contexto, el motivo de este trabajo surge con el objetivo de dotar a la
Escuela Superior de Ingeniería de la capacidad de diseñar y desarrollar su propio dron.
Este documento detalla el proceso paso a paso para crear una herramienta informática
que permita simular trayectorias de un cuadricóptero, abarcando aspectos como la
dinámica y el control del dron, la generación de trayectorias y los sensores necesarios
para su funcionamiento. La herramienta resultante podría luego ser traducida a un
código de programación adecuado para su implementación en una placa base.


Con este enfoque, se busca aprovechar el crecimiento de los UAVs y la necesidad
de contar con soluciones de diseño y control personalizadas, brindando a la Escuela
superior de ingeniería la capacidad de desarrollar su propio dron y posicionarse en el
ámbito de la ingeniería aeroespacial de vanguardia.


En este contexto, es importante destacar el origen de los UAV y sus cambios a lo
largo del tiempo y distintos contextos. Por ejemplo, en el caso de los globos de hidró

Página 21 de 162


Memoria _3. Antecedentes_


geno y de aire caliente en 1783, no se les refería específicamente como UAV debido
a que el término aún no existía en ese periodo. Sin embargo, se puede reconocer que
estos globos representaban una forma temprana de UAV, ya que no dependían de la
presencia de una tripulación a bordo para volar [2].


Si nos centramos en los UAV multirotores, podemos observar algunos hitos importantes en sus inicios. Un ejemplo de ello se remonta a 1907, cuando los hermanos
Breguet-Richet desarrollaron la primera aeronave con alas giratorias [3]. Otro avance
significativo fue realizado por Etienne Oehmichen en la década de 1920, quien diseñó
un helicóptero con cuatro rotores y ocho hélices [4]. En 1923, el Dr. George de Bothezat e Ivan Jerome crearon un avión con seis rotores en forma de "X", utilizando dos
hélices pequeñas para el empuje y control de desplazamiento [5]. En 1956, Convertawings diseñó un quadrotor que sirvió como prototipo para futuros helicópteros civiles
y militares [6]. Otro ejemplo es el Curtiss-Wright VZ-7, un avión VTOL desarrollado
en 1958 para el ejército estadounidense, que controlaba el vuelo mediante el ajuste del
empuje de sus cuatro hélices [7].


Con el desarrollo y perfeccionamiento de la tecnología de los drones, especialmente
en el ámbito militar, se abrió el camino para su uso en aplicaciones no militares. En
2006, la Administración Federal de Aviación de los Estados Unidos emitió los primeros
permisos comerciales para el uso de drones, lo que marcó un hito importante en la
historia de los drones comerciales [8].


Este acontecimiento despertó el interés de empresas de diversos sectores, que comenzaron a explorar las posibilidades que los drones ofrecían en términos de innovación
y eficiencia. Un ejemplo destacado es la compañía francesa Parrot, que en 2010 lanzó
al mercado el primer dron controlado mediante wifi y smartphone, abriendo así nuevas oportunidades en el ámbito de la aviación civil. El Parrot es el precursor de los
multirrotores actuales [8].


En la actualidad, los UAV multirrotor tienen una amplia gama de aplicaciones civiles que han demostrado su utilidad en diversas industrias. Algunos de los usos más
comunes incluyen: fotografía, fotogrametría, inspección de infraestructuras, agricultura de precisión, búsqueda y rescate, mercancías, vigilancia, etc.


En el ámbito militar, los UAV multirrotores se han convertido en herramientas
estratégicas para diversas misiones. Su capacidad de vuelo versátil, su capacidad de
carga útil y su capacidad de realizar tareas de vigilancia y reconocimiento los hacen
ideales para operaciones militares, así como su reducido coste. Tanto es así que, en la
búsqueda de sistemas más avanzados, se está trabajando en el desarrollo de drones inteligentes y sistemas autónomos que puedan realizar tareas de manera independiente,


Página 22 de 162


Martín José Caro Sanz Trabajo Fin de Grado


sin necesidad de un piloto humano al mando. Estos drones autónomos están equipados con tecnologías como inteligencia artificial, aprendizaje automático y algoritmos
sofisticados para tomar decisiones en tiempo real. Para diseñar, probar y optimizar
el desempeño de estos sistemas autónomos, se utilizan herramientas de simulación de
UAV. Estas herramientas permiten crear entornos virtuales donde se pueden probar
diferentes escenarios y condiciones de vuelo, así como simular interacciones con el entorno y otros objetos.


La simulación de sistemas ayuda a hacer ciertos análisis y estudios antes de aplicar
los sistemas en hardware. De esta forma se eliminan muchos errores, no se pierde el
tiempo realizando varios intentos, etc. En cuanto a la simulación del vuelo de un UAV,
existen varias formas. La diferencia entre estos simuladores se basa en su complejidad
y sus módulos. En cuanto a la complejidad se pueden tener en cuenta cosas como modelos más o menos precisos, viento, masa variable, sólido rígido o deformable, simetría,
etc. En cuanto a los módulos, el esquema general de los simuladores siempre suele ser
el mismo. La Universidad de Sevilla desarrolló el Céfiro [9], el cual es un UAV de ala
fija de 23 kg. Además, se realizo una tesis [10], en la que se usaba un simulador que
contaba con un sistema de guiado (y generador de trayectorias), un sistema de control,
la dinámica del Céfiro, y un sistema de sensores.


Este conjunto de sistemas es el que suele usar para realizar los simuladores, sea
cual sea el entorno de programación en el que se desarrolle. Algunos de los entornos
más usados son Python, C++, MATLAB y Simulink. En cuanto a Python se pueden
encontrar distintos proyectos como [11], en el que se desarrolla un simulador de drones
que posee módulos como la planta, el generador de trayectorias con waypoints, y el
controlador, que contempla el control de la posición en _XY Z_ y velocidades en _XY Z_ .
O [12], que utiliza el espacio de estados para realizar el control. Con C++ es Peter
Zipfel [13] quién desarrolla la arquitectura de un simulador de UAV en C++. También
es posible encontrar proyectos realizados en ROS, que es el lenguaje de programación
por excelencia aplicado a sistemas robóticos. En [14] se desarrolla un proyecto en el
cual se usa ROS para un ArduCopter.


C++ es uno de los entornos que se usan para implementar en Arduino. Sin embargo, como muchos, es un entorno de programación menos visual que MATLAB y
Simulink. En este último es posible conectar los módulos necesarios a modo de algoritmo para llevar a cabo la misma tarea que en C++, pero de forma más ordenada y
visual, permitiendo realizar una distribución de sistemas modular fácil de visualizar y
comprender. El uso conjunto de MATLAB y Simulink, en las que se pueden combinar
las líneas de código para funciones (en MATLAB) y los bloques con las entradas y
salidas (en Simulink), permite un esquema mucho más ordenado que si se realizasen
únicamente en uno de los dos entornos.


Página 23 de 162


Memoria _3. Antecedentes_


En Simulink existen bloques predefinidos con los cuales se puede crear un simulador
de drones. Este bloque se conoce como UAV Toolbox. El problema de estos bloques
es que limitan bastante el problema y actúan como caja negra. Aun así, es posible
realizar una primera estimación con ellos. Sin embargo, en la página oficial de MathWorks se encuentran distintos ejemplos creados por profesionales de MathWorks o por
los propios usuarios. Por ejemplo, en [15] se muestra un proyecto sobre la simulación
3D de un cuadricóptero. En él se muestra un proyecto completo en Simulink, donde
se han usado bloques internos de MATLAB del bloque UAV Toolbox y Aerospace
Blockset, y dando unos waypoints el dron sigue la trayectoria. En [16] se muestran
distintos bloques de MATLAB preparados para simular con waypoints varios tipos de
UAV, destacando los multirrotores y los de ala fija. Existen proyectos como [17], o [18],
donde desarrollan la creación de un simulador completo con guiado, control, planta y
sensores. Incluso entran en la electrónica del cuadricóptero.


Es usual que todos estos simuladores utilicen ecuaciones complejas para desarrollar la planta completa del dron. Su compresión y desarrollo es una tarea tediosa, pues
realmente no se llega a diferenciar claramente cual es el camino natural del control del
dron, que parte desde la referencia que quiere tomar, pasando por el movimiento de
las hélices necesario para adoptar la trayectoria y la posición, velocidad y aceleración
que adquiere el dron al tratar de adaptarse a ella. Es por eso que en este proyecto se
propone un desarrollo más claro e intuitivo.


El proyecto se basa en el trabajo previo realizado por Manuel Gil [19], docente
de la Universidad de Sevilla. En su proyecto desarrolló un simulador de vuelo para
drones, donde aplicó las ecuaciones del movimiento de manera ordenada y separada
por módulos para facilitar su comprensión. El proyecto se basó en unas ecuaciones
ideales determinadas para el cálculo de las fuerzas ejercidas por los rotores, al igual
que en una serie de simplificaciones que hacen al simulador un sistema simple capaz
de ser implementado en una placa base que soporte un coste computacional muy bajo.
Este simulador se basa en la aplicación de una serie de módulos que se relacionan
entre ellos intercambiando información de manera que partiendo de una trayectoria
inicial se consiga una posición, velocidad lineal y angular, y unos ángulos de Euler
para poder conocer el comportamiento de la aeronave. Concretamente, la planta motora presenta una peculiar separación modular para procesar todo el cálculo. En la
Figura 3.1, desarrollada por el docente, se muestra el esquema desarrollado en este
documento, mostrando la relación entre cada módulo, dejando a un lado ecuaciones
densas y laboriosas para dar lugar a un esquema mucho más visual e intuitivo.


Página 24 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 3.1: Diagrama de bloques de la dinámica de un multirrotor [19]


En este proyecto se busca ir un paso más allá al aplicar ecuaciones reales para
hacer el sistema de simulación aún más realista, así como una serie de suposiciones
más cercanas a un sistema real. Para ello, se establece que el cálculo de las fuerzas
ejercidas por los rotores no solo depende de la rotación de la hélice y el coeficiente
de empuje de la misma, sino que depende de más variables, como la densidad, cuerda, radio, y ángulo de paso, entre otros. Este procedimiento está basado en [20]. Por
ello, el objetivo principal es proporcionar a la Escuela Superior de Ingeniería (ESI)
una herramienta de simulación de trayectorias de drones realista que esté desarrollada
desde cero y explicada paso a paso. Esta herramienta permitirá modificar de manera
modular tanto la herramienta en sí como los parámetros de la aeronave deseada.


La intención es proporcionar a la ESI una herramienta que permita cambiar tanto
las propiedades dinámicas como físicas de un multirrotor, lo que posibilitará simular
diferentes variantes de aeronaves multirrotor. Esto permitirá a los estudiantes de la
ESI explorar y comprender mejor los conceptos relacionados con la dinámica de vuelo
de los drones y su comportamiento en diferentes condiciones.


Página 25 de 162


# **Capítulo 4** **Normas y referencias**

## **4.1. Disposiciones legales y normas aplicadas**

UNE 157001:2014, _Criterios generales para la elaboración formal de los docu-_
_mentos que constituyen un proyecto técnico._

## **4.2. Programas de cálculo**

### **4.2.1. MATLAB**


El programa de cálculo en el que se basa este proyecto es MATLAB, de MathWorks.
Esta es una herramienta de programación y cálculo numérico multifuncional. En ella
se pueden realizar análisis de datos, gráficas, programas, y aplicaciones, entre otros [21].


En el contexto de este proyecto, MATLAB se utiliza para inicializar variables,
ejecutar programas integrados en Simulink y llamar a las funciones de los bloques correspondientes. Además, se utilizan sus capacidades de almacenamiento de variables
para posteriormente graficar y analizar los datos.


También cabe mencionar que la versión utilizada ha sido MATLAB R2022b, con
la licencia estudiantil proporcionada por la Universidad de Cádiz.

### **4.2.2. Simulink**


Simulink es una herramienta que permite diseñar sistemas utilizando diagramas
de bloque. Su principal ventaja es que permite trabajar con modelos que abarcan
diferentes áreas y dominios, lo que facilita la simulación y el análisis de los sistemas
antes de implementarlos en hardware. Además, Simulink proporciona la capacidad de


Página 27 de 162


Memoria _4. Normas y referencias_


desplegar los sistemas sin la necesidad de programar manualmente, lo que agiliza el
proceso de desarrollo. En resumen, Simulink es una plataforma versátil que simplifica
el diseño, simulación y despliegue de sistemas complejos sin requerir conocimientos
profundos de programación [22].

### **4.2.3. UgCS**


UgCS (Unmanned Ground Control Software) es un software de control de vuelo
para vehículos aéreos no tripulados (UAV) desarrollado por la empresa SPH Engineering. Está diseñada para facilitar la planificación, el control y el seguimiento de
misiones de vuelo de UAV de manera eficiente y segura.


Con UgCS, los operadores de drones pueden realizar una variedad de tareas, como
la planificación de rutas de vuelo, la configuración de parámetros de vuelo, el control
en tiempo real del UAV, la monitorización de la telemetría y la recopilación de datos.
El software permite una interfaz intuitiva y fácil de usar, que permite a los usuarios
definir trayectorias precisas y detalladas, así como establecer puntos de interés y áreas
de interés para la misión.


Además de la planificación y el control de vuelo, UgCS también ofrece funciones
avanzadas como el seguimiento automático de objetos, la generación de mapas 3D,
el control de cámaras a bordo y la integración con sistemas de sensores y equipos de
control adicionales [23].

### **4.2.4. Gantt Project**


Gantt Project es una herramienta de gestión de proyectos de software de código
abierto que se utiliza para planificar y controlar tareas en un proyecto. Su nombre se
deriva del gráfico de Gantt, una representación visual popular para la programación
de tareas en un proyecto [24].


Esta herramienta permite crear estructuras de trabajo, definir tareas, establecer
dependencias entre tareas, entre otras funciones, y generar un diagrama de Gantt para visualizar la programación del proyecto.


Página 28 de 162


Martín José Caro Sanz Trabajo Fin de Grado

## **4.3. Bibliografía**


[1] Juan Luis Omeñana. _Los vehículos aéreos no tripulados (UAV) tendrán un va-_
_lor de 72320 millones para 2028_ . _Página web_ . `[https://valenciacars.blogspot.](https://valenciacars.blogspot.com/2023/01/vehiculos-aereos-no-tripulados-uav.2028-mercado.html)`
`[com/2023/01/vehiculos-aereos-no-tripulados-uav.2028-mercado.html](https://valenciacars.blogspot.com/2023/01/vehiculos-aereos-no-tripulados-uav.2028-mercado.html)` .
Consultado por última vez el día 02/07/2023.


[2] John F. Guilmartin. _Unmanned aerial vehicle_ . `[https://www.britannica.](https://www.britannica.com/technology/unmanned-aerial-vehicle)`
`[com/technology/unmanned-aerial-vehicle](https://www.britannica.com/technology/unmanned-aerial-vehicle)` . _Página web_ . Consultado por última vez el día 02/07/2023.


[3] Sandglass Patrol. _Quadcopter steampunk de 1907_ . `[https://blog.](https://blog.sandglasspatrol.com/quadcopter-steampunk-de-1907/)`
`[sandglasspatrol.com/quadcopter-steampunk-de-1907/](https://blog.sandglasspatrol.com/quadcopter-steampunk-de-1907/)` . _Página web_ . Consultado por última vez el día 02/07/2023.


[4] Bryan Swopes. _4 May 1924 Página web_ . `[https://www.thisdayinaviation.](https://www.thisdayinaviation.com/4-1924/)`
`[com/4-1924/](https://www.thisdayinaviation.com/4-1924/)` . Consultado por última vez el día 02/07/2023.


[5] Jakob Oréjov. _Así_ _volaba_ _el_ _‘Pulpo_ _volador’_ _del_
_diseñador_ _ruso-rumano-estadounidense_ _Georgui_ _Bothe-_
_zat_ _Página_ _web_ . `[https://es.rbth.com/technologias/](https://es.rbth.com/technologias/86326-asi-volaba-pulpo-volador-disenador-georgui-bothezat)`
`[86326-asi-volaba-pulpo-volador-disenador-georgui-bothezat](https://es.rbth.com/technologias/86326-asi-volaba-pulpo-volador-disenador-georgui-bothezat)` .


Consultado por última vez el día 02/07/2023.


[6] C.Gablehouse. _Convertawings Model A_ . _Página web_ . `[http://www.aviastar.](http://www.aviastar.org/helicopters_eng/convertawings.php)`
`[org/helicopters_eng/convertawings.php](http://www.aviastar.org/helicopters_eng/convertawings.php)` .


Consultado por última vez el día 02/07/2023.


[7] S.Harding. _Curtiss-Wright VZ-7_ . _Página web_ . `[http://www.aviastar.org/](http://www.aviastar.org/helicopters_eng/curtiss_vz-7.php)`
`[helicopters_eng/curtiss_vz-7.php](http://www.aviastar.org/helicopters_eng/curtiss_vz-7.php)` .


Consultado por última vez el día 02/07/2023.


[8] Chloe Guitiérrez. _Cómo_ _los_ _drones_ _han_ _superado_ _a_ _‘Regreso_
_al_ _Futuro’_ . _Página_ _web_ . `[https://elmercantil.com/2020/10/24/](https://elmercantil.com/2020/10/24/como-los-drones-han-superado-a-regreso-al-futuro/)`
`[como-los-drones-han-superado-a-regreso-al-futuro/](https://elmercantil.com/2020/10/24/como-los-drones-han-superado-a-regreso-al-futuro/)` . Consultado por
última vez el día 02/07/2023.


[9] Damián Rivas Rivas. _El UAV “Céfiro”de la ETSI de Sevilla: Proyecto, Cons-_
_trucción y Primeros Vuelos_ . _Proyecto_ . Departamento de Ingeniería Aeroespacial
y Mecánica de Fluidos.


[10] Francisco Gavilán. _Sistemas de Control y Guiado para Vehículos Aéreos No_
_Tripulados: Diseño de Algoritmos y Sistemas Embarcados_ . _Tesis doctoral_ . 2012.


Página 29 de 162


Memoria _Bibliografía_


[11] Bobzwik. _Quadcopter Simulation and Control (Quad SimCon)_ . _Página web_ .
`[https://github.com/bobzwik/Quadcopter_SimCon](https://github.com/bobzwik/Quadcopter_SimCon)` .


[12] Abhijitmajumdar. _Quadcopter simulator_ . _Página web_ . `[https://github.](https://github.com/abhijitmajumdar/Quadcopter_simulator)`
`[com/abhijitmajumdar/Quadcopter_simulator](https://github.com/abhijitmajumdar/Quadcopter_simulator)` . Consultado por última vez el
día 02/07/2023.


[13] Peter Zipfel. _C++ Architecture for UAV Simulations_ . _Memoria de congreso_ .
2007.


[14] Javier Merino, Raul Gomez, Hector Posadas, Eugenio Villar. _Mul-_
_tilevel host-compiled simulation framework for ROS-based UAV services using Ar-_
_duCopter_ . _Memoria de congreso_ . Universidad de Cantabria


[15] MathWorks. _Aerospace Blockset_ . _Página web_ . `[https://es.mathworks.com/](https://es.mathworks.com/help/aeroblks/quadcopter-project.html\)`
`[help/aeroblks/quadcopter-project.html\](https://es.mathworks.com/help/aeroblks/quadcopter-project.html\)` . Consultado por última vez el día
02/07/2023.


[16] MathWorks. _Planning and Control_ . _Página web_ . `[https://es.mathworks.](https://es.mathworks.com/help/uav/planning-and-control.html)`
`[com/help/uav/planning-and-control.html](https://es.mathworks.com/help/uav/planning-and-control.html)` . Consultado por última vez el día
02/07/2023.


[17] Abid Sulficar, Harikrishnan Suresh, Aravind Varma, Arjun Radhakrishnan. _Modeling, simulation and complete control os a quadcopter_ . _TFG de_
_Ingeniería Mecánica_ . National Institute of Technology Karnataka. 2017.


[18] Martí Pomés. _Model Based Control of Quadcopters_ . _TFM_ . Universidad Politécnica de Lausanne. 2016.


[19] Manuel Gil. _Modelling and Simulation of Rotorcraft_ . _Apuntes de clase_ . Master
RPAS.


[20] Alfonso Valenzuela. _Rotary Wing_ . _Apuntes de clase_ . Master RPAS.


[21] MathWorks. MATLAB. _Página web_ . `[https://es.mathworks.com/products/](https://es.mathworks.com/products/matlab.html)`
`[matlab.html](https://es.mathworks.com/products/matlab.html)` . Consultado por última vez el día 02/07/2023.


[22] MathWorks. Simulink. _Página web_ . `[https://es.mathworks.com/products/](https://es.mathworks.com/products/simulink.html)`
`[simulink.html](https://es.mathworks.com/products/simulink.html)` . Consultado por última vez el día 02/07/2023.


[23] UgCS. `[https://www.ugcs.com/](https://www.ugcs.com/)` . _Página web_ . Consultado por última vez el día
02/07/2023.


[24] GanttProject. `[https://www.ganttproject.biz/](https://www.ganttproject.biz/)` . _Página web_ . Consultado por
última vez el día 02/07/2023.


Página 30 de 162


Martín José Caro Sanz Trabajo Fin de Grado


[25] Aerocamaras. _Tipos_ _de_ _drones_ _según_ _la_ _nueva_ _normativa_ _eu-_
_ropea_ _de_ _EASA_ _2021_ . _Página_ _web_ . `[https://aerocamaras.es/](https://aerocamaras.es/clases-de-drones-segun-la-nueva-normativa-europea/)`
`[clases-de-drones-segun-la-nueva-normativa-europea/](https://aerocamaras.es/clases-de-drones-segun-la-nueva-normativa-europea/)` . Consultado
por última vez el día 02/07/2023.


[26] Agustín Martín Domingo. _Apuntes de Mecánica de Fluidos_ . _Apuntes de_
_clase_ .


[27] Ruben Antuña Herrero. _Drone Design_ . _Trabajo de Máster en RPAS_ .


[28] Auld and Srinivas. _Momentum_ _disk_ _analysis_ . _Página_ _web_ .
```
  http://www.aerodynamics4students.com/aircraft-performance/rotor_
```

`[momentum_analysis.php](http://www.aerodynamics4students.com/aircraft-performance/rotor_momentum_analysis.php)` . Consultado por última vez el día 02/07/2023.


[29] Auld and Srinivas. _Blade-Element_ _Analysis_ _for_ _Rotors_ . _Pá-_
_gina_ _web_ . `[http://www.aerodynamics4students.com/propulsion/](http://www.aerodynamics4students.com/propulsion/blade-element-rotor-theory.php)`
`[blade-element-rotor-theory.php](http://www.aerodynamics4students.com/propulsion/blade-element-rotor-theory.php)` Consultado por última vez el día 02/07/2023.


[30] Kammi Matsumoto. _The Effects of Physical Parameters on Quadcopter UAVs_ .
_Proyecto_ . University of Hawai.


[31] Manuel Gil. _Modeling, simulation and control of quadrotor helicopter_ . _Apuntes_
_de clase_ . Master RPAS


[32] Manuel Gil. _Control systems applied to helicopters and quadrotors_ . _Apuntes de_
_clase_ . Master RPAS.


[33] Jorge Font Castro, Jesús Martínez Moyano, Juan Manuel Moreno
Delgado. _Quadrotor Model-Based Design_ . Master RPAS.


[34] Javier Murillo Burgos. _Estructura de control en cascada para vehículo aéreo_
_multirrotor_ . _TFG_ . Universidad de Sevilla.


[35] ProjectGo. _Tabla comparativa GoPro: 12 modelos TOP de GoPro en 2023_
_Página web_ . `[https://projectgo.pro/es/gopro-comparation-chart/](https://projectgo.pro/es/gopro-comparation-chart/)` . Consultado por última vez el día 02/07/2023.


Página 31 de 162


# **Capítulo 5** **Definiciones y abreviaturas**

## **5.1. Abreviaturas**

AESA Agencia Estatal de Seguridad Aérea


Roll Ángulo de balanceo


Pitch Ángulo de cabeceo


Yaw Ángulo de guiñada


ISA International Standard Atmosphere


PID Proportional, Integral, Derivative


RPM Revoluciones por minuto


ROS Robot Operating System


UAV Unmanned Aerial Vehicle


Página 33 de 162


Memoria _5. Definiciones y abreviaturas_


Página 34 de 162


Martín José Caro Sanz Trabajo Fin de Grado

## **5.2. Símbolos**


_A_ Área de la hélice


_b_ Coeficiente de empuje de las palas


_b_ Numero de palas


_c_ Cuerda de la pala


_C_ _d_ 0 Coeficiente de resistencia de la pala


_C_ _l_ _α_ Coeficiente de sustentación de la pala


_f_ superficie de placa plana equivalente (m)


_g_ Aceleración de la gravedad


_I_ _xx_ Inercia en el eje _X_


_I_ _xy_ Inercia en el eje _XY_


_I_ _xz_ Inercia en el eje _XZ_


_I_ _yy_ Inercia en el eje _Y_


_I_ _yz_ Inercia en el eje _Y Z_


_I_ _zz_ Inercia en el eje _Z_


_K_ _τ_ Coeficiente de torque de las palas


_L_ Longitud del centro de gravedad hasta el centro de un rotor


_m_ Masa total del cuadricóptero


_prop_ Parámetro que relaciona empuje y torque de una hélice


_R_ Radio de la hélice


_T_ Empuje


_T_ _max_ Empuje máximo de una hélice


_T_ _min_ Empuje mínimo de una hélice


_V_ _c_ Velocidad vertical en ejes cuerpo


_θ_ Ángulo de cabeceo


_θ_ 0 Ángulo de paso de la pala


_θ_ ˙, q Velocidad del ángulo de cabeceo


Página 35 de 162


Memoria _5. Definiciones y abreviaturas_


_ρ_ Densidad del aire


_ϕ_ Ángulo de balanceo


˙
_ϕ_, p Velocidad del ángulo de balanceo


˙
_ψ_, r Velocidad del ángulo de guiñada


_ψ_ Ángulo de guiñada


Ω Velocidad angular en rad/s del rotor


Ω _max_ Revoluciones máximas de un rotor


Ω _min_ Revoluciones mínimas de un rotor


Página 36 de 162


# **Capítulo 6** **Requisitos de diseño**

En cuanto a los requisitos de diseño de la herramienta informática para la simulación de trayectorias del cuadricóptero la Escuela Superior de Ingeniería requiere de
ciertas características de diseño, que son:


**Diseñada en MATLAB/Simulink:** La herramienta se desarrollará utilizando
el entorno de programación MATLAB/Simulink, lo que permitirá aprovechar las
capacidades y funcionalidades de este entorno para el diseño y simulación de
sistemas dinámicos.


**Claridad y precisión:** La interfaz de la herramienta debe ser clara y precisa, lo
que facilitará su uso y comprensión por parte de los estudiantes. Los diferentes
módulos de la herramienta deben estar bien definidos y distinguibles, para una
navegación intuitiva.


**Bajo costo computacional:** La herramienta debe ser eficiente en términos
de recursos computacionales, especialmente en la ejecución de algoritmos en la
placa base del dron. Esto garantizará un rendimiento óptimo y una respuesta en
tiempo real.


**Visualización gráfica de los resultados:** La herramienta debe proporcionar
una visualización gráfica clara y comprensible de los resultados de la simulación, como la trayectoria del cuadricóptero, velocidades, ángulos de Euler, su
comportamiento y otros aspectos relevantes.


**Aplicación de ecuaciones reales:** La herramienta utilizará las ecuaciones de
tracción y potencia obtenidas de la teoría del momento y el elemento pala, que
son ecuaciones físicas reales que describen el comportamiento de la hélice.


**Ángulos de Euler:** La herramienta se desarrollará utilizando los ángulos de
Euler en lugar de cuaterniones, ya que se busca una mayor facilidad de imple

Página 37 de 162


Memoria _6. Requisitos de diseño_


mentación y cálculo. Esto es adecuado para aplicaciones de baja maniobrabilidad, como la fotografía aérea, donde no se requieren maniobras complejas y no
se llega a las indeterminaciones en determinados ángulos.


**Límites de Roll, Pitch y Yaw:** La herramienta debe permitir establecer límites
para los ángulos de Roll, Pitch y Yaw, asegurando que el cuadricóptero opere
dentro de rangos seguros y establecidos.


**Adaptabilidad:** La herramienta debe ser flexible y capaz de adaptarse a diferentes configuraciones de rotores, permitiendo explorar y simular distintos diseños
de drones con un número variable de rotores.


**Variación de parámetros y controladores:** Se debe permitir modificar y
ajustar los parámetros de diseño de la aeronave, así como los controladores utilizados, para adaptarse a diferentes escenarios y requerimientos específicos.


**Controladores:** Los controladores utilizados en la herramienta deben garantizar que el cuadricóptero alcance su valor de referencia en un tiempo razonable,
proporcionando un rendimiento óptimo y una respuesta rápida.


**Simetría y balance:** El cuadricóptero implementado debe ser simétrico en los
planos _XZ_ y _Y Z_, así como en relación al eje _Z_ . Además, se debe garantizar un
balance adecuado en las inercias, considerando una masa puntual y un centro de
gravedad en el centrado.


**Dimensiones y peso:** El diseño del cuadricóptero debe tener en cuenta dimensiones y pesos que permitan su transporte y manipulación de manera conveniente, teniendo en cuenta las restricciones de tamaño y peso de la herramienta. Así
como para cumplir con las restricciones de la AESA [25].


**Capacidad de carga útil:** La herramienta debe permitir la simulación de un
cuadricóptero con capacidad para llevar una carga útil adicional. Se deben considerar ajustes en los controladores correspondientes para adaptarse a esta carga
adicional.


**Peso:** El cuadricóptero diseñado a través de la herramienta debe tener un peso
máximo de 900 g, considerando restricciones y regulaciones de la AESA para un
dron de clase C1.


**Velocidad máxima:** Se debe evaluar si el cuadricóptero es capaz de alcanzar
una velocidad máxima de 19 m/s, considerando las características de diseño y
las limitaciones físicas del dron, así como las limitaciones de la AESA para un
dron de clase C1.


Página 38 de 162


Martín José Caro Sanz Trabajo Fin de Grado


**Velocidad mínima:** El cuadricóptero diseñado debe ser capaz de avanzar a una
velocidad mínima de 1 m/s, permitiendo la simulación de trayectorias de vuelo
con diferentes velocidades de avance.


**Autonomía:** La herramienta está destinada principalmente a vuelos de corta
duración, con un límite de tiempo de unos 20 minutos. Sin embargo, también debe
ser capaz de simular y generar trayectorias de vuelo variadas, proporcionando
versatilidad en la aplicación de la herramienta.


**Hélices de paso fijo:** La herramienta se diseñará considerando la utilización
de hélices de paso fijo, lo que proporciona una mayor versatilidad a la hora
de encontrar hélices y rotores en el mercado. No obstante, se debe permitir la
adaptación a hélices de paso variable si es necesario.


**Capacidad de hovering y subida:** El cuadricóptero debe ser capaz de realizar
hovering (mantenerse en posición) y subir con cierto margen. Se debe calcular la
aceleración y velocidad máximas del cuadricóptero, teniendo en cuenta la relación
entre el peso, los motores y las hélices.


**Limitación de fuerza de avance:** La fuerza de avance aplicada al cuadricóptero no debe superar el 60 % del empuje en el eje Z, asegurando que el dron pueda
mantener el hovering o la altura de referencia sin problema.


**Fuerza de resistencia:** La herramienta debe tomar en cuenta la fuerza de

resistencia o arrastre experimentada por el cuadricóptero durante el vuelo, para
obtener resultados más precisos y realistas en la simulación.


Página 39 de 162


# **Capítulo 7** **Análisis de soluciones**

En esta sección se busca identificar un dron que cumpla con los parámetros y
requisitos requeridos. El objetivo es encontrar un dron que tenga una configuración
equilibrada y precisa en términos de potencia, empuje y pesos. Además, se busca obtener una inercia calculada con alta precisión. Es importante que los parámetros como
_C_ _l_ _α_, _b_ y _K_ _τ_ se ajusten lo más cercanamente posible a los valores reales. Esto asegurará
que el dron tenga un comportamiento estable y cumpla con las especificaciones deseadas. Aunque posteriormente _b_ y _K_ _τ_ serán sustituidas por un parámetro que relacione
empuje y torque. Pero servirán para comprobar que cumple con el requisito de empuje
y torque. En [30], se expone un documento acerca de esto.


Se pretende buscar un cuadricóptero, preferiblemente de tamaño similar a un dron
tipo fotográfico, que cumpla con ciertas características específicas. Se desea que el cuadricóptero presente simetría en los planos _XY_ y _Y Z_, así como en el eje _Z_ . Se requiere
que tenga una masa puntual central y se busca obtener información detallada sobre las
dimensiones de los brazos, la inercia, el peso total y el peso de los rotores. Además, se
necesitan conocer las características de las palas, como el número de palas, la cuerda,
el ángulo de paso fijo, el coeficiente de sustentación ( _C_ _l_ _α_ ), el coeficiente de resistencia
( _C_ _d_ 0 ) y el radio de la hélice. Todo esto contribuirá a obtener una descripción completa
de los parámetros del cuadricóptero.


La obtención precisa de estos parámetros permitirá tener un mejor conocimiento
de las características del cuadricóptero y garantizar un análisis más riguroso de su
comportamiento y desempeño en las simulaciones.


Ante la complejidad de encontrar un cuadricóptero real que satisfaga todas y cada
una de las especificaciones y que se vez aporte todos los parámetros necesarios para
la simulación, se propone el uso de un dron teórico cuyos parámetros se ajustan a
los requisitos. Este pertenece a un documento de la Universidad de Sevilla [31]. A


Página 41 de 162


Memoria _7. Análisis de soluciones_


continuación se muestran los parámetros obtenidos:


_m_ = 0 _._ 66 kg


_I_ _xx_ = 0.0037 kg _·_ m [2]


_I_ _yy_ = 0.0037 kg _·_ m [2]


_I_ _zz_ = 0.0075 kg _·_ m [2]


_L_ = 0.180 m


_b_ = 2


_R_ = 0 _._ 1 m


_c_ = 0 _._ 01 m


_C_ _l_ _α_ = 5.73 rad _[−]_ [1]


_C_ _d_ 0 = 0.01


_θ_ 0 = 14°


_f_ = 0.08 m [2]


Ω _max_ = 9500 RPM


Ω _min_ = 350 RPM


Página 42 de 162


# **Capítulo 8** **Resultados finales**

Los resultados finales se dividen en cuatro partes: Implementación de la herramienta, trayectoria, variación de parámetros y trabajos futuros.

## **8.1. Implementación de la herramienta**


En esta sección se describirá detalladamente el proceso de creación del simulador
para el cuadricóptero. El enfoque será partir desde lo más básico e ir agregando los
módulos necesarios de forma progresiva, hasta llegar al punto en el que solo se requiera
introducir los valores de referencia en los ejes _X_, _Y_ y _Z_ .


El primer paso será establecer los cimientos del simulador, definiendo los parámetros iniciales y creando la estructura básica que permita el funcionamiento del cuadricóptero. A medida que se avance, se irán incorporando los diferentes módulos, como
el sistema de control, la simulación de la física del cuadricóptero, la retroalimentación
de los sensores y la generación de trayectorias.


Cada módulo se irá integrando de manera gradual, asegurándose de su correcto
funcionamiento antes de pasar al siguiente. Se realizarán pruebas y ajustes para garantizar la precisión y la fidelidad del simulador, de manera que pueda reflejar de forma
realista el comportamiento del cuadricóptero en diferentes escenarios.


Los parámetros usados en las simulaciones serán los obtenidos del apartado Análisis
de soluciones.


Página 43 de 162


Memoria _8. Resultados finales_

## **8.2. Módulo del cuadricóptero**


El primer módulo a desarrollar es la dinámica del cuadricóptero. En la Figura 8.1,
de la referencia [19], se muestra el esquema general de este módulo, el cuál se irá
explicando paso a paso durante este apartado.


Figura 8.1: Diagrama de bloques de la dinámica de un multirrotor


Para comprender el proceso, se comienza por el final hasta llegar al principio. Por
ello se comienza por la dinámica del sólido rígido. Tiene la denotación ”rígido” porque
no se va a considerar como un sólido deformable, lo que haría que aparecieran fuerzas
descentradas, concepto que queda fuera del alcance de esta memoria. Básicamente, en
este módulo se comienza desarrollando la dinámica del propio dron. Es decir, como
actúa cuando al sistema le entran unos valores de rotación de las hélices de referencia.


En la Figura 8.2 se puede observar como es el sistema general implementado en Simulink. Las revoluciones de cada rotor entran con un bloque tipo Step, y se introducen
al subsistema Cuadricoptero. Las salidas de este subsistema, como se puede observar,
son la posición, velocidad, los ángulos de Euler (Roll, Pitch, Yaw), y la velocidad angular del cuadricóptero en cada instante.


Figura 8.2: Módulo Cuadricoptero


Página 44 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Dentro de este subsistema, Figura 8.3, hay a su vez otro conjunto de subsistemas.
Comenzando desde delante hacia atrás se comienza con la dinámica del sólido rígido,
continuando con la generación de fuerzas y momentos, el modelo de propulsión y finalmente el controlador de los rotores.


Figura 8.3: Subsistema del bloque Cuadricoptero


En primer lugar, dentro del bloque del sólido rígido, Figura 8.4, se observa el
esquema general del mismo y como se relacionan las entradas y las salidas. Se observa
como se tiene en cuenta la densidad realimentando la altura. Con el bloque Interpreted
MATLAB Fcn, se llama a la función Dinamica, la cual puede observarse en el Anexo C.
Dentro del código puede observarse como se relacionan todas las variables involucradas.
Básicamente, haciendo uso de la masa, matriz de inercia y cambios de sistema de
referencia con matrices de giro, se calculan todas las variables de salida. En el Anexo
A se desarrollan las bases físicas de este sistema.


Página 45 de 162


Memoria _8. Resultados finales_


Figura 8.4: Subsistema de la dinámica del sólido rígido


En el módulo de Generación de Fuerzas y Momentos se obtienen las fuerzas y momentos totales en el dron, simplemente haciendo un sumatorio de las fuerzas en los 4
rotores y los torques generados conociendo la longitud de cada brazo, Anexo A. En el
Anexo C se muestra el código, dentro del bloque de la Figura 8.5.


Figura 8.5: Subsistema Generación de Fuerzas y Momentos


En el subsistema Modelo Propulsivo se calculan la tracción y potencia reales de
cada rotor para obtener las fuerzas y torques en cada uno de ellos, Anexo A. Para ello
se deben de proporcionar unos parámetros fijos de la aeronave, como el ángulo fijo de
la pala. Además, se introducen los ángulos de Euler para obtener la velocidad vertical
(en ejes cuerpo) del dron, y realimentar la densidad para obtener un resultado más
realista. En el Anexo C se muestra el código al que llama este módulo, y en la Figura


Página 46 de 162


Martín José Caro Sanz Trabajo Fin de Grado


8.6 se muestra el bloque que llama a esta función.


Figura 8.6: Subsistema del Modelo Propulsivo


En el módulo de Control de Actuadores el objetivo es, en función de los valores de
referencia de la rotación de cada pala, obtener un valor real aplicando un retraso de
0.04 segundos (Anexo B) respecto al valor de referencia y definir un valor de equilibrio
para cada rotor de forma que el dron siempre posea la tracción mínima para mantenerse estático (peso compensado con tracción total). En la Figura 8.7 se muestra el
interior de este bloque, el cual queda desarrollado en el Anexo B.


Página 47 de 162


Memoria _8. Resultados finales_


Figura 8.7: Subsistema del control de actuadores


A la hora de realizar la comprobación del módulo completo, se debe tener en cuenta un concepto mencionando en el párrafo anterior, que se trata de que las fuerzas se
compensen. Para ello cada hélice debe tener una velocidad de rotación idéntica a las
demás para que el dron se mantenga estático. Es decir, que se compensen las fuerzas
gravitatorias con las fuerzas de tracción de las 4 hélices. A la hora de proceder con
la comprobación se da como valor de referencia el valor necesario para que el cuadricóptero se mantenga estático en vuelo. Ejecutando el código para los gráficos de
la dinámica, Anexo C, se obtienen distintos resultados, pero los realmente necesarios
para comprobar que la aeronave se ha mantenido estática son la posición 3D, Figura
8.8, y los ángulos de Euler, Figura 8.9. Como se puede observar, el resultado es positivo.


Página 48 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.8: Resultado de la posición del bloque Cuadricoptero


Figura 8.9: Resultado de los ángulos de Euler del bloque Cuadricoptero


Página 49 de 162


Memoria _8. Resultados finales_

### **8.2.1. Módulo del Control FeedForward**


En este apartado se desarrolla uno de los módulos más importantes del simulador,
el bloque Control FeedForward. Dicho bloque se introduce justo antes del Modulo del
Cuadricóptero, y después de los valores de entrada, los cuales cambian a valores de
referencia de Tracción, Roll, Pitch y Yaw. Aunque en primera instancia parece que este
bloque no tiene realimentación, lo cierto es que posteriormente se añade para crear los
controladores, de forma que se realimentan la velocidad y los ángulos de Euler. En la
Figura 8.10 se observa la implementación de este módulo dentro de la herramienta.


Figura 8.10: Vista general del Modulo Controll FF


Dentro del bloque Control FF se encuentra el código ControlFF, cuyo bloque es el
mostrado en la Figura 8.11, desarrollado en el Anexo C. En él entran los valores de
referencia, y junto con los valores aerodinámicos de la pala (constantes) se calculan los
valores de la matriz M, que mediante unas ecuaciones que tienen en cuenta los valores
de referencia calcula la fuerza resultante de cada rotor. Con esta fuerza se calcula la

velocidad de rotación necesaria de cada rotor y se introducen como referencia en el
bloque Cuadricóptero. Todo queda desarrollado en el Anexo A.


Página 50 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.11: Subsistema Controll FF


Para validar este nuevo módulo, se debe dar un valor a la tracción igual al peso, es
decir, masa por gravedad. Para los ángulos de Euler se dará un valor de 0. De forma
que, de nuevo, el cuadricóptero debería quedar estático.


Como se puede comprobar en la Figura 8.12 y en la Figura 8.13, los resultados
son de nuevo positivos. No se contemplan otro tipo de comprobaciones porque no son
necesarias, únicamente con mantenerlo estático es suficiente. Si se dieran otros valores,
por ejemplo 90° en el Yaw, se observaría como el cuadricóptero se descontrola en las
demás variables al no estar controlada ninguna de ellas.


Figura 8.12: Resultado de la posición del bloque Control FF


Página 51 de 162


Memoria _8. Resultados finales_


Figura 8.13: Resultado de los ángulos de Euler del bloque Control FF


Página 52 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **8.2.2. Módulo Estabilizador**


En esta nueva actualización del simulador se añade el bloque estabilizador de los
ángulos de Euler, por lo que se realimentan dichos ángulos constantemente. Esto se
realiza para llevar a cabo el control, que no es más que un PID. En la Figura [8.14] se
puede ver el esquema general de este módulo.


Figura 8.14: Vista general del bloque Estabilizador


Para llevar a cabo el controlador, se proporcionan los ángulos de referencia y los
ángulos en ese instante, y se devuelve el error, que entra en un controlador PID, desarrollado en el Anexo B. El Pitch y el Roll tienen la misma dinámica al ser simétricos,
y al ser la inercia el doble en el eje Z, el controlador del Yaw simplemente se multiplica por 2, en la Figura 8.15 se puede observar la implementación del bloque completo.


Página 53 de 162


Memoria _8. Resultados finales_


Figura 8.15: Subsistema del Controlador Estabilizador


Para comprobar el funcionamiento, de nuevo el empuje vuelve a ser equivalente
al peso, y los ángulos de Euler vuelven a ser cero. En la Figura 8.16 se muestran los
resultados de la posición, y en la Figura 8.17 los de Euler.


Figura 8.16: Resultado de la posición del bloque Estabilizador


Página 54 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.17: Resultado de los ángulos de Euler del bloque Estabilizador


Una comprobación adicional para probar los controladores es darle un valor distinto
a algún ángulo de Euler. Dándole un valor de 1 radián al Yaw, se puede observar en
la Figura 8.18 cómo el cuadricóptero se adapta al Yaw de referencia, y en la Figura
8.19, como varía algo la altura en Z al no estar controlada.


Figura 8.18: Resultado de los ángulos de Euler del bloque Estabilizador con Yaw = 1


Página 55 de 162


Memoria _8. Resultados finales_


Figura 8.19: Resultado de la posición del bloque Estabilizador con Yaw = 1


Página 56 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **8.2.3. Módulo del Controlador en Z**


En este apartado se incluye el controlador en Z, que tiene un procedimiento muy
similar al de los ángulos. En este caso, la entrada del empuje cambia por una altura
de referencia, que se da en ejes topocéntricos, es decir, que el punto de referencia es
donde comienza la aeronave, siendo la altura 0 en el punto del contacto con el suelo.
En la Figura 8.20 se muestra el esquema general de este nuevo sistema.


Figura 8.20: Vista general del bloque Controlador en Z


En cuanto al proceso de control, en primer lugar, se realimentan tanto la posición
como los ángulos de Euler. El procedimiento es similar al control estabilizador, pues
se da una entrada de referencia de la altura deseada junto con la altura en ese instante
(que se mediría, por ejemplo, con un altímetro). La diferencia en este control es que
la aeronave, indistintamente del movimiento, siempre debe quedarse a la altura de
referencia, es por ello que se le suma un valor equivalente al peso. Finalmente entra
en la función Fz, que simplemente calcula el empuje necesario para que, teniendo en
cuenta la inclinación del cuadricóptero, este se mantenga estático, Anexo B . La implementación puede observarse en la Figura 8.21.


Página 57 de 162


Memoria _8. Resultados finales_


Figura 8.21: Subsistema Controlador Z


Para la comprobación de este módulo se realiza la última del apartado anterior,
debido a que el dron ahora sí debe mantenerse a la altura deseada. Se da un valor de
referencia del Yaw pero ahora con un valor en Z de referencia. En la Figura 8.22 se
observa como la Z ahora sí que se mantiene prácticamente constante al estar controlada, y en la Figura 8.23 como se adapta de nuevo al Yaw.


Figura 8.22: Resultado de la posición del bloque Controlador en Z


Página 58 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.23: Resultado de los ángulos de Euler del bloque Controlador en Z


Página 59 de 162


Memoria _8. Resultados finales_

### 8.2.4. Módulo del Controlador XY Z


En este apartado se añaden los controladores para los ejes _X_ e _Y_, que por simetría
son idénticos, al igual que el Pitch y el Roll. En la Figura 8.24 se puede mostrar el
nuevo esquema general del sistema.


Figura 8.24: Vista general del bloque Controlador en _XY Z_


Para realizar el controlador se realiza un procedimiento muy similar al de los controladores de los ángulos. Cabe aquí mencionar un concepto desarrollado en el Anexo
B, y es que los controladores en un dron son de tipo cascada, esto quiere decir que,
en primer lugar, se hace un controlador a bajo nivel de los rotores (que tienen un
pequeño desfase), después, de los ángulos de Euler que dependen de estos, y finalmente de la posición, que depende de los ángulos de Euler. Es por ello que la posición
es la variable más lenta de controlar, puedes depende de todo lo demás. Esto se ve
reflejado en la función de transferencia, al cual se le van añadiendo elementos en cada
etapa que simulan el retraso de la respuesta. En la Figura 8.25 se muestra el sistema
implementado.


Página 60 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.25: Subsistema del Controlador _XY_


Para la validación de este módulo se da un valor _Z_ de referencia igual a cero, una
posición final tanto en X como en Y igual a 1, y Yaw nulo. Como se puede observar,
en la Figura 8.26, las posiciones fluctúan un poco, pero llegan a su valor de referencia. Esto se debe al conflicto de tener varios PID en el modelo. Aun así, los resultados
son óptimos. En la Figura 8.27, se puede apreciar como el Yaw se mantiene igual a cero.


Página 61 de 162


Memoria _8. Resultados finales_


Figura 8.26: Resultado de la posición del bloque Controlador en _XY Z_


Figura 8.27: Resultado de los Ángulos de Euler del bloque Controlador en _XY Z_


Página 62 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **8.2.5. Módulo Trayectoria**


En este último apartado se añade el bloque de la trayectoria, del que salen los
valores de referencia para X, Y, Z y Yaw. En el Anexo C se muestra el código de la
trayectoria. En él, se definen los parámetros necesarios, como la velocidad, que debe
ser constante, y los valores de la X, Y, Z y Yaw de referencia. El cálculo se hace con el
tiempo, al no haber viento, no es necesario realimentar la posición, la cual se haría con
un GPS. Así que conociendo la velocidad y tiempo se puede obtener la distancia. En la
Figura 8.28 se muestra el esquema general de este módulo, y en la Figura 8.29 lo que
hay dentro de este, que es simplemente el bloque que llama a la función Trayectoria.


Figura 8.28: Vista general del Modulo Trayectoria


Figura 8.29: Vista general del bloque Trayectoria


Página 63 de 162


Memoria _8. Resultados finales_


La comprobación de este bloque es prácticamente idéntica al anterior, por lo que
para darle cierta complejidad se ha optado por definir una trayectoria helicoidal de la
forma:


_X_ _ref_ = _R ·_ cos( _ω · t_ ) _−_ _R_ (8.1)


_Y_ _ref_ = _R ·_ sin( _ω · t_ ) (8.2)


_Z_ _ref_ = _V · t_ (8.3)


_Y aw_ _ref_ = 0 (8.4)


Los valores de los parámetros son:


_ω_ = 0.1 rad


_V_ = 1 m/s


_R_ = 5 m


En la Figura 8.30 se puede observa como la curva se adapta perfectamente a la
trayectoria. Y en la Figura 8.31 como se adaptan el Roll y el Pitch a la trayectoria
generada, y como el Yaw se mantiene a prácticamente 0 en todo el recorrido.


Figura 8.30: Trayectoria helicoidal


Página 64 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.31: Ángulos de Euler de la trayectoria helicoidal


Página 65 de 162


Memoria _8. Resultados finales_

## **8.3. Trayectorias**


En esta sección se presentarán los resultados obtenidos a través de la implementación de todos los componentes de la herramienta desarrollada. El enfoque principal
será generar y simular una trayectoria específica que recorra la parte superior de la
Escuela Superior de Ingeniería (ESI), con el propósito de realizar un reconocimiento
estructural.


Durante la simulación se recopilarán datos relevantes, como la altitud, la velocidad,
la orientación y la posición del cuadricóptero en cada punto de la trayectoria. Estos
datos se utilizarán para analizar el desempeño del sistema, la estabilidad del vuelo y
la precisión en la ejecución de la trayectoria planificada.


La generación de la trayectoria específica y su posterior simulación proporcionarán
resultados concretos que permitirán evaluar la eficacia de la herramienta desarrollada.
Se podrán realizar comparaciones entre la trayectoria planificada y la trayectoria simulada, identificando posibles desviaciones.


Para el cálculo de la trayectoria se ha usado el software UgCS [23]. Simplemente se
han definido los waypoints y se ha medido cada distancia con el software para hacer la
simulación. En la Figura 8.32 se muestra la misión diseñada en el software, donde se
observa claramente desde donde comienza la operación y donde acaba. Las distancias
recopiladas se muestran en la Tabla 8.1:


Página 66 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.32: Trayectoria en UgCS sobre el tejado de la ESI


Página 67 de 162


Memoria _8. Resultados finales_


Distancia del waypoint 1 al waypoint 2 100 m


Distancia del waypoint 2 al waypoint 3 40 m


Distancia del waypoint 3 al waypoint 4 100 m


Distancia del waypoint 4 al waypoint 5 40 m


Distancia del waypoint 5 al waypoint 6 100 m


Distancia del waypoint 6 al waypoint 7 20 m


Distancia del waypoint 7 al waypoint 8 140 m


Distancia del waypoint 8 al waypoint 9 100 m


Distancia del waypoint 9 al waypoint 10 20 m


Distancia del waypoint 10 al waypoint 11 80 m


Distancia del waypoint 11 al waypoint 12 20 m


Distancia del waypoint 12 al waypoint 13 (waypoint 1) 80 m


Tabla 8.1: Longitud entre cada waypoint


En cambio, para la altura no se tiene un valor determinado, pues con esta aplicación no se ha llegado a hacer un modelo topográfico. Aun así, como la misión se
pretende que comience desde el mismo techo, se supone una altura de 5 metros, más
que suficiente para tener una resolución decente con un dron de pequeño tamaño.


El vuelo de reconocimiento suele hacerse a una velocidad lenta, por lo que se ha
estimado en 1 m/s. De esta manera se asegura que el vídeo o las fotos tengan una
calidad muy decente.


En cuanto a la simulación, se genera el script con los valores de referencia de la trayectoria de cada segmento. De forma que conociendo la velocidad a la que se desplaza
el cuadricóptero y la distancia que va a recorrer en cada segmento, se puede determinar el tiempo total que tardaría en recorrer la trayectoria. El código se muestra en el
Anexo C.


En cuanto a los resultados, se pueden sacar algunas conclusiones. En primer lugar,
en la Figura 8.33, se muestra la trayectoria en 3D. En naranja, los valores de referencia,
en azul, la trayectoria desarrollada por el dron. Se puede observar como este se ajusta
de forma decente a la misma, pero presenta ciertas desviaciones. Esto se debe a que,


Página 68 de 162


Martín José Caro Sanz Trabajo Fin de Grado


como se mencionó anteriormente, al tener más de un PID en el control estos crean
conflictos entre sí y generan ciertas desviaciones.


Figura 8.33: Resultado de la posición de la trayectoria definida


Otro aspecto a mencionar serían los ángulos de Euler, mostrados en la Figura 8.34.
Aquí se pueden ver como en cada cambio de segmento se realizan los giros, y como el
Yaw se mantiene prácticamente a cero durante toda la simulación.


Página 69 de 162


Memoria _8. Resultados finales_


Figura 8.34: Resultado de los ángulos de Euler de la trayectoria definida


Finalmente se presta atención al empuje, en la Figura 8.35, donde puede observarse
como se incrementa cuando efectúa la subida, mientras que durante todo el recorrido
permanece entre unos límites más bajos.


Página 70 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.35: Resultado del empuje de la trayectoria definida


Página 71 de 162


Memoria _8. Resultados finales_

## **8.4. Variación de parámetros**


En esta sección se llevarán a cabo una serie de trayectorias con el objetivo de explorar y analizar el efecto de la variación de parámetros físicos específicos de un dron.
Se realizará una trayectoria, manteniendo constantes todos los parámetros mientras se
varía uno de los siguientes: la masa (ubicada de forma puntual en el centro), el radio
de las hélices, o el brazo.


Posteriormente, se ejecutará una trayectoria en la que se mantendrá una velocidad
constante, combinando una fase de ascenso, seguida de un desplazamiento en el eje _X_
y luego en el eje _Y_ . Este conjunto de movimientos permitirá evaluar el comportamiento
y rendimiento del dron en una situación más compleja y representativa.


En esta etapa del proyecto, se mantendrán los controladores existentes sin modificaciones, ya que el enfoque principal se centra en evaluar el impacto de cambios físicos
específicos, una vez que los controladores ya han sido implementados en la placa base
del dron. El objetivo es observar cómo afectaría cada cambio físico individual en el
comportamiento general del dron, sin intervenir en los algoritmos de control ya establecidos. Esto permitirá analizar el desempeño del dron ante diferentes configuraciones
físicas y comprender mejor su respuesta en diversas situaciones.


En este contexto, se realizarán 4 simulaciones. En la primera, con los datos de
diseño. En la segunda se variará la masa, que pasará de 660 gramos a 0.793 gramos al
sumarle el peso de una GoPro Hero 11 Mini [35]. En la tercera solo se variará el radio,
de 0.1 m a 0.09 m. En la cuarta se variará el brazo, que en vez de valor 0.18 m medirá

0.36 m.


En todas se ascenderá 5 metros, se avanzará en X 5 metros, y otros 5 en Y.

### **8.4.1. Primera simulación**


En esta primera simulación se muestran los resultados para una operación sin
ningún tipo de cambio físico. Es decir, para una misión para la que el dron esta
adaptado. En la Figura 8.36 y en la Figura 8.37 se puede observar que la trayectoria
que sigue el dron es bastante cercana la de referencia.


Página 72 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.36: Gráfica 3D de la trayectoria del dron de la primera simulación


Página 73 de 162


Memoria _8. Resultados finales_


Figura 8.37: Gráficas 2D de la trayectoria del dron de la primera simulación


Hay ciertas imprecisiones debido posiblemente al retardo de los rotores y a que se
trata de un PID, el cual podría modificarse para adaptarse mejor aun a la trayectoria.

### **8.4.2. Segunda simulación**


En la segunda simulación, al variar la masa la trayectoria sufre ligeros cambios,
como se puede apreciar en la Figura 8.38 y la Figura 8.39. Esto es debido a que los
controladores están todos diseñados principalmente en función del peso, la masa y la
inercia, parámetros que están completamente ligados.


Sobre todo el dron no es capaz de seguir fielmente la referencia en Z, debido a que
el punto de equilibrio para el controlador está diseñado para 660 gramos.


Página 74 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.38: Gráfica 3D de la trayectoria del dron de la segunda simulación


Página 75 de 162


Memoria _8. Resultados finales_


Figura 8.39: Gráficas 2D de la trayectoria del dron de la segunda simulación


Aun así, tras los resultados se podría decir que se podría hacer un vuelo con cierta
carga útil.

### **8.4.3. Tercera simulación**


En la tercera simulación, al variar el radio de las hélices, puede verse como el dron
se adapta a la trayectoria en el eje X y en el Y, pero no en el Z. Esto se puede observar
en la Figura 8.40 y en la Figura 8.41.


Página 76 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.40: Gráfica 3D de la trayectoria del dron de la tercera simulación


Página 77 de 162


Memoria _8. Resultados finales_


Figura 8.41: Gráficas 2D de la trayectoria del dron de la tercera simulación

### **8.4.4. Cuarta simulación**


Finalmente, en la última simulación, al variar el brazo del dron no se llega a distinguir la trayectoria de la primera simulación. Esto se puede ver en la Figura 8.42 y
en la Figura 8.43.


Página 78 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura 8.42: Gráfica 3D de la trayectoria del dron de la cuarta simulación


Página 79 de 162


Memoria _8. Resultados finales_


Figura 8.43: Gráfica 2D de la trayectoria del dron de la cuarta simulación

### **8.4.5. Conclusiones finales**


Como conclusión principal se observa que, bajo ciertos cambios, la aeronave no es
capaz de seguir del todo la trayectoria. Es por eso que es importante ser capaz de
actualizar los controladores antes de implementarlos en la placa base del dron, si no
podrían incluso ocasionarse ciertos incidentes.


Es por ello que ha de concluirse también que aunque el sistema este separado en
módulos es importante que cumplan cierta relación entre ellos, y que los valores de
entrada y salida deben ser valores con sentido y adaptados al problema.


Como última conclusión se podría comentar que es importante hacer un estudio
previo y seleccionar bien los parámetros del dron a simular, pues si algún parámetro
se saliese de los límites podrían llegar a obtenerse resultados incongruentes.


Página 80 de 162


Martín José Caro Sanz Trabajo Fin de Grado

## **8.5. Trabajos futuros**


Durante el desarrollo de este proyecto, se han aplicado diversas simplificaciones
con el fin de abordar de manera más manejable el problema planteado. Estas simplificaciones han permitido facilitar el análisis y el diseño del software, así como reducir
el coste computacional que supondría no hacer algunas de ellas. Sin embargo, en futuras etapas, se podría considerar la eliminación de algunas de estas simplificaciones
para lograr una mayor fidelidad en la simulación y hacer el software aun más realista.
Esto implicaría abordar aspectos como el efecto del viento y el efecto suelo, entre otros.


También sería posible crear un software más genérico a partir de este, que permita
la incorporación de configuraciones de múltiples rotores, variaciones en el peso por
combustible, o la adaptación a diferentes geometrías.


Además, para poner a prueba la funcionalidad del software desarrollado, se propone
la implementación en una placa base o un Arduino mediante un código de programación adecuado. En este sentido, C++ se presenta como uno de los lenguajes de programación más utilizados para este propósito. La adopción de este enfoque permitiría
llevar a cabo vuelos prácticos y evaluar el rendimiento del sistema en un entorno real.
De esta forma se podría complementar el enfoque basado en MATLAB y Simulink
utilizado en las simulaciones previas. Esto facilitaría la transición del desarrollo teórico a una implementación práctica, brindando una mayor oportunidad para validar y
mejorar el funcionamiento del software.


Finalmente se podría desarrollar un sistema completo que consta de un generador
de Waypoints, un sistema de guiado y un receptor GPS. Este sistema permitiría que
la aeronave se adapte y siga planes de vuelo predefinidos de manera autónoma. El
generador de Waypoints sería responsable de crear una secuencia de puntos de referencia en el espacio, que servirían como hitos a seguir durante el vuelo. El sistema de
guiado utilizaría estos puntos para controlar la trayectoria de la aeronave en tiempo
real, ajustando sus movimientos y orientación para cumplir con la ruta planificada.
Además, el receptor GPS proporcionaría datos precisos de posición y velocidad, permitiendo una navegación precisa y confiable. Este enfoque mejoraría la precisión de
vuelo, aumentaría la eficiencia y seguridad de las operaciones aéreas, y abriría la puerta
a la implementación de vuelos autónomos y automatizados en diversas aplicaciones.


Página 81 de 162


# **Capítulo 9** **Planificación**

El proyecto ha sido organizado de manera que pueda completarse en un período
de 3 meses, con un total de 480 horas de trabajo dedicadas por el técnico. Se seguirá
una jornada laboral de 8 horas al día, durante 5 días a la semana. A continuación se
detalla la lista de actividades a realizar, junto con el tiempo estimado asignado a cada

una:


1. **Investigación sobre la temática:** Se realizaría una investigación exhaustiva
sobre los simuladores de drones, incluyendo estudios académicos, publicaciones
científicas y tecnológicas, así como la revisión de herramientas y software disponibles en el mercado.


2. **Estudio de las capacidades del software:** Tiene como objetivo principal
recopilar información relevante para seleccionar el dron adecuado como base para
el proyecto. Se prioriza la búsqueda de los parámetros físicos y aerodinámicos
necesarios para desarrollar la herramienta.


3. **Diseño preliminar:** Antes de llegar al diseño final de la dinámica, se podría
realizar un diseño preliminar del simulador aerodinámico. Esto implicaría la creación de un esquema general de las ecuaciones y modelos a implementar, así como
la identificación de los componentes y variables clave a considerar.


4. **Estudio de mercado:** Se analizaría el panorama actual de los simuladores
de drones, identificando las tendencias, características y requerimientos más demandados por los usuarios. Esto permitiría obtener información relevante para
el diseño y desarrollo del simulador aerodinámico.


5. **Diseño, implementación, y comprobación de la dinámica del cuadricóp-**
**tero:** Se enfoca en desarrollar y poner en práctica el modelo de comportamiento
y movimiento del dron. Esto implica diseñar los algoritmos y las ecuaciones que
describen su dinámica, implementarlos en el software o simulador correspondiente, y realizar pruebas exhaustivas para verificar su precisión y eficacia.


Página 83 de 162


Memoria _9. Planificación_


6. **Diseño, implementación, y comprobación del bloque de fuerza:** Se centra
en desarrollar y poner en práctica el componente del sistema que calcula y simula
las fuerzas que actúan sobre el cuadricóptero. Esto implica diseñar las ecuaciones
y algoritmos necesarios para determinar las fuerzas aerodinámicas, la gravedad,
y otras fuerzas relevantes.


7. **Diseño, implementación, y comprobación del bloque de torque:** Se enfoca en desarrollar y poner en práctica el componente del sistema que calcula
y simula los momentos de torsión o torque que actúan sobre el cuadricóptero.
Esto implica diseñar las ecuaciones y algoritmos necesarios para determinar los
momentos generados por los motores, las fuerzas de reacción, la inercia y otros
factores relevantes.


8. **Diseño, implementación, y comprobación del bloque de potencia:** Se
centra en desarrollar y validar el componente del sistema que calcula y simula la
potencia necesaria para el funcionamiento del cuadricóptero. Esto implica diseñar
las ecuaciones y algoritmos pertinentes para determinar la potencia requerida
por los motores en función de diferentes variables, como la carga, la velocidad,
la altitud, entre otras.


9. **Diseño, implementación, y comprobación del controlador en Z:** Se enfoca en desarrollar y validar el componente del sistema que se encarga de controlar
la altitud del cuadricóptero. Se diseñará un algoritmo de control adecuado que
permita mantener una altitud deseada y responder a cambios en la misma. Se
definirán las estrategias de control y se establecerán los parámetros correspondientes, como la ganancias. Luego, se implementa el controlador en el software
o simulador utilizado, teniendo en cuenta la retroalimentación de la información
del sensor de altitud.


10. **Diseño, implementación, y comprobación de los controladores de los**
**ángulos de Euler:** Se centra en desarrollar y validar los componentes del sistema
encargados de controlar los movimientos de balanceo, cabeceo y guiñada del
cuadricóptero. Siendo el controlador del balanceo y cabeceo idénticos, al ser
un problema simétrico. Estos dependen en primer lugar de la respuesta de los
rotores. Se retroalimentan con la información de los sensores de orientación del

cuadricóptero.


11. **Diseño, implementación, y comprobación de los controladores en X**
**e Y:** Esta fase se centra en el diseño, implementación y comprobación de los
controladores que se encargan de los movimientos en el eje horizontal (X e Y) del
cuadricóptero. Estos controladores son responsables de mantener la estabilidad
y controlar el desplazamiento lateral y longitudinal del vehículo.


Página 84 de 162


Martín José Caro Sanz Trabajo Fin de Grado


12. **Diseño, implementación, y comprobación del bloque de trayectorias:**
En esta fase se pretende dar enfoque al diseño, implementación y comprobación
del bloque de trayectorias del cuadricóptero. Durante el diseño, se definen las
estrategias y algoritmos necesarios para generar y representar las trayectorias
deseadas. Esto implica considerar parámetros como la velocidad, curvatura y
puntos de referencia a lo largo de la trayectoria. Además, se tienen en cuenta
las restricciones y características del cuadricóptero para que la trayectoria sea
factible y realizable.


13. **Simulación de la trayectoria definida:** el objetivo es demostrar los resultados
obtenidos mediante la implementación de todos los componentes de la herramienta. En particular, se busca generar una trayectoria específica que recorra la parte
superior de la Escuela Superior de Ingeniería y realice un reconocimiento estructural. Para ello se define una trayectoria con el Software de UgCS y se simulará
con la herramienta.


14. **Revisión general y mejoras de la herramienta:** El objetivo principal de esta
etapa es identificar posibles deficiencias, errores o áreas de mejora en el sistema.
Se analizan los resultados obtenidos en las etapas anteriores, se comparan con los
objetivos establecidos y se buscan oportunidades para optimizar el rendimiento, la eficiencia o la precisión de la herramienta. Durante la revisión general, se
pueden realizar ajustes en los algoritmos de control para mejorar la estabilidad,
la respuesta en tiempo real o la precisión de los movimientos del cuadricóptero.
También se pueden realizar modificaciones en los bloques de simulación para optimizar el rendimiento o agregar funcionalidades adicionales. Además, se pueden
considerar mejoras en la interfaz de usuario, la documentación explicativa, la
visualización de resultados y otros aspectos relacionados con la usabilidad y la
experiencia del usuario.


15. **Variación de parámetros:** El propósito principal de esta tarea es evaluar cómo
cambios específicos en los valores de los parámetros afectan el comportamiento
del sistema.


16. **Documento explicativo:** Se refiere a la elaboración de un documento detallado que describe el funcionamiento, la metodología y los resultados obtenidos
durante el desarrollo del proyecto. Este documento tiene como objetivo principal
proporcionar una explicación clara y completa de la herramienta desarrollada,
su implementación y sus capacidades.


17. **Entrega del trabajo:** Se refiere al momento en el que se finaliza y se entrega
oficialmente el proyecto desarrollado. Implica verificar la completitud y calidad
del trabajo realizado, organizar los materiales necesarios y seguir los procedimientos establecidos. La entrega puede incluir una presentación formal, reunión


Página 85 de 162


Memoria _9. Planificación_


con los responsables y la obtención de la conformidad del proyecto por parte de
los involucrados.


**Tarea** **Duración (horas)**


Investigación sobre la temática 80


Estudio de las capacidades del software 24


Diseño preliminar 48


Estudio de mercado 48


Dinámica del cuadricóptero 48


Bloque de fuerzas 24


Bloque de torque 24


Bloque de potencia 24


Controlador en Z 16


Controladores RPY 16


Controladores en X e Y 16


Bloque de trayectorias 8


Simulación de la trayectoria definida 8


Revisión general y mejoras 8


Variación de parámetros 16


Documento explicativo 64


Entrega del trabajo 8


Tabla 9.1: Duración de las actividades definidas


A continuación se muestra la planificación del proyecto implementada en un diagrama de Gantt.


Página 86 de 162


# **Capítulo 10** **Orden de prioridad entre los** **documentos básicos**

A continuación se presenta el orden de prioridad de los documentos básicos de este
proyecto:


Memoria


Anexos


Presupuesto


Pliego de condiciones


Página 89 de 162


# **Documento III** **Anexos**

Página 91 de 162


# **Índice de Anexos**

**Índice de Anexos** **93**


**A. Marco teórico** **95**

A.1. Dinámica del sólido rígido . . . . . . . . . . . . . . . . . . . . . . . . . 98
A.1.1. Velocidad lineal . . . . . . . . . . . . . . . . . . . . . . . . . . . 98

A.1.2. Aceleración lineal . . . . . . . . . . . . . . . . . . . . . . . . . . 98

A.1.3. Aceleración angular . . . . . . . . . . . . . . . . . . . . . . . . . 99
A.1.4. Derivadas de los ángulos de Euler . . . . . . . . . . . . . . . . . 100
A.1.5. Generación de Fuerzas y Momentos . . . . . . . . . . . . . . . . 101
A.1.6. Modelo Propulsivo . . . . . . . . . . . . . . . . . . . . . . . . . 101
A.1.7. Control de actuadores . . . . . . . . . . . . . . . . . . . . . . . 102

A.2. Control FeedForward . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102


A.2.1. Calculo de parámetro _prop_ . . . . . . . . . . . . . . . . . . . . . 103
A.3. Controlador de RP . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104

A.4. Fz . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105

A.5. Fxy . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106
A.6. Trayectoria . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106
A.7. Gráficos . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107


**B. Controladores** **109**

B.1. Controlador de la velocidad angular . . . . . . . . . . . . . . . . . . . . 110
B.2. Controlador de los ángulos de Euler . . . . . . . . . . . . . . . . . . . . 112
B.3. Controlador de la altura . . . . . . . . . . . . . . . . . . . . . . . . . . 116

B.4. Controlador de la posición . . . . . . . . . . . . . . . . . . . . . . . . . 117


**C. Funciones de la herramienta** **119**

C.1. Códigos de programación . . . . . . . . . . . . . . . . . . . . . . . . . . 119

C.1.1. Dinamica . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119

C.1.2. Fuerzas y Momentos . . . . . . . . . . . . . . . . . . . . . . . . 122
C.1.3. Modelo Propulsivo . . . . . . . . . . . . . . . . . . . . . . . . . 124
C.1.4. Control FeedForward . . . . . . . . . . . . . . . . . . . . . . . . 126

C.1.5. Controlador de Z . . . . . . . . . . . . . . . . . . . . . . . . . . 128


Página 93 de 162


Anexos _Índice de Anexos_


C.1.6. Controlador de XY . . . . . . . . . . . . . . . . . . . . . . . . . 129

C.1.7. Trayectoria . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130
C.1.8. Gráficos Dinámica . . . . . . . . . . . . . . . . . . . . . . . . . 131
C.1.9. Gráficos Control FF . . . . . . . . . . . . . . . . . . . . . . . . 133
C.1.10.Gráficos Estabilizador . . . . . . . . . . . . . . . . . . . . . . . 135
C.1.11.Gráficos Controlador Z . . . . . . . . . . . . . . . . . . . . . . . 137
C.1.12.Gráficos Controlador XYZ . . . . . . . . . . . . . . . . . . . . . 139
C.1.13.Gráficos Trayectoria ESI . . . . . . . . . . . . . . . . . . . . . . 141
C.1.14.Trayectoria ESI . . . . . . . . . . . . . . . . . . . . . . . . . . . 143


Página 94 de 162


# **Anexo A** **Marco teórico**

En este Anexo se van a desarrollar en profundidad todos y cada uno de los módulos
realizados para llevar a cabo el desarrollo completo de la herramienta.


En este contexto, se ve apropiado dedicar una introducción al elemento más característico de un dron, el sistema de propulsión. Con este sistema, el dron consigue
relacionarse con el aire mediante la tercera Ley de Newton, acción-reacción. Es la fuerza que hace que este pueda subir, bajar, y girar, y se hace contra el viento [26].


El sistema de propulsión se ve afectado por distintas variables, como la tracción
de las hélices, el torque, la velocidad de subida, la densidad del aire, la actitud de la
aeronave, entre otras. Aunque definitivamente las variables más determinantes son la
tracción y el torque, los cuales está relacionado también con la potencia. Estas variables definirán las bases de la física de todo el problema, es por ello que se dan como
pretexto al desarrollo de cada módulo.


Para realizar el estudio físico de una pala, se puede hacer mediante ecuaciones
ideales y ecuaciones reales, es decir, más precisas. Las ecuaciones ideales solo tienen en
cuenta tres parámetros, que son _b_, _K_ _τ_, y Ω. Esto realmente queda lejos de la realidad.
Es por ello que en este trabajo se van a usar las ecuaciones reales. Aun así, se muestra
el empuje y el torque definidos mediante las ecuaciones ideales [27]:


_F_ _Z_ = _b_ Ω [2] (A.1)


_τ_ _Z_ = _K_ _τ_ Ω [2] (A.2)


Para llegar a las ecuaciones reales es necesario acudir a la Teoría de Cantidad de
Movimiento [28] y a la Teoría del Elemento Pala [20]. En el cual se asume que la pala se
comporta como un perfil en dos dimensiones, sin interacciones de las demás secciones,


Página 95 de 162


Anexos _A. Marco teórico_


en la que se genera una velocidad inducida, se asumen palas rígidas, no deformables,
sin ningún tipo de flapping o lagging, en la que se tienen en cuenta la geometría de
la pala, coeficientes aerodinámicos, y distribuciones locales de la velocidad inducida.
Aplicando todo ello se llega a 3 ecuaciones:




[1] _R_

2 _[ρ]_ [Ω] [2] _[b]_ � 0



_T_ = [1]



_c_ ( _r_ ) _r_ [2] _C_ _l_ ( _r_ ) _dr_ (A.3)
0




[1] _R_

2 _[ρ]_ [Ω] [3] _[b]_ � 0



_v_ _i_ ( _r_ )

_C_ _l_ ( _r_ ) + _C_ _d_ ( _r_ ) _r_ [3] _dr_ (A.4)
Ω _r_
�



_P_ = [1]



_V_ _c_ + _v_ _i_ ( _r_ )
_c_ ( _r_ )
0 � Ω _r_



_Q_ = _[P]_ (A.5)

Ω



Cabe aquí definir la velocidad inducida y la relación que hay entre esta, el empuje y
la potencia inducida, que es la necesaria para generar empuje [29]. Cuando se realiza un
movimiento de subida, el aire perpendicular que pasa por la hélice posee una velocidad
y adquiere una velocidad inducida en el mismo sentido. La potencia inducida no es
más que el empuje multiplicado por dicha velocidad inducida:


_P_ _i_ = _Tv_ _i_ (A.6)


Además, la potencia que hace que el rotor puede moverse (desplazarse) a una
velocidad _V_ _c_ se relaciona con el empuje de la forma:


_P_ _c_ = _TV_ _c_ (A.7)


Es por ello que la potencia total necesaria para generar empuje y subir queda como:


_P_ = _T_ ( _V_ _c_ + _v_ _i_ ) (A.8)


Después de haber introducido la velocidad inducida y asumiendo las consideraciones expuestas a continuación, se procede al calculo final del empuje y de la potencia
en vuelo vertical:


Aerodinámica linear
_C_ _l_ ( _r_ ) = _C_ _l_ _α_ _α_ ( _r_ ) (A.9)


Cuerda constante
_c_ ( _r_ ) = _constante_ (A.10)


Ángulo de paso constante


_θ_ ( _r_ ) = _θ_ 0 = _constante_ (A.11)


Página 96 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Flujo constante
_v_ _i_ ( _r_ ) = _constante_ (A.12)


El empuje queda como:




[1] _R_

2 _[ρ]_ [Ω] [2] _[b]_ � 0



_θ_ 0
� 3



(A.13)
�



_T_ = [1]



_cr_ [2] _C_ _l_ _α_
0



2Ω _R_



_θ_ 0 _−_ _[V]_ _[c]_ [ +] _[ v]_ _[i]_

Ω _r_

�



_dr_ = [1]

2 _[ρ]_ [Ω] [2] _[R]_ [3] _[bcC]_ _[l]_ _[α]_

�



_dr_ = [1]

2

�



0

3 _[−]_ _[V]_ 2Ω _[c]_ [ +] _R_ _[ v]_ _[i]_



Considerando la velocidad inducida como resultado de la cantidad de movimiento:



_v_ _i_ = _−_ _[V]_ _[c]_

2 [+]



�



_V_ _c_ [2] _T_ (A.14)
4 [+] 2 _ρA_



El empuje queda como:



~~�~~





(A.15)




~~�~~ ~~[�]~~ [2]



_−_ _[λ]_ _c_ [2]
2



_T_ = _ρA_ (Ω _R_ ) [2]


Siendo _k_ y _λ_ _c_ :







8

 _[k]_ [2]



4

_c_

~~�~~ 3 _[θ]_ [0] [ +] _[ λ]_ _k_ [2] _[−]_ _[λ]_ _[c]_



4
~~�~~ 3



8



_−_
1 +

�



�



1 + [4]



_k_



_k_ = _[bcC]_ _[l]_ _[α]_ (A.16)

4 _πR_



_λ_ _c_ = _V_ _c_ (A.17)
(Ω _R_ )


Adicionalmente, definiendo la resistencia _C_ _d_ 0 de la pala al 70 % de la misma se
obtiene la potencia [20]:




[1] _R_

2 _[ρ]_ [Ω] [3] _[b]_ � 0



+ _C_ _d_ 0
�



_r_ [3] _dr_ (A.18)
�



_P_ = [1]



_V_ _c_ + _v_ _i_
_c_
0 � Ω _r_



Ω _r_ _C_ _l_ _α_



_θ_ 0 _−_ _[V]_ _[c]_ [ +] _[ v]_ _[i]_

Ω _r_

�



Considerando la velocidad inducida definida anteriormente como resultado de la
cantidad de movimiento, la potencia queda como:



�



_P_ = _T_



1
2 _[V]_ _[c]_ [ +]
�



~~�~~



1 _T_
4 _[V]_ _c_ [ 2] [+] 2 _ρA_



+ [1] (A.19)

8 _[ρ]_ [Ω] [3] _[R]_ [4] _[bcC]_ _[d]_ [0]



Y finalmente el torque como:



_Q_ = _[P]_ (A.20)

Ω [;]


Página 97 de 162


Anexos _A. Marco teórico_

## **A.1. Dinámica del sólido rígido**


De este módulo salen las variables de posición, velocidad lineal, actitud, y de velocidad angular. Para ello simplemente se integran y se introducen en el código Dinamica,
y tras una serie de cálculos, que se detallarán a continuación, se obtienen la velocidad
lineal, la aceleración lineal, la derivada de los ángulos de Euler, y la aceleración angular. Cabe mencionar que se realimenta también _ρ_, que obedece al modelo de atmósfera
teórica ISA [19].

### **A.1.1. Velocidad lineal**


Para calcular la velocidad lineal simplemente se hace uso del bloque integrador y
se obtiene directamente por integración numérica.

### **A.1.2. Aceleración lineal**


Para la aceleración lineal se deben realizar una serie de cálculos que tienen en
cuenta las fuerzas de los rotores, la fuerza de resistencia del aire perpendicular al dron,
debido al movimiento de este, y la aceleración de la gravedad.


La aceleración lineal no es más que el resultado de las fuerzas resultantes divida
entre la masa del dron. Por ello, la ecuación de esta aceleración queda como:



Definiendo:



1
_⃗a_ _B_ = _⃗_ + _⃗g_ (A.21)

_m R_ _[⃗]_ _B_ ( _F_ _[⃗]_ + _F_ _aero_ )


_⃗F_ = � _F_ _X_ _F_ _Y_ _F_ _Z_ � (A.22)



_⃗_
_F_ _aero_ = _−_ [1] (A.23)

2 _[ρf ⃗V]_


_⃗V_ = � _V_ _X_ _V_ _Y_ _V_ _Z_ � (A.24)


En cuanto a la matriz de rotación _R_ _B_, esta se utiliza para pasar de un sistema de
coordenadas a otro. Concretamente para pasar de ejes cuerpo a ejes inerciales, y tener
la aceleración lineal referenciada desde los ejes inerciales. Es decir, la Tierra. En esta
aplicación, los ejes inerciales son los ejes topocéntricos, que no son más que el punto
desde donde comienza el dron a desplazarse. El dron lleva consigo un par de sistemas
de referencia importantes, los ejes cuerpo y los ejes estabilidad. Los ángulos de Euler
se definen como los ángulos formados entre los ejes cuerpo respecto a los ejes de estabilidad, que se mantienen con la misma actitud durante todo el vuelo, suponiendo


Página 98 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Tierra plana. En la Figura A.1 se muestra un esquema de lo explicado.


Figura A.1: Ejes inerciales, ejes cuerpo, y ángulos de Euler [19]


En cuanto a la matriz comentada, este proviene de la multiplicación de tres matrices

[27]. Usando la notación c = cos y s = sen, queda como:









 _cθ_ 0 01 _−_ 0 _sθ_

 _sθ_ _−sϕ_ _cϕ_













 _−cψ_ _sψ_ 0

_sψ_ _cψ_ 0
0 0 1








(A.25)




_R_ _B_ = _R_ _ϕ_ _R_ _θ_ _R_ _ψ_ =







1 0 0

0 _cϕ_ _sϕ_

_−_
0 _sϕ_ _cϕ_





(A.26)




_R_ _B_ =



 _cθsψcθcψ_ _sϕsθcψsϕsθsψ −_ + _cϕcψcϕsψ_ _cϕsθsψcϕsθcψ_ + _− sϕsψsϕcψ_

 _−sθ_ _sϕcθ_ _cϕcθ_


### **A.1.3. Aceleración angular**

En el cálculo de la aceleración se debe tener en cuenta la inercia, el torque generado
por cada ángulo de Euler, el torque de resistencia y la velocidad angular.


Para el calculo de la inercia, únicamente se obtienen los valores del dron escogido
en el estudio de mercado.





(A.27)




_I_ =



_I_ _xx_ _I_ _xy_ _I_ _xz_

 _−I_ _I_ _I_

_xy_ _yy_ _yz_
 _−I_ _xz_ _−I_ _yz_ _I_ _zz_



El torque generado por cada ángulo de Euler llega de bloques anteriores, que se


Página 99 de 162


Anexos _A. Marco teórico_


explican a continuación. El torque de resistencia es nulo en este documento, al no realizar desplazamientos ni giros a altas velocidades. Y finalmente se obtiene la velocidad
angular del bloque integrador.


La aceleración angular se puede definir como:


_⃗α_ _B_ = _I_ _[⃗]_ _[−]_ [1] _×_ ( _⃗τ_ _RPY_ + _τ_ _aero_ _⃗_ _−_ Ω _[⃗]_ _B_ _·_ ( _I_ _[⃗]_ _×_ Ω _B_ )) (A.28)


Se definen las variables de esta ecuación, empezando por _I_ _[⃗]_ _[−]_ [1], que es simplemente
la inversa de la matriz de Inercia. A continuación el torque generado por cada ángulo
de Euler:


_⃗_
_τ_ _RPY_ = � _τ_ _ϕ_ _τ_ _θ_ _τ_ _ψ_ � (A.29)


Definiendo finalmente la velocidad angular, proveniente de la integración de los
ángulos de Euler, como:


_⃗_
Ω= �Ω _x_ Ω _y_ Ω _z_ � (A.30)

### **A.1.4. Derivadas de los ángulos de Euler**


Para calcular las derivadas de los ángulos de Euler se debe conocer la velocidad
angular y una matriz que simplemente relaciona los ángulos de Euler con la velocidad
angular, la matriz de Euler.


La ecuación que define esta derivada es:


˙ _⃗_
_⃗η_ _p_ = _W_ _n_ _[−]_ [1] _×_ Ω _B_ (A.31)


Que proviene de la ecuación:


_⃗_
Ω _B_ = _W_ _η_ _×_ _⃗η_ [˙] _p_ (A.32)



Que desarrollada queda como:


_p_

 









_ϕ_ ˙

˙



_θ_
 _ψ_ ˙





(A.33)








_p_

_q_

_r_








 =



1 0 _−sθ_

0 _cϕ_ _sϕcθ_

_−_
0 _sϕ_ _cϕcθ_



Haciendo la inversa de la Matriz _W_ :
_η_



_W_ _[−]_ [1] =
_η_



1 _sϕtgθ_ _cϕtgθ−_

0 _cϕ_ _sϕ_
0 _sϕsecθ_ _cϕsecθ_





(A.34)








Página 100 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Y la velocidad angular, que se definió en el apartado anterior.

### **A.1.5. Generación de Fuerzas y Momentos**


En este bloque se busca hacer la suma de las fuerzas y momentos generados por los
rotores. Para ello, únicamente se hace una suma vectorial de las fuerzas, y se calcula
el torque resultante sumando los torques en el eje _Z_ y multiplicando el torque que
genera cada rotor por la distancia del brazo para obtener los momentos en los ejes _X_
e _Y_ . Todo esto teniendo en cuenta que un rotor gira en el mismo sentido que el que
está en la diagonal, y en sentido contrario a los consecutivos.


_⃗_
_F_ _res_ = _F_ _[⃗]_ 1 + _F_ _[⃗]_ 2 + _F_ _[⃗]_ 3 + _F_ _[⃗]_ 4 (A.35)


_⃗_
_τ_ _res_ = _⃗τ_ 1 _−_ _⃗τ_ 2 + _⃗τ_ 3 _−_ _⃗τ_ 4 + _L_ _[⃗]_ 1 _·_ _F_ _[⃗]_ 1 + _L_ _[⃗]_ 2 _·_ _F_ _[⃗]_ 2 + _L_ _[⃗]_ 3 _·_ _F_ _[⃗]_ 3 + _L_ _[⃗]_ 4 _·_ _F_ _[⃗]_ 4 (A.36)


Siendo _L_ _[⃗]_ 1, _L_ _[⃗]_ 2, _L_ _[⃗]_ 3 y _L_ _[⃗]_ 4 :


_⃗L_ 1 = � _L_ 0 0� (A.37)


_⃗L_ 2 = �0 _L_ 0� (A.38)


_⃗L_ 3 = � _−L_ 0 0� (A.39)


_⃗L_ 4 = �0 _−L_ 0� (A.40)

### **A.1.6. Modelo Propulsivo**


Del modelo propulsivo salen las fuerzas y el torque generado por cada rotor. El
objetivo es calcularlos obteniendo el empuje y la potencia a partir de la velocidad de
rotación de cada pala. Como entrada se tienen la rotación de cada pala, la velocidad
lineal inercial, los ángulos de Euler y la densidad. Como se mencionó anteriormente,
el calculo del torque es:


_τ_ = _[P]_ (A.41)

Ω


Y la tracción se calcula como:



~~�~~





(A.42)




~~�~~ ~~[�]~~ [2]



_−_ _[λ]_ _c_ [2]
2



_T_ = _ρA_ (Ω _R_ ) [2]







8

 _[k]_ [2]



8



4

_c_

~~�~~ 3 _[θ]_ [0] [ +] _[ λ]_ _k_ [2] _[−]_ _[λ]_ _[c]_



_−_
1 +

�



1 + [4]



_k_



Página 101 de 162


Anexos _A. Marco teórico_


Conociendo:


_λ_ _c_ = _V_ _c_ (A.43)
(Ω _R_ )


_k_ = _[bcCl]_ _[α]_ (A.44)

4 _πR_


_A_ = _πR_ [2] (A.45)



Y la potencia como:


_P_ = _T_



1
2 _[V]_ _[c]_ [ +]
�



1 _T_
4 _[V]_ _c_ [ 2] [+] 2 _ρA_



+ [1] (A.46)

8 _[ρ]_ [Ω] [3] _[R]_ [4] _[bcC]_ _[d]_ [0]



~~�~~



�



Para el calculo de _V_ _c_ simplemente se obtiene la tercera componente de la velocidad
en ejes cuerpo, haciendo la conversión con la matriz de giro a la velocidad inercial de
la forma:


_⃗_
_V_ _xyz_ = � _V_ _x_ _V_ _y_ _V_ _z_ � (A.47)


_⃗_ _⃗_
_V_ _xyz_ _body_ = _Rb_ _[−]_ [1] _[ ⃗]_ _V_ _xyz_ (A.48)


_V_ _c_ = _V_ _xyz_ _body_ (3); (A.49)


Obviamente, como hay cuatro hélices, cada rotor tendrá una velocidad independiente (no tienen por qué ser iguales), por lo tanto han de hacer los cálculos de empuje
y potencia para cada uno, con un total de 8 ecuaciones.

### **A.1.7. Control de actuadores**


El control de actuadores queda explicado en el Anexo B. Aun así, para seguir el hilo
del desarrollo, se debe comentar que la entrada a este módulo es la Ω de referencia, a
la cual se le aplica un retraso debido a que los rotores tardan unas décimas de segundo
en responder a la entrada. Como salida se obtiene la velocidad real de rotación de cada

rotor.

## **A.2. Control FeedForward**


En este bloque se pretende calcular la velocidad de rotación que cada hélice debería
llevar para satisfacer el empuje y los ángulos de Euler de referencia. Para ello se usa
la matriz _M_ . Esta matriz puede usarse de dos formas, de forma ideal, usando _b_ y _K_ _τ_,


Página 102 de 162


Martín José Caro Sanz Trabajo Fin de Grado


o de forma real, calculando un parámetro por el cual se relacionan estas dos variables,
solo que se calcula para hacer el modelo más realista [19].



Se muestra en primer lugar la relación que tienen las fuerzas de cada rotor con la
tracción y el torque proporcionado por cada ángulo:


_T_ 1 1 1 1 _F_ 1

   _−_   



_t_ _−_ _[K]_ _[t]_

_b_ _b_




_[K]_ _[t]_ _K_ _t_

_b_ _b_













 (A.50)



_T_

_τ_ _ϕ_

_τ_ _θ_

_τ_ _ψ_











=










1 1 1 1

0 _L_ 0 _−L_

_−L_ 0 _L_ 0

_K_ _t_ _[K]_ _[t]_ _K_ _t_ _[K]_ _[t]_



_t_ _−_ _[K]_ _[t]_

_b_ _b_



_b_



_F_ 1
_F_ 2
_F_ 3
_F_ 4









Se invierte el problema para obtener la fuerza de cada rotor necesario para obtener
como referencia el empuje y el torque:



_F_ 1 _[ref]_
_F_ 2 _[ref]_
_F_ _[ref]_
3
_F_ 4 _[ref]_






















=


















1 0 _−_ [1] _b_
4 2 _L_ 4 _K_ _t_

1 1 _−_ _b_
0
4 2 _L_ 4 _K_ _t_
1 0 1 _b_
4 2 _L_ 4 _K_ _t_
1 _−_ [1] _−_ _b_

0

4 2 _L_ 4 _K_



1 0 _−_ [1]
4 2




[1] _−_ _b_

0
2 _L_ 4 _K_ _t_



 _Tτ_ _ϕ_ _[ref][ref]_

_τ_ _θ_ _[ref]_

 _τ_ _ψ_ _[ref]_





 (A.51)



Así, se calcularía la velocidad de referencia como:



Ω _[ref]_ =
_i_



~~�~~



1
_b_ _[F]_ _i_ _[ ref]_ (A.52)



El caso es que en este proyecto se están usando ecuaciones reales, por lo que se
propone el cálculo de una nueva variable que hace que ahora el empuje dependa del
torque y no de Ω.

### A.2.1. Calculo de parámetro prop


Este parámetro es el que sustituye a _b_ y a _K_ _τ_, y se calcula en hovering, es decir,
cuando la aeronave se mantiene estable en una altura, y a nivel del mar. Para su
cálculo se comienza primero la ecuación del empuje [33]:



~~�~~





(A.53)




~~�~~ ~~[�]~~ [2]



_−_ _[λ]_ _c_ [2]
2



_T_ = _ρA_ (Ω _R_ ) [2]


donde







8

 _[k]_ [2]



4

_c_

~~�~~ 3 _[θ]_ [0] [ +] _[ λ]_ _k_ [2] _[−]_ _[λ]_ _[c]_



8



_−_
1 +

�



1 + [4]



_k_



_λ_ _c_ = _V_ _c_ (A.54)
(Ω _R_ )


Suponiendo hovering (V _c_ = 0) y despejando Ω:


Página 103 de 162


Anexos _A. Marco teórico_



_T_
(Ω _R_ ) [2] =




[2] _−_

1 +
8 ~~�~~ ~~�~~



_ρA_ _k_ 8 [2]
~~�~~



_k_ [4] ~~�~~ 43



1 + [4]



(A.55)

43 _[θ]_ [0] ~~�~~ ~~[��]~~



(A.56)
_R_



Ω=



~~�~~



(Ω _R_ ) [2]



~~�~~



_k_ [2]
_F_ Ω = _ρA_ (Ω _R_ ) [2]

8

�



_−_
1 +

�



~~�~~ [��]



1 + [4]



_k_



4
~~�~~ 3 _[θ]_ [0]



(A.57)



_F_ Ω
�
_τ_ Ω =



_F_ Ω [1]
2 _ρA_ [+] 8 _[ρ]_ [Ω] [3] _[R]_ [4] _[bcC]_ _[d]_ [0]

(A.58)
Ω



_F_ Ω [1]
2 _ρA_ [+] 8



_prop_ = _[F]_ [Ω] (A.59)

_τ_ Ω



El valor de _prop_ se obtiene definiendo el empuje, que puede tener cualquier valor
al ser _prop_ solamente una relación entre el torque del Yaw y el empuje, de la forma:


_F_ Ω = _prop · τ_ Ω (A.60)


Cuando se tiene _prop_, se calcula la fuerza de referencia con:



_F_ 1 _[ref]_

 _F_ 2 _[ref]_

_F_ _[ref]_
3

 _F_ 4 _[ref]_



 _Tτ_ _ϕ_ _[ref][ref]_

_τ_ _θ_ _[ref]_

 _τ_ _ψ_ _[ref]_





 (A.61)






=










1 0 _−_ [1]
4 2 _L_



_prop_
2 _L_ 4







4 2 _L_ 4

1 1 0 _−_ _[p][ro][p]_
4 2 _L_ 4



4 2 _L_ 4

1 0 1 _prop_
4 2 _L_ 4



4 2 _L_ 4

1 _−_ [1] 0 _−_ _[p]_
4 2 _L_



0 _−_ _[p][ro][p]_
2 _L_ 4



4






=




Finalmente, se calcula la Ω de referencia como:



_F_ _ref_



(A.62)
_R_



1+ [4]




[4] 3 _[θ]_ [0] [)] ~~��~~



Ω _ref_ =



~~�~~



_k_ [2]
_ρA_ ~~�~~ 8



8 [2] ~~�~~ _−_ 1+ ~~�~~



_k_ [4] [(] [4] 3


## **A.3. Controlador de RP**

En este apartado no se usa ninguna función, aun así se introduce el bloque a modo
de introducción para el Anexo B, donde se desarrollará por completo. Y es que en este
bloque se dan como entrada el Roll, Pitch y Yaw de referencia y se realimentan estos
ángulos en cada momento para poder realizar un PID.


Según la velocidad con la que gire cada rotor, se consigue un movimiento u otro. En
la Figura A.2 se muestra un esquema de las distintas combinaciones y su movimiento


Página 104 de 162


Martín José Caro Sanz Trabajo Fin de Grado


resultante.


Figura A.2: Esquema del movimiento del dron según la rotación de sus rotores [32]

## **A.4. Fz**



El controlador de la altura del dron es el siguiente en el control tipo cascada. En
este bloque entran la altura de referencia y se realimenta con _Z_ y Roll, Pitch y Yaw
en cada instante. Se realiza el control de la altura con un PID, explicado en el Anexo
B. Al salir este se encuentra con la función Fz, que trata de proyectar la fuerza en
_Z_ de referencia obtenida del controlador al empuje que debe ejercer cada rotor para
mantenerse en la altura deseada. Esto es porque la Fz está en ejes inerciales, y es
la fuerza que tiene que mantener el dron para mantenerse estable. Si el dron esta
estabilizado (Roll y Pitch nulos), el empuje y la fuerza en _Z_ coinciden. Pero si el dron
está inclinado, el empuje necesario aumenta debido a que ahora el empuje se debe
distribuir entre el avance y la estabilidad en el eje _Z_ . Simplemente se aplica la matriz
de giro de nuevo:

 _F_ _X_   _cθcψ_ _sϕsθcψ −_ _cϕsψ_ _cϕsθcψ_ + _sϕsψ_   0 







 =



_F_ _X_

 _F_ _Y_

 _F_ _Z_







 =







(A.63)








 _cθsψcθcψ_ _sϕsθcψsϕsθsψ −_ + _cϕcψcϕsψ_ _cϕsθsψcϕsθcψ_ + _− sϕsψsϕcψ_

 _−sθ_ _sϕcθ_ _cϕcθ_







 0

0

_T_




Y finalmente, el elemento no nulo que depende de _Z_ queda:


1
_T_ _[ref]_ = _cϕcθ_ _[F]_ _Z_ _[ ref]_ (A.64)


Página 105 de 162


Anexos _A. Marco teórico_

## **A.5. Fxy**


A grandes rasgos, en el bloque que incluye esta función entran la posición de referencia ( _X_ e _Y_ ), la posición y los ángulos de Euler en ese instante, y salen el Roll y
el Pitch de referencia. De forma que se obtienen los ángulos de referencia necesarios
para satisfacer la posición de referencia. También se usa un PID para llevar a cabo el
control, y su desarrollo se encuentra en el Anexo B.



En esta función se busca relacionar los ángulos necesarios para proporcionar las
fuerzas de referencia en cada eje ( _X_ e _Y_ ). El concepto es parecido al aplicado en Fz.

 _F_ _X_   _cθcψ_ _sϕsθcψ −_ _cϕsψ_ _cϕsθcψ_ + _sϕsψ_   0 







 =



_F_ _X_

 _F_ _Y_

 _F_ _Z_







 =







(A.65)








 0

0

_T_








 _cθsψcθcψ_ _sϕsθcψsϕsθsψ −_ + _cϕcψcϕsψ_ _cϕsθsψcϕsθcψ_ + _− sϕsψsϕcψ_

 _−sθ_ _sϕcθ_ _cϕcθ_



_u_ _X_ = _[F]_ _[X]_ = _cϕsθcψ_ + _sϕsψ_ (A.66)

_T_



_u_ _Y_ = _[F]_ _[Y]_ (A.67)

_T_ [=] _[ cϕsθsψ][ −]_ _[sϕcψ]_



Después de definir _u_ _X_ y _u_ _Y_ se saturan los ángulos. De forma que la fuerza en un
eje nunca sea mayor al 60 % de la fuerza necesaria para mantener la aeronave en la
altura de referencia.


Finalmente se despeja en este sistema de ecuaciones para obtener el Roll y el Pitch
de referencia.


_sϕ_ _[ref]_ = _sψu_ _X_ _−_ _cψu_ _Y_ (A.68)


_sθ_ _[ref]_ = _[c][ψ][u]_ _[X]_ [ +] _[ s][ψ][u]_ _[Y]_ (A.69)

_cϕ_ _[ref]_


_ϕ_ _[ref]_ = arcsin( _sϕ_ _[ref]_ ) (A.70)


_θ_ _ref_ = arcsin( _sθ_ _[ref]_ ) (A.71)

## **A.6. Trayectoria**


En este módulo la única entrada es el tiempo, y las salidas son _X_ _ref_, _Y_ _ref_, _Z_ _ref_
y _Y aw_ _ref_ . Aquí se puede definir la trayectoria que se desee. Simplemente se han de
definir los parámetros de la geometría en cada eje, y tener en cuenta que se define la


Página 106 de 162


Martín José Caro Sanz Trabajo Fin de Grado


velocidad, y definiendo la distancia, se puede conocer el tiempo que tarda el dron en
realizar una misión completa al no haber viento ni perturbaciones.

## **A.7. Gráficos**


El script de los gráficos es el último en ejecutarse. El procedimiento para simular una trayectoria sería: establecer la trayectoria en su script, definir el tiempo de
simulación (acorde a la trayectoria) y ejecutar la simulación en Simulink, una vez finalizada se debe ejecutar el código de los gráficos según el modelo que se haya escogido,
desarrollado uno por uno en Implementación.


Página 107 de 162


# **Anexo B** **Controladores**

En este Anexo se va a explicar el desarrollo de los controladores aplicados en este
proyecto. Para diseñar los controladores hay que tener en cuenta que se va a desarrollar
un controlador tipo cascada, esto quiere decir que primero se controlarán los rotores,
que son el nivel más bajo de control en este caso, después se controlaran los ángulos
de Euler, la altura y finalmente la posición en _X_ e _Y_ .


Cabe hacer una introducción al controlador tipo PID, que es el usado en cada
bloque de control en este proyecto.

### **Controladores PID**


Uno de los procedimientos más usados en el control es el PID [10], con el cual
se adapta una variable a un valor de referencia. El error se define como la referencia
menos el valor de la variable en ese instante.


En todo sistema de control existe una variable de entrada, _u_, y una variable controlada, _x_ . Que aplicando la transformada de Laplace queda como:


_X_ ( _s_ ) = _G_ ( _s_ ) _U_ ( _s_ ) _,_ (B.1)


Donde _G_ ( _s_ ) es la función de transferencia de ese sistema. Aplicando estos conceptos
puede llegarse a la definición de la ley de control general del PID, la cual puede
escribirse como:



_u_ ( _t_ ) = _k_ _P_ _e_ ( _t_ ) + _k_ _I_



� 0 _t_



_de_ ( _t_ )
_dτ_ + _k_ _D_
0 _dt_



(B.2)
_dt_



Que aplicando la transformada de Laplace quedaría de la siguiente manera:


Página 109 de 162


Anexos _B. Controladores_


_E_ ( _s_ )
_U_ ( _s_ ) = _k_ _P_ _E_ ( _s_ ) + _k_ _I_ + _sk_ _D_ _E_ ( _s_ ) _,_ (B.3)

_s_


Las constantes _k_ _P_, _k_ _I_ y _k_ _D_ definen su comportamiento del PID. Existen diversos
métodos para obtener estas constantes, pero sin embargo un de los más usados es
seleccionarlas experimentalmente, aunque este procedimiento es a veces dificultoso.
En este proyecto se usará sobre todo la parte integradora para eliminar el error en
estado estacionario.

## **B.1. Controlador de la velocidad angular**


En primer lugar, para realizar el control de los rotores se debe tener en cuenta que
estos siempre tienen un retraso debido a lo que tarda la señal en llegar al dron, lo que
tarda la información en llegar al rotor y el tiempo que tardan estos en adaptarse a una
nueva velocidad de rotación. Se supone un retraso de 0.04 s[34]. Para implementarlo se
hace uso de Simulink, y se crea una estructura de control, Figura B.1, donde el bloque
derivativo simula este retraso. Se observa también como existe un valor de equilibrio
para la velocidad de rotación. Este se resta antes de entrar a la función de transferencia
y se suma posteriormente, pues es el valor de referencia, a partir del cual se consigue
que la aeronave mantenga su altura. Para su cálculo se comienza primero la ecuación
del empuje:



~~�~~





(B.4)




~~�~~ ~~[�]~~ [2]



_−_ _[λ]_ _c_ [2]
2



_T_ = _ρA_ (Ω _R_ ) [2]







8

 _[k]_ [2]



8



4

_c_

~~�~~ 3 _[θ]_ [0] [ +] _[ λ]_ _k_ [2] _[−]_ _[λ]_ _[c]_



_−_
1 +

�



1 + [4]



_k_



donde


_λ_ _c_ = _V_ _c_ (B.5)
(Ω _R_ )


Suponiendo hovering (V _c_ = 0) y despejando Ω:



Ω= [1]

_R_



~~�~~
~~�~~
�
�



_ρA_ _k_ 8 [2]
~~�~~




[2] _−_

1 +
8 ~~�~~ ~~�~~



_mg_

4



1 + [4]



_k_ [4] ~~�~~ 43



(B.6)

43 _[θ]_ [0] ~~�~~ ~~[��]~~



También se observa el limite, en el cual se definen en rad/s el máximo y el mínimo
número de revoluciones de un rotor.


Página 110 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura B.1: Subsistema controlador de los actuadores


En la Figura B.2 se muestra como se introduce el comando _conv_, que consigue
hacer que la señal de respuesta se retrase respecto a la señal de referencia.


Página 111 de 162


Anexos _B. Controladores_


Figura B.2: Convolución

## **B.2. Controlador de los ángulos de Euler**


Ahora se procede a desarrollar el control de los ángulos de Euler [34]. En este caso
se van a desarrollar 3 controladores. Se conoce que el torque generado por cada ángulo
se puede asimilar al valor de la inercia de su eje por la derivada segunda del ángulo
respecto del tiempo, esto es:


_d_ [2] _ϕ_
_τ_ _ϕ_ ≂ _I_ _xx_ (B.7)

_dt_ [2]


_d_ [2] _θ_
_τ_ _θ_ ≂ _I_ _yy_ _dt_ [2] (B.8)


_d_ [2] _ψ_
_τ_ _ψ_ ≂ _I_ _zz_ (B.9)

_dt_ [2]


Esto, aplicando la transformada de Laplace, quedaría como:


_ϕ_ ( _s_ ) 1
(B.10)
_τ_ _ϕ_ ( _s_ ) [=] _[ G]_ _[ϕ]_ [(] _[s]_ [) =] _I_ _xx_ _s_ [2]


Página 112 de 162


Martín José Caro Sanz Trabajo Fin de Grado


_θ_ ( _s_ ) 1
(B.11)
_τ_ _θ_ ( _s_ ) [=] _[ G]_ _[θ]_ [(] _[s]_ [) =] _I_ _yy_ _s_ [2]


_ψ_ ( _s_ ) 1
(B.12)
_τ_ _ψ_ ( _s_ ) [=] _[ G]_ _[ψ]_ [(] _[s]_ [) =] _I_ _zz_ _s_ [2]


Finalmente, sustituyendo los torques de referencia para cada ángulo y multiplicando por la función de transferencia del controlador de la velocidad de rotación de los
ángulos queda:


_ϕ_ ( _s_ ) 1

= _G_ _ϕ_ ( _s_ ) = (B.13)
_τ_ _ϕ_ _[ref]_ ( _s_ ) _I_ _xx_ _s_ [2] (0 _._ 04 _s_ + 1) [2]


_θ_ ( _s_ ) 1

= _G_ _θ_ ( _s_ ) = (B.14)
_τ_ _θ_ _[ref]_ ( _s_ ) _I_ _yy_ _s_ [2] (0 _._ 04 _s_ + 1) [2]


_ψ_ ( _s_ ) 1

= _G_ _ψ_ ( _s_ ) = (B.15)
_τ_ _ψ_ _[ref]_ [(] _[s]_ [)] _I_ _zz_ _s_ [2] (0 _._ 04 _s_ + 1) [2]

Aunque por simplificar el problema, como se sabe que _I_ _zz_ es el doble que _I_ _xx_ o _I_ _yy_ :


_ϕ_ ( _s_ ) 1

= _G_ _ϕ_ ( _s_ ) = (B.16)
_τ_ _ϕ_ _[ref]_ ( _s_ ) 2 _I_ _xx_ _s_ [2] (0 _._ 04 _s_ + 1) [2]


Para aplicar esto a la herramienta se escriben los comandos:

```
Gphi = tf(1/Ixx,conv([1 0 0],conv([0.04 1],[0.04 1])))
rltool(Gphi)

```

En la Figura B.3 se muestra el resultado de ejecutar este comando. Como se puede
observar, la respuesta no es estable. Se busca, por tanto, estabilizarla. Esto se consigue
añadiendo un cero real, Figura B.4, y desplazando este cero buscando una forma similar
a la Figura B.5 moviendo los polos de la función. Básicamente se añade un cero real
en la parte proporcional de la forma (s-z) y se desplaza de forma que elimine el polo
positivo, de forma que colocado en la posición z correcta (en el eje real) se consigue
estabilizar la respuesta. Después simplemente se deben mover los polos para obtener
una respuesta óptima [34]. Como se comentó en la introducción, los PID permiten
obtener la respuesta de forma experimental.


Página 113 de 162


Anexos _B. Controladores_


Figura B.3: Respuesta sin controlar de los ángulos de Roll y Phi


Figura B.4: Respuesta sin controlar de los ángulos de Roll y Phi con cero real


Página 114 de 162


Martín José Caro Sanz Trabajo Fin de Grado


Figura B.5: Respuesta del controlador de los ángulos de Roll y Pitch


Finalmente, entre las opciones de rltool, se permite obtener la forma compensador,
que quedaría como:


_C_ = 0 _._ 03 [(][1 + 0] _[.]_ [6] _[s]_ [)] (B.17)

1


Y finalmente la función de transferencia de este controlador queda como:


_C_ = 0 _._ 7 [(][2] _[.]_ [2] _[s]_ [ + 1][)] (B.18)

0 _._ 02 _s_ + 1


Al _I_ _xx_ ser idéntica a _I_ _yy_, este controlador se puede usar también para el Pitch.
Además, como se comentó anteriormente, _I_ _zz_ es el doble que _I_ _xx_ e _I_ _yy_, por lo que el
valor de su controlador es simplemente el doble que el de estos.


Finalmente, para los límites del controlador se debe hacer el siguiente cálculo. Para
el Pitch y el Roll:


_τ_ _ϕ_ _max_ = _L_ (4 _F_ _max_ _−_ 4 _F_ _min_ ) (B.19)


_τ_ _ϕ_ _min_ = _−L_ (4 _F_ _max_ _−_ 4 _F_ _min_ ) (B.20)


Siendo _F_ _max_ :









~~�~~



~~�~~ [�] [2]



_−_ _[λ]_ _c_ [2]
2







_F_ _max_ = _T_ _max_ = _ρA_ (Ω _max_ _R_ ) [2]







8

 _[k]_ [2]



8



4

_c_

~~�~~ 3 _[θ]_ [0] [ +] _[ λ]_ _k_ [2] _[−]_ _[λ]_ _[c]_



_−_
1 +

�



1 + [4]



_k_



(B.21)



Página 115 de 162


Anexos _B. Controladores_


Y siendo _F_ _min_ :



~~�~~





(B.22)




~~�~~ ~~[�]~~ [2]



_−_ _[λ]_ _c_ [2]
2



_F_ _min_ = _T_ _min_ = _ρA_ (Ω _min_ _R_ ) [2]







8

 _[k]_ [2]



8



4

_c_

~~�~~ 3 _[θ]_ [0] [ +] _[ λ]_ _k_ [2] _[−]_ _[λ]_ _[c]_



_−_
1 +

�



1 + [4]



_k_



Y para el Yaw:
_τ_ _ψmax_ _L_ = (2 _F_ _max_ _−_ 2 _F_ _min_ ) (B.23)


_τ_ _ψmin_ _L_ = _−_ (2 _F_ _max_ _−_ 2 _F_ _min_ ) (B.24)

## **B.3. Controlador de la altura**


Para el control del eje _Z_ se realiza un proceso similar [32]. Ahora la dinámica del
movimiento satisface la ecuación:


_F_ _Z_ ≂ _M_ _[d]_ [2] _[Z]_ _[−]_ _[Mg]_ (B.25)

_dt_ [2]


Y se tiene el punto de equilibrio:


_F_ _Z_ _[eq]_ [=] _[ Mg]_ (B.26)


Aplicando el mismo procedimiento que para los ángulos, se obtiene la función de
transferencia como:


_Z_ ( _s_ ) 1

= _G_ _Z_ ( _s_ ) = (B.27)
_F_ _Z_ _[ref]_ [(] _[s]_ [)] _Ms_ [2] (0 _._ 04 + 1) [2]


El siguiente paso es sustituir el comando por:

```
Gz = tf(1/m,conv([1 0 0],conv([0.04 1],[0.04 1])))
rltool(Gz)

```

El procedimiento a seguir es el mismo que el anterior, se añade el cero real y se
desplaza junto con los polos para alcanzar una respuesta estable. Quedando el valor
del controlador:


_C_ = 5 _._ 3513 [(][1 + 0] _[.]_ [6] _[s]_ [)] (B.28)

1


Al salir del controlador han de sumarse el valor del equilibrio y el valor que sale
del controlador, como se expresa en la Ecuación (B.25).


Página 116 de 162


Martín José Caro Sanz Trabajo Fin de Grado

## **B.4. Controlador de la posición**


Para el control de la posición se sigue también un procedimiento similar, pero al
ser un controlador en cascada, para los ejes _X_ e _Y_ se debe tener en cuenta la respuesta
de los ángulos de Euler, pues dependen completamente de ellos [32]. En cuanto a las
ecuaciones que rigen esta dinámica:


_F_ _X_ ≂ _M_ _[d]_ [2] _[X]_ (B.29)

_dt_ [2]


_F_ _Y_ ≂ _M_ _[d]_ [2] _[Y]_ (B.30)

_dt_ [2]


Aplicando la transformada de Laplace, las funciones de transferencia quedan como:


_X_ ( _s_ ) 1

= _G_ _X_ ( _s_ ) = (B.31)
_F_ _X_ _[ref]_ [(] _[s]_ [)] _Ms_ [2] (0 _._ 04 _s_ + 1) [2]


_Y_ ( _s_ ) 1

= _G_ _Y_ ( _s_ ) = (B.32)
_F_ _Y_ _[ref]_ ( _s_ ) _Ms_ [2] (0 _._ 04 _s_ + 1) [2]


Para obtener la respuesta en el tiempo, se debe simplemente mirar la respuesta de
los ángulos de Euler a un escalón unidad y ver en cuanto tiempo se adapta a su valor
de referencia. En este caso concreto, el tiempo ha sido de 1.2 segundos, y se divide
entre 4 dando lugar a 0.3 [34]. Se aplica este concepto y se utilizan los comandos:

```
Gx = tf(1/0.66,conv([1 0 0],[0.3 1]))
rltool(Gx)

```

Como resultado se obtiene un compensador que vale:


_C_ = 0 _._ 7 [1 + 2] _[.]_ [2] _[s]_ (B.33)

1


Página 117 de 162


# **Anexo C** **Funciones de la herramienta**

## **C.1. Códigos de programación**

### **C.1.1. Dinamica**

```
function qpp=Dinamica(in)

X = in(1);
Y = in(2);
Z = in(3);
Vx = in(4);
Vy = in(5);
Vz = in(6);
Roll = in(7);
Pitch = in(8);
Yaw = in(9);
Wx = in(10);
Wy = in(11);
Wz = in(12);
Fx = in(13);
Fy = in(14);
Fz = in(15);
TauRoll = in(16);
TauPitch = in(17);
TauYaw = in(18);
rho = in(19);

g = 9.81; % m/s2

```

Página 119 de 162


Anexos _C. Funciones de la herramienta_

```
%% Parametros mecanicos
m = 0.66; % masa (kg)
R = 0.1; % radio (m)
L = 0.18; % brazo (m)
f = 0.08; % superficie de placa plana equivalente (m)
Ixx = 0.0037; % (kg.m2)
Iyy = 0.0037; % (kg.m2)
Izz = 0.0075; % (kg.m2)
Ixy = 0; % (kg.m2)
Ixz = 0; % (kg.m2)
Iyz = 0; % (kg.m2)

% Variables intermedias

sRoll=sin(Roll); cRoll=cos(Roll);
sPitch=sin(Pitch); cPitch=cos(Pitch); tgPitch=tan(Pitch);
sYaw=sin(Yaw); cYaw=cos(Yaw);

% Matriz de inercia
I = [Ixx -Ixy -Ixz; -Ixy Iyy -Iyz; -Ixz -Iyz Izz];

% Matriz de rotacion

Rb = [cPitch*cYaw, sRoll*sPitch*cYaw-cRoll*sYaw, cRoll*sPitch*cYaw+sRoll*sYaw ;

   cPitch*sYaw, sRoll*sPitch*sYaw+cRoll*cYaw, cRoll*sPitch*sYaw-sRoll*cYaw ;
   -sPitch, sRoll*cPitch, cRoll*cPitch ];

Wn_1=[1, sRoll*tgPitch, cRoll*tgPitch ;
   0, cRoll, -sRoll ;
   0, sRoll/cPitch, cRoll/cPitch ];

Vxyz = [Vx; Vy; Vz]; %Velocidad lineal
Wxyz = [Wx; Wy; Wz]; %Velocidad angular

%% Ecuaciones lineales del movimiento

Xp = Vx;
Yp = Vy;
Zp = Vz;

XYZp=[Xp; Yp; Zp]; %Velocidad lineal

```

Página 120 de 162


Martín José Caro Sanz Trabajo Fin de Grado

```
F = [Fx; Fy; Fz]; % Fuerza resultante de los rotores
Vp_grav = g*[0;0;-1]; % Aceleración de la gravedad
F_aero = -0.5*rho*f*[Vx Vy Vz]'; %Fuerza de resistencia (perpendicular)

% Aceleración lineal (ejes inerciales)
Vxyzp = 1/m*Rb*(F+F_aero) + Vp_grav;

%% Ecuaciones angulares del movimiento

% Derivadas de los angulos de Euler
Etap=Wn_1*Wxyz;

TauRPY = [TauRoll; TauPitch; TauYaw];
Tau_aero = [0 ; 0; 0]; %Torque de resistencia (lateral)

% Angular acceleration
Wxyzp = inv(I)*(TauRPY + Tau_aero - cross(Wxyz,I*Wxyz) );

qpp = [XYZp; Vxyzp ; Etap ; Wxyzp];

```

Página 121 de 162


Anexos _C. Funciones de la herramienta_

### **C.1.2. Fuerzas y Momentos**

```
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

```

Página 122 de 162


Martín José Caro Sanz Trabajo Fin de Grado

```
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

```

Página 123 de 162


Anexos _C. Funciones de la herramienta_

### **C.1.3. Modelo Propulsivo**

```
function FT1234=ModeloPropulsivo(in)

w1 = in(1);
w2 = in(2);
w3 = in(3);
w4 = in(4);
Vx = in(5);
Vy = in(6);
Vz = in(7);
Roll = in(8);
Pitch = in(9);
Yaw = in(10);
rho = in(11);

b = 2; % numero de palas
Cl_alpha = 5.73; % coeficiente de sustentación de la pala
Cdo = 0.01; % coeficiente de resistencia de la pala
R = 0.1; % radio de la pala (m)
c = 0.01; % cuerda de la pala (m)
theta = 14*2*pi/360; % ángulo de paso de la pala (rad)

k = b*c*Cl_alpha/(4*pi*R);
A = pi*R^2; % área de la pala (m2)

%Calculo de Vc (Velocidad vertical en ejes cuerpo);
sRoll=sin(Roll); cRoll=cos(Roll); tRoll=tan(Roll);
sPitch=sin(Pitch); cPitch=cos(Pitch); tPitch=tan(Pitch);
sYaw=sin(Yaw); cYaw=cos(Yaw); tYaw=tan(Yaw);

%Rotation Matrix

Rb= [cPitch*cYaw, sRoll*sPitch*cYaw-cRoll*sYaw, cRoll*sPitch*cYaw+sRoll*sYaw;...

    cPitch*sYaw, sRoll*sPitch*sYaw+cRoll*cYaw, cRoll*sPitch*sYaw-sRoll*cYaw;...
    -sPitch, sRoll*cPitch, cRoll*cPitch];

Vxyz = [Vx Vy Vz]';
Vxyz_body = inv(Rb)*Vxyz;
Vc = Vxyz_body(3);

Vxyz = [Vx Vy Vz];
Vc = Vxyz(3); %Velocidad vertical en ejes cuerpo

```

Página 124 de 162


Martín José Caro Sanz Trabajo Fin de Grado

```
lambda_c1 = Vc/(w1*R);
lambda_c2 = Vc/(w2*R);
lambda_c3 = Vc/(w3*R);
lambda_c4 = Vc/(w4*R);

T1 = rho*A*(w1*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
  lambda_c1^2/k-lambda_c1)))^2-lambda_c1^2/2);
T2 = rho*A*(w2*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
  lambda_c2^2/k-lambda_c2)))^2-lambda_c2^2/2);
T3 = rho*A*(w3*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
  lambda_c3^2/k-lambda_c3)))^2-lambda_c3^2/2);
T4 = rho*A*(w4*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*theta+ ...
  lambda_c4^2/k-lambda_c4)))^2-lambda_c4^2/2);

P1 = T1*(0.5*Vc+sqrt(0.25*Vc^2+T1/(2*rho*A)))+0.125*rho*w1^3*R^4*b*c*Cdo;
P2 = T2*(0.5*Vc+sqrt(0.25*Vc^2+T2/(2*rho*A)))+0.125*rho*w2^3*R^4*b*c*Cdo;
P3 = T3*(0.5*Vc+sqrt(0.25*Vc^2+T3/(2*rho*A)))+0.125*rho*w3^3*R^4*b*c*Cdo;
P4 = T4*(0.5*Vc+sqrt(0.25*Vc^2+T4/(2*rho*A)))+0.125*rho*w4^3*R^4*b*c*Cdo;

F1 = [0 0 T1]';
F2 = [0 0 T2]';
F3 = [0 0 T3]';
F4 = [0 0 T4]';

Tau1 = [0 0 P1/w1]';
Tau2 = [0 0 P2/w2]';
Tau3 = [0 0 P3/w3]';
Tau4 = [0 0 P4/w4]';

FT1234 = [F1; F2; F3; F4; Tau1; Tau2; Tau3; Tau4];

```

Página 125 de 162


Anexos _C. Funciones de la herramienta_

### **C.1.4. Control FeedForward**

```
function W1234ref=ControlFF(in)

Tref = in(1);
Tau_Roll_ref = in(2);
Tau_Pitch_ref = in(3);
Tau_Yaw_ref = in(4);

L = 0.180; % brazo (m)

%% Calculo prop
b = 2; % numero de palas
Cl_alpha = 5.73; % coeficiente de sustentación de la pala
Cdo = 0.01; % coeficiente de resistencia de la pala
rho = 1.225; % densidad del aire (kg/m^3)
R = 0.1; % radio de la pala (m)
c = 0.01; % cuerda de la pala (m)
pitch_angle = 14*2*pi/360; % ángulo de paso de la pala (rad)
g = 9.81; % aceleración de la gravedad (m/s2)
m = 0.66; % masa (kg)
k = (b*c*Cl_alpha)/(4*pi*R);
A = pi*R^2; % área de la pala (m2)
T = 0.66*9.81; % Empuje para hovering de cada rotor (N)
OmegaR_2 = T/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)); %rad/s
Omega = sqrt(OmegaR_2)/R; %rad/s

Fuerza_Omega = rho*A*(Omega*R)^2*(k^2/8*(-1+sqrt(1+4/k*(4/3*pitch_angle))));
tau_Omega = (Fuerza_Omega*sqrt(Fuerza_Omega/(2*rho*A))+ ...
  0.125*rho*Omega^3*R^4*b*c*Cdo)/Omega;
prop = Fuerza_Omega/tau_Omega;

f1ref = Tref/4 - Tau_Pitch_ref/(2*L) + Tau_Yaw_ref*prop/4;

if f1ref < 0

  f1ref = 0;

end

f2ref = Tref/4 + Tau_Roll_ref/(2*L) - Tau_Yaw_ref*prop/4;

if f2ref < 0

  f2ref = 0;

end

f3ref = Tref/4 + Tau_Pitch_ref/(2*L) + Tau_Yaw_ref*prop/4;

if f3ref < 0

```

Página 126 de 162


Martín José Caro Sanz Trabajo Fin de Grado

```
  f3ref = 0;

end

f4ref = Tref/4 - Tau_Roll_ref/(2*L) - Tau_Yaw_ref*prop/4;

if f4ref < 0

  f4ref = 0;

end

b = 2;
k = (b*c*Cl_alpha)/(4*pi*R);
A = pi*R^2;
w1ref = sqrt(f1ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;
w2ref = sqrt(f2ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;
w3ref = sqrt(f3ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;
w4ref = sqrt(f4ref/((rho*A)*((k^2/8)*(-1+sqrt(1+4/k*(4/3*pitch_angle)))^2)))/R;

W1234ref = [w1ref w2ref w3ref w4ref]';

```

Página 127 de 162


Anexos _C. Funciones de la herramienta_

### **C.1.5. Controlador de Z**

```
function Thrust=Fz(in)

Fz = in(1);
Roll = in(2);
Pitch = in(3);

Thrust = Fz/(cos(Roll)*cos(Pitch));

```

Página 128 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.6. Controlador de XY**

```
function RP_ref=Fxy(in)

Fx = in(1);
Fy = in(2);
Yaw = in(3);

g=9.81; % acelerción de la gravedad (m/s2)
m=0.66; % masa (kg)
T = g*m; % peso (N)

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

```

Página 129 de 162


Anexos _C. Funciones de la herramienta_

### **C.1.7. Trayectoria**

```
function XYZYref=Trayectoria(in)

t = in(1); %s
V = 1; %m/s

Xref = V*t; %m
Yref = V*t; %m
Zref = V*t; %m
Yaw_ref = 0; %rad

XYZYref = [Xref; Yref; Zref; Yaw_ref];

```

Página 130 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.8. Gráficos Dinámica**

```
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
plot(t,XYZ(:,1)); xlabel('t (s)'); ylabel('X (m)'); grid;
title('Posición 3D');
subplot(3,1,2);
plot(t,XYZ(:,2)); xlabel('t (s)'); ylabel('Y (m)'); grid;
subplot(3,1,3);
plot(t,XYZ(:,3)); xlabel('t (s)'); ylabel('Z (m)'); grid;

figure(3);
subplot(3,1,1);
plot(t,Vxyz(:,1)); xlabel('t (s)'); ylabel('Vx (m/s)'); grid;
title('Velocidades angulares');
subplot(3,1,2);
plot(t,Vxyz(:,2)); xlabel('t (s)'); ylabel('Vy (m/s)'); grid;
subplot(3,1,3);
plot(t,Vxyz(:,3)); xlabel('t (s)'); ylabel('Vz (m/s)'); grid;

figure(4);
subplot(3,1,1);
plot(t,RPY(:,1)); xlabel('t (s)'); ylabel('Roll (rad)'); grid;
title('Ángulos de Euler');
subplot(3,1,2);
plot(t,RPY(:,2)); xlabel('t (s)'); ylabel('Pitch (rad)'); grid;
subplot(3,1,3);
plot(t,RPY(:,3)); xlabel('t (s)'); ylabel('Yaw (rad)'); grid;

figure(5);

```

Página 131 de 162


Anexos _C. Funciones de la herramienta_

```
subplot(3,1,1);
plot(t,Wxyz(:,1)); xlabel('t (s)'); ylabel('Wx (rad/s)'); grid;
title('Velocidades angulares');
subplot(3,1,2);
plot(t,Wxyz(:,2)); xlabel('t (s)'); ylabel('Wy (rad/s)'); grid;
subplot(3,1,3);
plot(t,Wxyz(:,3)); xlabel('t (s)'); ylabel('Wz (rad/s)'); grid;

```

Página 132 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.9. Gráficos Control FF**

```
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
plot(t,XYZ(:,1)); xlabel('t (s)'); ylabel('X (m)'); grid;
title('Posición 3D');
subplot(3,1,2);
plot(t,XYZ(:,2)); xlabel('t (s)'); ylabel('Y (m)'); grid;
subplot(3,1,3);
plot(t,XYZ(:,3)); xlabel('t (s)'); ylabel('Z (m)'); grid;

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
plot(t,RPY(:,1)); xlabel('t (s)'); ylabel('Roll (rad)'); grid;
title('Ángulos de Euler');
subplot(3,1,2);
plot(t,RPY(:,2)); xlabel('t (s)'); ylabel('Pitch (rad)'); grid;
subplot(3,1,3);
plot(t,RPY(:,3)); xlabel('t (s)'); ylabel('Yaw (rad)'); grid;

figure(5);

```

Página 133 de 162


Anexos _C. Funciones de la herramienta_

```
subplot(3,1,1);
plot(t,Wxyz(:,1)); xlabel('t (s)'); ylabel('Wx (rad/s)'); grid;
title('Velocidades angulares');
subplot(3,1,2);
plot(t,Wxyz(:,2)); xlabel('t (s)'); ylabel('Wy (rad/s)'); grid;
subplot(3,1,3);
plot(t,Wxyz(:,3)); xlabel('t (s)'); ylabel('Wz (rad/s)'); grid;

```

Página 134 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.10. Gráficos Estabilizador**

```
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
plot(t,XYZ(:,1)); xlabel('t (s)'); ylabel('X (m)'); grid;
title('Posición 3D');
subplot(3,1,2);
plot(t,XYZ(:,2)); xlabel('t (s)'); ylabel('Y (m)'); grid;
subplot(3,1,3);
plot(t,XYZ(:,3)); xlabel('t (s)'); ylabel('Z (m)'); grid;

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
plot(t,RPY(:,1),t,RPYref(:,1)); xlabel('t (s)'); ylabel(['Roll and ' ...
  'Roll ref (rad)']); grid;
title('Ángulos de Euler');
subplot(3,1,2);
plot(t,RPY(:,2),t,RPYref(:,2)); xlabel('t (s)'); ylabel(['Pitch and ' ...
  'Pitch ref (rad)']); grid;
subplot(3,1,3);
plot(t,RPY(:,3),t,RPYref(:,3)); xlabel('t (s)'); ylabel(['Yaw and ' ...

```

Página 135 de 162


Anexos _C. Funciones de la herramienta_

```
  'Yaw ref (rad)']); grid;

figure(5);
subplot(3,1,1);
plot(t,Wxyz(:,1)); xlabel('t (s)'); ylabel('Wx (rad/s)'); grid;
title('Velocidades angulares');
subplot(3,1,2);
plot(t,Wxyz(:,2)); xlabel('t (s)'); ylabel('Wy (rad/s)'); grid;
subplot(3,1,3);
plot(t,Wxyz(:,3)); xlabel('t (s)'); ylabel('Wz (rad/s)'); grid;

```

Página 136 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.11. Gráficos Controlador Z**

```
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
plot(t,XYZ(:,1)); xlabel('t (s)'); ylabel('X (m)'); grid;
title('Posición 3D');
subplot(3,1,2);
plot(t,XYZ(:,2)); xlabel('t (s)'); ylabel('Y (m)'); grid;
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
plot(t,RPY(:,1),t,RPYref(:,1)); xlabel('t (s)'); ylabel(['Roll and ' ...
  'Roll ref (rad)']); grid;
title('Ángulos de Euler');
subplot(3,1,2);
plot(t,RPY(:,2),t,RPYref(:,2)); xlabel('t (s)'); ylabel(['Pitch and' ...
  ' Pitch ref (rad)']); grid;
subplot(3,1,3);
plot(t,RPY(:,3),t,RPYref(:,3)); xlabel('t (s)'); ylabel(['Yaw and ' ...

```

Página 137 de 162


Anexos _C. Funciones de la herramienta_

```
  'Yaw ref (rad)']); grid;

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

```

Página 138 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.12. Gráficos Controlador XYZ**

```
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
plot(t,RPY(:,1),t,RPYref(:,1)); xlabel('t (s)'); ylabel(['Roll and ' ...
  'Roll ref (rad)']); grid;
title('Ángulos de Euler');
subplot(3,1,2);
plot(t,RPY(:,2),t,RPYref(:,2)); xlabel('t (s)'); ylabel(['Pitch and' ...
  ' Pitch ref (rad)']); grid;
subplot(3,1,3);
plot(t,RPY(:,3),t,RPYref(:,3)); xlabel('t (s)'); ylabel(['Yaw and ' ...

```

Página 139 de 162


Anexos _C. Funciones de la herramienta_

```
  'Yaw ref (rad)']); grid;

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

```

Página 140 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.13. Gráficos Trayectoria ESI**

```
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

```

Página 141 de 162


Anexos _C. Funciones de la herramienta_

```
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

```

Página 142 de 162


Martín José Caro Sanz Trabajo Fin de Grado

### **C.1.14. Trayectoria ESI**

```
function XYZYref=TrayectoriaESI(in)

t = in(1); %s
V = 1; %m/s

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

```

Página 143 de 162


Anexos _C. Funciones de la herramienta_

```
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

```

Página 144 de 162


Martín José Caro Sanz Trabajo Fin de Grado

```
Yaw_ref = 0;

XYZYref = [Xref; Yref; Zref; Yaw_ref];

```

Página 145 de 162


# **Documento IV** **Planos**

Página 147 de 162


Planos


No aplica.



Página 148 de 162


# **Documento V** **Pliego de condiciones**

Página 149 de 162


# **Pliego de condiciones**

## **Objeto**

El pliego de condiciones que se presenta en este documento establece las reglas y
requisitos generales, técnicos y económicos que deben cumplirse en la ejecución del
proyecto. Su objetivo es definir las etapas del proyecto, establecer las condiciones técnicas y económicas, así como las condiciones contractuales que deben seguirse para
lograr los objetivos establecidos.

## **Alcance del pliego de condiciones**


Este documento es válido para todas las acciones llevadas a cabo por el proyectista
con el fin de diseñar una herramienta informática para la simulación de trayectorias
de un cuadricóptero. Dichas acciones están detalladas en la Memoria, Anexos y Presupuestos adjuntos. Cualquier actividad que no esté contemplada en estos documentos
deberá ser evaluada y aprobada por el proyectista. Este documento cubre desde la
firma del contrato entre el proyectista y el cliente hasta la entrega del diseño final de
la herramienta.


Toda actividad adicional que no esté incluida dentro del alcance y presupuesto establecidos en este proyecto deberá ser evaluada y autorizada por el autor del proyecto.
Esta acción podría implicar la revisión de las condiciones actuales y la emisión de un
nuevo presupuesto, así como ajustes en la planificación establecida.

## **Condiciones generales**


Este texto establece las condiciones del proyecto, acordadas entre el autor (contratista) y la Escuela Superior de Ingeniería de la Universidad de Cádiz (contratante). Se
promueve una comunicación fluida y compromiso entre ambas partes. La entidad con

Página 151 de 162


Pliego de condiciones


tratante se compromete a proporcionar los recursos necesarios, y el autor del proyecto
se compromete a cumplir con los requisitos establecidos. La colaboración y el respaldo
mutuo son elementos esenciales para garantizar el éxito en la ejecución de este proyecto.

## **Obligaciones**

### **Obligaciones del contratista**


El autor del proyecto tiene que responder a las siguientes obligaciones:


Cumplir con la entrega de todos los documentos, información y archivos requeridos por la parte contratante de acuerdo con la planificación establecida.


Cumplir con la programación inicial establecida y aprobada por ambas partes
para la ejecución del proyecto y con la fecha de entrega final del proyecto.


Proporcionar al contratante los comprobantes de trabajo realizados y las correspondientes facturas. Cumplir con el presupuesto adjuntado a este documento.


Mantener a la entidad contratante informada de manera continua sobre el progreso y estado del proyecto.


Participar activamente en todas las reuniones programadas durante el desarrollo
del proyecto, en colaboración con el equipo de trabajo.


Proporcionar un código de fácil comprensión y ejecución, que pueda ser utilizado
por cualquier persona externa al proyecto sin requerir documentación adicional,
aparte del informe adjunto a este documento y los archivos de programación
proporcionados por el autor del proyecto.


Desarrollar una herramienta para la simulación de un cuadricóptero para que
siga una trayectoria especificada en las condiciones establecidas.


Realizar pruebas para observar la desenvoltura del cuadricóptero con distintos
parámetros.

### **Obligaciones del contratante**


La entidad contratante tiene que adecuarse al cumplimiento de las siguientes obligaciones:


Página 152 de 162


Martín José Caro Sanz Trabajo Fin de Grado


La empresa contratante deberá designar a un representante dentro de su organización como interlocutor del proyecto. Esta persona será responsable de realizar
el seguimiento y monitorización del desarrollo del proyecto llevado a cabo por el
autor del mismo.


A su vez, el responsable designado por la empresa contratante establecerá los
requisitos de diseño generales y específicos, tanto por parte de la empresa solicitante como del autor del proyecto, para garantizar el correcto establecimiento
de cada una de las partes del diseño conceptual.


El responsable designado será el encargado de recibir formalmente cada uno de
los entregables proporcionados por el autor del proyecto, asegurando la calidad
del trabajo y protegiendo los intereses de la empresa solicitante.


Realizar reuniones periódicas con el contratista para compartir y discutir el progreso del proyecto, donde ambas partes puedan expresar sus opiniones y puntos
de vista.


Suministrar al contratista los equipos, componentes, elementos y software necesarios para la correcta ejecución del proyecto, siempre y cuando estén incluidos
en el presupuesto acordado.


La persona responsable deberá informar a la dirección de la empresa peticionaria
sobre cualquier desviación que pueda afectar al desarrollo del trabajo, para tomar
las decisiones adecuadas al respecto. También tiene la obligación de notificar al
autor del proyecto sobre las advertencias y sanciones relacionadas con los defectos
y desviaciones que puedan surgir durante la elaboración del proyecto.


El responsable deberá cumplir con lo establecido en el artículo 24, ”Coordinación
de actividades empresariales”, de la Ley 31/95 de Prevención de Riesgos Laborales, en particular con la especificación de proporcionar información al autor del
proyecto sobre los riesgos y medidas de protección asociados a los trabajos que
se deban llevar a cabo dentro de las instalaciones de la empresa peticionaria.


Realizar el pago de los honorarios acordados entre las partes según lo establecido
en la oferta y descrito más adelante en el presupuesto del proyecto.

## **Plazos**


En este apartado se detallan las actividades y condiciones para llevar a cabo la realización, desarrollo y ejecución del proyecto, así como la implementación del Sistema
de Gestión de Proveedores en la empresa.


Página 153 de 162


Pliego de condiciones


Las actividades planificadas incluyen las siguientes fases:


1. Estudio de mercado


2. Diseño y comprobación de la dinámica del cuadricóptero


3. Diseño y comprobación de los bloques de fuerzas, torque y potencia


4. Diseño y comprobación de los controladores


5. Diseño y comprobación del bloque de trayectorias


6. Variación de parámetros


El plazo de entrega del código final debe realizarse antes o el mismo día del tiempo
límite establecido por el cliente, es decir, 3 meses, contando cada semana con 5 días
laborales de los 7 y cada mes con 4 semanas, desde que se firma el contrato.


En caso de retraso en alguna de las fases mencionadas anteriormente, implicaría
necesariamente el desplazamiento de los plazos establecidos, lo cual podría requerir
un nuevo estudio económico por parte del Contratista o, en su caso, dar lugar a una
reclamación de daños por parte del Contratante.

## **Condiciones económicas**


La modalidad de pago de los honorarios del contratista se llevará a cabo de la
siguiente manera: El autor del proyecto registrará diariamente las horas dedicadas al
proyecto, asegurándose de que se ajusten a las horas estipuladas en el presupuesto.
Al final de cada mes, proporcionará al intermediario designado por el contratante el
número total de horas trabajadas durante ese período. El intermediario evaluará la
viabilidad del pago y, una vez aprobado, la entidad contratante tendrá un plazo de 30
días para realizar el pago, ya sea por medio de un cheque o una transferencia bancaria.


**Penalizaciones**


El contratista deberá depositar una fianza como garantía por un valor de 8000.00
euros, donde se aplicarán las penalizaciones correspondientes en caso de ser necesarias.


En caso de que los entregables no sean recibidos dentro de los 5 días siguientes al
vencimiento del plazo establecido, se aplicará una penalización de 1000.00 euros por
cada periodo de 7 días de retraso. Además, si después de la finalización y entrega del


Página 154 de 162


Martín José Caro Sanz Trabajo Fin de Grado


producto se detectan errores en los cálculos, el contratista deberá pagar una penalización de 2000.00 euros y corregir dichos errores en un plazo máximo de 1 semana. En
caso de no cumplir con lo estipulado, se perderá la totalidad de la fianza.


Página 155 de 162


# **Documento VI** **Presupuesto**

Página 157 de 162


# **Presupuesto**

En el presente documento se proporciona un desglose exhaustivo de todos los costes que están asociados a la realización del proyecto. Cada uno de estos costes ha sido
identificado y analizado, con el fin de ofrecer una visión clara y precisa de los recursos
financieros necesarios para llevar a cabo todas las actividades y alcanzar los objetivos
establecidos.


Se prestará especial atención a los costes directos, los costes indirectos, el beneficio
de la empresa y el presupuesto total del proyecto.

## **Costes directos**


Los costes directos comprenden aquellos gastos que son atribuidos de manera específica a la ejecución del proyecto. Estos costes incluyen, por ejemplo, los costes de
materiales y equipos necesarios, así como los gastos de adquisición de licencias y software, y salarios del personal directamente involucrado en el proyecto.

### **Recursos materiales**


En el contexto de este proyecto, se ha requerido el uso de un ordenador portátil
como herramienta fundamental para su realización. Se estima que la vida útil de este
equipo será de aproximadamente 4 años. En la Tabla VI.1 se muestra el gasto estimado
del ordenador durante el proyecto.


**Material** **Coste** **Tiempo de uso** **Precio total**


Ordenador portátil 900 e 3 meses 56.25 e


**Total** **56.25** e


Tabla VI.1: Coste de los recursos materiales


Página 159 de 162


Presupuesto

### **Software**


Durante la ejecución del proyecto, se han utilizado distintos software, entre ellos
MATLAB, Simulink y UgCS. Aunque se ha mencionado anteriormente que los dos
primeros son de licencia libre o versiones estudiantiles, es importante tener en cuenta
que para su uso en un entorno empresarial se requeriría la adquisición de las licencias
correspondientes. En la Tabla VI.2 pueden verse reflejados dichos costes.


**Material** **Coste** **Tiempo de uso** **Precio total**


Licencia de MATLAB 800 e/año 3 meses 200.00 e


UgCS 0.00 e/año 3 meses 0.00 e


**Total** **200.00** e


Tabla VI.2: Coste de las licencias

### **Recursos humanos**


Las horas trabajadas por un Ingeniero Técnico Aeronáutico en el desarrollo del
programa han sido estimadas en 50e/hora. Estas horas están relacionadas directamente con las actividades específicas del proyecto, como el diseño, la programación, la
simulación y la validación de trayectorias de aeronaves. En la Tabla VI.3 se muestran
los gastos totales de este recurso.


**Personal** **Sueldo** **Tiempo** **Precio total**


Ingeniero Técnico Aeroespacial 50.00 e/h 480 horas 24,000.00 e


**Total** **24,000.00** e


Tabla VI.3: Coste de los recursos humanos

## **Costes indirectos**


No se han considerado los costos relacionados con desplazamientos, consumo de
energía eléctrica, conexión a internet, y otros consumibles, debido a la naturaleza del
proyecto que se lleva a cabo en el domicilio familiar, lo cual dificulta la estimación
precisa de estos aspectos.


Página 160 de 162


Martín José Caro Sanz Trabajo Fin de Grado

## **Costes totales**


Los costes totales, que incluyen los costes directos e indirectos se muestran en la
Tabla VI.4.


**Concepto** **Coste**


Recursos humanos 24,000.00 e


Recursos materiales 56.25 e


Software 200.00 e


**Total** **24,256.25** e


Tabla VI.4: Coste total

### **Beneficio**


El beneficio que obtendrá la empresa se estima en un 20 % de los costes totales
del proyecto. Este porcentaje refleja la ganancia adicional que la empresa espera obtener como resultado de su participación en el proyecto. Además, aunque no se hayan
determinado, el beneficio también puede destinarse a cubrir los costes indirectos del
proyecto, así como a la inversión en desarrollo futuro y crecimiento. El beneficio total
es por tanto 4,851.25e

## **Presupuesto total del proyecto**


El presupuesto total del proyecto es la suma de los costes directos, que representan
los gastos necesarios para su ejecución, sus impuestos (con la inclusión del 21 % del
Impuesto sobre el Valor Añadido), y el beneficio, que refleja la ganancia esperada por
parte de la empresa. En la Tabla VI.5 se puede observar el desglose económico y el
presupuesto total del proyecto.


Página 161 de 162


Presupuesto


**Concepto** **Coste**


Costes directos 24,256.25 e


IVA 5,093.81 e


Beneficio 4,851.25 e


**Total** **34,210.31** e


Tabla VI.5: Desglose económico


**El presupuesto total del proyecto es treinta y cuatro mil doscientos diez**
**euros con treinta y un céntimos**


Página 162 de 162



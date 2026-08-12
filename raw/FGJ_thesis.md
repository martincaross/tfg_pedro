## Universidad de Sevilla Escuela T´ecnica Superior de Ingenier´ıa Tesis Doctoral

## Sistemas de Control y Guiado para Veh´ıculos A´ereos No Tripulados: Dise˜no de Algoritmos y Sistemas Embarcados

##### Tesis presentada en el programa “Dise˜no Avanzado en Ingenier´ıa Mec´anica”, para la obtenci´on del t´ıtulo de doctor en la Universidad de Sevilla Autor: Francisco Rafael Gavil´an Jim´enez Director: Rafael V´azquez Valenzuela Dpto. Ingenier´ıa Aeroespacial y Mec´anica de Fluidos Tutor: Miguel P´erez-Saborid S´anchez-Pastor Dpto. Ingenier´ıa Aeroespacial y Mec´anica de Fluidos Sevilla. Noviembre, 2012


# Resumen

En esta tesis se trata el problema de dise˜no de sistemas de control de vuelo para aviones no


tripulados, considerando de forma integral el dise˜no de leyes de control y guiado, junto con los


sistemas necesarios para el vuelo aut´onomo. Estas leyes tienen como objetivo el seguimiento de


una trayectoria de referencia generada previamente.


En primer lugar, partiendo del estudio del estado del arte, se propone una arquitectura gene

ral del sistema de control de vuelo. Esto permite tener una visi´on global de todos los sistemas


necesarios, as´ı como de las interfaces entre ellos. Esta arquitectura servir´a de hilo conductor de


la tesis, ya que definir´a los distintos subsistemas que se desarrollar´an en los sucesivos cap´ıtu

los.


Entrando en los sistemas de control y guiado, se ha propuesto una aproximaci´on con dos nive

les. En el nivel inferior se tiene el sistema de control de actitud, encargado de seguir consignas


en velocidad, ´angulo de trayectoria y ´angulo de balance; las cuales son generadas por el sistema


de guiado en un nivel superior.


Esta separaci´on permite abordar ambos problemas con estrategias de control distintas, aso

ciadas a los condicionantes de cada uno. As´ı, considerando el problema de control de actitud, se


propondr´an nuevas leyes de control mediante t´ecnicas de control adaptativo no lineal, de forma


que se consiguen leyes v´alidas para toda la envolvente de vuelo del avi´on, a la vez que las leyes de


adaptaci´on permiten lidiar con las incertidumbres del modelo aerodin´amico y propulsivo.


Por otra parte se plantean dos estrategias de guiado complementarias. En primer lugar se


avanzar´a en la aplicaci´on de sistemas de guiado proporcional a aviones no tripulados, obte

niendo una ley simple y robusta, que permite seguir el camino establecido, aunque no ofrece


mecanismos adecuados de sincronizaci´on temporal con la referencia. Partiendo de esta ley de


guiado proporcional, se desarrolla una estrategia avanzada de guiado predictivo, consiguiendo


mejoras en el seguimiento de la referencia, al mismo tiempo que se incorporan mecanismos de


sincronizaci´on temporal con la trayectoria de referencia. En lugar de resolver directamente el


problema de optimizaci´on no lineal, se realiza una linealizaci´on expl´ıcita del movimiento del


avi´on en torno a una soluci´on de guiado factible (proporcionada por la ley de guiado proporcio

nal previamente dise˜nada), resolviendo un problema de optimizaci´on linealizado en torno a esta


soluci´on de referencia. Mediante un proceso iterativo, se consiguen optimizar las se˜nales de con

i


ii Resumen


trol proporcionadas por el guiado sin necesidad de acudir a m´etodos no lineales, y manteniendo


en todo momento una soluci´on factible disponible.


A continuaci´on, teniendo en cuenta que para el sistema de control de actitud es fundamental


disponer de una buena medida de la velocidad aerodin´amica y de los ´angulos de ataque y de


resbalamiento, se plantea el dise˜no de un sistema de medida de datos aerodin´amicos espec´ıfico


para la aeronave con la que se est´a trabajando. A partir de un estudio de los errores introducidos


en las medidas en funci´on de la geometr´ıa de este sistema (as´ı como a la instalaci´on del mismo


en el propio avi´on), se proporciona un dise˜no a medida para conseguir una buena precisi´on con


un coste reducido. Se realizan adem´as ensayos en t´unel aerodin´amico, en los que se comprueba


que el error obtenido es acorde con las predicciones realizadas.


En el cap´ıtulo siguiente se aborda el desarrollo del sistema de navegaci´on de la aeronave, el


cual se encarga de proporcionar medidas de la posici´on y de la actitud de la misma. As´ı se


introduce una versi´on del filtro extendido de Kalman que hace uso de una linealizaci´on basada


en productos de cuaterniones, al mismo tiempo que se consigue una discretizaci´on exacta.


Esto permite obtener estimaciones de las variables de estado sin necesidad de normalizar los


cuaterniones, debido a que preserva la norma unidad gracias a la formulaci´on empleada.


Para finalizar la tesis, se trata el problema del desarrollo del hardware y del software embarca

do que haga posible la implementaci´on en el avi´on de las leyes de control y guiado desarrolladas


en esta disertaci´on, abriendo as´ı la posibilidad de realizar ensayos en vuelo en etapas futuras.


As´ı se hace una descripci´on de la arquitectura del computador de vuelo desarrollado a tal efecto,


as´ı como de los dem´as sensores necesarios para permitir el vuelo aut´onomo del avi´on.


# Agradecimientos

En primer lugar, quiero mostrar mi m´as profunda gratitud a mi director, Rafael V´azquez. Sin


sus consejos y supervisi´on no hubiera sido posible este trabajo. Debo agradecerle la motivaci´on


que me ha proporcionado en todo momento, la cual me ha servido de inestimable ayuda para


llevar a cabo esta tesis.


Doy las gracias tambi´en a Dami´an Rivas, por darme la oportunidad de incorporarme al De

partamento, a Sergio Esteban, por tantas horas dedicadas a la construcci´on del avi´on, as´ı como

a los dem´as miembros del Area de Ingenier´ıa Aeroespacial: Alfonso Valenzuela, Antonio Corra- [´]


les, Antonio Franco y Carlos Ant´unez, por formar un excelente entorno de trabajo. Tambi´en


debo agradecer a Andr´es Fern´andez, Vicente Payo y Javier Galnares su excelente trabajo en el


Laboratorio de Ingenier´ıa Aeroespacial, el cual ha ayudado a que esta tesis sea posible.


Quiero tambi´en mostrar mi gratitud a Miguel P´erez-Saborid, por haber tutorado esta tesis;


as´ı como al personal del Laboratorio de Mec´anica de Fluidos: Manuel Gonz´alez, Jos´e Tejada y


Benjamin C. F. Elliott por su inestimable ayuda para llevar a cabo los ensayos en el t´unel de


viento.


Agradezco tambi´en a Eduardo Fern´andez Camacho y a Jos´e Angel Acosta Rodr´ıguez, coau- [´]


tores de algunas publicaciones que han dado lugar a esta tesis, su colaboraci´on y rigor cient´ıfico


en las investigaciones desarrolladas.


Y lo m´as importante, debo agradecer a mi madre y mis hermanas todo su apoyo durante


estos a˜nos, y muy especialmente a mi padre, quien siempre me anim´o a seguir adelante, y cuyo


recuerdo me ha servido de infinita motivaci´on para llevar a cabo esta tesis.


Finalmente quiero agradecer a Alicia, la persona con quien comparto mi vida, su constante


apoyo y compresi´on en todo momento. Sin ella no hubiera sido posible.


A todos, gracias de coraz´on.


Francisco Gavil´an Jim´enez.


iii


P´agina en blanco



iv


# ´Indice general

Agradecimientos III


´Indice general V


IX
´Indice de figuras


1. Introducci´on 1


1.1. Objetivos . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 2


1.2. Arquitectura del sistema de control de vuelo . . . . . . . . . . . . . . . . . . . . 4


1.3. Estructura de la tesis y contribuci´on original . . . . . . . . . . . . . . . . . . . . 10


2. Modelo General del Sistema 15


2.1. Modelos geof´ısicos y atmosf´ericos . . . . . . . . . . . . . . . . . . . . . . . . . . 18


2.1.1. Forma de la Tierra . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18


2.1.2. Gravedad . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20


2.1.3. Atm´osfera . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21


2.2. Modelos de avi´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22


2.2.1. Modelo no lineal de 6 grados de libertad . . . . . . . . . . . . . . . . . . 23


2.2.2. Modelo de 3 grados de libertad . . . . . . . . . . . . . . . . . . . . . . . 30


2.3. Estimaci´on de par´ametros . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32


2.3.1. Estimaci´on de par´ametros aerodin´amicos . . . . . . . . . . . . . . . . . . 33


2.3.2. Estimaci´on de par´ametros del modelo propulsivo . . . . . . . . . . . . . . 39


3. Dise˜no de Sistemas de Control de Actitud 43


3.1. Revisi´on del estado del arte . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44


3.2. Modelo de la din´amica longitudinal del avi´on . . . . . . . . . . . . . . . . . . . . 48


3.3. Controlador de velocidad aerodin´amica . . . . . . . . . . . . . . . . . . . . . . . 51


3.3.1. Controlador de velocidad con saturaciones en el empuje . . . . . . . . . . 54


3.3.2. Incorporaci´on del modelo de motor en el controlador de velocidad . . . . 58


3.4. Control del ´angulo de trayectoria . . . . . . . . . . . . . . . . . . . . . . . . . . 64


3.4.1. Movimiento en el plano vertical . . . . . . . . . . . . . . . . . . . . . . . 65


3.4.2. Extensi´on del controlador para virajes uniformes . . . . . . . . . . . . . . 72


v


vi ´INDICE GENERAL


3.5. Resultados de simulaci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77


4. Dise˜no de Sistemas de Guiado 89


4.1. Revisi´on del estado del arte . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90


4.1.1. Leyes de guiado cl´asicas . . . . . . . . . . . . . . . . . . . . . . . . . . . 90


4.1.2. Leyes de guiado modernas . . . . . . . . . . . . . . . . . . . . . . . . . . 92


4.2. Dise˜no de un Sistema de Guiado Proporcional . . . . . . . . . . . . . . . . . . . 96


4.2.1. Ley de guiado proporcional basada en fuerzas . . . . . . . . . . . . . . . 98


4.3. Sistema de Guiado basado en Control Predictivo . . . . . . . . . . . . . . . . . . 102


4.3.1. Modelo de avi´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103


4.3.2. Predicci´on del estado . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106


4.3.3. Estimador de perturbaciones . . . . . . . . . . . . . . . . . . . . . . . . . 110


4.3.4. Restricciones del problema . . . . . . . . . . . . . . . . . . . . . . . . . . 112


4.3.5. Funci´on objetivo . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113


4.3.6. C´alculo de la se˜nal de control . . . . . . . . . . . . . . . . . . . . . . . . 119


4.4. Resultados de simulaci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122


4.5. Aplicaciones al guiado de veh´ıculos espaciales . . . . . . . . . . . . . . . . . . . 135


4.5.1. Modelo del problema de rendezvous . . . . . . . . . . . . . . . . . . . . . 138


4.5.2. Predicci´on del estado . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143


4.5.3. Definici´on de la funci´on objetivo . . . . . . . . . . . . . . . . . . . . . . . 144


4.5.4. C´alculo de las se˜nales de control . . . . . . . . . . . . . . . . . . . . . . . 145


4.5.5. Satisfacci´on robusta de las restricciones . . . . . . . . . . . . . . . . . . . 146


4.5.6. Estimador en l´ınea de perturbaciones . . . . . . . . . . . . . . . . . . . . 148


4.5.7. Resultados de simulaci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . 149


4.5.8. Extensi´on del MPC a sistemas no lineales particulares . . . . . . . . . . . 154


5. Dise˜no del Sistema de Datos Aerodin´amicos 165


5.1. Introducci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 165


5.1.1. Introducci´on a la anemometr´ıa . . . . . . . . . . . . . . . . . . . . . . . . 166


5.1.2. Sistemas de datos aerodin´amicos en UAVs ligeros . . . . . . . . . . . . . 170


5.2. Sistema de medida de la presi´on total y est´atica . . . . . . . . . . . . . . . . . . 171


5.2.1. Errores asociados a la configuraci´on del sistema . . . . . . . . . . . . . . 171


5.2.2. Selecci´on de la configuraci´on del sistema de Pitot y est´atica . . . . . . . 179


5.2.3. Sensores de presi´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 181


5.3. Sistema de medida de ´angulo de ataque y resbalamiento . . . . . . . . . . . . . 182


5.4. Dise˜no de la lanza de anemometr´ıa . . . . . . . . . . . . . . . . . . . . . . . . . 184


5.5. Ensayos en t´unel aerodin´amico . . . . . . . . . . . . . . . . . . . . . . . . . . . . 189


5.5.1. Ensayos de insensibilidad del sistema de Pitot y est´atica . . . . . . . . . 189


5.5.2. Ensayo del sistema completo integrado en el morro . . . . . . . . . . . . 193


´INDICE GENERAL vii


6. Dise˜no del Sistema de Navegaci´on 197


6.1. Introducci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 197


6.2. Antecedentes y contribuci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 198


6.3. Filtro de Kalman. Cuaterniones . . . . . . . . . . . . . . . . . . . . . . . . . . . 200


6.3.1. KF para sistemas lineales . . . . . . . . . . . . . . . . . . . . . . . . . . 200


6.3.2. Cuaterniones . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 202


6.4. MEKF Discreto para UAVs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 206


6.4.1. Estimaci´on a priori . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 208


6.4.2. Variables de error. Covarianza . . . . . . . . . . . . . . . . . . . . . . . . 208


6.4.3. Medidas linealizadas . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 212


6.4.4. Filtro de Kalman Extendido Multiplicativo Discreto . . . . . . . . . . . . 213


6.5. Simulaciones . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 215


7. Desarrollo del Computador de Vuelo 221


7.1. Introducci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 221


7.2. Implementaci´on hardware . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 226


7.2.1. Arquitectura general . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 226


7.2.2. Placa base . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 226


7.2.3. Placa FPGA . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 229


7.3. Implementaci´on software . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 241


7.3.1. Ensayos de respuesta en tiempo real . . . . . . . . . . . . . . . . . . . . 245


8. Conclusiones y trabajos futuros 249


Bibliograf´ıa 257


Appendices 266


A. Sistemas de Referencia 267


A.1. Matrices de transformaci´on . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 269


B. Sistema b´asico de control lateral-direccional 271


B.1. Modelo linealizado de la din´amica lateral-direccional . . . . . . . . . . . . . . . . 271


B.2. Controlador LQR con t´ermino integral . . . . . . . . . . . . . . . . . . . . . . . 272


C. Aproximaci´on de la ecuaci´on del predicci´on 275


P´agina en blanco



viii


# ´Indice de figuras

1.1. Im´agenes del C´efiro UAV . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 3


1.2. Arquitectura general . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7


2.1. Estructura general de un modelo de avi´on. . . . . . . . . . . . . . . . . . . . . . 15


2.2. Integraci´on de DATCOM y TORNADO para el modelado aerodin´amico . . . . . 35


2.3. Par´ametros del modelo de coeficiente C Z S . . . . . . . . . . . . . . . . . . . . . . 36

2.4. Par´ametros del modelo de coeficiente C X S . . . . . . . . . . . . . . . . . . . . . . 36

2.5. Par´ametros del modelo de coeficiente C Y S . . . . . . . . . . . . . . . . . . . . . . 37

2.6. Par´ametros del modelo de coeficiente C l S . . . . . . . . . . . . . . . . . . . . . . 37

2.7. Par´ametros del modelo de coeficiente C m S . . . . . . . . . . . . . . . . . . . . . . 38

2.8. Par´ametros del modelo de coeficiente C n S . . . . . . . . . . . . . . . . . . . . . . 38


2.9. Bancada de la h´elice en el t´unel de viento. . . . . . . . . . . . . . . . . . . . . . 39


2.10. Coeficiente de tracci´on de la h´elice obtenido en ensayos en t´unel de viento . . . . 40


2.11. Coeficiente de potencia de la h´elice obtenido en ensayos en t´unel de viento . . . 40


3.1. Entradas y salidas del sistema de control de actitud . . . . . . . . . . . . . . . . 43


3.2. Fuerzas, momentos y ´angulos en el problema longitudinal (φ = 0). . . . . . . . . 49


3.3. Coeficiente de tracci´on de la h´elice . . . . . . . . . . . . . . . . . . . . . . . . . 59


3.4. Diagrama de bloques del controlador adaptativo de velocidad . . . . . . . . . . . 64


3.5. Esquema de los filtros en las consignas. . . . . . . . . . . . . . . . . . . . . . . . 79


3.6. Evoluci´on temporal de V a y γ . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80


3.7. Evoluci´on temporal de F T y δ e . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80


3.8. Evoluci´on temporal de los par´ametros estimados por la ley de control 3 . . . . . 81


3.9. Evoluci´on temporal de los par´ametros estimados por la ley de control 5 . . . . . 81


3.10. Evoluci´on temporal de la velocidad aerodin´amica y del ´angulo de trayectoria . . 82


3.11. Se˜nales de control en el command filter . . . . . . . . . . . . . . . . . . . . . . . 83


3.12. Evoluci´on temporal de los par´ametros estimados por la ley de control 4. . . . . . 84


3.13. Evoluci´on de la V a, γ, φ y β . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85


3.14. Evoluci´on de los par´ametros estimados por el controlador 6 . . . . . . . . . . . . 85


3.15. Evoluci´on de V a, γ y φ con consignas del sistema de guiado . . . . . . . . . . . . 87


4.1. Entradas y salidas del sistema de guiado. . . . . . . . . . . . . . . . . . . . . . . 90


ix


x ´INDICE DE FIGURAS


4.2. Esquema de la ley cl´asica de guiado proporcional. . . . . . . . . . . . . . . . . . 91


4.3. Guiado proporcional (movimiento en un plano horizontal). . . . . . . . . . . . . 97


4.4. Esquema de la trayectoria circular calculada por el guiado horizontal. . . . . . . 99


4.5. Modelo de avi´on en el guiado predictivo. . . . . . . . . . . . . . . . . . . . . . . 104


4.6. MPC basado en tramos rectil´ıneos . . . . . . . . . . . . . . . . . . . . . . . . . . 104


4.7. MPC basado en tramos de curvatura constante . . . . . . . . . . . . . . . . . . 105


4.8. Oscilaciones en el sistema de guiado debido a la sincronizaci´on . . . . . . . . . . 114


4.9. Distancia entre el avi´on y el segmento de vuelo de referencia. . . . . . . . . . . . 115


4.10. Proyecci´on de la posici´on del avi´on sobre el segmento de referencia. . . . . . . . 117


4.11. Iteraciones guiado predictivo. Perfil horizontal . . . . . . . . . . . . . . . . . . . 121


4.12. Iteraciones guiado predictivo. Perfil vertical . . . . . . . . . . . . . . . . . . . . 121


4.13. Evoluci´on del valor de la funci´on de coste del guiado . . . . . . . . . . . . . . . 122


4.14. Vista en planta de la misi´on de referencia. . . . . . . . . . . . . . . . . . . . . . 124


4.15. Vista tridimensional de la misi´on de referencia considerada. . . . . . . . . . . . . 124


4.16. Vista en planta del camino seguido por el avi´on con guiado proporcional . . . . 125


4.17. Perfil vertical del camino seguido con guiado proporcional . . . . . . . . . . . . . 126


4.18. Vista tridimensional del camino seguido con guiado proporcional . . . . . . . . . 126


4.19. Trayectoria seguida por el avi´on con guiado proporcional . . . . . . . . . . . . . 127


4.20. Vista en planta del camino seguido usando el guiado predictivo . . . . . . . . . . 127


4.21. Perfil vertical del camino seguido usando el guiado predictivo . . . . . . . . . . . 128


4.22. Vista tridimensional del camino seguido usando el guiado predictivo . . . . . . . 128


4.23. Trayectoria seguida usando el guiado predictivo . . . . . . . . . . . . . . . . . . 129


4.24. Modelo de perturbaciones como proceso estoc´astico . . . . . . . . . . . . . . . . 130


4.25. Evoluci´on temporal de la velocidad y direcci´on del viento. . . . . . . . . . . . . 131


4.26. Perfil horizontal de la trayectoria. Guiado predictivo con perturbaciones . . . . . 131


4.27. Perfil vertical de la trayectoria. Guiado predictivo con perturbaciones . . . . . . 132


4.28. Vista tridimensional del camino seguido. Guiado predictivo con perturbaciones . 132


4.29. Trayectoria seguida, usando el guiado predictivo con perturbaciones . . . . . . . 133


4.30. Maniobra con viraje de 180 [◦] . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134


4.31. Sistema de referencia LVLH. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 140


4.32. Regi´on LOS. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141


4.33. Controlador rendezvous sin satisfacci´on robusta de restricciones . . . . . . . . . 151


4.34. Controlador robusto en presencia de perturbaciones . . . . . . . . . . . . . . . . 151


4.35. Evoluci´on temporal de las variables de estado durante el rendezvous. . . . . . . 152


4.36. Costes de misi´on obtenidos en el an´alisis de Monte Carlo . . . . . . . . . . . . . 154


4.37. Simulaci´on ´orbita el´ıptica . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154


4.38. Trayectorias planificadas para la maniobra de rendezvous . . . . . . . . . . . . . 163


4.39. Valor de la funci´on objetivo a durante el proceso iterativo. . . . . . . . . . . . . 163


4.40. Secuencia de pulsos de los actuadores . . . . . . . . . . . . . . . . . . . . . . . . 164


´INDICE DE FIGURAS xi


5.1. Esquema tubo de Pitot. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167


5.2. Instalaci´on de un sensor de ´angulo de resbalamiento en un AV-8B Harrier II . . 168


5.3. Sensor de presi´on diferencial y sensor buscador de presi´on nula . . . . . . . . . . 168


5.4. Instalaci´on de un sensor de ´angulo de ataque de diferencia de presi´on nula. . . . 169


5.5. Ensayo de insensibilidad de tubo de peque˜na apertura. . . . . . . . . . . . . . . 172


5.6. Ensayo de insensibilidad de tubo de peque˜na apertura. . . . . . . . . . . . . . . 172


5.7. Ensayo de insensibilidad del tubo con boca biselada, a M = 0,26. . . . . . . . . 173


5.8. Cabeza semiesf´erica ensayada por el NACA. . . . . . . . . . . . . . . . . . . . . 173


5.9. Ensayo de insensibilidad del tubo con entrada c´onica a 30 [◦] . . . . . . . . . . . . . 174


5.10. Distribuciones de presiones a lo largo de un tubo alineado con la corriente. . . . 175


5.11. Efecto de la base del tubo en la medida de est´atica . . . . . . . . . . . . . . . . 176


5.12. Distribuci´on de presiones alrededor de un cilindro a α = 45 [◦] y M = 0,2. . . . . . 177


5.13. Errores en lectura de presi´on est´atica debidos a la posici´on de los orificios . . . . 178


5.14. Error en lectura de est´atica frente al ´angulo de ataque del dise˜no con 10 orificios. 179


5.15. Efecto del di´ametro de los orificiones en los errores en la presi´on est´atica . . . . 179


5.16. Errores en lectura de presi´on est´atica para diferentes acabados de los orificios . . 180


5.17. Errores en lectura de presi´on est´atica frente a la distancia del extremo del morro 180


5.18. Decisiones de dise˜no derivadas de los ensayos de [Grac 80]. . . . . . . . . . . . . 180


5.19. Error del sensor en la medici´on de velocidad aerodin´amica. . . . . . . . . . . . . 182


5.20. Esquema de una de las veletas empleadas en el sistema de datos aerodin´amicos . 184


5.21. Variaci´on del ´angulo de ataque local con la distancia al fuselaje . . . . . . . . . 184


5.22. Vista general del dise˜no de lanza de anemometr´ıa. . . . . . . . . . . . . . . . . . 186


5.23. Anclaje del sistema de anemometr´ıa . . . . . . . . . . . . . . . . . . . . . . . . . 186


5.24. Vista del C´efiro UAV con el sistema de anemometr´ıa instalado . . . . . . . . . . 187


5.25. Despiece del dise˜no de lanza de anemometr´ıa. . . . . . . . . . . . . . . . . . . . 188


5.26. Montaje del ensayo de insensibilidad del sistema de Pitot y est´atica . . . . . . . 190


5.27. Error en la presi´on din´amica ante variaciones del ´angulo de ataque . . . . . . . . 192


5.28. Error en la presi´on est´atica ante variaciones del ´angulo de ataque . . . . . . . . 192


5.29. Error en la presi´on din´amica ante variaciones del ´angulo de resbalamiento . . . . 194


5.30. Error en la presi´on est´atica ante variaciones del ´angulo de resbalamiento . . . . 194


5.31. Montaje del morro del C´efiro en el t´unel aerodin´amico . . . . . . . . . . . . . . 195


5.32. Velocidad medida por el sistema de anemometr´ıa . . . . . . . . . . . . . . . . . 196


5.33. Error relativo en la medida de la velocidad . . . . . . . . . . . . . . . . . . . . . 196


6.1. Componentes del vector de posici´on. . . . . . . . . . . . . . . . . . . . . . . . . 217


6.2. Componentes del vector velocidad. . . . . . . . . . . . . . . . . . . . . . . . . . 217


6.3. Cuaterniones. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 218


6.4. Componentes del sesgo de la aceleraci´on medida por la IMU. . . . . . . . . . . . 218


6.5. Componentes del sesgo de la velocidad angular medida por la IMU. . . . . . . . 219


xii ´INDICE DE FIGURAS


7.1. Arquitectura general del computador de vuelo. . . . . . . . . . . . . . . . . . . . 227


7.2. Placa base HERCULES II. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 228


7.3. Placa Hollybush 1 HB1-400. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 231


7.4. Interfaz exterior del m´odulo FPGA. . . . . . . . . . . . . . . . . . . . . . . . . . 231


7.5. Arquitectura implementada en la FPGA. . . . . . . . . . . . . . . . . . . . . . . 234


7.6. Se˜nales PWM en servos radio control . . . . . . . . . . . . . . . . . . . . . . . . 236


7.7. Env´ıo y respuesta de la IMU. N´umero de serie. . . . . . . . . . . . . . . . . . . . 238


7.8. Montaje del motor del avi´on. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 240


7.9. Estructura del software embarcado. . . . . . . . . . . . . . . . . . . . . . . . . . 243


7.10. Tiempo medido entre dos ejecuciones consecutivas del proceso de tiempo real. . 246


7.11. Histograma de tiempos de muestreo . . . . . . . . . . . . . . . . . . . . . . . . . 246


# Acr´onimos

CPU Central Processor Unit


DATCOM DATa COMpendium


DSP Digital Signal Processor


EKF Extended Kalman Filter


ESC Electronic Speed Controller


IMU Inertial Measurement Unit


ISA International Standard Atmosphere


FC Flight Computer


FDR Flight Data Recorder


FPGA Field Programmable Gate Array


GPIO General Purpose Input Output


GPS Global Positioning System

GTO Generador de Trayectorias Optimas [´]


HCW Hill-Clohessy-Wiltshire


KF Kalman Filter


LOS Line Of Sight


MEKF Filtro Extendido Multiplicativo de Kalman


MEMS Microelectromechanical Systems


MIMO Multiple Input Multiple Output


MPC Model Predictive Control


NACA National Advisory Committee for Aeronautics


NASA National Aeronautics and Space Administration


PAM Pulse Amplitude Modulated


PN Proportional Navigation


PWM Pulse Width Modulated


RTOS Real Time Operating System


SCG Sistema de Control y Guiado


SINTONIA SIstemas No Tripulados Orientados al Nulo Impacto Ambiental


SISO Single Input Single Output



xiii


xiv ´INDICE DE FIGURAS


UART Universal Asynchronous Receiver-Transmitter


UAV Unmanned Aerial Vehicle


USAF United States Air Force


# Cap´ıtulo 1 Introducci´on

En los ´ultimos a˜nos, los aviones no tripulados (UAVs) han experimentado un gran auge,


resultando de inter´es en numerosas aplicaciones. Al carecer de piloto, este tipo de aeronaves


tienen enormes ventajas que las hacen muy atractivas para multitud de misiones, tanto en el


´ambito civil como militar.


Desde un punto de vista hist´orico, fue sin duda la industria militar la que impuls´o el desarrollo


de los aviones no tripulados. As´ı, en la d´ecada de los 60 ya se usaban estos veh´ıculos como


blancos a´ereos para labores de entrenamiento y de ensayo de sistemas de defensa antia´erea.


Fue durante la guerra de Vietnam, cuando se comenz´o a explotar el potencial de los aviones no


tripulados en escenarios b´elicos. Un ejemplo es el“Ryan Firebee”, el cual se usaba para misiones


de reconocimiento en zonas hostiles. Estos aviones permit´ıan a la USAF aumentar su capacidad


operacional, ya que con estas aeronaves no se asum´ıa el riesgo de perder ninguna vida, con lo


que permit´ıan la realizaci´on de misiones consideradas demasiado arriesgadas para la aviaci´on


tripulada.


Ya en las d´ecadas de los 80 y 90, con la miniaturizaci´on de la electr´onica, comenz´o a verse un


desarrollo exponencial de estas aeronaves. El aumento de la potencia de c´alculo y la reducci´on de


peso de los computadores embarcados permiti´o extender notablemente el campo de aplicaci´on


de los UAVs. En la actualidad, puede encontrase una gran variedad de aviones no tripulados en


los ej´ercitos de los distintos pa´ıses, realizando labores que van desde el reconocimiento y apoyo


a fuerzas terrestres (como es el caso de los micro UAVs como el “FQM-151 Pointer” con un


peso de 4 kilos), hasta operaciones de combate (con UAVs armados), como el “General Atomics


MQ-9 Reaper” de 4.8 toneladas de peso.


Aparte de estas aplicaciones militares, en la ´ultima d´ecada se ha visto un creciente inter´es en


el uso de estos aviones en misiones civiles. En especial, puede constatarse un notable desarrollo


de UAVs ligeros y medios (con pesos comprendidos entre los 5 y 200 kilos), los cuales presentan


unos costes de construcci´on y desarrollo notablemente inferiores a los de la aviaci´on tripulada,


adem´as pueden ser desplegados muy f´acilmente en cualquier escenario y presentan unos costes


1


2 CAP [´] ITULO 1. INTRODUCCI ON [´]


de operaci´on bastante m´as reducidos [1] . Esto ha permitido ver estas aeronaves en campos como


la monitorizaci´on de cultivos, vigilancia de fronteras, control de incendios forestales, vigilancia


de parques naturales y un largo etc´etera.


Como se puede intuir, un pilar clave para el desarrollo de los aviones no tripulados es contar


con sistemas autom´aticos de control y guiado que permitan el vuelo aut´onomo con la suficiente


fiabilidad y eficiencia. Hay que tener en cuenta que los aviones son sistemas inherentemente no


lineales en los que est´an presentes fuerzas y momentos aerodin´amicos dif´ıciles de modelar. Esto


complica el desarrollo de sistemas de control y guiado, ya que resulta complejo garantizar la


estabilidad de los controladores en toda la envolvente de vuelo, en presencia de tantas incerti

dumbres. En este sentido, existen muchas aproximaciones a los sistemas de control y guiado que


han sido implementados con buenos resultados, sin embargo, este campo de investigaci´on dista


mucho de estar cerrado, y en la actualidad hay un notable inter´es en la comunidad cient´ıfica


por desarrollar leyes de control y guiado cada vez m´as robustas y eficaces.


Otro campo que est´a experimentando notables avances (sobre todo en los UAVs ligeros) es el


de la avi´onica embarcada. Hay que tener en cuenta que en el mercado pueden encontrase con


facilidad sistemas y equipos necesarios para el vuelo aut´onomo, dise˜nados bajo los requisitos


de la aviaci´on comercial. Sin embargo, la mayor´ıa de esos equipos tienen un tama˜no, peso y


coste que los hacen inviables para ser embarcados en UAVs ligeros. Por este motivo, resulta


interesante realizar avances desde el punto de vista hardware, con el fin de conseguir desarrollar


computadores y sensores embarcables en este tipo de UAVs, satisfaciendo sus requerimientos


de peso y coste.


Estos dos ´ultimos puntos sirven de motivaci´on para el desarrollo de esta tesis doctoral. El


objetivo de la misma ser´a dise˜nar sistemas de control y guiado avanzados que permitan el vuelo


aut´onomo de un avi´on de acuerdo a un plan de vuelo establecido. Adem´as, se investigar´a en el


desarrollo de la plataforma hardware que permita implementar las leyes de control dise˜nadas. El


objetivo final (que queda fuera del alcance de esta tesis) es la futura implementaci´on y prueba


en vuelo de estos sistemas en un UAV ligero desarrollado en el Departamento de Ingenier´ıa


Aeroespacial de la Universidad de Sevilla, al cual pertenece el autor de esta disertaci´on.

### 1.1. Objetivos


Como punto de partida de esta tesis, se dispone de un avi´on no tripulado (denominado C´efiro

UAV) desarrollado y construido por el Area de Ingenier´ıa Aeroespacial de la Universidad de [´]


Sevilla, en cuyo proceso ha participado activamente el autor de esta disertaci´on. As´ı, se dispone


de un primer prototipo operativo, con el cual se han realizado varios vuelos de prueba, pero


1 Es de se˜nalar que el hecho de no llevar piloto, no s´olo permite ahorrar en el coste horario del mismo, sino que
tambi´en conlleva una importante reducci´on de peso (debido al propio piloto y a todos los sistemas de seguridad
asociados).


1.1. OBJETIVOS 3


Figura 1.1: Im´agenes del C´efiro UAV. Izquierda: primer prototipo. Derecha: segundo prototipo.


que carece de instrumentaci´on alguna que permita implementar en ´el sistemas de control de


vuelo.


De esta forma, el autor de esta disertaci´on inicia la construcci´on de un segundo prototipo, con


algunas modificaciones que permiten la instalaci´on de sensores y computadores embarcados, en


los cuales se puedan implementar leyes de control y guiado que permitan el vuelo aut´onomo


del avi´on.


Por otro lado, tambi´en se dispone en el Area de Ingenier´ıa Aeroespacial de una herramienta [´]


que permite generar planes de vuelo ´optimos (GTO), a partir de una secuencia de puntos de


paso proporcionadas por el usuario.


Con este punto de partida, el objetivo principal de esta tesis es avanzar en el estudio de leyes


de control y guiado que permitan a la aeronave ejecutar cualquier misi´on introducida por el


usuario de acuerdo al plan de vuelo ´optimo. Se pretende obtener leyes de control innovadoras,


que permitan ejecutar la misi´on de forma segura y eficiente.


En este sentido, el problema de control de vuelo se va a dividir en dos niveles. En el nivel


inferior se tiene el sistema de control de actitud, que deber´a encargarse de controlar la velocidad


de vuelo y la actitud del avi´on para cumplir las consignas proporcionadas por el sistema guiado


de nivel superior. De este modo, el sistema de guiado deber´a proporcionar consignas al sistema


de control de actitud para hacer que la aeronave se mantenga en la trayectoria de referencia


deseada.


Entrando en el sistema de control de actitud, el objetivo de esta tesis ser´a desarrollar leyes


adaptativas, no lineales, que permitan garantizar la estabilidad del avi´on en un amplio rango de


puntos de operaci´on, al mismo tiempo que dispongan de mecanismos de adaptaci´on para lidiar


con las incertidumbres asociadas a las fuerzas y momentos aerodin´amicos del mismo.


Por otra parte, considerando el sistema de guiado, el objetivo es avanzar en leyes que permitan


seguir eficientemente una trayectoria de referencia 4D (esto es, cumpliendo los tiempos de paso


4 CAP [´] ITULO 1. INTRODUCCI ON [´]


por cada punto establecidos por el GTO), y que dispongan de mecanismos de adaptaci´on de


perturbaciones externas (como el viento) que permitan anticiparse a las mismas para cumplir


la misi´on satisfactoriamente.


Para implementar estos sistemas de control y guiado, se propondr´a una arquitectura general


del sistema de control de vuelo, identificando qu´e sistemas de sensores son necesarios, esta

bleciendo al mismo tiempo las interfaces entre estos sistemas. Concretamente, como se ver´a


posteriormente, se tiene necesidad de disponer de un sistema de datos aerodin´amicos que pro

porcione la orientaci´on de la aeronave y la velocidad respecto a la corriente incidente, as´ı como


un sistema de navegaci´on que proporcione la posici´on, velocidad y actitud de la aeronave en


cada momento.


En este sentido, otro de los objetivos de esta tesis ser´a desarrollar un sistema de datos ae

rodin´amicos adaptado a las necesidades concretas del avi´on con el que se est´a trabajando, de


forma que se pueda obtener una precisi´on aceptable con un coste dentro de las limitaciones de


esta tesis.


Por otra parte, se requiere disponer de un sistema de navegaci´on, encargado de proporcionar


medidas de posici´on, velocidad y actitud del avi´on mediante integraci´on de sensores inerciales


y GPS. Debido a la naturaleza distinta de estos sensores, es necesario usar estrategias de inte

graci´on y filtrado, que permitan compensar los errores y sesgos existentes en estos elementos,


lo cual se traduce en la obtenci´on de medidas mucho m´as ajustadas a la realidad. Concreta

mente, en este trabajo se va a profundizar en el Filtro Multiplicativo Extendido de Kalman,


proponiendo una formulaci´on adecuada para aviones no tripulados.


Por ´ultimo, otra de las metas de esta tesis es dise˜nar el computador embarcado que permita


implementar las leyes de control y guiado desarrolladas a lo largo de esta disertaci´on. A partir


de una placa base comercial, se dise˜nar´a el hardware que permita la integraci´on de los distintos


sensores y actuadores en el computador de vuelo. Adem´as, se desarrollar´a el software necesario


para la implementaci´on en tiempo real de las leyes de control y guiado propuestas en esta


tesis.

### 1.2. Arquitectura del sistema de control de vuelo


Para conseguir los objetivos planteados anteriormente, es necesario definir una arquitectura


del sistema de control de vuelo que permita ubicar todos los sistemas necesarios, proporcionando


una visi´on clara de las relaciones y dependencias que se producen entre ellos. Al mismo tiempo,


esto permitir´a al lector tener una visi´on de la tesis en su conjunto, visualizando cada uno de los


elementos como parte de un todo, al mismo tiempo que se muestran los requisitos que deben


cumplir cada uno de los subsistemas que se describir´an en los sucesivos cap´ıtulos.


Haciendo una breve revisi´on de la literatura sobre las arquitecturas propuestas del sistema


1.2. ARQUITECTURA DEL SISTEMA DE CONTROL DE VUELO 5


de control de vuelo, pueden encontrarse numerosos trabajos donde se aborda la estructura


general del sistema de guiado y de control de actitud. Por ejemplo, en [Bear 05] se propone


una estructura multicapa. En ella, se dispone de una estaci´on de tierra, con un generador de


trayectorias que se encarga de calcular una trayectoria de referencia a partir de una lista de


waypoints deseados. Dicha trayectoria se env´ıa por telemetr´ıa a la aeronave, cuyo computador


de a bordo dispone de un control de trayectoria y de un controlador de actitud. El controlador


de trayectoria proporciona referencias en velocidad, rumbo y altitud de vuelo, en funci´on de


los errores respecto de la trayectoria de referencia detectados; mientras que el controlador de


actitud de bajo nivel, que est´a compuesto de tres controladores monovariables independientes,


se encarga de seguir las consignas en velocidad, altitud y rumbo accionando el mando de gases,


el tim´on de profundidad y los alerones respectivamente. Adem´as, es de destacar que la conexi´on


entre el sistema de control de trayectoria y el controlador de actitud es conmutable, de forma


que el propio usuario puede especificar las propias referencias en velocidad, altitud y rumbo,


desactivando el controlador de trayectoria.


La ventaja de esta arquitectura es que da lugar a un sistema bastante simple y f´acil de


implementar. La ley de guiado que permite calcular las correcciones en velocidad rumbo y


altitud podr´ıa estar basada en modelos cinem´aticos o geom´etricos, los cuales resultan simples


y livianos desde el punto de vista computacional, adem´as de existir numerosa literatura al


respecto. Tambi´en se facilita el dise˜no del controlador de actitud, ya que los controladores de


velocidad, rumbo y altitud han sido ampliamente estudiados, pudiendo encontrarse numerosos


ejemplos en la literatura.


Existen otras aproximaciones basadas en los sistemas de control y guiado de misiles (como las


que se pueden encontrar en las referencias [Boyl 99] y [Pedd 08]). En estos casos, se tiene un


sistema de guiado que calcula, a partir de los errores detectados en la trayectoria, las acelera

ciones instant´aneas que deber´ıa tener la aeronave para capturar la trayectoria de referencia. En


un nivel inferior, el sistema de control de actitud se dise˜na para seguir las consignas en acelera

ciones impuestas por el guiado, en lugar de las cl´asicas consignas en velocidad, rumbo o altitud.


Seg´un se sostiene en estos trabajos, el resultado de esta estrategia es un comportamiento m´as


´agil de la aeronave, aunque se complica la formulaci´on de los sistemas de control de bajo nivel,


repercutiendo en una mayor demanda computacional.


Por otra parte, tambi´en pueden encontrarse en la literatura ejemplos de desarrollo de un


sistema de control y guiado de forma integral, el cual es capaz de llevar a cabo las labores


de guiado y control de actitud de forma integrada. Por ejemplo, en la referencia [Kami 98] se


desarrolla un algoritmo basado en “gain scheduling” capaz de llevar a cabo de forma integral


el guiado y el control de un UAV, usando la misma estrategia de control. La ventaja de esta


aproximaci´on es la simplicidad de necesitar un ´unico sistema para llevar a cabo las tareas de


guiado y control del avi´on. Sin embargo, esto puede ser al mismo tiempo un inconveniente, ya


que en esencia los controles de actitud y de posici´on son problemas distintos, de manera que


6 CAP [´] ITULO 1. INTRODUCCI ON [´]


puede resultar beneficioso tratarlos con estrategias de control diferentes.


Con todo esto, en esta tesis se va a proponer una arquitectura del sistema de control y guiado


basada en dos niveles. Por un lado se tiene el sistema de guiado, el cual se encarga del control de


posici´on del avi´on, generando las acciones necesarias para mantener la aeronave en la trayectoria


de referencia, lo que se traduce en consignas en velocidad, ´angulo de trayectoria y ´angulo de


balance. En un nivel inferior, se tiene el sistema de control de actitud, que se encarga de calcular


las deflexiones necesarias de los mandos de vuelo para seguir las referencias calculadas por el


sistema de guiado. Esto va a permitir usar dos estrategias de control distintas para abordar


los problemas de guiado y de control de actitud, ya que tanto los objetivos que deben cumplir


como los requisitos a los que est´an sujetos estos sistemas son distintos.


Entrando en el control de actitud de bajo nivel, su misi´on principal ser´a garantizar la estabili

dad de la aeronave, siguiendo al mismo tiempo las consignas impuestas por el sistema de guiado


con la mayor fidelidad posible. Por otra parte, hay que tener presente que las ecuaciones de la


din´amica de actitud de un avi´on son no lineales, y contienen fuerzas y momentos aerodin´amicos


dif´ıciles de modelar con precisi´on, lo que introduce incertidumbre en el sistema. Considerando


estos requisitos y condicionantes, para el dise˜no del sistema de control de actitud se emplea


una estrategia de control adaptativo no lineal, de manera que se puedan tener garant´ıas de


que las leyes son v´alidas en toda la envolvente de vuelo del avi´on, al mismo tiempo que se


tienen leyes de adaptaci´on para estimar los par´ametros desconocidos existentes en el modelo


del sistema.


En un nivel superior, el sistema de guiado debe calcular las acciones necesarias para mantener


la aeronave en la trayectoria deseada. Hay que tener en cuenta que este sistema no puede


considerarse como un controlador puramente reactivo, que se encargue de anular el error medido


respecto a la referencia, sino que debe anticiparse a los cambios en la trayectoria de referencia


(conocidos a priori) para que el seguimiento de la misma se haga con un vuelo suave y eficiente.


Adem´as, el problema de control de posici´on puede ser descrito por las ecuaciones cinem´aticas del


avi´on, con un tiempo caracter´ıstico notablemente superior al del sistema de control de actitud.


Todo esto hace aconsejable emplear una estrategia de guiado basada en control predictivo,


la cual permite optimizar las se˜nales de control para maximizar los par´ametros de eficiencia


definidos.


Por otra parte, para poder implementar las leyes de control y guiado, estos sistemas necesi

tar´an medidas de las variables de estado del avi´on. Concretamente, el sistema de guiado va a


requerir de un sistema de navegaci´on que proporcione medidas de la posici´on y de la velocidad


del avi´on en cada instante, de manera que puedan ser usadas para calcular las correcciones ne

cesarias. En un nivel inferior, el sistema de control de actitud necesitar´a disponer de medidas de


la orientaci´on del avi´on respecto a tierra, as´ı como medidas de la velocidad del avi´on respecto al


aire (ya que la velocidad aerodin´amica condiciona todas las fuerzas y momentos aerodin´amicos


que act´uan sobre el avi´on). Adem´as para llevar a cabo las tareas de control de velocidad, el


1.2. ARQUITECTURA DEL SISTEMA DE CONTROL DE VUELO 7



























Figura 1.2: Arquitectura general


sistema de control de actitud deber´a disponer de medidas del r´egimen de motor, para poder


controlar as´ı el empuje que proporciona la h´elice.


Todas estas consideraciones est´an recogidas en la figura 1.2, donde se propone la arquitectura


general propuesta en esta tesis. A continuaci´on se van a describir detalladamente cada uno de


los subsistemas que se distinguen en esta imagen.


GENERADOR DE TRAYECTORIAS


Para definir la trayectoria que deber´a seguir el avi´on, en primer lugar es necesario fijar un


plan de vuelo, el cual estar´a compuesto de una ruta y un modo de operaci´on. Existen diver

sas formas de definir la ruta haciendo uso de distintos tipos de descriptores, entre los que se


encuentran:


Waypoints 2D, donde ´unicamente se fijan los puntos de la superficie terrestre que se quieren


sobrevolar.


Waypoints 3D, donde adem´as de fijar los puntos de sobrevuelo, se puede especificar la altitud


de cada punto.


Waypoints 4D, donde se fijan las coordenadas espaciales de los puntos de paso, junto con el


tiempo de paso por cada punto.


8 CAP [´] ITULO 1. INTRODUCCI ON [´]


En cuanto al modo de operaci´on, se deben establecer par´ametros relativos a la configuraci´on


de la aeronave (como la carga de combustible) y par´ametros sobre el tipo de misi´on que se desea


llevar a cabo (m´ınimo consumo, m´axima velocidad de ejecuci´on, m´axima autonom´ıa, etc).


Haciendo uso del plan de vuelo, el generador de trayectorias deber´a ser capaz de generar tra

yectorias eficientes que cumplan con la ruta establecida, de acuerdo a los modos de operaci´on


seleccionados. Para ello, en este sistema se deber´an incluir algoritmos de generaci´on de trayec

torias eficientes en base a los distintos criterios que se requieran (optimizaci´on del consumo, de


la duraci´on de la misi´on, de la velocidad de actuaci´on, etc).


Dada la carga computacional que puede suponer resolver determinados problemas de opti

mizaci´on, estos algoritmos emplear´an un modelo puntual de la aeronave, y no se ejecutar´an


continuamente, s´olo son necesarios al principio y despu´es de cada reconfiguraci´on de la mi

si´on.


Este subsistema se sale del alcance de esta tesis, de modo que se va a considerar como una


entrada al sistema de control de vuelo. Pueden verse algunos ejemplos de generadores de tra

yectorias en [Vale 11, Tsou 11]. Se emplear´a el primero de ellos, el cual ha sido dise˜nado en el


departamento en el que se desarrolla esta tesis.


SISTEMA DE CONTROL Y GUIADO


El sistema de control y guiado deber´a encargarse de generar las se˜nales de control que gobier

nan los mandos de vuelo del avi´on para mantener un vuelo estable y siguiendo la trayectoria


calculada por el generador de trayectorias.


Debido a la complejidad que tendr´ıa tratar de resolver el problema de control y guiado de


una forma integral, se hace necesaria la divisi´on del sistema en dos elementos, de acuerdo a la


jerarqu´ıa mostrada en la figura 1.2. Estos elementos se detallan a continuaci´on:


Control de trayectoria (guiado): a partir de la referencia generada en el sistema anterior,


este controlador deber´a encargarse de mantener la aeronave en dicha referencia.


Se trata de un controlador de alto nivel, el cual no genera se˜nales de control reales (esto es,


no act´ua sobre los mandos del avi´on), sino que genera las referencias adecuadas que deber´a


seguir el sistema de control de actitud (en un nivel inferior), como por ejemplo velocidades,


´angulos de trayectoria o ´angulos de balance.


En la literatura existen diferentes estrategias para resolver este problema (que se suele deno

minar espec´ıficamente como guiado), las cuales se basan en modelos puramente cinem´aticos


(las m´as simples), en modelos din´amicos puntuales, e incluso en modelos de seis grados de


libertad (en las cuales se integran los problemas de guiado y de control de actitud).


Control de actitud: se trata del controlador de m´as bajo nivel, el cual genera las ´ordenes


1.2. ARQUITECTURA DEL SISTEMA DE CONTROL DE VUELO 9


adecuadas a los mandos de vuelo para mantener la aeronave estable y siguiendo la referencia


impuesta por el control de trayectoria.


Para dise˜nar estos sistemas de control, se debe acudir ineludiblemente a un modelo de aero

nave de seis grados de libertad. Se trata de un modelo no lineal, con una dependencia muy


fuerte del modelo aerodin´amico de la aeronave, cuyo conocimiento detallado resulta bastante


complicado.


Con estos condicionantes, el principal requisito de este sistema de control ser´a contar con la


robustez suficiente para poder garantizar la estabilidad en todos los puntos de operaci´on de


la aeronave.


SISTEMA DE DATOS AERODINAMICOS [´]


Este sistema se debe encargar de medir la orientaci´on y velocidad de la aeronave respecto al


viento, adem´as de la altitud barom´etrica.


Los par´ametros que debe proporcionar son:


´Angulo de ataque


´Angulo de resbalamiento


Velocidad aerodin´amica


Altitud barom´etrica


Para ello, debe contar con los siguientes sensores:


Veletas para medir ´angulos de ataque y de resbalamiento.


Sistema de Pitot y est´atica, para determinar la presi´on de remanso y est´atica de la corriente,


a trav´es de la cual se determina tanto la velocidad equivalente como la altitud barom´etrica.


SISTEMA DE NAVEGACION [´]


La funci´on principal de este sistema es estimar con precisi´on la posici´on y la actitud de la


aeronave, as´ı como realizar medidas de velocidades y aceleraciones lineales y angulares.


Los instrumentos que deben componer el sistema de navegaci´on son:


Unidad de GPS


Unidad de medidas inerciales (IMU), la cual se compone de aceler´ometros, gir´oscopos e


inclin´ometros.


Hay que tener en cuenta que el GPS puede cometer errores en posici´on del orden de metros;


mientras que las medidas de posici´on y velocidad obtenidas de los aceler´ometros van adquiriendo


deriva a medida que pasa el tiempo (debido a los errores cometidos en la integraci´on).


10 CAP [´] ITULO 1. INTRODUCCI ON [´]


Para solucionar esto, se debe contar con un sistema de filtrado (como el Filtro de Kalman),


que integre los datos recibidos de la IMU y del GPS, compensando as´ı los errores anteriormente


mencionados.

### 1.3. Estructura de la tesis y contribuci´on original


Una vez mostrados los objetivos de la tesis, esta secci´on se va a centrar en describir la estruc

tura de este documento, dando una visi´on general al lector de los pasos seguidos para alcanzar


los objetivos propuestos, as´ı como explicando las contribuciones originales realizadas en esta


disertaci´on.


Lo primero que hay que tener en cuenta, es que dada la diversidad de los temas a tratar en


esta tesis, resulta inadecuado incluir un primer cap´ıtulo con una revisi´on general de la literatura


relacionada, ya que la heterogeneidad de la bibliograf´ıa comentada har´ıa dif´ıcil su lectura. En su


lugar, esta revisi´on de la literatura se realizar´a en la introducci´on de cada uno de los cap´ıtulos,


de manera que se podr´a centrar m´as en el problema que se trate en cada ep´ıgrafe.


Cap´ıtulo 2: Modelos.


En este cap´ıtulo se va a plantear un modelo del avi´on, que sirva de base para el desarrollo


de las leyes de control y guiado. Se establecer´an las ecuaciones generales del movimiento (no


lineales), as´ı como los modelos aerodin´amicos y propulsivos.


Para una estimaci´on m´as precisa de los coeficientes del modelo aerodin´amico, se ha creado un


software que permite integrar dos herramientas de c´alculo aerodin´amico de naturaleza distinta,


como son DATCOM y TORNADO VLM. Por otra parte, para estimar los coeficientes del


modelo propulsivo, se ha acudido directamente a experimentaci´on en t´unel de viento.


Cap´ıtulo 3: Dise˜no de Sistemas de Control de Actitud.


En este cap´ıtulo se trata el problema de control de actitud de bajo nivel. Concretamente,


se centra en el desarrollo de leyes de control no lineales para la din´amica longitudinal del


avi´on, ya que ´esta presenta una fuerte dependencia del punto de operaci´on, dificultando el uso


de estrategias de control convencionales. Se consideran separadamente el control de velocidad


y el de ´angulo de trayectoria, empleando en ambos casos t´ecnicas basadas en backstepping


adaptativo.


Como contribuci´on original, se hacen uso de las propiedades f´ısicas elementales del avi´on


para dar lugar a controladores adaptativos cuya estabilidad se demuestra sin necesidad de


conocer los coeficientes del modelo aerodin´amico. Adem´as en el caso del ´angulo de trayectoria, se


considera que la funci´on que describe el coeficiente de sustentaci´on es desconocida, demostrando


la estabilidad de la ley de control sin necesidad de realizar una parametrizaci´on de dicha funci´on.


1.3. ESTRUCTURA DE LA TESIS Y CONTRIBUCI ON ORIGINAL [´] 11


Fruto de estas contribuciones, se han realizado las siguientes aportaciones a congresos.


F. Gavilan, J. A. Acosta and R. Vazquez. “Control of the longitudinal flight dynamics of an


UAV using adaptive backstepping”. IFAC World Congress. Milano. 2011.


F. Gavilan, R. Vazquez and J. A. Acosta. “Output-Feedback Control of the Longitudinal


Flight Dynamics Using Adaptative Backstepping”. IEEE Conference on Decision and Con

trol. Orlando, Florida. 2011.


Cap´ıtulo 4: Dise˜no de Sistemas de Guiado.


Por otra parte, en este cap´ıtulo se trata el problema de control de vuelo en un nivel superior,


esto es, se estudia el guiado del avi´on para seguir una trayectoria de referencia. Se plantean dos


estrategias de guiado complementarias. En primer lugar se avanza en la aplicaci´on de sistemas


de guiado proporcional a aviones no tripulados, obteniendo una ley simple y robusta, la cual


permite seguir el camino establecido, aunque no ofrece mecanismos adecuados de sincronizaci´on


temporal con la referencia.


Partiendo de esta ley de guiado proporcional, se desarrolla una estrategia avanzada de guiado


predictivo, consiguiendo mejoras en el seguimiento de la referencia, al mismo tiempo que se


incorporan mecanismos de sincronizaci´on temporal con la trayectoria. Como se ver´a en la secci´on


4.3 las ecuaciones que gobiernan la posici´on del avi´on son fuertemente no lineales, de manera


que usar una estrategia de control predictivo est´andar da lugar a procesos de optimizaci´on


no lineales que dificultan enormemente la posible implementaci´on pr´actica de este sistema, al


mismo tiempo que no ofrecen garant´ıas de calcular al menos una soluci´on factible.


Como contribuci´on original, para solucionar esta problem´atica, se propone una estrategia


novedosa de guiado predictivo, de manera que se usa el guiado proporcional anterior para


obtener una linealizaci´on expl´ıcita del movimiento del avi´on en torno a una trayectoria de


referencia factible, a partir de la cual se resuelve un problema de control predictivo con un


estimador de perturbaciones. Esto permite disminuir dr´asticamente los tiempos de c´alculo, al


mismo tiempo que se garantiza que siempre existe una soluci´on factible del problema, lo cual


redunda en un aumento de la seguridad de operaci´on.


Adem´as de esta contribuci´on realizada en el campo del guiado de aviones, hay que decir que las


bases de este sistema de guiado son fruto de investigaciones previas realizadas en el campo del


control de trayectorias de veh´ıculos espaciales, las cuales se muestran tambi´en en este cap´ıtulo.


Dichas t´ecnicas han dado lugar a las siguientes publicaciones.


F. Gavilan, R. Vazquez and E. F. Camacho. “Robust Model Predictive Control for Space

craft Rendezvous with Online Prediction of Disturbance Bounds”. IFAC Aerospace Guidance,


Navigation and Flight Control Systems (AGNFCS) Workshop. Samara (Russia). 2009.


R. Vazquez, F. Gavilan and E. F. Camacho. “Trajectory Planning for Spacecraft Rendezvous


with On/Off Thrusters”. IFAC World Congress. Milano. 2011.


12 CAP [´] ITULO 1. INTRODUCCI ON [´]


F. Gavilan, R. Vazquez and E. F. Camacho. “Chance-constrained model predictive control


for spacecraft rendezvous with disturbance estimation”. Control Engineering Practice. Vol.


20, No. 2, pp. 111-122, 2012.


Cap´ıtulo 5: Dise˜no del Sistema de Datos Aerodin´amicos.


Este cap´ıtulo se centra en el desarrollo de un sistema de datos aerodin´amicos que provea al


sistema de control de actitud de las medidas de la velocidad aerodin´amica, ´angulo de ataque y


´angulo de resbalamiento. Tras una revisi´on de los sistemas existentes, se observa la ausencia en


el mercado de sistemas de datos aerodin´amicos con la precisi´on necesaria, a un coste asequible,


lo que sirve de motivaci´on para realizar un dise˜no propio.


A partir de un estudio de los errores introducidos en las medidas debidos a la geometr´ıa


del sistema de datos aerodin´amicos, as´ı como a la instalaci´on del mismo en el propio avi´on, se


proporciona un dise˜no a medida para conseguir una buena precisi´on con un coste reducido. Para


constatar estas prestaciones, se realizan ensayos en t´unel aerodin´amico, en los que se comprueba


que el error obtenido es acorde con las predicciones realizadas.


Cap´ıtulo 6: Dise˜no del Sistema de Navegaci´on.


En este cap´ıtulo se trata el dise˜no del sistema de navegaci´on de la aeronave. Como se puede


ver en la arquitectura general propuesta en la secci´on 1.2, este sistema debe encargarse de


proporcionar medidas de la posici´on, velocidad y actitud del avi´on, disponiendo para ello de


los datos proporcionados por el GPS y por los sensores inerciales. Estas dos fuentes de medida,


de naturaleza distinta, deben ser integradas mediante un proceso de filtrado que elimine los


errores inherentes a las mismas, proporcionando una estimaci´on m´as precisa.


Como contribuci´on original, en este cap´ıtulo se desarrolla un Filtro Multiplicativo Extendido


de Kalman (MEKF) totalmente discreto (los desarrollos de MEKF previos son fundamental

mente continuos, si bien la implementaci´on siempre ha de ser discreta), en el que se aprovecha el


hecho de que es posible obtener de forma anal´ıtica el cuaterni´on resultante en cada instante de


muestreo si se supone la velocidad angular constante durante dicho instante de muestreo. Esta


formulaci´on permite obtener todas las matrices necesarias para el MEKF de forma anal´ıtica


eliminando la necesidad de realizar una integraci´on num´erica, lo cual es una ventaja a la hora


de implementar el filtro. Adem´as, su formulaci´on multiplicativa evita los procesos de renorma

lizaci´on de cuaterniones presentes en las aproximaciones convencionales, lo que se traduce en


un aumento de la precisi´on del sistema.


Cap´ıtulo 7: Desarrollo del Computador de Vuelo.


Para permitir la implementaci´on de los algoritmos desarrollados en esta tesis, en este cap´ıtulo


se trata el desarrollo (tanto hardware como software) de un computador de vuelo adaptado


a las necesidades de esta disertaci´on. Tras realizar un estudio de las distintas aproximaciones


1.3. ESTRUCTURA DE LA TESIS Y CONTRIBUCI ON ORIGINAL [´] 13


existentes, se comprueba la necesidad de desarrollar un nuevo hardware embarcado con las


caracter´ısticas adecuadas para implementar los desarrollos realizados en esta tesis.


Se propone una nueva arquitectura modular, basada en una FPGA que gestiona todos los


sistemas espec´ıficos de los aviones no tripulados, la cual se conecta a una placa base est´andar


mediante el bus PCI104. Esta aproximaci´on permite conseguir un sistema altamente integrado


(ya que todo el hardware de gesti´on de sensores y actuadores se sintetiza en la FPGA), a


la vez que resulta muy vers´atil, ya que permite emplear como placa base del computador de


vuelo cualquier unidad compatible con el est´andar PC-104+. Adem´as se pueden incorporar con


facilidad nuevos m´odulos al bus para a˜nadir funcionalidades adicionales.


Cap´ıtulo 8: Conclusiones y trabajos futuros.


Finalmente, en este cap´ıtulo se resumen los principales resultados y conclusiones obtenidas


en esta disertaci´on, al mismo tiempo que se proponen futuras l´ıneas de trabajo que podr´ıan


desarrollarse a partir de ellas.


P´agina en blanco



14


# Cap´ıtulo 2 Modelo General del Sistema

En este cap´ıtulo se van a plantear las ecuaciones generales que permiten modelar el movi

miento del avi´on. De esta forma, se presentar´an hip´otesis generales consideradas para describir


el movimiento del avi´on, as´ı como las ecuaciones del movimiento que se derivan de ellas. Se


consigue as´ı una base general a partir de la cual se obtendr´an modelos espec´ıficos acordes con


las necesidades de los distintos cap´ıtulos. El modelo general obtenido se usar´a en las distintas


simulaciones presentadas en esta tesis.


De forma general, un modelo es un conjunto de ecuaciones que permiten simular el compor

tamiento de un sistema. Para el caso de un avi´on, cualquier modelo debe estar compuesto por


la estructura mostrada en la figura 2.1.


Figura 2.1: Estructura general de un modelo de avi´on.


Como puede apreciarse, en cualquier modelo de avi´on son necesarios cuatro elementos cla

ve:


Modelo din´amico: constituye el conjunto de ecuaciones diferenciales que permiten describir


la evoluci´on de las variables de estado del avi´on en funci´on de las fuerzas y momentos ex

teriores. Resultan de la aplicaci´on de las leyes de la mec´anica racional al vuelo del avi´on,


y constituyen el n´ucleo b´asico de modelado. En el caso de un avi´on, para cerrar el modelo


din´amico es necesario proporcionar modelos de las fuerzas gravitatorias, y de las acciones


15


16 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


aerodin´amicas y propulsivas.


Modelo de Tierra: describe la fuerza gravitatoria sobre el avi´on, as´ı como el posicionamiento


del mismo respecto a la referencia terrestre.


Modelo aerodin´amico y propulsivo: permite conocer qu´e fuerzas y momentos aerodin´ami

cos y propulsivos act´uan sobre el avi´on en funci´on de las variables de estado del mismo.


Modelo de atm´osfera: permite conocer las propiedades de la atm´osfera en funci´on de la


posici´on (las cuales son necesarias para conocer las fuerzas aerodin´amicas y propulsivas).


Se suelen llamar habitualmente al modelo din´amico junto al modelo aerodin´amico y propulsivo


como modelo de avi´on; por otra parte, los modelos de Tierra tambi´en son conocidos como


modelos geof´ısicos.


En la pr´actica, tener modelos muy precisos de los bloques anteriores resulta una tarea bastante


costosa, adem´as de carecer de utilidad pr´actica en la mayor´ıa de los casos. De hecho, se puede


decir que el mejor modelo no es el m´as preciso, sino el que mejor se adapta a las necesidades


del problema. De este modo, lo que se va a hacer en este cap´ıtulo es identificar las necesidades


de modelado que se van a presentar a lo largo del desarrollo del sistema de control de vuelo de


esta tesis, estableciendo en consecuencia modelos generales adecuados en los que se basaran los


sistemas descritos en los sucesivos cap´ıtulos.


Entrando en los modelos geof´ısicos, hay que tener presente que en este trabajo se est´a abordan

do el problema del control aut´onomo de un avi´on ligero no tripulado. Por la propia naturaleza


de estas aeronaves, no caben esperar grandes alcances ni altitudes de vuelo, lo cual permite


introducir diversas simplificaciones.


Concretamente, resulta bastante adecuado emplear un modelo de Tierra Plana, a diferencia


de los modelos basados en la forma elipsoidal de ´esta (por ejemplo el WGS84 [NIMA 00]) que


se usan en el an´alisis de trayectorias de aviones comerciales. Adem´as, se supondr´a un modelo


de gravedad constante, de forma que en conjunto se obtiene una notable simplificaci´on, a la vez


que no se incurren en errores de relevancia.


En cuanto al modelo de atm´osfera, resulta adecuado usar la Atm´osfera Est´andar Internacional


(ISA), ya que permite caracterizar la atm´osfera con una precisi´on aceptable, a la vez que se


ha convertido en un convenio que permite a todos los aviones volar con el mismo modelo


atmosf´erico.


En la Secci´on 2.1 se ofrecer´an m´as detalles sobre los modelos geof´ısicos y atmosf´ericos.


Respecto a los modelos de avi´on, resulta bastante m´as complicado establecer un ´unico tipo de


modelo a usar por todos los elementos del sistema de control y guiado, debido a la estrategia


jer´arquica empleada. As´ı, como puede verse en la secci´on 1.2 (donde se muestra la arquitectura


general del sistema de control de vuelo desarrollado en esta tesis), el sistema de control y guiado


consta de dos m´odulos principales:


17


Controlador de trayectorias (sistema de guiado): genera se˜nales de control de alto nivel ne

cesarias para seguir la trayectoria de referencia, rechazando las posibles perturbaciones que


se puedan presentar.


Controlador de actitud: genera las se˜nales de control de bajo nivel necesarias para mantener


el avi´on estable y siguiendo las referencias indicadas por el controlador de trayectorias.


El sistema de guiado constituye un generador t´actico de trayectorias del avi´on. Su misi´on es


mantener a la aeronave en la trayectoria de referencia, corrigiendo las posibles desviaciones que


puedan ocurrir debido a las distintas perturbaciones. Para dise˜nar este sistema, es ´util disponer


de un modelo puntual del avi´on de tres grados de libertad, que permita describir la posici´on


del avi´on respecto a la trayectoria de referencia, ignorando al mismo tiempo el problema de la


actitud para evitar introducir una complejidad innecesaria en el problema. Dicho modelo no


se usar´a ´unicamente para la sintonizaci´on del sistema de guiado, ya que como se ver´a en el


cap´ıtulo 4 se usar´an algoritmos de guiado predictivo, los cuales necesitan incorporar un modelo


interno del movimiento del avi´on para predecir cu´al ser´a el movimiento del avi´on en funci´on de


las decisiones que se tomen.


Por otra parte, el controlador de actitud es el encargado de ejecutar las se˜nales de control que


mantengan el avi´on estable y le permitan seguir las consignas impuestas por el controlador de


trayectoria. Para su s´ıntesis, es necesario disponer de un modelo de seis grados de libertad, que


permita describir tanto la actitud como la velocidad de la aeronave. Sin embargo, a diferencia


del sistema de guiado, los modelos empleados aqu´ı no tendr´an por qu´e tener en cuenta la


posici´on espacial de la aeronave.


Adem´as, como se ha mencionado antes, resulta necesario disponer de un modelo con la mayor


precisi´on posible para simular los controladores dise˜nados y tener ciertas garant´ıas de estabilidad


de los mismos. Para estos usos, habr´a que modelar el avi´on con todos los grados de libertad


posibles, incluyendo modelos aerodin´amicos y propulsivos con el m´aximo nivel de detalle.


Teniendo en cuenta esta variedad de modelos, puede resultar confuso desarrollarlos todos


en este cap´ıtulo. As´ı, hay que tener presente que para el desarrollo del sistema de guiado o


del sistema de control de actitud, ser´a necesario emplear modelos matem´atico del movimiento


del avi´on que se ajusten a las t´ecnicas empleadas para dise˜nar esos sistemas, por lo que las


hip´otesis simplificativas usadas para llegar a estos modelos s´olo se entienden en el contexto de


estos sistemas. Por este motivo, resulta mucho m´as claro exponer estos modelos adaptados a


las necesidades particulares de un sistema en el cap´ıtulo correspondiente a dicho sistema.


Con todo esto, lo que se va a hacer en este cap´ıtulo es desarrollar la figura 2.1 para llegar


a un modelo del sistema con la mayor generalidad posible. As´ı, las ecuaciones desarrolladas


aqu´ı servir´an como punto de partida para establecer modelos simplificados adaptados a las


necesidades de cada uno de los cap´ıtulos de los que se compone esta tesis, adem´as de ser usadas


para realizar las distintas simulaciones que se mostrar´an posteriormente.


18 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


Entrando en la estructura de este cap´ıtulo, en la secci´on 2.1 se expondr´an los modelos de


Tierra y de atm´osfera a considerar en este trabajo. A partir de ellos, en la secci´on 2.2 se van


a deducir las ecuaciones generales del movimiento del avi´on (modelo din´amico, aerodin´amico y


propulsivo), a partir de las hip´otesis generales consideradas durante toda esta tesis. El modelo


de avi´on descrito en esta secci´on depender´a de una serie de par´ametros geom´etricos, m´asicos,


aerodin´amicos y propulsivos. Ser´a en la secci´on 2.3 donde se expongan los m´etodos empleados


para estimar estos par´ametros (sobre todo los aerodin´amicos y propulsivos), proporcionando ya


un modelo particularizado para la aeronave concreta con la que se trabajar´a en esta tesis.

### 2.1. Modelos geof´ısicos y atmosf´ericos


Los modelos geof´ısicos incluyen el modelo de la forma de la Tierra y de la gravedad terrestre;


estos modelos son de relevancia para el sistema de control y guiado ya que afectan directamente


a las ecuaciones del movimiento. En concreto, la forma de la Tierra determina las coordenadas


m´as adecuadas para expresar dichas ecuaciones as´ı como la definici´on de altitud, mientras que


la gravedad aparece expl´ıcitamente en ellas.


Por otro lado, los modelos atmosf´ericos tambi´en tienen importancia en el sistema de control


y guiado ya que relacionan par´ametros como la altitud, la presi´on, o la densidad, que juegan


un papel relevante en el comportamiento de la aeronave.

##### 2.1.1. Forma de la Tierra


El modelo de forma de Tierra que se elige es un modelo de Tierra plana; este modelo es


suficientemente preciso para desplazamientos no muy grandes y su tratamiento anal´ıtico es


sencillo.


Hip´otesis b´asicas


1. Se adopta un modelo de Tierra plana, despreciando la curvatura de la Tierra.


2. La posici´on viene descrita por las coordenadas topoc´entricas x, y, y z.


3. Como origen del sistema de coordenadas topoc´entricas se toma la posici´on inicial de la aero

nave, a la altitud del nivel del mar medio.


Para aviones no tripulados ligeros (como es el caso de la aeronave con la que se est´a traba

jando en esta disertaci´on), estas hip´otesis est´an totalmente justificadas, ya que las limitaciones


operacionales del avi´on impiden que ´este se aleje demasiado del punto de referencia empleado


en el modelo de Tierra plana.


2.1. MODELOS GEOF [´] ISICOS Y ATMOSFERICOS [´] 19


2.1.1.1. Coordenadas topoc´entricas


En consonancia con el modelo de Tierra elegido, se describir´a la posici´on de la aeronave


utilizando coordenadas topoc´entricas, tomando como origen del sistema de referencia la posici´on


inicial de la aeronave (punto de despegue u otro punto local de inter´es), al nivel del mar


medio.


Las coordenadas topoc´entricas x, y y z est´an definidas de la siguiente forma respecto al origen


del sistema de referencia.


La coordenada x mide el desplazamiento de la aeronave hacia el Norte.


La coordenada y mide el desplazamiento de la aeronave hacia el Este.


La coordenada z mide el desplazamiento vertical, hacia el centro de la Tierra. Puesto que el


origen est´a a la altitud del nivel del mar medio, z se puede igualar con la altitud respecto al


nivel del mar.


Para medir la altura a partir del nivel del suelo (tambi´en conocida como altura AGL), es


necesario tener un modelo de terreno, descrito a continuaci´on.


2.1.1.2. Modelo de terreno


Un modelo de terreno es una funci´on que determina el nivel del suelo (respecto al nivel del


mar) en una regi´on de la Tierra. Denominando el nivel del suelo respecto al nivel del mar como


h G, este modelo se podr´ıa representar matem´aticamente como h G (x, y).


A partir del modelo de terreno, es sencillo obtener la altura sobre el nivel del suelo (h AGL ),


que depender´a de la posici´on de la aeronave, de la siguiente manera


h AGL = −z − h G (x, y). (2.1)


Es t´ıpico que estos modelos se formulen para coordenadas geod´eticas (sobre el elipsoide


WGS84) y no para coordenadas topoc´entricas. La conversi´on entre ambos conjuntos de coor

denadas se explica a continuaci´on.


2.1.1.3. Relaci´on con las coordenadas sobre el elipsoide WGS84


Es de inter´es relacionar las coordenadas topoc´entricas con las coordenadas en el sistema de


ejes Tierra dadas sobre el elipsoide WGS84, tambi´en conocidas como coordenadas geod´eticas.
´Estas son las coordenadas que emplea el sistema de navegaci´on por sat´elite GPS.


Las coordenadas geod´eticas se dan como longitud (λ), latitud (φ) y altitud (h).


20 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


En primer lugar es necesario conocer las coordenadas geod´eticas del origen de coordenadas


topoc´entricas, que se denominar´an (λ 0, φ 0 ). Se supone h 0 = 0, suponiendo el nivel del mar

medio a la altura del elipsoide WGS84. A partir de estas coordenadas, se define la matriz R [TE]


(la matriz de cambio de base entre el sistema de referencia ejes Tierra y el sistema de referencia


topoc´entrico) como





 . (2.2)




R [TE] =










− sin φ cos λ − sin φ sin λ cos φ


− sin λ cos λ 0


− cos φ cos λ − cos φ sin λ − sin φ



Dado un punto (λ, φ, h), se obtienen sus coordenadas topoc´entricas de la siguiente forma:


1. En primer lugar, se calcula su posici´on relativa en los ejes Tierra.



r e cos φ 0 cos λ 0
cos φ cos λ −, (2.3)
�1 − f (2 − f ) sin [2] φ 0



x [E] =


y [E] =


z [E] =



�

�

�



h + r e
�1 − f (2 − f ) sin [2] φ



r e (1 − f ) [2]
h +
�1 − f (2 − f ) sin [2] φ



h + r e
�1 − f (2 − f ) sin [2] φ



r e cos φ 0 sin λ 0
cos φ sin λ −, (2.4)
�1 − f (2 − f ) sin [2] φ 0



�

�

�



r e (1 − f ) [2]
sin φ − sin φ 0 . (2.5)
�1 − f (2 − f ) sin [2] φ 0



2. En segundo lugar se emplea la matriz R [TE] para expresar el anterior resultado en los ejes


topoc´entricos


















.
 (2.6)



x


y


z



 TE

 = R



x [E]


y [E]


z [E]



En las ecuaciones (2.3)–(2.5) aparecen los par´ametros del elipsoide WGS84 r e y f, que son


respectivamente su radio ecuatorial y aplanamiento, y cuyos valores son


r e = 6378, 137 km, (2.7)

1

=
f (2.8)
298, 257224 [.]

##### 2.1.2. Gravedad


Para obtener las fuerzas m´asicas que aparecen en el avi´on, es necesario incorporar un modelo


gravitatorio. Concretamente, en esta tesis se va a considerar un modelo de gravedad constan

te.


2.1. MODELOS GEOF [´] ISICOS Y ATMOSFERICOS [´] 21


Hip´otesis b´asicas


1. Se adopta un modelo de gravedad constante, de forma que en el sistema de referencia topo
c´entrico ⃗g = [0 0 − g 0 ] [T] .


2. Se desprecia la rotaci´on de la Tierra.


3. Como valor de gravedad se toma la llamada “aceleraci´on est´andar de ca´ıda libre”, g 0 =

9, 80655 m/s [2] .


Estas hip´otesis quedan justificadas por las variaciones de altitud previsibles (del orden de cen

tenares de metros) y los desplazamientos m´aximos previsibles (del orden de decenas de kil´ome

tros). Adem´as es un modelo consistente con los modelos de Tierra y atm´osfera.

##### 2.1.3. Atm´osfera


Como se ver´a posteriormente, las fuerzas y momentos aerodin´amicos y propulsivos dependen


de las propiedades (densidad, presi´on y temperatura) del aire que rodea al avi´on. Sin embargo,


hay que tener en cuenta que estas magnitudes no son constantes, obteni´endose variaciones


importantes en funci´on de la altitud de vuelo.


De esta manera, para cerrar el modelo aerodin´amico y propulsivo, ser´a necesario proporcionar


una relaci´on entre las propiedades del aire y la altitud de vuelo. Como se mencion´o anterior

mente, el modelo adaptado ser´a la Atm´osfera Est´andar Internacional (ISA), el cual se resume


a continuaci´on (para m´as detalles, se puede consultar [ISO 75]).


Hip´otesis b´asicas


1. El aire se considera un gas perfecto.


2. Se desprecia la humedad del aire.


3. La atm´osfera est´a en reposo respecto a tierra.


4. La presi´on, temperatura y densidad a nivel del mar son las siguientes


p 0 = 101325 N/m [2], (2.9)


T 0 = 288,15 K, (2.10)


ρ 0 = 1,225 kg/m [3] . (2.11)


5. La variaci´on de temperatura con la altura viene dada por


T = T 0 − αz, (2.12)


donde α = 6,5 K/km.


22 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


6. La aceleraci´on de la gravedad es constante y su valor es igual a g 0 (constante definida en el


apartado anterior).


Estas hip´otesis son las de la atm´osfera ISA, para altitudes de trabajo inferiores a la de la


tropopausa (que est´a en torno a 11 kil´ometros).


Empleando las hip´otesis b´asicas, es sencillo encontrar expresiones para la variaci´on de la


presi´on y la densidad con la altura



0

Rgα
, (2.13)

� [g]


0

Rgα [−][1]
, (2.14)

� [g]



p = p 0


ρ = ρ 0



T 0 − αz
� T 0


T 0 − αz
� T 0



donde R g = 287 J/(kgK) es la constante del aire como gas perfecto.


Como se ver´a en el cap´ıtulo 5, donde se aborda el dise˜no del sistema de datos aerodin´amicos,


el uso de este modelo de atm´osfera resulta imprescindible para obtener una estimaci´on de la


altitud de vuelo (conocida como altitud-presi´on) a partir de las medida de presi´on est´atica


proporcionada por el sistema de anemometr´ıa.

### 2.2. Modelos de avi´on


En esta secci´on se van sentar las bases de los modelos de avi´on (ecuaciones del movimiento


y modelos aerodin´amicos y propulsivos) que se van a usar en el desarrollo de los sistemas de


control de vuelo de esta tesis.


Como se ha mencionado antes, en esta secci´on no se pretende recopilar todos los modelos


que vayan a ser usados a lo largo de los sucesivos cap´ıtulos de esta tesis, ya que la mayor´ıa


de esos modelos s´olo tienen sentido en base a las hip´otesis y consideraciones establecidas en


cada momento. Sin embargo, s´ı es necesario partir de unas ecuaciones generales, a partir de


las cuales, haciendo uso de las hip´otesis adecuadas en cada momento, se puedan obtener los


modelos simplificados adecuados a las necesidades de cada momento.


En este sentido, se van a presentar dos modelos generales del movimiento. En primer lugar,


en la secci´on 2.2.1 se mostrar´an el modelo de 6 grados de libertad del avi´on, el cual permite


describir tanto la din´amica de posici´on como de actitud de la aeronave. Se considerar´a este


modelo como el de mayor nivel de detalle, por lo que ser´a el que se implemente en el software


de simulaci´on empleado para ensayar con el m´aximo nivel de realismo, las leyes de control y


guiado que se generar´an a lo largo de esta disertaci´on.


Por otro lado, para analizar el movimiento de traslaci´on del avi´on, resulta de inter´es disponer


de un modelo puntual de la aeronave (de 3 grados de libertad), a partir del cual se pueda


obtener la trayectoria del centro de gravedad del avi´on (sin considerar el problema de actitud).


2.2. MODELOS DE AVI ON [´] 23


Este modelo, descrito en la secci´on 2.2.2, resultar´a de especial utilidad en el cap´ıtulo 4, donde


se trata el problema de guiado del avi´on.


Adem´as de estos modelos din´amicos, para cerrar el modelo de avi´on es necesario incorporar


las fuerzas y momentos aerodin´amicos y propulsivos que act´uan sobre la aeronave, los cuales se


describir´an en las secciones 2.2.1.2 y 2.2.1.3.

##### 2.2.1. Modelo no lineal de 6 grados de libertad


Este modelo es el de mayor complejidad de todos los que se usar´an esta disertaci´on. Su funci´on


es simular con el m´aximo nivel de detalle la din´amica de la aeronave, por lo que se acudir´a a


las ecuaciones m´as generales del movimiento, junto con el modelo aerodin´amico y propulsivo


m´as preciso del que se disponga.


Ser´a este el modelo que se implemente en el entorno de simulaci´on en el que se realicen las


pruebas de los sistemas de control y guiado que se detallar´an en los cap´ıtulos posteriores.


2.2.1.1. Modelo din´amico


Como puede comprobarse en referencias cl´asicas de din´amica del vuelo como [Pama 98,


BL S 03, B Et 96], la expresi´on m´as general de las ecuaciones del movimiento de la aerona

ve viene dadas por las ecuaciones de cantidad de movimiento y de momento cin´etico, las cuales


pueden expresarse como



m [d][ ⃗V] [c]

d t


d I CG ⃗ω


d t



= ⃗F A,T + ⃗F g, (2.15)
����� i


= ⃗M A,T, (2.16)
���� i



donde V [⃗] c es la velocidad del centro de gravedad del avi´on respecto a tierra, ⃗ω es la velocidad

angular del avi´on respecto a tierra, F [⃗] A,T y M [⃗] A,T son las fuerzas y momentos aerodin´amicos y

propulsivos, F [⃗] g es la fuerza gravitatoria, m es la masa y I CG es el tensor de inercia en el centro


de gravedad.


Hip´otesis b´asicas:


El avi´on es un s´olido r´ıgido de 6 grados de libertad.


Avi´on con plano de simetr´ıa (x B z B ).


Como se estableci´o anteriormente, se usa el modelo de tierra plana:


   - El sistema topoc´entrico es inercial.


   - Modelo de gravedad constante.


24 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


No se considerar´a el viento. Esto implica que la velocidad respecto a tierra (denotada por V [⃗] c )

coincide con la velocidad aerodin´amica (V [⃗] ).


Se desprecia el efecto de las partes m´oviles internas del avi´on (motor, h´elice, etc) en el


momento cin´etico del mismo.


Se considera que la masa y los momentos de inercia permanecen constantes. Hay que tener


en cuenta que la aeronave con la que se est´a trabajando aqu´ı es de propulsi´on el´ectrica, por


lo que no hay p´erdida de masa de combustible durante el vuelo.


Como suele ser habitual, se va a usar el sistema de ejes cuerpo (ver ap´endice A) para proyectar


las ecuaciones del movimiento. As´ı, introduciendo la regla de Poisson para calcular las derivadas


respecto de sistemas no inerciales (como es el caso de los ejes cuerpo), y teniendo en cuenta las


hip´otesis que se acaban de hacer, se pueden escribir las ecuaciones (2.15)–(2.16) de la siguiente


manera



dV [⃗] BT

⃗F A,T + ⃗F g = m dt

�



+ ⃗ω BT ∧ ⃗v BT
����� B �



, (2.17)



⃗ω BT ∧ ⃗ω BT, (2.18)
���� B �



⃗M A,T = I CG



d⃗ω BT


dt

�



donde los sub´ındices BT representan velocidad (lineal o angular) del sistema de ejes cuerpo


(B) respecto al sistema topoc´entrico (T ).


A continuaci´on se van a reescribir estas ecuaciones de forma escalar, para lo que se necesita


introducir la siguiente notaci´on


B
⃗V = � u v w [�] [T],
� �

[⃗ω] [B] = � p q r [�] [T],

B
T
⃗F A,T = � X Y Z �,
� �

B
T
⃗M = L M N .
A,T � �
� �


Adem´as, teniendo en cuenta la hip´otesis de Tierra Plana, la fuerza gravitatoria se puede


expresar en ejes cuerpo de la siguiente forma





, (2.19)




[F [⃗] g ] [B] = R [BH]









0


0


g 0



donde R [BH] es la matriz de transformaci´on del sistema de ejes horizonte local al sistema de ejes


cuerpo mostrada en el ap´endice A.


2.2. MODELOS DE AVI ON [´] 25


Con todo esto, las ecuaciones (2.17) y (2.18) pueden escribirse como


X − mg 0 sin θ = m ( ˙u − rv + qw), (2.20)


Y + mg 0 cos θ sin φ = m (˙v + ru − pw), (2.21)


Z + mg 0 cos θ cos φ = m ( ˙w − qu + pv), (2.22)


L = I x ˙p − I xz ˙r + (I z − I y )qr − I xz pq, (2.23)


M = I y ˙q + (I x − I z )pr + I xz (p [2] − r [2] ), (2.24)


N = I z ˙r − I xz ˙p + (I y − I x )pq + I xz qr. (2.25)


Junto con las ecuaciones din´amicas (2.20)-(2.25), es necesario proporcionar las relaciones


cinem´aticas lineales y angulares.


Las ecuaciones cinem´aticas lineales vienen dadas por la ecuaci´on diferencial que permite co

nocer la posici´on del veh´ıculo en funci´on de la velocidad, esto es





, (2.26)









x˙ c

˙
y c

z˙ c



T d⃗r c
⃗V c =
� � dt
�



T

=
�



T
donde el vector de posici´on se ha expresado como: [⃗r c ] [T] = x c y c z c .
� �


Puesto que el vector velocidad viene dado en ejes cuerpo, es necesario introducir la oportuna


matriz de transformaci´on, por lo que las relaciones cinem´aticas lineales quedan























, (2.27)



x˙ c

˙
y c

z˙ c



 TB

 = R



u


v


w





 =



uc θ c ψ + v (s θ s φ c ψ − s ψ c φ ) + w (s θ c φ c ψ + s ψ s φ )

uc θ s ψ + v (s ψ s θ s φ + c ψ c φ ) + w (s θ c φ s ψ − c ψ s φ )


−us θ + vs φ c θ + wc φ c θ



donde para una mayor compacidad, se han definido los senos y cosenos mediante la notaci´on


s x = sin(x) y c x = cos(x).


En cuanto a las relaciones cinem´aticas angulares, teniendo presente la secuencia de rotaciones


que define la transformaci´on F H ↔ F B (ecuaci´on A.8), se puede definir el vector velocidad


angular de la siguiente forma

⃗ω = ψ [˙][⃗] k H + θ [˙][⃗] j X 1 + φ [˙][⃗] i B .


Proyectando esta ecuaci´on en ejes cuerpo









p


q


r



 = ˙ψR BH [�] ⃗k H H + θ [˙] R [BX] [2] R [X] [2] [X] [1] [ �] ⃗j X 1 X 1 + ˙φ ⃗i B B,

� � � �



26 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


de donde





, (2.28)









˙ ˙
φ − ψ sin θ
θ˙ cos φ + ˙ψ cos θ sin φ

−θ [˙] sin φ + ψ [˙] cos θ cos φ









p


q


r





 =



ecuaci´on que puede ser invertida para dar lugar a





 =



p + (q sin φ + r cos φ) tan θ


q cos φ − r sin φ


(q sin φ + r cos φ) sec θ









φ˙
θ˙
ψ˙












.
 (2.29)



El grupo de ecuaciones (2.27), (2.29) y (2.20-2.25) constituye un sistema de 12 ecuaciones


diferenciales que permite calcular las 12 variables de estado


⃗x = x c y c z c φ θ ψ u v w p q r .
� �


Para cerrar el problema, es necesario conocer las expresiones de las fuerzas y momentos aero

din´amicos y propulsivos. En general se tiene


⃗F A,T, ⃗M A,T = f (⃗x, ⃗u),


donde ⃗x es el vector de estados y ⃗u es el vector de control.


Modelo din´amico del avi´on en ejes viento


Aunque las ecuaciones formuladas anteriormente son ampliamente usadas, resulta de inter´es


en algunas ocasiones cambiar algunas variables de estado del problema. Concretamente se va


a proponer una formulaci´on alternativa en la que se sustituyen las componentes del vector


velocidad en ejes cuerpo (u, v y w), por otras tres variables que permiten definir el vector


de velocidad aerodin´amica, como son: el m´odulo de la velocidad V, el ´angulo de ataque α y


el ´angulo de resbalamiento β. N´otese que mediante estas tres variables, si se hace uso de la


transformaci´on entre ejes viento y ejes cuerpo que se muestra en el ap´endice A, se pueden


obtener las componentes de la velocidad aerodin´amica en ejes cuerpo. Esta formulaci´on de las


ecuaciones del movimiento es denominada por algunos autores (ver [BL S 03]) como ecuaciones


del movimiento en ejes viento.


El motivo para desarrollar esta versi´on alternativa a las ecuaciones del movimiento, reside


en que en una aeronave s´ı se tienen sensores que permiten realizar medidas directas de la


velocidad aerodin´amica (la cual se mide mediante el tubo de Pitot) y de los ´angulos de ataque


y resbalamiento (que se miden mediante veletas o sondas); mientras que no se disponen de


elementos que permitan una medida directa de las componentes de la velocidad aerodin´amica


en ejes cuerpo. As´ı, esta formulaci´on alternativa resulta de inter´es para el desarrollo de sistemas


2.2. MODELOS DE AVI ON [´] 27


de control de actitud (como se ver´a en el cap´ıtulo correspondiente).


Para formular estas ecuaciones no se puede proceder de la misma forma que con las ecuaciones


en ejes cuerpo, esto es, no se puede partir de las ecuaciones (2.15)–(2.16) y calcular las derivadas


respecto al sistema de ejes viento mediante la regla de Poisson. El motivo es que el sistema de


ejes viento no es un sistema ligado al avi´on, por lo que la derivada temporal del tensor de inercia


escrito en este sistema de ejes no es nula, lo que implica que aparecer´ıan t´erminos adicionales


en la ecuaci´on de momentos, complicando la formulaci´on. Por este motivo, ´unicamente se van a


reformular en ejes viento las ecuaciones de fuerzas. Para ello, se va a partir de la ecuaci´on (2.15),


donde se va a sustituir la derivada temporal de la velocidad en ejes cuerpo, por la derivada en


ejes viento, haciendo uso de la regla de Poisson. Esto es



+ ⃗ω W B ∧ ⃗v BT + ⃗ω BT ∧ ⃗v BT
����� W



�



⃗F A + ⃗F T + ⃗F g = m



dV [⃗] BT


dt

�



, (2.30)



donde se han considerado separadamente las fuerzas aerodin´amicas y propulsivas. Introduciendo


la siguiente notaci´on:

W T
⃗F A = −D −C −L, (2.31)
� � � �

B T
⃗F T = X T Y T Z T, (2.32)
� � � �

W T
⃗V BT = V a 0 0, (2.33)
� � � �


W

dV [⃗] BT ˙ T

= V a 0 0 . (2.34)

dt � �

� ����� W �



W
˙ T
= V a 0 0 . (2.34)
� �
�



dt



����� W



Adem´as, la velocidad angular de los ejes viento respecto al sistema de ejes cuerpo, puede ser


calculada a partir de la definici´on de los sistemas de referencia mostrada en el ap´endice A


















.
 (2.35)



 + R W S



0


˙
−α


0





 =



˙
−α sin β


˙
−α cos β
β˙




[⃗ω W B ] [W] =









0


0
β˙



Con todo esto, se pueden reescribir las ecuaciones de fuerzas proyectadas en ejes viento de la



siguiente forma


V˙ a

 ˙



−D


−
C


−L



 1


=

m



−






















0


V a (−p sin α + r cos α)


V a ((p cos α + r sin α) sin β − q cos β)













 + R [WB] R [BT]




 + R WB



X T

Y T

Z T















0


0


g 0







V˙ a

˙
βV a

αV˙ a cos β






.
 (2.36)


28 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


2.2.1.2. Modelo propulsivo


Hip´otesis simplificativas:


el sistema propulsivo de la aeronave usada en este trabajo est´a compuesto un sistema de


bater´ıas, un motor el´ectrico (con su correspondiente controlador electr´onico de velocidad) y


una h´elice de paso fijo.


la fuerza propulsiva est´a alineada con el eje x del avi´on (en el sistema de ejes cuerpo).


El empuje que proporciona la h´elice puede modelarse de la siguiente forma


⃗F T = [4] (2.37)

π [2] [ρR] [4] [Ω] [2] [C] [T] [⃗i] [B] [,]


donde R es el radio de la h´elice, Ωla velocidad angular de giro y C T es el coeficiente de tracci´on


de la h´elice, que a su vez depende del par´ametro de avance (J) de la misma, esto es


C T = f (J); J = [πu] (2.38)

ΩR [.]


En cuanto al momento propulsivo, hay que decir que vendr´a generado exclusivamente por el


par de reacci´on debido al giro de la h´elice, de forma que si tiene en cuenta que el eje de la h´elice


es paralelo al eje x B de la aeronave, se puede decir que el momento propulsivo tendr´a una sola


componente no nula (seg´un x B ), cuyo valor viene dado por


⃗M T = − [4] (2.39)

π [3] [ρR] [5] [Ω] [2] [C] [P] [⃗i] [B] [,]


π [3] P
donde C P = 4ρΩ [3] R [5] [ es el coeficiente de potencia de la h´elice.]


Los coeficientes C P y C T dependen ´unicamente del par´ametro de avance J y son caracter´ısticos


de cada h´elice. En la Secci´on 2.3 se proporcionar´a un modelo para C P y C T, obtenido mediante


ensayos en t´unel de viento del sistema propulsor del avi´on.


Finalmente, hay que decir que el controlador electr´onico de velocidad del motor el´ectrico del


avi´on posee un regulador interno de revoluciones, de manera que puede establecerse una relaci´on


lineal entre la posici´on de la palanca (δ t ) y las revoluciones conseguidas. De esta manera, se


puede decir que, a todos los efectos, Ωser´a la se˜nal de control asociada al motor.


2.2.1.3. Modelo aerodin´amico


Hay que tener en cuenta que la obtenci´on de un modelo aerodin´amico preciso es una tarea de


gran dificultad. En general, puede decirse que estas fuerzas y momentos dependen de forma no


2.2. MODELOS DE AVI ON [´] 29


lineal las variables de estado y de control, lo cual puede expresarse de la siguiente forma


⃗F A, ⃗M A = f (⃗x, ⃗u) .


Como es de esperar, no se dispone de ninguna expresi´on anal´ıtica que modele esta dependencia


funcional de forma global.


Para facilitar la tarea de modelado resulta conveniente adimensionalizar las distintas fuerzas


y momentos. Esto permite trabajar con coeficientes adimensionales, sobre los cuales se tiene


mucho m´as conocimiento. Adem´as, por conveniencia, se van a usar los ejes estabilidad (definidos


en el Ap´endice A).


Las fuerzas y momentos aerodin´amicos pueden expresarse de la siguiente forma



21 [ρV] [ 2] a [SC] [X] S
12 [ρV] [ 2] a [SC] [Y] S
21 [ρV] [ 2] a [SC] [Z] S



















, (2.40)






 =






 =




cos α 0 − sin α


0 1 0


sin α 0 cos α





















12 [ρV] [ 2] a [SbC] [l] S
21 [ρV] [ 2] a [S][cC][¯] [m] S
12 [ρV] [ 2] a [SbC] [n] S

















X A

Y A

Z A


L A

M A

N A





, (2.41)




cos α 0 − sin α


0 1 0


sin α 0 cos α



 

 
 



donde C X S, C Z S, C Y, C l S, C m S y C n S son los coeficientes de fuerzas y momentos aerodin´amicos

en ejes estabilidad (que ser´an estimados posteriormente), mientras que S, b y ¯c son la superficie,


la envergadura y la cuerda media del ala, respectivamente.


Los coeficientes de sustentaci´on (C L ), resistencia (C D ) y fuerza lateral (C C ) del avi´on (que


se usar´an en la secci´on 2.2.2) se pueden definir a partir de los coeficientes de fuerzas en ejes


estabilidad de la siguiente forma

















−
C X S

C Y S

−
C Z S























 . (2.42)




C D

C C

C L





 =




cos β − sin β 0


sin β cos β 0


0 0 1



Como se ha comentado antes, no existe ning´un modelo general que proporcione una forma fun

cional universal para estos coeficientes. Por el contrario, pueden encontrarse distintos modelos


con distintos niveles de complejidad.


El modelo que se va a proponer para los coeficientes de fuerzas y momentos aerodin´amicos en


ejes estabilidad est´a basado en el modelo aerodin´amico empleado en el DATCOM (que como


se ver´a m´as adelante, ser´a la herramienta usada para estimar los par´ametros aerodin´amicos).


As´ı, las fuerzas y momentos aerodin´amicos en ejes estabilidad se van a expresar de la siguiente


30 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


forma


C X S = C X α (α) + C X δe (α, δ e ) + C X δf (α, δ f ), (2.43)



C Z S = C Z α (α) + C Z ˙α (α) [α][˙] [c][¯]



2u s + C Z δe (δ e ) + C Z δf (δ f ), (2.44)



2 [α] u [c][¯] s + C Z q (α) 2 [q] u [c][¯] s




[pb] + C Y r (α) [rb]

2u s 2u s



C Y S = C Y β (α)β + C Y p (α) [pb]



2u s + C Y δr (δ r ), (2.45)




[pb] + C l r (α) [rb]

2u s 2u



C l S = C l β (α)β + C l p (α) [pb]



2u s + C l δa (δ a ) + C l δr (δ r ), (2.46)



C m S = C m α (α) + C m α ˙ (α) [α][˙] [c][¯]



2u s + C m δe (δ e ) + C m δf (δ f ), (2.47)



2 [α] u [c][¯] s + C m q (α) 2 [q] u [c][¯]

[pb] + C n r (α) [rb]

2u s 2u s



C n S = C n β (α)β + C n p (α) [pb]



2u s + C n δa (α, δ a ) + C n δr (δ r ), (2.48)



donde u s es una velocidad de vuelo de referencia.


Es importante no confundir las distintas funciones que aparecen en el modelo aerodin´amico


anterior con las derivadas de estabilidad del avi´on que se pueden encontrar en cualquier ma

nual de Mec´anica del Vuelo. Por ejemplo, la funci´on C m α (α) de la ecuaci´on (2.47) representa


la contribuci´on del ´angulo de ataque al momento de cabeceo, mientras que la constante de

notada por C m α es la derivada de estabilidad conocida como “´ındice de estabilidad est´atica


longitudinal”.


Los t´erminos δ e, δ a, δ r y δ f son las deflexiones de las superficies de control, definidas de la


siguiente forma:


δ e : deflexi´on del tim´on de profundidad. δ e - 0 implica momento de picado.


δ a : deflexi´on de alerones. δ a - 0 implica momento de balance positivo.


δ r : deflexi´on del tim´on de direcci´on. δ r - 0 implica momento de gui˜nada positivo.


δ f : deflexi´on de flaps. δ f - 0 un incremento del coeficiente de sustentaci´on.


En la secci´on 2.3 se realizar´a una estimaci´on de las distintas funciones que componen el modelo


aerodin´amico descrito en las ecuaciones anteriores.

##### 2.2.2. Modelo de 3 grados de libertad


Como se ha mencionado antes, para analizar la trayectoria de un avi´on resulta conveniente


utilizar un modelo de masa puntual con 3 grados de libertad (el cual es ampliamente usado en


la literatura [Slat 97]). Este modelo permite obtener las ecuaciones que describen el movimiento


del centro de masas del UAV, sin incluir la din´amica de la actitud.


En la formulaci´on de las ecuaciones del movimiento se consideran las siguientes hip´otesis:


avi´on r´ıgido y sim´etrico,


2.2. MODELOS DE AVI ON [´] 31


empuje paralelo al eje x B,


tierra plana,


viento estacionario, horizontal,


masa constante (ya que la aeronave dispone de un motor el´ectrico alimentado por bater´ıas).


As´ı, se pueden obtener las siguientes ecuaciones escalares


dx

= V a cos γ cos χ + w x, (2.49)
dt

dy

dt = V a cos γ sin χ + w y, (2.50)

dh

= V a sin γ, (2.51)
dt

m [d][V] [a] = T cos α cos β − D − mg sin γ, (2.52)

dt

mV a cos γ [d][χ] = (T cos α sin β − C) cos µ + (L + T sin α) sin µ, (2.53)

dt

mV a dγ = − (T cos α sin β − C) sin µ + (L + T sin α) cos µ − mg cos γ. (2.54)

dt


En estas ecuaciones V a, γ, χ son el m´odulo de la velocidad aerodin´amica, el ´angulo de tra
yectoria y el ´angulo de rumbo, que definen el vector velocidad aerodin´amica V [⃗] ; m la masa


del UAV; x, y, h son las coordenadas del centro de masas del avi´on (hacia el norte, hacia el


este y altitud); t el tiempo; T es el empuje suministrado por la h´elice; L la sustentaci´on, D


la resistencia aerodin´amica y µ el ´angulo de balance de la velocidad aerodin´amica (tambi´en

conocido como ´angulo de alabeo); y w x, w y son las componentes de la velocidad del viento

(viento horizontal y estacionario) seg´un los ejes x, y del sistema topoc´entrico.


Finalmente, resulta conveniente particularizar las ecuaciones anteriores para una condici´on


de vuelo sim´etrico. As´ı, considerando que la aeronave vuela sin ´angulo de resbalamiento (esto


es, la velocidad aerodin´amica est´a contenida en el plano de simetr´ıa del avi´on) y que la fuerza


aerodin´amica lateral C es nula, el sistema de ecuaciones (2.49)–(2.54) se transforma en


dx

= V a cos γ cos χ + w x, (2.55)
dt

dy

dt = V a cos γ sin χ + w y, (2.56)

dh

= V a sin γ, (2.57)
dt

m [d][V] [a] = T cos α − D − mg sin γ, (2.58)

dt

mV a cos γ [d][χ] = (L + T sin α) sin µ, (2.59)

dt

dγ
mV a = (L + T sin α) cos µ − mg cos γ. (2.60)

dt


Adem´as, otra consecuencia de mantener un vuelo sim´etrico, es que el ´angulo de alabeo del


32 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


avi´on µ (esto es, el que forma el plano sustentaci´on–resistencia con la vertical) coincide con el


´angulo de balance φ (formado por el plano de simetr´ıa del avi´on y la vertical), ya que en este caso,


la sustentaci´on y la resistencia est´an contenidas en el plano de simetr´ıa de la aeronave.

### 2.3. Estimaci´on de par´ametros


En esta secci´on se van a proporcionar los distintos par´ametros que aparecen en los modelos


detallados en las secciones anteriores. Con esto se particularizar´an los modelos proporcionados


en las secciones anteriores para la aeronave usada en este trabajo: el C´efiro UAV.


De forma general, de pueden distinguir dos tipos de par´ametros en los modelos descritos


anteriormente:


par´ametros geom´etricos y m´asicos,


par´ametros aerodin´amicos y propulsivos.


La estimaci´on del primer grupo de par´ametros no supone ning´un problema, ya que pueden


ser medidos directamente. As´ı, para la aeronave con la que se est´a trabajando en esta tesis, se


tienen los siguientes valores


Masa: m = 23 kg.


Tensor de inercia:



 2

 kg · m . (2.61)



I CG =









2,496 0 −0,373


0 4,451 0


−
0,373 0 6,509



Posici´on del centro de gravedad: x CG = 1,19 m, y CG = 0 m, z CG = 0 m.


Por el contrario, no puede decirse lo mismo de los distintos coeficientes de los modelos aero

din´amicos y propulsivos de las secciones 2.2.1.2 y 2.2.1.3, ya que no son magnitudes medibles


directamente, y tampoco se tienen m´etodos exactos que permitan encontrar sus valores con


total certidumbre. Teniendo en cuenta esta problem´atica, se va a mostrar en las siguientes sec

ciones los m´etodos empleados para estimar estos par´ametros. Adem´as, es importante remarcar


que dichos par´ametros s´olo se usar´an en simulaciones y no en el dise˜no de los controladores


de actitud (cap´ıtulo 3), ya que estos controladores incluyen leyes de adaptaci´on que permiten


estimarlos por s´ı mismos.


2.3. ESTIMACI ON DE PAR [´] AMETROS [´] 33

##### 2.3.1. Estimaci´on de par´ametros aerodin´amicos


La obtenci´on de un modelo aerodin´amico preciso de una aeronave puede considerarse una


tarea bastante complicada. De forma general, se puede afirmar que no existe ning´un m´etodo


num´erico que permita la obtenci´on de un modelo aerodin´amico de seis grados de libertad con


total exactitud. De hecho, puede decirse que la ´unica forma de obtener un modelo aerodin´amico


de un avi´on de gran precisi´on no es otra que acudir a una campa˜na de ensayos en vuelo o en


t´unel aerodin´amico.


La realizaci´on de este tipo de ensayos resulta ser una labor muy costosa debido al elevado


n´umero de horas de vuelo (o de t´unel aerodin´amico) que se necesitan. Adem´as, dista mucho


de ser trivial, ya que se requiere un dise˜no minucioso de las maniobras para identificar los


distintos tipos de par´ametros aerodin´amicos. A modo de ejemplo, en la referencia [Kimb 03] se


proporciona una visi´on general sobre el dise˜no de maniobras para en ensayos en vuelo, mientras


que en [Klei 06] se muestran t´ecnicas de tratamiento de datos obtenidos en ensayos en vuelo


para la identificaci´on de modelos aerodin´amicos.


El problema de estos m´etodos (aparte del coste y de la complejidad, ya mencionados), es que


para su realizaci´on en un avi´on no tripulado, se necesita disponer de un sistema de control de


vuelo que sea capaz de ejecutar las maniobras necesarias, a la vez que garantice la estabilidad


de la aeronave durante las mismas; que es justo lo que se est´a desarrollando en esta tesis. Por


lo tanto, es necesario acudir a otros m´etodos de modelado que no requieran la preexistencia del


sistema de control de vuelo.


Con estas circunstancias, el modelado aerodin´amico de la aeronave se va a basar en los m´e

todos contenidos en el Data Compendium (m´as conocido como DATCOM), de la Fuerza A´erea


Estadounidense (USAF). Esta herramienta fue desarrollada en los a˜nos 50 por parte de esta


fuerza a´erea, para dar respuesta a la problem´atica relacionada con el modelado de aviones (sobre


todo de cara a obtener caracter´ısticas de estabilidad y control). Debido a la deficiente capacidad


computacional de la ´epoca, se hizo una recopilaci´on de resultados de ensayos en vuelo y en t´unel


aerodin´amico de distintas geometr´ıas y condiciones de vuelo, unificando todos estos datos en


m´etodos semiemp´ıricos para calcular los distintos par´ametros aerodin´amicos, dando lugar a un


extenso documento [Finc 60]. Posteriormente, estos m´etodos fueron digitalizados, dando lugar


al software Digital DATCOM [Will 79], el cual permite obtener el modelo aerodin´amico del


avi´on a partir de un archivo de texto en el que se describe la geometr´ıa de la aeronave usando


un lenguaje de programaci´on propio.


Hay que decir que DATCOM no es un software de c´alculo aerodin´amico al uso, es decir, no


realiza una discretizaci´on de la geometr´ıa del avi´on, tratando de calcular las fuerzas aerodin´a

micas en cada elemento para obtener las fuerzas y momentos totales del avi´on. Por el contrario,


a partir de par´ametros geom´etricos sencillos, usa m´etodos emp´ıricos para obtener las distintas


fuerzas y momentos aerodin´amicos del avi´on. Esto permite incluir con facilidad elementos de la


34 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


geometr´ıa del avi´on que suelen ser de dif´ıcil modelado en los paquetes software convencionales


de c´alculo aerodin´amico, como son el fuselaje, la influencia del motor, o la interferencia ala

fuselaje; permitiendo obtener un modelo final con un grado de precisi´on muy aceptable. Para


tener una idea del nivel de precisi´on de DATCOM, se pueden ver trabajos como [Bosc 10], don

de se comparan par´ametros aerodin´amicos de una aeronave de geometr´ıa similar al C´efiro con


distintos m´etodos (entre los que est´an DATCOM), o [Blak 85] donde se comparan par´ametros


aerodin´amicos de un avi´on de caza obtenidos con DATCOM con los obtenidos en ensayos en


t´unel aerodin´amico.


Sin embargo, DATCOM tambi´en tiene algunos inconvenientes. Uno de los m´as importantes,


es que debido a su dise˜no, s´olo es v´alido para geometr´ıas de avi´on convencionales, ya que son las


´unicas para las que est´an disponibles estos m´etodos emp´ıricos de estimaci´on. As´ı, por ejemplo,


DATCOM pierde eficacia al trabajar con aviones con doble estabilizador vertical (como es el


caso del C´efiro). Adem´as, en este caso tampoco proporciona el efecto del tim´on de direcci´on,


adem´as de otros par´ametros aerodin´amicos presentes en el modelo.


Para solventar esto, se ha dise˜nado un software que integra DATCOM con otro programa


de c´alculo aerodin´amico basado en el bien conocido m´etodo de vortex lattice. Se trata de un


m´etodo basado en aerodin´amica potencial, aplicable ´unicamente al c´alculo de fuerzas en super

ficies sustentadoras de origen no viscoso. Este m´etodo realiza una panelizaci´on de las distintas


superficies definidas, calculando las presiones de cada panel, permitiendo as´ı obtener una apro

ximaci´on a la distribuci´on de presiones en dichas superficies (ver [Houg] para m´as detalles).


Por contra, el inconveniente de usar un m´etodo de vortex lattice, es que no se puede calcular la


influencia del fuselaje del avi´on.


De entre los distintos paquetes de software que implementan m´etodos de vortex lattice, en


esta tesis se ha hecho uso del “Tornado Vortex Lattice” [Torn], ya que es de c´odigo abierto, y su


implementaci´on en Matlab facilita el desarrollo del software de integraci´on con DATCOM.


Con estas bases, se ha desarrollado una herramienta de modelado aerodin´amico de aviones


mediante un software que permite integrar DATCOM y Tornado. As´ı, partiendo de un archivo de


entrada donde se define la geometr´ıa del avi´on, la herramienta permite traducir esta geometr´ıa


de entrada a los formatos compatibles con DATCOM y Tornado, ejecutando estos dos programas


bajo las mismas condiciones de vuelo. As´ı mismo, una etapa de postprocesado interpreta la


informaci´on devuelta por estos dos programas, desglosando la contribuci´on de los distintos


elementos del avi´on (ala, fuselaje, estabilizadores, etc) a los distintos par´ametros aerodin´amicos.


Finalmente, es el usuario el que decide cu´al de los dos m´etodos es m´as adecuado para modelar


las contribuciones de los distintos elementos del avi´on a cada par´ametro aerodin´amico.


A modo de ejemplo, en la figura 2.2 se muestra un esquema donde se describe c´omo se ha hecho


el modelado aerodin´amico para el C´efiro UAV. Como se puede ver en la figura, se ha definido en


DATCOM la geometr´ıa completa del avi´on, excepto los estabilizadores verticales (debido a las


limitaciones del software), al mismo tiempo que se modelan todas las superficies aerodin´amicas


2.3. ESTIMACI ON DE PAR [´] AMETROS [´] 35


Figura 2.2: Integraci´on de DATCOM y TORNADO para el modelado aerodin´amico del C´efiro.


del avi´on en Tornado. Una vez aplicados ambos m´etodos, el software de integraci´on postprocesa


los resultados de ambos, ofreciendo al usuario la contribuci´on de cada elemento del avi´on a cada


par´ametro aerodin´amico calculada por ambos m´etodos. Finalmente, se define que m´etodo de


c´alculo es el m´as adecuado para cada contribuci´on.


Como se puede ver en la definici´on del modelo aerodin´amico (2.44)–(2.48), es necesario es


necesario establecer una condici´on de vuelo de referencia. Concretamente, en este trabajo se ha


considerado como referencia un vuelo rectil´ıneo, uniforme, a altitud constante (nivel del mar)


y velocidad 19 m/s (Mach 0.059).


Es importante se˜nalar que se ha comprobado que el n´umero de Mach no afecta sensiblemente


a los distintos coeficientes aerodin´amicos calculados (si ´este var´ıa dentro del rango admisible de


la aeronave). Lo mismo ocurre con la altitud de vuelo (un vuelo a 3000 m implica variaciones


en los coeficientes aerodin´amicos del orden del 1 % respecto a los coeficientes calculados a nivel


del mar). Por este motivo s´olo se van a calcular los distintos coeficientes aerodin´amicos para


la condici´on de vuelo de referencia descrita anteriormente, de forma que la dependencia de las


fuerzas y momentos aerodin´amicos con la velocidad y la altitud de vuelo entrar´a ´unicamente


a trav´es de la presi´on din´amica (t´engase en cuenta que para obtener las fuerzas y momentos


aerodin´amicos a partir de sus correspondientes coeficientes adimensionales hay que multiplicar

´estos por la presi´on din´amica q = 2 [1] [ρV] [ 2] [).]


–
Como resultado, en las figuras 2.3 2.8 pueden encontrarse todos los coeficientes que in

tervienen en el modelo aerodin´amico (2.43)–(2.48), calculados a una velocidad de referencia


u s = 19 m/s, a nivel del mar.


36 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA



|Col1|Col2|Col3|Col4|
|---|---|---|---|
||||~~C~~Zq|
|||||
|||||
|||||
|||||


0 5 10 15


α



−4


−4.5


−5


−5.5


|C<br>Z|α ˙|Col3|Col4|
|---|---|---|---|
|||||
|||||
|||||
|||||



−5

|x 10 −3|Col2|
|---|---|
||CZδf|
|||

−20 0 20

δ f



0


−0.5


−1


−1.5

|Col1|Col2|Col3|C<br>Zα|
|---|---|---|---|
|||||
|||||
|||||

0 5 10 15


α



−0.9


−1


−1.1


−1.2


0.1


0.05


0


−0.05


−0.1



0 5 10 15


α

|Col1|Col2|C|Col4|
|---|---|---|---|
||||~~Z~~δe|
|||||
|||||
|||||
|||||



−20 0 20

δ e



5


0





Figura 2.3: Par´ametros del modelo de coeficiente C Z S .


α = −4 α = 2 α = 6 α = 10 α = 15



4


2


0


−2


−4


−6


−8


|Col1|Col2|Col3|C<br>Xα|
|---|---|---|---|
|||||
|||||
|||||
|||||
|||||
|||||
|||||
|||||
|||||
|||||
|||||


|x 10 −|−3|Col3|Col4|
|---|---|---|---|
|||~~C~~|Xδe<br>|
|||||
|||||
|||||
|||||
|||||
|||||


|x 10 −4|Col2|
|---|---|
||CXδf|
|||
|||
|||
|||
|||
|||
|||
|||



−20 0 20

δ e





3


2


1


0


−1


−2


−3


−4


−20 0 20

δ f



−0.03


−0.04


−0.05


−0.06


−0.07


−0.08


−0.09


−0.1


−0.11


−0.12


−0.13



0 5 10 15


α



Figura 2.4: Par´ametros del modelo de coeficiente C X S .


2.3. ESTIMACI ON DE PAR [´] AMETROS [´] 37



−0.575


−0.58





|Col1|Col2|Col3|C<br>Y|
|---|---|---|---|
||||~~p~~|
|||||
|||||
|||||
|||||


0 5 10 15


α

|Col1|Col2|Col3|Col4|Col5|C<br>Yδr|
|---|---|---|---|---|---|
|||||||
|||||||
|||||||
|||||||
|||||||



−20 −10 0 10 20 30

δ r



−0.585

|C<br>Y|Col2|Col3|Col4|
|---|---|---|---|
|~~β~~||||
|||||

0 5 10 15


α



−0.05


−0.1


−0.15


−0.2


−0.25


0.1


0.05


0


−0.05


−0.1



0.446


0.445


0.444


0.443


0.442


0.441


0.44


0.439


−0.1


−0.12


−0.14


0.072


0.0715




|Col1|Col2|Col3|Col4|
|---|---|---|---|
|~~CY~~r||||
|||||
|||||
|||||
|||||
|||||
|||||
|||||



0 5 10 15


α



Figura 2.5: Par´ametros del modelo de coeficiente C Y S .



|Col1|Col2|Col3|C<br>lβ|
|---|---|---|---|
|||||
|||||
|||||


0 5 10 15


α



−0.5

|Col1|Col2|Col3|Col4|
|---|---|---|---|
|~~C~~lp||||
|||||
|||||
|||||



0 5 10 15


α



−0.3


−0.35


−0.4


−0.45





|Col1|Col2|Col3|Col4|
|---|---|---|---|
|~~C~~lδa||||
|||||


−20 0 20

δ a





0.071

|Col1|Col2|Col3|Col4|
|---|---|---|---|
|~~C~~lr||||
|||||



0 5 10 15


α


0.01


0.005


0


−0.005


−0.01



0.05


0


−0.05




|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|Col11|Col12|
|---|---|---|---|---|---|---|---|---|---|---|---|
||||||||||||~~C~~lδr|
|||||||||||||
|||||||||||||
|||||||||||||
|||||||||||||



−25 −20 −15 −10 −5 0 5 10 15 20 25

δ r


Figura 2.6: Par´ametros del modelo de coeficiente C l S .


38 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA



0


−0.05


−0.1


−0.15


−0.2


−0.25

|Col1|Col2|Col3|C<br>mα|
|---|---|---|---|
|||||
|||||
|||||
|||||
|||||
|||||



0 5 10 15


α



−2.8


−3


−3.2


−3.4


−3.6


−3.8


−4





−4.2

|Col1|Col2|Col3|Col4|
|---|---|---|---|
||~~C~~|m ˙α||
|||||
|||||
|||||
|||||
|||||
|||||



0 5 10 15


α



−8.5


−9


−9.5


−10

|Col1|Col2|Col3|C<br>mq|
|---|---|---|---|
|||||
|||||
|||||

0 5 10 15


α



−0.02

|Col1|C|
|---|---|
||~~m~~δf|
|||
|||
|||
|||
|||
|||
|||



−20 0 20

δ f





0.3


0.2


0.1


0


−0.1


−0.2


−0.3


−0.4



|Col1|C|mδe|Col4|
|---|---|---|---|
|||||
|||||
|||||
|||||
|||||
|||||
|||||
|||||


−20 0 20

δ e



0.015


0.01


0.005


0


−0.005


−0.01


−0.015



Figura 2.7: Par´ametros del modelo de coeficiente C m S .



0.202


0.2


0.198


0.196


−0.22


−0.225


−0.23


−0.235


−0.24


0.01


0.005


0


−0.005



|Col1|Col2|Col3|C|
|---|---|---|---|
||||~~n~~β|
|||||
|||||
|||||


0 5 10 15


α

|Col1|Col2|Col3|C<br>n|
|---|---|---|---|
||||~~r~~|
|||||
|||||
|||||
|||||



0 5 10 15


α



−0.02


−0.03


−0.04





−0.05

|Col1|Col2|Col3|Col4|
|---|---|---|---|
||||~~Cn~~p|
|||||
|||||
|||||



0 5 10 15


α



0.05


0


−0.05



|C|Col2|Col3|Col4|Col5|Col6|
|---|---|---|---|---|---|
|~~n~~δr||||||
|||||||
|||||||


−20 −10 0 10 20 30


α





−0.01

|Col1|Col2|α = −4|α = 2|α = 6|α = 10|α = 15|Col8|
|---|---|---|---|---|---|---|---|
|||||||||
||||~~C~~|nδa||||
|||||||||
|||||||||
|||||||||
|||||||||



−30 −20 −10 0 10 20 30

δ a


Figura 2.8: Par´ametros del modelo de coeficiente C n S .


2.3. ESTIMACI ON DE PAR [´] AMETROS [´] 39

##### 2.3.2. Estimaci´on de par´ametros del modelo propulsivo


En esta secci´on se va a proporcionar un modelo propulsivo para obtener tanto el coeficiente de


par como el de potencia de la h´elice del avi´on. Esto permitir´a, junto con el modelo aerodin´amico


de la secci´on anterior, disponer de un modelo completo del avi´on con el que se est´a trabajando


en esta tesis.


A la hora de establecer un modelo de C T y C P para el sistema propulsor del avi´on, lo primero


que hay que tener en cuenta es la ausencia de m´etodos num´ericos fiables, o de bases de datos


experimentales para h´elices de paso fijo de aviones ligeros. As´ı, como se puede ver en trabajos


como [Bail 78, Ol 08] en este tipo de h´elices el n´umero de Reynolds es sensiblemente distinto al


de las h´elices de aviones tripulados convencionales, de modo que no son directamente aplicables


los m´etodos tradicionales para estimar modelos propulsivos de h´elices, ya que se ha podido


constatar que en realidad se obtienen rendimientos considerablemente inferiores.


Por este motivo, para obtener un modelo propulsivo del avi´on, se ha acudido directamente a


ensayos en t´unel de viento. As´ı, se ha desarrollado una bancada de pruebas equipada con sensores


de par, empuje y revoluciones del motor (adem´as de los sensores de tensi´on e intensidad, para


contabilizar la potencia el´ectrica demandada). Como se puede ver en la figura 2.9, el sistema se


instal´o en el t´unel aerodin´amico, realizando medidas de empuje, par, revoluciones y velocidad


del t´unel.


Figura 2.9: Bancada de la h´elice en el t´unel de viento.


Los resultados obtenidos se muestran en las figuras 2.10 y 2.11, donde se proporcionan las


curvas del coeficiente de tracci´on C T y del coeficiente de potencia C P en funci´on del par´ametro


de avance J.


40 CAP [´] ITULO 2. MODELO GENERAL DEL SISTEMA


0.07


0.06


0.05


0.04


0.03


0.02


0.01


0


−0.01



−0.02





−0.03

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
||||||2|||
|||Muestras<br>||||||
|||~~Ajuste: C~~T|~~= 0.06424~~|~~ −0.18991~~|~~J~~|||
|||||||||

0 0.1 0.2 0.3 0.4 0.5 0.6 0.7


J


Figura 2.10: Coeficiente de tracci´on de la h´elice obtenido en ensayos en t´unel de viento. Se
presentan tanto las muestras como el ajuste cuadr´atico propuesto para modelar el coeficiente
de tracci´on en funci´on del par´ametro de avance.


0.04


0.03


0.02


0.01


0



−0.01





−0.02

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|
|---|---|---|---|---|---|---|---|---|
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||
|~~M~~<br>A|~~M~~<br>A|~~uestras~~<br>juste: CP =|0.030204|0.030204|+0.017233J|+0.035504|J2 −0.2208|1J3|
|~~M~~<br>A|~~M~~<br>A||||||||

0 0.1 0.2 0.3 0.4 0.5 0.6 0.7


J


Figura 2.11: Coeficiente de potencia de la h´elice obtenido en ensayos en t´unel de viento. Se
presentan tanto las muestras como el ajuste c´ubico propuesto para modelar el coeficiente de
potencia en funci´on del par´ametro de avance.


2.3. ESTIMACI ON DE PAR [´] AMETROS [´] 41


Se proponen adem´as en estas figuras sendos modelos para obtener funciones expl´ıcitas que


permitan obtener de forma anal´ıtica la relaci´on entre C T y C P con el par´ametro de avance.


Para ello, se ha propuesto una funci´on de ajuste cuadr´atica para el coeficiente de tracci´on


y otra funci´on c´ubica para el de potencia, identificando los par´ametros de estas funciones


mediante m´ınimos cuadrados. Como se puede ver en las figuras, se obtiene un buen ajuste


del comportamiento real de la h´elice con estos modelos.


P´agina en blanco



42


# Cap´ıtulo 3 Dise˜no de Sistemas de Control de Actitud

Los sistemas de control de actitud tienen una larga historia en aeron´autica, estando hoy


d´ıa presentes en la mayor´ıa de los aviones comerciales actuales. El objetivo de estos sistemas


es alcanzar y mantener una cierta referencia (que se puede expresar mediante la velocidad


aerodin´amica, el ´angulo de trayectoria y el ´angulo de balance) garantizando al mismo tiempo


la estabilidad de la aeronave y un buen comportamiento de la respuesta del veh´ıculo (evitando,


por ejemplo, aceleraciones excesivas). Para ello, disponen de la capacidad de actuar sobre las


deflexiones de las superficies aerodin´amicas de control (tim´on de profundidad δ e, alerones δ a,


tim´on de direcci´on δ r ) y sobre el mando de motor (que en la figura se representa mediante

la variable δ t ). La figura 3.1 (en la que V [⃗] es el vector velocidad aerodin´amica, ⃗x es el vector















Figura 3.1: Entradas y salidas del sistema de control de actitud.



43


44 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


de posici´on, y φ [⃗] es un vector que contiene los ´angulos de actitud del veh´ıculo) representa el


diagrama de bloques gen´erico de un sistema de control de actitud.


Obs´ervese que el sistema de control de actitud estar´a sujeto tanto a las incertidumbres pre

sentes en el sistema como a los errores de navegaci´on. Puesto que estos ´ultimos no se pueden


eliminar, el sistema de guiado debe considerar la posici´on, velocidad y actitud estimadas por


el sistema de navegaci´on como correctas. Si el sistema de navegaci´on est´a bien dise˜nado, los


errores ser´an peque˜nos y estar´an acotados, por lo que no introducir´an mucho error en el control


de actitud.

### 3.1. Revisi´on del estado del arte


Teniendo en cuenta el creciente inter´es que est´an despertando las aeronaves no tripuladas


(UAVs), puede entenderse que la investigaci´on sobre sistemas de control de vuelo haya sido un


campo bastante activo en los ´ultimos a˜nos, por lo que se pueden encontrar en la literatura un


gran n´umero de trabajos relacionados con los sistemas de control de estos veh´ıculos.


Hist´oricamente, los sistemas de control de vuelo que han aparecido con mayor frecuencia


en la literatura est´an basados en modelos linealizados de las aeronaves en torno a distintos


puntos de operaci´on. Esto permite usar las bien conocidas t´ecnicas de control lineal, dando


lugar a distintos tipos de controladores seg´un la estrategia empleada (como PIDs, controladores


´optimos, controladores robustos, etc). Este tipo de sistemas de control son los m´as frecuentes


en las monograf´ıas existentes sobre din´amica y control de aviones.


Por ejemplo, en las referencias [McRu 73, Rosk 95] pueden encontrarse cap´ıtulos dedicados


al dise˜no de distintos controladores independientes (control de altitud, de velocidad, de rumbo,


etc) usando t´ecnicas cl´asicas de respuesta en frecuencia. En lugar de trabajar con la din´amica


completa del avi´on, la mayor´ıa de los controladores mostrados son monovariables, por lo que


resulta necesaria la identificaci´on de qu´e variable de control es la m´as adecuada para controlar


cada variable regulada. La gran ventaja de estos controladores es que resultan ser bastante sim

ples (en la mayor´ıa de los casos se utilizan PIDs), permitiendo una f´acil implementaci´on.


En obras como [BL S 03, McLe 90], adem´as de tratar las t´ecnicas cl´asicas de dise˜no de sis

temas de control de vuelo, se abordan t´ecnicas m´as modernas de s´ıntesis de controladores


(basadas en la realimentaci´on lineal del vector de estados), dando lugar a controladores mul

tivariables. Adem´as, se plantean otras t´ecnicas m´as avanzadas; por ejemplo, en [BL S 03] se


aborda el problema del control robusto, mientras que en [McLe 90] se dan algunas nociones


sobre controladores adaptativos.


Todas estas t´ecnicas de control basadas en sistemas linealizados dan lugar a controladores


simples y f´aciles de implementar, pero tienen el grave inconveniente de que est´an basados en un


punto de operaci´on concreto. De esta forma, cuando las condiciones de vuelo del avi´on cambian


3.1. REVISI ON DEL ESTADO DEL ARTE [´] 45


respecto del punto de operaci´on de dise˜no, los controladores no tienen por qu´e mantener las


especificaciones con las que fueron dise˜nados, pudiendo incluso ser incapaces de estabilizar el


avi´on.


Para solucionar este problema, han aparecido t´ecnicas basadas en gain scheduling (planifica

ci´on de ganancias). Los controladores basados en gain scheduling poseen par´ametros que var´ıan


en funci´on de alguna o algunas variables representativas del punto de operaci´on de la aeronave.


De esta forma consiguen adaptarse a los distintos puntos de operaci´on en los que trabaje la


aeronave.


En la referencia [Rugh 00] se puede encontrar una revisi´on bastante extensa de las aplicacio

nes de gain scheduling a la industria aeron´autica y automovil´ıstica. Puede comprobarse que


existen varias t´ecnicas que implementan esta idea. Entre ellas, una de las m´as simples y m´as


ampliamente usada consiste en dise˜nar un procedimiento de interpolaci´on de distintos contro

ladores dise˜nados para distintos puntos de operaci´on. As´ı, la aeronave tendr´ıa en la memoria


del computador de a bordo una bater´ıa de controladores que cubren una serie de puntos de


operaci´on representativos de la envolvente de vuelo del avi´on. En funci´on del punto de ope

raci´on en el que se encuentre en cada instante, un algoritmo de interpolaci´on permite generar


el controlador que m´as se adecua a la situaci´on actual de vuelo. Por ejemplo, en [Nich 93] se


muestra el dise˜no de un sistema de control de actitud para misiles, usando cuatro controladores


robustos H ∞ para distintos tipos de operaci´on.


Seg´un se comenta en [Rugh 00], los controladores basados en gain scheduling han sido amplia

mente utilizados en los trabajos sobre control aplicado, ya que permiten generar controladores


simples y f´aciles de implementar. Sin embargo, existen algunos inconvenientes que hacen que


esta t´ecnica haya perdido popularidad entre los investigadores. Concretamente, una de las des

ventajas consiste en que resulta complicado garantizar la estabilidad del sistema cuando el


estado se aleja de las trayectorias de equilibrio, o cuando el punto de operaci´on var´ıa demasiado


r´apido. Hay que tener en cuenta que la aeronave es un sistema inherentemente no lineal, por lo


que cualquier controlador dise˜nado bajo los m´etodos de control lineal cl´asico no podr´a garanti

zar la estabilidad del sistema en bucle cerrado m´as all´a del entorno del punto de operaci´on de


dise˜no.


Para superar estas dificultades asociadas a la no linealidad de la din´amica del avi´on, existen


publicaciones cient´ıficas en las que pueden encontrarse otras estrategias de control. Por ejemplo,


existen estrategias de linealizaci´on por realimentaci´on (ver [Ochi 91, Adam 94]) que permiten


convertir en un sistema lineal las ecuaciones generales no lineales de un avi´on, haciendo uso


de un controlador no lineal. El sistema lineal resultante puede ser controlado con las t´ecnicas


de control cl´asicas, pudiendo garantizarse la estabilidad global. Sin embargo, esta t´ecnica tiene


algunos inconvenientes. Por ejemplo, debe tenerse un conocimiento bastante preciso del modelo


del avi´on, ya que los t´erminos no lineales se eliminan directamente a trav´es del controlador, lo


cual es imposible cuando se tienen incertidumbres en algunos t´erminos del modelo (por ejemplo


46 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


en las fuerzas y momentos aerodin´amicos).


Otro aspecto perjudicial de la linealizaci´on por realimentaci´on es que se tiende a compensar


todos los t´erminos no lineales del modelo, sin discernir su car´acter (estabilizante o desestabili

zante). Esto puede dar lugar a leyes que hagan un uso intensivo y sin embargo innecesario de


las se˜nales de control. Adem´as, la cancelaci´on de t´erminos siempre se traduce en una p´erdida


de robustez del sistema, debido a las incertidumbres en el modelo.


Otra t´ecnica de control no lineal que puede encontrarse en aplicaciones aeroespaciales es


el backstepping [Krst 95a, Khal 02]. Esta estrategia se aplica en sistemas con estructuras en


cascada y puede combinarse con leyes de adaptaci´on que permitan estimar algunos par´ametros


desconocidos del modelo del sistema. El resultado es una ley de control general v´alida para


cualquier punto de operaci´on de la aeronave.


Un ejemplo de aplicaci´on de este m´etodo puede encontrarse en [Hark 03], donde se hace uso


de esta t´ecnica para dise˜nar sistemas de control de vuelo tanto para la din´amica longitudinal


como para la din´amica lateral-direccional. El resultado un ´unico sistema de control de vuelo


v´alido para toda la envolvente de la aeronave, garantiz´andose a priori la estabilidad global. Sin


embargo, esta estrategia de control tiene algunos inconvenientes de cara a su implementaci´on


pr´actica. As´ı, se usan las velocidades angulares como se˜nales de control, a trav´es de las cuales se


determinan las deflexiones necesarias de las superficies de control mediante t´ecnicas de control


allocation. Esto implica que se necesita un conocimiento perfecto del modelo aerodin´amico del


avi´on, lo cual resulta muy dif´ıcil de obtener.


Teniendo en cuenta dificultad de disponer de modelos aerodin´amicos precisos, existen ex

tensiones del backstepping que incorporan leyes de adaptaci´on de par´ametros, permitiendo


garantizar la estabilidad del sistema en presencia de incertidumbres param´etricas. Estos m´e

todos, conocidos como adaptive backstepping [Krst 95a, Farr 06] dan respuesta a gran parte


de la problem´atica existente en el dise˜no de sistemas de control de vuelo, ya que por un lado


son t´ecnicas que pueden lidiar con las no linealidades inherentes a la din´amica del avi´on, a la


vez que incorporan leyes de adaptaci´on para compensar las incertidumbres asociadas al modelo


aerodin´amico del mismo.


Un ejemplo de aplicaci´on de adaptive backstepping al dise˜no de sistemas de control de vuelo


puede encontrarse en [Farr 05]. En este trabajo se modelan las fuerzas y momentos aerodin´a

micos como funciones lineales de las variables de estado del avi´on, considerando desconocidos


los par´ametros de estas funciones. A partir de este modelo, se formula un controlador capaz de


llevar la velocidad aerodin´amica, el ´angulo de trayectoria y el ´angulo de rumbo a unos valores


deseados, a la vez que una ley de adaptaci´on se encarga de estimar los par´ametros desconocidos.


Adem´as, se introducen los llamados command filters, que permiten incorporar saturaciones y


limitaciones de velocidad de actuaci´on de las se˜nales de control. El resultado es un controlador


adaptativo no lineal v´alido para toda la envolvente de vuelo. Sin embargo, debido a su formula

ci´on multivariable, el controlador resultante es bastante complejo (de hecho no puede escribirse


3.1. REVISI ON DEL ESTADO DEL ARTE [´] 47


de forma expl´ıcita) y es de dif´ıcil implementaci´on.


En [Sonn 07] puede encontrarse otro trabajo similar al anterior. En este caso se proponen


t´ecnicas de backstepping adaptativo, con command filters para incorporar las restricciones en


las se˜nales de control, para un caza de empuje vectorial. La principal diferencia radica en el


modelo aerodin´amico empleado, ya que en este caso no se propone un modelo lineal de las


variables de estado del avi´on, sino que las fuerzas y momentos aerodin´amicos se calculan a


partir de redes neuronales, cuyos pesos son estimados por la ley de adaptaci´on. Al igual que en


el caso anterior, el controlador resultante tiene una formulaci´on compleja, que hace dif´ıcil su


implementaci´on.


En esencia, estos command filters, introducidos en [Farr 03] son filtros dise˜nados ad-hoc, cuyas


entradas son las se˜nales de control (virtuales o reales) que se van obteniendo durante el proceso


de dise˜no en cascada asociado al backstepping, mientras que sus salidas son las propias se˜nales


de control filtradas, as´ı como sus derivadas. Adem´as de poder implementar limitaciones en las


magnitudes de las se˜nales de control y en sus derivadas, la principal ventaja de estos filtros es


que proporcionan directamente las derivadas de las se˜nales de control virtuales filtradas a lo


largo del proceso de dise˜no en cascada.


Por otra parte, hay que tener en cuenta que la demostraci´on de estabilidad formal del sistema


en presencia de command filters presenta algunos problemas. As´ı, en [Farr 09] se demuestra


la estabilidad del sistema en presencia de command filters en el caso de sistemas sin par´ame

tros desconocidos, mientras que en [Dong 12] se extiende esta demostraci´on a sistemas SISO


con par´ametros indeterminados. Sin embargo, todav´ıa no existe ning´un resultado formal que


demuestre la estabilidad de un controlador adaptativo multivariable que haga uso de estos fil

tros. No obstante, hay que decir que aunque no se tenga un resultado formal de estabilidad,


se trata de una t´ecnica que funciona bastante bien en la pr´actica, pudiendo encontrarse nume

rosos controladores aplicados a aeronaves que hacen uso de estos filtros con buenos resultados


experimentales [Farr 05, Sonn 07, Sonn 10, Cao 11].


Partiendo de estos antecedentes, el objetivo de este cap´ıtulo ser´a desarrollar sistemas de


control de vuelo v´alidos para toda la envolvente de vuelo del avi´on, que sean capaces estabili

zar la aeronave con la m´ınima informaci´on posible sobre el modelo de la misma, y utilizando


s´olo informaci´on medible. Concretamente, la contribuci´on de esta disertaci´on (mostrada en


[Gavi 11a, Gavi 11b]) se va a centrar en la din´amica longitudinal. As´ı, se van a buscar controla

dores avanzados para la velocidad de vuelo y el ´angulo de trayectoria, ya que las ecuaciones del


movimiento que describen estas variables dependen fuertemente del punto de operaci´on de la


aeronave. Por otra parte, para completar el sistema de control de actitud, se emplear´an t´ecnicas


cl´asicas para el control lateral-direccional, las cuales permiten obtener buenos resultados (este


controlador se detallar´a en el ap´endice B).


Se emplear´an t´ecnicas de backstepping adaptativo para explotar la estructura en cascada del


sistema, a la vez que se usar´a informaci´on cualitativa sobre algunos par´ametros del modelo


48 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


aerodin´amico del avi´on para dar lugar a una ley de adaptaci´on simple y f´acil de implementar.


El resultado ser´an leyes de control no lineales mucho m´as simples que las descritas en referen

cias anteriores, a la vez que permiten estabilizar el sistema sin necesidad de conocer ning´un


par´ametro del mismo.


Entrando en la estructura del cap´ıtulo, en el la secci´on 3.2 se va a exponer el modelo longitu

dinal del avi´on usado en el desarrollo del controlador de velocidad y de ´angulo de trayectoria.


Seguidamente, en la secci´on 3.3 se tratar´a la formulaci´on del control de velocidad, mientras que


el controlador de ´angulo de trayectoria se tratar´a en la secci´on 3.4. Se finalizar´a el cap´ıtulo con


la secci´on 3.5 donde se mostrar´an los resultados obtenidos en simulaci´on.

### 3.2. Modelo de la din´amica longitudinal del avi´on


En primer lugar se van a formular las ecuaciones del movimiento de la din´amica longitudinal,


a partir de las cuales se realizar´a el dise˜no de los sistemas de control de velocidad aerodin´amica


y de ´angulo de trayectoria. Las variables de estado que se van a considerar en este problema son


la velocidad aerodin´amica V a, el ´angulo de trayectoria γ, el ´angulo de cabeceo θ y la velocidad

angular de cabeceo q. Como se˜nales de control, se van a usar la fuerza propulsiva F T 1 y la


deflexi´on del tim´on de profundidad δ e .


Como hip´otesis de partida, se supone que la aeronave mantiene en todo momento un vuelo


sim´etrico, esto es, se considera que el velocidad aerodin´amica est´a en el plano de simetr´ıa del


avi´on y que no existen fuerzas aerodin´amicas laterales en el mismo. Esta hip´otesis se justifica


teniendo en cuenta que la aeronave dispone de un regulador de ´angulo de resbalamiento (β)


para mantenerlo a cero (el cual se ha descrito en el ap´endice B).


El sistema de ecuaciones diferenciales que modela la din´amica longitudinal del avi´on puede


obtenerse a partir de los modelos generales establecidos en el cap´ıtulo 2. Concretamente, te

niendo en cuenta la hip´otesis de vuelo sim´etrico, puede construirse el modelo longitudinal a


partir de las ecuaciones (2.24), (2.29), (2.52) y (2.54), dando lugar a


˙ 1
V a = m [(][−][D][ +][ F] [T] [ cos][ α][ −] [mg][ sin][ γ][)][,] (3.1)

˙ 1
γ = (L cos φ + F T sin α cos φ − mg cos γ), (3.2)
mV a


˙
θ = q cos φ − r sin φ, (3.3)



˙ M(δ e )
q =




[I] [x]

pr − [I] [xz]
I I
y y



(δ e ) + [I] [z] [ −] [I] [x]

I I
y y



I
y



�p [2] − r [2] [�], (3.4)



donde m, I x, I y, I z, I xy son respectivamente la masa y los momentos de inercia de la aeronave;


α es el ´angulo de ataque, φ es el ´angulo de balance, p y r las componentes x y z de la veloci

1 Posteriormente se propondr´a una versi´on del controlador de velocidad en la que se sustituye el empuje como
se˜nal de control por las revoluciones de giro de la h´elice


3.2. MODELO DE LA DIN AMICA LONGITUDINAL DEL AVI [´] ON [´] 49


dad angular en ejes cuerpo (ver cap´ıtulo 2), mientras que L, D y M(δ e ) son respectivamente


la sustentaci´on, resistencia y momento de cabeceo (que depende del ´angulo de deflexi´on del


tim´on de profundidad, entre otras variables). N´otese adem´as que debido a la condici´on de vuelo


sim´etrico, se ha sustituido el ´angulo de alabeo µ por el de balance φ, ya que ambos coinciden


si el resbalamiento es nulo.


Hay que tener en cuenta que φ, p y r son variables de la din´amica lateral-direccional, por lo


que aqu´ı se considerar´an ´unicamente como par´ametros medibles.


Adem´as, de las ecuaciones (3.1)–(3.4), para cerrar el problema es necesario proporcionar una


relaci´on entre el ´angulo de ataque y las variables de estado longitudinales. De forma general


puede escribirse (ver [BL S 03])


sin γ = cos α cos β sin θ − (sin φ sin β + cos φ sin α cos β) cos θ, (3.5)


expresi´on que puede simplificarse si se introduce la hip´otesis de vuelo sim´etrico (β = 0)


sin γ = cos α sin θ − cos φ sin α cos θ. (3.6)


N´otese que de la ecuaci´on anterior, para el caso de vuelo en el plano vertical (φ = 0) puede


deducirse la conocida expresi´on γ = θ − α.


A modo de ilustraci´on, en la figura 3.2 puede verse un esquema con la definici´on de las fuerzas,


momentos y velocidades en el plano longitudinal, para el caso φ = 0.


Figura 3.2: Fuerzas, momentos y ´angulos en el problema longitudinal (φ = 0).


En lugar de trabajar con fuerzas y momentos aerodin´amicos directamente, es conveniente


introducir sus correspondientes coeficientes adimensionales, esto es




[1] 2 [ρV] [ 2] a [SC] [L] [, D][ = 1] 2



2 [ρV] [ 2] a [S][cC][¯] [m] [(][δ] [e] [)][,] (3.7)



L = [1]



2 [ρV] [ 2] a [SC] [D] [, M][ = 1] 2



donde ρ es la densidad del aire, S es la superficie alar de referencia del avi´on, ¯c es la cuerda


media, y C L, C D y C m (δ e ) son respectivamente los coeficientes de sustentaci´on, resistencia y


momento de cabeceo. Adem´as, como es usual en Mec´anica del Vuelo (ver referencias [Pama 98,


50 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


Loui 98, Phil 09]), se va a considerar el siguiente modelo de coeficientes de resistencia y momento


aerodin´amico


C D = C D 0 + k 1 C L + k 2 C L [2] [,] (3.8)


C m (δ e ) = C m 0 + C m α α + C m q q + C m δe δ e, (3.9)


donde C D 0, k 1, k 2, C m 0, C m α, C m q y C m δe son coeficientes aerodin´amicos del avi´on, que ser´an


considerados par´ametros desconocidos en este trabajo. De este modo, ser´a necesario dise˜nar le

yes de adaptaci´on que permitan estimar los valores de estos par´ametros e incluir las estimaciones


en las leyes de control.


Sin embargo, que estos par´ametros se consideren desconocidos no quiere decir que no se


disponga de ninguna informaci´on sobre ellos. Concretamente, el par´ametro C m δe, conocido como

potencia de control longitudinal, tiene un signo bien definido, ya que por dise˜no del avi´on, una


deflexi´on positiva del tim´on de profundidad implica un momento de picado (esto es, negativo).


Por tanto, aunque se suponga desconocido el valor de C m δe, se considerar´a en todo momento

que tiene signo negativo: C m δe < 0.


Por otra parte, tratando ahora el modelo de coeficiente de sustentaci´on, se va a establecer la


siguiente suposici´on:


Suposici´on 3.2.1 Se considera que el coeficiente de sustentaci´on C L es ´unicamente una fun

ci´on del ´angulo de ataque α. Adem´as, el eje de referencia x B (ver figura 3.2) se escoger´a de tal


manera que C L (0) = 0, esto es, x B ser´a paralelo a la l´ınea de sustentaci´on nula del avi´on. Esto


implica que se satisface la propiedad α · C L (α) ≥ 0 en todo el rango de operaci´on normal de la


aeronave.


Es de remarcar que esta ser´a la ´unica informaci´on sobre el coeficiente de sustentaci´on nece

saria para la formulaci´on del sistema de control longitudinal. Esto supone ventaja sobre otros


controladores existentes en la literatura, que necesitan imponer un modelo de sustentaci´on, e


incorporar una ley de adaptaci´on para estimar los par´ametros desconocidos de este modelo. A


diferencia de estas aproximaciones existentes, aqu´ı s´olo se hace uso de una propiedad sobra

damente conocida en aerodin´amica (esto es, ´unicamente se est´a suponiendo que la curva de


sustentaci´on de un avi´on est´a en el primer y en el cuarto cuadrante, sin importar su forma


concreta). Para constatar esto, pueden consultarse referencias como [Abot 59] donde se puede


encontrar un compendio de curvas de sustentaci´on para distintos perfiles y alas.


Con todo esto, el objetivo de este cap´ıtulo ser´a dise˜nar leyes de control que permitan al avi´on


seguir referencias en velocidad y ´angulo de trayectoria (V r, γ ref ), haciendo uso del empuje y de

la deflexi´on del tim´on de profundidad como se˜nales de control. Adem´as, estas leyes no deber´an


depender de ninguna informaci´on del modelo del avi´on m´as all´a de lo considerado en p´arrafos


anteriores.


Como se mencion´o en la introducci´on, se dise˜nar´an dos controladores separadamente: uno


3.3. CONTROLADOR DE VELOCIDAD AERODIN AMICA [´] 51


para la velocidad aerodin´amica (cuya din´amica viene dada por la ecuaci´on (3.1)) haciendo uso


del empuje del motor; y otro para el ´angulo de trayectoria (ecuaciones (3.2)–(3.4)), usando las


deflexiones del tim´on de profundidad. El desarrollo de estos controladores se mostrar´a en las


secciones 3.3 y 3.4, respectivamente.

### 3.3. Controlador de velocidad aerodin´amica


La velocidad aerodin´amica est´a gobernada por la ecuaci´on (3.1), en la que se puede sustituir


el modelo de resistencia D de la ecuaci´on (3.7), dando lugar a



V˙ a = [1]

m



− [1]

2 [ρV] [ 2] a [SC] [D] [ +][ F] [T] [ cos][ α][ −] [mg][ sin][ γ], (3.10)

� �



donde se considerar´a que α y γ son magnitudes medibles, y que F T es la se˜nal de control del


problema. Adem´as, se usar´a el modelo de resistencia


C D = C D 0 + k 1 α + k 2 α [2], (3.11)


donde C D 0, k 1 y k 2 son par´ametros desconocidos. Denotando V r a la velocidad de referencia, y


considerando el error en velocidad como z V := V a − V r, se puede escribir la din´amica del error


de seguimiento de la siguiente forma



˙
z V = − [1]



− g sin γ − V [˙] r
m



cos α
2m [ρ][ (][z] [V] [ +][ V] [r] [)] [2] [ S][ϕ] [V] [ (][α][)] [T] [ ·][ θ] [V] [ +][ F] [T] m



cos α
= −β 1 �z V [2] [+][ V] [ 2] r [+ 2][z] [V] [ V] [r] � ϕ V (α) [T] - θ V + F T − g sin γ − V [˙] r, (3.12)

m



donde se ha definido


ϕ V (α) := �1 α α [2] [�] [T], θ V := [C D 0 k 1 k 2 ] [T], β 1 := [ρS] (3.13)

2m [,]


siendo θ V un vector de par´ametros desconocidos, mientras que ϕ V se define usando la ecuaci´on

(3.11) de la forma C D = ϕ V (α) [T] - θ V - 0. Adem´as, hay que tener en cuenta que por definici´on


se tiene que β 1 - 0.


Por tanto, el problema de control de velocidad se traduce en calcular la ley de F T, que permita


hacer estable el origen del sistema (3.12), en presencia de par´ametros desconocidos asociados al


coeficiente de resistencia del avi´on. En este sentido, en [Gavi 11a] se propuso una ley de control


con este prop´osito, la cual se resume en el siguiente p´arrafo:

##### Ley de control 1


Considerando el problema de control de velocidad aerodin´amica descrito por sistema (3.12) y

siendo θ [ˆ] V una estimaci´on de θ V definido en (3.13), se puede definir la siguiente ley de control


52 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


adaptativa



m
F T =
cos α



g sin γ + V [˙] r + β 1 (z V [2] [+][ V] [ 2] r [)][ϕ] V [(][α][)] [T] [ ·][ ˆ][θ] [V] [−] [κ] [V] 1 [z] [V], (3.14)
� �



˙ˆ
θ V = −β 1 �z V [3] [+][ z] [V] [V] [ 2] r � Γ V ϕ V (α), (3.15)


la cual garantiza que z V y θ [ˆ] V permanecen globalmente acotadas, a la vez que z V converge a


cero.


Para demostrar la estabilidad del sistema (3.12) en presencia de esta ley de control, se va a


definir la siguiente funci´on de Lyapunov




[1] 2 [z] V [2] [+ 1] 2



W V = [1]



2θ˜ TV [Γ] [V] −1 θ˜ V, (3.16)



donde θ [˜] V := θ V − θ [ˆ] V es el vector de error de estimaci´on y Γ V = Γ V T - 0 es la matriz de


ganancias de la ley de adaptaci´on. De este modo, la derivada temporal de (3.16) a lo largo de


las trayectorias de (3.12) puede escribirse de la siguiente forma


W˙ V = z V −β 1 �z V [2] [+][ V] [ 2] r [+ 2][z] [V] [ V] [r] � ϕ V (α) [T]   - θ V + F T cos α − g sin γ − V [˙] r + θ [˜] TV [Γ] [V] −1 ˙˜θ V
� m �

= −2β 1 V r ϕ V (α) [T]    - θ V z V [2] [−] [κ] [V] 1 [z] V [2] [−] [β] [1] [z] [V] [ (][z] V [2] [+][ V] [ 2] r [)][ϕ] V [(][α][)] [T] [ ·][ ˜][θ] [V] [ +][ ˜][θ] TV [Γ] [V] −1 ˙˜θ V

= −2β 1 V r ϕ V (α) [T]    - θ V z V [2] [−] [κ] [V] 1 [z] V [2] [+][ ˜][θ] TV Γ V −1 ˙˜θ V − β 1 z V (z V2 [+][ V] [ 2] r [)][ϕ] V [(][α][)], (3.17)
� �


donde se ha sustituido F T por (3.14). Adem´as, por definici´on el primer y el segundo t´ermino de


(3.17) son negativos, mientras que el ´ultimo t´ermino se cancela mediante la ley de adaptaci´on

(3.15), teniendo en cuenta que θ [˙ˆ] V = − [˙˜] θ V .


Por tanto, al ser W V positivo definido, radialmente no acotado, y W [˙] V ≤ 0, puede concluirse

mediante el teorema de LaSalle-Yoshizawa que z V y θ [ˆ] V est´an globalmente acotados y que z V

converge a cero.


Es de rese˜nar que aunque el controlador que se acaba de describir cumple los objetivos pro

puestos, todav´ıa puede obtenerse a partir de ´el una versi´on m´as simplificada. As´ı, teniendo en


cuenta que la velocidad aerodin´amica V a es siempre positiva, puede obtenerse una versi´on m´as


simple tanto de la ley de control como de la ley de adaptaci´on, si se hace uso de esta propiedad


para eliminar los t´erminos cuadr´aticos y c´ubicos de la ley de control y adaptaci´on anterior. Esto


se puede resumir en el siguiente p´arrafo:

##### Ley de control 2

Considerando el sistema (3.12) y siendo θ [ˆ] V una estimaci´on de θ V definido en (3.13). Conside

rando adem´as que la velocidad aerodin´amica del avi´on V a siempre tiene signo positivo, se puede


llegar a una ley de control adaptativa simplificada, definida por



m
F T =
cos α



g sin γ + V [˙] r + β 1 V r [2] [ϕ][(][α][)] [T] [ ·][ ˆ][θ] [V] [−] [κ] [V] 1 [z] [V], (3.18)
� �


3.3. CONTROLADOR DE VELOCIDAD AERODIN AMICA [´] 53


˙ˆ
θ V = −β 1 z V V r [2] [Γ] [V] [ ϕ] V [(][α][)][,] (3.19)


que garantiza que z V y θ [ˆ] V permanecen globalmente acotadas, a la vez que z V converge a cero.


La demostraci´on de la estabilidad del sistema parte de la misma funci´on de Lyapunov que en


el caso anterior, esto es



W V = [1]



2 θ˜ TV [Γ] [V] −1 ˜θ V, (3.20)



2 [1] [z] V [2] [+ 1] 2



donde de nuevo θ [˜] V := θ V − θ [ˆ] V es el error de estimaci´on y Γ V = Γ V T - 0 es la matriz de


ganancias de la ley de adaptaci´on. La derivada temporal de (3.20) a lo largo de las trayectorias


de (3.12) queda ahora


W˙ V = z V −β 1 (z V + V r ) [2] ϕ V (α) [T]   - θ V + F T cos α − g sin γ − V [˙] r + θ [˜] TV [Γ] [V] −1 ˙˜θ V
� m �

= −β 1 2z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [z] [V] [ β] [1] [z] V [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V]

−z V β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [−] [F] [T] cos α + g sin γ + V [˙] r − θ [˜] TV [Γ] [V] −1 ˆθ [˙] V . (3.21)
� m �


Considerando que la velocidad aerodin´amica siempre es positiva, se puede ver que el error en


velocidad z V = V a − V r satisface: z V ≥−V r, o lo que es lo mismo −z V ≤ V r . Teniendo en cuenta

adem´as la definici´on del coeficiente de resistencia C D = ϕ V (α) [T] - θ V ≥ 0, se puede acotar el

segundo t´ermino de W [˙] de la forma


−z V β 1 z V [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ ≤] [β] [1] [z] V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ .] (3.22)


De este modo, la derivada temporal de la funci´on de Lyapunov queda


˙ cos α
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [−] [z] [V] β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [−] [F] [T] + g sin γ + V [˙] r
� m �

−θ [˜] TV [Γ] [V] −1 ˆθ [˙] V . (3.23)


Incorporando ahora la ley de control y de adaptaci´on (3.18)–(3.19) se puede ver que


˙
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [κ] [V] 1 [z] V [2] [≤] [0][.] (3.24)


Por tanto, puede concluirse que z V y θ [ˆ] V permanecen globalmente acotadas, a la vez que z V

converge a cero.


Como se puede ver, tanto el controlador 1 como 2 permiten controlar la velocidad aerodin´ami

ca del avi´on en cualquier punto de operaci´on (con una ´unica ley), y sin necesidad de conocer los


par´ametros del coeficiente de resistencia aerodin´amica, lo cual responde a los objetivos plantea

dos inicialmente. Sin embargo, hay que tener presente que para su dise˜no se han hecho algunas


hip´otesis sobre la se˜nal de control del problema que merecen un estudio m´as detallado.


Uno de los aspectos que no se ha tenido en cuenta es la posible presencia de saturaciones en


54 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


el empuje. As´ı, en la demostraci´on de la estabilidad del sistema en bucle cerrado se ha supuesto


que en todo momento el valor de la se˜nal de control F T viene dado por la ecuaci´on de la ley


de control (ya sea (3.14) o (3.18)), las cuales no tienen presente las posibles saturaciones que


puedan ocurrir. Esta hip´otesis se va a eliminar en la secci´on 3.3.1 donde se va a analizar la


estabilidad del sistema en presencia de saturaciones de la se˜nal de control.


Por otra parte, como suele ser habitual en muchos trabajos existentes [Farr 05, Sonn 09], se


ha tomado el empuje del avi´on como una se˜nal de control del sistema, considerando que el avi´on


puede generar cualquier valor de empuje deseado (dentro de los l´ımites del sistema propulsor).


Sin embargo, hay que tener presente que la se˜nal de control real del avi´on es la posici´on de


palanca del motor (o en este caso, la se˜nal PWM que se env´ıa al controlador electr´onico de


velocidad del motor), de manera que esta hip´otesis implica que se dispone de un modelo de


empuje que permite relacionar la posici´on de palanca con la fuerza propulsiva generada, o bien,


que se dispone de un controlador de bajo nivel que permite alcanzar las consignas de empuje


demandadas por el controlador de velocidad.


Para eliminar estas hip´otesis, en la secci´on 3.3.2 se va a incorporar el modelo del sistema


propulsor a la estructura de control adaptativo. Para ello, se va a tener en cuenta que el avi´on


con el que se est´a trabajando dispone de un sistema propulsor compuesto por una h´elice de paso


fijo accionada por un motor el´ectrico. Adem´as, el controlador electr´onico de velocidad asociado


al motor dispone de un regulador interno de revoluciones de giro, estableciendo una relaci´on


lineal entre revoluciones y posici´on de palanca de motor. Esto permite usar las revoluciones


de giro de la h´elice (Ω) como se˜nal de control de bajo nivel, sin m´as que incluir el modelo de


empuje de la h´elice en la ecuaci´on (3.1).

##### 3.3.1. Controlador de velocidad con saturaciones en el empuje


En la formulaci´on original del sistema de control de velocidad se asumi´o que la fuerza propul

siva coincide siempre con el valor comandado por la ley de control. Sin embargo, hay que tener


en cuenta que las limitaciones f´ısicas del sistema propulsor impiden que el empuje real salga

del intervalo [0, F [¯] T ], donde F [¯] T denota el empuje m´aximo posible.


A continuaci´on se va a analizar qu´e ocurre si la ley de control demanda un empuje fuera


de este intervalo. Dicho an´alisis partir´a de (3.23), considerando por separado las dos posibles


saturaciones.


Hip´otesis inicial: Se va a considerar que la condici´on de vuelo de referencia, dada por (γ, V r ),


puede ser ejecutada por la aeronave, teniendo en cuenta sus limitaciones f´ısicas. Matem´atica

mente, esto se traduce en asumir que el valor del empuje que equilibra la ecuaci´on (3.12) es


alcanzable. As´ı, el valor de F T resultante de


cos α
0 = −β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [+][ F] [T] − g sin γ − V [˙] r, (3.25)

m


3.3. CONTROLADOR DE VELOCIDAD AERODIN AMICA [´] 55


debe estar dentro de las limitaciones f´ısicas del motor, o lo que es lo mismo



cos α
β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [+][ g][ sin][ γ][ + ˙][V] [r] [∈] 0, F [¯] T
� m



.
(3.26)
�



La expresi´on se puede traducir en las siguientes desigualdades


β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ +][ g][ sin][ γ][ + ˙][V] [r] [ ≥] [0][,] (3.27)


cos α
β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [+][ g][ sin][ γ][ + ˙][V] [r] [≤] [F][¯] [T] (3.28)

m [.]


A continuaci´on se va a estudiar el comportamiento del sistema en el caso en el que la ley de


control (3.18) provoque saturaciones.


Caso 1. F T = F [¯] T


Considerando el caso en el que la ley de control satura en el valor m´aximo de empuje, la


ecuaci´on (3.18) se traduce en


cos α
g sin γ + V [˙] r + β 1 V r [2] [ϕ][(][α][)] [T] [ ·][ ˆ][θ] [V] [ −] [κ] [V] 1 [z] [V] [ ≥] [F][¯] [T] m [,] (3.29)


por lo que


cos α
β 1 V r [2] [ϕ][(][α][)] [T] [ ·][ ˆ][θ] [V] [ −] [F][¯] [T] + g sin γ + V [˙] r ≥ κ V 1 z V . (3.30)

m


Por otra parte, considerando el comportamiento real del avi´on, hay que tener en cuenta que el


empuje aplicado ser´a el m´aximo, en lugar del demandado por la ley de control. As´ı, sustituyendo

F T = F [¯] T en (3.23) se obtiene


˙ cos α
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [z] [V] β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [F][¯] [T] + g sin γ + V [˙] r
� m �

−θ [˜] TV [Γ] [V] −1 ˆθ [˙] V, (3.31)


donde se puede ver que β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [F][¯] [T] cosm α [+][ g][ sin][ γ][ + ˙][V] [r] ≤ 0 por la hip´otesis ini� �

cial.


Para analizar la estabilidad del sistema, es necesario considerar dos subcasos:


1. z V ≥ 0. En este caso se puede usar la ley de adaptaci´on original, dada por la ecuaci´on (3.15).


De esta forma, se tiene


˙ cos α
W V ≤−β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [z] [V] β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ ˆ][θ] [V] [ −] [F][¯] [T] + g sin γ + V [˙] r, (3.32)
� m �


y aplicando la cota (3.30) junto con que z V es positivo, se obtiene


˙
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [κ] [V] 1 [z] V [2] [.] (3.33)


56 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


2. z V ≤ 0. En este caso, se propone detener por completo la ley de adaptaci´on. As´ı, la derivada


temporal de la funci´on de Lyapunov queda


˙ cos α
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [z] [V] β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [F][¯] [T] + g sin γ + V [˙] r
� m �

≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [,] (3.34)


donde se ha tenido en cuenta que la hip´otesis (3.28) implica que
β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [−] [F][¯] [T] cosm α [+][ g][ sin][ γ][ + ˙][V] [r] ≤ 0. Con estas consideraciones, se tiene que
�W˙ V es definida negativa en todos los casos estudiados.�


La modificaci´on de la ley de adaptaci´on considerada aqu´ı (con la subdivisi´on en los dos


subcasos) tiene un sentido f´ısico que merece la pena comentar. As´ı, analizando las condiciones

para que el sistema entre en saturaci´on superior (F T = F [¯] T ) a trav´es de la ley de control (3.18),


se puede ver que esta saturaci´on puede venir dada por dos condiciones:


1. Si se produce un aumento brusco en la velocidad de referencia, lo que implicar´ıa que z V =


V a − V r ser´ıa negativa); y la ganancia κ V 1 es suficientemente grande, el ´ultimo t´ermino de la


ley de control puede crecer considerablemente llevando el sistema a saturaci´on (n´otese que


este es el subcaso 2). En esta situaci´on, la aeronave acelerar´ıa menos de lo que lo har´ıa si


se pudiese obtener el empuje demandado por la ley de control, lo cual har´ıa que la ley de


adaptaci´on interpretara que se est´a produciendo un aumento en la resistencia aerodin´amica


que justifica esa menor aceleraci´on.


Por consiguiente, la estrategia planteada aqu´ı es parar la adaptaci´on si se llega a este caso. As´ı,


no se falsea la estimaci´on de la resistencia aerodin´amica debido a los efectos de la saturaci´on


del empuje.


2. Al hilo del caso anterior, si no se para la ley de adaptaci´on durante la saturaci´on, el coeficiente


de resistencia estimado crecer´ıa considerablemente, de forma que cuando la velocidad llegue a


su valor de referencia (y por tanto z V se haga positivo), se tendr´ıa un coeficiente de resistencia


estimado artificialmente alto. Esto podr´ıa propiciar que el sistema permaneciera en saturaci´on


superior incluso despu´es de haber superado la referencia (z V  - 0), debido a que el pen´ultimo


t´ermino de (3.18) podr´ıa ser dominante.


Para evitar que se produzca este problema, el m´etodo propuesto aqu´ı no detiene la ley de


adaptaci´on si se cumple z V  - 0. De esta forma la ley (3.19) provoca una disminuci´on en la


resistencia estimada, haciendo que ´esta vuelva a los valores correctos.


Caso 2. F T = 0


Una vez mostrado el an´alisis para el caso en el que F T = F [¯] T, puede pensarse en encontrar


una soluci´on sim´etrica aplicable en el caso en el que se produzca la saturaci´on F T = 0.


Partiendo del mismo razonamiento que se hizo anteriormente, se tienen las siguientes desigual

3.3. CONTROLADOR DE VELOCIDAD AERODIN AMICA [´] 57


dades


g sin γ + V [˙] r + β 1 V r [2] [ϕ][(][α][)] [T] [ ·][ ˆ][θ] [V] [−] [κ] [V] 1 [z] [V] [≤] [0][,] (3.35)


β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ +][ g][ sin][ γ][ + ˙][V] [r] [ ≥] [0][,] (3.36)


donde la primera de ellas viene dada por la saturaci´on inferior del empuje, mientras que la


segunda se deriva de la hip´otesis que establece que (V r, γ) son valores alcanzables con un empuje


F T dentro de sus l´ımites. Adem´as hay que tener en cuenta que la derivada de la funci´on de


Lyapunov est´a acotada por


W˙ V ≤−β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [z] [V] β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ +][ g][ sin][ γ][ + ˙][V] [r] − θ [˜] TV [Γ] [V] −1 θˆ V . (3.37)
� �


De nuevo se va a dividir el an´alisis en dos subcasos:


1. z V ≤ 0. Si se da esta condici´on, se usa la ley de adaptaci´on original, dada por (3.19). De esta


manera, se tiene


˙
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [z] [V] β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ ˆ][θ] [V] [ +][ g][ sin][ γ][ + ˙][V] [r] . (3.38)
� �


Aplicando la cota (3.35) y teniendo en cuenta que −z V es positivo, se puede escribir


˙
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [ −] [κ] [V] 1 [z] V [2] [.] (3.39)


2. z V ≥ 0. En este caso, se propone parar la ley de adaptaci´on, de manera que la derivada de


la funci´on de Lyapunov viene dada por


˙
W V ≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [−] [z] [V] β 1 V r [2] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [+][ g][ sin][ γ][ + ˙][V] [r]
� �

≤ −β 1 z V [2] [V] [r] [ϕ] V [(][α][)] [T] [ ·][ θ] [V] [,] (3.40)


donde se ha usado (3.36) y −z V ≤ 0.


De este modo, al igual que en el caso anterior, se puede concluir que W˙ V es semidefinida


negativa en ambas situaciones.


Por ´ultimo se van a resumir las modificaciones hechas la ley de adaptaci´on para incorporar el


efecto de las saturaciones en el empuje en la siguiente ley de control

##### Ley de control 3


Considerando el problema de control de velocidad descrito por el sistema (3.12), y teniendo

en cuenta que la se˜nal de control F T presenta saturaciones del tipo F T ∈ [0, F [¯] T ], en base a lo


expuesto en esta secci´on, se puede escribir la siguiente ley de control y adaptaci´on



m
F T =
cos α



g sin γ + V [˙] r + β 1 V r [2] [ϕ][(][α][)] [T] [ ·][ ˆ][θ] [V] [−] [κ] [V] 1 [z] [V], (3.41)
� �


58 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]



˙ˆ
θ V =












0 si F T ≤ 0 y z V ≥ 0,

0 si F T ≥ F [¯] T y z V ≤ 0,

−β 1 z V V r [2] [Γ] [V] [ ϕ] V [(][α][)] en otros casos,



(3.42)



con la cual z V tiende a cero (o lo que es lo mismo, V a tiende a V r ), a la vez que el vector de

par´ametros estimados θ [ˆ] V permanece acotado.

##### 3.3.2. Incorporaci´on del modelo de motor en el controlador de ve- locidad


En esta secci´on se va a proponer una evoluci´on del controlador de velocidad mostrado ante

riormente, con el fin de usar como se˜nal de control las revoluciones de giro de la h´elice, en lugar


de la fuerza propulsiva.


Como se ha comentado antes, la aeronave con la que se est´a trabajando en esta tesis dispone


de un sistema propulsor compuesto por una h´elice de paso fijo accionada por un motor el´ectri

co. Adem´as, dicho motor est´a gobernado por un controlador electr´onico de velocidad (conocido


como ESC, por sus siglas en ingl´es), que recibe la se˜nal de control del piloto (δ t ), y gestiona la


potencia el´ectrica que env´ıa al motor en funci´on del modo de funcionamiento que tenga progra

mado (t´engase en cuenta que el ESC dispone de un microprocesador interno que implementa


bucles de control de bajo nivel). Concretamente, se ha configurado el controlador electr´onico


de velocidad de modo que se establezca una relaci´on lineal entre la se˜nal PWM enviada por el


piloto y las revoluciones alcanzadas por el motor (Ω). Esto permite considerar a Ωcomo una


verdadera se˜nal de control.


Esto implica una mejora respecto de los controladores descritos anteriormente, as´ı como res

pecto de muchos sistemas de control para UAVs que se pueden encontrar en la literatura en los


que tambi´en se usa el empuje como se˜nal de control. Como se puede ver en la secci´on 2.2 el


empuje de un avi´on depende de la velocidad de vuelo, de la altitud y de la palanca de mando del


piloto (entre otros factores). De este modo, usar el empuje para controlar la velocidad requeri

r´ıa o bien disponer de un modelo “perfecto” del motor, o de un controlador de bajo nivel para


mantener el valor deseado de la fuerza propulsiva ante cambios en algunas variables de estado


como la velocidad o la altitud de vuelo. Estos inconvenientes se eliminan con la aproximaci´on


que se va a describir en esta secci´on, al incorporar el modelo de empuje del motor dentro de la


formulaci´on del controlador.


Para introducir las revoluciones del motor en la ecuaci´on que rige la din´amica de la velocidad,


es necesario definir un modelo de empuje. Como se ha mostrado en la secci´on 2.2, se puede


considerar que el empuje generado por una h´elice de paso fijo viene dado por


⃗F T = [4] (3.43)

π [2] [ρR] [4] [Ω] [2] [C] [T] [(][J][)][,]


3.3. CONTROLADOR DE VELOCIDAD AERODIN AMICA [´] 59


donde C T (J) es el coeficiente de empuje, el cual depende del par´ametro de avance de la h´elice



J = [πu]

ΩR [, siendo][ u][ la velocidad seg´un el eje][ x] [B] [ y][ R][ el radio de giro de la h´elice. Adem´as,]

considerando peque˜nos ´angulos de ataque y resbalamiento, se puede realizar la aproximaci´on



u ≈ V a, de modo que el par´ametro de avance quedar´ıa J = [πV] [a]

ΩR [.]


El problema est´a en definir la forma funcional del coeficiente de tracci´on de la h´elice en


funci´on del par´ametro de avance. En la secci´on 2.3 se mostraron los resultados de los ensayos


de identificaci´on del modelo propulsivo del avi´on, realizado en un t´unel de viento. A partir de


ellos, se puede ver que resulta bastante adecuado modelar el coeficiente de tracci´on como una


funci´on parab´olica del par´ametro de avance. En la figura 3.3 se muestra de nuevo este ajuste


parab´olico, junto con los puntos obtenidos en la campa˜na de ensayos en t´unel de viento.


0.07


0.06


0.05


0.04


0.03


0.02


0.01


0


−0.01



−0.02





−0.03

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
||||||2|||
|||Muestras<br>|||2|2|2|
|||~~Ajuste: C~~T|~~= 0.064249~~|~~ −0.18991~~|~~J~~|||
|||||||||

0 0.1 0.2 0.3 0.4 0.5 0.6 0.7


J


Figura 3.3: Coeficiente de tracci´on de la h´elice


Incorporando este modelo de C T, se va a definir la fuerza propulsiva del avi´on como


F T = πρΩ [2] R [4] [ �] C T 0 − C T 2 J [2] [�] . (3.44)


Adem´as, aunque C T 0 y C T 2 han sido medidos en t´unel aerodin´amico, se va a considerar que


son par´ametros desconocidos (con valor constante). De esta forma se conseguir´a un controlador


v´alido para cualquier h´elice de paso fijo.


Una vez establecido el modelo propulsivo, se puede reescribir la ecuaci´on din´amica de velocidad


de la siguiente forma



2 [1] m [ρV] [ 2] a [SC] [D] [+ 1]



˙
V a = − [1]



(3.45)
m [πρ][Ω] [2] [R] [4] [C] [T] [(][J][) cos][ α][ −] [g][ sin][ γ,]


60 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


donde de nuevo α y γ son variables medibles, mientras que la se˜nal de control ser´a ahora Ω [2] .


Considerando (3.8) y el modelo de C T de la figura 3.3, se tienen los siguientes modelos de


coeficiente de resistencia y de empuje


C D = C D 0 + k 1 α + k 2 α [2], (3.46)



2
, (3.47)
�



C T = C T 0 − C T 2



V a
�4πΩR



donde C D 0, k 1, k 2, C T 0 y C T 2 son par´ametros desconocidos. Al igual que en las secciones ante

riores, V r denota la velocidad aerodin´amica de referencia, al mismo tiempo que se introduce la


variable de error z V := V a − V r . Con todo esto, la ecuaci´on de la din´amica del error queda


˙
z V = − (z V + V r ) [2] ϕ V (α) [T]   - θ V + C T [′] 0 [cos][ α][ Ω] [2] [ −] [p,] (3.48)


habi´endose definido


T
ϕ V (α) := �1 α α [2] cos α�,



T

,
�



θ V := ρSC D 0

2m

�



D 0 ρSk 1


2m 2m



1 ρSk 2


2m 2m



2 ρR [2] C T 2


2m 16πm



16πm



p := g sin γ + V [˙] r, (3.49)

C T [′] 0 [:=][ πρR] m [4] [C] [T] [0], (3.50)


donde θ V ∈ R [4] es el vector de par´ametros desconocidos.


Con todo esto, el problema de control de velocidad consiste en hacer el origen de (3.48) estable,


usando como se˜nal de control las revoluciones de giro del motor. Adem´as, se van a considerar


las siguientes hip´otesis:


C1. V r es una referencia dada.


C2. θ V es un vector constante de par´ametros desconocidos.


C3. C T [′] 0 [es un par´ametro desconocido cuyo signo es positivo. Por razones pr´acticas, se considerar´a]

que existe una cota inferior conocida para este par´ametro C T [′] 0,min [>][ 0.]


C4. Se van a tener en cuenta saturaciones en la se˜nal de control y en su derivada.


C5. cos α tendr´a siempre signo positivo, ya que por limitaciones aerodin´amicas, el avi´on s´olo


puede operar a peque˜nos ´angulos de ataque.


Para abordar este problema de control, se va dise˜nar un controlador no lineal adaptativo que


permita estimar los par´ametros desconocidos; junto con un command filter que permita incluir


en el problema saturaciones en las se˜nales de control y en sus derivadas (ver [Farr 03]).


El command filter se va a formular como un sistema de segundo orden estable, cuya entrada es


la se˜nal de control generada por el controlador no lineal de velocidad, mientras que su salida es


la se˜nal de control real que habr´ıa que comandar a la aeronave, la cual satisface sus limitaciones


3.3. CONTROLADOR DE VELOCIDAD AERODIN AMICA [´] 61


en magnitud y derivada gracias al dise˜no del filtro.



Formalmente, este filtro se puede escribir como

q˙ 1 q 2

= 

� q˙ 2 �  2ξω n �S ˙Ω˙Ω u � 2ωξω n [2] n ��S Ω [Ω] [2][2][u] [(Ω] [2][v]



ω n [2]
� 2ξω n



��



−
S Ω [Ω] [2] l [2][u] [(Ω] [2][v] [)][ −] [q] [1] �� q 2 �





,



=







q 2
 2ξω n �S ˙Ω˙Ω lu � 2ωξω n [2] n ��S



Ω

˙Ω
�



�

�



�



=



q 1
� q 2



, (3.51)



donde ω n y ξ son la frecuencia natural y el amortiguamiento del filtro (los cuales deben ser

adecuadamente seleccionados para obtener un ancho de banda apropiado), Ω [2] v [es la se˜nal de]


control virtual calculada por la ley de control de velocidad (la cual no tiene por qu´e satisfacer


ninguna limitaci´on f´ısica del motor), Ωes la se˜nal de control real enviada al ESC (la cual ahora


s´ı tiene en cuenta las limitaciones impuestas), Ω u y Ω l son los l´ımites superior e inferior de las

revoluciones de la h´elice, Ω [˙] u y Ω [˙] l son los l´ımites superior e inferior de la tasa de cambio de


dichas revoluciones, y S x [x] l [u] [(][x][) es un operador de saturaci´on, que se puede definir de la siguiente]


forma



S x [x] l [u] [(][x][) =]












x u si x ≥ x u,


x si x u - x ≥ x l,


x l si x < x l .



(3.52)



Al introducir el filtro (3.51) en el sistema, la se˜nal de control Ωenviada al ESC satisfar´a

siempre sus restricciones, independientemente del valor de Ω [2] v [calculado por la ley de control]


de velocidad. As´ı, es necesario incluir el posible error entre ambas se˜nales de control en la


formulaci´on del problema, con el fin de mantener la estabilidad. De este modo, se va a introducir


la siguiente variable de error compensada


z¯ V = z V − χ, (3.53)


donde χ es otra variable de estado introducida para contabilizar los efectos de las restricciones

de la se˜nal de control (esto es, las diferencias entre Ω [2] y Ω [2] v [) en el sistema. De esta manera, se]


definir´a la din´amica de χ de la siguiente manera


˙
χ = −κ V χ + C [ˆ] T [′] 0 [cos][ α] �Ω [2] − Ω [2] v �, (3.54)


siendo C [ˆ] T [′] 0 [una estimaci´on del par´ametro desconocido][ C] T [′] 0 [, mientras que][ κ] [V] [ es una constante]


cuyo valor se seleccionar´a posteriormente.


De este modo, usando (3.53), (3.48) y (3.54), la din´amica de ¯z V se puede escribir de la


forma


˙¯
z V = − (z V + V r ) [2] ϕ V (α) [T]   - θ V − p + C [˜] T [′] 0 [cos][ α][ Ω] [2] [ +][ kχ][ + ˆ][C] T [′] 0 [cos][ α][ Ω] v [2] [,] (3.55)


62 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


donde se ha introducido el error de estimaci´on C [˜] T [′] 0 [:=][ C] T [′] 0 [−] [C][ˆ] T [′] 0 [.]


Para encontrar la ley de control adaptativa que satisfaga los objetivos propuestos, se va a


partir de la siguiente funci´on de Lyapunov



2 [1][z][¯] V [2] [+ 1] 2



2 [Γ] C [−] T [′] [1] 0 C˜ T [′][2] 0 [,] (3.56)



W V = [1]



2θ˜ TV [Γ] [V] −1 θ˜ V + 2 [1]



donde θ [˜] V := θ V − θ [ˆ] V y Γ V = Γ V T - 0 son el error de estimaci´on y la matriz de ganancias de

la ley de adaptaci´on de θ V (siendo θ [ˆ] V la estimaci´on de θ V ); mientras que Γ C T [′] 0 [es la ganancia]

de la ley de adaptaci´on de C T [′] 0 [.]


As´ı, la derivada de (3.56) a lo largo de las trayectorias (3.55) puede escribirse de la forma


˙

¯
W V = z V − (z V + V r ) [2] ϕ V (α) [T]  - θ V + kχ − p + C [˜] T [′] 0 [cos][ α][ Ω] [2] [ + ˆ][C] T [′] 0 [cos][ α][ Ω] v [2]
� �

T −1 ˙˜ ′ ˙˜
+θ [˜] V [Γ] [V] θ V + ˜C T 0 [Γ] C [−] T [′] [1] 0 C T 0 . (3.57)


Si se propone la ley de control



1
Ω [2] v [=] Cˆ T [′] 0 [cos][ α]



p + (z V + V r ) [2] ϕ(α) [T] - θ [ˆ] V − κ V z V, (3.58)
� �



la derivada de la funci´on de Lyapunov (3.57) queda de la forma

W˙ V = −κ V ¯z V [2] [+ ˜][C] T [′] 0 �Γ [−] C T [1] [′] 0 C˙˜ T′ 0 [+ ¯][z] [v] [ cos][ α][ Ω] [2] [�]

+θ [˜] TV Γ V −1 ˙˜θ V − z¯ V (z V + V r ) 2 ϕ V (α), (3.59)
� �


donde se ha sustituido Ω [2] v [por (][3.58][) y se ha tenido en cuenta que ¯][z] [V] [ =][ z] [V] [ −] [χ][.]


Como se puede ver, por definici´on el primer t´ermino de W [˙] V es semidefinido negativo. Adem´as,

el segundo t´ermino, cuyo signo es indeterminado debido a la presencia de θ [˜] V, puede eliminarse


de (3.59) si se selecciona la ley de adaptaci´on


˙˜ ˙ˆ
2
θ V = −θ V = ¯z V (z V + V r ) Γ θ V ϕ V (α). (3.60)


Finalmente, para eliminar el t´ermino que involucra a C [˙˜] T [′] 0 [, se puede proponer la siguiente ley]


de adaptaci´on h´ıbrida



˙ˆ
C T′ 0 [=]



0 si C [ˆ] T [′] 0 [=][ C] T [′] 0,min [y ¯][z] [V] [ ≤] [0] (3.61)
� Γ C T [′] 0 [z][¯] [V] [ cos][ α][ Ω] [2] en otros casos,



la cual se ha formulado a partir de un operador de proyecci´on para evitar la posibilidad de que el

par´ametro estimado C [ˆ] T [′] 0 [se anule (lo que generar´ıa una singularidad en la ley de control).]

N´otese que si la ley de adaptaci´on (3.61) est´a activa, esto es C [˙ˆ] T [′] 0 [=][ −][C][˙˜] T [′] 0 [= Γ] [C] T [′] 0 [z][¯] [V] [ cos][ α][ Ω] [2] [,]


3.3. CONTROLADOR DE VELOCIDAD AERODIN AMICA [´] 63


se produce la anulaci´on de este t´ermino. En caso contrario, cuando C [˙ˆ] T [′] 0 [= 0 (primera rama]

de (3.61)), este termino se hace negativo, ya que para que se d´e esta condici´on en la ley

de adaptaci´on se tiene que cumplir que ¯z V < 0, al mismo tiempo que Ω [2] cos α es siempre


positivo.


Una vez demostrado el car´acter semidefinido negativo de (3.59), se puede demostrar la con

vergencia a cero de la variable de error compensada ¯z V . Queda ahora por ver la convergencia


al origen de la variable de error z V . Como se menciona en [Dong 12], no existe demostraci´on


formal de esta convergencia si el sistema tiene saturaciones, sin embargo, se tiene evidencia


pr´actica que si se hace el filtro lo suficientemente r´apido, la variable χ tiende r´apidamente a


cero, lo cual se traduce al mismo tiempo en que la variable de error ˜z V tiende tambi´en cero. En


este sentido, existen numerosos trabajos relacionados con sistemas de control de vuelo donde


se usa satisfactoriamente esta t´ecnica, como [Farr 05, Sonn 07, Sonn 10, Cao 11].


Finalmente, sintetizando todo el desarrollo realizado en esta secci´on, se puede condensar la


ley de control adaptativa para la velocidad de vuelo en el siguiente p´arrafo:

##### Ley de control 4


Considerando el problema de control de velocidad, descrito por el sistema (3.55), y usando


como se˜nal de control las revoluciones de giro del motor (la cual presenta limitaciones en


m´odulo y derivadas), se puede escribir la siguiente ley de control adaptativa que permite seguir


las referencias impuestas en la vuelo



1
Ω [2] v = Cˆ T [′] 0 [cos][ α]



p + (z V + V r ) [2] ϕ(α) [T] - θ [ˆ] V − κ V z V, (3.62)
� �



˙ˆ ¯
θ V = −z V (z V + V r ) [2] Γ θ V ϕ V (α), (3.63)



˙ˆ
′
C T 0 =



0 si C [ˆ] T [′] 0 [=][ C] T [′] 0,min [y ¯][z] [V] [ ≤] [0] (3.64)
� Γ C T [′] 0 [z][¯] [V] [ cos][ α][ Ω] [2] en otros casos,



donde para calcular la variable de error compensada ¯z v = z V − χ, es necesario usar el filtro


˙
χ = −κ V χ + C [ˆ] T [′] 0 [cos][ α] �Ω [2] − Ω [2] v �, (3.65)


con el que se puede obtener χ.


Finalmente, para calcular la se˜nal de control real del problema (Ω), la cual es comandada


al ESC (adem´as de ser usada por el filtro anterior), es necesario aplicar el siguiente command

filter, cuya entrada es el valor de Ω [2] v [calculado mediante la ley de control (][3.62][)]



, (3.66)




˙Ω

¨Ω
�



�



ω n [2]
2ξω n
�



��




S 0 [Ω] [2][u] [(Ω] [2] v [)][ −] [Ω] − Ω [˙]
�� � 



=



 ˙Ω

 2ξω n �S ˙Ω˙Ω lu � 2ωξω n [2] n ��S







2ξω n



S ˙Ω u
˙Ω l
�



siendo la variable de estado del filtro Ω, la que se enviar´a como consigna al ESC del motor, la


cual tiene en cuenta limitaciones en magnitud y derivada del r´egimen de giro del motor (debido


64 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


al dise˜no del filtro).


Puede verse en la figura 3.4 un diagrama de bloques con las conexiones de cada uno de los


subsistemas que componen este controlador adaptativo de velocidad.


ESC







Figura 3.4: Diagrama de bloques del controlador adaptativo de velocidad aerodin´amica (ley de
control 4).


Por ´ultimo, para cerrar esta secci´on, resulta interesante realizar un comentario acerca de las


leyes de adaptaci´on introducidas. As´ı, hay que tener presente que la formulaci´on del controlador


se ha realizado con la premisa de que no se conoce el valor de ning´un par´ametro aerodin´amico


ni propulsivo de la aeronave, lo que ha dado lugar a dos leyes de adaptaci´on: una para el vector

de par´ametros desconocidos θ [ˆ] V y otra para el par´ametro que multiplica a la se˜nal de control
Cˆ T [′] 0 [. Sin embargo, hay que tener en cuenta que el par´ametro][ C] T [′] 0 [en la pr´actica resulta f´acil de]

medir, ya que representa el coeficiente de tracci´on est´atico de la h´elice empleada (como se puede


ver en la figura 3.3, se trata del coeficiente de tracci´on con J = 0, esto es, con el avi´on parado).


De este modo, con un sencillo ensayo est´atico (sin necesidad de emplear un t´unel de viento) se


puede medir dicho coeficiente, lo que permitir´ıa eliminar la ley de adaptaci´on asociada, dando


lugar a un controlador mucho m´as simple.

### 3.4. Control del ´angulo de trayectoria


A continuaci´on se va a proponer una ley de control para el ´angulo de trayectoria. Como se


ha comentado en la introducci´on, se van a buscar leyes de control que permitan garantizar la


estabilidad de la aeronave en todo su rango normal de operaci´on, y que al mismo tiempo no


requieran conocer ning´un par´ametro del modelo del mismo. As´ı, se va a proponer una ley de


3.4. CONTROL DEL ANGULO DE TRAYECTORIA [´] 65


control basada en backstepping adaptativo que explote adem´as algunas propiedades f´ısicas de


la aerodin´amica del avi´on para dar lugar a un controlador simple y f´acil de implementar.


El desarrollo del controlador se va a hacer en dos fases. En primer lugar se va a exponer la


ley de control presentada en [Gavi 11b], con la cual se obtiene un control adaptativo del ´angulo


de trayectoria, v´alido para vuelo en el plano vertical (´angulo de balance cero). Posteriormente,


se propondr´a una modificaci´on de la ley original, obteni´endose un controlador de ´angulo de


trayectoria v´alido para virajes coordinados a ´angulo de balance constante.

##### 3.4.1. Movimiento en el plano vertical


A continuaci´on se va a proponer una nueva ley de control del ´angulo de trayectoria para


un avi´on volando en el plano vertical. El objetivo fundamental de esta ley ser´a garantizar el


seguimiento de referencias en dicho ´angulo, suponiendo que modelo aerodin´amico del avi´on es


totalmente desconocido. As´ı, respecto al coeficiente de sustentaci´on s´olo se asumir´an algunas


propiedades f´ısicas sobradamente conocidas (no se impondr´a una forma funcional concreta),


mientras que se asumir´a un modelo coeficiente de momento aerodin´amico lineal (como se es

tablece en la mayor´ıa de las referencias sobre Mec´anica del Vuelo), con todos sus par´ametros


desconocidos.


Las bases de este controlador se mostraron en [Gavi 11a], aunque en ese caso era necesario un


estimador del ´angulo de ataque de equilibrio (ya que, como se ver´a m´as adelante, esta variable


no resulta directamente medible). Posteriormente, en [Gavi 11b] se present´o el dise˜no que se va


a mostrar aqu´ı, el cual ´unicamente usa variables medibles en la ley de control, eliminando la


presencia del estimador de la ley de control inicial.


La din´amica de cabeceo del avi´on est´a gobernada por las ecuaciones (3.2)–(3.4), junto con el


modelo aerodin´amico (3.7). Si adem´as se supone un vuelo en el plano vertical, esto es µ = 0,


se llega al siguiente sistema de ecuaciones simplificadas



˙ 1
γ =
mV a



1

a [C] [L] [+][ F] [T] [sin][ α][ −] [mg][ cos][ γ], (3.67)
2 [ρV] [ 2]

� �



˙
θ = q, (3.68)



˙ ρV [2] Sc¯
q =

2I
y



�C m 0 + C m α α + C m q q + C m δe δ e � . (3.69)



Hay que tener en cuenta que para un vuelo en el plano vertical, se puede establecer la siguiente


relaci´on entre ´angulo de ataque, ´angulo de cabeceo y ´angulo de trayectoria


α = θ − γ. (3.70)


Entrando en el desarrollo de la ley de control, en primer lugar hay que decir que se van a


considerar las siguientes hip´otesis simplificativas:


66 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


- Tal como se propone en [Hark 03], se asume que cos γ ≈ cos γ ref .


- Se considera que la referencia en el ´angulo de trayectoria es constante, esto es ˙γ ref = 0.


- El sistema propulsor del avi´on no puede producir empuje negativo, por lo que se satisface


que F T ≥ 0.


- Se considera que V a es un par´ametro medible.


De este modo, se puede ver que que bajo estas hip´otesis, la ecuaci´on (3.67) puede reescribirse


de la siguiente manera


˙
γ = f (α) = f (θ − γ), (3.71)


donde la funci´on escalar f se define como



.
�



1
f (α) :=
mV a



1

2 [ρV] [ 2] a [SC] [L] [(][α][) +][ F] [T] [ sin][ α][ −] [mg][ cos][ γ] [ref]

�



Analizando la aerodin´amica del avi´on, y en particular teniendo presente que αC L (α) ≥ 0


(como se estableci´o en la secci´on 3.2), puede verse que la funci´on f (α) tiene una propiedad muy


interesante que resultar´a muy ´util en el desarrollo de la ley de control.


As´ı, considerando α 0 como el ´angulo de ataque de equilibrio, que hace que f (α 0 ) = 0 para un


valor dado del ´angulo de trayectoria de referencia γ ref, bajo las hip´otesis que se han establecido

puede demostrarse que la funci´on f (α) satisface que


(α − α 0 )f (α) > 0. (3.72)


Esta propiedad no es m´as que una formalizaci´on de la f´ısica del vuelo de un avi´on. As´ı, para


una condici´on de vuelo dada por V a y F T (constantes), existe un ´angulo de ataque de equilibrio


(o lo que es lo mismo, un coeficiente de sustentaci´on de equilibrio), que hace que la aeronave

mantenga un ´angulo de trayectoria estacionario γ ref (siempre que el ´angulo de trayectoria

demandado no exceda las limitaciones f´ısicas del avi´on).


Es importante se˜nalar que ´esta es la ´unica informaci´on sobre la funci´on f (α) que se va a usar


para dise˜nar el controlador de ´angulo de trayectoria, lo cual supone una clara mejora respecto


de otras trabajos similares que pueden encontrarse en la literatura, ya que en estos es necesario


realizar una parametrizaci´on del coeficiente de sustentaci´on y estimar dichos par´ametros en la


ley de adaptaci´on.


Entrando en la formulaci´on del controlador, en primer lugar se va realizar un cambio de


coordenadas, para desplazar el equilibrio de las variables de estado al origen. As´ı, se va introducir


3.4. CONTROL DEL ANGULO DE TRAYECTORIA [´] 67


el vector de error de las variables de estado como












.
 (3.73)





 :=



γ − γ ref

θ − γ ref − α 0

q



z =









z 1

z 2

z 3



Hay que tener en cuenta que α 0 es desconocido, ya que resulta de resolver la ecuaci´on f (α) = 0,


y no se dispone de m´as informaci´on de la funci´on f (α) m´as all´a de la propiedad (3.72). Por


tanto, la variable z 2 no resulta medible y no podr´a ser utilizada en el ley de control final.


Reescribiendo las ecuaciones (3.67)–(3.69) junto con (3.71) en el nuevo conjunto de variables


de error (3.73) se obtiene


˙
z 1 = η(z 2 − z 1 ), (3.74)


˙
z 2 = z 3, (3.75)


˙
z 3 = β 2 �C m 0 + C m α (z 2 − z 1 + α 0 ) + C m q z 3 + C m δe δ e �, (3.76)


a [S][c][¯]
donde se ha definido β 2 := [ρV] 2 [ 2] I y y


η(x) := f (x + α 0 ). (3.77)


Hay que tener en cuenta que la propiedad (3.72) implica que la funci´on escalar η(x) satisface


x · η(x) ≥ 0.


Con todo esto, se puede definir el problema de control que se va a resolver en esta secci´on. As´ı,


se va buscar hacer el origen del sistema escrito en variables de error (3.74)–(3.76) globalmente

estable, es decir (γ, θ, q) = (γ ref, θ ref, 0), para lo cual se usar´a como se˜nal de control la deflexi´on


del tim´on de profundidad δ e . Adem´as, se considerar´an las siguientes condiciones:


C1. γ ref es una referencia dada. Deber´a estar dentro de las limitaciones f´ısicas del avi´on.


C2. α 0 es desconocido, lo que implica que θ ref := α 0 + γ ref tambi´en lo es.


C3. La potencia de control longitudinal C m δe de la ecuaci´on (3.9) es desconocida. Sin embargo,


el dise˜no del avi´on hace que su signo sea siempre negativo.


C4. El vector de salidas medibles del sistema y ∈ R [3] se define de la siguiente manera.











 ≡



z 1

z 2 − z 1 + α 0

z 3






.
 (3.78)



y :=









γ − γ ref

α


q



A continuaci´on se describen los pasos para estabilizar el sistema en cascada (3.74)–(3.76)


haciendo uso de backstepping.


Paso 1. En primer lugar, se considera el sistema descrito por la ecuaci´on (3.74), el cual se


68 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


estabiliza usando z 2 como se˜nal de control virtual. As´ı, se puede definir la funci´on de Lyapu

nov


W 1 = [1] 1 [,] (3.79)

2 [z] [2]


cuya derivada temporal es W [˙] 1 = z 1 η(z 2 − z 1 ).


Seleccionando la ley de control virtual z 2 = u 1 (z 1 ) = −κ γ 1 z 1 (hay que tener en cuenta que

z 1 = y 1, y por tanto es medible), se tiene


˙
W 1 | z 2 =u 1 (z 1 ) = z 1 η(−(1 + κ γ 1 )z 1 ),


por lo que W [˙] 1 | z 2 =u 1 (z 1 ) es negativa definida si se selecciona κ γ 1 - −1.


Paso 2. Introduciendo ahora el error del estado z 2 respecto a la ley de control virtual del paso


anterior, se puede definir la nueva variable de error


˜
z 2 := z 2 − u 1 (z 1 ).


Escribiendo las ecuaciones (3.74)–(3.75) en t´erminos de esta nueva variable, se tiene


˙
z 1 = η(˜z 2 − (1 + κ γ 1 )z 1 ), (3.80)


˙˜
z 2 = z 3 + κ γ 1 η(˜z 2 − (1 + κ γ 1 )z 1 ). (3.81)


Sobre este sistema se puede definir la funci´on de Lyapunov


z˜ 2 −(1+κ γ1 )z 1
W 2 = c 1 W 1 + η(s)ds,
� 0


la cual es definida positiva, ya que la propiedad (3.72) hace que el t´ermino integral as´ı lo sea.


Como se ver´a m´as adelante, al incluir este t´ermino integral (propuesto en [Krst 95b]), junto


con la propiedad x · η(x) ≥ 0, se consigue garantizar el car´acter semidefinido negativo de la


derivada de la funci´on de Lyapunov sin necesidad de emplear la funci´on desconocida η en la ley


de control.


Calculando la derivada temporal de W 2 se tiene


˙
W 2 = c 1 z 1 η + η (z 3 + κ γ 1 η − (1 + κ γ 1 )η)


= −η [2] + (c 1 z 1 + z 3 )η, (3.82)


donde, por simplicidad en la notaci´on, se ha omitido el argumento de la funci´on η, de manera


que η = η(˜z 2 − (1 + κ γ 1 )z 1 ).


Seleccionando la ley de control virtual z 3 = u 2 (z 1 ) = −c 1 z 1, la ecuaci´on (3.82) se transforma


3.4. CONTROL DEL ANGULO DE TRAYECTORIA [´] 69


en


˙
W 2 = −η [2], (3.83)


por lo que es negativa definida.


Usando el teorema de LaSalle, se puede concluir que z 1 y ˜z 2 tienden al mayor conjunto

invariante dentro del conjunto {(z 1, ˜z 2 ) ∈ R [2] : η = 0}, el cual, haciendo uso de la propiedad


(3.72) y (3.77) puede escribirse como


(z 1, ˜z 2 ) ∈ R [2] : ˜z 2 − (1 + κ γ 1 ) z 1 = 0. (3.84)


Analizando ahora la din´amica residual de este conjunto se tiene


˙
z 1 = 0, (3.85)


˙˜
z 2 = −c 1 z 1, (3.86)


La ecuaci´on (3.85) implica que z 1 es una constante. Adem´as, la derivada del conjunto es

˙˜
z 2 − (1 + κ γ 1 ) ˙z 1 = 0, por lo que se obtiene que ˙˜z 2 = 0. Teniendo en cuenta tambi´en la ecuaci´on

(3.86) puede concluirse que el mayor conjunto invariante es el origen z 1 = ˜z 2 = 0, y lo que es


m´as, al ser W 2 radialmente no acotada, puede decirse que el origen es globalmente estable.


Esta conclusi´on implica que γ → γ ref, θ → θ ref incluso aunque θ ref sea desconocido; o lo que

es lo mismo, se consigue que el ´angulo de ataque tienda a su valor de equilibrio (α 0 ) aunque se


desconozca cu´al es dicho valor de equilibrio. Adem´as, hay que destacar que este comportamiento


se ha conseguido con leyes de control que ´unicamente usan variables de estado medibles (n´otese


la ausencia de z 2 en la ley de control virtual), y que no se tiene ning´un conocimiento de la


funci´on f (α) m´as all´a de la propiedad (3.72).


Finalmente, hay que se˜nalar que en el trabajo previo [Gavi 11a] se introdujeron elementos

adicionales en W 2 para conseguir hacer aparecer un t´ermino negativo que involucrara ˜z 2 [2] [en ˙][W] [2] [.]


Esto permite demostrar la convergencia exponencial al equilibrio, pero tiene el inconveniente


de que hace aparecer a la variable ˜z 2 en la ley de control, la cual no es medible, ya que como


se puede ver en (3.73), requiere el conocimiento de α 0 (que por hip´otesis del problema, es


indeterminado). Por el contrario, en la versi´on del controlador propuesta en esta secci´on, se


ha conseguido hacer desaparecer el ´angulo de ataque de equilibrio de la ley de control, lo


que permite que ´esta funcione sin requerir ning´un conocimiento del modelo aerodin´amico del


avi´on (m´as all´a de las hip´otesis establecidas anteriormente). Adem´as, aunque esta mejora se


haya conseguido a costa de sacrificar la estabilidad exponencial, en la secci´on 3.5 se ver´a que


proporciona buenos resultados en simulaci´on.


Paso 3. Finalmente, en este ´ultimo paso se extiende el m´etodo de backstepping para generar


una ley de control real, que haga uso de la se˜nal de control del sistema (δ e ). Adem´as, teniendo


70 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


en cuenta que en la ecuaci´on (3.76) aparecen par´ametros asociados al modelo de coeficiente de


momento aerodin´amico que son desconocidos, se va a introducir una ley de adaptaci´on para


estimar en l´ınea estos par´ametros.


Las ecuaciones del sistema a considerar para este ultimo paso de backstepping, son las resul

tantes de componer el subsistema (3.80)-(3.81) con la ecuaci´on (3.76). Introduciendo en dicho


sistema la nueva variable de error


z˜ 3 := z 3 − u 2 (z 1 ) = z 3 + c 1 z 1, (3.87)


se obtiene el modelo del sistema en este ´ultimo paso de backstepping


˙
z 1 = η, (3.88)


˙˜ ˜
z 2 = z 3 − c 1 z 1 + κ γ 1 η, (3.89)


˙˜ ˜
z 3 = β 2 C m δe �ϕ [T] γ [·][ θ] [γ] [ +][ δ] [e] � − β 2 κ γ 3 z 3 + c 1 η, (3.90)


donde se ha definido el vector de par´ametros aerodin´amicos desconocidos θ γ ∈ R [4] de la for

ma



θ γ := � CC mm δe0



C m α
C m δe



1

C m δe



C m q
C m δe



T
, (3.91)
�



y el vector de magnitudes medibles ϕ γ (y) ∈ R [4] como












=




1


y 2

y 3

κ γ 3 (y 3 + c 1 y 1 )






.
(3.92)




ϕ γ (y) :=









1


α


z 3

κ γ 3 z˜ 3



N´otese que δ e es la deflexi´on del tim´on de profundidad, la cual es la se˜nal de control real del


sistema.


Para calcular la ley de control, se va a definir la siguiente funci´on de Lyapunov




[3]

2 [z][˜] 3 [2] [+][ |][C] [m] 2 [δe] [|]



W 3 = W 2 + [c] [3]




[m] [δe] ˜ T

2 θ γ [Γ] [−] γ [1] [θ][˜] [γ] [,] (3.93)



donde c 3 - 0, Γ γ = Γ [T] γ [>][ 0 es la matriz de ganancias de la ley de adaptaci´on,][ ˆ][θ] [γ] [ es la estimaci´on]

de θ γ y θ [˜] γ := θ γ − θ [ˆ] γ es el vector de error de estimaci´on.


De esta forma, la derivada temporal de la funci´on de Lyapunov queda


˙

˜
W 3 = −η [2] + ˜z 3 η + c 3 z 3 β 2 C m δe �ϕ [T] γ [·][ θ] [γ] [+][ δ] [e] �


˜ ˜ T ˙˜
+c 3 z 3 c 1 η − c 3 β 2 κ γ 3 z 3 [2] [+][ |][C] [m] δe [|][θ][˜] γ [Γ] [−] γ [1] θ γ . (3.94)


3.4. CONTROL DEL ANGULO DE TRAYECTORIA [´] 71


Introduciendo la siguiente ley de control y de adaptaci´on


δ e := −ϕ [T] γ [·][ ˆ][θ] [γ] [,] (3.95)

˙ˆ ˜
θ γ = −θ [˙˜] γ := −c 3 β 2 z 3 Γ γ ϕ γ, (3.96)


1
y seleccionando c 3 = c 1 [, se puede ver que (][3.94][) queda]




[κ] [γ] [3] z˜ 3 [2] [≤−] 1 − [2]

c 1 � λ



˙
W 3 = −η [2] + 2˜z 3 η − [β] [2] [κ] [γ] [3]



λ



η [2] − β 2 κ γ 3 − 2λ z˜ 3 [2] [,]
� � c 1 �



donde se ha usado la desigualdad de Young, con el par´ametro λ libre. Seleccionando λ = 4 y


κ γ 3 - 8c 1 /β 2, se llega a



W˙ 3 ≤− [1]




[1]

2 [η] [2] [ −] [1]



2 [z][˜] 3 [2] [,]



la cual es una funci´on semidefinida negativa.


Usando de nuevo el teorema de LaSalle, se puede ver que el mayor conjunto invariante dentro

de {(z 1, ˜z 2, ˜z 3 ) ∈ R [3] : η = 0, ˜z 3 = 0} es precisamente el origen z 1 = ˜z 2 = ˜z 3 = 0, ya que


z 1 = ˜z 2 = 0 implica z 2 = 0 (como se ha visto anteriormente), y adem´as, z 1 = 0 y ˜z 3 = 0


implican directamente z 3 = 0. Trasladando esta conclusi´on a las variables de estado originales,

puede decirse que (γ, θ, q, θ [ˆ] γ ) = (γ ref, θ ref, 0, θ [ˆ] ∗γ [) es globalmente asint´oticamente estable (para]

un cierto vector constante θ [ˆ] ∗
γ [), con lo que se satisfacen los objetivos impuestos para desarrollar]


el controlador.


Finalmente, para tener una visi´on m´as clara del conjunto controlador – ley de adaptaci´on, se


va a sintetizar el resultado al que se ha llegado en esta secci´on en el siguiente p´arrafo:

##### Ley de control 5


Considerando el problema de control de ´angulo de trayectoria descrito por las ecuaciones (3.67)–


(3.69), usando adem´as ´unicamente las salidas medibles del sistema dadas por (3.78), y teniendo


en cuenta que la ´unica informaci´on sobre el modelo aerodin´amico del avi´on se reduce a que


C m δe < 0 y (α − α 0 ) · f (α) ≥ 0; entonces, la ley de control adaptativa dada por


δ e = −ϕ γ (y) [T]    - θ [ˆ] γ, (3.97)


˙ˆ
θ γ = − [β] [2] (q + c 1 (γ − γ ref )) Γ γ ϕ γ (y), (3.98)

c 1


con c 1 - 0 y κ γ 3 - 8c 1 /β 2, Γ γ = Γ [T] γ [>][ 0 y]






, (3.99)




ϕ γ (y) =









1


α


q


κ γ 3 (q + c 1 (γ − γ ref ))


72 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


permite establecer que la variedad de equilibrio (γ, θ, q, θ [ˆ] γ ) = (γ ref, θ ref, 0, θ [ˆ] ∗γ [) es globalmente]

∗
asint´oticamente estable, para un cierto vector constante θ [ˆ] γ [.]

##### 3.4.2. Extensi´on del controlador para virajes uniformes


En la secci´on anterior se present´o un controlador adaptativo para el ´angulo de trayectoria


v´alido para vuelos sim´etricos en el plano vertical. Esta restricci´on se va a eliminar en esta


secci´on, dando lugar a un control de trayectoria v´alido tanto para vuelos en el plano vertical,


como para virajes uniformes.


Para establecer el modelo del sistema, se van a seguir manteniendo las hip´otesis que se mos

traron al principio de la secci´on anterior, a las que se a˜nadir´an algunas algunas consideraciones


adicionales. As´ı, el conjunto de hip´otesis que se va a tener en cuenta en esta secci´on puede


resumirse en los siguientes puntos:


- Al igual que en la secci´on anterior, se asume que cos γ ≈ cos γ ref .


- Se considera que la referencia en el ´angulo de trayectoria es constante, esto es ˙γ ref = 0.


- El sistema propulsor del avi´on no puede producir empuje negativo, por lo que se satisface


que F T ≥ 0.


- Se supone que el avi´on mantiene un vuelo sim´etrico en todo momento, esto es, el ´angulo de


resbalamiento es β = 0. Se trata de una hip´otesis ampliamente usada en Mec´anica del Vuelo,


ya que los aviones est´an dise˜nados para volar con esta condici´on. Adem´as, el controlador


lateral-direccional del avi´on est´a dise˜nado para mantener nulo el ´angulo de resbalamiento.


- Teniendo en cuenta que debido a las restricciones f´ısicas del avi´on, α, θ y γ son ´angulos


peque˜nos, se va a sustituir la relaci´on entre el ´angulo de trayectoria y los ´angulos de ataque,


cabeceo y balance (3.6) por la siguiente aproximaci´on


γ = θ − α cos φ. (3.100)


- Se va a suponer que el ´angulo de balance φ, permanece constante pudiendo medirse su valor


mediante el sistema navegaci´on. Esto implica que la velocidad angular de balance es nula


(p = 0)


- Se considera que V a y r son par´ametros medibles.


- Por restricciones operacionales del avi´on se considera que |φ| < [π] 2 [.]


- Al igual que en la secci´on anterior, se considera que la potencia de control longitudinal C m δe

es un par´ametro desconocido, con signo negativo.


Bajo estas hip´otesis, el modelo considerado para dise˜nar el controlador de ´angulo de trayectoria


se resume en las siguientes ecuaciones, las cuales muestran una clara estructura en cascada que


3.4. CONTROL DEL ANGULO DE TRAYECTORIA [´] 73


permite el uso de backstepping para dise˜nar el controlador


˙ 1
γ = (L cos φ + F T sin α cos φ − mg cos γ ref ), (3.101)
mV a

θ − γ
α = (3.102)

cos φ [,]


˙
θ = q cos φ − r sin φ, (3.103)



˙ M(δ e )
q =




[xz]

r [2] . (3.104)
I
y



(δ e ) + [I] [xz]

I I
y y



N´otese que se ha sustituido µ = φ, debido a que se est´a considerando un vuelo sim´etrico.


Adem´as, es de se˜nalar que, al igual que ocurr´ıa en la secci´on anterior, bajo las hip´otesis que


se han presentado, la ecuaci´on (3.101) puede escribirse de la siguiente manera


˙
γ = f (α) = f (θ − γ), (3.105)


donde la funci´on escalar f se define ahora como



.
�



1
f (α) :=
mV a



1

2 [ρV] [ 2] a [SC] [L] [(][α][) cos][ φ][ +][ F] [T] [ sin][ α][ −] [mg][ cos][ γ] [ref]

�



Hay que tener en cuenta que, al igual que en el caso anterior, esta funci´on satisface de nuevo


la propiedad (3.72), aunque en este caso cambiar´a la definici´on de f y α 0 debido a la aparici´on


del ´angulo de balance del avi´on.


Entrando en la formulaci´on del controlador, se va a realizar el mismo cambio de coordenadas


que en la secci´on anterior, esto es












.
 (3.106)





 :=



γ − γ ref

θ − γ ref − α 0

q



z =









z 1

z 2

z 3



Donde se considera que α 0 es desconocido, y que no se dispone de m´as informaci´on de la funci´on


f m´as all´a de la propiedad (3.72). Por tanto, la variable z 2 no resulta medible y no podr´a ser


utilizada en el ley de control final.


Reescribiendo las ecuaciones (3.101)–(3.104) junto con (3.105) en el nuevo conjunto de varia

bles de error (3.73) se obtiene


˙
z 1 = η(z 2 − z 1 ), (3.107)


˙
z 2 = z 3 cos φ − r sin φ, (3.108)


˙
z 3 = β 2 �C m 0 + C m α (z 2 − z 1 + α 0 ) + C m q z 3 + C m δe δ e � + [I] I [xz] r [2], (3.109)

y


a [S][c][¯]
donde se ha definido β 2 := [ρV] 2 [ 2] I y y


η(x) := f (x + α 0 ). (3.110)


74 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


N´otese que la propiedad (3.72) implica que la funci´on escalar η(x) satisface x · η(x) ≥ 0.


Con estas consideraciones, se puede establecer el mismo problema de control que en la secci´on


anterior, esto es, se busca hacer el origen de (3.107)–(3.109) globalmente estable, o lo que es lo

mismo (γ, θ, q) = (γ ref, θ ref, 0), usando como se˜nal de control del tim´on de profundidad δ e, y


estando sujeto a las siguientes condiciones:


C1. γ ref es una referencia dada. Deber´a estar dentro de las limitaciones f´ısicas del avi´on.


C2. α 0 es desconocido, lo que implica que θ ref := α 0 + γ ref tambi´en lo es.


C3. La potencia de control longitudinal C m δe de la ecuaci´on (3.9) es desconocida. Sin embargo,


el dise˜no del avi´on hace que su signo sea siempre negativo.


C4. El vector de salidas medibles del sistema y se define de la siguiente manera.











 ≡



z 1

z 2 − z 1 + α 0

z 3






.
 (3.111)



y :=









γ − γ ref

α


q



A continuaci´on se describen los pasos para estabilizar el sistema en cascada (3.107)–(3.109)


haciendo uso de backstepping.


Paso 1. El primer paso es exactamente el mismo que en la secci´on anterior, ya que la ecuaci´on


(3.107) es esencialmente la misma. As´ı, aunque la definici´on de la funci´on η ha cambiado (debido


a la aparici´on del ´angulo de balance), ´esta sigue satisfaciendo la propiedad x · η(x) ≥ 0.


As´ı, usando la funci´on de Lyapunov


W 1 = [1] 2 [z] 1 [2] [,]


se puede seleccionar la ley de control virtual z 2 = u 1 (z 1 ) = −κ γ 1 z 1, la cual hace que W [˙] 1 | z 2 =u 1 (z 1 )
es negativa definida si se selecciona κ γ 1 - −1.


Paso 2. Introduciendo ahora el error del estado z 2 respecto a la ley de control virtual del paso


anterior, se puede definir la nueva variable de error


˜
z 2 := z 2 − u 1 (z 1 ).


Escribiendo las ecuaciones (3.107)–(3.108) en t´erminos de esta nueva variable, se tiene


˙
z 1 = η(˜z 2 − (1 + κ γ 1 )z 1 ), (3.112)


˙˜
z 2 = z 3 cos φ − r sin φ + κ γ 1 η(˜z 2 − (1 + κ γ 1 )z 1 ). (3.113)


3.4. CONTROL DEL ANGULO DE TRAYECTORIA [´] 75


Se va a usar la funci´on de Lyapunov


z˜ 2 −(1+κ γ1 )z 1
W 2 = c 1 W 1 + η(s)ds,
� 0


cuya derivada temporal viene dada por


˙
W 2 = c 1 z 1 η + η (z 3 cos φ − r sin φ + κ γ 1 η − (1 + κ γ 1 )η)


= −η [2] + (c 1 z 1 + z 3 cos φ − r sin φ)η, (3.114)


donde, por simplicidad en la notaci´on, se ha omitido el argumento de la funci´on η, de manera


que η = η(˜z 2 − (1 + κ γ 1 )z 1 ).


Seleccionando la ley de control virtual z 3 = u 2 (z 1 ) = − cos [c] [1] [z] φ [1] [+][ r][ tan][ φ][, la ecuaci´on (][3.114][) se]

transforma de nuevo en W [˙] 2 = −η [2] .


Usando de nuevo el teorema de LaSalle, se puede concluir que γ → γ ref, θ → θ ref incluso


aunque θ ref sea desconocido; o lo que es lo mismo, se consigue que el ´angulo de ataque tienda

a su valor de equilibrio (α 0 ) aunque se desconozca cu´al es dicho valor de equilibrio.


Paso 3. Introduciendo la nueva variable de error


˜
z 3 := z 3 − u 2 (z 1 ) = z 3 + [c] [1] [z] [1] (3.115)

cos φ [−] [r][ tan][ φ,]


en el sistema resultante de componer el subsistema (3.112)-(3.113) con la ecuaci´on (3.109), se


obtiene el modelo del sistema en este ´ultimo paso de backstepping:


˙
z 1 = η, (3.116)


˙˜ ˜
z 2 = z 3 cos φ − c 1 z 1 + κ γ 1 η, (3.117)


˙˜ ˜
z 3 = β 2 C m δe �ϕ [T] γ [·][ θ] [γ] [ +][ δ] [e] � − β 2 κ γ 3 z 3 + [c] [1] [η] (3.118)

cos φ [,]


donde de nuevo se ha definido el vector de par´ametros aerodin´amicos desconocidos θ γ de la


forma



θ γ := �CC mm δe0



C m α
C m δe



1

C m δe



C m q
C m δe



T
, (3.119)
�



mientras que el vector de par´ametros medibles ϕ γ (y) se define ahora como









1


y 2

y 3


I xz

κ γ 3 (y 3 + c 1 y 1 ) − [r][˙][ tan] β 2 [ φ] + β 2 I y [r] [2]



1


α


z 3
κ γ 3 z˜ 3 + β [Φ] 2






, (3.120)







=




ϕ γ (y) :=








76 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


donde se ha introducido


˙
Φ = −r tan φ + [I] [xz] r [2] . (3.121)

I
y


La funci´on de Lyapunov se va a definir ahora de la siguiente manera




[3]

2 [z][˜] 3 [2] [cos] [2] [ φ][ +][ |][C] [m] 2 [δe] [|]



W 3 = W 2 + [c] [3]




[m] [δe] ˜ T

2 θ γ [Γ] [−] γ [1] [θ][˜] [γ] [,] (3.122)



donde c 3 - 0, Γ γ = Γ [T] γ [>][ 0 es la matriz de ganancias de la ley de adaptaci´on,][ ˆ][θ] [γ] [ es la estimaci´on]

de θ γ y θ [˜] γ := θ γ − θ [ˆ] γ es el vector de error de estimaci´on.


Calculando la derivada de (3.122) a lo largo de las trayectorias del sistema (3.116)–(3.118) se


tiene:



�



˙ ˜
W 3 = −η [2] + ˜z 3 η cos φ + c 3 cos [2] φz 3



˜
�β 2 C m δe �ϕ [T] γ [·][ θ] [γ] [ +][ δ] [e] � − β 2 κ γ 3 z 3 + cosφ [c] [1] [η]



T ˙˜
+|C m δe |θ [˜] γ [Γ] [−] γ [1] θ γ . (3.123)


Se puede constatar que si se introduce el cambio de variable ˜z 3 [′] [= ˜][z] [3] [ cos][ φ][, la derivada de la]


funci´on de Lyapunov (3.123) es cualitativamente similar a (3.94). De este modo, introduciendo


la ley de control y de adaptaci´on


δ e := −ϕ [T] γ [·][ ˆ][θ] [γ] [,] (3.124)

˙ˆ ˜
θ γ = −θ [˙˜] γ := −c 3 β 2 z 3 cos [2] φ Γ γ ϕ γ, (3.125)


y seleccionando c 3 = c [1] 1 [, se puede ver que (][3.123][) queda]


˙ ˜
W 3 = −η [2] + 2˜z 3 cos φ η − [β] [2] [κ] [γ] [3] z 3 [2] [cos] [2] [ φ]

c 1



≤ − 1 − [2]

λ

�



η [2] − β 2 κ γ 3 − 2λ z˜ 3 [2] [cos] [2] [ φ,]
� � c 1 �



donde se ha usado la desigualdad de Young, con el par´ametro λ libre. Seleccionando λ = 4 y


κ γ 3 - 8c 1 /β 2, se llega a



W˙ 3 ≤− [1]



2 [z][˜] 3 [2] [,]




[1]

2 [η] [2] [ −] [1]



la cual es una funci´on semidefinida negativa, de manera que, usando el teorema de LaSalle
Yoshizawa, se puede concluir el acotamiento global de (z 1, ˜z 2, ˜z 3 ), es decir, de (γ, θ, q, θ [ˆ] γ ).


Por otra parte, puesto que el sistema en bucle cerrado es invariante en el tiempo, usando


el principio de invariancia de LaSalle se puede asegurar que todas las trayectorias del sistema

convergen al mayor conjunto invariante contenido en {(z 1, ˜z 2, ˜z 3, θ [ˆ] γ ) ∈ R [4] : W [˙] 3 = 0}. De este


modo, puesto que todas las trayectorias est´an acotadas, se puede concluir que la variedad de


3.5. RESULTADOS DE SIMULACI ON [´] 77


∗ ∗
equilibrio (˜z 3, ˜z 2, z 1, θ [ˆ] γ ) = (0, 0, 0, θ [ˆ] γ [), o lo que es lo mismo (][γ, θ, q,][ ˆ][θ] [γ] [) = (][γ] [ref] [, θ] [ref] [,][ 0][,][ ˆ][θ] γ [) es]

globalmente asint´oticamente estable.


Como se puede comprobar, el resultado de esto es un controlador que es capaz de seguir las


referencias impuestas en el ´angulo de trayectoria (incluso en vuelo en viraje), con un m´ınimo


conocimiento del modelo aerodin´amico del avi´on. Esta ley de control adaptativa se resume en


el siguiente p´arrafo:

##### Ley de control 6


Considerando el problema de control de ´angulo de trayectoria en presencia de virajes uniformes


descrito por las ecuaciones (3.101)–(3.104), usando adem´as ´unicamente las salidas medibles


del sistema dadas por (3.111), y teniendo en cuenta que la ´unica informaci´on sobre el modelo

aerodin´amico del avi´on se reduce a que C m δe < 0 y (α − α 0 ) · f (α) ≥ 0; entonces, la ley de


control adaptativa dada por


δ e = −ϕ γ (y) [T]    - θ [ˆ] γ, (3.126)



˙ˆ
θ = − [β] [2] [ cos] [2] [ φ]
γ

c 1



q + [c] [1] [(][γ][ −] [γ] [ref] [)] − r tan φ Γ γ ϕ γ (y), (3.127)
� cos φ �



(3.128)


con c 1 - 0 y κ γ 3 - 8c 1 /β 2, Γ γ = Γ [T] γ [>][ 0, permite establecer que la variedad de equilibrio]

(γ, θ, q, θ [ˆ] γ ) = (γ ref, θ ref, 0, θ [ˆ] ∗γ [) es globalmente asint´oticamente estable, para un cierto vector]

∗
constante θ [ˆ]
γ [.]

### 3.5. Resultados de simulaci´on


En esta secci´on se van a exponer los resultados de simulaci´on de los controladores formulados


en las secciones anteriores. Como modelo de simulaci´on, se considerar´a el modelo de avi´on no


lineal descrito en la secci´on 2.2, usando los datos aerodin´amicos mostrados en la secci´on 2.3.1.


Respecto al modelo propulsivo, si el controlador de velocidad emplea el r´egimen revoluciones


del motor como se˜nal de control, se usar´a el modelo propulsivo de la secci´on 2.3.2; en caso


contrario, se usar´a directamente la fuerza propulsiva como se˜nal de control.


Adem´as, en todas las simulaciones se considerar´an saturaciones tanto en las se˜nales de control


como en sus derivadas temporales. En este sentido se tienen en cuenta las siguientes limitaciones


en la deflexi´on del tim´on de profundidad, tanto en magnitud como en tasa de cambio


δ e ∈ [−30 [o], 30 [o] ], |δ [˙] e,max | = 60 deg/s. (3.129)


Por otra parte, en el caso en el que el controlador de velocidad emplee la fuerza propulsiva


78 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


como se˜nal de control, se asumir´an las siguientes restricciones


F T ∈ [0 N, 100 N], |F [˙] T,max | = 40 N/s, (3.130)


mientras que si se usan las revoluciones de giro como se˜nal de control, se incluir´an los siguientes


l´ımites


Ω ∈ [500 rpm, 5000 rpm], |Ω [˙] max | = 500 rpm/s. (3.131)


N´otese que se ha incluido un r´egimen de revoluciones m´ınimo distinto de cero, ya que de lo


contrario se tendr´ıan problemas num´ericos al calcular el par´ametro de avance. Adem´as, en la


pr´actica, durante el vuelo no se puede detener completamente la h´elice, ya que aunque no se le


suministre potencia el´ectrica, ´esta entra en r´egimen de molinete.


Entrando en los par´ametros de sintonizaci´on de las leyes de control establecidas anteriormente,


se han seleccionado los siguientes valores:


Leyes de control 1, 2 y 3


κ V 1 = 1,8, Γ V = 0,001 Id 3 . (3.132)


Ley de control 4


κ V = 4, Γ θ V = 0,02 Id 4, Γ C T [′] 0 [= 10] [−][7] [.] (3.133)


Adem´as, para el command filter se han seleccionado los par´ametros ω n = 500 rad/s y ξ = 1.


Leyes de control 5 y 6






.
(3.134)




κ γ 3 = 4; c 1 = 2; Γ γ = 5









1 0 0 0


0 1 0 0


0 0 1 0


0 0 0 0,1



Por otra parte, hay que tener en cuenta que en el dise˜no de los controladores mostrados en


las secciones anteriores se ha supuesto que las consignas en velocidad y ´angulo de trayectoria


son funciones continuas. Sin embargo, como se ver´a m´as adelante, las velocidades de referencia


que proporciona el sistema de guiado son discretas (este sistema se ejecuta con una frecuencia


de muestreo de 1 Hz, de manera que una vez por segundo proporciona un nivel de velocidad


constante que el sistema de control de actitud deber´a alcanzar y mantener). As´ı, la referencia con


la que se va a trabajar en la pr´actica es una funci´on escalonada, y por tanto discontinua.


Tras realizar varias pruebas, se ha comprobado que estos escalones introducen oscilaciones en


las leyes de adaptaci´on cada vez que se produce un cambio brusco en la referencia (las cuales


acaban traduci´endose al final a la propia se˜nal de control). Para evitar esto, se han incluido


3.5. RESULTADOS DE SIMULACI ON [´] 79


sendos filtros de primer orden en las se˜nales referencia (ver figura 3.5), los cuales han sido


dise˜nados con el suficiente ancho de banda para no perjudicar las prestaciones del controlador.


As´ı, la se˜nal de referencia enviada a cada controlador es continua, aunque la consigna real sea


una funci´on escalonada.







Figura 3.5: Esquema de los filtros en las consignas.


Pasando a mostrar los resultados de las simulaciones realizadas con los distintos controladores


dise˜nados en este cap´ıtulo, en primer lugar se va a simular un movimiento en el plano vertical,


usando como se˜nales de control el empuje y el tim´on de profundidad. Para el control de velo

cidad, se emplear´an las leyes 2 y 3 (comparando las diferencias entre ellas), mientras que para


el control de ´angulo de trayectoria se emplear´a la ley 5.


De este modo, en la figura 3.6 se muestra la evoluci´on temporal de la velocidad y del ´angulo


de trayectoria. En la gr´afica correspondiente al controlador de velocidad, pueden verse dos


simulaciones: la l´ınea verde muestra la respuesta del avi´on usando el controlador 2, mientras


que la l´ınea roja describe la respuesta del sistema usando la ley de control 3, que tiene en cuenta


la existencia de saturaciones.


Se puede apreciar como en general ambas leyes cumplen con su cometido, estabilizando el


sistema sin disponer de ninguna informaci´on sobre los valores de los par´ametros del modelo


aerodin´amico. Sin embargo, cuando se emplea el controlador sin saturaciones aparece una cierta


sobreoscilaci´on, la cual es debida a los errores en la estimaci´on de par´ametros, que se acumulan


durante los periodos de saturaci´on del empuje. Se puede ver como este comportamiento mejora


sustancialmente introduciendo las modificaciones en la ley de adaptaci´on que incluye la ley de


control 3, reduciendo considerablemente sobreoscilaciones en la velocidad.


En este sentido, en la figura 3.7 pueden verse las se˜nales de control aplicadas, donde las se˜nales


de control reales implementadas en el avi´on (teniendo en cuenta las restricciones anteriormente


mencionadas) se representan con l´ınea roja, mientras que las se˜nales de control calculadas por


las leyes (sin tener en cuenta estas restricciones) aparecen representadas mediante una l´ınea


azul. Particularmente, se puede ver que en el caso del control de velocidad, cuando tienen


lugar cambios grandes en la referencia, se producen saturaciones en el empuje durante periodos


80 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


Referencia Controlador de velocidad 2 Controlador de velocidad 3


35


30


25


20


15
0 10 20 30 40 50 60 70 80 90 100

t [s]


15


10


5


0


−5
0 10 20 30 40 50 60 70 80 90 100

t [s]


Figura 3.6: Evoluci´on temporal de la velocidad aerodin´amica y del ´angulo de trayectorian (ley
5). En el caso de la velocidad, se muestra la respuesta del sistema con y sin saturaciones en ley
de adaptaci´on (leyes 2 y 3, respectivamente).


Control calculado Control aplicado



200


150


100





50


0


−50

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Controla|dor de vel|ocidad 2|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||||||
|||||||||||
|||||||||||

0 10 20 30 40 50 60 70 80 90 100


200


100


0


−100

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||||||
||||||||Controla|dor de vel|ocidad 3|

0 10 20 30 40 50 60 70 80 90 100


0


−5


−10


−15

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||Controlad|or de ang|ulo de tray|ectoria 5|

0 10 20 30 40 50 60 70 80 90 100

t [s]


Figura 3.7: Evoluci´on temporal de las se˜nales de control de las leyes 2, 3 y 5.


3.5. RESULTADOS DE SIMULACI ON [´] 81


Ley de control 2 Ley de control 3


0.3


0.2


0.1


0


−0.1

|C<br>D0|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||||||
|||||||||||

0 10 20 30 40 50 60 70 80 90 100


0.12


0.1


0.08


0.06


0.04

|k<br>1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||||||
|||||||||||

0 10 20 30 40 50 60 70 80 90 100


0.12


0.1


0.08


0.06


0.04

|k<br>2|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||||||
|||||||||||
|||||||||||

0 10 20 30 40 50 60 70 80 90 100

t [s]


Figura 3.8: Evoluci´on temporal de los par´ametros estimados por los controladores de velocidad 2
y 3.



2


1.5


1


0.5


0


−0.5





−3


−3.1


−3.2


−3.3





−1

|Cm /<br>0|Cm<br>δ|Col3|Col4|Col5|
|---|---|---|---|---|
||~~e~~||||
||||||
||||||
||||||
||||||

0 20 40 60 80 100

t [s]


−8.7



−3.4

|Col1|Col2|Col3|Cm<br>α|/ Cm<br>δ<br>e|
|---|---|---|---|---|
||||||
||||||
||||||

0 20 40 60 80 100

t [s]


−7.35



−7.36


−7.37


−7.38


−7.39



−8.8


−8.9


−9


−9.1







−9.2

|Cm /<br>q|Cm<br>δ<br>e|Col3|Col4|Col5|
|---|---|---|---|---|
||||||
||||||
||||||
||||||

0 20 40 60 80 100

t [s]



−7.4

|Col1|Col2|Col3|1 /|Cm<br>δ<br>e|
|---|---|---|---|---|
||||||
||||||
||||||
||||||

0 20 40 60 80 100

t [s]



Figura 3.9: Evoluci´on temporal de los par´ametros estimados por el controlador de ´angulo de
trayectoria 5.


82 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


de tiempo significativos. Esto da lugar al efecto windup visible en el sistema cuando no se


consideran las saturaciones en la ley de adaptaci´on (ley 2).


En las figuras 3.8 y 3.9 se puede ver la evoluci´on temporal de los par´ametros estimados por


las leyes de adaptaci´on de los controladores de velocidad y de ´angulo de trayectoria, respectiva

mente. Puede apreciarse como estos par´ametros tienden a valores estables cuando se alcanzan


los distintos equilibrios, aunque estos no tienen por qu´e coincidir con los valores reales del avi´on.


Adem´as, observando la figura 3.8, se puede ver el efecto perverso que provocan las saturacio

nes en la ley 2, produci´endose sobreestimaciones notables de los par´ametros desconocidos, en


comparaci´on con las estimaciones proporcionadas por la ley 3.


A continuaci´on se va mostrar la respuesta del sistema usando el controlador de velocidad 4,


el cual usa las revoluciones del motor como se˜nal de control, en lugar de trabajar directamente


con el empuje. Se emplear´a adem´as la ley de control 5 para el ´angulo de trayectoria, realizando


las simulaciones en el plano vertical.


30


28


26


24


22


20


18


16
0 10 20 30 40 50 60 70 80 90 100


14


12


10


8


6


4


2


0


−2
0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]


Figura 3.10: Evoluci´on temporal de la velocidad aerodin´amica y del ´angulo de trayectoria,
usando la ley de control 4 para la velocidad y la ley 3 para el ´angulo de trayectoria. La l´ınea
azul es la referencia, la roja la variable de estado y la l´ınea verde muestra la salida del filtro de
la se˜nal de referencia.


En la figura 3.10 puede observarse la evoluci´on temporal de la velocidad aerodin´amica del


avi´on haciendo uso de este controlador, la cual se muestra junto a la evoluci´on temporal del


´angulo de trayectoria. Puede verse como el seguimiento en velocidad es excelente, alcanzando


la referencia en el m´ınimo tiempo que le permiten las limitaciones f´ısicas del avi´on, sin incurrir


en excesivas sobreoscilaciones. Al mismo tiempo, se aprecia que en este caso tampoco se tiene


ninguna interferencia importante entre ambos controladores (velocidad y ´angulo de trayectoria),


de manera que los dos son capaces de alcanzar las consignas demandadas, manteni´endolas a


pesar de las perturbaciones existentes. Hay que tener en cuenta que la velocidad y el ´angulo de


3.5. RESULTADOS DE SIMULACI ON [´] 83


trayectoria est´an acoplados, de manera que un cambio en alguna de las dos variables de estado


provoca cambios en la otra.


Por otra parte, en la figura 3.11 (donde se muestran las revoluciones del motor, y la variable


de error χ) se puede apreciar el efecto del command filter. Se aprecia como las revoluciones


calculadas por la ley de control sobrepasan en algunas ocasiones los l´ımites f´ısicos del motor,


sin embargo, la se˜nal de control proporcionada por el command filter siempre permanece dentro


de dichas limitaciones. Se puede apreciar tambi´en como crece la variable de error χ cuando se


producen estas diferencias entre las se˜nales de control a la entrada y a la salida del filtro. Esta


variable de error permite incluir el efecto de las discrepancias entre la se˜nal de control calculada


y la aplicada en las leyes de adaptaci´on del controlador, lo cual le permite una mejor estimaci´on


de los par´ametros. En este sentido, en la figura 3.12 se muestran dichos par´ametros estimados


por este controlador, apreci´andose como estos tienden a valores de equilibrio constantes.


12000





10000





8000


6000


4000


2000


0

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Ω2|Col10|Col11|Col12|Col13|
|---|---|---|---|---|---|---|---|---|---|---|---|---|
|||||||Ω~~v~~<br>~~2~~||~~Ω~~2|~~Ω~~2|~~Ω~~2|~~Ω~~2|~~Ω~~2|
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||



0 10 20 30 40 50 60 70 80 90 100


10


5


0


−5


−10
0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]


Figura 3.11: Evoluci´on temporal de las revoluciones del motor al cuadrado calculadas por la
ley de control Ωy calculadas por el command filter Ω v (las cuales son enviadas directamente
al ESC). Se muestra adem´as la evoluci´on temporal de la variable de error χ introducida por el
filtro.


Para comprobar las prestaciones de los sistemas de control longitudinales, con el controlador


lateral-direccional mostrado en el ap´endice B, en la figura 3.13 se muestra una simulaci´on en


la que se tiene el controlador de velocidad 4, el controlador de ´angulo de trayectoria 6 y el


controlador lateral direccional del ap´endice B. Puede apreciarse como, a pesar de haber sido


84 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]



0.6


0.4


0.2


0





0.08


0.06


0.04


0.02





−0.2

|Col1|Col2|Col3|θ<br>V 1|Col5|
|---|---|---|---|---|
||||||
||||||
||||||

0 50 100

t [s]


1.5


1


0.5


0

|x 10 −3|Col2|Col3|
|---|---|---|
|||θV 3|
||||
||||
||||

0 50 100

t [s]


1.6


1.4


1.2


1


0.8



0

|θ<br>V 2|Col2|
|---|---|
|||
|||
|||

0 50 100

t [s]


0.6


0.4


0.2


0


−0.2

|θ<br>V 4|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
||||||
||||||
||||||

0 50 100

t [s]



0.6

|x 10 −3|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||||||
|||||||||||
|||||||||||
|||||||||||
||||||||||~~C~~T0|

0 10 20 30 40 50 60 70 80 90 100

t [s]


Figura 3.12: Evoluci´on temporal de los par´ametros estimados por la ley de control 4.


dise˜nados separadamente, los tres controladores operan satisfactoriamente de forma conjunta,


consiguiendo un buen seguimiento de las consignas sin interferencias rese˜nables. Asimismo, el


controlador lateral-direccional mantiene el ´angulo de resbalamiento pr´acticamente nulo en todo


momento.


Para cerrar esta secci´on de simulaciones, se va a mostrar el comportamiento sistema de control


de actitud en condiciones mucho m´as exigentes, que por otra parte van a ser las condiciones


reales de operaci´on. Concretamente, se va a mostrar la respuesta del sistema de control de acti

tud usando como referencias las consignas generadas por el sistema de guiado que se describir´a


en el cap´ıtulo siguiente. Se trata de unas condiciones de operaci´on m´as exigentes, ya que cada


segundo (esta es la frecuencia de trabajo del guiado) se producen cambios simult´aneos en las


referencias de velocidad, ´angulo de trayectoria y ´angulo de balance.


El resultado de esta simulaci´on puede verse en la figura 3.15. Se aprecia como a pesar del


continuo cambio en las consignas de estas tres variables de estado, se tiene un buen seguimiento


de las mismas. Esto facilitar´a que el sistema de guiado sea capaz de ejecutar con precisi´on la


3.5. RESULTADOS DE SIMULACI ON [´] 85


30


25


20


15
0 10 20 30 40 50 60 70 80 90 100


20


10


0


−10
0 10 20 30 40 50 60 70 80 90 100


50


0


−50
0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]

10


0


−10
0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]


Figura 3.13: Evoluci´on de la velocidad aerodin´amica, el ´angulo de trayectoria, el ´angulo de
balance y el ´angulo de resbalamiento. La l´ınea azul es la consigna, ya l´ınea roja la variable de
estado, y en el caso de la velocidad y el ´angulo de trayectoria, la l´ınea verde representa la salida
del filtro de la se˜nal de referencia.



2


0


−2

|Col1|Cm / Cm<br>0 δ<br>e|
|---|---|
|||

0 50 100

t [s]



1.5


1



0.5

|Col1|Cm / Cm<br>α δ<br>e|
|---|---|
|||

0 50 100

t [s]





6


5.5


5





−4.5


−4.6





4.5

|Col1|Cmq / Cmδ|
|---|---|
||qδ<br>e|
|||

0 50 100

t [s]



−4.7

|Col1|1 / Cmδ|
|---|---|
||δ<br>e|
|||

0 50 100

t [s]



Figura 3.14: Evoluci´on de los par´ametros estimados por la ley de control 6.


86 CAP [´] ITULO 3. DISE NO DE SISTEMAS DE CONTROL DE ACTITUD [˜]


trayectoria de referencia del avi´on.


Con todas estas simulaciones, pueden comprobarse las ventajas de los sistemas de control


longitudinal que se han desarrollado en esta tesis. As´ı, en todos los casos considerados se ha


mostrado un excelente seguimiento de las consignas, junto con un adecuado rechazo de las


perturbaciones introducidas por los acoplamientos entre los tres controladores (que se han


dise˜nado separadamente). Adem´as, lo m´as importante es que estas caracter´ısticas se consiguen


sin necesidad de estimar ning´un par´ametro aerodin´amico del avi´on, y que las leyes obtenidas son


v´alidas para cualquier punto de operaci´on, a la vez que respetan las limitaciones f´ısicas de las


se˜nales de control. N´otese que esto facilita la extensi´on de estas leyes de control a cualquier avi´on


similar, sin necesidad de identificar modelos ni redise˜nar las leyes de control, ya que ´unicamente


ser´ıa necesario un ligero ajuste de ganancias para conseguir las prestaciones deseadas.


3.5. RESULTADOS DE SIMULACI ON [´] 87


Estado Referencia


30


25


20


15


10
0 50 100 150 200 250 300 350 400


10


5


0


−5


−10
0 50 100 150 200 250 300 350 400


40


20


0


−20


−40
0 50 100 150 200 250 300 350 400

Tiempo [s]


Figura 3.15: Evoluci´on de la velocidad aerodin´amica, el ´angulo de trayectoria y el ´angulo de
balance, ante consignas calculadas por el sistema de guiado.


P´agina en blanco



88


# Cap´ıtulo 4 Dise˜no de Sistemas de Guiado

Los algoritmos de guiado se han desarrollado, hist´oricamente, para sistemas de armamento y


en particular, misiles. No fue hasta los a˜nos 60 cuando se desarrollaron algoritmos de guiado


para aplicaciones no militares, en concreto para sat´elites y veh´ıculos espaciales no tripulados,


motivados por la carrera espacial. En los ´ultimos a˜nos y debido al crecimiento exponencial de la


investigaci´on y desarrollo en el campo de los veh´ıculos aut´onomos (de todo tipo y en particular


de UAVs), se ha renovado el inter´es en la creaci´on y perfeccionamiento de leyes de guiado aptas


para un amplio espectro de misiones.


Si bien para algunos autores el concepto de guiado se aplica al problema de generaci´on y


control de trayectorias en su totalidad, en este trabajo se entiende como sistema de guiado


aquel sistema cuya misi´on es generar un vector velocidad (que ser´a transmitido al sistema de


control de actitud) que asegure que el UAV sigue lo m´as fielmente posible una trayectoria de


referencia previamente obtenida.


El diagrama de bloques con las entradas y salidas del sistema de guiado que se va a desarrollar


en este cap´ıtulo se puede ver en la figura 4.1. Como se puede apreciar, se va a hacer uso de


una referencia generada externamente, la cual proporciona la evoluci´on temporal de la posici´on


deseada de la aeronave ⃗x(t). El problema de generaci´on de trayectorias de referencia queda


fuera del alcance de esta tesis, por lo que dicha trayectoria se considera como un dato de


entrada. As´ı, como se mencion´o en la secci´on 1.2, se ha usado un generador de trayectorias

desarrollado en el Area de Ingenier´ıa Aeroespacial de la Universidad de Sevilla (ver [ [´] Vale 11]),


el cual permite al usuario introducir una secuencia de waypoints deseados, de manera que se


genera una trayectoria basada en tramos rectos (con virajes instant´aneos) capaz de optimizar los


segmentos de vuelo entre dichos waypoints. El objetivo del sistema de guiado ser´a el seguimiento


de esta referencia ⃗x(t) de la forma m´as fiel posible (incluyendo tiempos de paso por cada punto),


incluso en presencia de viento (que se tratar´a como una perturbaci´on del sistema).


El sistema de guiado usa esa referencia, junto con las medidas de la posici´on, velocidad y

actitud del avi´on (denotadas por los vectores ⃗x [ˆ], V [⃗][ˆ] y φ [⃗][ˆ] respectivamente) que proporciona el


89


90 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


sistema de navegaci´on, para calcular los valores deseados de la velocidad aerodin´amica V ref,


´angulo de trayectoria γ ref y ´angulo de balance φ ref . Ser´a el sistema de control de actitud de

bajo nivel (desarrollado en el cap´ıtulo 3) el encargado de seguir estos comandos para ejecutar


adecuadamente la trayectoria.











Figura 4.1: Entradas y salidas del sistema de guiado.


Entrando en la estructura de este cap´ıtulo, en la secci´on 4.1 se va a revisar el estado del


arte sobre las leyes de guiado existentes en la literatura, poniendo especial ´enfasis en dos de


las t´ecnicas seleccionadas en este trabajo: el guiado proporcional y el guiado predictivo. A


continuaci´on, ser´a en las secciones 4.2 y 4.3 respectivamente, donde se detallar´a la formulaci´on


de estos dos m´etodos de guiado. Posteriormente, en la secci´on 4.4 se mostrar´an en simulaci´on


los resultados de aplicar los dos m´etodos de guiado a varios escenarios de ejemplo, estableciendo


comparaciones entre ambas formulaciones, e incluyendo perturbaciones debidas al viento y a


errores de navegaci´on. Finalmente, en la secci´on 4.5 se va a mostrar una aplicaci´on de las


t´ecnicas de guiado predictivo al problema de rendezvous entre veh´ıculos espaciales. As´ı, aunque


este problema se salga del ´ambito de los sistemas de control de vuelo de aviones, los algoritmos


desarrollados para el guiado de veh´ıculos espaciales sirvieron de germen para el dise˜no de la


ley de guiado predictiva de la secci´on 4.3. De esta forma, esta secci´on servir´a para entender el


origen de algunos de los m´etodos posteriormente aplicados a aviones. N´otese que se ha ubicado


al final del cap´ıtulo para no interrumpir la l´ınea natural de desarrollo del sistema de guiado del


avi´on, aunque el desarrollo de estos algoritmos fuera previo cronol´ogicamente.

### 4.1. Revisi´on del estado del arte

##### 4.1.1. Leyes de guiado cl´asicas


Al iniciar una revisi´on de la literatura sobre algoritmos de guiado presentes en veh´ıculos


a´ereos no tripulados, lo primero que se puede constatar es que este tipo de leyes nacieron en el


´ambito del control de misiles. Por tanto, es en este campo donde puede encontrarse una extensa


bibliograf´ıa, que sirva de base para desarrollar a partir de ellas leyes de guiado espec´ıficas de


4.1. REVISI ON DEL ESTADO DEL ARTE [´] 91


aviones no tripulados.


Adem´as, hay que tener en cuenta que el objeto de la ley de guiado de un misil es, en general, la


persecuci´on de un blanco, que sigue una trayectoria ⃗x(t) t´ıpicamente desconocida. Esto implica


que estas leyes de guiado podr´ıan aplicarse en el contexto de los aviones no tripulados, conside

rando como blanco un objeto puntual que siguiera la trayectoria de referencia. Por otro lado,


tambi´en implica que estas leyes no podr´an tener en cuenta la trayectoria de referencia m´as all´a


de dicho blanco virtual, por lo que el comportamiento ser´a m´as reactivo que anticipativo.


En los primeros trabajos relacionados con el guiado de misiles destacan claramente dos tipos


de leyes de guiado (com´unmente llamadas leyes cl´asicas de guiado): leyes de persecuci´on pura y


leyes de guiado proporcional (tambi´en conocidas como leyes de navegaci´on proporcional (PN)).


Ambas leyes parten de la medida del vector de posici´on relativo entre el misil y el blanco m´ovil,


de manera que a partir de ´el se calculan las aceleraciones verticales y horizontales que debe


ejecutar el misil para llevar a cabo la interceptaci´on. Se puede encontrar una buena base te´orica


de estas leyes en [Blak 91].


Concretamente, las leyes de persecuci´on pura se basan en generar un vector velocidad que


apunta directamente al blanco. Se trata de una estrategia aparentemente l´ogica, sin embar

go, como se puede ver en [Shne 98a], el gran inconveniente que tiene es que genera excesivas


aceleraciones, lo cual hace que no sea muy adecuada para aviones no tripulados.


Por otra parte, el guiado proporcional naci´o como una evoluci´on de las leyes de persecuci´on


pura (ver [Adle 56]). Estas leyes se basan en modificar la direcci´on del vector velocidad de


acuerdo a la rotaci´on de la l´ınea que une al perseguidor con el blanco. Para ello, es necesario

definir el concepto de linea de visi´on (LOS), la cual se define como vector unitario [⃗] λ(t) que une


el perseguidor con el blanco. Como se puede ver en la figura 4.2, si la posici´on del perseguidor es
⃗R p (t) y la del blanco es ⃗R b (t), entonces se define la posici´on relativa como ⃗r(t) = ⃗R b (t) − ⃗R p (t)

y se tiene [⃗] λ = [⃗r] r [, donde][ r][ =][ |][⃗r][|][.]


Figura 4.2: Esquema de la ley cl´asica de guiado proporcional.


La idea fundamental del guiado proporcional consiste en que para seguir un blanco, se debe


92 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


generar una aceleraci´on proporcional a la velocidad de cambio de la linea de visi´on, es decir


⃗a = Nv cl [⃗] λ, [˙] (4.1)


˙
donde v cl = −r es la velocidad de acercamiento al blanco y N es una constante de propor

cionalidad que se puede elegir para ajustar las propiedades de la ley de guiado a una misi´on


concreta.


El principal inconveniente que presenta el guiado proporcional es que genera una aceleraci´on en

lugar de una velocidad [1] . Adem´as, no emplea el conocimiento de la posici´on futura del blanco,


y no permite incluir restricciones de ning´un tipo o acomodar perturbaciones. No obstante,


las aceleraciones generadas no son elevadas (en comparaci´on con otras leyes de guiado, como


por ejemplo la persecuci´on pura), adem´as de ser una ley de guiado muy robusta y sencilla


de implementar, con un funcionamiento sobradamente probado en la pr´actica. Adem´as, existen


variantes que permiten tener en cuenta, por ejemplo, la aceleraci´on del blanco (PN aumentada),


o que permiten disminuir la sensibilidad a perturbaciones (PN con sesgo). Una discusi´on de estas


variantes se puede encontrar en [Shne 98b].


Entrando en el campo de las aeronaves no tripuladas, hay que decir que estas leyes han sido


satisfactoriamente aplicadas al guiado de UAVs. Por ejemplo, en [Yama 07] se aplican leyes de


guiado proporcionales para el seguimiento de trayectorias de referencia, mediante la generaci´on


de waypoints intermedios virtuales que se emplean como blancos para el guiado proporcional.


En [Alex 05] se emplean leyes de persecuci´on pura combinadas con control adaptativo para


el guiado de UAVs. Por otra parte, en [Park 07] se desarrolla una ley proporcional para un


UAV que permite seguir un punto virtual que recorre la trayectoria de referencia, realizando un


an´alisis riguroso de la estabilidad del sistema.


En este sentido, en esta tesis se va a exponer una versi´on de la navegaci´on proporcional


adaptada al problema de guiado del avi´on con el que se est´a trabajando. Como se puede ver en


la secci´on 1.2, donde se muestra la arquitectura general del sistema, el sistema de guiado debe


proporcionar al controlador de actitud referencias en velocidad, ´angulo de trayectoria y ´angulo


de balance. As´ı, se va a proponer una ley de guiado que obtenga estas consignas a partir de las


aceleraciones calculadas mediante la navegaci´on proporcional, a la vez que se tengan en cuenta


algunas limitaciones f´ısicas del avi´on como son las limitaciones estructurales en los virajes o la


entrada en p´erdida.

##### 4.1.2. Leyes de guiado modernas


Adem´as de estas leyes cl´asicas, en la actualidad se han formulado leyes de guiado (para


misiles, pero aplicables a UAVs) m´as complicadas, basadas en principios de control moderno.


1 T´engase en cuenta que esta aceleraci´on tiene que ser traducida a consignas en velocidad que debe seguir el
sistema de control de actitud.


4.1. REVISI ON DEL ESTADO DEL ARTE [´] 93


Por ejemplo, en [Shne 98b] se exponen leyes basadas en algoritmos de control ´optimo, como


LQR o LQG. Estos algoritmos permiten obtener leyes de guiado ´optimas respecto a funciones de


coste que se pueden definir de acuerdo a la misi´on. Otros trabajos como por ejemplo [Savk 03]


emplean algoritmos H ∞, que permiten dise˜nar leyes de guiado de precisi´on, no s´olo ´optimas,


sino tambi´en robustas frente a incertidumbres.


Tambi´en pueden encontrase trabajos donde se aplican t´ecnicas de sliding modes. Por ejemplo,


en [McGe 06] se muestra un sistema que permite generar caminos para cumplir con una misi´on


definida por el usuario mediante waypoints, al mismo tiempo que un sistema de guiado basado


spatial sliding surfaces es capaz de mantener el avi´on en la referencia deseada. Otro ejemplo


puede encontrase en [Jack 08], donde se hace uso de esta t´ecnica para desarrollar un sistema de


guiado para un peque˜no avi´on no tripulado, realizando ensayos en vuelo y obteniendo resultados


satisfactorios incluso en presencia de viento.


Pueden encontrase otras aproximaciones basadas en t´ecnicas de control no lineal en ejemplos


como [Ren 04]. En este trabajo, se propone un m´etodo para el guiado de aviones no tripulados


basado en una funci´on de control de Lyapunov (m´as conocida como CLF, por sus siglas en


ingl´es), que permite seguir una trayectoria de referencia, teniendo en cuenta incluso limitaciones


en las velocidades y en los cambios de rumbo demandados.


Uno de los m´etodos modernos de control que puede ser aplicable a los aviones no tripulados es


el control predictivo [Cama 04]. El control predictivo basado en modelo (conocido como MPC,


por sus siglas en ingl´es) se origin´o a finales de la d´ecada de los setenta, aplicado fundamental

mente al control de procesos industriales, habiendo experimentado un considerable desarrollo


desde entonces. En sus inicios, su aplicaci´on se reduc´ıa a sistemas con din´amicas lentas, ya que


los procesos de optimizaci´on involucrados en esta estrategia de control imped´ıan frecuencias de


control demasiado elevadas. Puede verse el desarrollo de esta t´ecnica a lo largo de las d´ecadas


de los 80 y 90 en un amplio abanico de aplicaciones que van desde el control de torres de desti

laci´on [Rick 90] hasta el control de plantas solares [Cama 94], consider´andose hoy una t´ecnica


de control totalmente madura.


Hay que tener en cuenta que el t´ermino MPC no se refiere a una estrategia espec´ıfica de control,


sino que engloba un amplio rango de m´etodos de control basados en un modelo del sistema a


controlar, que les permite obtener predicciones de las variables de estado futuras en funci´on del


estado actual y de las acciones de control que se ejecuten a lo largo de un determinado tiempo


(denominado horizonte de control). Para cada tiempo de muestreo, el c´alculo de las se˜nales de


control se realiza a trav´es de un proceso de optimizaci´on de alg´un tipo de funci´on objetivo, que


tiene en cuenta el modelo del sistema para optimizar la evoluci´on del estado a lo largo de un


horizonte temporal deslizante.


El MPC tiene la enorme ventaja de no ser un mero controlador reactivo basado en errores


medidos, sino que, a diferencia de la navegaci´on proporcional, es capaz de anticiparse al fu

turo, optimizando el control del sistema para minimizar en la medida de lo posible el coste


94 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


de operaci´on. Adem´as, permite incluir restricciones tanto en las variables de estado como en


las se˜nales de control (son incorporadas directamente al proceso de optimizaci´on). Por otra


parte, se pueden emplear algunos m´etodos de control robusto [Rich 04] que permiten mejorar


considerablemente las prestaciones del sistema en presencia de perturbaciones.


Sin embargo, el principal inconveniente que tiene el control predictivo reside en que el proceso


de optimizaci´on puede ser computacionalmente costoso, lo cual impide alcanzar frecuencias


de control elevadas. As´ı, mientras puede ser directamente aplicado a sistemas lineales, o a


sistemas inherentemente lentos (con suficiente tiempo de c´alculo entre tiempos de control),


resulta m´as dif´ıcil de implementar en sistemas no lineales, en los que los procesos de optimizaci´on


se complican considerablemente [Hens 98]. Adem´as de esto, requiere de un modelo del sistema


bastante preciso, lo cual no siempre est´a disponible.


Entrando en la aplicaci´on del control predictivo en el ´ambito aeroespacial, puede encontrarse


un gran n´umero de trabajos dedicados al control de sat´elites y dem´as veh´ıculos espaciales,


ya que el movimiento orbital tiene una din´amica lenta y se tienen modelos muy precisos que


facilitan la predicci´on de las variables de estado futuras. Pueden encontrarse trabajos como


[Rich 02], donde se dise˜nan trayectorias ´optimas para realizar maniobras libres de colisi´on entre

sat´elites; [Wang 03], donde se aborda el problema del rendezvous y el docking [2] en formaciones


de sat´elites; o [Breg 08], donde se desarrolla un controlador de rendezvous con tolerancia a


fallos en los impulsores.


Precisamente es en el campo del rendezvous de veh´ıculos espaciales donde se han desarrollado


algunos de los m´etodos de guiado predictivo empleados posteriormente en UAVs en esta tesis.


As´ı, en [Gavi 12], se introduce un esquema de control predictivo, que hace uso de un estimador


de perturbaciones para ejecutar la maniobra de rendezvous de forma robusta. Por otra parte,


en [Vazq 11] se extiende el problema anterior para hacerlo aplicable a sat´elites equipados con


motores PWM, en los que el modelo linealizado cl´asico HCW introducido en [Hill 78, Cloh 60]


no es v´alido, dando lugar a ecuaciones del movimiento no lineales en el control. El problema


de optimizaci´on no lineal resultante se resuelve mediante linealizaciones sucesivas, partiendo de


una soluci´on inicial factible calculada con los m´etodos mostrados en [Gavi 12].


En el campo del control de aviones, la aplicaci´on del control predictivo resulta bastante in

novadora, existiendo todav´ıa pocos ejemplos en los que se aplique esta t´ecnica al desarrollo de


sistemas de control y guiado de aviones. El problema fundamental radica en que la no linealidad


del modelo complica los procesos de optimizaci´on y hacen m´as dif´ıcil su implementaci´on. No


obstante pueden encontrarse algunos trabajos como [Kim 02] donde se plantea un proceso de


optimizaci´on no lineal basado en el m´etodo del gradiente para el control de trayectorias de


helic´opteros no tripulados.


2 En astron´autica, se define el rendezvous como la maniobra de aproximaci´on final entre dos veh´ıculos espaciales, hasta alcanzar posiciones adyacentes, con velocidad relativa pr´acticamente nula. Una vez concluido el
rendezvous, el docking define la maniobra de contacto controlado que acaba con el acoplamiento f´ısico entre los
veh´ıculos.


4.1. REVISI ON DEL ESTADO DEL ARTE [´] 95


En otros trabajos como [Bela 07], se propone una ley de guiado para UAVs basada en control


predictivo que permite alcanzar blancos con ciertas condiciones finales especificadas. El modelo


de avi´on usado en este caso es mucho m´as simple, facilitando la resoluci´on del proceso de


optimizaci´on.


Tambi´en pueden encontrarse algunas aplicaciones de MPC para control de actitud de aero

naves. Por ejemplo, en [Sleg 06] se hace uso de t´ecnicas de control predictivo no lineal para


dise˜nar el sistema de control de actitud de un avi´on no tripulado, considerando el modelo com

pleto de seis grados de libertad (no lineal). El problema de optimizaci´on no lineal se simplifica


proponiendo una expansi´on en serie de Taylor que permite obtener una predicci´on de los es

tados futuros en funci´on de las se˜nales de control empleadas. Otro ejemplo puede encontrarse


en [Joel 11], donde se aborda el control de actitud de helic´opteros no tripulados, de forma que


la no linealidad del modelo se resuelve generando una bater´ıa de sistemas linealizados para


varios puntos de operaci´on, aplicando t´ecnicas de MPC lineal en cada uno de esos puntos. Una


estrategia similar se emplea en [Kevi 06], aplicada en este caso el control longitudinal de un


avi´on de caza.


Teniendo en cuenta el estado del arte, se va a exponer la estrategia de guiado desarrollada


en esta tesis. La idea est´a en dise˜nar un sistema de guiado con dos niveles. El nivel inferior


se va a basar en una evoluci´on de las leyes de guiado proporcional, adaptadas a aviones no


tripulados. La funci´on de este sistema de bajo nivel ser´a generar consignas de guiado mediante


una ley simple y robusta, que garantice la existencia de al menos una soluci´on del problema


de guiado en cada instante (aunque ´esta no sea ´optima). Este algoritmo (presentado en la


secci´on 4.2) permite incluir de forma expl´ıcita limitaciones como la entrada en p´erdida o la


presencia de l´ımites estructurales durante los virajes. Esta aproximaci´on ha sido desarrollada


por el autor de esta disertaci´on en el seno de un proyecto de colaboraci´on empresarial, como es


SINTONIA [3] .


Esta soluci´on ser´a empleada para inicializar el algoritmo de guiado predictivo de alto nivel


(descrito en la secci´on 4.3), el cual se ha generado a partir de las investigaciones desarrolladas en


el campo del rendezvous de veh´ıculos espaciales anteriormente mencionadas. Se usar´a un modelo


de avi´on de tres grados de libertad, sobre el que se desarrollar´a el guiado predictivo. El modelo


de la aeronave es no lineal, de manera que no resulta posible obtener de forma expl´ıcita los


vectores de estados futuros en funci´on de las se˜nales de control. Para solventar esto, se emplean


los m´etodos publicados en [Vazq 11], de manera que se linealizar´a el modelo del avi´on en torno


a una secuencia de se˜nales de control de referencia, calculadas mediante el guiado proporcional


de bajo nivel. Se consigue as´ı establecer un proceso iterativo que permite optimizar la soluci´on


de guiado conseguida por la ley proporcional, manteniendo en todo momento una soluci´on


factible del problema para ser implementada en caso de no completar el proceso de optimizaci´on


3 Proyecto CENIT subvencionado por el Centro para el Desarrollo Tecnol´ogico Industrial (CDTI), en el que
un consorcio de empresas y organismos de investigaci´on abordaron el dise˜no de sistemas de control y guiado
para aviones o tripulados orientados al m´ınimo impacto ambiental.


96 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


en el tiempo asignado. Adem´as, se incorporar´a el estimador de perturbaciones mostrado en


[Gavi 12], consiguiendo un excelente seguimiento de la referencia incluso en presencia de vientos


considerables.


Con todo esto, en la secci´on 4.4 se mostrar´an los resultados de simulaci´on de ambas leyes de


guiado para distintos escenarios.


Finalmente, se cierra el cap´ıtulo con la secci´on 4.5, donde se van a mostrar los resultados


conseguidos aplicando estas t´ecnicas de control predictivo en otro ´ambito distinto del guiado de


aviones, como es el caso del rendezvous de veh´ıculos espaciales. Se trata por tanto de mostrar


el germen de la estrategia de guiado predictivo que constituye uno de los pilares b´asicos del


sistema de control de vuelo de esta tesis. Por otra parte, desde un punto de vista cronol´ogico,


hay que decir que la ubicaci´on natural de esta secci´on ser´ıa el inicio de este cap´ıtulo, ya que los


resultados que en ella se describen fueron obtenidos antes del dise˜no del sistema de guiado que


se muestra en las secciones 4.2 y 4.3. Adem´as, en ella se detallan algunos conceptos clave como


es el estimador de perturbaciones y la linealizaci´on expl´ıcita del sistema en torno a la secuencia


de control, que posteriormente fueron usados para el desarrollo del guiado predictivo de aviones.


Sin embargo, se ha optado por ubicar esta secci´on al final de este cap´ıtulo para no interrumpir


la secuencia natural de desarrollo del sistema de guiado del avi´on, al mismo tiempo que permite


ver esta secci´on como un ap´endice con una aplicaci´on adicional de este m´etodo.

### 4.2. Dise˜no de un Sistema de Guiado Proporcional


Como se ha comentado anteriormente, existen numerosos ejemplos de aplicaci´on de leyes de


guiado proporcional a aviones no tripulados. Entre estos ejemplos, destaca [Park 04] donde


se usa esta t´ecnica para desarrollar un sistema de guiado para un avi´on muy parecido a la


aeronave con la que se est´a trabajando en esta tesis. Haciendo uso de experimentos reales en


vuelo, en este trabajo se muestra la bondad del guiado proporcional para seguir todo tipo


de trayectorias rectas y curvas, incluso en presencia de perturbaciones tales como errores del


sistema de navegaci´on y viento.


La idea b´asica del guiado proporcional se expone en la figura 4.3, para el caso de movimiento


en el plano horizontal.


As´ı, se selecciona un punto que recorre de forma perfecta la trayectoria de referencia (punto


de referencia) y que se encuentra a una cierta distancia (L t ) por delante de la aeronave. En

base al ´angulo η hor entre el vector velocidad de la aeronave (V [⃗] ) y el vector posici´on relativa de


L t respecto a la aeronave, se genera una orden de aceleraci´on horizontal a hor (perpendicular a


la velocidad, por lo que genera un cambio de rumbo) como sigue


V [2]
a hor = N hor sin η hor . (4.2)

L t


4.2. DISE NO DE UN SISTEMA DE GUIADO PROPORCIONAL [˜] 97


Figura 4.3: Guiado proporcional (movimiento en un plano horizontal).


De forma similar, para el movimiento en un plano vertical se calcula el ´angulo η ver, para generar


una orden de aceleraci´on vertical a ver (perpendicular a la velocidad, por lo que genera un cambio


de ´angulo de trayectoria) de la forma


V [2]
a ver = N ver sin η ver . (4.3)

L t


En las ecuaciones (4.2) y (4.3), N hor y N ver representan respectivamente las ganancias horizon

tal y vertical que deber´an ser ajustadas para que el guiado tenga las caracter´ısticas apropiadas.


Excesivos valores de las ganancia pueden provocar un vuelo inestable con muchas oscilaciones,


mientras que valores bajos de las mismas resultar´ıan en un guiado poco reactivo a cambios en


la trayectoria de referencia. El valor de L t tambi´en debe ser cuidadosamente elegido; un valor


demasiado bajo provocar´ıa que el sistema fuera muy sensible a cambios bruscos en la trayec

toria, lo que podr´ıa causar inestabilidad. Por otro lado, un valor elevado de L t producir´ıa un


guiado poco reactivo y excesivamente anticipativo. Los valores adecuados de N hor, N ver y L t

depender´an mucho de la respuesta din´amica de la aeronave a los comandos generados por el


guiado, lo que depende a su vez del sistema de control de actitud de bajo nivel.


El sistema de control de actitud no puede aceptar aceleraciones, ´unicamente usa comandos


que fijen el rumbo deseado (χ), el ´angulo de trayectoria (γ) o la velocidad de vuelo (V ). En base


a esta limitaci´on, la forma elegida para implementar (4.2) y (4.3) ha sido generar comandos


para el sistema de control de actitud de una forma discreta en el tiempo. Se elige un tiempo de


muestreo para el sistema de guiado (T G ), de forma que cada T G segundos se genera un comando


de cambio de rumbo (∆χ), ´angulo de trayectoria (∆γ) y velocidad (∆V ). Los comandos ∆χ


y ∆γ se generan aproximando el efecto de la aceleraci´on (puesto que es perpendicular a la


velocidad) de la siguiente forma




[hor] V

sin η hor T G, ∆γ ≈ [a] [ver]
V [T] [G] [ =][ N] [hor] L t V



∆χ ≈ [a] [hor]




[ver] V

sin η ver T G . (4.4)
V [T] [G] [ =][ N] [ver] L t



Los comandos de cambio de velocidad se realizan para asegurar que la velocidad de la aeronave


sea la misma que la del punto de referencia que se est´a siguiendo (de forma que, idealmente,


ni se aleje ni se acerque, aunque en la pr´actica se alejar´a levemente debido a las peque˜nas


98 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


desviaciones respecto a la trayectoria de referencia)


∆V = V ref − V. (4.5)


Con todo esto, puede verse que la aplicaci´on de la navegaci´on proporcional a los aviones no


tripulados da lugar a una ley de guiado sencilla y f´acil de implementar. Sin embargo, tiene


algunas deficiencias que justifican una nueva evoluci´on del dise˜no para hacerla m´as adecuada


para estos veh´ıculos. Estos puntos de mejora son:


Las ganancias de esta ley cl´asica de guiado son est´aticas. Puesto que la velocidad de vuelo


influye notablemente en los radios de giro, ser´ıa deseable incluir alg´un medio de variaci´on


din´amica de estas ganancias (sobre todo de N hor ) para contabilizar las distintas condiciones


de vuelo.


Del mismo modo, ser´ıa deseable que la distancia al punto de seguimiento del cambiara tambi´en


en funci´on de la velocidad. Se ha constatado que esta distancia es cr´ıtica para la estabilidad


del sistema de guiado, ya que si el avi´on se acerca demasiado al punto de seguimiento, se


pueden producir oscilaciones excesivas que dar´ıan lugar a la inestabilidad del sistema. Esta


distancia m´ınima al punto de seguimiento deber´ıa ser mayor a medida que el avi´on vuele m´as


r´apido.


Con esta ley de guiado, la aeronave muestra un comportamiento impredecible si se le deman

dan virajes instant´aneos de 180 [◦], lo cual puede ser necesario por ejemplo si se produce una


emergencia y es necesario abortar la misi´on.

##### 4.2.1. Ley de guiado proporcional basada en fuerzas


Para solventar estos inconvenientes, se va a proponer una adaptaci´on a la ley de guiado


proporcional cl´asica mostrada anteriormente. Concretamente, se va a modificar la ley de guiado


horizontal, ya que es ´esta la que est´a asociada a los problemas descritos anteriormente. N´otese


que el el plano vertical, la ley original funciona correctamente, ya que las limitaciones f´ısicas


del avi´on hacen que siempre se tengan ´angulos de trayectoria peque˜nos.


En la ley de guiado cl´asica, se calcula directamente la aceleraci´on a hor, usando L t como un


par´ametro de dise˜no, e introduciendo una ganancia horizontal para ajustar la sensibilidad del


sistema (ver ecuaci´on 4.2). Posteriormente, la aceleraci´on se integra (4.4) para determinar el


incremento de ´angulo de rumbo necesario en cada instante, obteniendo as´ı las consignas para


el sistema de control de actitud.


Esta forma de proceder, tiene el inconveniente de que no se tienen en cuenta las limitaciones


f´ısicas del avi´on. As´ı hay que considerar que en realidad, la ´unica manera posible de producir


aceleraciones es a trav´es de fuerzas, y si ´unicamente se centra el problema en calcular unas


4.2. DISE NO DE UN SISTEMA DE GUIADO PROPORCIONAL [˜] 99


aceleraciones necesarias para producir un tipo de viraje, no se tiene la garant´ıa de que la


aeronave pueda producir las fuerzas necesarias para generar las aceleraciones demandadas.


Lo que se propone en esta evoluci´on de la ley de guiado proporcional, es proceder de una


forma m´as emp´ırica y usar las ecuaciones de la mec´anica del vuelo para traducir el problema de


c´alculo de aceleraciones en uno de c´alculo de fuerzas, a trav´es del cual se generen las consignas


adecuadas que permitan guiar a la aeronave satisfaciendo las restricciones de la misma.


Figura 4.4: Esquema de la trayectoria circular calculada por el guiado horizontal.


Se va a considerar que en cada instante de muestreo, en lugar de calcular directamente el


cambio de rumbo necesario, se computar´a el ´angulo de balance requerido para que la aeronave


siga una trayectoria circular de radio R que intercepte a la trayectoria de referencia en un punto


deseado (de esta forma, se est´a suponiendo que el sistema de control de actitud es capaz de


seguir referencias en ´angulos de balance). Esta estrategia puede verse en la figura 4.4, donde se


puede ver como el ´angulo η hor de la ley original se puede relacionar con el arco recorrido en la


trayectoria circular, cuyo valor es 2η hor (n´otese el tri´angulo is´osceles formado por la aeronave,


el punto de interceptaci´on y el centro de giro).


De este modo, considerando el modelo de tres grados de libertad sin resbalamiento de la


secci´on 2.2.2, y suponiendo constantes la velocidad y el ´angulo de alabeo µ, y considerando


el ´angulo de trayectoria γ igual a cero, las expresiones (2.52)–(2.54) dan lugar a las siguientes


ecuaciones que describen el viraje circular uniforme de un avi´on en el plano horizontal



T = D, (4.6)
W V [2]



V [2]

g R



= L sin µ, (4.7)
R



W = L cos µ, (4.8)


donde de nuevo T es el empuje, D es la resistencia aerodin´amica, L es la sustentaci´on, W es


el peso, y V es la velocidad aerodin´amica del avi´on. Adem´as, teniendo en cuenta que el ´angulo


de ataque del avi´on es peque˜no, se ha hecho la aproximaci´on cos α ≈ 1. Por otra parte, como


100 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


se estableci´o en la secci´on 2.2.2, la hip´otesis de vuelo sim´etrico considerada aqu´ı hace que el


´angulo de alabeo del avi´on µ sea igual al ´angulo de balance φ . As´ı, en los sucesivos desarrollos


se trabajar´a con φ en lugar de µ, ya que el ´angulo de balance puede ser controlado directamente


por el sistema de control de actitud de bajo nivel.


Hay que tener en cuenta que a diferencia del guiado proporcional cl´asico, la aceleraci´on hori
zontal a hor = [V] R [ 2] [ahora no es cualquier valor deseado, sino que tiene que satisfacer la ecuaci´on]

(4.7).


Para incluir las posibles restricciones f´ısicas del avi´on, se va a introducir en la formulaci´on el


factor de carga, que se define como n = L/W (como se describir´a m´as adelante, este par´ametro


resulta de especial inter´es, ya que en ´el se pueden resumir las principales limitaciones aerodi

n´amicas y estructurales del avi´on). As´ı, se puede ver que en una maniobra de viraje horizontal,


descrita seg´un las ecuaciones anteriores, el factor de carga es n = L/W = 1/ cos φ, por lo que


dividiendo (4.7) entre (4.8) se obtiene



V [2]

√
gR [=]



n [2] − 1. (4.9)



De esta expresi´on se puede obtener el factor de carga necesario para realizar un viraje de


radio R a velocidad V



n =



V 2
�� gR



2
+ 1. (4.10)
�



De la misma forma, introduciendo la distancia al punto de seguimiento L t en lugar del radio


de giro, se tiene



n =



2V 2 sin η hor
�� gL t



2
+ 1, (4.11)
�



estando este factor de carga asociado a un ´angulo de balance a trav´es de la relaci´on


φ = arc cos [1] (4.12)

n [.]


Aqu´ı est´a la clave de la nueva ley propuesta. En lugar de calcular aceleraciones horizontales


que no tienen por qu´e ser f´ısicamente posibles, se calcula el factor de carga necesario a partir


del ´angulo medido η hor, el cual est´a directamente relacionado con el ´angulo de balance que debe


tener el avi´on para ejecutar el viraje deseado (el sistema de control de actitud debe encargarse de


controlar este ´angulo). Hay que decir que factor de carga es un par´ametro de vital importancia


en un viraje, ya que en el se resumen las limitaciones aerodin´amicas y estructurales que tiene


un avi´on. As´ı, el factor de carga est´a acotado por los siguientes valores:


4.2. DISE NO DE UN SISTEMA DE GUIADO PROPORCIONAL [˜] 101


Limitaci´on estructural: nunca debe superar el valor m´aximo para el que est´a dise˜nada la


estructura del avi´on (n < n max ). Para ser conservativos, y para evitar ´angulos de balance


excesivos que provoquen demasiadas interferencias en la din´amica longitudinal, este valor


m´aximo se va a establecer en:


n max = 1,3054,


valor que se corresponde con un viraje a 40 [◦] de ´angulo de balance.


Limitaci´on aerodin´amica: como se puede ver en la secci´on 2.3.1, existe un valor m´aximo


del coeficiente de sustentaci´on del avi´on (C L max ), a partir del cual se produce la entrada en


p´erdida. Para evitar que se llegue a este coeficiente de sustentaci´on durante el viraje se va a


limitar el factor de carga, de manera que a partir de la ecuaci´on (4.8) se tiene




[1] ⇒ n < [ρV] [ 2] [SC] [L] [max]

2 [ρV] [ 2] [SC] [L] 2W



nW = [1]




[max] (4.13)

2W



Por otra parte, hay que tener en cuenta que la ecuaci´on (4.11) presenta un m´aximo cuando


η hor = 90 [◦], disminuyendo para ´angulos en el segundo y tercer cuadrante. Para evitar esta


situaci´on an´omala (aunque poco frecuente, ya que en la mayor´ıa de las situaciones normales


de vuelo η hor se ubica en el primer o en el cuarto cuadrante), se establece que si cos η hor <


0, autom´aticamente se demanda el mayor factor de carga posible. N´otese que este algoritmo


permite incluso tratar situaciones en las que se demande un viraje instant´aneo de 180 [◦] .


Con todo esto, el algoritmo de la ley de guiado horizontal propuesta consiste en los siguientes


pasos:


Paso 1: Dados V, L t y η hor, calcular el factor de carga necesario, de acuerdo a la ecuaci´on


(4.11).


Paso 2: Verificar que no se incumplen ninguna de las restricciones (ni aerodin´amica ni estruc

tural). Si no es as´ı, limitar el factor de carga al valor m´aximo que satisfaga ambas restricciones.


Paso 3: Si cos η hor < 0, imponer el m´aximo factor de carga de acuerdo a las limitaciones del


punto anterior.


Paso 4: Calcular el ´angulo de balance necesario:


φ = sgn(sin η hor ) arc cos [1] (4.14)

n [.]


N´otese que la funci´on signo es necesaria para definir si el viraje es a izquierdas o a derechas.


Paso 5: Enviar al sistema de control de actitud esta consigna para que se encargue de llegar


a ella y mantenerla.


Como se puede ver en esta formulaci´on, esta ley de guiado tiene un ´unico par´ametro de dise˜no:


la distancia al punto de seguimiento (L t ). El valor de este par´ametro afecta considerablemente


102 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


al comportamiento del avi´on durante el seguimiento de la trayectoria, de forma que con valores


muy grandes se tiende a suavizar mucho los virajes, alej´andose de la trayectoria nominal en


misiones con muchas variaciones de rumbo; mientras que en el caso de valores muy peque˜nos


se generan virajes muy agresivos, lleg´andose incluso a la inestabilidad del sistema.


En lugar de fijar este par´ametro en un valor r´ıgido, se va a permitir que ´este oscile entre


unos l´ımites m´aximos y m´ınimos, estableci´endose estos valores de acuerdo de acuerdo a las


limitaciones f´ısicas del avi´on.


Teniendo en cuenta la ecuaci´on (4.9), el m´ınimo radio de giro que puede desarrollar una


aeronave a una velocidad de vuelo es



V [2]
R min =



.
(4.15)
n [2] max − 1



g�



Por tanto, en el peor de los casos, la distancia al punto de seguimiento nunca ser´a menor al


di´ametro m´ınimo que puede desarrollar la aeronave durante un viraje, esto es



V [2]
L min = 2



.
(4.16)
n [2] max − 1



g�



En cuanto a la distancia m´axima, para evitar suavizar demasiado la trayectoria, se usar´a el


valor obtenido de la ecuaci´on anterior, usando un factor de carga n = 1,1. Se ha seleccionado


este valor para que en condiciones normales de operaci´on (V ≈ 20 m/s), la distancia m´axima


al punto de seguimiento no supere los 180 metros, ya que de lo contrario la aeronave tender´ıa


a realizar los virajes excesivamente interiores.

### 4.3. Sistema de Guiado basado en Control Predictivo


Una de las ideas fundamentales de la estrategia de control predictivo es ser capaz de predecir


las variables de estado en instantes futuros en funci´on de la secuencia de se˜nales de control


empleadas. A partir de aqu´ı, se puede establecer un problema de optimizaci´on que permita


encontrar la secuencia de se˜nales de control que minimice una determinada funci´on de coste, a


la vez que se satisfacen las restricciones del problema.


Para ello, en primer lugar se van a establecer las hip´otesis necesarias para dar lugar a un


modelo del movimiento del avi´on que sirva de base para el dise˜no del sistema de guiado (esto se


har´a en la secci´on 4.3.1). Una vez establecido el modelo del sistema, en la secci´on 4.3.2 se va a


plantear el problema de predicci´on del estado en funci´on de las se˜nales de control. Este problema


no resulta trivial, ya que como se ver´a en las ecuaciones del movimiento del avi´on (4.27)–(4.30),


el modelo del sistema es no lineal y no se puede calcular de forma simple una secuencia de con

troles ´optima. Se resolver´a el problema partiendo de una soluci´on factible (aunque sub´optima),


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 103


calculada seg´un el esquema de la secci´on 4.2, y luego se mejorar´a dicha soluci´on resolviendo


iterativamente el problema de optimizaci´on linealizado en torno a la soluci´on inicial.


Adem´as, en la secci´on 4.3.3 se tendr´a en cuenta la presencia de incertidumbres en el modelo,


estableciendo un estimador de perturbaciones que permita mejorar la predicci´on del estado de


la secci´on 4.3.2.


Por otra parte, en la secci´on 4.3.4 se analizar´an las restricciones presentes en el problema,


para que puedan ser incluidas en la secci´on 4.3.5, donde se formalizar´a el problema de opti

mizaci´on, estableciendo asimismo la funci´on objetivo que marcar´a el criterio de eficiencia del


problema


Finalmente, en la secci´on 4.3.6 se usar´an todos los pasos anteriores para establecer un algo

ritmo que permita calcular la se˜nal de control en cada instante de muestreo.


El comportamiento de esta estrategia de control se mostrar´a en la secci´on 4.4 donde se ex

pondr´an algunos resultados de simulaci´on.

##### 4.3.1. Modelo de avi´on


Como se ha mencionado antes, para el desarrollo de una estrategia de control predictivo, es


necesario disponer de un modelo del sistema sobre el que calcular predicciones de las variables


de estado futuras en funci´on de las se˜nales de control empleadas. Este modelo causa-efecto debe


representar lo m´as fielmente posible el comportamiento del sistema, a la vez que debe resultar


simple, ya que de lo contrario complicar´ıa el proceso de optimizaci´on impl´ıcito en la estrategia


de control predictivo, pudiendo llegar a que no fuera implementable en tiempo real debido a la


gran demanda computacional.


Puesto que lo que aqu´ı se est´a desarrollando es un controlador de trayectorias, resulta bastante


adecuado usar un modelo de vuelo sim´etrico de tres grados de libertad (ver secci´on 2.2.2), por


lo que este sistema ´unicamente se va a ocupar de la posici´on (dejando la actitud para el sistema


de control de actitud de bajo nivel). Adem´as, para hacer abordable el problema, se va a realizar


una simplificaci´on adicional a las ecuaciones (2.55)–(2.60), de manera que ´unicamente se van a


trabajar con las ecuaciones cinem´aticas. Esto es, el modelo de avi´on a considerar es


d x

= V cos γ cos χ + w x, (4.17)
d t

d y

d t = V cos γ sin χ + w y, (4.18)

d z

= −V sin γ, (4.19)
d t


donde x, y, z representan las coordenadas del centro de gravedad del avi´on respecto al sistema de


referencia topoc´entrico (expresadas en el sistema topoc´entrico), V es la velocidad aerodin´amica


del avi´on, γ es el ´angulo de trayectoria, χ es el ´angulo de rumbo, y w x y w y son las componentes


104 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


del viento en el sistema topoc´entrico (se ha considerado nula la componente vertical del viento).


En la figura 4.5 se puede ver un esquema con la definici´on de estas variables.


Figura 4.5: Modelo de avi´on en el guiado predictivo.


Teniendo en cuenta que el control predictivo es por naturaleza discreto, se va a obtener


un modelo discreto del sistema a partir de las ecuaciones (4.17)–(4.19). Existen numerosas


formas de discretizar el problema. En muchos trabajos existentes, (ver por ejemplo [Kang 09])


se desacopla el movimiento vertical del horizontal (esto es, se hace la aproximaci´on cos γ ≈ 1,


sin γ ≈ γ). Adem´as, otra caracter´ıstica com´un de la mayor´ıa de los trabajos existentes es


que discretizan la trayectoria del avi´on mediante segmentos rectil´ıneos, es decir, consideran el


´angulo de rumbo χ como una variable de control que se mantiene constante durante todo el


tiempo de muestreo (suponen la existencia de un controlador de rumbo de bajo nivel), y que


puede cambiar instant´aneamente de un segmento de vuelo a otro (ver esquema en figura 4.6).


Con estas simplificaciones, pueden obtener un modelo de predicci´on muy simple que facilita


considerablemente el proceso de optimizaci´on.


Figura 4.6: Estrategia de control predictivo basada en tramos rectil´ıneos.


Sin embargo, estos cambios instant´aneos de rumbo introducen imprecisiones en el modelo,


ya que son f´ısicamente irrealizables por el avi´on. As´ı, en realidad es el controlador de rumbo


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 105


de bajo nivel el que se encarga de comandar el ´angulo de balance necesario para iniciar un


viraje que lleve al avi´on al nuevo rumbo deseado; sin que el esquema de guiado predictivo tenga


ning´un control sobre este viraje.


Para solucionar este problema, en esta tesis se propone un nuevo m´etodo de guiado predictivo


basado en una discretizaci´on m´as realista de las trayectorias de la aeronave. As´ı, en lugar de


discretizar el movimiento del avi´on mediante segmentos rectos (considerando V, γ y χ como


se˜nales de control), se va a definir la trayectoria como una concatenaci´on de tramos de curvatura


constante, usando como se˜nales de control la velocidad aerodin´amica V, el ´angulo de trayectoria


γ y ´angulo de balance φ (ver figura 4.7). Con esto se consigue modelar de una forma m´as precisa


el comportamiento del avi´on, a la vez que se integra el controlador de rumbo en el esquema


predictivo.


Figura 4.7: Estrategia propuesta de control predictivo basada en tramos de curvatura constante.


Aparte de la ventaja que supone desde el punto de vista de la optimizaci´on (se est´a mejorando


el modelo de predicci´on), no hay que olvidar que esta estructura de control permite hacer


aparecer de forma expl´ıcita las restricciones operativas del avi´on en el esquema predictivo, ya


que se pueden relacionar directamente las se˜nales de control con el factor de carga de cada


segmento de vuelo (n = L/W ). Como se mencion´o en la secci´on anterior, se trata de un


par´ametro de vital, ya que a trav´es de ´el se pueden determinar las limitaciones estructurales y


aerodin´amicas de un avi´on (ver [Hull 07]).


Entrando ya en la discretizaci´on del sistema de ecuaciones (4.17)–(4.19), en primer lugar es


necesario obtener la ley de cambio de rumbo en cada segmento de vuelo. Teniendo en cuenta que


el ´angulo de balance permanece constante durante todo el periodo de muestreo, la velocidad


de cambio de rumbo se puede extraer del modelo de avi´on de 3 grados de libertad (2.53)–


(2.54)



d χ

d t [=][ g][ tan] V [ φ]



d χ



, (4.20)
V



donde se ha hecho la simplificaci´on cos γ ≈ 1 (ya que este ´angulo ser´a peque˜no durante todo


el vuelo debido a las restricciones operacionales del avi´on), a la vez que se ha tenido en cuenta


106 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


que µ = φ debido a la hip´otesis de vuelo sim´etrico. Adem´as se considera que γ es constante


durante todo el periodo de muestreo. Considerando χ k como el ´angulo de rumbo en el instante


de muestreo t k, la evoluci´on de dicho ´angulo durante el periodo que transcurre entre t k y t k + T s

(siendo T s el tiempo de muestreo del problema) ser´a


χ(t) = [g][ tan][ φ] t + χ k . (4.21)

V


Sustituyendo (4.21) en (4.17)–(4.19), despreciando el efecto del viento e integrando entre los


tiempos t k y t k + T s se tiene



V k [2] [cos][ γ] [k]
x k+1 =
g tan φ k

V k [2] [cos][ γ] [k]
y k+1 =
g tan φ k



g tan φ k T s
cos χ k − cos + χ k
� � V k



g tan φ k T s
sin + χ k
� � V k



− sin χ k
�



+ x k, (4.22)
�



+ y k, (4.23)
��



z k+1 = −V k sin γ k T s + z k, (4.24)

g tan φ k
χ k+1 = T s + χ k . (4.25)

V k


Hay que tener en cuenta que aunque de momento se ha ignorado el viendo para facilitar la


formulaci´on, posteriormente se introducir´a como una perturbaci´on del sistema.


Finalmente, para simplificar el modelo de predicci´on (4.22)–(4.25), se va a hacer un cambio


de variables para sustituir la se˜nal de control φ por


κ = [g][ tan][ φT] [s], (4.26)

V


de manera que el modelo de predicci´on se puede reescribir de la forma


V k cos γ k T s
x k+1 = (sin (κ k + χ k ) − sin χ k ) + x k, (4.27)

κ k

V k cos γ k T s
y k+1 = (cos χ k − cos (κ k + χ k )) + y k, (4.28)

κ k

z k+1 = −V k sin γ k T s + z k, (4.29)


χ k+1 = κ k + χ k . (4.30)


Con esto se ha conseguido discretizar el modelo del avi´on, permitiendo obtener los valores

T
futuros del vector de variables de estado x = x y z χ en funci´on del vector de se˜nales
� �

T
de control u = V γ κ .
� �

##### 4.3.2. Predicci´on del estado


Entrando en la predicci´on del estado, lo primero que hay que tener en cuenta es la no linealidad


del modelo de avi´on empleado. As´ı, a diferencia de los sistemas lineales en los que se puede


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 107


escribir de forma expl´ıcita cualquier estado futuro como una combinaci´on lineal del estado


actual y de la secuencia de controles empleadas, en este caso se va a tener una dependencia no


lineal entre estados futuros y se˜nales de control.


En algunas referencias como [Gugl 11], se sigue adelante con esta descripci´on no lineal del


sistema, estableciendo un problema de optimizaci´on no lineal para encontrar las se˜nales de


control deseadas (concretamente, en dicho trabajo se hace uso algoritmos gen´eticos para resolver


el problema de optimizaci´on). Sin embargo, el inconveniente de la mayor´ıa de estas t´ecnicas


es que pueden requerir elevados tiempos de c´alculo que hagan inviable su implementaci´on en


tiempo real. Adem´as, otra problem´atica adicional es que no hay garant´ıas de encontrar al menos


una soluci´on factible (aunque no sea ´optima) que se pudiera emplear en caso de llegar al tiempo


l´ımite de c´alculo.


En lugar de esto, lo que se propone aqu´ı es linealizar el modelo de avi´on en torno a una


secuencia de controles de referencia inicial, cuyo c´alculo se describir´a en la secci´on 4.3.6, de


manera que se pasar´a a tener un problema linealizado mucho m´as f´acil de abordar. El problema


de control predictivo se deber´a encargar de encontrar los incrementos de las se˜nales de control


respecto de sus valores iniciales, y al final del proceso se actualizar´an las se˜nales, obteni´endose


un nuevo control de referencia. Entonces se reiniciar´a la optimizaci´on, entrando en un proceso


iterativo que permita sustituir una optimizaci´on no lineal por una secuencia de optimizaciones


lineales, hasta que se agote el tiempo de c´alculo permitido. Obs´ervese que si dicho tiempo se


agota sin llegar a alcanzar ninguna soluci´on factible, se podr´ıa aplicar la inicial.


Comenzando con la predicci´on del estado, a partir de la ecuaci´on (4.30) se puede escribir


la variable de estado χ en el instante k en funci´on de la secuencia de controles y del χ en el


instante inicial, esto es



χ k =



i=k−1
� κ i + χ 0 . (4.31)


i=0



Introduciendo esto en las ecuaciones (4.27) y (4.28) se llega al siguiente modelo del sistema:



sin [κ] [k] (4.32)

2 [+][ x] [k] [,]



x k+1 = 2 [V] [k] [ cos][ γ] [k] [T] [s] cos

κ k



i=k−1


κ i + χ 0

�


i=0



i=k−1
�



�

�



sin [κ] [k] (4.33)

2 [+][ y] [k] [,]



y k+1 = 2 [V] [k] [ cos][ γ] [k] [T] [s] sin

κ k



κ k

2 [+]

�


κ k

2 [+]

�



i=k−1


κ i + χ 0

�


i=0



i=k−1
�



z k+1 = −V k sin γ k T s + z k, (4.34)


χ k+1 = κ k + χ k . (4.35)


El sistema de ecuaciones (4.32)–(4.35) se puede escribir de forma compacta de la siguiente


108 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


manera


x k+1 = f k (V k, γ k, κ k, κ k−1, . . ., κ 0, χ 0 ) + x k, (4.36)


donde se ha definido el vector f k de la forma






.
(4.37)





[ γ] [k] [T] [s] cos κ k

κ k � 2

[ γ] [k] [T] [s] sin κ k

κ k � 2



2 [V] [k] [ cos][ γ] [k] [T] [s]



κ2 k [+][ �] i [i] =0 [=][k][−][1] κ i + χ 0 sin [κ] 2 [k]

�

κ2 k [+][ �] i [i] =0 [=][k][−][1] κ i + χ 0 sin [κ] 2 [k]

�

−V k sin γ k T s

κ k



f k =









κ k 2 i=0 2

2 [V] [k] [ cos][ γ] [k] [T] [s] sin κ k [+] [i][=][k][−][1] κ sin [κ] [k]



De esta forma, se puede ver que los estados futuros dependen no linealmente de la secuencia


de se˜nales de control, pero s´ı dependen linealmente de los estados anteriores, de forma que se


puede escribir f´acilmente una ley recursiva de predicci´on del estado como sigue



x k+1 =



i=k
� f i (V i, γ i, κ i, κ i−1, . . ., κ 0, χ 0 ) + x 0, (4.38)


i=0



habi´endose definido f i en (4.37).


Lo que se va a hacer a continuaci´on, es linealizar el problema en torno a una secuencia de


referencia de se˜nales de control. As´ı, se define


V i = V [¯] i + ∆V i, γ i = ¯γ i + ∆γ i ; κ i = ¯κ i + ∆κ i, (4.39)


donde V [¯] i denota la se˜nal de control de referencia V en el instante i, al igual que ¯γ i y ¯κ i ; mientras


que ∆V i denota el incremento de esta se˜nal de control respecto al valor de referencia en el dicho


instante, al igual que ∆γ i y ∆κ i . Por otra parte, la secuencia completa de se˜nales de control se


puede expresar de manera unificada apilando los vectores de se˜nales de control a lo largo del

horizonte de predicci´on (N p ) en los siguientes “vectores pila”


T
u S = � u [T] 0 u [T] 1   - · · u [T] N p −1 �, (4.40)


T
¯u S = � ¯u [T] 0 ¯u [T] 1      - · · ¯u [T] N p −1 �, (4.41)


T
∆u S = � ∆u [T] 0 ∆u [T] 1  - · · ∆u [T] N p −1 �, (4.42)


donde el u i = [V i γ i κ i ] es el vector de se˜nales de control en el instante i, ¯u i es el vector de


control de referencia en ese instante, mientras que ∆u i es el vector de incrementos de se˜nales de


control respecto a sus referencias. Con estas definiciones y con la relaci´on (4.37), puede decirse


que de forma gen´erica f k ˙=f k (u S, χ 0 ).


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 109


De esta forma, linealizando los vectores f i de (4.38) en torno a ¯u S, se tiene



+ x 0, (4.43)
�



x k+1 =



i=k
�


i=0



f i (¯u S, χ 0 ) + [∂][f] [i] (¯u S, χ 0 )∆u S
� ∂u S



donde la matriz ∂f i
∂u S [(][¯u] [S] [, χ] [0] [) viene dada por]


∂∂uf iS (¯u S, χ 0 ) = � Θ 4×2 ∂κ∂f i0 | Θ 4×2 ∂κ∂f i1 |     - · · | ∂V∂f ii ∂γ∂f ii ∂κ∂f ii | Θ 4×(N p −1−i) �,

(4.44)


donde Θ n×m es una matriz n × m de ceros, y se entiende que todas las derivadas de f i est´an


evaluadas en ¯u S y χ 0 . N´otese adem´as que a partir de la i-´esima submatriz de (4.44) todos sus


elementos son nulos, ya que las se˜nales de control futuras no pueden influir en las variables de


estado pasadas.


A continuaci´on se detalla el c´alculo de cada uno de estos t´erminos de (4.44), que se puede


realizar expl´ıcitamente



i=0 2


− sin γ k T s

0






, (4.45)














κ¯ k 2 i=0 2


κ¯ k ¯

2 [cos ¯] ¯ [γ] [k] [T] [s] sin [+] [i][=][k][−][1] κ sin [κ][¯] [k]




[γ] [k] [T] [s] κ¯ k

¯ cos
κ k � 2

[γ] [k] [T] [s] κ¯ k

¯ sin
κ k � 2



2 [cos ¯] ¯ [γ] [k] [T] [s]



2 k [+][ �] i [i] =0 [=][k][−][1] κ¯ i + χ 0 sin [κ][¯] 2 [k]
�

2 k [+][ �] i [i] =0 [=][k][−][1] κ¯ i + χ 0 sin [κ][¯] 2 [k]
�



∂f k

=
∂V k


∂f k

=
∂γ k


∂f k

=
∂κ k


∂f k

=
∂κ i






, (4.46)














κ¯ k 2 i=0 2

−2 V¯ k sin ¯¯ γ k T s sin κ¯ k [+] [i][=][k][−][1] κ¯ sin [κ][¯] [k]



γ k T s κ¯ k

¯ cos
κ k � 2



γ k T s κ¯ k

¯ sin
κ k � 2



κ¯2 k [+][ �] i [i] =0 [=][k][−][1] κ¯ i + χ 0 sin [κ][¯] 2 [k]

�



−2 V¯ k sin ¯¯ γ k T s



2 k [+][ �] i [i] =0 [=][k][−][1] κ¯ i + χ 0 sin [κ][¯] 2 [k]
�



2 i=0 2


−V k cos ¯γ k T s

0






, (4.47)




�

�













¯ κ¯ k cos(¯κ k +¯χ k )−sin(¯κ k +¯χ k )+sin ¯χ k
V k cos ¯γ k T s � κ¯ [2] k

¯ κ¯ k sin(¯κ k +¯χ k )+cos(¯κ k +¯χ k )−cos ¯χ k
V k cos ¯γ k T s � κ¯ [2] k



κ¯ [2] k



κ¯ [2] k



0


1









−2 V¯ k cos ¯¯ γ k T s



k sin [κ][¯] [k]

2 [+ ¯][χ] [k] � 2



γ k T s κ¯ k

¯ sin
κ k � 2






, i < k. (4.48)




V¯ k cos ¯κ¯γ kk T s κ¯ k 2 2
2 ¯ cos [+ ¯] sin [κ][¯] [k]



γ k T s κ¯ k

¯ cos
κ k � 2



κ¯ k sin [κ][¯] [k]

2 [+ ¯][χ] [k] � 2



2 2


0



0



N´otese que en (4.47) y (4.48) se ha introducido el t´ermino ¯χ k = [�] i [i] =0 [=][k][−][1] κ¯ i + χ 0 . Por otra parte,


hay que tener en cuenta que para un segmento de vuelo rectil´ıneo, se tiene que κ = 0, por lo


que las expresiones (4.45)– (4.48) no pueden ser implementadas en un ordenador debido a la


110 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


divisi´on por cero. Sin embargo, esto no supone ning´un problema, ya que en realidad todos estos


vectores son continuos y derivables, pudi´endose ver que tienen un l´ımite finito cuando ¯κ → 0.


Por tanto, de cara a la implementaci´on software, cuando se detecta que alg´un valor de κ se


acerca a cero, se sustituyen las expresiones (4.45)– (4.48) por aproximaciones de primer orden


en torno a κ = 0. En el ap´endice C se detalla el c´alculo de estas aproximaciones.


Introduciendo el vector de estados “apilado” (al igual que se hizo en (4.40)–(4.42))


T
x S = � x [T] 1 x [T] 2   - · · x [T] N p �, (4.49)


la ecuaci´on de propagaci´on del estado (4.43) se puede escribir de la siguiente manera


x S = F + G u ∆u S, (4.50)


donde F, G u vienen dadas por las ecuaciones (4.43) y (4.44)



f 0 (¯u S, χ 0 ) + x 0

f 1 (¯u S, χ 0 ) + f 0 (¯u S, χ 0 ) + x 0

...


f N p −1 (¯u S, χ 0 ) + · · · + f 0 (¯u S, χ 0 ) + x 0






, (4.51)






.
(4.52)




F =









Np−1

∂u S [(][¯u] [S] [, χ] [0] [) +][ · · ·][ +] [ ∂] ∂u [f] [0]




[0]

∂u S [(][¯u] [S] [, χ] [0] [)]



∂f 0
∂u S [(][¯u] [S] [, χ] [0] [)]



G u =









1 [0]
∂u S [(][¯u] [S] [, χ] [0] [) +] [ ∂] ∂u S [(][¯u] [S] [, χ] [0] [)]


...
∂f Np−1 [f] [0]



∂f 1
∂u S [(][¯u] [S] [, χ] [0] [) +] [ ∂] ∂u [f] [0]



Por ´ultimo, se va a introducir en el modelo anterior una perturbaci´on aditiva, que entre otras


cosas, permite modelar el efecto del viento incluido en (4.17)–(4.19), obteni´endose el modelo de


predicci´on del estado usado en la optimizaci´on


x S = F + G u ∆u S + G δ δ S, (4.53)


donde se puede ver que G δ es una matriz triangular compuesta por bloques de matrices iden

tidad de la forma (G δ ) ij = I 4×3, y δ S es un vector de perturbaciones apilado definido de forma


an´aloga a x S .

##### 4.3.3. Estimador de perturbaciones


Teniendo en cuenta la presencia de incertidumbres en el modelo de predicci´on (4.53), especial

mente debidas al viento, es necesario incorporar un algoritmo de estimaci´on de perturbaciones


que permita una predicci´on m´as precisa de las variables de estado en el futuro, mejorando as´ı


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 111


el proceso de optimizaci´on.


La estructura b´asica de este algoritmo de estimaci´on ya se propuso en [Gavi 12], aplicada al


redezvous de veh´ıculos espaciales. En ese caso, en cada instante de muestreo se estimaban las


perturbaciones del instante anterior mediante la diferencia entre el estado en ese instante y la


predicci´on que se hizo en el instante anterior. Esto es


δ i = x i+1 − [˜] f i (V i, γ i, κ i, χ i ) − x i, para i = 1, ..., k − 1, (4.54)


donde [˜] f i se obtiene de (4.37) incorporando χ i mediante la ecuaci´on (4.30).


El problema de esta formulaci´on es que no tiene en cuenta los posibles retardos en la aplicaci´on


de las se˜nales de control que introduce el bucle de control de actitud de bajo nivel, por lo que


puede falsearse la estimaci´on de las perturbaciones aditivas que se est´a considerando aqu´ı.


Para solucionar esto, se va incorporar un sobremuestreo que mejore la medida de las pertur

baciones. As´ı durante el periodo de muestreo k (tiempo transcurrido entre t k y t k+1 ), se van

a tomar N θ medidas (equidistantes en el tiempo) de las variables de control (V, γ, χ) [4] . As´ı,


denotando ξ k,n a la n-´esima muestra de la variable ξ durante el periodo de muestreo k, se puede


establecer la siguiente relaci´on



ˆx k+1 = x k +



j=N θ −1
� ˜f j (V k,j, γ k,j, κ k,j, χ k,j ), (4.55)

j=0



donde χ k,j = [�] p [p] =0 [=][j][−][1] κ k,p + χ k, y ˆx k+1 denota la predicci´on del estado en el instante k + 1

obtenida a lo largo del periodo de muestreo k. Con esta predicci´on, se puede establecer la


estimaci´on del vector de perturbaciones como


δ k = x k+1 − ˆx k+1 . (4.56)


Asumiendo que las perturbaciones son variables aleatorias normalmente distribuidas, con

media δ [¯] y matriz de covarianza Σ, esto es, δ ∼ N 6 (δ [¯], Σ), se puede usar la ley recursiva de


estimaci´on de propiedades estad´ısticas de las perturbaciones mostrada [Gavi 12].


Denotando por δ [ˆ] k y Σ [ˆ] k a las estimaciones de la media δ [¯] y de la varianza Σ en el instante k,


basadas en las medidas de las perturbaciones hasta el instante k − 1, se pueden introducir las


siguientes relaciones


k−1

ˆ
δ k = �� i=0ik=0−1 [e][e] [−][−][λ][(][λ][k][(][−][k][−][i][)][i] [δ] [)] [,] [i] (4.57)


4
Hay que tener en cuenta que aunque el guiado considere a (V, γ, κ) como se˜nales de control, en realidad son
variables de estado del controlador de actitud de bajo nivel, de manera que su valor no tiene por que coincidir
con el valor demandado por el guiado en cada instante.


112 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]



ˆ
Σ k =



� ik=0−1 [e] [−][λ][(][k][−][i][)] [ �] δ i − δ [ˆ] k δ i − δ [ˆ] k T
�� �

� ik=0−1 [e] [−][λ][(][k][−][i][)], (4.58)



donde λ > 0 es un factor de olvido, cuyo valor se ha fijado en λ = 0,3. N´otese que aunque


se haya asumido que las propiedades estad´ısticas de las perturbaciones son “aproximadamente


constantes”, esta forma de estimaci´on con factor de olvido ser´ıa tambi´en adecuada en el caso en


que ´estas variaran con el tiempo. N´otese que se trata de una propiedad importante de cara a la


aplicaci´on pr´actica de este estimador, ya que la principal fuente de perturbaciones es el viento,


cuyas componentes medias pueden variar a lo largo del tiempo.


Por otra parte, definiendo γ k = [�] i [k] =0 [−][1] [e] [−][λ][(][k][−][i][)] [, y usando la suma de la progresi´on geom´etri-]


ca


1 − e [−][λk] [�]
γ k = [e] [−][λ] [ �], (4.59)

1 − e [−][λ]


se pueden definir f´ormulas recursivas para (4.57)–(4.58) de la siguiente manera:



ˆ e [−][λ]
δ k =

γ k

ˆ e [−][λ]
Σ k =

γ k



γ k−1 δ [ˆ] k−1 + δ k−1, (4.60)
� �


T [�]
γ k−1 Σ [ˆ] k−1 + δ k−1 − δ [ˆ] k δ k−1 − δ [ˆ] k, (4.61)
� �� �
�



siendo δ [ˆ] 0 = 0, Σ [ˆ] 0 = 0.


N´otese que esta forma de estimar las propiedades estad´ısticas de las perturbaciones conlleva


importante ahorro de memoria, ya que s´olo es necesario usar la ´ultima estimaci´on de la media


y la covarianza.

##### 4.3.4. Restricciones del problema


A continuaci´on se van a exponer las restricciones sobre las se˜nales de control consideradas en


este sistema de guiado. Se van a considerar fundamentalmente dos tipos de restricciones:


1. Debido a las limitaciones operativas del avi´on, existen valores m´aximos y m´ınimos de u =
T
V γ κ, por lo que se deber´a garantizar en todo momento que se cumple lo siguiente
� �


u min ≤ u k ≤ u max . (4.62)


Estas restricciones se pueden traducir a las variables de control con las que trabaja el guiado


(∆u) de la siguiente manera


u min − ¯u k ≤ ∆u k ≤ u max − ¯u k . (4.63)


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 113


En esta tesis se han considerado las siguientes limitaciones en las se˜nales de control


V min = 15 m/s V max = 30 m/s



γ min = −15 [◦] γ max = 15 [◦]


κ min = −0,6540T s rad κ max = 0,6540T s rad



(4.64)



2. Teniendo en cuenta que se est´a trabajando con una aproximaci´on del sistema en torno a


una secuencia de control de referencia, se va a limitar el valor absoluto de ∆u k para evitar


que la secuencia de control calculada u S se aleje excesivamente de la secuencia nominal ¯u S,


garantizando as´ı que la linealizaci´on siga teniendo validez. De este modo, se considera


−δu ≤ ∆u k ≤ δu, (4.65)


T
siendo δu = δV δγ δκ el vector con los m´aximos cambios admisibles de las se˜nales
� �

de control en cada iteraci´on. En esta tesis se han considerado los valores



δV = 1,5T s [ [m]




[π] δκ = 6 [π]

180 [T] [s] [ [rad]][,]



δγ = 3 [π]
s []][,]



(4.66)
180 [T] [s] [ [rad]][.]



N´otese que en la expresi´on anterior lo que se est´a fijando es el m´aximo cambio de las se˜nales


de control por unidad de tiempo. As´ı, es necesario multiplicar por el tiempo de muestreo para


calcular los incrementos m´aximos durante un intervalo de muestreo.


Hechas estas consideraciones se pueden formalizar las cotas superior e inferior del vector de


se˜nales de control en cada instante de la siguiente manera


m´ax (u min − ¯u k, −δu) ≤ ∆u k ≤ m´ın (u max − ¯u k, δu) . (4.67)

##### 4.3.5. Funci´on objetivo


Para cerrar la formulaci´on del controlador predictivo, es necesario definir una funci´on objetivo,


de forma que su optimizaci´on dar´a lugar a la secuencia de se˜nales de control que permitan


a la aeronave ejecutar la misi´on designada de manera eficiente. Para ello, se debe construir


una funci´on que pondere tanto el error de ejecuci´on de misi´on como el esfuerzo de control


empleado.


En la formulaci´on cl´asica de un controlador predictivo para el seguimiento de una consigna


[Cama 04], se suele usar una funci´on de coste en la que se pondera tanto el error cuadr´atico de


posici´on en cada instante de tiempo, como el esfuerzo de control empleado, de manera que la


funci´on objetivo es



J(k) =



N p
�


i=1



ˆ T ˆ
��x k+i|k − x ref k+i � R(k + i) �x k+i|k − x ref k+i � [�]


114 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]



+



N p
�


i=1



�u [T] k+i−1 [Q][(][k][ +][ i][ −] [1)][u] [k][+][i][−][1] �, (4.68)



donde ˆx k+j|k = E[x k+j ] es la esperanza matem´atica del vector de estados, esto es, el valor

esperado de x k+j conocido el estado x k . Esta funci´on objetivo penaliza el error de cada estado

futuro respecto a su referencia (buscando as´ı el seguimiento de la consigna), a la vez que incluye


penalizaciones en las se˜nales de control para evitar maniobras demasiado agresivas.


En base a esto, la forma natural de definir la funci´on de coste para este problema usar (4.68),


donde x ref k+i ser´ıa el vector de estados de la trayectoria de referencia en cada instante de


predicci´on. De esta forma, se estar´ıa priorizando una sincronizaci´on temporal con la referen

cia.


Sin embargo, esta forma de proceder puede dar lugar a efectos no deseables que penalicen la


respuesta de avi´on. Por ejemplo, en la figura 4.8 se representa un caso en el que debido a alguna


perturbaci´on (como puede ser el viento), en el instante k, la aeronave se ha adelantado respecto


de su referencia x ref k . La respuesta ideal del sistema de guiado ser´ıa disminuir la velocidad


paulatinamente hasta sincronizarse con la trayectoria de referencia (de esta forma el avi´on no


se saldr´ıa en ning´un momento del segmento de vuelo que debe seguir), sin embargo si se usa la


funci´on objetivo (4.68), puede ocurrir que se llegue a una soluci´on con la forma que se muestra


en la figura 4.8, donde se introducen virajes indeseables para alcanzar la sincronizaci´on m´as


r´apidamente.


Figura 4.8: Oscilaciones en el sistema de guiado considerando ´unicamente la sincronizaci´on
temporal.


Teniendo presente estos efectos, se va a proporcionar una formulaci´on alternativa que permita


priorizar los objetivos del sistema de guiado, de esta forma en primer lugar se buscar´a que el


avi´on siga el camino de referencia, y cuando sea posible se sincronice temporalmente con la


trayectoria de referencia.


Para determinar el error de seguimiento del camino, se va a calcular, para todo el horizonte


de predicci´on, la distancia entre la aeronave y el segmento de vuelo que debe seguir. As´ı, como


se puede ver en la figura 4.9, se va a considerar que ⃗x k = (x k, y k, z k ) es el vector de posici´on del


avi´on en el instante k, y que en ese instante la trayectoria de referencia es un segmento rectil´ıneo


que comienza en el punto con vector de posici´on ⃗r k = (r x,k, r y,k, r z,k ), siendo su vector director

⃗v r,k = (v x,k v y,k, v z,k ). De esta forma, la distancia δ k entre la aeronave y el segmento de referencia


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 115


en el instante k viene dada por



0 −v v
z,k y,k

v 0 −v
z,k x,k

−v v 0
y,k x,k





 (⃗x k − ⃗r k ) (4.69)



1

δ k = [⃗v][ ∧] [(][⃗x] [k] [ −] [⃗r] [k] [)] =

|⃗v r,k | |⃗v r,k |









Figura 4.9: Distancia entre el avi´on y el segmento de vuelo de referencia.


Adem´as, hay que tener en cuenta que el vector director del segmento de referencia se puede de

terminar de manera inmediata mediante el rumbo y el ´angulo de trayectoria de referencia





, (4.70)



⃗v r,k =









cos χ r,k cos γ r,k

sin χ r,k cos γ r,k

− sin γ r,k



siendo γ r,k y χ r,k los ´angulos de trayectoria y de rumbo de la trayectoria de referencia en el


instante k.


Introduciendo ahora en vector de estados en la ecuaci´on (4.69), se puede construir una funci´on


objetivo que penalice el cuadrado de la distancia a los segmentos de referencia a lo largo del


horizonte de predicci´on, esto es



J 1 (k) =


donde






N p
�


i=1



0 −v v 0
z,i y,i


v 0 −v 0
z,i x,i


−v v 0 0
y,i x,i


0 0 0 0



T
�V k+i (ˆx k+i|k − r k+i )� R 1,k+i �V k+i (ˆx k+i|k − r k+i )�, (4.71)



r x,k

r y,k

r z,k

0












, r k =







, (4.72)




V i =






116 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


y R 1,k+i es una matriz diagonal con la ponderaci´on de cada componente del error en el instante

k + i. N´otese que no es necesario dividir por |⃗v r,k |, ya que tal como se ha formulado en (4.70),


este vector tiene m´odulo unidad.


La funci´on objetivo (4.71) resulta muy adecuada para el seguimiento de segmentos rectos,


consiguiendo al mismo tiempo evitar los problemas que se muestran en la figura 4.8. Sin em

bargo, resulta insuficiente para el problema que se est´a tratando aqu´ı, ya que no introduce


ning´un tipo de control sobre la velocidad de vuelo, con lo que no se cumplir´ıan los tiempos de


paso por cada punto de la trayectoria. Adem´as, en el caso de virajes, queda indeterminado que


segmento de vuelo escoger (esto es, se podr´ıa virar tanto a izquierdas como a derechas), ya que


en lo que en realidad penaliza la funci´on (4.71) es la distancia a una recta, no a al segmento en


cuesti´on [5] .


Teniendo en cuenta estos problemas, se van a incluir t´erminos adicionales para garantizar los


tiempos de paso por cada punto de la trayectoria. Para aislar el error asociado al tiempo de


paso del error de seguimiento del camino de referencia, se va a proyectar el vector de posici´on


del avi´on en cada instante k sobre el segmento de referencia en ese instante (ver figura 4.10).


De esa manera, en cada instante se puede calcular el error de seguimiento d proyectado sobre


la referencia de la siguiente manera


d k = ⃗v r,k   - (⃗x k − ⃗r k ) − ⃗v r,k   - (⃗x ref k − ⃗r k ) = ⃗v r,k   - (⃗x k − ⃗x ref,k ), (4.73)


donde ⃗v r,k es el vector director del segmento de referencia en el instante k, como se muestra en

(4.71).


De este modo, se puede penalizar el cuadrado de la distancia entre la aeronave y el punto de


seguimiento, proyectada sobre el segmento de referencia, de la siguiente manera



J 2 (k) =



N p
�


i=1



T
�v k+i (ˆx k+i|k − x ref k+i )� R 2,k+i �v k+i (ˆx k+i|k − x ref k+i )�, (4.74)



donde R 2,k+i es de nuevo una matriz diagonal con la ponderaci´on de cada componente del error

de sincronizaci´on en el instante k + i, mientras que v k se define de la forma


v k = cos χ r,k cos γ r,k sin χ r,k cos γ r,k − sin γ r,k 0 . (4.75)
� �


Por ´ultimo, una vez considerados los errores de seguimiento de trayectoria, se va a incluir en


la funci´on objetivo una penalizaci´on del control para evitar usos abusivos que impliquen un


5 En trabajos como [Kang 09] se usa una funci´on de coste similar, aunque en ese caso s´olo se aborda el guiado
en el plano horizontal y no se considera la sincronizaci´on temporal (se supone un vuelo a velocidad constante),
a la vez que se introduce el rumbo en la funci´on de coste para garantizar que los virajes se realizan en el sentido

correcto.


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 117


Figura 4.10: Proyecci´on de la posici´on del avi´on sobre el segmento de referencia.


mayor coste de misi´on [6] . As´ı, para que el sistema de guiado no genere cambios bruscos en las


se˜nales de control, se va a incluir una funci´on de coste de la forma



J 3 (k) =



N p −1
� (u k+i − u k+i−1 ) [T] Q k+i (u k+i − u k+i−1 ) + (u k − ˆu k ) [T] Q k (u k − ˆu k ), (4.76)


i=1



donde se define ˆu k, como la se˜nal de control medida en el instante k, antes de ejecutar el sistema


de guiado. T´engase en cuenta que aunque el vector u contiene las se˜nales de control del sistema


de guiado, en realidad estas se˜nales son variables de estado del avi´on que pueden ser medidas


(ya que es el sistema de control de actitud el encargado de seguir las referencias fijadas por


el guiado). Estas medidas se introducen para evitar un salto brusco entre la se˜nal de control


calculada para el instante k y la que se ha medido en ese momento.


Hechas estas consideraciones, se va a definir la funci´on objetivo del problema de optimizaci´on


como la suma de las tres funciones de coste definidas en (4.71), (4.74) y (4.76). Adem´as, teniendo

en cuenta la ecuaci´on de predicci´on del estado (4.53), y que E[δ(k + i)] = δ [¯], se puede escribir


la funci´on objetivo de forma compacta


J(k) = J 1 (k) + J 2 (k) + J 3 (k) (4.77)


T
= �V S �G u ∆u S + F + G δ δ [¯] S − r S �� R 1,S �V S �G u ∆u S + F + G δ δ [¯] S − r S ��


T
+ �v S �G u ∆u S + F + G δ δ [¯] S − x ref,S �� R 2,S �v S �G u ∆u S + F + G δ δ [¯] S − x ref,S ��

+ [A u (∆u S + ¯u S ) − u 0,S ] [T] Q S [A u (∆u S + ¯u S ) − u 0,S ],


donde δ [¯] S es un vector pila obtenido de concatenar δ [¯] N p veces, y se ha definido











, (4.78)



V S =









V k+1

...



V k+N p






, v S =




v k+1

...


v k+N p



6 Hay que tener en cuenta que no tiene sentido penalizar el valor absoluto del vector de se˜nales de control en
cada instante, ya que se est´a partiendo de la existencia de un sistema de generaci´on de trayectorias que optimiza
el plan de vuelo para cumplir con una misi´on dada.


118 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]









Q k+1

...



(4.79)



R i,S =









R i,k+1

...






.




R i,k+N p





Q S =

,




Q k+N p



Adem´as, la matriz A u y el vector u 0,S permiten computar las diferencias de las se˜nales de

control entre dos tiempos de muestreo consecutivos, estando definidos de la forma





 3N p ×3N p





 3N p ×1



A u =









Id 3×3

−Id 3×3 Id 3×3

... ...


−Id 3×3 Id 3×3



, u 0,S =









ˆu k

0

...


0



.
(4.80)



En cuanto a los valores de las matrices de sintonizaci´on que se han descrito, tras numerosas


simulaciones, en esta tesis se han considerado adecuados los siguientes valores



1
δV [2]

1
δγ [2]
1
δκ [2]





, (4.81)



Q i = 30


















R 2,i = 0,1f




1 0 0 0


0 1 0 0


0 0 1 0


0 0 0 0






, (4.82)




R 1,i = 10f









1 0 0 0


0 1 0 0


0 0 1 0


0 0 0 0



donde δV, δγ y δκ se definieron en (4.66), y f es un factor introducido para no penalizar los


errores del vector de estados en los primeros instantes de la predicci´on (ya que en esos momentos


es donde se pueden tener diferencias m´as significativas con la trayectoria de referencia), evitando


as´ı la aparici´on de maniobras bruscas. Este factor se define de la siguiente manera



f =



0 Si i ≤ 3

, (4.83)

� 1 Si i ∈ [4, N p ]



donde i denota el instante de predicci´on.


Por ´ultimo, hay que tener en cuenta que el c´alculo de todos los elementos que aparecen en este


problema de optimizaci´on es expl´ıcito. Esto supone una ventaja de cara a la implementaci´on


pr´actica, ya que se evita el c´alculo num´erico de las derivadas presentes en la linealizaci´on,


disminuyendo la carga computacional.


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 119

##### 4.3.6. C´alculo de la se˜nal de control


Una vez realizada la formulaci´on del esquema de guiado predictivo, se va a exponer el algoritmo


final que permite el c´alculo de las se˜nales de control en cada instante de muestreo.


La clave de este algoritmo, a diferencia de otros que se pueden encontrar en la literatura, es


que permite resolver un problema control predictivo no lineal aplicado al guiado de aviones,


sin necesidad de acudir a m´etodos de optimizaci´on no lineales. As´ı, se usa un m´etodo iterativo


para resolver problemas linealizados en torno a una soluci´on de referencia, estando esta soluci´on


inicial (“hotstart”) proporcionada por otro algoritmo de guiado robusto y fiable como es el guiado


proporcional basado en fuerzas presentado en la secci´on 4.2.1. Adem´as, la linealizaci´on realizada


es expl´ıcita, lo que redunda en eficiencia computacional.


Esto permite mejorar las prestaciones del sistema de guiado respecto al guiado proporcional


basado en fuerzas inicial (ya que el guiado predictivo implica una optimizaci´on de una funci´on


de coste), pero manteniendo en todo momento una soluci´on factible que pueda ser usada en


caso de fallo en el proceso de optimizaci´on.


El esquema b´asico del algoritmo puede resumirse en los siguientes pasos:


1. Obtenci´on de una soluci´on inicial.


Se tienen dos m´etodos para calcular esta soluci´on inicial, en funci´on de si existe un c´alculo


anterior del sistema de guiado predictivo o no.


a) Guiado Proporcional: si no existe ninguna trayectoria inicial disponible, se ejecuta en


simulaci´on de forma iterativa el algoritmo de guiado proporcional descrito en la sec

ci´on 4.2.1.


1) A partir de la medida del estado, se calculan las se˜nales V k, γ k y φ k seg´un la ley de


la secci´on 4.2.1.


2) Usando las ecuaciones (4.22)–(4.25), se calculan las variables de estado estimadas


en el instante k + 1.


3) A partir de estas nuevas variables de estado, se vuelve a aplicar el algoritmo de


guiado proporcional para calcular las se˜nales de control en el instante k + 1.


4) Se sigue iterando de esta forma hasta llegar al horizonte de predicci´on. El resultado


es una secuencia de se˜nales de control u k, . . ., u k+N p −1 .


b) Guiado Predictivo: si existe una soluci´on anterior del algoritmo de guiado predictivo, se


realiza un desplazamiento de la secuencia de controles anterior, de forma que u k+i =


ˆu k+i+1 (donde ˆu i denota el vector de control calculado en la ejecuci´on anterior del


controlador predictivo para el instante i ).


2. Linealizaci´on del problema a partir de la secuencia inicial de controles.


120 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


Usando los m´etodos de la secci´on 4.3.2, se linealizan las ecuaciones del movimiento del avi´on,


llegando a la ecuaci´on de predicci´on (4.53).


3. Resoluci´on del problema de optimizaci´on.


Considerando el modelo de predicci´on (4.53), las restricciones (4.63) y (4.65) y la funci´on


objetivo (4.77), se puede establecer el siguiente proceso de optimizaci´on


m´ın J(x k, ∆u S, δ [¯] S ) (4.84)
∆u S


s.a. m´ax (u min − ¯u k, −δu) ≤ ∆u k ≤ m´ın (u max − ¯u k, δu),


u min − ¯u k ≤ ∆u k ≤ u max − ¯u k .


En caso de que el proceso de optimizaci´on resulte fallido, se interrumpe este algoritmo, y se


implementan las se˜nales de control generadas por la ´ultima iteraci´on factible, o en su defecto,


por el guiado proporcional.


La secuencia de control final ser´a u S = ¯u S + ∆u S, donde ∆u S es la soluci´on del problema


de optimizaci´on anterior.


4. Actualizaci´on de la condici´on inicial e iteraci´on.


Se toma la soluci´on del proceso de optimizaci´on anterior (u S ) como secuencia inicial de se˜nales


de control. Se vuelve al punto 2 para linealizar el problema en torno a esta nueva soluci´on


inicial. Se vuelve a optimizar y se sigue iterando hasta converger o hasta alcanzar un n´umero


m´aximo de iteraciones.


Paralelamente a este proceso, se debe ejecutar el algoritmo de estimaci´on de perturbaciones


de la secci´on 4.3.3, de forma que durante el proceso de optimizaci´on se disponga de la medida


de la predicci´on del vector de perturbaciones.


Para ilustrar c´omo este algoritmo permite mejorar la soluci´on inicial obtenida con el guiado


predictivo de la secci´on 4.2.1, a continuaci´on se va a mostrar en detalle la evoluci´on de la


soluci´on de guiado obtenida a lo largo del proceso iterativo. As´ı, para una posici´on concreta


de la aeronave, se van a exponer cada una de las trayectorias predichas tanto por la soluci´on


inicial de guiado proporcional, como por las distintas iteraciones de guiado predictivo.


De este modo, en las figuras 4.11 y 4.12 se muestra el perfil horizontal y el vertical de cada


una de las soluciones de guiado obtenidas a lo largo del proceso iterativo, para una posici´on


concreta de la aeronave (se ha seleccionado una condici´on de vuelo exigente, en la que la


aeronave tiene que realizar un viraje en subida). En este caso, la iteraci´on inicial (obtenida


por el guiado proporcional) genera una trayectoria que es capaz de seguir la referencia, aunque


en las esquinas se aleja de la misma, debido a que ´unicamente se centra en el blanco virtual


de seguimiento. Una vez establecida esta soluci´on inicial, se puede apreciar como el guiado


predictivo va ajustando cada vez m´as la trayectoria para aproximarla a la referencia. As´ı, se


4.3. SISTEMA DE GUIADO BASADO EN CONTROL PREDICTIVO 121


350


300


250


200



150


100




|Col1|Col2|Col3|Col4|Col5|Col6|Col7|
|---|---|---|---|---|---|---|
||||||||
||||||||
||||||||
||Referencia<br>Punto inicial<br>Ley Proporcional<br>Iteracion 1||||||
||Iteracion 2<br>Iteracion 3<br>Iteracion 4<br>Iteracion 5<br>||||||
||~~Iteracion 6~~|~~Iteracion 6~~|||||



−250 −200 −150 −100 −50 0

y [m]


Figura 4.11: Perfil horizontal de las trayectorias calculadas por el sistema de guiado a lo largo
de las distintas iteraciones, para una posici´on concreta de la aeronave.



51


50


49





48


47


46


45


44

|Col1|Col2|al|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
||Referencia<br>Punto Inici|al|al|al|al|al|al|
||Ley Propo<br>Iteracion 1<br>~~Iteracion 2~~|rcional<br><br>||||||
||Iteracion 3<br>Iteracion 4<br>|||||||
||~~Iteracion 5~~<br>Iteracion 6|||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||



100 150 200 250 300 350 400

x [m]


Figura 4.12: Perfil vertical de las trayectorias calculadas por el sistema de guiado a lo largo de
las distintas iteraciones, para una posici´on concreta de la aeronave.


122 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


puede ver como en las ´ultimas iteraciones, se obtiene un excelente seguimiento, con unos virajes


mucho m´as ce˜nidos que permiten ajustarse m´as fielmente a la trayectoria requerida.


Para comprobar c´omo var´ıa el coste a lo largo del proceso iterativo, en la figura 4.13 se


presenta la variaci´on de la funci´on de coste mostrada en (4.77) para cada paso de la iteraci´on.


Se aprecia como el caso correspondiente al guiado proporcional tiene un coste notablemente


por encima de los dem´as, ya que este algoritmo de guiado no incorpora ning´un algoritmo


de optimizaci´on. A partir de ah´ı, se puede ver como en cada paso, el guiado predictivo va


disminuyendo sensiblemente el coste, estabiliz´andose ´este a partir de la cuarta iteraci´on.


18000


1600 ~~0~~


14000


12000


10000


8000


6000


4000


2000


0
0 1 2 3 4 5 6


Iteraciones


Figura 4.13: Evoluci´on del valor de la funci´on de coste a lo largo del proceso iterativo. El
primer punto (iteraci´on 0) se corresponde con el coste correspondiente a la soluci´on inicial
proporcionada por el guiado proporcional.

### 4.4. Resultados de simulaci´on


En esta secci´on se van a realizar distintas simulaciones para evaluar las prestaciones de los


sistemas de guiado dise˜nados en este cap´ıtulo. Aunque los dos sistemas desarrollados son com

plementarios, y est´an dise˜nados para operar de forma conjunta, las distintas simulaciones se


van a plantear de forma comparativa. As´ı, se van a establecer distintos escenarios, en los cuales


se simular´a el comportamiento del avi´on operando tanto con el sistema de guiado predictivo


como con el guiado proporcional basado en fuerzas.


En todos los casos se usar´a el modelo de avi´on no lineal descrito en el cap´ıtulo 2, operando con


4.4. RESULTADOS DE SIMULACI ON [´] 123


los sistemas de control de actitud mostrados en el cap´ıtulo 3 (concretamente, para la velocidad


aerodin´amica se usar´a la ley de control 4, mientras que para el ´angulo de trayectoria se emplear´a


ley de control 6), adem´as del controlador lateral-direccional del ap´endice B.


Por otra parte, para evaluar las prestaciones de estos sistemas, se va a proponer la siguiente


bater´ıa de simulaciones:


Considerando una misi´on nominal, se analizar´a el comportamiento del avi´on con cada sistema


de guiado. Se evaluar´a el seguimiento de la referencia, as´ı como la sincronizaci´on temporal


con la misma.


Posteriormente, se analizar´a la respuesta del sistema volando la misma trayectoria de refe

rencia, e incluyendo adem´as viento variable y simulando errores en el sistema de navegaci´on.


Se comprobar´a as´ı la robustez del sistema en un escenario adverso m´as realista.


Por ´ultimo, para evaluar el comportamiento de los sistemas de guiado ante cambios agresivos


en la trayectoria de referencia (como podr´ıa ocurrir al abortar una misi´on), se va a analizar


la respuesta del sistema ante un viraje de 180 [o], en presencia de viento y errores en el sistema


de navegaci´on.


La misi´on nominal que se va a considerar en primer lugar consiste en un patr´on de reconoci

miento alrededor de la base de operaciones de la aeronave, la cual ha sido obtenida mediante el


generador de trayectorias descrito en [Vale 11]. En la figura 4.14, se muestra el perfil horizontal


de la misi´on, mientras que en la figura 4.15 se puede ver un esquema tridimensional de la misma.


Como se puede constatar, se trata de una misi´on poco suave, con numerosos cambios de rumbo


y de altura.


Considerando en primer lugar el sistema de guiado proporcional basado en fuerzas exclusiva

mente (denotado en las figuras por GPBF), en la figura 4.16 se puede ver la vista en planta


de la misi´on y del camino seguido por la aeronave. En l´ıneas generales, se puede ver que el


seguimiento es bastante bueno, manteniendo una trayectoria pr´acticamente indistinguible de la


referencia durante la mayor parte del vuelo. Se puede ver tambi´en c´omo se hacen los virajes


excesivamente interiores, ya que el sistema de guiado “ve anticipadamente” el viraje del blanco


m´ovil virtual.


Si se analiza ahora el seguimiento en el perfil vertical (figura 4.17), se aprecia un buen se

guimiento de los tramos de vuelo a nivel constante (salvo peque˜nos errores producidos por los


efectos de los virajes), aunque muestra un error m´as notable en el seguimiento de los ascensos


y descensos. De nuevo esto es debido al efecto del blanco virtual, que hace que la aeronave se


anticipe a los cambios, perdiendo la senda de subida/descenso.


No obstante, como se puede ver en la figura 4.18 donde se tiene una visi´on tridimensional


de la misi´on, hay que decir que la respuesta de este sistema es muy satisfactoria, ya que con


una ley simple y f´acil de implementar, se consigue un seguimiento adecuado de la misi´on de


referencia.


124 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


1000


800


600


400


200


0


−200


−400


−600


−800


−1000
−1000 −800 −600 −400 −200 0 200 400 600 800 1000

y [m]


Figura 4.14: Vista en planta de la misi´on de referencia.


80


70


60


50


40


30



20



1000









−1000



x [m] y [m]


Figura 4.15: Vista tridimensional de la misi´on de referencia considerada.


Como es de esperar, donde se observan peores prestaciones del sistema de guiado proporcional


es en la sincronizaci´on temporal con la referencia. Debido a su dise˜no, la velocidad comandada


por el sistema de guiado proporcional es la del punto m´ovil de seguimiento, por lo que este


sistema no ofrece mecanismos de sincronizaci´on adecuados. En la figura 4.19 se puede ver la


evoluci´on temporal de las coordenadas espaciales del avi´on, en relaci´on con la trayectoria de


referencia. Se puede comprobar que el avi´on es capaz de seguir el perfil de la misi´on, pero


va acumulando retrasos, que hacen que la trayectoria del avi´on est´e desfasada respecto de la


4.4. RESULTADOS DE SIMULACI ON [´] 125


1000


800


600


400


200


0


−200


−400


−600


−800


−1000

|Col1|Col2|Col3|Referencia GPBF Inicio|Col5|Col6|Col7|Col8|Col9|Col10|Col11|
|---|---|---|---|---|---|---|---|---|---|---|
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||

−800 −600 −400 −200 0 200 400 600 800

y [m]


Figura 4.16: Vista en planta del camino seguido por el avi´on, usando el sistema de guiado
proporcional. No se han considerado perturbaciones.


referencia. As´ı, en el instante de llegada a la base, se puede medir un retraso de 30 segundos


con respecto a un tiempo total de misi´on de 500 segundos.


Pasando a evaluar la respuesta del avi´on usando el sistema de guiado predictivo (denotado


en las figuras por GMPC), en la figura 4.20 se muestra de nuevo la vista en planta del camino


seguido por el avi´on. Se aprecia ahora un excelente seguimiento de la referencia, diferenci´andose


del caso anterior en las visibles mejoras que se pueden ver en los virajes, donde la trayectoria


del avi´on se mantiene en todo momento mucho m´as cerca de la referencia. Se puede constatar


as´ı el efecto de la estrategia de control predictivo, ya que a diferencia del caso anterior, donde


´unicamente se buscaba la interceptaci´on de un blanco m´ovil adelantado, ahora se est´a tratando


de optimizar el seguimiento de la referencia durante todo el horizonte de predicci´on, lo cual se


traduce en maniobras m´as ce˜nidas y ajustadas a la referencia.


La mejora introducida por el sistema de guiado predictivo puede verse tambi´en en el se

guimiento de la referencia en el perfil vertical (figura 4.21). Se aprecia ahora como el guiado


predictivo permite seguir fielmente los tramos de ascenso y descenso (n´otese la diferencia con


la figura 4.17). Como se puede ver en la figura 4.22 (donde se muestra una vista tridimensional


de la maniobra), ´unicamente se producen ligeros errores en altura durante los virajes (t´engase


en cuenta que durante los virajes se produce una inclinaci´on de la sustentaci´on, dando lugar a


un desequilibrio transitorio de las fuerzas verticales que se encarga de compensar el controlador


de ´angulo de trayectoria).


126 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]





90


80



70


60


50


40


30


20
−1000 −500 0 500 1000

x [m]



90


80


70


60


50


40


30


20
−1000 −500 0 500 1000

y [m]



Figura 4.17: Perfil vertical del camino seguido por el avi´on, usando el sistema de guiado proporcional. No se han considerado perturbaciones.



90


80


70


60


50


40


30


20

1000

−1000



1000









−1000



x [m] y [m]


Figura 4.18: Vista tridimensional del camino seguido por el avi´on, usando el sistema de guiado
proporcional. No se han considerado perturbaciones.


4.4. RESULTADOS DE SIMULACI ON [´] 127


1000


0


−1000

|Col1|Col2|Col3|Referencia GPBF|Col5|Col6|Col7|Col8|Col9|Col10|Col11|
|---|---|---|---|---|---|---|---|---|---|---|
||||||||||||
||||||||||||
||||||||||||
||||||||||||

0 50 100 150 200 250 300 350 400 450 500


1000


0


−1000
0 50 100 150 200 250 300 350 400 450 500


100


50


0
0 50 100 150 200 250 300 350 400 450 500

Tiempo [s]


Figura 4.19: Evoluci´on temporal de la posici´on del avi´on usando el sistema de guiado proporcional. No se han considerado perturbaciones.


1000


800


600


400


200


0


−200


−400


−600


−800


−1000

|Col1|Col2|Referencia GMPC Inicio|Col4|Col5|Col6|Col7|Col8|Col9|
|---|---|---|---|---|---|---|---|---|
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||

−800 −600 −400 −200 0 200 400 600 800

y [m]


Figura 4.20: Vista en planta del camino seguido por el avi´on, usando el sistema de guiado
predictivo. No se han considerado perturbaciones.


128 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]



90


80


70


60


50


40


30


20

|Col1|Col2|Col3|Referencia GMPC|Col5|Col6|Inicio|Col8|Col9|
|---|---|---|---|---|---|---|---|---|
||||||20<br>30<br>40<br>50<br>60<br>70<br>80<br>~~90~~<br>h [m]<br>||||
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||
||||||||||

−1000 −500 0 500 1000

x [m]



20
−1000 −500 0 500 1000

y [m]



Figura 4.21: Perfil vertical del camino seguido por el avi´on, usando el sistema de guiado predictivo. No se han considerado perturbaciones.







90


80


70


60


50


40


30


20

1000

−1000



1000









−1000



y [m]
x [m]


Figura 4.22: Vista tridimensional del camino seguido por el avi´on, usando el sistema de guiado
predictivo. No se han considerado perturbaciones.


Donde sin duda se puede ver la mejora del sistema de guiado predictivo es en el seguimiento


temporal de la referencia. En la figura 4.23 se representan las evoluciones temporales de las


coordenadas x, y y de la altura h de la aeronave usando este sistema de guiado. Se puede ver


claramente como el guiado propuesto aqu´ı es capaz de seguir fielmente la trayectoria, a la vez


4.4. RESULTADOS DE SIMULACI ON [´] 129


1000


500


0


−500


−1000

|Col1|Col2|Col3|Col4|Referencia GMPC|Col6|Col7|Col8|Col9|Col10|Col11|
|---|---|---|---|---|---|---|---|---|---|---|
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||
||||||||||||

0 50 100 150 200 250 300 350 400 450 500


1000


500


0


−500


−1000
0 50 100 150 200 250 300 350 400 450 500


100


50


0
0 50 100 150 200 250 300 350 400 450 500

Tiempo [s]


Figura 4.23: Evoluci´on temporal de la posici´on del avi´on usando el sistema de guiado predictivo.
No se han considerado perturbaciones.


que permite una sincronizaci´on con la misma, cumpliendo los tiempos de paso con desfases


medios inferiores a un segundo.


A continuaci´on se va a analizar la respuesta en un entorno m´as realista. Para ello, se van a


introducir en el sistema errores asociados al sistema de navegaci´on, lo cual har´a que tanto el


sistema de guiado como el de control de actitud de bajo nivel perciban ruido en las medidas de


posici´on, velocidad y actitud.


Como se detallar´a en el cap´ıtulo 6, el sistema de navegaci´on del avi´on es en esencia un filtro


de Kalman que incorpora las medidas de la Unidad de Medidas Inerciales (IMU) y del GPS.


Lo que hace este filtro es compensar la deriva que van adquiriendo las medidas de la IMU


(debido a la integraci´on de las medidas de los aceler´ometros), con las medidas de posici´on


y velocidad del GPS, que, aunque est´a exento de deriva, sus medidas siguen teniendo cierta


incertidumbre.


Con todo esto, se va a considerar que los errores del sistema de navegaci´on se pueden modelar


como un proceso estoc´astico, de modo que se a˜nadir´a ese ruido a las respectivas variables


de estado que se obtienen al integrar las ecuaciones del movimiento del avi´on. El modelo el


proceso estoc´astico se puede ver en la figura 4.24. Como se puede ver, se trata de un ruido


gaussiano de media nula y varianza similar a la que ofrecen la IMU o el GPS, el cual es


integrado para dar lugar a la se˜nal de error. Adem´as, se han incorporado saturaciones en la


130 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


integraci´on, seleccionadas de acuerdo con la precisi´on del GPS, para que durante el proceso de


integraci´on no se adquiera una deriva demasiado grande (con esto se modela el efecto del filtro


de Kalman, que elimina la deriva de las medidas obtenidas de los aceler´ometros, usando el GPS


para compensar).



















Figura 4.24: Modelo del proceso estoc´astico usado para modelar los errores introducidos por el
sistema de navegaci´on.


Adem´as, se va a simular el avi´on en unas condiciones con viento severo, de velocidad y direcci´on


variable. Se va a considerar un viento horizontal velocidad media del 20 % de la velocidad de


vuelo nominal del avi´on, lo cual supone un importante reto para los sistemas de guiado. Adem´as,


al igual que se hizo con las perturbaciones del sistema de navegaci´on, se a˜nadir´a a la velocidad


y direcci´on del viento una se˜nal de error (modelada por un proceso estoc´astico), consiguiendo


simular una condici´on de vuelo m´as real, con viento irregular.


En la figura 4.25 se puede ver la evoluci´on temporal de las componentes del m´odulo de la


velocidad del viento, as´ı como de la direcci´on hacia donde sopla. Teniendo en cuenta que la


velocidad nominal de vuelo del avi´on ronda los 20 m/s, puede decirse que se trata de una


perturbaci´on importante, alcanz´andose en algunos momentos rachas de viento que suponen el


25 % de la velocidad de vuelo.


Entrando a analizar el comportamiento del sistema en presencia de estas perturbaciones, a


continuaci´on se van a mostrar los resultados obtenidos usando el sistema de guiado desarrollado


en esta disertaci´on. Para no alargar excesivamente esta secci´on, ´unicamente se van exponer los


resultados obtenidos con el sistema de guiado predictivo.


En primer lugar, en la figura 4.26 se muestra la vista en planta de la trayectoria seguida por


la aeronave. Se puede ver el enorme parecido con la trayectoria en condiciones de simulaci´on


nominales, mostr´andose al igual que en el caso anterior un excelente seguimiento. Donde pueden


apreciarse m´as los efectos de las perturbaciones es sin duda en la figura 4.27, donde se refleja el


perfil vertical de la misi´on. Puede verse ahora un aumento de las oscilaciones en los tramos a ni

vel constante, las cuales son debidas al ruido introducido por el sistema de navegaci´on. Adem´as,


el efecto del viento se deja notar en los tramos m´as agresivos, en los que se producen ascensos


y virajes al mismo tiempo. As´ı, en la figura 4.28, donde se muestra una vista tridimensional de


la misi´on, se puede ver c´omo existe un ascenso en viraje al final del patr´on de reconocimiento,


4.4. RESULTADOS DE SIMULACI ON [´] 131


5


4


3


2
0 50 100 150 200 250 300 350 400 450 500


35


30


25


20


15


10
0 50 100 150 200 250 300 350 400 450 500

tiempo [s]


Figura 4.25: Evoluci´on temporal de la velocidad y direcci´on del viento.


1000


800


600


400


200


0


−200


−400


−600


−800


−1000

|Col1|Col2|Col3|Referencia GMPC Inicio|Col5|Col6|Col7|Col8|Col9|Col10|
|---|---|---|---|---|---|---|---|---|---|
|||||||||||
|||||||||||
|||||||||||
|||||||||||
|||||||||||
|||||||||||
|||||||||||
|||||||||||
|||||||||||
|||||||||||

−800 −600 −400 −200 0 200 400 600 800

y [m]


Figura 4.26: Vista en planta del camino seguido por el avi´on, usando el sistema de guiado
predictivo. Se han considerado errores del sistema de navegaci´on, as´ı como el modelo de viento
de la figura 4.25.


en el que la trayectoria del avi´on acumula m´as errores de seguimiento.


Finalmente, la sincronizaci´on con la trayectoria de referencia se muestra en la figura 4.29. Se


puede ver como a pesar de las condiciones de vuelo adversas, el sistema de guiado es capaz de


mantener la sincronizaci´on con una precisi´on excelente. Se aprecia por tanto el efecto del esti

132 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


Referencia GMPC Inicio



90


80


70


60


50


40


30


20
−1000 −500 0 500 1000

x [m]



90


80


70


60


50


40


30


20
−1000 −500 0 500 1000

y [m]



Figura 4.27: Perfil vertical de la trayectoria seguida por el avi´on, usando el sistema de guiado
predictivo. Se han considerado errores del sistema de navegaci´on, as´ı como el modelo de viento
de la figura 4.25.





90


80


70


60


50


40


30


20



1000





1000

−1000







−1000



y [m]
x [m]



Figura 4.28: Vista tridimensional de la trayectoria seguida por el avi´on, usando el sistema de
guiado predictivo. Se han considerado errores del sistema de navegaci´on, as´ı como el modelo de
viento de la figura 4.25.


mador de perturbaciones, capaz de detectar los cambios en la velocidad del viento, permitiendo


al guiado predictivo hacer las correcciones necesarias.


Por ´ultimo, se va a ensayar el sistema de guiado en una condici´on de vuelo m´as severa. As´ı, en


4.4. RESULTADOS DE SIMULACI ON [´] 133


Referencia GMPC


1000


500


0


−500


−1000
0 50 100 150 200 250 300 350 400 450 500


1000


500


0


−500


−1000
0 50 100 150 200 250 300 350 400 450 500


100


50


0
0 50 100 150 200 250 300 350 400 450 500

Tiempo [s]


Figura 4.29: Evoluci´on temporal de la posici´on del avi´on usando el sistema de guiado predictivo.
Se han considerado errores del sistema de navegaci´on, as´ı como el modelo de viento de la figura
4.25.


lugar de proponer una trayectoria suave con ´angulos de virajes que pueden ser llevados a cabo


sin problemas, se va a exigir que la aeronave realice un viraje de 180 [o] . N´otese que se trata de un


cambio de referencia bastante exigente, que implica llevar a la aeronave a sus limitaciones en


viraje. Por otra parte, tambi´en supone un reto para cualquier estrategia de guiado predictivo.


Hay que tener en cuenta que las ecuaciones del movimiento son no lineales en el rumbo, y lo


que se est´a imponiendo aqu´ı es un cambio radical en el rumbo requerido, lo cual pondr´ıa en


apuros a cualquier algoritmo de optimizaci´on debido a la dificultad para encontrar soluciones


factibles del problema. En cambio, con la estrategia propuesta aqu´ı, se hace un c´alculo de una


soluci´on inicial factible haciendo uso de una ley de guiado con una robustez comprobada, como


es el guiado proporcional.


El resultado de esta simulaci´on puede verse en la figura 4.30, donde se muestra la vista en


planta de la trayectoria seguida por el avi´on. Como es de esperar, se alcanzan errores visibles, ya


que la referencia impuesta es sencillamente imposible de volar, sin embargo el sistema de guiado


es capaz de desarrollar un viraje cerrado (satisfaciendo las limitaciones f´ısicas de la aeronave),


que devuelve el avi´on a la trayectoria de referencia.


Con todas estas simulaciones, se pueden apreciar las principales contribuciones del sistema de


guiado propuesto en esta disertaci´on. As´ı, bas´andose en el seguimiento en condiciones nominales,


puede verse como la estrategia de control predictivo permite un seguimiento mucho m´as ce˜nido


134 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


1400


1200


1000


800


600


400


200


0


−200

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|
|---|---|---|---|---|---|---|---|---|
||||||||||
||||||||||
||||||||||
|||||Viraje|180 deg||||
||||||||||
||||||||||
||||||||||
||||||||||

−10 0 10 20 30 40 50 60 70

y [m]


Figura 4.30: Maniobra con viraje de 180 [◦]


de la referencia, sobre todo en los virajes, donde supera claramente a las estrategias cl´asicas de


guiado basadas en el seguimiento de blancos virtuales.


Por otra parte, el dise˜no propuesto del guiado predictivo permite una excelente sincronizaci´on


con la trayectoria de referencia, garantizando errores m´ınimos en los puntos de paso durante la


mayor parte de la misi´on. Adem´as, el propio dise˜no del sistema hace que esta sincronizaci´on se


consiga sin sacrificar en ning´un momento el seguimiento de la referencia.


Adem´as, otra de las grandes ventajas de este sistema es que resuelve el problema de encon

trar soluciones factibles, inherente al control predictivo no lineal. As´ı, existen otros trabajos


en los que se desarrollan sistemas de guiado basados en control predictivo, como por ejemplo


[Kang 09]. Sin embargo, en la mayor´ıa de estos casos se ataca el problema proponiendo m´etodos


de optimizaci´on no lineales, que no tienen por qu´e garantizar soluciones factibles. Por el contra

rio, la estrategia propuesta aqu´ı parte siempre de una soluci´on factible del problema, calculada


con una ley que da lugar a una trayectoria no optimizada, pero que garantiza la disponibilidad


de una soluci´on para cumplir la misi´on.


Adem´as, todas estas ventajas se han conseguido con una ley simple, ya que toda la linealizaci´on


respecto a la secuencia de control nominal es expl´ıcita, de forma que ´unicamente tiene que


resolverse un problema de optimizaci´on cuadr´atica en cada iteraci´on.


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 135

### 4.5. Aplicaciones del Control Predictivo para el Guiado de Veh´ıculos Espaciales


En esta secci´on se va a mostrar una aplicaci´on de los m´etodos de guiado predictivo descritos


anteriormente para tratar un problema de guiado de veh´ıculos espaciales. Concretamente, se


va a estudiar la maniobra de rendezvous (es decir, el encuentro controlado en ´orbita) entre un


veh´ıculo perseguidor activo y un blanco pasivo. Como se mencion´o en la introducci´on de este


cap´ıtulo se trata de una maniobra cr´ıtica, en la que se debe guiar con precisi´on el veh´ıculo


perseguidor hasta un punto de atraque en un veh´ıculo objetivo, garantizando en todo momento


que la maniobra se lleva a cabo sin colisiones, y minimizando en la medida de lo posible el


consumo de combustible.


Se trata pues de un problema id´oneo para usar una estrategia de control predictivo, ya que


se pueden incorporar de manera natural las restricciones y la optimizaci´on del consumo en el


controlador de trayectoria, al mismo tiempo que las ecuaciones que describen el movimiento


orbital permiten una predicci´on precisa del movimiento relativo entre veh´ıculos.


Por otra parte, hay que tener en cuenta que aunque el problema de guiado de veh´ıculos


espaciales se salga del ´ambito de los sistemas de control y guiado de aviones, los m´etodos


de control desarrollados en esta secci´on (los cuales han sido publicados en [Gavi 10, Gavi 12,


Vazq 11]) han servido de punto de partida para el dise˜no del sistema de guiado predictivo


mostrado en la secci´on 4.3.


Antes de comenzar a tratar el problema, se va a hacer una breve revisi´on del estado del arte,


ya que la revisi´on de la literatura realizada en la introducci´on se centr´o fundamentalmente en


el problema de guiado de aviones. As´ı, en primer lugar hay que decir que el rendezvous de


veh´ıculos espaciales es un problema recurrente en la astron´autica, existiendo numerosas pro

puestas para resolverlo, con resultados desiguales [7] . Adem´as, es un problema que sigue abierto,


especialmente el rendezvous autom´atico, lo cual hace que sea campo de investigaci´on activo


en muchos organismos y universidades, existiendo numerosa literatura al respecto, como por


ejemplo [Rich 03], [Wang 03], [Gell 06], o [Breg 08]. Adem´as, hay que decir que el rendezvous


autom´atico es especialmente atractivo para peque˜nos sat´elites, que pretendan llevar a cabo


rendezvous con veh´ıculos m´as grandes, como por ejemplo estaciones espaciales.


En la literatura se pueden encontrar diversos trabajos relacionados con el control predictivo


robusto de veh´ıculos espaciales. Por ejemplo, en [How 01] se formula un controlador predictivo


robusto para vuelo en formaci´on, en el que se consideran los posibles errores debidos a las me

didas de las velocidades de los veh´ıculos. Se consigue generar un controlador capaz de satisfacer


las restricciones del problema para el peor escenario posible de perturbaciones.


En la mayor´ıa de estos trabajos, la clave est´a en tener en cuenta de forma expl´ıcita las


7 Se puede consultar [Woff 08] para tener una visi´on hist´orica, o [Fehs 03] para conocer las bases del problema.


136 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


perturbaciones del sistema, optimizando la funci´on objetivo bajo las peores perturbaciones


posibles. Para ello, es fundamental conocer las propiedades estad´ısticas de las perturbaciones


(como la media o la varianza). En este sentido, en [Rich 04], se proponen algunos m´etodos de


estimaci´on aplicables a estos casos.


En esta tesis, se propone una estrategia de control robusta que busque la satisfacci´on de


las restricciones de la maniobra con un determinado nivel de confianza estad´ıstica, haciendo


uso de una formulaci´on de control predictivo en la que las restricciones se expresan en un


sentido probabil´ıstico (m´as conocida como Chance-Constrained Model Predictive Control ). Esta


t´ecnica permite incorporar las perturbaciones como variables estad´ısticas, lo cual implica que


las restricciones del problema no pueden ser expresadas como meras desigualdades, sino que


deben ser consideradas en sentido probabil´ıstico. Para solucionar el problema, se propone un


m´etodo para transformar estas restricciones en ecuaciones algebraicas, lo cual se hace fijando


la probabilidad de violaci´on de las mismas (la cual es usada como un par´ametro de dise˜no


del controlador). En este sentido, se pueden encontrar algunos ejemplos anteriores de chance

constrained MPC, sobre todo en aplicaciones relacionadas con la industria qu´ımica (como [Li 00]


o [Schw 99], en los que se describe la planta a trav´es de un modelo de respuesta en escal´on, cuyos


par´ametros son considerados como variables aleatorias con propiedades estad´ısticas conocidas a


priori); sin embargo, en este trabajo se ha conseguido extender la formulaci´on al rendezvous de


veh´ıculos espaciales, incorporando adem´as un estimador en l´ınea de perturbaciones, que permite


a este sistema de guiado adaptarse a condiciones de operaci´on cambiantes.


El m´etodo de guiado descrito en el p´arrafo anterior se basa en un modelo lineal del movimiento


del veh´ıculo, lo cual permite que las se˜nales de control puedan ser calculadas mediante procesos


de optimizaci´on cuadr´atica, los cuales pueden ser resueltos con la suficiente rapidez como para


que puedan ser implementados en tiempo real. Sin embargo, presenta la desventaja de considerar


que los impulsores existentes en el veh´ıculo permiten un control preciso en la fuerza ejercida


(control tipo PAM), lo cual no suele ser frecuente, ya que la mayor´ıa de los impulsores para el


control de maniobras de veh´ıculos espaciales s´olo admiten un modo de operaci´on TODO/NADA


(control tipo PWM). As´ı ´unicamente se pueden controlar los tiempos de encendido de los


actuadores, durante los cuales producen un nivel de empuje constante.


El principal inconveniente de usar los tiempos de encendido como se˜nal de control, es que


el modelo del sistema pasa a ser no lineal, lo cual complica los problemas de optimizaci´on,


dificultando adem´as la implementaci´on pr´actica debido al incremento de la demanda compu

tacional. Para solucionar este problema, es posible combinar el controlador MPC con un filtro


PAM/PWM, capaz de transformar de forma ´optima las se˜nales PAM generadas por el contro

lador en se˜nales PWM compatibles con los actuadores. Se pueden encontrar algunos ejemplos


de este filtro en las referencias [Shie 96, Bern 98, Ieko 99].


En [Gavi 10] se muestra la aplicaci´on de estas t´ecnicas de filtrado al problema del rendezvous,


de manera que se consigue adaptar la estrategia de control descrita en p´arrafos anteriores (basa

4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 137


da en se˜nales de control PAM), a un veh´ıculos con actuadores PWM. El empleo de estos filtros


evita la necesidad de incorporar procesos de optimizaci´on no lineales para tratar el problema


de guiado de veh´ıculos con actuadores TODO/NADA, pudiendo resolverlo con una estrategia


de control predictivo lineal que permite un gran ahorro en la demanda computacional.


Por otra parte, hay que decir que aunque el empleo de estos filtros permiten una extensi´on


sencilla de los m´etodos de control PAM a problemas con actuadores PWM, no hay que olvidar


que en realidad se trata de un m´etodo aproximado, que por ejemplo, no ofrece garant´ıas de


satisfacci´on de las restricciones (ya que no se realiza la predicci´on del movimiento del veh´ıculo


con las se˜nales de control PWM calculadas).


Para tratar este problema, en [Vazq 11] se propone un m´etodo alternativo que permite aplicar


t´ecnicas de control predictivo al guiado de veh´ıculos espaciales accionados por actuadores PWM,


sin necesidad de resolver problemas de optimizaci´on no lineal. Como se ver´a m´as adelante, al


modelar el movimiento del veh´ıculo espacial con actuadores TODO/NADA, aparecen t´erminos


no lineales asociados al control. Esto permite linealizar las ecuaciones del movimiento en torno a


una secuencia de se˜nales de control inicial, resolviendo un problema de optimizaci´on lineal para


calcular los incrementos de las se˜nales de control (respecto a la soluci´on inicial) que optimicen el


consumo de combustible, a la vez que se satisfacen las restricciones del problema. Este proceso


puede realizarse iterativamente, linealizando en cada paso las ecuaciones del movimiento en


torno a la ´ultima secuencia de se˜nales de control calculada, lo cual permite resolver el problema


de optimizaci´on no lineal mediante la resoluci´on iterativa de problemas simples, a la vez que se


dispone en todo momento de una soluci´on factible (aunque sub´optima) que puede ser aplicada


en caso de que se llegue al tiempo de calculo m´aximo permitido sin alcanzar el ´optimo del


problema.


Para que este m´etodo d´e buenos resultados, la clave est´a en disponer de una soluci´on inicial


factible. Para ello, se resuelve en primer lugar el problema de guiado suponiendo que el veh´ıculo


dispone de actuadores PAM, lo cual permite usar las t´ecnicas de control predictivo robusto


descritas en p´arrafos anteriores. La soluci´on generada por este controlador inicial es tratada con


un filtro PAM/PWM para generar una secuencia de se˜nales de control PWM que aproximen de


forma ´optima la trayectoria estimada del veh´ıculo calculada con controles PAM (la cual permite


alcanzar el rendezvous satisfaciendo las restricciones del problema).


Este m´etodo permite tratar de forma sencilla las no linealidades del problema de guiado de


veh´ıculos espaciales con actuadores PWM, garantizando la satisfacci´on de restricciones, con


una estrategia de control que no demanda una excesiva carga computacional.


Entrando en la estructura de esta secci´on, en primer lugar se va a tratar el problema del


guiado de veh´ıculos espaciales durante la maniobra de rendezvous (considerando que se dispo

nen de actuadores PAM) empleando una estrategia de chance-constrainded MPC. As´ı, en la


secci´on 4.5.1 se va a mostrar el modelo empleado para describir el movimiento relativo entre


veh´ıculos, estableciendo al mismo tiempo las restricciones del problema. Seguidamente, en la


138 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


secci´on 4.5.2 se plantear´a el problema de predicci´on del estado inherente a la formaci´on del


controlador predictivo, pasando en la secci´on 4.5.3 plantear la funci´on objetivo del problema de


optimizaci´on.


Como se puede ver en la secci´on 4.5.4, donde se formaliza el problema de c´alculo de las se˜nales


de control, las restricciones del problema est´an formuladas en funci´on de las perturbaciones


del sistema, las cuales se consideran variables aleatorias, por lo que no puede resolverse el


problema de optimizaci´on de forma convencional. As´ı, en la secci´on 4.5.5 se propone un m´etodo


para transformar la formulaci´on probabil´ıstica de las restricciones en ecuaciones puramente


algebraicas, lo cual se hace asumiendo que las perturbaciones siguen una distribuci´on normal


con media y covarianza conocidas. De este modo, para cerrar el problema, en la secci´on 4.5.6


se propone un estimador en l´ınea de estas propiedades estad´ısticas de las perturbaciones.


Finalmente, en la secci´on 4.5.7 se muestran algunos resultados de simulaci´on de la maniobra


de rendezvous usando esta estrategia de control, mostr´andose como este sistema de guiado es


capaz de llevar a cabo la maniobra de forma robusta y eficiente.


Una vez cerrado el problema de c´alculo de un controlador PAM para la maniobra de rendez

vous, en la secci´on 4.5.8 se va a proponer un m´etodo para extenderlo a veh´ıculos con control


PWM. As´ı, tras plantear las ecuaciones no lineales del movimiento con control PWM, se va a


plantear la linealizaci´on expl´ıcita del problema en torno a una secuencia de se˜nales de control


inicial, la cual se calcular´a a partir del controlador PAM, haciendo uso de un filtro PAM/PWM.


A partir de esta soluci´on inicial, se formula un proceso de optimizaci´on iterativo, para resolver


el problema sin acudir a algoritmos de optimizaci´on no lineales. Al final de esta secci´on se


mostrar´an algunos resultados de la aplicaci´on de este m´etodo a la planificaci´on de maniobras


de rendezvous de veh´ıculos espaciales.

##### 4.5.1. Modelo del problema de rendezvous


A continuaci´on se van a formular las ecuaciones que describen el movimiento relativo entre el


veh´ıculo perseguidor y el objetivo durante la maniobra de rendezvous.


As´ı, hay que decir que en la literatura pueden encontrarse numerosos modelos matem´aticos


de este sistema, dependiendo del tipo de escenario considerado (en [Cart 98] se puede encontrar


una revisi´on de estos modelos). En esta tesis, se va a suponer que el veh´ıculo objetivo mantiene


una ´orbita circular, por lo que las ecuaciones generales del movimiento relativo entre veh´ıculos


pueden escribirse de la siguiente manera (ver [Wie 98])


x¨ = 2ny ˙ + n [2] (R + x) − µ R+x 3

[(R+x) [2] +y [2] +z [2] ] 2 [+][ u] [x] [,]



y¨ = −2nx ˙ + n [2] y − µ y 3

[(R+x) [2] +y [2] +z [2] ] 2 [+][ u] [y] [,]

z¨ = −µ z 3

[(R+x) [2] +y [2] +z [2] ] 2 [+][ u] [z] [.]



(4.85)


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 139


donde x, y, y z denotan la posici´on del veh´ıculo perseguidor, expresada en un sistema de


referencia conocido como LVLH por sus siglas en ingl´es (local–vertical/local–horizontal). Como


puede verse en la figura 4.31, este sistema est´a centrado en el centro de masas del veh´ıculo


objetivo, de manera que el plano yz define la horizontal local, mientras que el eje x lleva la


direcci´on del radiovector que une el centro de atracci´on gravitatoria con el veh´ıculo objetivo.


Por otra parte, las componentes de la velocidad del veh´ıculo perseguidor en el sistema LVLH


vienen dadas por ˙x, ˙y, y ˙z; mientras que u x, u y, y u z denotan las aceleraciones que ejercen los


impulsores del veh´ıculo perseguidor en el sistema LVLH. Finalmente, R denota el radio de la

´orbita del veh´ıculo objetivo, n = [�] R [µ] [3] [ es la velocidad angular orbital y][ µ][ es el par´ametro de]

gravitaci´on terrestre µ = 398600,4 km [3] /s [2] .


Adem´as, hay que tener en cuenta que si el veh´ıculo perseguidor est´a cerca del objetivo (como


es el caso que se est´a considerando aqu´ı), la ecuaci´on (4.85) puede linealizarse en torno a la


posici´on de rendezvous, dando lugar al modelo linealizado de Hill-Clohessy-Wiltshire (HCW),


introducido en [Hill 78] y [Cloh 60], que permite una predicci´on precisa del movimiento relativo


entre los dos veh´ıculos.


Por otra parte, hay que se˜nalar que existen algunas situaciones en las que el modelo HCW no


es v´alido, por ejemplo si el objetivo describe una ´orbita el´ıptica (ver [Inal 02]), o si existen per

turbaciones orbitales (ver [Humi 08]). Sin embargo, como se ver´a m´as adelante, la formulaci´on


robusta de este controlador, basada en el modelo HCW, permite llevar a cabo la maniobra en


este tipo de situaciones distintas de la nominal.


Entrando en la linealizaci´on del problema, si se supone que las se˜nales de control son constantes


durante cada instante de muestreo T, se puede utilizar la siguiente versi´on discreta de las


ecuaciones HCW


x k+1 = Ax k + Bu k + δ k, (4.86)


donde se ha a˜nadido un vector desconocido δ k para contabilizar el efecto de las perturbacio

nes.


En la ecuaci´on (4.86), x k, u k y δ k denotan el estado (posici´on y velocidad), la se˜nal de control


(fuerza propulsiva) y la perturbaci´on durante el instante de tiempo k, donde


x = [x y z ˙x ˙y ˙z] [T], u = [u x u y u z ] [T], (4.87)

δ = [δ x δ y δ z δ x ˙ δ y ˙ δ z ˙ ] [T] . (4.88)


donde δ x, δ y, δ z, δ x ˙, δ y ˙, y δ z ˙ representan las perturbaciones introducidas en el sistema, expresadas


en el sistema LVLH.


140 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]

|Col1|Col2|Col3|
|---|---|---|
||Órbita del objetivo||
||||



Figura 4.31: Sistema de referencia LVLH.


Las matrices A y B de la ecuaci´on (4.86) pueden escribirse de la siguiente manera



S 2(1−C)
4 − 3C 0 0 0
n n



6(S − nT ) 1 0 − [2(1][−][C][)]



0
n




[−][C][)] 4S−3nT


n n






, (4.89)





A =


B =













0 0 C 0 0 S
n

3nS 0 0 C 2S 0



n [2]
S 2 [1][−][C] 0
n n



−6n(1 − C) 0 0 −2S 4C − 3 0



0 0 −nS 0 0 C







2(S−nT )



−nT ) − [3][T] [ 2]

n [2] 2



−C 2nT −2S

n [2] n [2]



1−C



− 0

n [2]




[T] [ 2]

2 [+ 4] [ 1] n [−] [2] [C]




[−] 0

n [2]



0 0 1−C









, (4.90)



0
n



2(C−1)



0
n



−
1) −3T + 4 [S]

n n



0 0 S
n



donde S = sin nT y C = cos nT . Las perturbaciones son desconocidas, por lo que δ k se modela

como una variable aleatoria con seis dimensiones, de media δ [¯] y matriz de covarianzas Σ, que


en principio son desconocidas. Dichas perturbaciones pueden provenir de errores de alineaci´on


en los impulsores o de perturbaciones orbitales no modeladas en el modelo HCW.


4.5.1.1. Restricciones del problema


Se requiere que el interceptor permanezca siempre en una linea de visi´on (LOS—Line of Sight)


con respecto al blanco, por razones de seguridad y con el objeto de ser detectado por sus sensores


(ver por ejemplo [Breg 08]). Teniendo en cuenta que el objetivo puede rotar respecto al sistema


de referencia LVLH, la regi´on segura debe ser formulada usando un sistema de referencia fijo al


cuerpo del veh´ıculo objetivo (ver figura 4.32). En este sistema de referencia, se pueden definir


la regi´on LOS mediante las ecuaciones y ≥ c x (x − x 0 ), y ≥−c x (x + x 0 ), y ≥ c z (z − z 0 ),


y ≥−c z (z + z 0 ) y y ≥ 0; tal como se muestra en la figura 4.32.


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 141


Figura 4.32: Regi´on LOS.


Las restricciones asociadas a la regi´on LOS, pueden definirse de forma compacta como


A L x Bk ≤ b L, donde









A L =









0 −1 0 0 0 0


c x −1 0 0 0 0


−c x −1 0 0 0 0


0 −1 c z 0 0 0


0 −1 −c z 0 0 0



, (4.91)



T
b L = 0 c x x 0 c x x 0 c z z 0 c z z 0 . (4.92)
� �


y x Bk denota el vector de estados expresado en el sistema de referencia fijo al cuerpo del


objetivo.


Para incluir estas restricciones en el problema, es necesario transformar esta formulaci´on


del sistema fijo en el cuerpo del veh´ıculo objetivo al sistema de referencia LVLH. As´ı, usando


conceptos de geometr´ıa proyectiva (ver [Hart 03]), pueden obtenerse las matrices de restricciones


anteriores en el sistema LVLH.


Usando coordenadas homog´eneas, se pueden escribir las ecuaciones de un conjunto de n planos


de la forma






= 0, (4.93)




π (n×4)









x


y


z


1


142 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


donde cada fila de π, denotada por π i, define un plano. As´ı, los planos que definen la regi´on


LOS pueden ser expresados de la forma









0 −1 0 0


c x −1 0 −c x x 0

−c x −1 0 −c x x 0

0 −1 c z −c z z 0

0 −1 −c z −c z z 0















x


y


z


1






= 0. (4.94)




Se puede demostrar que bajo una transformaci´on proyectiva ˜x [′] = H˜x (donde ˜x denota el


vector de coordenadas homog´eneas de un punto), un plano se transforma de la siguiente mane

ra


π [′] i [=][ π] [i] [H] [T] [,] (4.95)


donde H es la matriz de transformaci´on en coordenadas homog´eneas.


Para el caso de transformaciones eucl´ıdeas (que son las que se est´an considerando en este


caso), se puede reescribir H de la forma



�



H =



R 3×3 t 3×1

0 1×3 1
�



, (4.96)



donde R es una matriz de rotaci´on y t es un vector de traslaci´on.


A modo de ejemplo, si se considera que el veh´ıculo objetivo est´a rotando alrededor del eje


z LV LH con velocidad angular Ω, la matriz de transformaci´on H se define de la siguiente mane

ra






, (4.97)




H =









C Ω S Ω 0 0


−
S Ω C Ω 0 0


0 0 1 0


0 0 0 1



donde C Ω = cos(Ωt) y S Ω = sin(Ωt). De este modo, la transformaci´on de la regi´on LOS al

sistema LVLH se puede calcular de la forma


−S Ω −C Ω 0 0

 



−S Ω −C Ω 0 0







c x C Ω − S Ω −c x S Ω − C Ω 0 −c x x 0


−c x C Ω − S Ω c x S Ω − C Ω 0 −c x x 0


−S Ω −C Ω c x −c x z 0


−S Ω −C Ω c z −c z z 0















x


y


z


1






=0. (4.98)



4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 143


De este modo, las matrices de restricciones asociadas a la regi´on LOS pueden escribirse de la siguiente


manera









A L =









−S Ω −C Ω 0


c x C Ω − S Ω −c x S Ω − C Ω 0


−c x C Ω − S Ω c x S Ω − C Ω 0 Θ 5×3


−S Ω −C Ω c z


−S Ω −C Ω c z



,



T
b L = 0 c x x 0 c x x 0 c z z 0 c z z 0 . (4.99)
� �


N´otese que en esta situaci´on aparece una dependencia temporal en A L y b L .


Tratando ahora las restricciones relacionadas con las se˜nales de control, se va a asumir que se tienen


niveles m´aximos y m´ınimos del empuje de los distintos actuadores, por lo que se puede escribir


u min ≤ u k ≤ u max, (4.100)


n´otese que en este caso u k puede tomar cualquier valor dentro de este intervalo, lo cual implica que las


v´alvulas de los impulsores pueden ser abiertas parcialmente para producir el nivel deseado de empuje


(control PAM).

##### 4.5.2. Predicci´on del estado


El estado en el instante k + j, dado el estado en k y las se˜nales de control y perturbaciones desde el


instante k hasta el instante k + j − 1 se calcula aplicando recursivamente (4.86)



j−1
� A [j][−][i][−][1] δ k+i . (4.101)


i=0



x k+j = A [j] x k +



j−1
� A [j][−][i][−][1] Bu k+i +


i=0



Se define x S (k), u S (k), δ S (k) como la agrupaci´on (“apilando” los vectores unos sobre otros) de N p

estados, se˜nales de control, y perturbaciones, desde k hasta k + N p, donde N p es el horizonte de


predicci´on.


















.







, δ S (k) =




δ k

δ k+1

...


δ k+N p −1






, u S (k) =




u k

u k+1

...


u k+N p −1



x S (k) =









x k+1

x k+2

...


x k+N p


144 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


As´ı, la ecuaci´on (4.101) se puede reescribir como



Ax k + Bu k + δ k


1
A [2] x k + � A [1][−][i] (Bu k+i + δ k+i )

i=0


...


N p −1
A [N] [p] x k + � A [N] [p] [−][1][−][i] (Bu k+i + δ k+i )

i=0






, (4.102)





x S (k) =









o lo que es lo mismo


x S (k) = Fx k + G u u S (k) + G δ δ S, (4.103)


donde G u y G δ son matrices triangulares inferiores (por bloques), cuyos elementos no nulos vienen

dados por (G u ) ij = A [i][−][j] B y (G δ ) ij = A [i][−][j], mientras que la matriz F se define como






. (4.104)




F =









A


A [2]

...


A [N] [p]


##### 4.5.3. Definici´on de la funci´on objetivo

Tomando esperanza matem´atica, se define ˆx k+j|k = E[x k+j ], el valor esperado de x k+j dado x k .

Igualmente ˆx S (k + j|k) = E[x S (k + j)]. Para la formulaci´on del MPC se usa la siguiente funci´on de


coste



N p
�


i=1



J(k) =



N p
� �xˆ [T] k+i|k [R][(][k][ +][ i][)ˆ][x] [k][+][i][|][k] � +

i=1



�u [T] k+i−1 [Id] [3][×][3] [u] [k][+][i][−][1] �, (4.105)



donde la matriz R(k) se define como



�



R(k) = γh(k − k a )



Id 3×3 Θ 3×3
� Θ 3×3 Θ 3×3



. (4.106)



En (4.106), h es la funci´on escal´on, k a es el tiempo de llegada deseado, γ es un escalar grande, y Id 3×3,


Θ 3×3 son respectivamente la matriz identidad y la matriz nula, ambas de dimensiones 3 por 3.


La raz´on por la que se ha seleccionado (4.105) es que se desea llegar al destino en el instante k a

(permaneciendo ah´ı), minimizando al mismo tiempo el esfuerzo de control, de manera que no importa


la trayectoria seguida para alcanzar el rendezvous siempre que se cumplan las restricciones.


Usando (4.103), y teniendo en cuenta E[δ(k + i)] = δ [¯], la ecuaci´on (4.105) se puede reescribir co

mo


J(k) = (G u u S (k) + Fx k + G δ δ [¯] S ) [T] R S (G u u S (k) + Fx k + G δ δ [¯] S )


+u S [T] Q S u S, (4.107)


donde δ [¯] S es un vector pila con δ [¯] repetido N p veces, Q S = Id 6N p ×6N p y R S es una matriz diagonal


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 145


por bloques, definida de la siguiente forma



R S =









R(k + 1)

...



R(k + N p )





 . (4.108)



Usando la notaci´on desarrollada y las restricciones antes formuladas, las ecuaciones de las restriccio

nes LOS para el estado se pueden escribir como


A c x S ≤ b c, (4.109)


donde A c y b c vienen dadas por



A c =









A L (k + 1)

...



A L (k + N p )






,




T
b c = b L (k + 1)   - · · b L (k + N p ) . (4.110)
� �


Igualmente, mediante (4.103), se pueden reformular las restricciones LOS de la siguiente forma


A c G u u S ≤ b c − A c Fx k − A c G δ δ S, (4.111)


y de la misma forma es posible escribir (4.100) como


u min ≤ u S ≤ u max . (4.112)

##### 4.5.4. C´alculo de las se˜nales de control


Para calcular la se˜nal de control en el instante k, se busca el valor de la se˜nal de control que minimiza


la funci´on de coste en el horizonte de predicci´on, satisfaciendo las restricciones. Esto es


m´ın J(x k, u S, δ [¯] S ), (4.113)
u S


s.a. A c G u u S ≤ b c − A c Fx k − A c G δ δ S ∀δ S,


u min ≤ u S ≤ u max .


Puesto que la funci´on de coste es cuadr´atica y las restricciones son lineales, si las perturbaciones


futuras fueran conocidas (por ejemplo, si fueran cero) entonces (4.113) se puede resolver f´acilmente. En


tal caso u(k) se fija como las primeras tres coordenadas de u S, y se repite el c´alculo en cada instante

de tiempo. Este es el concepto de horizonte deslizante. [´]


No obstante si las perturbaciones son desconocidas es necesario modificar (4.113), como se explicar´a


en la secci´on siguiente.


146 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]

##### 4.5.5. Satisfacci´on robusta de las restricciones


Para eliminar las perturbaciones de (4.111), se va a acotar el t´ermino −A c G δ δ S, garantizando as´ı


la satisfacci´on de las restricciones en presencia de perturbaciones.


En [Gavi 09] se propuso un m´etodo para acotar −A c G δ δ S si se suponen conocidos los valores


m´aximos y m´ınimos de las componentes de las perturbaciones, de manera que las componentes de las


perturbaciones satisfacen (δ x ) m´ın ≤ δ x ≤ (δ x ) m´ax . Esto implica que las perturbaciones est´an contenidas


en un politopo descrito por la desigualdad A δ δ S ≤ c δ .


As´ı, es posible eliminar las perturbaciones de (4.111) si se sustituye el t´ermino −A c G δ δ S por una


cota superior, esto es


A c G u u S ≤ b c − A c Fx k − A c G δ δ S


≤ b c − A c Fx k + b δ (k), (4.114)


donde b δ (k) es un vector columna, de manera que cada una de sus componentes (b δ (k)) i se define de


la siguiente manera


(b δ (k)) i = m´ın δ S a i δ S, (4.115)


s.a. A δ δ S ≤ c δ,


donde a i es la i´esima fila de la matriz −A c G δ . N´otese que la funci´on objetivo de este problema es


lineal, y que la regi´on factible est´a contenida en un politopo, por lo que la minimizaci´on puede ser


realizada f´acilmente.


En la ecuaci´on (4.114) se describen las restricciones del problema calculadas para el peor caso


posible de las perturbaciones. As´ı, el cumplimiento de (4.114) garantizar´a que las restricciones reales


del problema (4.109) se cumplen para cualquier valor posible de las perturbaciones (dentro de los


l´ımites considerados).


El problema de este m´etodo de satisfacci´on robusta de las restricciones es que requiere un cono

cimiento preciso de sus cotas, lo cual no tiene por qu´e ser siempre posible. De este modo, se va a


proponer un m´etodo alternativo que evita el c´alculo de estas cotas.


Si se modelan las perturbaciones como un vector aleatorio, la desigualdad b δ (k) ≤−A c G δ δ S s´olo


podr´a ser satisfecha con cierto valor de probabilidad. Este valor deber´a ser cercando a la unidad, lo


cual permitir´ıa el cumplimiento de las restricciones del problema para casi todas las perturbaciones


posibles.


Asumiendo que las perturbaciones tienen una distribuci´on normal (δ ∼ N 6 (δ [¯], Σ)), y que su media

(δ [¯] ) y matriz de covarianza (Σ) con conocidas, es posible escribir (ver referencia [Renc 98])


δ ∼ N 6 (δ [¯], Σ) ⇒ �δ − δ [¯] � T Σ −1 �δ − δ [¯] � ∼ χ [2] (6), (4.116)


donde χ [2] (6) es una distribuci´on de probabilidad chi-cuadrado con 6 grados de libertad.


Si las propiedades estad´ısticas de las perturbaciones son invariantes en el tiempo, la ecuaci´on (4.116)


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 147


es v´alida para las perturbaciones en todos los instantes k + j para j = 0, . . ., N p − 1


T −1
�δ k+j − δ [¯] � Σ �δ k+j − δ [¯] � ∼ χ [2] (6),


j = 0, . . ., N p − 1. (4.117)


De este modo, hallando α para la ecuaci´on


P �χ [2] (6) ≤ α� = p, (4.118)


se garantiza con probabilidad p que


�δ k+j − δ [¯] � T Σ −1 �δ k+j − δ [¯] � ≤ α. (4.119)


Se tiene entonces que p es un par´ametro de dise˜no del controlador, cuyo valor deber´a ser cercano a la


unidad.


Dividiendo la desigualdad por α, se puede determinar b δ (k) resolviendo el siguiente problema de


minimizaci´on para cada fila de A c G δ


(b δ (k)) i = m´ın δ S a i δ S, (4.120)


T −1
s.a. �δ k+j − δ [¯] � (αΣ) �δ k+j − δ [¯] � ≤ 1,


j = 0, . . ., N p − 1,


donde a i y (b δ (k)) i son la i´esima fila de la matriz −A c G δ y del vector b δ (k), respectivamente.


Separando el vector pila δ S en cada una de sus componentes δ k hasta δ k+N p −1, es posible escribir

a i δ S = [�] j [N] =0 [p] [−][1] a ij δ k+j . De este modo, el problema de minimizaci´on queda como sigue


(b δ (k)) i = m´ın δ k+j � Nj=0 p −1 a ij δ k+j, (4.121)

T −1
s.a. �δ k+j − δ [¯] � (αΣ) �δ k+j − δ [¯] � ≤ 1,


j = 0, . . ., N p − 1.


1
Haciendo z(j) = H 2 [�] δ k+j − δ [¯] �, donde H = (αΣ) [−][1], se puede reescribir (4.121) como



(b δ ) i = m´ın z(j)



N p −1
�

j=0



a ij H [−] 2 [1] z(j) + a ij δ [¯], (4.122)
� �



s.a. z(j) [T] z(j) ≤ 1, j = 0, . . ., N p − 1,



o bien



a ij H [−] 2 [1] z(j) + a ij δ [¯],
� �

�



(b δ ) i =



N p −1
�

j=0



m´ın
� z(j)



s.a. z(j) [T] z(j) ≤ 1, (4.123)


j = 0, . . ., N p − 1.


148 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


El problema (4.123) se puede resolver expl´ıcitamente, alcanz´andose el m´ınimo en



H [−] 2 [1]
z [∗] (j) = −



H [−] 2 a [T]

ij


a ij H [−][1]

�



. (4.124)
a H [−][1] a [T]
ij ij



Sustituyendo en (4.123) las filas del vector b δ (k) quedan



(b δ (k)) i =



N p −1
�



−

� �

j=0



a ij H [−][1] a [T] ij [+][ a] [ij] [δ][¯][.] (4.125)



Una vez que se ha determinado el vector b δ (k) (usando la ecuaci´on (4.125)), se puede calcular la


se˜nal de control en el instante k de la siguiente forma:


m´ın J(x k, u S, δ [¯] S ), (4.126)
u S

sujeto a: A c G u u S ≤ b c − A c Fx k + b δ (k),


u min ≤ u S ≤ u max,


donde ahora todos los t´erminos son conocidos, excepto el vector de se˜nales de control que se obtendr´a


al resolver el problema.

##### 4.5.6. Estimador en l´ınea de perturbaciones


El m´etodo de satisfacci´on robusta de las restricciones que se ha presentado requiere el conocimiento de


ciertas propiedades estad´ısticas de las perturbaciones. Sin embargo, es frecuente que las perturbaciones


sean totalmente desconocidas y por tanto hay que obtener sus propiedades en l´ınea.


Para ello, se parte de la hip´otesis de que las perturbaciones est´an distribuidas seg´un una normal de

media δ [¯] y matriz de covarianzas Σ, es decir, δ ∼ N 6 (δ [¯], Σ).


En cada instante k, se estiman δ [¯] y Σ teniendo en cuenta las perturbaciones pasadas, que se pueden


calcular de forma exacta a posteriori usando


δ i = x i+1 − Ax i − Bu i, (4.127)


para i = 1, ..., k − 1.


Sean δ [ˆ] k y Σ [ˆ] k las estimaciones de δ [¯] y Σ en el instante k, basadas en las perturbaciones hasta el

instante k − 1. Estas vienen dadas por [´]


k−1

ˆ
δ k = �� i=0ik=0−1 [e] [−] [e] [−][λ][λ][(][k][(][−][k][−][i][)][i] [δ] [)] [,] [i] (4.128)



ˆ
Σ k =



� ik=0−1 [e] [−][λ][(][k][−][i][)] [ �] δ i − δ [ˆ] k δ i − δ [ˆ] k T
�� �

� ik=0−1 [e] [−][λ][(][k][−][i][)], (4.129)



donde se ha usado un coeficiente (“peso”) e [λi] para ponderar la perturbaci´on en el instante i, δ i ; siendo


el par´ametro λ > 0 un “factor de olvido”. La ponderaci´on se realiza para tener en cuenta la posibilidad


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 149


de que las propiedades de las perturbaciones cambien con el tiempo, es decir, que sean procesos


estoc´asticos; el factor de olvido permite descartar valores remotos de las perturbaciones (que ya no


tienen efecto en las perturbaciones actuales) y enfatizar los valores recientes.


Sea γ k = [�] i [k] =0 [−][1] [e] [−][λ][(][k][−][i][)] [. Usando la suma de la progresi´on geom´etrica,]


1 − e [−][λk] [�]
γ k = [e] [−][λ] [ �] . (4.130)

1 − e [−][λ]


se pueden definir f´ormulas recursivas para (4.128)–(4.129) como sigue



ˆ e [−][λ]
δ k =

γ k

ˆ e [−][λ]
Σ k =

γ k



γ k−1 δ [ˆ] k−1 + δ k−1, (4.131)
� �


T [�]
γ k−1 Σ [ˆ] k−1 + δ k−1 − δ [ˆ] k δ k−1 − δ [ˆ] k, (4.132)
� �� �
�



con δ [ˆ] 0 = 0, Σ [ˆ] 0 = 0.


Estas f´ormulas permiten ahorrar capacidad de almacenamiento, y s´olo requieren almacenar las ´ulti

mas estimaciones de media y covarianza.


Una vez que se conoce la media y la covarianza, se puede llevar a cabo el proceso de satisfacci´on


robusta de las perturbaciones de la secci´on anterior.

##### 4.5.7. Resultados de simulaci´on


Entrando en el modelo de simulaci´on, lo primero que hay que mencionar es que aunque el controlador


se haya formulado a partir de las ecuaciones lineales HCW, en todas las simulaciones se han hecho


considerando las ecuaciones no lineales del movimiento relativo (4.85).


Adem´as, como se ver´a m´as adelante, en algunas simulaciones se ha ensayado el controlador en


situaciones en las que el veh´ıculo objetivo tiene una ´orbita el´ıptica, de forma que el modelo (4.85)


no es aplicable. Para simular esta situaci´on, se han modelado por separado los movimientos de los


dos veh´ıculos usando las ecuaciones generales de la ´orbita kepleriana (ver [Wie 98]), obteniendo las


coordenadas del movimiento relativo como diferencia de las posiciones de los veh´ıculos calculadas


separadamente.


Para aumentar el realismo de la simulaci´on, se ha tenido en cuenta que los impulsores del veh´ıculo


no son sistemas perfectos capaces de producir exactamente el empuje deseado. As´ı, se ha considerado

T
que el empuje real u real = u x u y u z viene dado por
� �


u real = T(δθ) (u + δ 1 ), (4.133)


donde u es el empuje calculado por la ley de control, δ 1 es un vector de variables aleatorias y T(δθ)


es una matriz de rotaci´on, cuyos ´angulos est´an contenidos en el vector δθ (se considerar´an ´angulos


peque˜nos).


De este modo, se est´an introduciendo en el sistema unas perturbaciones del tipo δ =


150 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


B ((T(δθ) − Id) u + T(δθ)δ 1 ), que como se puede ver, no son estrictamente perturbaciones aditi

vas.


Este esquema de perturbaciones pretende modelar varios aspectos f´ısicos. En primer lugar, hay que


tener en cuenta que el control de actitud del veh´ıculo perseguidor no es perfecto, por lo que los errores


de alineaci´on hacen que no se obtengan las componentes de la fuerza deseadas en el sistema LVLH


(recu´erdese que los actuadores est´an fijos en el veh´ıculo, y por lo tanto participan de su movimiento de


rotaci´on). Por otra parte, con el t´ermino δ 1 se pretende modelar las variaciones en el nivel de empuje


que pueden sufrir los impulsores.


Durante las simulaciones, las variables δ 1 y δθ se considerar´an normalmente distribuidas, con media


y varianza dadas.


Entrando en los resultados de simulaci´on, en primer lugar se va ver el efecto que tendr´ıan las per

turbaciones del sistema en un controlador predictivo convencional (sin considerar la estrategia de


satisfacci´on robusta de las restricciones), el cual viene dado por el problema (4.113), suponiendo nulo


el vector de perturbaciones.


De este modo, se van a ensayar dos casos. En primer lugar se considerar´a una situaci´on ideal, en la


que las perturbaciones del sistema son nulas. A continuaci´on se ensayar´a el mismo controlador en un


escenario con los siguientes valores de las perturbaciones:


¯
δ 1 : δ i = 5 · 10 [−][5], [√] Σ ii = 1 · 10 [−][5], (4.134)


¯
δθ : δ i = 0,0436, [√] Σ ii = 0,0436. (4.135)


El resultado de esta comparaci´on puede verse en la figura 4.33. Se aprecia como en el caso ideal, el


controlador predictivo convencional es capaz de llevar a cabo la maniobra. Sin embargo, al introducir


perturbaciones en el sistema, este controlador no es capaz de compensarlas, y se acaban violando las


restricciones asociadas a la l´ınea de visi´on del problema (denotadas por las l´ıneas rojas). Esto justifica


el empleo de una estrategia de control robusta para esta maniobra.


Considerando ahora el controlador robusto de la secci´on 4.5.5, en la figura 4.34 se muestra una


maniobra de rendezvous en presencia de perturbaciones. Se puede ver en la imagen de la izquierda como


el veh´ıculo perseguidor permanece en todo momento en la zona segura, cumpliendo as´ı las restricciones


del problema. Por otra parte, en la imagen de la derecha se pueden ver las se˜nales de control calculadas


(l´ınea continua), y las se˜nales de control reales, obtenidas al considerar las perturbaciones (las cuales


se representan con l´ıneas punteadas). Se puede apreciar que las perturbaciones consideradas tienen un


notable sesgo y desviaci´on t´ıpica, pese a lo cual el sistema de guiado desarrollado aqu´ı es capaz de


ejecutar la maniobra.


Por otra parte, en la figura 4.35 aparece reflejada la evoluci´on temporal del vector de estados du

rante esta maniobra. Se puede constatar como el controlador predictivo es capaz de llevar a cabo el


rendezvous en el tiempo deseado, tras lo cual mantiene al veh´ıculo en torno a la posici´on de atraque


a pesar de las perturbaciones.


Teniendo en cuenta que las perturbaciones introducidas en el sistema son variables aleatorias, resulta


interesante realizar un an´alisis de Monte Carlo para tener m´as garant´ıas de que el sistema de guiado


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 151


Trayectoria en el plano XY


20



15


10


5











0

|icial|Col2|
|---|---|
||MPC no robusto.<br>Simulación con<br>~~perturbaciones~~|
|robusto.<br>ón sin<br>|Violación<br>restriccion|
|~~iones~~|Zona prohibida|
|ing||
|||



−5 0 5 10 15 20

x [m]


Figura 4.33: Controlador predictivo no robusto en una simulaci´on sin perturbaciones (l´ınea continua) y con perturbaciones (l´ınea discontinua). Para una mayor claridad en la representaci´on,
s´olo se muestra el movimiento en el plano XY del sistema de referencias LVLH.



Trayectoria 3D del vehículo perseguidor



Empuje

0.2


0


−0.2
prohibida 0 500 1000 1500 2000 2500 3000 3500


0.2


0


−0.2
0 500 1000 1500 2000 2500 3000 3500


0.05



20


15


10


5


0


−5


−10


−15


−20















0


−0.05
0 500 1000 1500 2000 2500 3000 3500

Tiempo [s]









−20



60



y [m]



x [m]



Figura 4.34: Controlador robusto en presencia de perturbaciones (δ 1 : δ [¯] = [0,2592 0,8065 −
0,0533] · 10 [−][4], [√] Σ ii = 1 · 10 [−][5] ; δθ : δ [¯] i = 0,0436, [√] Σ ii = 0,0436). Se han considerado los
siguientes par´ametros del controlador: N p = 60, γ = 1000, k a = 60, p = 0,95, λ = 0,23. En la
imagen de la derecha, la se˜nal de control calculada se representa con l´ınea continua, mientras
que la l´ınea discontinua representa la se˜nal de control real.


152 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


Tiempo de llegada


5


0


−5

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|
|---|---|---|---|---|---|---|---|---|
||||||||||
||||||||||
||||||||||
||||||||||



0 500 1000 1500 2000 2500 3000 3500


50


0


−50

0 500 1000 1500 2000 2500 3000 3500


5


0


−5
0 500 1000 1500 2000 2500 3000 3500


0.01


0


−0.01


0 500 1000 1500 2000 2500 3000 3500


0.04

0.02

0


−0.02

−0.04
0 500 1000 1500 2000 2500 3000 3500


x 10 −3
5


0


−5
0 500 1000 1500 2000 2500 3000 3500

t [s]


Figura 4.35: Evoluci´on temporal de las variables de estado durante el rendezvous.


propuesto permite llevar a cabo la misi´on con m´ınima probabilidad de violaci´on de las restricciones.


As´ı, se han realizado 1220 simulaciones, considerando tanto el controlador robusto como la versi´on


no robusta (usando exactamente las mismas perturbaciones en ambos casos). Estas simulaciones se


llevaron a cabo con los siguientes par´ametros N p = 60, γ = 1000, k a = 60, p = 0,975, λ = 0,1 y


T = 40 s.


En cuanto a las perturbaciones, se ha comprobado que el par´ametro que tienen mayor influencia en

el cumplimiento satisfactorio de la misi´on es el sesgo de δ [¯] 1 . De este modo, el an´alisis de Monte Carlo se

ha realizado seleccionando el valor de la media de δ [¯] 1 en el intervalo δ [¯] i ∈ [−0,05u max, 0,05u max ] m/s


(con probabilidad constante). Por otra parte, la desviaci´on t´ıpica de esta variable se ha fijado en
√Σ ii = 0,01u max . Por ´ultimo, se han fijado los mismos valores de las propiedades estad´ısticas de δθ


que se usaron en la figura 4.34.


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 153


El resultado de este an´alisis puede verse en la tabla 4.1. Se aprecia la enorme ventaja que supone


usar el controlador con satisfacci´on robusta de las restricciones, ya que se obtiene el 100 % de ´exito


en todos los escenarios simulados, guiando al veh´ıculo perseguidor a una distancia final del objetivo


inferior a 20 cent´ımetros (n´otese que en la tabla 4.1, d denota la distancia al objetivo en el tiempo de


llegada deseado).


Por otra parte, puede verse como el controlador no robusto s´olo alcanza el rendezvous sin violar


las restricciones en el 40.9 % de las simulaciones, con un coste medio de misi´on sensiblemente mayor.


MPC no MPC

robusto robusto

Violaci´on de restricciones 59 % 0 %
d ≤ 0,2 m 19 % 100 %
0,2 m ≤ d ≤ 0,5 m 22 % 0 %
0,5 m ≤ d 0 % 0 %
Coste medio (m/s) de las misiones 0.2444 0.2039
satisfactorias


Cuadro 4.1: Resumen de los resultados obtenidos tras una bater´ıas de 1220 simulaciones consi
derando distintos valores de las propiedades estad´ısticas de las perturbaciones. d representa la
distancia al objetivo en el momento deseado de llegada.


Atendiendo al coste de la misi´on, se puede ver que el controlador robusto permite adem´as una


mayor eficiencia durante el rendezvous. As´ı, a la izquierda de la figura 4.36 se representa el coste


total obtenido en cada una de las simulaciones sin violaci´on de restricciones (considerando tanto del


controlador robusto como el no robusto), frente a la norma L 1 de la media del vector de perturbaciones
δ¯ 1 . Se puede comprobar como en general el coste va aumentando a medida que son m´as intensas las


perturbaciones (el controlador debe sobreponerse a ellas), pero en la gran mayor´ıa de los casos el coste


de misi´on con el controlador robusto es inferior al no robusto. As´ı, en el lado derecho de la figura se


puede ver el coste diferencial de cada misi´on usando ambos controladores (no robusto menos robusto),


constat´andose que en la mayor´ıa de las situaciones este balance es favorable al controlador robusto (es


decir, positivo).


Finalmente, se va a simular la maniobra de rendezvous el caso en el que el veh´ıculo objetivo describe


una ´orbita de excentricidad e, usando las estrategias de control predictivo mostradas anteriormente


(usando tanto la versi´on robusta como la no robusta), y sin considerar las perturbaciones asociadas


a los actuadores. As´ı, en este caso las perturbaciones vendr´an dadas por la din´amica no modelada


asociada a la ´orbita el´ıptica del veh´ıculo objetivo.


El resultado de este an´alisis puede verse en la figura 4.37, de manera que la imagen de la derecha


muestra la trayectoria seguida por el veh´ıculo haciendo uso del controlador no robusto, mientras que


a la derecha se muestra el caso robusto. Se puede apreciar como la din´amica no modelada introduce


suficientes perturbaciones como para que el controlador no robusto viole las restricciones impuestas, lo


cual no ocurre si se usa la versi´on robusta del controlador mostrada aqu´ı (pese a que se ha formulado


considerando nula la excentricidad de la ´orbita del veh´ıculo objetivo).


154 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]



0.45


0.4


0.35


0.3


0.25


0.2


0.15


0.1


0.05

0 0.5 1 1.5



0.12


0.1


0.08


0.06


0.04


0.02


0


−0.02


−0.04

0 0.5 1 1.5



| δ 1 |



x 10 −4



x 10 −4



| δ 1 | 1 [m/s]



Figura 4.36: Evoluci´on del coste de la misi´on obtenido en las distintas simulaciones, representado
frente a la norma L 1 del vector de perturbaciones δ [¯] 1 .







e�=�0.25





|Punto Incial<br>0.<br>0<br>0<br>0<br>Restricción<br>Docking|Col2|Col3|Col4|Col5|Col6|
|---|---|---|---|---|---|
|Docking<br>0.<br>~~0~~<br>~~0~~<br><br>~~0~~<br>**Punto Incial**<br>~~**Restricción**~~|**Punto Incial**|**Punto Incial**|**Punto Incial**||e = 0.2<br>e = 0.2|
|Docking<br>0.<br>~~0~~<br>~~0~~<br><br>~~0~~<br>**Punto Incial**<br>~~**Restricción**~~|||0.<br>~~0~~|e = 0.05<br>~~e = 0.1~~<br>25<br>~~2~~||
|Docking<br>0.<br>~~0~~<br>~~0~~<br><br>~~0~~<br>**Punto Incial**<br>~~**Restricción**~~||||e = 0.15<br><br><br>.15<br>0.1<br>~~.05~~||
|Docking<br>0.<br>~~0~~<br>~~0~~<br><br>~~0~~<br>**Punto Incial**<br>~~**Restricción**~~|||~~0~~<br><br>~~0~~|~~0~~<br><br>~~0~~|~~0~~<br><br>~~0~~|
|Docking<br>0.<br>~~0~~<br>~~0~~<br><br>~~0~~<br>**Punto Incial**<br>~~**Restricción**~~|||~~**Restricción**~~|||
|Docking<br>0.<br>~~0~~<br>~~0~~<br><br>~~0~~<br>**Punto Incial**<br>~~**Restricción**~~|Docking|Docking|Docking|||
|Docking<br>0.<br>~~0~~<br>~~0~~<br><br>~~0~~<br>**Punto Incial**<br>~~**Restricción**~~|Docking|Docking|Docking|~~**Zona prohibid**~~||


x�[m]




|Docking|Col2|Col3|Col4|
|---|---|---|---|
|Docking||||
|Docking||||
|Docking||||
|Docking||||
|Docking||||
|Docking||||
|Docking||||
|Docking|Docking|Docking|Docking|



x�[m]



Figura 4.37: Maniobra de rendezvous en torno a un veh´ıculo objetivo describiendo una ´orbita el´ıptica de excentricidad e, considerando el controlador robusto (derecha) y no robusto
(izquierda). Los par´ametros del controlador son N p = 60, γ = 1000, k a = 60 y T = 45 s.

##### 4.5.8. Extensi´on del MPC a sistemas con no linealidades en los t´er- minos de control


En esta secci´on se va a proponer un algoritmo que permite el uso de t´ecnicas de control predictivo


en sistemas con no linealidades asociadas a las se˜nales de control. En el contexto del rendezvous de


veh´ıculos espaciales, se va a describir la aplicaci´on de este m´etodo a un problema de planificaci´on de


una maniobra de rendezvous, en la que el veh´ıculo perseguidor dispone de actuadores PWM (en lugar


de los impulsores PAM considerados anteriormente).


Como se ha mencionado en la introducci´on, el problema de usar este tipo de motores es que las


ecuaciones que describen el movimiento relativo pasan a ser no lineales (concretamente aparecen


no linealidades en los t´erminos asociados al control), de manera que el control predictivo planteado


anteriormente no puede ser empleado directamente, ya que (4.126) se transformar´ıa en un problema


de optimizaci´on no lineal, dif´ıcil de resolver en l´ınea.


Lo que se va a hacer aqu´ı es proponer un algoritmo que permita emplear t´ecnicas de control predictivo


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 155


para resolver el problema, el cual se basa en una linealizaci´on de las ecuaciones del movimiento en


torno a una secuencia de se˜nales de control de referencia (calculada de manera que est´e cercana a


una posible soluci´on del problema). De este modo, se pueden calcular las variaciones de las se˜nales


de control respecto de la referencia haciendo uso de un problema de optimizaci´on lineal similar a


(4.126). Calculada la nueva secuencia de se˜nales de control, se puede volver a linealizar el problema,


estableciendo as´ı un proceso iterativo que permita calcular la secuencia de se˜nales de control final que


lleve a cabo la maniobra de forma eficiente y satisfaciendo las restricciones impuestas.


La clave del procedimiento descrito aqu´ı es que la linealizaci´on del problema se puede escribir de


forma expl´ıcita, requiriendo una m´ınima demanda computacional, por lo que el proceso iterativo puede


ser llevado a cabo con rapidez. Adem´as, hay que tener en cuenta que cada paso de iteraci´on genera


una soluci´on factible (aunque no tiene por qu´e ser ´optima), por lo que en caso de llegar al tiempo


l´ımite de c´alculo sin haber llegado a la soluci´on final, se puede interrumpir el proceso e implementar


la ´ultima soluci´on factible calculada.


4.5.8.1. Modelo del veh´ıculo con impulsores PWM


A continuaci´on se van a desarrollar las ecuaciones del movimiento relativo entre el veh´ıculo objetivo


y el perseguidor, estando ´este controlado por actuadores PWM. Como se ha mencionado antes, estos


actuadores s´olo pueden producir dos valores de empuje, de manera que cuando est´an activos producen

el impulso m´aximo (u max ), mientras que el empuje es cero cuando se desactivan. Unicamente se puede [´]


controlar el tiempo que est´a activo cada actuador.


Por otra parte, se va a considerar que por cada eje del veh´ıculo se tienen dos actuadores con orien
taciones opuestas, de manera que se puede producir empuje en ambos sentidos. Se denotar´a por u [+] i [y]


u [−] i [al empuje ejercido por los actuadores del eje][ i][ en la direcci´on positiva y negativa, respectivamente.]


Adem´as, tambi´en se va a considerar que cada impulsor s´olo puede ser accionado una vez durante cada


tiempo de muestreo.


De este modo, la se˜nal de control PWM en cada intervalo k puede ser definida mediante dos nuevas

variables de control para cada par de impulsores (de cada eje): el ancho de pulso κ [+] i [(][k][) y el tiempo]

de inicio del pulso τ i [+] [(][k][), del actuador orientado en sentido positivo del eje][ i][; y similarmente][ κ] [−] i [(][k][) y]


τ [−]
i [(][k][) para el actuador negativo del eje][ i][. As´ı, para][ t][ ∈] [[][kT,][ (][k][ + 1)][T] [], tiene]



u [+] i [(][t][) =]














0, t ∈ �kT, kT + τ i [+] [(][k][)] �,

u [+] i max [,] t ∈ �kT + τ i [+] [(][k][)][, kT][ +][ τ] [ +] i [(][k][) +][ κ] [+] i [(][k][)] �,

0, t ∈ �kT + τ i [+] [(][k][) +][ κ] [+] i [(][k][)][,][ (][k][ + 1)][T] �,



(4.136)



lo cual puede ser escrito de la misma forma para los actuadores orientados en sentido negativo. Adem´as,

las nuevas variables de control deben verificar κ [+] i [(][k][)][ >][ 0,][ τ] [ +] i [(][k][)][ >][ 0 y][ τ] [ +] i [(][k][) +][ κ] [+] i [(][k][)][ < T] [, ya que de]


lo contrario el pulso se desbordar´ıa al siguiente intervalo de tiempo.


Definiendo el vector de control PWM como u P (k)


u P (k) = τ 1 [+] κ [+] 1 τ 1 [−] κ [−] 1 τ 2 [+] κ [+] 2 τ 2 [−] κ [−] 2 τ 3 [+] κ [+] 3 τ 3 [−] κ [−] 3, (4.137)
� �


156 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


donde se entiende que τ i [±] y κ [±] i [son las variables que definen el pulso de los actuadores del eje][ i][ en el]


instante k.


Por otra parte, hay que tener en cuenta que el modelo linealizado HCW sigue siendo aplicable (ya


que ´unicamente requiere que la ´orbita del objetivo se circular, y que la distancia relativa sea peque˜na),


sin embargo, la discretizaci´on mostrada anteriormente ya no es v´alida, ya que se basaba en considerar


que el impulso de los motores era constante durante cada intervalo de tiempo T .


De este modo, se puede ver que las ecuaci´on de evoluci´on del sistema se puede escribir en el caso de


actuadores PWM de la siguiente manera.


x(k + 1) = Ax(k) + B P W M (u P (k))u max, (4.138)


donde



A T −τ 1 + [(][k][)][−][κ] [+] 1 [(][k][)] [b] κ [1] [+] 1 [(][k][)]
A T −τ 1 − [(][k][)][−][κ] [−] 1 [(][k][)] [b] κ [1] [−] 1 [(][k][)]
A T −τ 2 + [(][k][)][−][κ] [+] 2 [(][k][)] [b] κ [2] [+] 2 [(][k][)]
A T −τ 2 − [(][k][)][−][κ] 2 [−] [(][k][)] [b] κ [2] [−] 2 [(][k][)]
A T −τ 3 + [(][k][)][−][κ] [+] 3 [(][k][)] [b] κ [3] [+] 3 [(][k][)]
A T −τ 3 − [(][k][)][−][κ] [−] 3 [(][k][)] [b] κ [3] [−] 3 [(][k][)]



 T





u [+] 1 max

−u [−] 1 max
u [+] 2 max

−u [−]
2 max
u [+]
3 max

−u [−]
3 max









B P W M (u P (k)) =









, u max =









, (4.139)



donde las matrices vienen b [i] t [definidas por]



0


0


1−C

n [2]

0


0


S

n









2nt−2S









n [2]
− [3][t] [2]




[t]

2 [+ 4] [1] n [−] [2] [C]













, b [3] t [=]



, (4.140)



b [1] t [=]









1−C

n [2]
2(S−nt)

n [2]

0


S

n
2(C−1)


n

0



, b [2] t [=]









2 [1][−][C]

n
−3t + 4 [S]

n

0



n [2]

0









donde ahora se ha definido S = sin nt y C = cos nt. N´otese que estos vectores se corresponden con


las columnas de la matriz B mostrada en (4.90), sustituyendo el tiempo de muestreo T por un tiempo


gen´erico t.


Se puede ver como el modelo del problema (4.138) es ahora no lineal en las variables PWM


u P (k).


Formulaci´on compacta


Al igual que se hizo con el controlador PAM, se puede establecer una formulaci´on compacta para


escribir la predicci´on del vector de estados a lo largo del horizonte de predicci´on. As´ı, de forma an´aloga


a (4.103), se puede escribir


x S = Fx 0 + G PWM (u P S )u max S, (4.141)


donde u P S es un vector pila con todas las se˜nales PWM, y G PWM es una matriz diagonal inferior por


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 157


bloques, con sus elementos no nulos definidos de la forma (G PWM (u P S )) ij = A [i][−][j] B P W M (u P (j − 1)),


y el vector constante u max S es


























u max S =









u max

u max

...


u max



N veces. (4.142)



Restricciones del problema


Se van a considerar las mismas restricciones al vector de estados que se mostraron en la secci´on


4.5.1.1, esto es, se supone que el veh´ıculo perseguidor debe permanecer en todo momento en una


regi´on LOS que evite la colisi´on con el objetivo.


Por otra parte, se va a establecer una restricci´on adicional que obligue al veh´ıculo a llegar al punto


de atraque en el tiempo deseado, esto es x(N p ) = 0. As´ı, definiendo A eq como



A =
eq









0

...



0



Id 6×6






, (4.143)




se puede escribir la siguiente restricci´on de igualdad


A eq x S = 0. (4.144)


Respecto a las se˜nales de control PWM, las restricciones que se imponen ahora son:


S´olo puede existir un impulso de cada actuador por intervalo de tiempo de control.


La duraci´on del impulso no puede ser superior al tiempo de muestreo T .


esto se traduce en


κ [±] i [(][k][)][ >][ 0][,] (4.145)

τ i [±] [(][k][)][ >][ 0][,] (4.146)

τ i [±] [(][k][) +][ κ] [±] i [(][k][)][ < T.] (4.147)


Objetivo de optimizaci´on


En este caso, el objetivo del problema de optimizaci´on va a ser minimizar el tiempo total que los


actuadores permanecen activos, lo cual se relaciona directamente con el consumo de propulsante. As´ı,


158 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


se puede escribir la siguiente funci´on objetivo



J P W M =



N p
�

k=0



3
�


i=1



�u [+] i max [κ] i [+] [(][k][) +][ u] [−] i max [τ] [ −] i [(][k][)] � . (4.148)



4.5.8.2. C´alculo de la secuencia de se˜nales de control PWM


Teniendo en cuenta que las ecuaciones HCW para el caso PWM son no lineales en las se˜nales de


control, la optimizaci´on de (4.148) implicar´ıa la resoluci´on de un problema de optimizaci´on no lineal.


Esto dificultar´ıa la posible implementaci´on pr´actica del controlador resultante, ya que el problema


ser´ıa dif´ıcil de resolver y requerir´ıa una importante carga computacional.


De esta forma, para encontrar una secuencia de se˜nales de control ´optima, sin tener que recurrir a


algoritmos convencionales de optimizaci´on no lineal, se propone la siguiente estrategia:


Paso 1. En primer lugar, se resuelve el problema considerando que el veh´ıculo perseguidor dispone de


actuadores PAM, lo cual puede hacerse usando los m´etodos basados en control predictivo mostrados


en la secci´on anterior.


Paso 2. Se usa un filtro PAM/PWM para convertir la se˜nal de control PAM obtenida en el paso


anterior a una secuencia de se˜nales PWM, de manera que el efecto producido en el veh´ıculo por


ambas se˜nales de control sea lo m´as parecido posible.


Paso 3. Se linealizan las ecuaciones del sistema (4.141) en torno a la secuencia de se˜nales de control


obtenida al aplicar el filtro del paso anterior. De este modo, el problema de optimizaci´on pasa


a ser lineal, lo que permite que pueda ser resuelto f´acilmente, dando como resultado una mejor


aproximaci´on a la soluci´on real del problema.


Paso 4. Se repite la linealizaci´on el paso anterior en torno a la nueva secuencia de se˜nales de control


calculada, optimizando de nuevo para mejorar la soluci´on obtenida. Se realiza iterativamente este


proceso hasta que se produzca la convergencia de la soluci´on final.


A continuaci´on, se pasa a describir detalladamente cada uno de los pasos anteriores:


C´alculo de las se˜nales de control PAM


Considerando que el veh´ıculo dispone de actuadores PAM, se pueden aplicar los m´etodos mostrados


en la secci´on anterior para encontrar la secuencia de controles PAM inicial. Concretamente, para el


caso de planificaci´on que se est´a tratando aqu´ı, esta secuencia puede obtenerse resolviendo el siguiente


problema de optimizaci´on


m´ın J P AM (u S ) (4.149)
u S

sujeto a: A c Gu S ≤ b c − A c Fx 0


A eq Gu S = −A eq Fx 0


u min ≤ u S ≤ u max .


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 159


N´otese que tanto la funci´on de coste como las restricciones son lineales, lo cual permite una r´apida


soluci´on del problema anterior.


Filtro PAM/PWM


La formulaci´on de este filtro puede encontrarse en referencias como [Bern 98, Shie 96], donde se pro

ponen diversos m´etodos para transformar se˜nales de control PAM a PWM, seleccionando ´optimamente


las duraciones y los tiempos de inicio de los impulsos. Estos m´etodos permiten, dadas las se˜nales de


control PAM de un sistema, calcular las se˜nales de control PWM equivalentes tales que la salida del


sistema se aproxime a la inicial de forma ´optima.


Siguiendo estas referencias, una se˜nal de control PAM puede ser ´optimamente aproximada siguiendo


las siguientes reglas:


1. La duraci´on del pulso se calcula mediante el Principio de las Areas Equivalentes, esto es [´]


κ [±] i [(][k][) =][ T][ |][u] [i] [(][k][)][|], (4.150)

u [±]
i max


donde u [±]
i max [es el m´aximo impulso (positivo o negativo) que pueden producir los actuadores del eje]


i.


Se puede comprobar que el pulso PWM definido de esta forma tiene la misma ´area que la se˜nal de


control PAM de partida.


2. S´olo se va a permitir un impulso por tiempo de muestreo, estando ´este ubicado en el centro del


intervalo de muestreo:


τ i [±] [(][k][) = 1] 2 [(][T][ −] [κ] i [±] [(][k][))][,] (4.151)


donde τ i (k) es el tiempo en el intervalo k en el que se enciende el impulsor.


Las se˜nales PWM u P (k) generadas mediante este m´etodo generan una respuesta del sistema muy


parecida a la que se obtendr´ıa si se pudieran aplicar directamente las se˜nales PWM. Sin embargo,


esto no garantiza que la secuencia PWM obtenida sea ´optima, e incluso podr´ıa darse el caso en el


que esta secuencia no satisfaga las restricciones del problema. De este modo, esta soluci´on se va a


emplear ´unicamente como una soluci´on inicial para el algoritmo de optimizaci´on que se describe a


continuaci´on.


Linealizaci´on del sistema PWM


Teniendo en cuenta que los t´erminos no lineales que aparecen en las ecuaciones (4.138) son de la


forma cos nt o sin nt, donde n es la velocidad angular orbital, y teniendo en cuenta adem´as que nt ≪ 1,


se puede aproximar (4.138) linealizando B P W M (u P (k)) en torno a u P (k). De este modo, el modelo


del sistema se puede escribir de la forma


x(k + 1) = Ax(k) + B P W M (u P (k))u max + B [∆] (u P (k))∆(k), (4.152)


160 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


donde






B [∆] =





−A [′] u [+]
T −τ 3 [+] [−][κ] [+] 3 [b] κ [3] [+] 3 [+][ A] [T] [−][τ] 3 [ +] [−][κ] [+] 3 [b] κ [3] [′][+] 3 � 3 max

A [′]
T −τ 3 [−] [−][κ] [−] 3 [b] κ [3] [−] 3 [u] 3 [−] max
A [′] u [−]
� T −τ 3 [−] [−][κ] [−] 3 [b] κ [3] [−] 3 [−] [A] [T] [−][τ] 3 [ −] [−][κ] [−] 3 [b] κ [3] [′][−] 3 � 3 max



u [−]
� 3 max



−A [′]
T −τ 1 [+] [−][κ] [+] 1 [b] κ [1] [+] 1 [u] 1 [+] max
−A [′]
� T −τ 1 [+] [−][κ] [+] 1 [b] κ [1] [+] 1 [+][ A] [T] [−][τ] 1 [ +] [−][κ] 1 [+] [b] κ [1] [′]



T



−A [′] u [+]
T −τ 1 [+] [−][κ] [+] 1 [b] κ [1] [+] 1 [+][ A] [T] [−][τ] 1 [ +] [−][κ] 1 [+] [b] κ [1] [′][+] 1 � 1 max

A [′]
T −τ 1 [−] [−][κ] [−] 1 [b] κ [1] [−] 1 [u] 1 [−] max
�A [′] T −τ 1 [−] [−][κ] [−] 1 [b] κ [1] [−] 1 [−] [A] [T] [−][τ] 1 [ −] [−][κ] [−] 1 [b] κ [1] [′][−] 1 � u [−] 1 max



κ [+] 1



�A [′] T −τ 1 [−] [−][κ] [−] 1 [b] κ [1] [−] 1 [−] [A] [T] [−][τ] 1 [ −] [−][κ] [−] 1 [b] κ [1] [′][−] 1 � u [−] 1 max

−A [′]
T −τ 2 [+] [−][κ] [+] 2 [b] κ [2] [+] 2 [u] 2 [+] max
�−A [′] T −τ 2 [+] [−][κ] [+] 2 [b] κ [2] [+] 2 [+][ A] [T] [−][τ] 2 [ +] [−][κ] [+] 2 [b] κ [2] [′][+] 2 � u [+] 2



, (4.153)



κ [−] 1



−A [′] T −τ 2 [+] [−][κ] [+] 2 [b] κ [2] [+] 2 [+][ A] [T] [−][τ] 2 [ +] [−][κ] [+] 2 [b] κ [2] [′][+] 2 � u [+] 2 max

A [′]
T −τ 2 [−] [−][κ] [−] 2 [b] κ [2] [−] 2 [u] 2 [−] max
�A [′] T −τ 2 [−] [−][κ] [−] 2 [b] κ [2] [−] 2 [−] [A] [T] [−][τ] 2 [ −] [−][κ] [−] 2 [b] κ [2] [′][−] 2 � u [−] 2 max



κ [+] 2



�A [′] T −τ 2 [−] [−][κ] [−] 2 [b] κ [2] [−] 2 [−] [A] [T] [−][τ] 2 [ −] [−][κ] [−] 2 [b] κ [2] [′][−] 2 � u [−] 2 max

−A [′]
T −τ 3 [+] [−][κ] [+] 3 [b] κ [3] [+] 3 [u] 3 [+] max
−A [′] u [+]
� T −τ 3 [+] [−][κ] [+] 3 [b] κ [3] [+] 3 [+][ A] [T] [−][τ] 3 [ +] [−][κ] [+] 3 [b] κ [3] [′][+] 3 � 3



κ [−] 2









κ [+] 3



y donde se han usado los valores de las variables κ y τ en el instante k. La variable ∆(k) representa


el incremento o decremento respecto a u P (k)


∆(k)= ∆τ 1 [+] ∆κ [+] 1 ∆τ 1 [−] ∆κ [−] 1 ∆τ 2 [+] ∆κ [+] 2 ∆τ 2 [−] ∆κ [−] 2 ∆τ 3 [+] ∆κ [+] 3 ∆τ 3 [−] ∆κ [−] 3,
� �

(4.154)


donde se entiende que ∆τ i [±] [y ∆][κ] [±] i [son las variables que definen el incremento del pulso los actuadores]

del eje i en el instante k. Las matrices usadas en (4.153) se pueden definir de la forma






, (4.155)





A [′] t [=]









3nS 0 0 C 2S 0


6n(C − 1) 0 0 −2S 4C − 3 0


0 0 −nS 0 0 C


3n [2] C 0 0 −nS 2nC 0


−6n [2] S 0 0 −2nC −4nS 0


0 0 −n [2] C 0 0 −nS


















, b [2] t [′] [=]





2−2C


n
−3t + 4 [S] n


0


2S


−3 + 4C


0






, b [3] t [′] [=]





0


0


S

n

0


0


C






. (4.156)





b [1] t [′] [=]









S

n
2(C−1)


n

0


C


−2S


0



As´ı, la ecuaci´on (4.152) se puede reescribir de la siguiente forma compacta


x S = Fx 0 + G ∆ (u P S )∆ S + G PWM (u P S )u max S, (4.157)


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 161


donde G ∆ (u P S ) es una matriz triangular inferior por bloques, siendo sus elementos no nulos

(G ∆ (u P S )) ij = A [i][−][j] B [∆] (u P (N p − j − 1)); mientras que ∆ S es un vector pila con los incrementos

en las variables PWM ∆(k). Por otra parte, las restricciones LOS (4.111) se puede reformular en


funci´on de las variables PWM de la siguiente manera


A c G ∆ ∆ S ≤ b c − A c Fx 0 − A c G PWM u max S, (4.158)


donde, por simplicidad, se ha omitido la dependencia de u P S de las matrices G PWM (u P S ) y


G ∆ (u P S ).


De forma similar, se pueden escribir las restricciones de igualdad de la siguiente manera


A eq G ∆ ∆ S = −A eq Fx 0 − A eq G PWM u max S . (4.159)


Las restricciones de las se˜nales de control se pueden escribir ahora en funci´on de ∆(k) de la siguiente


manera


− ∆κ [±] i [(][k][)] ≤ κ [±] i [(][k][)][,] (4.160)

−∆τ i [±] [(][k][)] ≤ τ i [±] [(][k][)][,] (4.161)

∆τ i [±] [(][k][) + ∆][κ] [±] i [(][k][)] ≤ T − τ i [±] [(][k][)][ −] [κ] [±] i [(][k][)][,] (4.162)


lo cual puede ser expresado de la siguiente forma compacta


A ∆ (k)∆ S (k) ≤ b ∆ (k). (4.163)


Con todo esto, se puede escribir la funci´on objetivo del problema como una funci´on de las variables

PWM y de los incrementos de estas variables, es decir, J(u P S, ∆ S ) = J P W M (u P S ) + J [∆] (∆ S ), donde


se ha definido



J [∆] (∆ S ) =



N p
�

k=0



3
�


i=1



�u [+] i max [∆][κ] i [+] [(][k][) +][ u] [−] i max [∆][τ] [ −] i [(][k][)] � . (4.164)



Todo esto permite establecer el siguiente problema de optimizaci´on lineal para encontrar los incre

mentos de las se˜nales PWM


m´ın J [∆] (∆ S ) (4.165)
∆ S

s. a.: A c G ∆ ∆ S ≤ b c − A c Fx 0 − A c G PWM u max S,


A eq G ∆ ∆ S = −A eq Fx 0 − A eq G PWM u max S,


A ∆ ∆ S ≤ b ∆ .


Una vez resuelto este problema, la soluci´on obtenida (∆ S ) puede usarse para reconstruir la nueva


secuencia de se˜nales de control PWM de la siguiente manera


u [NEW] P S = u P S + ∆ S . (4.166)


162 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


De este modo, la nueva secuencia de se˜nales de control u [NEW] P S puede ser usada para linealizar de

nuevo el modelo (4.141), sin m´as que recalcular las matrices que aparecen en (4.165).


Esto permite establecer un proceso iterativo, resolviendo un problema de optimizaci´on lineal en cada


paso, de manera que la soluci´on se va mejorando hasta encontrar el valor ´optimo. En la siguiente secci´on


se mostrar´an algunas simulaciones donde se comprueba el funcionamiento de este algoritmo.


4.5.8.3. Simulaciones


Para no alargar excesivamente la secci´on, se va a mostrar un ejemplo simple de planificaci´on de una


maniobra de rendezvous, sin perturbaciones.


Se ha seleccionado un valor del horizonte de predicci´on N p = 50, mientras que los valores de u [±] i max
se han fijado en 10 [−][4] km/s [2] para todos los instantes. Adem´as, la condici´on inicial de la maniobra se


ha fijado en


x 0 = [0,2 0,6 0,2 0,0015 0,002 − 0,001] [T] . (4.167)


En la figura 4.38 puede verse la proyecci´on en el plano xy de la trayectoria calculada por el algoritmo


expresado aqu´ı. Se puede apreciar la trayectoria inicial, calculada suponiendo que el veh´ıculo dispone


de actuadores PAM, y aplicando posteriormente el filtro PAM/PWM. Esta soluci´on es usada para


iniciar el algoritmo iterativo descrito anteriormente, pudiendo apreciarse en la misma figura c´omo


va evolucionando la trayectorias del perseguidor a lo largo del proceso de optimizaci´on. N´otese la


apreciable diferencia entre la soluci´on inicial proporcionada por el filtro, y la soluci´on final alcanzada


tras el proceso iterativo.


Atendiendo al coste de la misi´on, en la figura 4.39 se muestra el valor de la funci´on objetivo del


problema a lo largo del proceso iterativo. En rojo aparece marcado el coste de la misi´on resultante de


aplicar la trayectoria inicial obtenida con el filtro PAM/PWM, mientras que los puntos azules muestran


el coste de cada una de las iteraciones del algoritmo descrito en esta secci´on. Puede comprobarse c´omo


efectivamente este algoritmo permite mejorar el coste de la misi´on, llegando a ahorrar un 2.45 % en


tan solo 6 iteraciones. Por otra parte, se aprecia como el algoritmo tiene una buena velocidad de


convergencia, alcanz´andose el m´ınimo en 8 iteraciones. Adem´as, a esto hay que a˜nadirle el hecho de


que el tiempo empleado por simulaci´on es inferior a un segundo (t´engase en cuenta que el tiempo


de muestreo seleccionado es 60 segundos), realizando la optimizaci´on mediante la funci´on linprog de


MATLAB.


Finalmente, en la figura 4.40 aparece representada la secuencia de pulsos de los actuadores, obtenida


tras finalizar el proceso de optimizaci´on (se han incluido adem´as l´ıneas discontinuas verticales para


marcar los intervalos de muestreo del algoritmo predictivo).


4.5. APLICACIONES AL GUIADO DE VEH [´] ICULOS ESPACIALES 163


700



600


500







400


300


200


100


0

|Col1|Col2|Col3|M<br>S|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|||Filtro PAM/PW<br>Restriccion LO<br>|Filtro PAM/PW<br>Restriccion LO<br>|Filtro PAM/PW<br>Restriccion LO<br>|Filtro PAM/PW<br>Restriccion LO<br>|Filtro PAM/PW<br>Restriccion LO<br>|Filtro PAM/PW<br>Restriccion LO<br>|
|||~~teracion 1~~<br>Iteracion 2<br>Iteracion 3<br>~~teracion 4~~|Punto In|icial||||
|||||||||
|||||||||
|||||||||
|||||||||
||||||Restri|ccion||
|Dock|Dock|ing||||||
|||||||||



−50 0 50 100 150 200 250 300 350

x [m]


Figura 4.38: Trayectorias planificadas para la maniobra de rendezvous. La l´ınea verde representa
la trayectoria obtenida con las se˜nales de control calculadas con el filtro PAM/PWM, mientras
que las l´ıneas azules muestran las trayectorias obtenidas en cada una de las iteraciones del
algoritmo descrito en esta secci´on. No se representan las trayectorias a partir de la cuarta
iteraci´on, ya que las variaciones resultan indistinguibles.


5.3


5.25


5.2


5.15


5.1

|x 10 −3|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
||||||T<br>Fi<br>It||PWM<br>PWM|
||||||T<br>Fi<br>It|endencia<br>ltro PAM/<br>eraciones|PWM<br>PWM|
||||||T<br>Fi<br>It|||
|||||||||
|||||||||
|||||||||
|||||||||

0 1 2 3 4 5 6 7 8 9 10


Iteraciones


Figura 4.39: Valor de la funci´on objetivo a durante el proceso iterativo.


164 CAP [´] ITULO 4. DISE NO DE SISTEMAS DE GUIADO [˜]


x 10 −4
2


1


0


−1


−2
0 500 1000 1500 2000 2500 3000


x 10 −4
2


1


0


−1


−2
0 500 1000 1500 2000 2500 3000


x 10 −4
2


1


0


−1


−2
0 500 1000 1500 2000 2500 3000

Tiempo [s]


Figura 4.40: Secuencia de pulsos de los actuadores obtenida al final del proceso de optimizaci´on


# Cap´ıtulo 5 Dise˜no del Sistema de Datos Aerodin´amicos

### 5.1. Introducci´on

En este cap´ıtulo se va a tratar el dise˜no de un sistema de medida de datos aerodin´amicos adaptado


a las necesidades del C´efiro UAV.


Como se puede comprobar en la secci´on 1.2, donde se trata la arquitectura general del sistema


de control de vuelo del avi´on, resulta fundamental disponer de un sistema de datos aerodin´amicos


que provea al sistema de control de actitud de medidas de la velocidad aerodin´amica, as´ı como de


los ´angulos de ataque y de resbalamiento (que definen la orientaci´on del avi´on respecto a la corriente


incidente). Adem´as, como se detalla en el cap´ıtulo 6, donde se aborda el sistema de navegaci´on, resulta


´util de disponer medidas de la altitud barom´etrica que complementen a las medidas proporcionadas


por el GPS. Hay que tener en cuenta que estos datos son fundamentales para cerrar los bucles de


control mostrados en los cap´ıtulos 3 y 4, por lo que resulta necesario disponer de un sistema de datos


aerodin´amicos que proporcione estas medidas con la precisi´on adecuada.


Entrando en el contenido de este cap´ıtulo, se va a comenzar con la secci´on 5.1.1, donde se har´a


una breve descripci´on del problema de anemometr´ıa en aviones. Seguidamente, en la secci´on 5.1.2


se describir´an las restricciones que tienen los aviones no tripulados desde el punto de vista de la


instalaci´on de sistemas de anemometr´ıa convencionales, lo que permitir´a justificar la necesidad de


incluir este cap´ıtulo con un sistema de datos aerodin´amicos espec´ıfico para el avi´on con el que se est´a


trabajando en esta tesis. En base a esto, en las secciones 5.2 y 5.3 se realizar´a un estudio de los sistemas


de medidas de presiones y de ´angulos de orientaci´on de la corriente. Integrando estos dos subsistemas,


en la secci´on 5.4 se mostrar´a el dise˜no final del sistema de anemometr´ıa adoptado en este trabajo.


Finalmente, en la secci´on 5.5 se testear´a el funcionamiento del sistema en ensayos realizados en t´unel


de viento.


165


166 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]

##### 5.1.1. Introducci´on a la anemometr´ıa


Desde los inicios de la aviaci´on, se ha considerado el sistema de datos aerodin´amicos como uno de


los sistemas m´as cr´ıticos del avi´on, ya que en ´el se basan dos de los instrumentos fundamentales que


deben estar presentes en la cabina, como son el alt´ımetro y el anem´ometro.


La manera m´as usual de medir tanto la altitud como la velocidad de vuelo es a trav´es de la presi´on


est´atica y din´amica de la corriente exterior al avi´on. Como se mostr´o en la secci´on 2.1.3, la Atm´osfera


Est´andar Internacional establece un modelo que permite relacionar la presi´on est´atica de la corriente


exterior al avi´on con la altitud de vuelo (dando lugar a la conocida como altitud-presi´on). As´ı, para


la troposfera, se puede obtener la siguiente relaci´on entre presi´on (p) y altitud (z)



p
= ( [T] [sl] [ −] [αz] )
p sl T sl



g
Rgα
, (5.1)



donde p sl = 101325 Pa es la presi´on est´andar a nivel del mar, T sl = 288,15 K es la temperatura est´andar

a nivel del mar, α = 6,5 K/m es el gradiente t´ermico en la troposfera est´andar, g = 9,80655 m/s [2] es


la aceleraci´on de la gravedad, R g = 287 J/(kgK) y γ = 1,4 son la constante y el cociente entre calores

espec´ıficos del aire.


Como se puede apreciar, se trata de un modelo obtenido suponiendo condiciones atmosf´ericas est´an

dar, por lo que el valor de altitud obtenido no tiene por qu´e coincidir de forma exacta con la altitud


geom´etrica sobre el nivel del mar. Esto no supone ning´un problema en el caso de vuelo en ruta, ya


que todos los aviones miden la altitud usando el mismo modelo, de manera que el error asociado a las


variaciones en las condiciones atmosf´ericas afectar´ıa por igual a todos los aviones, garantiz´andose las


distancias de separaci´on vertical.


En el caso de fases de vuelo terminales, el modelo ISA puede ser corregido con la presi´on local del


aeropuerto en ese instante (dato que se conoce como QFE). Este ajuste permite adaptar la Atm´osfera


Est´andar Internacional a las condiciones atmosf´ericas locales, de manera que el alt´ımetro barom´etrico


pasar´ıa a proporcionar directamente la medida de la altura respecto al aeropuerto. Esta configuraci´on


del alt´ımetro resulta bastante ´util para aviones no tripulados de corto alcance (como es el caso que se


est´a tratando aqu´ı), permitiendo obtener una buena aproximaci´on de la altura de vuelo, complemen

taria con el valor proporcionado por el GPS.


Por otra parte, el m´etodo m´as usual para medir la velocidad aerodin´amica es mediante un tubo de


Pitot, estando este sistema presente en la gran mayor´ıa de los aviones existentes. Como se puede ver


en la figura 5.1, este dispositivo consiste en una sonda que permite captar la diferencia entre la presi´on


de remanso y la presi´on est´atica de la corriente exterior. En r´egimen incompresible, esta diferencia


de presiones, conocida como presi´on din´amica, se puede relacionar con la velocidad de vuelo de la


siguiente manera


p t − p = q = [1] (5.2)

2 [ρV] [ 2] [.]


5.1. INTRODUCCI ON [´] 167


Presión dinámica


Presión estática


Figura 5.1: Esquema tubo de Pitot.


Hay que se˜nalar, que para obtener una medida de la velocidad aerodin´amica verdadera (conocida


como TAS, True AirSpeed) a partir de la ecuaci´on (5.2) es necesario conocer tanto la presi´on din´amica,


como el valor de la densidad del aire. Usando la ecuaci´on de estado de los gases perfectos, se puede


obtener un valor aproximado de la densidad a partir de una medida de la presi´on est´atica y de la


temperatura de la corriente


p
ρ = (5.3)
R T [,]
g


siendo R g la constante del aire y T la temperatura est´atica del flujo.


Adem´as, se puede ver que todas las fuerzas y momentos aerodin´amicos se definen en funci´on de


la presi´on din´amica de vuelo, por lo que todas las limitaciones aerodin´amicas (como por ejemplo la


entrada en p´erdida) tambi´en se expresan en t´erminos de este par´ametro. As´ı, se puede introducir el


concepto de velocidad equivalente (EAS, Equivalent AirSpeed), de la forma



V EAS =
�



2q ρ
⇒ V EAS = V TAS . (5.4)
ρ sl � ρ sl



donde q es la presi´on din´amica (que para r´egimen incompresible es q = p t − p 0 ) y ρ sl es la densidad del


aire est´andar a nivel del mar. N´otese que a diferencia de la TAS, la EAS s´olo depende de la presi´on


din´amica de vuelo, la cual puede obtenerse directamente mediante el sistema de Pitot y est´atica.


Adem´as, hay que decir que para vuelos a baja altitud, ambas velocidades ser´an muy parecidas, ya que


no se producir´an variaciones significativas de la densidad del aire.


Entrando en los sensores para medir la orientaci´on del avi´on respecto a la corriente incidente, hay


que decir que al contrario de lo que ocurre con la velocidad y altitud barom´etrica, no existe un sistema


de medida ´unico para los ´angulos de ataque y resbalamiento de un avi´on. As´ı, en la pr´actica existen


distintos tipos de sensores que se basan en distintos principios f´ısicos para proporcionar sus medidas.


Describiendo los sensores m´as habituales que se suelen encontrar, se pueden citar los siguientes:


1. Sensores de veleta y potenci´ometro. Son los sistemas m´as habituales, los cuales consisten en una


veleta acoplada a un potenci´ometro (aunque existen algunos modelos que emplean encoders ´opticos


en lugar de potenci´ometros). Este tipo de sensores presenta un coste reducido, y funciona bien en


cualquier avi´on. Como desventaja hay que mencionar que se pueden inducir errores en la medida


por tener un ´angulo de flotaci´on no nulo (aunque estos efectos pueden mitigarse con un correcto


centrado de las veletas).


2. Sensores de presi´on diferencial. Se basan en la diferencia de presiones que hay en las diferentes


partes de un cuerpo axisim´etrico que se desplaza por un medio a ´angulo de ataque no nulo (ver


168 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Figura 5.2: Instalaci´on de un sensor de ´angulo de resbalamiento de veleta en AV-8B Harrier II.
Fuente www.airliners.net.


figura 5.3–izquierda). Dicha diferencia de presiones depende de la geometr´ıa del tubo, del ´angulo de


ataque, y en menor medida del n´umero de Mach y del n´umero de Reynolds, por lo que a partir de


ella se podr´ıa obtener una medida del ´angulo de ataque. Su calibraci´on es compleja, y deben estar


fabricados con gran precisi´on, lo que ha llevado a que no sean muy populares.


Figura 5.3: Izquierda: Esquema de sensor de ´angulo de ataque basado en presi´on diferencial.
Derecha: Esquema de un sensor buscador de diferencia de presi´on nula. Fuente [Grac 58].


3. Sensor buscador de diferencia de presi´on nula [1] . Estos sistemas disponen de un tubo giratorio con


dos ranuras en la direcci´on axial, separadas un determinado ´angulo (ver figura 5.3). El giro del tubo


est´a controlado por un sistema que se encarga de orientarlo hasta que la diferencia de presiones


detectadas entre ambas ranuras sea nula (lo cual ocurrir´a cuando ´estas se dispongan sim´etricamente


respecto a la corriente incidente). De este modo, se puede medir el ´angulo de ataque a trav´es de la


posici´on angular del tubo.


La ventaja frente al sensor de presi´on diferencial es que las ranuras pueden dise˜narse para un rango


1
M´as conocidos por su denominaci´on en ingl´es Null seeking pressure tubes.


5.1. INTRODUCCI ON [´] 169


de medidas mucho menor, ya que se espera que siempre est´en funcionando a ´angulos de ataque


peque˜nos (gracias al sistema de control de giro), consiguiendo as´ı mayor precisi´on. Sin embargo,


como desventaja, hay que tener en cuenta que este tipo de sensores presenta un aumento de la


complejidad y del coste asociado. La gran mayor´ıa de aviones de caza y ataque occidentales tienen


este tipo de sensores, que se suele encontrar a un lado del morro. Se puede ver un ejemplo de esto


en la figura 5.4.


Figura 5.4: Instalaci´on de un sensor de ´angulo de ataque buscador de diferencia de presi´on nula, junto con una veleta de ´angulo de resbalamiento en un AV-8B Harrier II. Fuente
www.airliners.net.


Para entender la problem´atica que presentan los sistemas de anemometr´ıa, de los p´arrafos anteriores


se desprende que para tener una buena medida de la velocidad de vuelo y de la altitud barom´etrica, es


necesario medir con precisi´on la presi´on est´atica y de remanso de la corriente exterior al avi´on, adem´as


de la temperatura de la corriente. Sin embargo, hay que tener en cuenta que no existen medidas


perfectas de estas presiones, ya que tanto la sonda de presi´on como el propio avi´on, alteran el campo


de presiones, de manera que la medida de presi´on obtenida se ver´a afectada por errores debidos a


estos efectos. Adem´as, estos errores no son constantes, ya que las condiciones de vuelo, y sobre todo la


orientaci´on del avi´on respecto a la corriente incidente, influyen visiblemente en las medidas obtenidas,


ya que se producen alteraciones del flujo alrededor de las tomas de presi´on. El mismo razonamiento


puede hacerse para los sensores de ´angulo de ataque y resbalamiento.


De este modo, se puede decir que estos errores van a depender fuertemente tanto del dise˜no de las


sondas de medida, como de la instalaci´on del sistema de anemometr´ıa en el avi´on. Para minimizarlos,


ser´a necesario estudiar la geometr´ıa del sistema, de forma que sea lo m´as insensible posible respecto


de las variaciones en las condiciones de vuelo; a la vez que habr´a que ubicarlo en zonas del avi´on en las


que no se tengan excesivas perturbaciones debidas a la interferencia aerodin´amica del mismo.


No obstante, por m´as que se intenten minimizar los errores de medida, resulta imposible suprimirlos


totalmente. Esto hace que en aviones convencionales sea necesario realizar una calibraci´on del sistema


de anemometr´ıa una vez instalado en el avi´on, de manera que se puedan contabilizar los errores


introducidos por los sensores y por las condiciones de vuelo, y puedan ser compensados para ofrecer


al piloto una medida con la precisi´on adecuada.


170 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]

##### 5.1.2. Sistemas de datos aerodin´amicos en UAVs ligeros


Desde el punto de vista de la aviaci´on convencional (tripulada), puede decirse que el dise˜no de


sistemas de anemometr´ıa adecuados es un problema resuelto, existiendo numerosas empresas que


comercializan dispositivos para la gran mayor´ıa de aviones existentes. Sin embargo, considerando


aviones no tripulados, no resulta tan trivial encontrar sistemas de anemometr´ıa adecuados. En el caso


de UAVs de gran tama˜no, pueden emplearse sin problemas los sistemas desarrollados para aviones


convencionales; sin embargo, al tratar con UAVs ligeros (como es el caso de esta disertaci´on), se tiene


una considerable deficiencia en este campo, ya que en la mayor´ıa de los casos no pueden emplearse los


sistemas tradicionales debido a restricciones de tama˜no, peso o coste.


Adem´as, hay que decir que aunque en el mercado se pueden hallar algunos sistemas de anemome

tr´ıa para aviones no tripulados ligeros, resulta muy dif´ıcil encontrar un compromiso adecuado entre


precisi´on y coste.


En este sentido, pueden citarse por ejemplo los dispositivos de Space Age Control, empresa que

comercializa lanzas de anemometr´ıa de gran precisi´on [2] para todo tipo de aeronaves (incluyendo UAVs


ligeros). Sin embargo, su elevado coste (en torno a 6000 e, sin sensores de presi´on), hace que este


dispositivo sea prohibitivo en esta tesis.


En el otro extremo pueden encontrarse algunos dispositivos de bajo coste, desarrollados fundamen

talmente en el campo del aeromodelismo, consistentes ´unicamente en sondas de presi´on est´atica y de


remanso en miniatura, realizadas sin ning´un tipo de estudio de errores en las medidas obtenidas. El


resultado son sistemas de muy bajo coste (por ejemplo el fabricante Eagle Tree Systems comercializa


sistemas completos por s´olo 50 $), pero que carecen de la precisi´on adecuada, debido a que no tienen


en cuenta ni la influencia del avi´on ni las condiciones de vuelo.


Por otra parte, en cuanto a la medida de la orientaci´on del avi´on respecto a la corriente incidente, los


pocos sistemas que pueden encontrarse en el mercado se basan en veletas y potenci´ometros, como es


el caso de los sistemas comercializados por la empresa Space Age Control anteriormente mencionada,


los cuales alcanzan costes inasumibles en este trabajo.


Cabe destacar adem´as el sistema propuesto en [Par 08], donde se muestra el desarrollo de un sistema


de medida de ´angulo de ataque para UAVs ligeros, basado en el sistema buscador de presi´on diferencial


nula introducido en la secci´on anterior. En dicho trabajo se realizan ensayos del sensor (aislado) en


el t´unel aerodin´amico, mostrando una buena precisi´on en las medidas; sin embargo, a la hora de su


implementaci´on pr´actica hay que tener en cuenta que debe ser ubicado en el fuselaje, por lo que se


ver´a influenciado por la interferencia aerodin´amica que genera ´este.


Con estos condicionantes, se ha fijado como objetivo dise˜nar un sistema de anemometr´ıa propio


para el avi´on con el que se est´a trabajando en esta tesis, de forma que con un adecuado estudio de la


configuraci´on del sistema y de su instalaci´on en el avi´on se puedan obtener medidas con una precisi´on


aceptable, sin recurrir a equipos con un coste excesivo. Concretamente, se va a tratar el dise˜no de


2 Se trata de una configuraci´on del sistema de anemometr´ıa en la que se instalan los sensores en una p´ertiga
que sobresale del avi´on. Con esta configuraci´on se busca alejar todo lo posible los sensores de la influencia
aerodin´amica del mismo, para evitar que su interferencia falsee las medidas.


5.2. SISTEMA DE MEDIDA DE LA PRESI ON TOTAL Y EST [´] ATICA [´] 171


un sistema de Pitot y est´atica, junto con un sistema de veletas para medir la orientaci´on del avi´on

respecto a la corriente. Estos elementos permitir´an obtener la velocidad aerodin´amica equivalente [3], la


altitud barom´etrica, y los ´angulos de ataque y de resbalamiento.


A fin de minimizar la interferencia aerodin´amica del avi´on, se ha optado por integrar todo el sistema


de datos aerodin´amicos en una lanza de anemometr´ıa montada en el morro del avi´on, de manera que


se puedan alejar las tomas de presi´on y las veletas de ´angulo de ataque y resbalamiento de los efectos


perjudiciales de dicha interferencia, mejorando la precisi´on del sistema. Como contrapartida, esta


soluci´on da lugar a un sistema pesado y voluminoso. No obstante, este sistema puede verse como un


sistema de anemometr´ıa de referencia que sirva para calibrar otros dispositivos m´as peque˜nos situados


en otras zonas del avi´on


Por ejemplo, se podr´ıa pensar incluso en emplear sistemas de Pitot y est´atica de bajo coste como el


mencionado anteriormente. As´ı, si se monta este sistema junto con la lanza de anemometr´ıa desarro

llada aqu´ı (usada como sistema de referencia), se podr´ıan hacer vuelos de calibraci´on para contabilizar


los errores introducidos por el sistema de bajo coste en funci´on de las condiciones de vuelo. Una vez


realizada la calibraci´on, se puede retirar la lanza de anemometr´ıa, de manera que el avi´on quedar´ıa


con un sistema peque˜no y de bajo coste, que a su vez ofrecer´ıa una precisi´on aceptable gracias a la


calibraci´on realizada.


En base a los objetivos anteriores, a lo largo de las secciones siguientes se va a tratar el dise˜no de


un sistema de datos aerodin´amicos espec´ıfico para el C´efiro UAV. Se realizar´a un dise˜no a medida,


realizando un estudio de los errores debidos a la geometr´ıa del sensor y a su instalaci´on, de manera


que el sistema resultante tenga una precisi´on adecuada para los requisitos de este trabajo, a la vez que


el coste final permanezca dentro de los m´argenes asumibles.

### 5.2. Sistema de medida de la presi´on total y est´atica

##### 5.2.1. Errores asociados a la configuraci´on del sistema


Para seleccionar la configuraci´on adecuada del sistema de medida de presiones de esta tesis, es


necesario realizar estudios de errores en las medidas debidos tanto al dise˜no del dispositivo como a


su instalaci´on en el avi´on. Estos an´alisis se han basado en algunas publicaciones de la NASA (y de


su predecesor, el NACA), en las cuales se muestran los resultados de ensayos en t´unel de distintas


configuraciones de sistemas de Pitot y est´atica, analizando los errores obtenidos en funci´on de la


geometr´ıa y de las condiciones de operaci´on.


A continuaci´on, se detallan los estudios realizados tanto para el sistema de presi´on de remanso como


para las tomas de presi´on est´atica.


3 La cual se va a tomar como una aproximaci´on de la velocidad aerodin´amica del avi´on, ya que debido
a las restricciones operativas de este tipo de aviones no tripulados, no son esperables cambios de densidad
significativos.


172 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


5.2.1.1. Subsistema de presi´on de remanso


Para un buen dise˜no del sistema de presi´on de remanso, es deseable encontrar una configuraci´on que


permita obtener una medida precisa independientemente de la condici´on de vuelo del avi´on. Teniendo


en cuenta que uno de los factores que influye de forma m´as notable en la precisi´on de la medida de


la presi´on de remanso es el ´angulo de ataque que ve la sonda, resulta de inter´es estudiar el rango de


insensibilidad de la misma, el cual se define como el rango de ´angulos en que la presi´on medida tiene


un error menor del 1 % respecto de la presi´on real.


En los ensayos realizados por el NACA (los cuales se recogen en [Grac 80]) se estudiaron tubos de


cabezas cil´ındricas, c´onicas y ojivales a n´umeros de Mach entre 0,26 y 2,4 y a ´angulos de inclinaci´on


respecto al flujo de hasta 67 [◦] . Las principales variables de dise˜no aparte de la forma exterior del tubo


resultaron ser la forma del orificio de toma de presi´on y el tama˜no relativo de dicho orificio frente al


di´ametro del tubo. Para un tama˜no exterior de tubo dado, resulta de inter´es estudiar el efecto del


tama˜no de la apertura frontal. En este sentido, en [Grac 80] se recogen algunos resultados realizados


de los tubos de las figuras 5.5 y 5.6 a Mach 0,26.


Figura 5.5: Ensayo de insensibilidad de tubo de peque˜na apertura.


Figura 5.6: Ensayo de insensibilidad de tubo de peque˜na apertura.


Como puede apreciarse, con el tubo de peque˜na apertura se consigue un rango de insensibilidad


5.2. SISTEMA DE MEDIDA DE LA PRESI ON TOTAL Y EST [´] ATICA [´] 173


de tan s´olo ±11 [◦], mientras que el de gran apertura (tambi´en llamado de pared delgada) tiene un


rango de ±23 [◦] . Por tanto, a mayor tama˜no relativo del orificio, mayor rango de insensibilidad frente


a variaciones en ´angulo de ataque o resbalamiento.


En otro ensayo se prob´o un tubo de pared delgada, con su frontal biselada a un ´angulo de 10 [◦] . El


rango de insensibilidad qued´o alterado (ver figura 5.7) en este tubo hasta +32 [◦] y −13 [◦], frente a los


±23 [◦] del tubo sin bisel. Se deduce que el efecto del bisel es desplazar el rango de insensibilidad en


tantos grados como se le den al bisel. Frente a ´angulos de resbalamiento, la insensibilidad del tubo


biselado fue igual que la del tubo sin bisel, ±23 [◦] .


Figura 5.7: Ensayo de insensibilidad del tubo con boca biselada, a M = 0,26.


Figura 5.8: Cabeza semiesf´erica ensayada por el NACA.


Tambi´en se estudi´o el efecto del cambio de la forma interna del orificio. Cambiar la entrada a una


forma semiesf´erica (figura 5.8) increment´o el rango de insensibilidad unos 3 [◦] . Se ensay´o tambi´en un


tubo con una entrada c´onica, con 50 [◦] de ´angulo de generatriz. Este tubo no mostr´o mejoras frente al


tubo con entrada cil´ındrica de pared delgada. Sin embargo, al bajar el ´angulo de la generatriz a 30 [◦],


(figura 5.9) se increment´o el rango de insensibilidad sensiblemente, ±30 [◦] .


174 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Figura 5.9: Ensayo de insensibilidad del tubo con entrada c´onica a 30 [◦] .


5.2.1.2. Subsistema de toma de presi´on est´atica


El sistema de presi´on est´atica debe dise˜narse de forma que la presi´on captada sea lo m´as parecida


posible a la presi´on de la corriente exterior. A diferencia de la toma de presi´on de remanso, los orificios


de presi´on est´atica se ubican a lo largo de la lanza de anemometr´ıa, de manera que son mucho m´as


sensibles a las perturbaciones aerodin´amicas que produce el propio cuerpo de la lanza. Esto hace que


en general, sea m´as complicado conseguir un sistema de medida de presi´on est´atica con la misma


precisi´on que la sonda de presi´on de remanso.


Para minimizar estos errores, resulta de inter´es estudiar la influencia de algunos par´ametros geo

m´etricos de la toma de presi´on est´atica, como son el tama˜no, n´umero, acabado y distribuci´on de los


orificios de presi´on est´atica, as´ı como la posici´on de la secci´on donde se ubiquen los agujeros respecto


de la cabeza del tubo y del final de ´este. Este an´alisis servir´a para obtener la configuraci´on del sistema


de presi´on est´atica m´as adecuada.


Al igual que se hizo en el caso anterior, el an´alisis de los errores introducidos por las distintas


configuraciones se va a basar en algunos estudios realizados por el NACA, los cuales se pueden encontrar


en [Grac 57].


Error debido a la posici´on de los orificios a lo largo del tubo


El error que se produce en la medida de est´atica viene en parte determinado por la posici´on que


ocupan los orificios a lo largo de ´este. Esto viene dado por la influencia de los campos de presiones


asociados a la cabeza y a la base del tubo. Para tubos alineados con la corriente, en el NACA obtuvieron


los resultados experimentales de la figura 5.10.


En el caso subs´onico, tras el punto de remanso de la cabeza, la presi´on registrada se hace menor que


la de la corriente no perturbada. Tras esa zona, la presi´on aumenta, hasta hacerse igual que la de la


corriente no perturbada tras a una distancia de la cabeza de algo m´as de 5 di´ametros.


5.2. SISTEMA DE MEDIDA DE LA PRESI ON TOTAL Y EST [´] ATICA [´] 175


Figura 5.10: Distribuciones de presiones, representado como la desviaci´on o error frente a la
corriente en el infinito, a lo largo de un tubo alineado con la corriente. Resultados para flujo
subs´onico y supers´onico.


Por tanto, si se fija una distancia de 6 di´ametros desde el comienzo del tubo, se asegura que la


medida que se obtenga va a estar libre de este error.


El error producido por la base del tubo se manifiesta de forma similar. Los resultados muestran


(figura 5.11) que cuanto m´as alejados est´en los orificios de la base del tubo, menor es el error debido


al campo de presiones producido por la base aguas arriba de ´esta.


A una distancia de 3,2 di´ametros de la base, el efecto de ´esta en la medida es muy peque˜no, menor


de un 1 %. A 8,8 di´ametros, el efecto es despreciable. Este efecto ser´a menor cuanto m´as parecidos


sean los di´ametros del tubo y la base (a iguales di´ametros, el error es nulo). Los resultados del NACA


son para un cociente entre di´ametros del tubo y la base de d tubo /D base = 0,203.


Error debido a la posici´on angular de los orificios de toma de presi´on est´atica


Como en el dise˜no del subsistema de presi´on de remanso, es deseable maximizar la insensibilidad


frente a cambios en α y β.


En el momento en que un tubo se aparta de la condici´on de orientaci´on perfecta con la corriente


incidente, el problema se puede separar en un problema axial y un problema de flujo cruzado o perpen

dicular al eje del tubo. A priori puede resultar intuitivo realizar una serie de orificios equiespaciados,


sin embargo, los ensayos realizados por el NACA sugieren que pueden resultar m´as interesantes otras


configuraciones no sim´etricas. As´ı, si se considera una configuraci´on con orificios equiespaciados, se


puede observar que para ´angulos de inclinaci´on del tubo de ±5 [◦] se tienen errores atribuibles a la


distribuci´on de orificios del 1 % sobre el valor real de la presi´on est´atica.


Pasando a estudiar configuraciones no equiespaciadas, hay que tener presente que parte del error de


los diferentes orificios viene dado por la distribuci´on de presiones producida flujo cruzado alrededor


176 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Figura 5.11: Efecto de la base del tubo en la medida de est´atica para orificios situados a
diferentes distancias de la base.


de un cilindro esbelto (la cual se muestra en la figura 5.12). Dado que este campo de presiones no es


uniforme, la lectura de una toma de est´atica situada en un ´angulo φ tendr´a un error asociado a su


posici´on. En la figura 5.12 se puede apreciar que en torno a φ = 30 [◦], el error debido al flujo cruzado


es nulo. Para profundizar en este efecto, se ensayaron los errores que proporcionaban tubos con tomas


de est´atica en varias posiciones, mostr´andose los resultados de los ensayos en la figura 5.13.


De estos datos se puede concluir que el error inducido por el campo de presiones asociado al flujo


transversal aumenta seg´un lo hace el n´umero de Mach. Adem´as, si los orificios est´an situados a φ =


37,5 [◦], el error asociado a este efecto es nulo (ya que la figura 5.12 indica que en esa posici´on angular


el incremento de presiones debido al flujo cruzado es nulo). Parecer´ıa ideal entonces realizar s´olo dos


orificios de est´atica en esas dos posiciones, con lo que se garantizar´ıa una gran insensibilidad frente al


´angulo de ataque. Sin embargo, esta configuraci´on tiene dos importantes inconvenientes:


1. No se puede confiar en s´olo dos orificios. La probabilidad de acabar con todos los orificios obstruidos


por residuos es mayor cuanto menor es el n´umero de orificios.


2. No es razonable esperar que esta configuraci´on se comporte de forma adecuada frente al ´angulo de


resbalamiento.


Con estos inconvenientes, para obtener una mejor soluci´on de compromiso, se ha considerado la si

guiente distribuci´on de orificios


1. Cuatro orificios cil´ındricos rectos equiespaciados a 20 [◦], de 1,09 mm, en la parte superior del tubo.


2. Seis orificios cil´ındricos rectos equiespaciados a 30 [◦], de 1,09 mm, en la parte inferior del tubo.


En la referencia [Grac 57] se pueden ver los resultados de los ensayos realizados con esta configuraci´on


(de ese trabajo se ha extra´ıdo la figura 5.14, en la que se muestra la variaci´on del error con el ´angulo


5.2. SISTEMA DE MEDIDA DE LA PRESI ON TOTAL Y EST [´] ATICA [´] 177


Figura 5.12: Distribuci´on de presiones alrededor de un cilindro infinito a un ´angulo de ataque
de 45 [◦], a M = 0,2. Las dos distribuciones de presiones corresponden a ensayos realizados a
n´umeros de Reynolds por encima y por debajo del Reynolds cr´ıtico.


de ataque), registr´andose unos rangos de insensibilidad a M = 0,2 de −10 [◦] a +22 [◦] en α y de ±5 [◦] en


β.


N´otese que este dise˜no favorece la insensibilidad respecto a variaciones en el ´angulo de ataque, en


detrimento de la insensiblidad en el ´angulo de resbalamiento. Esto es totalmente l´ogico ya que en


condiciones normales de operaci´on el avi´on mantiene un vuelo sim´etrico (con resbalamiento aproxi

madamente cero).


Error debido al tama˜no y forma de los orificios


Adem´as de la ubicaci´on de los orificios, el tama˜no y la forma de ´estos tambi´en condicionan la precisi´on


de la medida que pueden proporcionar. Estudiar el flujo en el interior del orificio ser´ıa complicado,


por lo que de nuevo se recurre a ensayos. El NACA proporcion´o los resultados de las figuras (5.15) y


(5.16).


En la figura 5.16 se puede ver que es posible jugar con el acabado de los agujeros para conseguir


una correcci´on en un sentido u otro de la lectura de est´atica. Es decir, se podr´ıa desarrollar un tubo


todav´ıa m´as preciso si se decidiera usar el acabado que produce una lectura inferior a la real en las


posiciones del tubo que proporcionan un error positivo, y viceversa. No obstante, jugar con el acabado


para intentar corregir los errores de posici´on angular de los orificios puede conducir a mayores errores


en configuraciones de flujo cruzado. Es m´as, para conseguir exactamente el acabado deseado ser´ıa


178 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Figura 5.13: Errores en lectura de presi´on est´atica de tubos con orificios en varias posiciones
entre ±30 [◦] y ±40 [◦], a α = 12 [◦], frente al n´umero de Mach.


necesario hacer agujeros lo bastante grandes como para permitir trabajar su acabado. Y como se


puede observar, el error que se obtiene al aumentar el tama˜no del orificio es considerable. Por tanto,


es m´as prudente limitarse a hacer agujeros de secci´on cil´ındrica pura del menor di´ametro posible. Los


agujeros no deben ser microsc´opicos, ya que debe ser posible realizar una inspecci´on visual antes de


cada vuelo. Decidirse por unos agujeros de 1 mm (0,0399 in) asegura, en r´egimen incompresible, que


el error propio de los orificios va a ser menor que ∆p/q = 0,005, es decir, menores de un 0,5 %.


Error debido a la instalaci´on en el avi´on


Hasta ahora se ha hablado de los errores producidos por el propio dise˜no del tubo y por la geometr´ıa


de los elementos inmediatos a ´el. No obstante, el campo de presiones producido por el propio avi´on


tambi´en influye. Hay numerosos ensayos que tratan los errores producidos por una instalaci´on en el


borde de ataque del ala, en el intrad´os de ´esta, en el borde de ataque de la deriva, en el morro,


etc.


Como se ha comentado en la introducci´on, la configuraci´on id´onea para C´efiro es la de tubo montado


en el morro. Los resultados de [Grac 80] para tubos montados en morro, y diferentes morros de


revoluci´on, a M=0.21 se muestran en la figura 5.17. En el caso de instalar el tubo en el morro de


C´efiro, y poniendo las tomas de est´atica a x = 2 · D morro, se obtendr´ıa un error por interferencia


con el morro de ∆P/q c ≃ 0,01. Parece claro que alargar el tubo no va a proporcionar resultados


significativamente mejores por la poca pendiente de la curva en torno a x/D = 2.


5.2. SISTEMA DE MEDIDA DE LA PRESI ON TOTAL Y EST [´] ATICA [´] 179


Figura 5.14: Variaci´on del error en lectura de est´atica frente al ´angulo de ataque del dise˜no con
10 orificios.


Figura 5.15: Errores en lectura de presi´on est´atica para diferentes di´ametros de los orificios de
medida.

##### 5.2.2. Selecci´on de la configuraci´on del sistema de Pitot y est´ati- ca


Despu´es de estudiar los resultados de los ensayos del NACA se est´a en condiciones de decidir una con

figuraci´on para el sistema de Pitot-est´atica. Las caracter´ısticas que se han juzgado ´optimas son:


1. Una cabeza de secci´on exterior recta y secci´on de entrada c´onica con generatriz a 15 [◦] . El di´ametro


de la cabeza estar´a en torno a 20 mm, por ser un tama˜no manejable y tambi´en ser similar al tama˜no


base usado en los estudios.


2. Orificios de toma de presi´on est´atica a x 1 = 2 · D morro del v´ertice del morro de C´efiro, a x 2 =


9 · D extremo, tubo del extremo del tubo, y a x 3 = 3 · D tubo, raiz del collar de adaptaci´on entre las


secciones de diferente di´ametro del tubo, si las hubiera.


3. Estos orificios se dispondr´an seg´un lo descrito en la figura 5.14, es decir, cuatro orificios arriba y


180 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Figura 5.16: Errores en lectura de presi´on est´atica para diferentes acabados de los orificios de
medida.


Figura 5.17: Variaci´on de los errores en lectura de presi´on est´atica frente a la distancia del
extremo del morro del avi´on, para diferentes morros. En azul, la m´as aproximada a la geometr´ıa
del morro de C´efiro.


seis abajo, con un di´ametro en torno a 1 mm, y ser´an cil´ındricos de secci´on recta con el acabado de


la arista m´as afilado posible.


Figura 5.18: Esquema representativo de las decisiones de dise˜no derivadas de los ensayos de

[Grac 80].


Con esta configuraci´on se tendr´a un intervalo de insensibilidad de −10 [◦],+20 [◦] en α y ±5 [◦] en β. El


error derivado de las decisiones de dise˜no se estima que estar´a en torno a:


5.2. SISTEMA DE MEDIDA DE LA PRESI ON TOTAL Y EST [´] ATICA [´] 181


Errores previstos

Del sistema de toma de presi´on total
Debido a la forma de la cabeza ∆p t /q c ≃ 0
Del sistema de toma de presi´on est´atica
Debido a la posici´on respecto del morro del avi´on ∆p/q c ≃ 0,01
Debido al tama˜no de los orificios ∆p/q c ≃ 0,005
Debido al acabado de los orificios ∆p/q c ≃ 0
Error de la configuraci´on en servicio (incluye los dos anteriores) ∆p/q c ≃ 0,005
Error debido a la presencia del collar adaptador ∆p/q c ≃ 0,005
Error total (posici´on respecto avi´on, configuraci´on de orificios, y collar) ∆p/q c ≃ 0,02


Cuadro 5.1: Errores previstos en la instalaci´on de anemometr´ıa.

##### 5.2.3. Sensores de presi´on


De los sensores de presi´on que se utilicen depender´a la calidad de los datos de velocidad y altitud


que se obtengan. Tras estudiar la oferta del mercado, se opt´o por los sensores de la serie ASDX de


Honeywell, de elemento sensor piezorresistivo.


Este tipo de sensores permiten un encapsulado reducido, con un ´area inferior a 2 cm [2] y un peso de


varios gramos, lo cual los hace ideales para ser instalados en aviones no tripulados ligeros. Sin embargo,


hay que decir que la precisi´on no es excesivamente alta (±2 %), aunque tienen un buen comportamiento


lineal que permite que puedan ser calibrados para obtener medidas m´as precisas. Adem´as, en cualquier


caso hay que tener en cuenta que son porcentajes de error similares a los introducidos por la propia


instalaci´on del tubo de Pitot y est´atica.


Dentro de la familia ASDX, Honeywell ofrece sensores de presi´on absoluta y diferencial, con diferentes


rangos de medida. Cuanto m´as ajustado est´e este rango a la variable que se desea medir, mayor


resoluci´on se tendr´a en la medida. Los rangos se determinan f´acilmente dadas las actuaciones previstas


del avi´on.


1. Sensor de presi´on est´atica: es el sensor de tipo absoluto. Seg´un la atm´osfera est´andar, y suponiendo


que el techo m´aximo operativo de C´efiro es de 3000 m, las presiones esperables se hallan en el


intervalo que va de 701 hPa (10,168 psi) en el techo a 1013 hPA (14,69 psi) a nivel del mar. El sensor


cuyo rango es de 0 − 15 psi es el m´as adecuado, ya que no se esperan presiones mucho mayores que


1013 hPa.


2. Sensor de presi´on din´amica: es el sensor de tipo diferencial, una de sus entradas ser´a la toma de


presi´on de remanso y la otra la de presi´on est´atica. La presi´on din´amica a medir va desde los 0 Pa


que se tienen con el avi´on en reposo y sin viento, a la que corresponde a la velocidad m´axima de


dise˜no a nivel del mar, donde la densidad es mayor. La velocidad m´axima de crucero a nivel del


mar es 140 km/h, (39 m/s). Considerando adem´as una velocidad m´axima de dise˜no de 200 km/h


(55,5 m/s) el nivel m´aximo de presi´on din´amica esperado es 18,528 kPa (0,268 psi), por lo que se ha


seleccionado el sensor de menor rango disponible, de 0 − 1 psi.


182 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Un aspecto interesante que cabe mencionar sobre la precisi´on de este sistema de medida, es que la


precisi´on de la velocidad aerodin´amica proporcionada va creciendo con la velocidad de vuelo. Hay que


tener en cuenta que los sensores de presi´on son medidores digitales, por lo que el dato de salida no


es una se˜nal continua, sino que tiene una resoluci´on determinada (llamada paso de cuantizaci´on). Por


ejemplo, el sensor diferencial es incapaz de detectar variaciones de presi´on por debajo de 5,16 Pa.


Teniendo en cuenta que la presi´on din´amica es una funci´on cuadr´atica de la velocidad, el error


en velocidad introducido por una variaci´on de presi´on din´amica de 5,16 Pa tendr´a distinto efecto a


distintas velocidades (ver figura 5.19). Por ejemplo, la m´ınima velocidad que se podr´a detectar vendr´a


dada precisamente por la correspondiente a una presi´on din´amica igual al paso de cuantizaci´on del



sensor, que a nivel del mar viene dada por V min = �



2 · 5,16/ρ sl = 2,9 m/s.



N´otese que esto supone un error importante, sin embargo, hay que tener en cuenta que durante la


operaci´on normal del avi´on no se alcanzar´an esas velocidades tan bajas, ya que la velocidad equivalente


de entrada en p´erdida de la aeronave se sit´ua en torno a V stall = 13 m/s (que es equivalente a una


presi´on din´amica de 103,51 Pa). En estas condiciones, el error en velocidad introducido por el paso



de cuantizaci´on es ∆V = �



2 · (103,51 + 5,16) /ρ sl − 13 = 0,31 m/s. Se trata de un error bastante



m´as reducido (2.5 %), que ir´a disminuyendo progresivamente al aumentar la velocidad de vuelo de la


aeronave.


Figura 5.19: Variaci´on del efecto del error del sensor en la medici´on de velocidad aerodin´amica.

### 5.3. Sistema de medida del ´angulo de ataque y ´angulo de resbalamiento


De los sistemas normalmente usados para medir la orientaci´on del avi´on respecto a la corriente


incidente (los cuales se introdujeron en la secci´on 5.1.1), la opci´on m´as adecuada para el avi´on con el


que se est´a trabajando es la que se basa en veletas y potenci´ometros.


Entre las razones que permiten decantarse por esta opci´on, cabe decir que se trata de un sistema


sencillo, con peso y coste reducido y de f´acil instalaci´on. Adem´as, estas veletas pueden ser integradas


f´acilmente en la lanza de anemometr´ıa propuesta en la secci´on anterior, de manera que se pueden alejar


de la influencia aerodin´amica del avi´on, lo que permite conseguir mayor precisi´on en las medidas.


5.3. SISTEMA DE MEDIDA DE ANGULO DE ATAQUE Y RESBALAMIENTO [´] 183


Adem´as, otro factor que hay que tener en cuenta es que el sistema de medida basado en veletas es

el de m´as f´acil calibraci´on. As´ı, si se considera despreciable la influencia aerodin´amica del morro [4] y


se supone una operaci´on ideal en la que las veletas est´an perfectamente alineadas con la corriente,


´unicamente ser´ıa necesario un transportador de ´angulos para relacionar las tensiones medidas con el


potenci´ometro con las deflexiones de las veleta. De este modo, con esta sencilla operaci´on de calibraci´on


se tendr´ıa una primera estimaci´on de los ´angulos ataque y resbalamiento del avi´on.


Por contra, si se hubieran considerado sensores de orientaci´on del avi´on basados en diferencias de


presiones (como los descritos en la introducci´on), se hubiera necesitado realizar una calibraci´on m´as


exhaustiva para comenzar a obtener medidas satisfactorias. Por su ubicaci´on en el fuselaje del avi´on,


estos sistemas se ven m´as influenciados por la interferencia aerodin´amica que genera ´este. De este


modo, como se puede ver en [Grac 58] Para obtener lecturas correctas, es necesario realizar ensayos


en t´unel aerodin´amico, junto con ensayos en vuelo.


El problema radica en que con los medios de los que se dispone en esta tesis, no se pueden realizar


ensayos en vuelo de calibraci´on (ya que no se dispone de otro sistema de medida de ´angulos de orienta

ci´on con el que comparar), ni tampoco se pueden realizar ensayos adecuados en el t´unel aerodin´amico,


ya que, hasta la fecha, no se dispone de la capacidad para instalar un modelo del avi´on en el t´unel y


realizar barridos en ´angulos de orientaci´on.


Por otra parte, tambi´en hay que decir que al contrario de lo que ocurre con los sistemas de Pitot


y est´atica, en la literatura no se disponen de estudios tan detallados que permitan predecir el error


previsible en funci´on de la geometr´ıa de las veletas o de la instalaci´on del avi´on.


A falta de esta base te´orica, se va a proponer un dise˜no de las veletas basado en el sistema de


anemometr´ıa propuesto por el NACA en [Rich 59]. En este sentido, en la figura 5.20 puede verse la


geometr´ıa adoptada por estos elementos. La base del sistema es una pieza que permite el acoplamiento

a la lanza de anemometr´ıa, en la que se instala el potenci´ometro para medir ´angulos [5] . Para separar la


veleta de la interferencia aerodin´amica de propia lanza, se ha incorporado un tubo, en cuyo interior


se encuentra en eje de rotaci´on de cada veleta.


Para minimizar los posibles errores, se ha equilibrado la veleta para que tenga su centro de gravedad


lo m´as cercano posible al eje de rotaci´on. Esto permitir´a evitar que se produzcan ´angulos de flotaci´on,


por lo que las veletas permanecer´an alineadas con la direcci´on local de la corriente incidente.


En cuanto a la interferencia aerodin´amica del fuselaje, en [Grac 58] se presentan algunos resultados


en los que se muestra c´omo var´ıa el ´angulo de ataque local en funci´on de lo adelantada que se coloque


la veleta en la lanza de anemometr´ıa. De este trabajo se ha extra´ıdo la figura 5.21, donde puede verse


que si la veleta se sit´ua a una distancia superior a 1.5 di´ametros del fuselaje, el efecto del fuselaje en


el ´angulo de ataque local que ve la veleta es muy peque˜no.


4 Como se ver´a m´as adelante, las veletas se ubican en la lanza de anemometr´ıa suficientemente alejadas del
morro del avi´on, por lo que la interferencia aerodin´amica es peque˜na.
5 Se han usado potenci´ometros multivuelta de l´amina resistiva, con montaje en divisor de tensi´on. A la hora
de su selecci´on, se ha buscado la mayor linealidad posible, con el fin de mitigar en la medida de lo posible los
errores debidos a este sensor.


184 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Cuerpo principal





Carcasa del eje


Potenciómetro



Figura 5.20: Esquema de una de las veletas empleadas en el sistema de datos aerodin´amicos


Figura 5.21: Variaci´on del ´angulo de ataque local con la distancia al fuselaje. Datos obtenidos
para un morro ojival, con punta redondeada, a M = 0,8.

### 5.4. Dise˜no de la lanza de anemometr´ıa


En base a todas las consideraciones anteriores, a continuaci´on se va a mostrar la configuraci´on final


del sistema de datos aerodin´amicos dise˜nado para el avi´on con el que se est´a trabajando en esta


tesis.


5.4. DISE NO DE LA LANZA DE ANEMOMETR [˜] [´] IA 185


Como se ha comentado antes, se ha optado por ubicar tantos las sondas de presi´on como las veletas


de ´angulo de ataque y resbalamiento en una lanza de anemometr´ıa. Esto permite alejar todos estos


sensores de la interferencia aerodin´amica producida por el propio avi´on, en el fin de tener una medida


con la mayor precisi´on posible.


A continuaci´on, se resumen las decisiones de dise˜no que han dado lugar al sistema de anemometr´ıa


final, algunas de las cuales ya han sido descritas en secciones anteriores:


Veletas de ´angulo de ataque y resbalamiento. Se han dise˜nado seg´un la figura 5.20. Para evitar la


interferencia aerodin´amica del fuselaje, deber´an colocarse a 1.5 di´ametros del comienzo del morro.


Los potenci´ometros deber´an instalarse dentro del tubo principal de la lanza de anemometr´ıa, lo


que limitar´a la secci´on m´ınima de dicho tubo (se ha considerado aceptable un tubo de 30 mm de


di´ametro exterior).


Toma de presi´on de remanso. Cabeza de secci´on exterior recta, con una entrada c´onica de ´angulo


de generatriz de 15 [◦] . Tanto la toma de est´atica como la de remanso se han fabricado en un tubo


de 20 mm de di´ametro, lo que obliga a instalar un cuello adaptador para acoplarlo con la secci´on


principal de la lanza de anemometr´ıa donde se instalan las veletas.


Toma de presi´on de est´atica. Para evitar la interferencia aerodin´amica de la cabeza de la lanza,


del morro y del cuello adaptador, se han ubicado los orificios de la toma de presi´on est´atica seg´un


lo dispuesto en la figura 5.18. En cuanto a los orificios, se han realizado 10 taladros de 1 mm de


di´ametro, dispuestos seg´un la figura 5.14, con el fin de ampliar la insensibilidad ante cambios en el


´angulo de ataque.


El resultado del proceso de dise˜no es el que puede verse en la figura 5.22, donde se muestra una pa

nor´amica de la lanza de anemometr´ıa completa. Una visi´on m´as detallada se muestra en la figura 5.25,


en la que se muestra el despiece completo del sistema, con todos los elementos que lo constituyen. Por


otra parte, en la figura 5.23, puede ver una instant´anea del anclaje del sistema de datos aerodin´amicos


en el fuselaje del avi´on, donde se han instalado adem´as los circuitos con los sensores de presi´on y la


adaptaci´on de se˜nales de los potenci´ometros.


Adem´as, para ubicar el sistema de anemometr´ıa dentro del dise˜no del avi´on, en la figura 5.24 se


presenta una vista del C´efiro UAV, con la lanza de anemometr´ıa instalada en el morro. Se puede


apreciar aqu´ı el tama˜no relativo del sistema de anemometr´ıa respecto al avi´on en su conjunto, al


mismo tiempo que permite ver la distancia caracter´ıstica entre las tomas de presi´on y el cuerpo del


avi´on.


Finalmente, hay que mencionar que de acuerdo con los objetivos establecidos en la introducci´on de


este cap´ıtulo, todo el sistema de anemometr´ıa ha sido desarrollado y construido en el Laboratorio de


Ingenier´ıa Aeroespacial, lo cual ha permitido disponer de un sistema de datos aerodin´amicos con la


precisi´on adecuada y con un coste dentro de las limitaciones de esta tesis. Este proceso de dise˜no y


construcci´on ha sido recogido en el Proyecto Fin de Carrera [Andr 10], dirigido por el autor de esta


disertaci´on.


186 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Figura 5.22: Vista general del dise˜no de lanza de anemometr´ıa.


Figura 5.23: Imagen del punto de anclaje del sistema de anemometr´ıa, donde se aprecia adem´as
la instalaci´on de los sensores de presi´on y al placa de interfaz de los potenci´ometros.


5.4. DISE NO DE LA LANZA DE ANEMOMETR [˜] [´] IA 187


Figura 5.24: Vista del C´efiro UAV con el sistema de anemometr´ıa instalado


188 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


Figura 5.25: Despiece del dise˜no de lanza de anemometr´ıa.


5.5. ENSAYOS EN T UNEL AERODIN [´] AMICO [´] 189

### 5.5. Ensayos en t´unel aerodin´amico


Para garantizar la precisi´on del sistema de anemometr´ıa, es necesario realizar una campa˜na de


ensayos que permita identificar las condiciones de operaci´on en las que las medidas del sistema son


aceptables. Al mismo tiempo, esto puede servir para estimar los errores introducidos en funci´on de las


condiciones de vuelo, de manera que se pueda realizar una calibraci´on del sistema de anemometr´ıa,


compensando dichos errores para obtener una precisi´on a´un mayor.


Desde el punto de vista de los sistemas de anemometr´ıa convencionales, las pruebas de calibraci´on


requieren un campa˜na exhaustiva de ensayos, tanto en t´unel de viento como en vuelo. Sin embargo,


teniendo en cuenta las particularidades de esta tesis, la capacidad de ensayos es limitada. As´ı, por un


lado no resulta posible realizar ensayos en vuelo, ya que se carecen de los elementos necesarios para


ejecutarlos (no se dispone de aviones perseguidores o de otros sistemas de anemometr´ıa auxiliares


como los que se suelen emplear en la calibraci´on de los sistemas convencionales).


Por otro lado, aunque en el Departamento de Ingenier´ıa Aeroespacial y Mec´anica de Fluidos se


dispone de un t´unel de viento con un rango de velocidades acorde con las necesidades de C´efiro, las


opciones de ensayo fueron limitadas durante el desarrollo de esta tesis, debido a restricciones de la


c´amara de ensayo y a limitaciones de disponibilidad del t´unel.


Pese a estas limitaciones, se han podido hacer algunos ensayos para comprobar las caracter´ısticas


del sistema de datos aerodin´amicos que se ha desarrollado. As´ı, por un lado, para garantizar que los


rangos de insensibilidad estimados en la secci´on 5.2.1 se cumplen en la realidad, se realiz´o un montaje


de la secci´on de toma de presiones en el t´unel, realizando una campa˜na de ensayos para comprobar la

influencia de los ´angulos de orientaci´on de la corriente, as´ı como de la velocidad de vuelo. [6]


Por otra parte, para comprobar la integraci´on avi´on – sistema de anemometr´ıa, se plante´o otro


ensayo en el que se instal´o el morro de la aeronave con el sistema de anemometr´ıa en la c´amara de


ensayos, realizando ensayos a distintas velocidades. Este ensayo permite instalar en la bodega del avi´on


toda la avi´onica utilizada en los vuelos reales, de manera que permite usar tanto los sensores como los


sistemas de adquisici´on embarcados. Esto permite calcular la funci´on de calibraci´on real que permite


relacionar las tensiones medidas de los sensores con la velocidad real de la aeronave.

##### 5.5.1. Ensayos de insensibilidad del sistema de Pitot y est´atica


Como se ha mencionado anteriormente, uno de los problemas que presenta el dise˜no de tomas de


presi´on en sistemas de anemometr´ıa de aviones es la variabilidad en el ´angulo de incidencia respecto


a la corriente que puede tener el avi´on. Hay que tener en cuenta que las sondas de presi´on est´an fijas


en el avi´on, por lo que tendr´an la misma orientaci´on respecto a la corriente exterior que la propia


aeronave. Por tanto, para tener una buena medida de la velocidad y de la altitud-presi´on en cualquier


condici´on de vuelo, es necesario asegurarse que el error cometido en la medida de estas presiones al


6 Por restricciones de la c´amara de ensayos del t´unel en el momento de realizar las mediciones, no se pudo
instalar la lanza de anemometr´ıa completa (lo cual hubiera servido para ver adem´as el comportamiento de las
veletas). Por tanto, se deja esta tarea en la lista de trabajos futuros a llevar a cabo para mejorar el sistema.


190 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


variar los ´angulos de ataque y resbalamiento, se mantiene dentro de unos m´argenes aceptables.


Esta insensibilidad respecto a ´angulos de ataque y resbalamiento ha sido uno de los condicionantes


de dise˜no de la lanza de anemometr´ıa descrita en la secci´on anterior, para lo cual se realiz´o un an´alisis


de errores previstos en funci´on de la configuraci´on adoptada, los cuales se basaban estudios publicados


por el NACA. No obstante, para tener constancia de que se ha alcanzado este objetivo, en esta secci´on


se van a presentar algunos ensayos realizados en t´unel de viento en los que se someti´o el sistema de


Pitot y est´atica construido en esta tesis a distintas condiciones de vuelo.


Hay que decir que por restricciones del t´unel de viento, no se pudo instalar el morro del avi´on con la


lanza de anemometr´ıa completa (ya que en esas condiciones no se pod´ıa variar el ´angulo de ataque del


montaje), por lo que se tuvo que ensayar la secci´on de medida de presiones (ver figura 5.25) de forma


aislada. No obstante, en base a los estudios publicados por el NACA, la distancia entre las tomas


de presi´on y el fuselaje es suficientemente grande como para considerar que los errores debidos a la


interferencia ser´an peque˜nos.


Figura 5.26: Montaje realizado en el ensayo de insensibilidad del sistema de Pitot y est´atica. A
la izquierda se puede ver el montaje de las sondas de presi´on sobre un sistema rotatorio para
controlar la inclinaci´on respecto a la corriente incidente. En el lado derecho se muestra una
panor´amica general de la c´amara de ensayos del t´unel, pudiendo apreciarse en la parte superior
el sistema de Pitot y est´atica del t´unel, usado como referencia.


Entrando en el montaje empleado, en el lado izquierdo de la figura 5.26 se puede apreciar la ins

talaci´on en el t´unel de la secci´on de tomas de presiones de la lanza de anemometr´ıa, ubicada en una


plataforma giratoria que permite controlar el ´angulo de ataque que ve la sonda de presiones. Por otra


parte, en el lado derecho de la figura se aprecia una panor´amica general de la c´amara de ensayos del


t´unel, observ´andose el sistema de Pitot y est´atica de referencia, instalado en la parte superior de la


c´amara de ensayos.


Adem´as, para realizar las medidas, se emple´o el sistema de medida de presiones incorporado en el


t´unel, ya que ofrece mayor precisi´on que los sensores de presi´on embarcados. Se consigue as´ı eliminar


los errores introducidos por estos sensores, centrando el an´alisis en caracterizar la insensibilidad del


sistema de medida de presiones ante cambios en el ´angulo de ataque y de resbalamiento.


5.5. ENSAYOS EN T UNEL AERODIN [´] AMICO [´] 191


A la hora de ejecutar los ensayos, se plantearon dos tandas de medidas. En primer lugar, se analiz´o


el efecto del ´angulo de ataque, recogiendo muestras con velocidades correspondientes al 40 %, 60 %

y 80 % de potencia del t´unel [7], de manera que para cada velocidad del t´unel, se recogieron datos a


´angulos de ataque que van desde −20 [◦] a 20 [◦], en incrementos de 5 [◦] . Es importante se˜nalar que la


falta de simetr´ıa en la distribuci´on de los orificios de la toma de presi´on est´atica de la configuraci´on


empleada (ver figura 5.14), hace que sea necesario explorar el comportamiento tanto a ´angulos de


ataque positivos como negativos.


Del mismo modo, a continuaci´on se gir´o la sonda 90 [◦] para poder analizar el comportamiento de la


misma ante variaciones del ´angulo de resbalamiento, realizando medidas para los mismos reg´ımenes


de funcionamiento del t´unel, y para ´angulos de resbalamiento de 0 [◦], 5 [◦], 10 [◦] y 15 [◦] . N´otese que en este


caso la distribuci´on de orificios de presi´on est´atica s´ı es sim´etrica, lo cual permite reducir el n´umero


de situaciones exploradas.


A la hora de ensayar cada una de las configuraciones descritas en los p´arrafos anteriores, para


cada condici´on de ensayo (velocidad y ´angulo de orientaci´on), se tomaron 100 muestras de presiones


espaciadas 0.3 segundos. A la hora de la representaci´on, se escogi´o el valor medio de cada secuencia


de muestreo tomada en cada configuraci´on.


Entrando a comentar los resultados obtenidos, en la figura 5.27 puede verse el error relativo en


presi´on din´amica respecto a la medida de referencia del sistema de Pitot y est´atica del t´unel, en


funci´on del ´angulo de ataque y de velocidad del t´unel. Comparando los resultados con la tabla 5.1,


puede verse como los errores obtenidos entran dentro del rango esperado debido al dise˜no del sistema


de anemometr´ıa, manteni´endose el error por debajo del 2 % en el rango de ´angulos de ataque que cabe


esperar durante la operaci´on normal de la aeronave.


Por otra parte, tambi´en es destacable el efecto de la distribuci´on de orificios en la toma de presi´on


est´atica, desplazando el rango de insensibilidad hacia ´angulos de ataque positivos. Esto permite una


mejor estimaci´on de la velocidad aerodin´amica en condiciones de vuelo a baja velocidad, en las que se


incrementa el ´angulo de ataque.


Del mismo modo, en la figura 5.28 puede verse c´omo var´ıa el error relativo en la presi´on est´atica


en funci´on del ´angulo de ataque al que se encuentre la lanza de anemometr´ıa. Al igual que en caso


anterior, los errores obtenidos en el rango de ´angulos de ataque de operaci´on permanecen por debajo


del 2 %, al mismo tiempo que el rango de insensibilidad se desplaza de la misma forma hacia la zona


de ´angulos de ataque positivos.


Pasando a comprobar el comportamiento ante variaciones en el ´angulo de resbalamiento, pueden


verse en las figuras 5.29 y 5.30 los errores relativos en la presi´on din´amica y en la presi´on est´atica


respectivamente, ante variaciones en este ´angulo de orientaci´on. Como se ha mencionado antes, s´olo


se representan ´angulos de resbalamiento positivos debido a la simetr´ıa del problema.


En general, se aprecia como el rango de insensibilidad se ha visto disminuido, de manera que los


errores permanecen acotados hasta ´angulos de resbalamiento de 5 [◦], creciendo notablemente a partir


de ah´ı. Este comportamiento es debido a la distribuci´on de orificios de la toma de presi´on est´atica


7 En las figuras que se mostrar´an a continuaci´on se ver´a la velocidad media correspondiente a cada potencia.


192 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


0.09



0.08


0.07





0.06


0.05


0.04


0.03


0.02


0.01


0

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|m/s<br>m/s|Col11|Col12|
|---|---|---|---|---|---|---|---|---|---|---|---|
||||||||~~V~~me<br>~~V~~|an~~ = 13.6~~<br>~~ = 17.8~~|~~m/s~~<br>~~m/s~~|~~m/s~~<br>~~m/s~~|~~m/s~~<br>~~m/s~~|
|||||||||||||
||||||||~~me~~<br>Vme|~~an~~<br>an = 22 m|/s|||
|||||||||||||
|||||||||||||
|||||||||||||
|||||||||||||
|||||||||||||
|||||||||||||
|||||||||||||
|||||||||||||
|||||||||||||

−20 −15 −10 −5 0 5 10 15 20

Angulo de ataque [deg]


Figura 5.27: Error de la presi´on din´amica medida por el sistema de anemometr´ıa respecto al
tubo de Pitot calibrado del t´unel en funci´on del ´angulo de ataque.


−0.01


−0.02


−0.03


−0.04


−0.05


−0.06


−0.07



−0.08


−0.09





−0.1

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|Col11|Col12|Col13|
|---|---|---|---|---|---|---|---|---|---|---|---|---|
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||~~V~~mean~~ =~~<br>Vmean =|~~3.6 m/s~~<br>17.8 m/s|||
||||||||||||||
||||||||||Vmean =|22 m/s|22 m/s||
||||||||||||||

−20 −15 −10 −5 0 5 10 15 20

Angulo de ataque [deg]


Figura 5.28: Error de la presi´on est´atica medida por el sistema de anemometr´ıa respecto al tubo
de Pitot calibrado del t´unel en funci´on del ´angulo de ataque.


5.5. ENSAYOS EN T UNEL AERODIN [´] AMICO [´] 193


que se ha adoptado. As´ı, al ubicar orificios ´unicamente en las zonas superior e inferior de la toma


de presi´on est´atica, se favorece la precisi´on ante cambios en el ´angulo de ataque, pero se empeora el


comportamiento ante variaciones en el ´angulo de resbalamiento.


No obstante, hay que tener en cuenta que en condiciones normales de operaci´on, la aeronave mantiene


un vuelo sim´etrico, lo cual se traduce en ´angulos de resbalamiento casi nulos.


A la vista de estos resultados, puede concluirse que el dise˜no de las tomas de presiones ha resultado


satisfactorio, mostrando una precisi´on adecuada en el rango de velocidades, ´angulos de ataque y ´angulos


de resbalamiento que pueden encontrarse durante la operaci´on normal de la aeronave.

##### 5.5.2. Ensayo del sistema completo integrado en el morro


Una vez comprobado el buen funcionamiento de las tomas de presi´on frente a variaciones en los


´angulos de ataque y resbalamiento, se decidi´o realizar en el t´unel una prueba funcional de todo el


sistema en su conjunto (avi´on y sistema de anemometr´ıa). Esto permite realizar una simulaci´on del


comportamiento todo el sistema de lectura de datos aerodin´amicos (lanza de anemometr´ıa, sensores y


computador de vuelo para la adquisici´on de datos) en condiciones de operaci´on similares a las de un


vuelo real.


Como se puede ver en la figura 5.31, se instal´o el morro del C´efiro UAV (incluyendo el sistema de


anemometr´ıa) en una bancada instalada en la c´amara de ensayos del t´unel. En la bodega de carga de


la aeronave se instalaron tanto los circuitos con los sensores de presi´on y acondicionadores de se˜nales


de los potenci´ometros (ver figura 5.23), como el computador de vuelo encargado de la adquisici´on de


datos para su posterior an´alisis (en el cap´ıtulo 7 se profundizar´a en el desarrollo de este sistema).


As´ı, a diferencia de los experimentos de la secci´on anterior, en esta ocasi´on son los sensores de pre

si´on embarcados en el avi´on los encargados de realizar las medidas correspondientes. En este caso,


se implement´o adem´as en el computador de vuelo la lectura de una nueva se˜nal de entrada, corres

pondiente a la salida del sistema de medida de presiones instalado en el t´unel (el cual proporciona


una salida anal´ogica lineal con la presi´on medida, la cual se us´o para que el computador embarcado


pudiera registrar en tiempo real la velocidad medida por el t´unel).


Con este montaje, se realiz´o un barrido con distintas velocidades del t´unel de viento, registrando


muestras correspondientes a distintos puntos de operaci´on. Hay que comentar que debido a las restric

ciones del montaje, no se pudo realizar un barrido en ´angulo de ataque y resbalamiento, de manera


que todas las muestras se tomaron con el fuselaje alineado con la corriente incidente. No obstante,


a la vista de los resultados de insensibilidad mostrados en la secci´on anterior, cabe esperar que el


comportamiento mostrado con este ensayo sea extrapolable a ´angulos de orientaci´on dentro de las


zonas de insensibilidad descritas anteriormente.


Entrando a comentar los resultados obtenidos, en la figura 5.32 se puede ver como en general, el


sistema de anemometr´ıa dise˜nado en este cap´ıtulo proporciona medidas adecuadas de la velocidad de


vuelo, las cuales se aproximan a las que indica el sistema de Pitot y est´atica de referencia instalado


en el t´unel. Puede verse como la precisi´on de las medidas se va incrementando con la velocidad del


194 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


0.16


0.14


0.12


0.1


0.08


0.06


0.04



0.02





0

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|Col11|Col12|Col13|
|---|---|---|---|---|---|---|---|---|---|---|---|---|
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||~~V~~m<br>V|ean~~ = 13~~<br> = 17|~~.6 m/s~~<br>.8 m/s||
||||||||||~~m~~<br>Vm|~~ean~~<br>ean = 22|m/s||
||||||||||||||

0 2 4 6 8 10 12 14 16 18 20

Angulo de resbalamiento [deg]


Figura 5.29: Error de la presi´on din´amica medida por el sistema de anemometr´ıa respecto al
tubo de Pitot calibrado del t´unel en funci´on del ´angulo de resbalamiento. Debido a la simetr´ıa
del sistema de Pitot y est´atica, s´olo se han ensayado ´angulos de resbalamiento positivos.


0



−0.02





−0.04


−0.06


−0.08


−0.1


−0.12


−0.14


−0.16

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|Col10|Col11|Col12|Col13|
|---|---|---|---|---|---|---|---|---|---|---|---|---|
||||||||||~~V~~<br>V|mean~~ =~~<br> =|~~13.6 m/~~<br>7.8 m/|~~s~~<br>s|
||||||||||V|~~mean~~<br>mean =|22 m/s||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||
||||||||||||||

0 2 4 6 8 10 12 14 16 18 20

Angulo de resbalamiento [deg]


Figura 5.30: Error de la presi´on est´atica medida por el sistema de anemometr´ıa respecto al tubo
de Pitot calibrado del t´unel en funci´on del ´angulo de resbalamiento. Debido a la simetr´ıa del
sistema de Pitot y est´atica, s´olo se han ensayado ´angulos de resbalamiento positivos.


5.5. ENSAYOS EN T UNEL AERODIN [´] AMICO [´] 195


Figura 5.31: Montaje del conjunto sistema de anemometr´ıa – fuselaje del avi´on en t´unel aerodin´amico.


t´unel, efecto achacable al comportamiento discreto de los sensores de presi´on anteriormente mencio

nados.


En este sentido, se aprecia c´omo las medidas de velocidad con el t´unel parado tienen un error notable,


mostr´andose lecturas del orden de los 3 m/s, lo cual est´a dentro de rango de error a baja velocidad


que se produce debido al paso de cuantizaci´on de los sensores de presi´on.


Para constatar este aumento de la precisi´on del sistema con la velocidad de vuelo, en la figura 5.33


se muestra el error relativo de las medidas obtenidas por el sistema de anemometr´ıa dise˜nado aqu´ı,


respecto a las medidas proporcionadas por el sistema de Pitot y est´atica de referencia instalado en el


t´unel. Para una representaci´on m´as clara, se han obviado las muestras obtenidas con el t´unel parado,


ya que en ese caso carece de sentido definir el error relativo.


Al hilo de lo que se comentaba antes, se puede ver como el error relativo a bajas velocidades es


considerable, superando el 30 % en algunas muestras. Sin embargo, a medida que se va aumentando


la velocidad (llegando al r´egimen de velocidades operativas del avi´on), se aprecia c´omo este error se


va reduciendo considerablemente, de manera que a partir de los 9 m/s se mantiene en una banda de


±3 %, valor esperable teniendo la precisi´on de los sensores empleados y el estudio de la configuraci´on


del sistema de medida de presiones de la secci´on 5.2.


196 CAP [´] ITULO 5. DISE NO DEL SISTEMA DE DATOS AERODIN [˜] AMICOS [´]


16


14


12


10


8


6


4



2





0

|Col1|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||||
|||||||~~uestras~~||
|||||||Calibracio|n ideal|
|||||||||

0 2 4 6 8 10 12 14 16

V [m/s]
EAS,tunel


Figura 5.32: Velocidad medida por el sistema de anemometr´ıa en funci´on de la velocidad captada
por el sistema de Pitot y est´atica del t´unel. La l´ınea continua representa la recta de calibraci´on
ideal, en la que ambas medidas coincidir´ıan.


0.05


0


−0.05


−0.1


−0.15


−0.2


−0.25


−0.3


−0.35
0 2 4 6 8 10 12 14 16

V [m/s]
EAS,tunel


Figura 5.33: Error relativo de la velocidad medida por el sistema de anemometr´ıa respecto a la
velocidad de referencia del t´unel, en funci´on de la velocidad del t´unel.


# Cap´ıtulo 6 Dise˜no del Sistema de Navegaci´on

### 6.1. Introducci´on

Se define la navegaci´on como el conjunto de t´ecnicas para desplazarse de forma ordenada entre


dos puntos conocidos, origen y destino, siguiendo una cierta trayectoria. Dentro de estas t´ecnicas, es


crucial el desarrollo de sistemas que permitan obtener (o siendo m´as precisos, estimar) la posici´on,


velocidad y actitud de la aeronave en cualquier instante. Estos sistemas son los denominados sistemas


de navegaci´on, y su tarea es realizar dicha estimaci´on a partir de las medidas que se obtienen de los


sensores disponibles en la aeronave.


La historia de los sistemas de navegaci´on se remonta a tiempos remotos. Los navegantes de la


Antig¨uedad eran capaces de estimar la latitud tomando medidas de astros en el cielo (por ejemplo, la


elevaci´on de la estrella polar o del Sol a mediod´ıa); este tipo de navegaci´on es conocida como navegaci´on


astron´omica, pero no permit´ıa determinar la longitud debido a la ausencia de relojes que tuvieran la


precisi´on adecuada (lo que tuvo que esperar casi hasta el siglo XIX). Otra t´ecnica de navegaci´on (que


emple´o Crist´obal Col´on) es la navegaci´on a estima, una versi´on primitiva de la navegaci´on inercial que


se basa en medir la velocidad y el rumbo para estimar el desplazamiento. En el siglo XX fue cuando


se produjeron los mayores avances en navegaci´on, con el desarrollo de las primeras IMUs (despu´es


de la Segunda Guerra Mundial) y los primeros sistemas de navegaci´on satelitales (a partir de los


a˜nos 70). Pero no fue sino hasta la d´ecada de los 90 cuando se produjo una aut´entica explosi´on en el


campo, fundamentalmente debido a la disponibilidad de sensores de muy bajo coste tales como IMUs


desarrolladas con tecnolog´ıa de sistemas microelectromec´anicos (MEMS).


En la actualidad, cualquier aeronave (y muchos otros dispositivos, como tel´efonos m´oviles) dispone


de una gran diversidad de sensores, que pueden emplearse para obtener total o parcialmente las


variables de que debe estimar el sistema de navegaci´on. Por ejemplo, a partir de las medidas de la


IMU (y empleando un modelo adecuado de Tierra y un modelo gravitatorio) es posible, mediante los


algoritmos de la navegaci´on inercial (que en esencia consisten en integrar las ecuaciones de la mec´anica


del vuelo), y a partir de una estimaci´on inicial, obtener posici´on, velocidad y actitud en todo momento.


Igualmente, los sistemas de navegaci´on satelitales (como el GPS) son capaces de proporcionar la


197


198 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]


posici´on y la velocidad, e incluso la actitud si se dispone de varias antenas en diferentes puntos de la


aeronave (si bien esto ´ultimo no es sencillo desde un punto de vista tecnol´ogico). Se dispone tambi´en


de otros sensores que pueden aportar informaci´on parcial sobre las variables de estado. Por ejemplo,


mediante anemometr´ıa se puede estimar la altitud a partir de la presi´on (como se describi´o en el


cap´ıtulo anterior). Igualmente, un magnet´ometro permite conocer la direcci´on del Norte magn´etico


respecto a la aeronave.


No obstante, cada una de estas soluciones de navegaci´on tiene tambi´en sus inconvenientes. La na

vegaci´on inercial permite obtener una estimaci´on casi continua (debido al alto ancho de banda de la


IMU), que no depende de se˜nales externas. Sin embargo, acumula deriva con el tiempo, ya que se basa


en integrar las ecuaciones del movimiento, de forma que los peque˜nos errores de medida y modelado se


van acumulando. Por otro lado, la navegaci´on GPS tiene un error peque˜no y acotado (siempre que sean


visibles suficientes sat´elites, lo que siempre sucede en la pr´actica salvo que el entorno presente muchos


obst´aculos), pero el ancho de banda es bajo (especialmente para receptores de bajo coste).


Con todo esto, el objetivo del sistema de navegaci´on es obtener una ´unica soluci´on de navegaci´on


(estimaci´on de posici´on, velocidad y actitud) fusionando toda la informaci´on que se obtiene de los


sensores. Idealmente, este procedimiento de fusi´on permitir´a obtener todas las ventajas de los diferentes


sensores (alto ancho de banda, error peque˜no y acotado en el tiempo) sin los inconvenientes de los


sistemas individuales. Para llevar a cabo este proceso es necesario usar un algoritmo de filtrado (es


decir, un observador para estimar la soluci´on de navegaci´on a partir de las medidas de los sensores).


Los primeros algoritmos (efectivos) de este tipo fueron desarrollados en los a˜nos 60 para misiones


espaciales y su uso en la actualidad es ubicuo, ya que permiten desarrollar sistemas de navegaci´on con


precisiones muy razonables empleando sensores de bajo coste.


En este cap´ıtulo se detalla un algoritmo de navegaci´on para llevar a cabo la fusi´on de sensores a


bordo de la aeronave, el Filtro Extendido Multiplicativo de Kalman (MEKF) en su versi´on discreta,


que ha sido desarrollado teniendo en cuenta los sensores disponibles (descritos en la secci´on 1.2). En la


secci´on 6.2 se realiza una breve revisi´on de la literatura de algoritmos de filtrado para poner en contex

to la contribuci´on del algoritmo desarrollado. Posteriormente, en la secci´on 6.3 se revisa el algoritmo


tradicional del Filtro de Kalman (KF) y su versi´on extendida (EKF), as´ı como la descripci´on de la


actitud mediante cuaterniones. A continuaci´on, en la secci´on 6.4 se describe el Filtro Extendido Mul

tiplicativo de Kalman discreto desarrollado en esta disertaci´on. Se finaliza en la secci´on 6.5 mostrando


el buen funcionamiento del filtro en simulaciones.

### 6.2. Antecedentes y contribuci´on


Existe una inmensa cantidad de publicaciones dedicada a los sistemas de navegaci´on y a los algoritmos


de filtrado, tanto a la teor´ıa como a su implementaci´on, por lo que s´olo se realizar´a una revisi´on somera


de la literatura.


En particular, en lo que se refiere a los algoritmos de navegaci´on, se pueden destacar diversos libros


modernos, como por ejemplo [Roge 01], que se centra en los sistemas de navegaci´on inercial y en el


6.2. ANTECEDENTES Y CONTRIBUCI ON [´] 199


estudio del error; el libro [Kapl 06] que describe en detalle la teor´ıa del sistema GPS; o referencias


m´as generales como [Grew 07], [Beki 07] o [Biez 99] que estudian ambos sistemas y su integraci´on.


En lo que se refiere a implementaci´on, se puede citar [Titt 05] que analiza los sensores usados en


la navegaci´on inercial moderna, o [Kayt 97] que describe los sistemas desde el punto de vista de la


avi´onica.


Entrando en los algoritmos de filtrado, el primer filtro efectivo, el filtro de Kalman (KF), fue desarro

llado por Rudolph E. Kalman, un ingeniero h´ungaro nacionalizado estadounidense. Present´o su filtro


a la NASA en 1960, y public´o sus resultados ese mismo a˜no (ver [Kalm 60]), aunque posteriormente


desarroll´o m´as la teor´ıa con ayuda de Bucy (ver [Kalm 61]), raz´on por la cual a veces el filtro se


denomina de Kalman-Bucy. El KF se caracteriza por ser un estimador ´optimo (en el sentido de que


minimiza la covarianza del error) y recursivo (no requiere almacenar toda la historia de las medidas


realizadas sino simplemente la ´ultima estimaci´on y la covarianza estimada del error).


No obstante, el KF, tal como se plante´o originalmente, s´olo sirve para sistemas lineales. As´ı, puesto


que muchos sistemas reales son no lineales (como es el caso de las ecuaciones que describen la nave

gaci´on a´erea), se han desarrollado multitud de extensiones no lineales, como el Filtro Extendido de


Kalman (EKF) (ver por ejemplo [Ande 79]). Aunque el EKF es la versi´on no lineal del KF m´as utiliza

da, existen muchos otros desarrollos, como filtros de particulas (PFs), filtros de Kalman “unscented”,


filtros adaptativos, o filtros recursivos exactos (ver por ejemplo [Daum 05]). El principal problema de


estos algoritmos es que se pierden las buenas propiedades del KF y no se garantiza la convergencia de


la soluci´on de navegaci´on a su valor real; por ello, la implementaci´on de este tipo de algoritmos no es


sencilla, si bien existe mucha literatura al respecto (v´ease, por ejemplo, la referencia [Grew 01]).


En esta disertaci´on se ha optado por un EKF adaptado a un tipo muy concreto de representaci´on


de actitud, como es la representaci´on mediante cuaterniones (ver [Hans 06] o [Hugh 04]). Este tipo de


representaci´on tiene muchas ventajas respecto a la representaci´on mediante ´angulos de Euler descrita


en el cap´ıtulo 2, como por ejemplo la ausencia de singularidades o la ausencia de funciones trigo

nom´etricas en las ecuaciones diferenciales cinem´aticas (que se transforman en ecuaciones bilineales),


con el ´unico inconveniente de tratarse de una representaci´on matem´atica y abstracta que necesita ser


transformada al final en ´angulos de Euler para poder interpretarse. Por tanto la tendencia moderna es


trabajar con cuaterniones internamente y s´olo usar ´angulos de Euler en la representaci´on final.


Como se describe en la secci´on 6.3, los cuaterniones de actitud son cuaternas de n´umeros con la ca

racter´ıstica de que la suma de sus cuadrados (es decir, el m´odulo del cuaterni´on) tiene valor unidad. Si


se formula el EKF de la forma tradicional (linealizando en torno a la estimaci´on con un error aditivo),


el cuaterni´on de actitud, en general, dejar´ıa de tener m´odulo unidad y por tanto no ser´ıa una represen

taci´on v´alida de actitud. Si bien t´ıpicamente se soluciona este problema renormalizando, es preferible


utilizar el llamado Filtro Extendido Multiplicativo de Kalman (MEKF) que formula la linealizaci´on


de una forma multiplicativa en vez de aditiva, utilizando el producto de cuaterniones. Este filtro fue


formulado por primera vez en el contexto de estimaci´on de actitud de veh´ıculos espaciales [Mark 03],


pero ya se han desarrollado aplicaciones a aeronaves [Bijk 08]. Recientemente, se han desarrollado este


tipo de filtros multiplicativos en el contexto de los llamados “Symmetry-Preserving Observers”(ver las


referencias [Bonn 08, Bonn 09]), es decir observadores que preservan la simetr´ıa del sistema (en este


200 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]


caso, el hecho de que el cuaterni´on invariante tenga m´odulo unidad, es una simetr´ıa del sistema). En


la referencia [Mart 10] se estudian las propiedades de convergencia de este tipo de filtros aplicados a


aeronaves.


La contribuci´on original de este cap´ıtulo es el desarrollo de un MEKF totalmente discreto (los


desarrollos de MEKF previos son fundamentalmente continuos, si bien la implementaci´on siempre


ha de ser discreta), en el que se aprovecha el hecho de que es posible obtener de forma anal´ıtica el


cuaterni´on resultante en cada instante de muestreo si se supone la velocidad angular constante durante


dicho instante de muestreo. Esta formulaci´on permite obtener todas las matrices necesarias para el


MEKF de forma anal´ıtica eliminando la necesidad de realizar una integraci´on num´erica, lo cual es


una ventaja a la hora de implementar el filtro. El autor de esta disertaci´on no ha encontrado en la


literatura este resultado o ninguna formulaci´on discreta equivalente.

### 6.3. Filtro de Kalman. Cuaterniones


En esta secci´on se describen los elementos b´asicos del MEKF discreto. En primer lugar se descri

be el KF, algoritmo que se usa sobre la linealizaci´on del sistema. En segundo lugar se describe la


representaci´on de actitud mediante cuaterniones que se usa en el MEKF.

##### 6.3.1. KF para sistemas lineales


En el filtro de Kalman discreto para sistemas lineales se considera el siguiente modelo discreto de


un sistema (tradicionalmente llamado proceso)


⃗x k+1 = A k ⃗x k + B k ξ [⃗] k, (6.1)


donde ⃗x k = ⃗x(t k ) es un proceso gaussiano con dimensi´on n x, A k es una matriz (que puede cambiar

en cada instante de tiempo t k ) de dimensi´on n x × n x, ξ [⃗] k es ruido blanco gaussiano de dimensi´on n ξ y

varianza Q k (el ruido del proceso), y B k es una matriz (que puede cambiar en cada instante de tiempo


t k ) de dimensi´on n x × n ξ .


En cada instante tambi´en se considera que se realiza una medida, representada por ⃗z k, y definida de


la siguiente forma


⃗z k+1 = H k+1 ⃗x k+1 + ⃗ν k+1, (6.2)


donde ⃗z es la medida, de dimensi´on n z, H k es una matriz (que puede cambiar en cada instante de


tiempo t k ) de dimensi´on n z × n x, y ⃗ν k es ruido blanco gaussiano de dimensi´on n ν y varianza R k (el


ruido de medida).


Finalmente se realiza la hip´otesis de que ⃗ν k y ξ [⃗] k son independientes, y que la condici´on inicial de ⃗x


es conocida y descrita por una gaussiana de la siguiente forma: ⃗x(t 0 ) ∼ N n x (ˆx 0, P 0 ).


6.3. FILTRO DE KALMAN. CUATERNIONES 201


Todo esto se puede resumir en el siguiente conjunto de ecuaciones


⃗x k+1 = A k ⃗x k + B k ξ [⃗] k,


⃗z k+1 = H k+1 ⃗x k+1 + ⃗ν k+1,

E[ξ [⃗] k ] = E[⃗ν k ] = [⃗] 0,

E[ξ [⃗] k ξ [⃗] j [T] []] = δ kj Q k,

E[⃗ν k ⃗ν j [T] []] = δ kj R k,

E[ξ [⃗] k ⃗ν j [T] []] = 0,


⃗x 0 ∼ N n x (ˆx 0, P 0 ).


ˆ
Por otra parte, se define la estimaci´on en t k de ⃗x k como [⃗] x k, mientras que la covarianza del error de

estimaci´on es P k = E[(⃗x k − [⃗] xˆ k )(⃗x k − [⃗] xˆ k ) [T] ].


As´ı, el objetivo del filtro de Kalman es, empleando el conocimiento de las ecuaciones arriba formu

ˆ
ladas, y a partir de las medidas ⃗z k, obtener la mejor estimaci´on posible, es decir, el valor de [⃗] x k

que minimiza P k .


Bajo las hip´otesis anteriores se tiene que el proceso ⃗x k tiene una distribuci´on normal

⃗x k ∼ N n x ( [⃗] x¯ k, P k ), donde la media [⃗] x¯ k y la covarianza P k verifican las siguientes ecuaciones


⃗x¯ k+1 = A k [⃗] x¯ k,


P k+1 = A k P k A [T] k [+][ B] [k] [Q] [k] [B] k [T] [.]


Si no se tuvieran medidas adicionales se podr´ıa tomar [⃗] x¯ k como estimaci´on, pero el problema es que la

covarianza siempre crece con el tiempo. La idea de Kalman es tomar [⃗] x¯ k como estimaci´on v´alida justo


ˆ
antes de tomar la medida ⃗z k+1 . Se va a denotar dicha estimaci´on “a priori” como [⃗] x [−] k+1 [y su covarianza]

como P k [−] +1 [.]


Si la estimaci´on fuera perfecta y la medida no tuviera error, se tendr´ıa que ⃗z k+1 = H k+1 [⃗] xˆ [−] k+1 [. Como]

no es as´ı, se actualiza la estimaci´on (“a posteriori”) de forma proporcional a la discrepancia


⃗xˆ [+] k+1 [=][ ⃗][x][ˆ] [−] k+1 [+][ K] [k][+1] [(][⃗z] [k][+1] [ −] [H] [k][+1] [⃗][x][ˆ] [−] k+1 [)][.] (6.3)


donde K k+1 es la ganancia de Kalman. Esta se determina para garantizar que la covarianza de [´]
⃗xˆ [+]
k+1 [, es decir][ P] k [ +] +1 [, sea la menor posible. Se puede demostrar que el valor de][ K] [k][+1] [ con esta propiedad]


es


−1
K k+1 = P k [−] +1 [H] k [T] +1 �H k+1 P k [−] +1 [H] k [T] +1 [+][ R] [k][+1] �, (6.4)


y que el valor de la covarianza a posteriori que se ha minimizado es


P k [+] +1 [= (][I][ −] [K] [k][+1] [H] [k][+1] [)][P] k [ −] +1 [.] (6.5)


Resumiendo, el algoritmo KF es como sigue:


202 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]


1. En el instante de tiempo t k+1, se supone que se dispone de la anterior estimaci´on que incluy´o


ˆ
tambi´en la ´ultima medida: [⃗] x [+] k [y su covarianza][ P] k [ +] [. Para][ k][ = 0 se toma][ ⃗][x][ˆ] 0 [+] [=][ ⃗][x][ˆ] [0] [ y][ P] 0 [ +] [=][ P] [0] [.]


2. En la fase de propagaci´on, se usa la ecuaci´on del sistema din´amico para calcular la estimaci´on a


priori


⃗ˆ ˆ
x [−] k+1 = A k [⃗] x [+] k [,]

P k [−] +1 = A k P k [+] [A] k [T] [+][ B] [k] [Q] [k] [B] k [T] [.]


3. Antes de tomar la nueva medida, calculamos la ganancia de Kalman de la forma


−1
K k+1 = P k [−] +1 [H] k [T] +1 �H k+1 P k [−] +1 [H] k [T] +1 [+][ R] [k][+1] � .


4. Se toma la nueva medida, calculando la estimaci´on a posteriori


⃗ˆ ⃗ˆ
x [+] = x [−]
k+1 k+1 [+][ K] [k][+1] [(][⃗z][(][t] [k][+1] [)][ −] [H] [k][+1] [⃗][x][ˆ] [−] k+1 [)][,]

P k [+] +1 = (I − K k+1 H k+1 )P k [−] +1 [.]


5. Se repite este proceso iterativamente para los siguientes valores de k.


Obs´ervese que si en alg´un instante de tiempo t k no se producen medidas basta con tomar H k nulo,


lo que en la pr´actica es igual a s´olo efectuar la fase de propagaci´on.

##### 6.3.2. Cuaterniones


En primer lugar se va a definir desde el punto de vista matem´atico qu´e es un cuaterni´on y el ´algebra de


cuaterniones, es decir las operaciones matem´aticas que se pueden realizar con ellos. Posteriormente se


explica su uso como representaci´on de la actitud de una aeronave y finalmente se definir´a el cuaterni´on


de error que se usa en el MEKF. El material contenido en esta secci´on se ha extra´ıdo de [Hugh 04] y


de [Mark 03].


6.3.2.1. Definici´on y ´algebra de cuaterniones


Se define un cuaterni´on [1] q como una terna de cuatro elementos






, (6.6)




q =









q 0

q 1

q 2

q 3



1 Existen algunos autores que denominan a los cuaterniones como par´ametros de Euler.


6.3. FILTRO DE KALMAN. CUATERNIONES 203


T
donde q 0 es la parte escalar del cuaterni´on y ⃗q = q 1 q 2 q 3 es la parte vectorial. De este modo,
� �

usando la notaci´on por bloques, se puede escribir



�



q =



q 0
� ⃗q



. (6.7)



Dados dos cuaterniones, q y q [′], se define el producto de ambos como



�



q ⋆q [′] =



q 0 [′] [q] [0] [ −] [⃗q][ ·][ ⃗q] [′]
� q 0 [′] [⃗q][ +][ q] [0] [⃗q] [′] [ +][ ⃗q][ ×][ ⃗q] [′]



, (6.8)



donde × es el producto vectorial y · el escalar. Este producto, que no es conmutativo, se puede expresar


matricialmente de dos formas
























. (6.9)













=




q 0 −q 1 −q 2 −q 3

q 1 q 0 −q 3 q 2

q 2 q 3 q 0 −q 1

q 3 −q 2 q 1 q 0









q 0 [′]
q 1 [′]
q 2 [′]
q 3 [′]



q ⋆q [′] =









q 0 [′] −q 1 [′] −q 2 [′] −q 3 [′]
q 1 [′] q 0 [′] q 3 [′] −q 2 [′]
q 2 [′] −q 3 [′] q 0 [′] q 1 [′]
q 3 [′] q 2 [′] −q 1 [′] q 0 [′]



q 0

q 1

q 2

q 3



�



Obs´ervese que el cuaterni´on



1

⃗0
�



es la identidad multiplicativa, es decir



�



�



q ⋆



1

⃗0
�



=



1

⃗0
�



⋆q = q. (6.10)



Se define como el conjugado de un cuaterni´on q (el cual se escribe como q [∗] ) al cuaterni´on se obtiene


de la siguiente expresi´on



�



q [∗] =



q 0

−
� ⃗q



. (6.11)



Adem´as, el m´odulo de un cuaterni´on se define como ∥q∥ = �


producto de un cuaterni´on por su conjugado queda



q 0 [2] [+][ q] 1 [2] [+][ q] 2 [2] [+][ q] 3 [2] [. De este modo, el]



�



q ⋆q [∗] = q [∗] ⋆q =



∥q∥ [2]

⃗0

�



. (6.12)



6.3.2.2. Representaci´on de actitud mediante cuaterniones


Existen diversas representaciones matem´aticas de la actitud, entre las cuales se tiene la matriz de


cosenos directores, los ´angulos de Euler y los cuaterniones.


Los cuaterniones parten de una representaci´on menos conocida, que se basa en el Teorema de Euler:


el movimiento m´as general posible de un s´olido r´ıgido con un punto fijo es un ´unico giro centrado en


204 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]


dicho punto. Por tanto la actitud se puede representar como un ´unico ´angulo θ (llamado ´angulo de


Euler) y un eje de giro ⃗e (un vector unitario llamado eje de Euler).


Esta representaci´on usando el ´angulo y eje de Euler no es demasiado ´util ya que presenta una


singularidad en la identidad (cuando el giro es cero). Sin embargo, se puede utilizar un cuaterni´on


para codificar el ´angulo de Euler θ y el eje de Euler ⃗e de la siguiente forma:



. (6.13)

�



q =



cos θ/2
� ⃗e sin θ/2



Definido de esta forma, se cumple ∥q∥ = 1, es decir, todo cuaterni´on de actitud tiene m´odulo unidad.


Igualmente, todo cuaterni´on de m´odulo unidad representa una actitud. Esta representaci´on de la


actitud tiene muchas propiedades ´utiles.


Por ejemplo, la relaci´on entre la variaci´on del cuaterni´on con el tiempo y la velocidad angular ⃗ω


(ecuaciones diferenciales cinem´aticas) es muy simple y viene dada por












, (6.14)










0


ω 1

ω 2

ω 3



q˙ = [1]

2









q 0 −q 1 −q 2 −q 3

q 1 q 0 −q 3 q 2

q 2 q 3 q 0 −q 1

q 3 −q 2 q 1 q 0



resultando en un sistema de ecuaciones diferenciales bilineales, que no presentan ninguna singularidad


(a diferencia de las ecuaciones cinem´aticas angulares basadas en ´angulos de Euler que se mostraron en



�



la secci´on 2.2). Adem´as, se puede observar que definiendo un “cuaterni´on de rotaci´on” igual a


se cumple que



0


⃗ω

�



�



q˙ = [1]

2 [q ⋆]



0


⃗ω

�



. (6.15)



Por simplicidad, se define el producto entre en cuaterni´on y un vector, q ⋆⃗v como el producto q ⋆q v

donde q v tiene como parte escalar cero y como parte vectorial ⃗v, de manera que se puede escribir


˙
q = 2 [1] [q ⋆⃗ω][.]


Adem´as, usando la definici´on de ´angulo y eje de Euler, es posible resolver la ecuaci´on (6.14) de forma


exacta para el caso de ⃗ω constante durante un tiempo T, suponiendo que se parte de una actitud inicial


dada por el cuaterni´on q 0 . En tal caso, se puede calcular a partir de ⃗ω un eje y ´angulo de Euler (⃗e, θ)


⃗ω
dados por ⃗e = |⃗ω| [y][ θ][ =][ T] [|][⃗ω][|][. A partir de este ´angulo y eje de Euler se forma f´acilmente un cuaterni´on]

que expresa la rotaci´on que supone ⃗ω como q ω = [cos θ/2 sin θ/2⃗e] [T], es decir,



|⃗ω|



q ω =



cos [|][⃗ω][|][T]

2
sin [|][⃗ω][|][T]  
� 2



2
sin [|][⃗ω][|][T]




[|][T]

   - [⃗ω]
2 ⃗ω



, (6.16)



�


6.3. FILTRO DE KALMAN. CUATERNIONES 205


y finalmente se obtiene el cuaterni´on resultante q tras un tiempo T como


q = q 0 ⋆q ω . (6.17)


Una ´ultima propiedad de inter´es es la siguiente. Dado un cuaterni´on de actitud q se puede obtener


la matriz de cambio de base que representa dicha actitud, C(q), como


C(q) = (q 0 [2] [−] [⃗q] [T] [ ⃗q][)Id + 2][⃗q⃗q] [T] [ −] [2][q] [0] [⃗q] [×] (6.18)


donde el operador ⃗v [×] es la matriz antisim´etrica asociada al producto vectorial, es decir



×











 (6.19)



v 1

v 2

v 3









=









0 −v 3 v 2

v 3 0 −v 1

−v 2 v 1 0



Se puede comprobar que el producto q [∗] ⋆⃗v ⋆q representa un giro del vector ⃗v dado por el cuaterni´on


q. Este giro tambi´en se puede representar como C(q)⃗v donde C(q) es la matriz de giro equivalente a


q definida m´as arriba.


6.3.2.3. Cuaterni´on de error


Para definir un cuaterni´on de error δq respecto a una estimaci´on ˆq de la actitud (que se supone


cercana a la realidad pero posiblemente inexacta), se puede hacer una analog´ıa con x = ˆx + δx


(teniendo en cuenta que el cambio de actitud se define ahora como un producto de cuaterniones), de


manera que se puede definir


q = ˆq ⋆δq. (6.20)


Puesto que tanto q como ˆq deben tener m´odulo unidad, se deduce que el cuaterni´on de error tambi´en


tiene m´odulo unidad, por lo que realmente s´olo tiene 3 grados de libertad. Como adem´as debe ser


“peque˜no” en alg´un sentido, es t´ıpico representar el cuaterni´on de error usando el par´ametro ⃗a q (que


tambi´en ser´a peque˜no) que lo define de la siguiente forma:



�



1
δq(⃗a q ) = �4 + ∥⃗a q ∥



2


⃗a

� q



. (6.21)



Obs´ervese que, definido de esta forma, el cuaterni´on de error tiene m´odulo unidad.


Aproximando la anterior expresi´on en serie de Taylor hasta el primer orden:



1


⃗a
q


2





 . (6.22)



δq(⃗a q ) ≈









Como se ver´a m´as adelante, esta expresi´on ser´a de utilidad en el MEKF.


206 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]

### 6.4. Filtro Extendido Multiplicativo de Kalman discreto para UAVs


Como modelo del sistema se parte de una evoluci´on continua del estado, a partir de la aceleraci´on


⃗a (en ejes cuerpo) y la velocidad angular ⃗ω, con las mismas hip´otesis generales consideradas en el


cap´ıtulo 2, esto es


Tierra plana, despreciando la rotaci´on de la Tierra. Esto hace que el sistema de ejes topoc´entrico


sea inercial.


Gravedad constante ⃗g 0 .


Se va a considerar que la actitud del avi´on viene descrita por el cuaterni´on q, el cual proporcio

na la orientaci´on de los ejes cuerpo con respecto al sistema de ejes topoc´entrico (en la bibliograf´ıa


relacionada, se suele denominar a este sistema de referencia como ejes navegaci´on).


De este modo, puede escribirse el siguiente modelo din´amico que describe la posici´on y la actitud de


la aeronave


˙
⃗x = ⃗v, (6.23)


˙
⃗v = q [∗] ⋆⃗a ⋆q + ⃗g 0, (6.24)

˙ 1
q = (6.25)
2 [q ⋆⃗ω.]


Estas ecuaciones representan una formulaci´on alternativa del modelo din´amico mostrado en el cap´ı

tulo 2, en la que en lugar de considerar las fuerzas aerodin´amicas y propulsivas externas, se tienen


en cuenta las aceleraciones que ´estas producen. Adem´as, se usan los cuaterniones para describir la


actitud, en lugar de los ´angulos de Euler. Se puede consultar [BL S 03] para obtener una descripci´on


m´as detallada de c´omo se llega a este modelo.


Si pudieran medirse la aceleraci´on lineal y la velocidad angular con total precisi´on, podr´ıa integrarse


el sistema anterior de forma exacta, por lo que el problema de determinaci´on de la posici´on y actitud


estar´ıa resuelto. Sin embargo, en la pr´actica se tiene que los valores de ⃗a y ⃗ω (los cuales son proporcio

nados por la unidad de medidas inerciales), contienen sesgos (“bias”) y ruido. De esta forma, el modelo


anterior debe sustituirse por otro m´as realista que contenga un modelo b´asico de la IMU, el cual se


resume en


˙
⃗x = ⃗v, (6.26)


˙
⃗v = q [∗] ⋆ ⃗a m − ⃗a b + M a ξ [⃗] a ⋆q + ⃗g 0, (6.27)
� �


˙
⃗a b = M a b ξ [⃗] a b, (6.28)

˙ 1
q = 2 [q ⋆] �⃗ω m − ⃗ω b + M q ξ [⃗] ω �, (6.29)


˙
⃗ω b = M ω b ξ [⃗] ω b, (6.30)


donde ⃗a m y ⃗ω m son la aceleraci´on y velocidad angular medidas por la IMU, ⃗a b y ⃗ω b los respectivos


sesgos, y los diferentes ξ ruidos blancos gaussianos premultiplicados por matrices que contienen su


6.4. MEKF DISCRETO PARA UAVS 207


varianza.


Adem´as de la IMU, la aeronave dispone de un receptor GPS a bordo que proporciona en paralelo


medidas de la posici´on y velocidad (aunque desafortunadamente, estas medidas no est´an sincronizadas


con las de la IMU). Concretamente, como se detalla en el cap´ıtulo 7, el GPS embarcado obtiene medidas


de todas las componentes de la posici´on y las dos primeras de la velocidad (debido a la p´erdida de


precisi´on en el canal vertical, el dispositivo usado no proporciona la velocidad vertical de la aeronave),


de forma que si se denota por z el estado (con 16 componentes)









z =









⃗x


⃗v


q


⃗a b

⃗ω b



, (6.31)



se tendr´a que la medida GPS ser´a y GP S = H GP S z, donde se define la matriz diagonal H GP S de la


forma


H GP S = diag 1 1 1 1 1 0 11, (6.32)
�� ��


donde 0 11 designa a un vector fila de 11 ceros. Tambi´en se podr´ıa tener una medida de altitud ba

rom´etrica que se escribir´ıa de forma an´aloga a la del GPS, pero por simplicidad se omite en esta


secci´on.


Por otro lado se tendr´a una medida del magnet´ometro de forma que se mide el norte magn´etico
⃗N en ejes cuerpo, por lo que ser´a necesario traducirla a los ejes navegaci´on. Como se mostr´o en la


secci´on 6.3.2.2, se puede hacer un cambio de sistema de referencia de un vector a partir del cuaterni´on


asociado al giro de la siguiente manera


y MAG = q [∗] ⋆ N ⋆q. [⃗] (6.33)


M´as adelante se escribir´a esta medida linealizada.


Para simplificar los c´alculos a bordo y evitar tener que aplicar un m´etodo de integraci´on num´erica


de las ecuaciones diferenciales que describen la din´amica del sistema, se puede formular un modelo


discretizado, en el que se supone que durante cada intervalo de muestreo de duraci´on T, las cantidades


permanecen constantes. Integrando las ecuaciones diferenciales




[ 2]

k [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆q k + [T] [ 2]
2 [q] [∗] � � 2



⃗x k+1 = ⃗x k + T⃗v k + [T] [ 2]



(6.34)
2 [⃗g] [0] [,]



⃗v k+1 = ⃗v k + Tq k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆q k + T⃗g 0, (6.35)
� �

⃗a b k+1 = ⃗a b k + TM a b ξ [⃗] a b, (6.36)


q k+1 = q k ⋆q ω k, (6.37)

⃗ω b k+1 = ⃗ω b k + TM ω b ξ [⃗] ω b, (6.38)


208 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]


donde todas las ecuaciones han sido obtenidas trivialmente excepto la ecuaci´on de los cuaterniones,


para la que se ha aplicado la ecuaci´on (6.17). Para dicha ecuaci´on q ω k se calcula como







2
sin |⃗ω mk −⃗ω bk +M q ξ [⃗] ω |T



q ω k =



|⃗ω mk −⃗ω bk +M q ξ [⃗] ω |T
cos

 2

sin |⃗ω mk −⃗ω bk +M q ξ [⃗] ω |T  - ⃗ω mk −

 2 |⃗ω mk −



2 +M q ξ [⃗] ω |T - |⃗ω⃗ω mkmk −−⃗ω⃗ω bkbk ++MM qq ξξ [⃗][⃗] ωω |





 . (6.39)


##### 6.4.1. Estimaci´on a priori

La estimaci´on a priori, siguiendo el algoritmo EKF, se lleva a cabo con las medidas de aceleraci´on


y velocidad angular que se tienen disponibles, as´ı como con las anteriores estimaciones de sesgo de


aceler´ometros y gir´oscopos, es decir



ˆ ˆ
⃗x k+1 = ⃗x k + T ˆ⃗v k + [T] [ 2]




[ 2] k [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ qˆ k + [T] [ 2]

2 [q][ˆ] [∗] � � 2



(6.40)
2 [⃗g] [0] [,]



ˆ ˆ ˆ
⃗v k+1 = ⃗v k + T ˆq k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ q k + T⃗g 0, (6.41)
� �


ˆ ˆ
⃗a b k+1 = ⃗a b k, (6.42)


ˆ ˆ ˆ
q k+1 = q k ⋆ q ω k, (6.43)


ˆ ˆ
⃗ω b k+1 = ⃗ω b k, (6.44)


donde el cuaterni´on ˆq ω k que define el giro entre la actitud en el instante k y la del instante k + 1 viene


dado por



2
sin |⃗ω mk −⃗ω [ˆ] bk |T



ˆ
q ω k =







|⃗ω mk −⃗ω [ˆ] bk |T
cos

 2

sin |⃗ω mk −⃗ω [ˆ] bk |T  - ⃗ω

 2 |⃗ω



2⃗ω [ˆ] bk |T - |⃗ω⃗ω mkmk −−⃗ω⃗ω [ˆ][ˆ] bkbk |





 . (6.45)



Obs´ervese que algunas de las ecuaciones son no lineales (concretamente aquellas en las que participan


los cuaterniones), por lo que posteriormente ser´an linealizadas. Adem´as, al igual que en el algoritmo


KF, para el algoritmo EKF se emplean las ecuaciones del sistema sin ruido (ya que el ruido no es


medible).

##### 6.4.2. Variables de error. Covarianza


La idea principal del algoritmo EKF es que se trabaja con las ecuaciones del error entre el estado real


y el estado estimado. Estas ecuaciones pueden ser linealizadas, de manera que al sistema resultante se


le puede aplicar el Filtro de Kalman lineal.


Por este motivo, es necesario conocer la din´amica del error a partir de la cual se estudiar´a tambi´en

la evoluci´on de la covarianza del error. Para ello se definen los siguientes errores: δ⃗x k = ⃗x k − ⃗x [ˆ] k,

δ⃗v k = ⃗v k − ⃗v [ˆ] k, δ⃗a b k = ⃗a b k − ⃗a [ˆ] b k, δ⃗ω b k = ⃗ω b k − ⃗ω [ˆ] b k .


Por otra parte, el error en cuaterniones se define de forma multiplicativa como se explic´o en la


secci´on 6.3.2.3, y despejando δq de la ecuaci´on (6.20) se obtiene δq k = ˆq k [∗] [⋆q] [k] [. Adem´as, utilizando el]

par´ametro ⃗a q al igual que se hizo en la ecuaci´on (6.22) se obtiene la siguiente aproximaci´on de primer


6.4. MEKF DISCRETO PARA UAVS 209


orden



 . (6.46)





δq(⃗a q ) ≈



1



1
 2 [⃗a] [q]



Del mismo modo, tambi´en se puede linealizar a primer orden la siguiente expresi´on, la cual ser´a de


utilidad m´as adelante, cuando se linealicen las ecuaciones de la din´amica del error.



1


− [⃗a] [q]

2



1


⃗a
q


2






⋆










�



⋆δq(⃗a q ) ≈


=


≈



�



δq(⃗a q ) [∗] ⋆



p 0
� ⃗p









p 0
� ⃗p − ⃗a q × ⃗p



p 0
� ⃗p



⋆









1


⃗a
q


2









p 0 + 2 [1]
� ⃗p − [1] 2 [p] [0] [⃗a] [q]



2 [⃗a] [q] [ ·][ ⃗p]



⋆









⃗p − [1]



2 [⃗a] [q] [ ×][ ⃗p]




[1]

2 [p] [0] [⃗a] [q] [ −] [1] 2



�



�


�



�



=



p 0
� ⃗p



−



0
� ⃗a q × ⃗p



. (6.47)



6.4.2.1. Din´amica del error


Tomando la diferencia del sistema real con la estimaci´on, se tienen las ecuaciones de evoluci´on del


error para todas las variables excepto para los cuaterniones. As´ı, se puede escribir


δ⃗x k+1 = δ⃗x k + Tδ⃗v k



+ [T] [ 2]

2



q k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆q k − qˆ k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ qˆ k, (6.48)
� � � � � �



ˆ ˆ
δ⃗v k+1 = δ⃗v k + T q k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆q k − q k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ q k, (6.49)
� � � � � �

δ⃗a b k+1 = δ⃗a b k + TM a b ξ [⃗] a b, (6.50)

δ⃗ω b k+1 = δ⃗ω b k + TM ω b ξ [⃗] ω b, (6.51)


y recordando la definici´on del cuaterni´on de error, se tendr´ıa que q k = ˆq k ⋆δq k en la primera y segunda


ecuaci´on, eso es


δ⃗x k+1 = δ⃗x k + Tδ⃗v k



+ [T] [ 2] δq k [∗] [⋆] [q][ˆ] k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆ qˆ k ⋆δq k − qˆ k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ qˆ k, (6.52)

2 � � � � � �



ˆ ˆ ˆ
δ⃗v k+1 = δ⃗v k + T δq k [∗] [⋆] [q][ˆ] k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆ q k ⋆δq k − q k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ q k . (6.53)
� � � � � �


Finalmente para los cuaterniones se podr´a escribir


ˆ
δq k+1 = q k [∗] +1 [⋆q] [k][+1]


ˆ
= q ω [∗] k [⋆] [q][ˆ] k [∗] [⋆q] [k] [⋆q] [ω] k


ˆ
= q ω [∗] k [⋆δq] [k] [⋆q] [ω] k [.] (6.54)


210 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]


6.4.2.2. Din´amica del error linealizada


Para obtener la din´amica del error linealizada, hay que tener en cuenta que ´unicamente es necesario


linealizar las ecuaciones en las que aparecen los cuaterniones, ya que las otras ya est´an linealizadas.


De este modo, en primer lugar se comienza linealizando la magnitud


δq k [∗] [⋆] [q][ˆ] k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆ qˆ k ⋆δq k − qˆ k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ qˆ k, (6.55)
� � � �


de manera que usando la expresi´on (6.47) se llega a la siguiente aproximaci´on


qˆ k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆ qˆ k − qˆ k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ qˆ k − ⃗a q k × qˆ k [∗] [⋆] ⃗a m k − ⃗a b k + M a ξ [⃗] a ⋆ qˆ k
� � � � � � � �


ˆ ˆ ˆ ˆ
≈ −q k [∗] [⋆] δ⃗a b k − M a ξ [⃗] a ⋆ q k − ⃗a q k × q k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ q k
� � � � � �


×

ˆ ˆ
= −C(ˆq k )δ⃗a b k + C(ˆq k )M a ξ [⃗] a + q k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ q k ⃗a q k . (6.56)
� � � �


Por tanto se obtiene



δ⃗x k+1 = δ⃗x k + Tδ⃗v k + [T] [ 2]

2



×
C(ˆq k )M a ξ [⃗] a − C(ˆq k )δ⃗a b k + qˆ k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ qˆ k ⃗a q k
� � � �
�



, (6.57)
�



×

ˆ ˆ
δ⃗v k+1 = δ⃗v k + T C(ˆq k )M a ξ [⃗] a − C(ˆq k )δ⃗a b k + q k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ q k ⃗a q k
� � � �
�



. (6.58)
�



Con esto ya se tienen linealizadas las ecuaciones de la din´amica del error en posici´on y velocidad.


Falta ahora linealizar la ecuaci´on de la din´amica del cuaterni´on de error, esto es


ˆ
δq k+1 = q ω [∗] k [⋆δq] [k] [⋆q] [ω] k [,] (6.59)


la cual se puede transformar en la siguiente expresi´on


ˆ
δq k+1 = q ω [∗] k [⋆δq] [k] [⋆] [q][ˆ] [ω] k [⋆] [q][ˆ] ω [∗] k [⋆q] [ω] k

≈ qˆ ω [∗] k [⋆q] [ω] k [+ 1] 2 [C][(ˆ][q] [ω] [k] [)][⃗a] [q] [k] [ ⋆] [q][ˆ] ω [∗] k [⋆q] [ω] k [.] (6.60)


Entrando en la linealizaci´on del primer t´ermino de la ecuaci´on anterior, un producto del tipo ˆq ω [∗] k [⋆q] [ω] k [,]



donde ambos cuaterniones tienen m´odulo 1, se puede escribir de la siguiente forma


∗

p 0 (ˆx) p 0 (x) p 0 (x)p 0 (ˆx) + ⃗p(x) · ⃗p(ˆx)

⋆ =

� ⃗p(ˆx) � � ⃗p(x) � � −p 0 (x)⃗p(ˆx) + p 0 (ˆx)⃗p(x) − ⃗p(ˆx) × ⃗p(x) �



⋆



p 0 (x)
� ⃗p(x)



=



p 0 (x)p 0 (ˆx) + ⃗p(x) · ⃗p(ˆx)
� −p 0 (x)⃗p(ˆx) + p 0 (ˆx)⃗p(x) − ⃗p(ˆx)



⃗p(ˆx)



� ∗



⃗p(x)



�



−p 0 (x)⃗p(ˆx) + p 0 (ˆx)⃗p(x) − ⃗p(ˆx) × ⃗p(x)



�



�



≈


=


=



p [2] 0 [(ˆ][x][) +][ ⃗p][(ˆ][x][)][ ·][ ⃗p][(ˆ][x][) + (][p] [′] 0 [(ˆ][x][)][p] [0] [(ˆ][x][) +][ ⃗p] [ ′] [(ˆ][x][)][ ·][ ⃗p][(ˆ][x][)) ∆][x]
� p 0 (ˆx)⃗p(ˆx) − p 0 (ˆx)⃗p(ˆx) − ⃗p(ˆx) × ⃗p(ˆx) + (−p [′] 0 [(ˆ][x][)][⃗p][(ˆ][x][) +][ p] [0] [(ˆ][x][)][⃗p] [ ′] [(ˆ][x][)][ −] [⃗p][(ˆ][x][)][ ×][ ⃗p] [ ′] [(ˆ][x][)) ∆][x]



1
� (−p [′] 0 [(ˆ][x][)][⃗p][(ˆ][x][) +][ p] [0] [(ˆ][x][)][⃗p] [ ′] [(ˆ][x][)][ −] [⃗p][(ˆ][x][)][ ×][ ⃗p] [ ′] [(ˆ][x][)) ∆][x]



, (6.61)



1


0

�



�



�



+



0
� (−p [′] 0 [(ˆ][x][)][⃗p][(ˆ][x][) +][ p] [0] [(ˆ][x][)][⃗p] [ ′] [(ˆ][x][)][ −] [⃗p][(ˆ][x][)][ ×][ ⃗p] [ ′] [(ˆ][x][)) ∆][x]



�



ˆ
donde ∆x = x − x, y se ha usado que el cuaterni´on es de m´odulo uno, es decir p [2] 0 [(ˆ][x][) +][ ⃗p][(ˆ][x][)][ ·][ ⃗p][(ˆ][x][) = 1]

y la derivada de esta cantidad es cero, es decir p [′] 0 [(ˆ][x][)][p] [0] [(ˆ][x][) +][ ⃗p] [ ′] [(ˆ][x][)][ ·][ ⃗p][(ˆ][x][) = 0.]


6.4. MEKF DISCRETO PARA UAVS 211


Puesto que



2
sin |⃗ω mk −⃗ω [ˆ] bk |T







2
sin |⃗ω mk −⃗ω bk +M q ξ [⃗] ω |T







q ω k =



|⃗ω mk −⃗ω bk +M q ξ [⃗] ω |T
cos

 2

sin |⃗ω mk −⃗ω bk +M q ξ [⃗] ω |T  - ⃗ω mk −

 2 |⃗ω mk −



2+M q ξ [⃗] ω |T - |⃗ω⃗ω mkmk −−⃗ω⃗ω bkbk + +MM qq ξξ [⃗][⃗] ωω |






.




 ˆ

, q ω k =




|⃗ω mk −⃗ω [ˆ] bk |T
cos

 2

sin |⃗ω mk −⃗ω [ˆ] bk |T  - ⃗ω

 2 |⃗ω



2⃗ω [ˆ] bk |T - |⃗ω⃗ω mkmk −−⃗ω⃗ω [ˆ][ˆ] bkbk |



(6.62)



es posible escribir

p 0 = cos [|][⃗ω] [m] [k] [ −] [⃗ω] [b] [k] [ +][ M] [q] [⃗ξ] [ω] [|][T] = cos θ/2,

2



⃗p = sin [|][⃗ω] [m] [k] [ −] [⃗ω] [b] [k] [ +][ M] [q] [⃗ξ] [ω] [|][T]




[k] [k] = sin θ/2⃗e.

|⃗ω m k − ⃗ω b k + M q ξ [⃗] ω |




[ +][ M] [q] [⃗ξ] [ω] [|][T] - [⃗ω] [m] [k] [ −] [⃗ω] [b] [k] [ +][ M] [q] [⃗ξ] [ω]

2 [⃗]



Introduciendo esto en la expresi´on (6.61), se puede escribir



θ [′]
− p [′] 0 [(ˆ][x][)][⃗p][(ˆ][x][) +][ p] [0] [(ˆ][x][)][⃗p] [ ′] [(ˆ][x][)][ −] [⃗p][(ˆ][x][)][ ×][ ⃗p] [ ′] [(ˆ][x][)] =



θ [′]

2 [sin] [2] [ θ/][2][⃗e][ +][ θ] [′]



2 [cos] [2] [ θ/][2][⃗e][ + cos][ θ/][2 sin][ θ/][2][⃗e] [ ′]



− sin [2] θ/2⃗e × ⃗e [′]



θ [′]

=



(6.63)
2 [⃗e] [ ′] [ −] [sin] [2] [ θ/][2][⃗e][ ×][ ⃗e] [ ′] [.]



θ [′]

2 [⃗e][ + sin] 2 [ θ]



⃗u
D´andose cuenta de que θ = |⃗u|T y ⃗e = |⃗u| [, donde][ ⃗u][ =][ ⃗ω] [m] [k] [−] [⃗ω][ˆ] [b] [k] [, si se toma la derivada se puede ver]




[⃗u] 1

|⃗u| [=][ T⃗e][ y][ ⃗e] [ ′] [ =] |⃗u| [Id][ −] [⃗u⃗u] |⃗u| [T][3]



que θ [′] = T [⃗u]




[⃗u⃗u]

|⃗u| [3] [ =] [ T] θ



θ �Id − ⃗e⃗e [T] [ �] . Sustituyendo, se llega a



T

2 [⃗e⃗e] [T] [ +][ T][ sin] 2θ [ θ]



⃗e [×] .(6.64)
θ



T
− p [′] 0 [(ˆ][x][)][⃗p][(ˆ][x][) +][ p] [0] [(ˆ][x][)][⃗p] [ ′] [(ˆ][x][)][ −] [⃗p] [ ′] [(ˆ][x][)][ ×][ ⃗p] [ ′] [(ˆ][x][)] =




[ θ] �Id − ⃗e⃗e [T] [ �] − T [sin] [2] [ θ/][2]

2θ θ



Por tanto, se obtiene




[ θ] Id − ⃗e⃗e [T] [ �] − T [sin] [2] [ θ/][2]

2θ � θ



qˆ ω [∗] k [⋆q] [ω] k [≈]







1

T Id − ⃗e⃗e [T] [ �] −

2 [⃗e⃗e] [T] [ +][ T] [ sin] 2θ [ θ] �

 �



T

2 [⃗e⃗e] [T] [ +][ T] [ sin] 2θ [ θ]



 . (6.65)






[ θ/][2]

θ ⃗e [×] [��] −δ⃗ω b k + M q ξ [⃗] ω
�



Finalmente se obtiene la versi´on linealizada de la evoluci´on del cuaterni´on de error


⃗a q k+1 = C(ˆq ω k )⃗a q k + M [ˆ] −δ⃗ω b k + M q ξ [⃗] ω, (6.66)
� �



θ [ θ] �Id − ⃗e⃗e [T] [ �] − T [2 sin] θ [2] [ θ/][2]



con la matriz M [ˆ] = T⃗e⃗e [T] + T [sin][ θ]




[ θ/][2] ⃗u

θ ⃗e [×], donde θ = |⃗u|T y ⃗e = |⃗u| [, siendo adem´as]



⃗u = ⃗ω m k − ⃗ω [ˆ] b k .


Con todo esto, ya se tienen las ecuaciones de la din´amica de los errores linealizadas. Escribiendo


matricialmente estas ecuaciones, se llega al siguiente resultado para la din´amica del error (15 esta

dos)



×
2 [2] qˆ k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ qˆ k − [T] 2 [ 2]
� � � �



0
2 [C][(ˆ][q] [k] [)]



T [2]
Id IdT















δ⃗x k+1

δ⃗v k+1

⃗a
q k+1
δ⃗a b k+1
δ⃗ω b k+1





















δ⃗x k

δ⃗v k

⃗a
q k

δ⃗a b k

δ⃗ω b k



=









×

ˆ ˆ
0 Id T q k [∗] [⋆] ⃗a m k − ⃗a [ˆ] b k ⋆ q k −TC(ˆq k ) 0
� � � �

0 0 C(ˆq ω k ) 0 −M [ˆ]


0 0 0 Id 0


0 0 0 0 Id


212 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]












. (6.67)




+









T [2]

0 0 0
2 [C][(ˆ][q] [k] [)][M] [a]

TC(ˆq k )M a 0 0 0

0 MMˆ q 0 0


0 0 TM a b 0


0 0 0 TM ω b









⃗ξ a
⃗ξ ω
⃗ξ a b
⃗ξ ω b



Este sistema se puede escribir de forma compacta si se introducen los vectores de error y de ruido de


la forma






, ⃗ξ =








. (6.68)




δz k =









δ⃗x k

δ⃗v k

⃗a
q k

δ⃗a b k

δ⃗ω b k









⃗ξ a
⃗ξ ω
⃗ξ a b
⃗ξ ω b



As´ı, se puede escribir la ecuaci´on (6.67) de la siguiente forma compacta


δz k+1 = A k δz k + B k ξ. [⃗] (6.69)


Con esta, se pueden obtener las ecuaciones de propagaci´on de la covarianza del error, las cuales


se obtienen bajo las hip´otesis usuales de que los ruidos son ruidos blancos gaussianos independientes


entre s´ı y de potencia unitaria


P k+1 = A k P k A [T] k [+][ B] [k] [B] k [T] [.] (6.70)


El valor de la covarianza del error (matriz de 15 por 15) es fundamental en el c´alculo de la ganancia


de Kalman.


Finalmente, hay que constatar que si ⃗u = ⃗ω m k − ⃗ω [ˆ] b k est´a cerca de cero, el c´alculo de la matriz M [ˆ] y


del cuaterni´on ˆq ω k puede complicarse al estar cerca de una singularidad evitable. En tal caso se pueden


usar las aproximaciones siguientes



�



ˆ 1
q ω k ≈
�4 + ∥⃗ω m k − ⃗ω [ˆ] b k ∥



2
� ⃗ω m k − ⃗ω [ˆ] b k



, Mˆ ≈ T Id − [T] [ 2] (6.71)

2 [(][⃗ω] [m] [k] [ −] [⃗ω][ˆ] [b] [k] [)] [×] [.]


##### 6.4.3. Medidas linealizadas

Para cerrar la formulaci´on del EKF, es necesario proporcionar expresiones linealizadas para el error


en la medida del GPS y del magnet´ometro.


Respecto al GPS, la medida obtenida y GP S k es ya una medida lineal. Expres´andola en t´erminos del


error, e incluyendo ruido de sensores, se tiene


E GP S k = y GP S k − yˆ GP S k = H GP S δz k + M GP S ⃗ν GP S, (6.72)


6.4. MEKF DISCRETO PARA UAVS 213


donde









H GP S =









1 0 0 0 0 0 10

0 1 0 0 0 0 10

0 0 1 0 0 0 10

0 0 0 1 0 0 10

0 0 0 0 1 0 10



. (6.73)



Por otro lado se tendr´a una medida del magnet´ometro de forma que se mide el norte magn´etico N [⃗] B
en ejes cuerpo. Por definici´on N [⃗] B = q ⋆ N ⋆q [⃗] [∗] ser´ıa el norte magn´etico real en ejes cuerpo, pero la

medida tendr´a una cierta corrupci´on en forma de ruido: y MAG k = q ν [∗] MAG [⋆⃗N] [B] [⋆q] [ν] MAG [. Se supondr´a]

que q ν MAG es un cuaterni´on de error descrito por un vector ⃗a q νMAG = M MAG ⃗ν MAG, donde ⃗ν MAG es

un ruido blanco y M MAG determina la covarianza del sensor. Por otro lado la medida esperada ser´ıa

yˆ MAG = ˆq ⋆ N ⋆ [⃗] qˆ [∗] . De esta forma, se puede escribir


ˆ
E MAG k = y MAG k − y MAG k

= q ν [∗] MAG [⋆⃗N] [B] [⋆q] [ν] MAG [−] [q][ˆ] [k] [⋆⃗N ⋆] [q][ˆ] k [∗]


=
q ν [∗] MAG [⋆q] [k] [⋆⃗N ⋆q] k [∗] [⋆q] [ν] MAG [−] [q][ˆ] [k] [⋆⃗N ⋆] [q][ˆ] k [∗]


=
q ν [∗] MAG [⋆] [q][ˆ] [k] [⋆δq] [k] [⋆⃗N ⋆δq] k [∗] [⋆] [q][ˆ] k [∗] [⋆q] [ν] MAG [−] [q][ˆ] [k] [⋆⃗N ⋆] [q][ˆ] k [∗]

≈ qˆ k ⋆ N ⋆ [⃗] qˆ k [∗] [−] [⃗a] [q] νMAG [×] �qˆ k ⋆ N ⋆ [⃗] qˆ k [∗] � + ˆq k ⋆ �⃗a q k × N [⃗] � ⋆ qˆ k [∗] [−] [q][ˆ] [k] [⋆⃗N ⋆] [q][ˆ] k [∗]

= −⃗a q νMAG × �C(ˆq k [∗] [)][ ⃗N] � + C(ˆq k [∗] [)][⃗a] [q] k [×][ ⃗N]


×
= �C(ˆq k [∗] [)][ ⃗N] � ⃗a q νMAG − C(ˆq k [∗] [)][ ⃗N] [ ×] [⃗a] [q] k


×
= H MAG k δz k + C(ˆq k [∗] [)][ ⃗N] M MAG ⃗ν MAG, (6.74)
� �


donde H MAG k = 0 3×6 −C(ˆq k [∗] [)][ ⃗N] [ ×] 0 3×6 .
� �

##### 6.4.4. Filtro de Kalman Extendido Multiplicativo Discreto


Con todo lo establecido en la secci´on anterior, ya se est´a en condiciones de aplicar el Filtro de Kalman.

Para ello, se suponen unas condiciones iniciales conocidas ⃗x [ˆ] 0, ⃗v [ˆ] 0, ⃗q [ˆ] 0, ⃗a [ˆ] b 0, ⃗ω [ˆ] b 0, y una estimaci´on de la


covarianza inicial del error P 0 . A continuaci´on, se resume el proceso de estimaci´on a priori y a posteriori


de las variables de estado.


6.4.4.1. Estimaci´on a priori


Mientras no se tengan medidas de sensores independientes de la IMU, simplemente se hace evolu

cionar la estimaci´on de acuerdo con el comportamiento del sistema sin ruido. As´ı, cada vez que se


recibe un dato con medidas del vector de aceleraci´on y de la velocidad angular, se realiza la siguiente


predicci´on



ˆ ˆ
⃗x [−] k+1 = ⃗x [+] k [+][ T][ ˆ][⃗v] k [+] [+][ T] 2 [ 2] [q][ˆ] k [∗] [+] ⋆ �⃗a m k − ⃗a [ˆ] [+] b k



⋆ qˆ k [+] [+][ T] [ 2] (6.75)
� 2 [⃗g] [0] [,]


214 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]



ˆ ˆ


ˆ

⃗v k [−] +1 = ⃗v k [+] [+][ T][ ˆ][q] k [∗] [+] ⋆ �⃗a m k − ⃗a [ˆ] [+] b k � ⋆ q k + T⃗g 0, (6.76)



ˆ ˆ
⃗a [−] b k+1 = ⃗a [+] b k [,] (6.77)


ˆ ˆ
q k [−] +1 = q k [+] [⋆] [q][ˆ] [ω] k [,] (6.78)


ˆ ˆ
⃗ω b [−] k+1 = ⃗ω b [+] k [,] (6.79)


donde el cuaterni´on de error ˆq ω k puede calcularse de la forma



ˆ
q ω k =



|⃗ω mk −⃗ω [ˆ] bk [+] [|][T]
cos

 2

sin |⃗ω mk −⃗ω [ˆ] bk [+] [|][T]  - ⃗ω

 2 |⃗ω







sin |⃗ω mk −⃗ω [ˆ] bk [+] [|][T]



⃗ω [ˆ] [+] ⃗ω ⃗ω [+]

2 bk [|][T] - |⃗ω mkmk −−⃗ω [ˆ][ˆ] bkbk [+] [|]



2





 . (6.80)



Simult´aneamente se debe ir haciendo evolucionar la covarianza del error de acuerdo a la din´amica


hallada:


P k [−] +1 [=][ A] [k] [P] k [ +] [A] k [T] [+][ B] [k] [B] k [T] [.] (6.81)


6.4.4.2. Estimaci´on a posteriori


Obtenci´on de medidas:


Cuando se tiene una medida, se calcula la ganancia de Kalman y se corrige el estado. Teniendo en


cuenta los distintos sensores presentes en el avi´on, se consideran tres posibilidades: s´olo una medida


del magnet´ometro, s´olo una medida del GPS, o ambas medidas simult´aneas.


Medida del magnet´ometro: se calcula la diferencia entre la medida real y la esperada E k =


ˆ ˆ
E MAG k = N [⃗] B − y MAG k = y MAG k − q k [−] [⋆⃗N ⋆] [q][ˆ] k [∗] [−] [.][ H] [k] [ =][ H] [MAG] k [=] 0 3×6 −C(ˆq k [∗] [−] [)][ ⃗N] [ ×] 0 3×6,
� �

×
R k = C(ˆq k [∗] [−] [)][ ⃗N] M MAG .
� �


Medida del GPS: se calcula la diferencia entre la medida real y la esperada: E k = E GP S k =


ˆ
y GP S k − y GP S k . H k = H GP S, R k = M GP S .


Ambas medidas: en este caso, se define



 . (6.82)





�



�



H MAG k
� H GP S



, R k =









×
C(ˆq k [∗] [−] [)][ ⃗N] M MAG 0
� �

0 M GP S



E k =


Correcci´on:



E MAG k
� E GP S k



, H k =



Una vez recibida la medida externa, se aplica la f´ormula del filtro de Kalman. Entonces δz k [+] [=]

K k E k, donde la ganancia de Kalman se calcula de K k = P k [−] [H] k [T] [(][H] [k] [P] k [ −] [H] k [T] [+][ R] [k] [)] [−][1] [. De este modo, la]

covarianza a posteriori queda P k [+] [= (Id][ −] [K] [k] [H] [k] [)][P] k [ −] [.]


Definiendo el vector de error estimaci´on a posteriori de la misma forma que se hizo con δz k, se


6.5. SIMULACIONES 215


tiene









δz [+]
k [=]









δ⃗x [+]
k
δ⃗v [+]
k

⃗a [+]
q k
δ⃗a [+]
b k
δ⃗ω [+]
b k



. (6.83)



De esta forma, se pueden aplicar las correcciones directamente a todas las variables de estado del filtro


excepto a las correspondientes a los cuaterniones, esto es


ˆ ˆ
⃗x [+] k = ⃗x [−] k [+][ δ⃗x] [+] k [,] (6.84)


ˆ ˆ
⃗v k [+] = ⃗v k [−] [+][ δ⃗v] k [+] [,] (6.85)


ˆ ˆ
⃗a [+] b k = ⃗a [−] b k [+][ δ⃗a] b [+] k [,] (6.86)


ˆ ˆ
⃗ω b [+] k = ⃗ω b [−] k [+][ δ⃗ω] b [+] k [, .] (6.87)


Para los cuaterniones, la estimaci´on a posteriori viene dada por



�



1
δq k [+] [=]

4 + ∥⃗a [+] q k [∥]

�



2


⃗a [+]

� q k



, (6.88)



y finalmente


qˆ k [+] [= ˆ][q] k [−] [⋆δq] k [+] [.] (6.89)


Realizando este proceso iterativamente, se obtienen las medidas de la posici´on y actitud proporcio

nadas por el MEKF desarrollado en este cap´ıtulo.

### 6.5. Simulaciones


A continuaci´on se va a mostrar un ejemplo simple que permita comprobar, en simulaci´on, que el


filtro de Kalman desarrollado en este cap´ıtulo no diverge. Para ello, se va a considerar un movimiento


sencillo, dado por una secuencia de aceleraciones lineales y velocidades angulares, que se definen de la


siguiente forma





, (6.90)



⃗a =


⃗ω =















2 sin(2t)


3 cos(t)


10



0,1 sin(2t)


0,1 cos(3t)


0,2 sin(t)





 . (6.91)


216 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]


Para simular el comportamiento de los sensores, a estas medidas se les ha a˜nadido un ruido y un sesgo,


con las siguientes propiedades estad´ısticas


M a = Id 3, M q = Id 3, M a b = 10 [−][2]  - Id 3, M ω b = 10 [−][2]  - Id 3, (6.92)



�



M GP S =



5 · Id 3 0
� 0 Id 2



M MAG = 0,1 · Id 3, (6.93)



Adem´as, las matrices de sintonizaci´on del Filtro de Kalman son las siguientes


M a = 1,7 · Id 3, M q = 0,6 · Id 3, M a b = 0,7 · 10 [−][2]  - Id 3, M ω b = 0,5 · 10 [−][2]  - Id 3, (6.94)



�



M GP S =



10 · Id 3 0
� 0 2 · Id 2



M MAG = 0,03 · Id 3 . (6.95)



N´otese que se han supuesto desconocidas las propiedades estad´ısticas de los ruidos de los sensores,


aunque se ha mantenido el mismo orden de magnitud.


–
El resultado puede verse en las figuras 6.1 6.3, donde se muestran los valores de la posici´on, velocidad


y cuaterniones, considerando la situaci´on real (l´ınea azul), el Filtro de Kalman desarrollado aqu´ı (l´ınea


roja) y una integraci´on simple de las medidas de los aceler´ometros y gir´oscopos (l´ınea verde). En la


figura 6.4 se muestra el sesgo estimado de la aceleraci´on, mientras que en la figura 6.5 se muestra la


estimaci´on del sesgo de la velocidad angular.


Se puede ver como la versi´on discreta del Filtro Extendido Multiplicativo de Kalman desarrollada


en este cap´ıtulo es capaz de proporcionar medidas adecuadas de la posici´on y de la actitud de este


sistema de ejemplo. En contraposici´on, se puede ver como en caso de usar un sistema de navegaci´on


basado ´unicamente en la integraci´on de las medidas de los aceler´ometros y los gir´oscopos, se acumula


una deriva considerable, haciendo que las estimaciones proporcionadas se alejen de la realidad (n´otese


como con el paso del tiempo estas estimaciones se salen de escala en las figuras 6.1 y 6.2, las cuales se


han centrado en los valores de posici´on y velocidad reales).


Adem´as de esto, la formulaci´on discreta del Filtro permite que sea muy f´acil de implementar, a la


vez que su dise˜no multiplicativo evita los procesos de renormalizaci´on de los cuaterniones existentes en


filtros similares formulados de forma aditiva (en los que el cuaterni´on de error se calcula como diferencia


de cuaterniones). Se consigue evitar as´ı la p´erdida de precisi´on en la estimaci´on de la actitud debido


a estos procesos de renormalizaci´on.


Finalmente, hay que decir que este cap´ıtulo se ha centrado en realizar una contribuci´on te´orica al


desarrollo de un Filtro de Kalman adaptado a las particularidades del problema de determinaci´on


de actitud y posici´on de un avi´on no tripulado. Sin embargo, para cerrar el dise˜no del sistema de


navegaci´on del avi´on con el que se est´a trabajando en esta tesis, se debe implementar este filtro en


el computador de a bordo del avi´on, con el fin de poder realizar vuelos en los que se pueda poner a


prueba el MEKF de este cap´ıtulo. Debido a la imposibilidad de realizar estos vuelos hasta la fecha, se


deja esta tarea como una l´ınea de trabajo futura.


6.5. SIMULACIONES 217


Real F. Kalman Integracion pura


100


50


0


0 10 20 30 40 50 60 70 80 90 100


10


5


0


−5


−10
0 10 20 30 40 50 60 70 80 90 100


800


600


400


200


0

0 10 20 30 40 50 60 70 80 90

Tiempo [s]


Figura 6.1: Componentes del vector de posici´on.





5


0


−5
0 10 20 30 40 50 60 70 80 90 100


10


5


0


−5


−10
0 10 20 30 40 50 60 70 80 90 100


20


10


0


0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]


Figura 6.2: Componentes del vector velocidad.


218 CAP [´] ITULO 6. DISE NO DEL SISTEMA DE NAVEGACI [˜] ON [´]





1


0.8


0 10 20 30 40 50 60 70 80 90 100


0.5


0


−0.5
0 10 20 30 40 50 60 70 80 90 100


1


0


−1
0 10 20 30 40 50 60 70 80 90 100


0.5


0


−0.5
0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]


Figura 6.3: Cuaterniones.


x 10 −3
6



4





2


0


−2


−4


−6
0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]


Figura 6.4: Componentes del sesgo de la aceleraci´on medida por la IMU.


6.5. SIMULACIONES 219


7



6


5





4


3


2


1


0


−1


−2

|x 10 −3|Col2|Col3|Col4|
|---|---|---|---|
|||ωb,x|ωb,x|
|||ωb,x|ωb,x|
|||ωb,y<br>~~ω~~||
|||~~b,z~~|~~b,z~~|
|||||
|||||
|||||
|||||
|||||
|||||

0 10 20 30 40 50 60 70 80 90 100

Tiempo [s]


Figura 6.5: Componentes del sesgo de la velocidad angular medida por la IMU.


P´agina en blanco



220


# Cap´ıtulo 7 Desarrollo del Computador de Vuelo

### 7.1. Introducci´on

En este cap´ıtulo se va a plantear el desarrollo de un computador de vuelo (FC) con todas las


funcionalidades necesarias para implementar los sistemas de control y guiado desarrollados en esta tesis.


Se entiende este cap´ıtulo como una implementaci´on de la secci´on 1.2, donde se realiz´o un desarrollo


conceptual de la arquitectura del sistema de control de vuelo descrito en esta tesis. As´ı, partiendo


de esa arquitectura conceptual, se va a tratar tanto la implementaci´on hardware como software de


todos los sistemas avi´onicos que hagan posible llevar a la pr´actica las leyes de control y guiado de los


cap´ıtulos 3 y 4, y el sistema de navegaci´on del cap´ıtulo 6.


Entrando en la justificaci´on de por qu´e es necesario desarrollar sistemas avi´onicos espec´ıficos para


aviones no tripulados, lo primero que hay que tener en cuenta es que debido a la enorme variedad que


presentan estos aviones resulta dif´ıcil el empleo de sistemas avi´onicos est´andares, los cuales pueden


ser encontrados con facilidad en el mercado. As´ı, hay que tener en cuenta que los sistemas de control


de vuelo llevan muchos a˜nos funcionando con ´exito en la aviaci´on tripulada, lo que ha dado lugar al


desarrollo computadores de vuelo y dem´as sistemas estandarizados que permiten la implementaci´on


de las leyes de control de vuelo de un avi´on convencional. Sin embargo, el gran problema de estos


sistemas comerciales es que est´an dise˜nados y certificados para aeronaves tripuladas, lo cual ha dado


lugar a sistemas con tama˜nos, pesos y costes que hacen que sean imposibles de instalar en aviones no


tripulados ligeros.


No obstante, hay que tener en cuenta que con el auge que han experimentado los UAVs, han nacido


algunas empresas que comercializan sistemas de control de vuelo que implementan todos los sistemas y


sensores necesarios para el vuelo aut´onomo, en m´odulos con tama˜nos y pesos compatibles con el avi´on


con el que se est´a trabajando en esta tesis. Uno de estos sistemas comerciales, que han alcanzado gran


´exito es Piccolo, desarrollado por CloudCap [Clou]. Esta empresa permite construir un sistema avi´onico


modular, en funci´on de las necesidades concretas de la aeronave, ofreciendo adem´as un software que


permite sintonizar las leyes de control.


Otra aproximaci´on similar es AP04 de UAV Navigation [UAV ]. Este sistema permite el control de


221


222 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


aviones no tripulados ligeros haciendo uso de un m´odulo de reducido tama˜no y consumo. Hay que


mencionar que ha alcanzado gran ´exito operando en aviones utilizados como blancos a´ereos, entre


otras aplicaciones.


Estos sistemas de control de vuelo tienen la ventaja de que pueden ser adaptados con facilidad a


distintos tipos de aviones, ya que se comercializan listos para enchufar y volar. Sin embargo, desde el


punto de vista de la investigaci´on sobre leyes de control de vuelo, presentan el grave inconveniente de


ser sistemas cerrados, que ´unicamente disponen de algunos par´ametros de configuraci´on para ajustar


las ganancias de las leyes de control implementadas. Adem´as, su coste es relativamente elevado.


Para superar el hermetismo y precio de los autopilotos comerciales, han surgido algunos proyectos


basados en la idea de software libre, que tratan de desarrollar sistemas avi´onicos para aviones no


tripulados con arquitecturas abiertas, que pueden ser modificados y adaptados a las necesidades con

cretas de cada avi´on. Uno de estos ejemplos es el proyecto Paparazzi [Papa], el cual naci´o como un

trabajo de investigaci´on en la Ecole Nationale de l’Aviation Civile (ENAC). Este proyecto se abri´o a [´]


la comunidad, permitiendo que un gran n´umero de desarrolladores hayan contribuido al dise˜no tanto


del hardware del computador de vuelo y de los distintos sensores, como del software que implementa


las leyes de control, los drivers de comunicaciones con los sensores, o la propia estaci´on de tierra. El


resultado es un gran repositorio donde pueden encontrarse tanto planos de circuitos, como c´odigos


fuente de los distintos sistemas del autopiloto.


Otro ejemplo de sistema de bajo coste para la implementaci´on de leyes de control y guiado en aviones


no tripulados es Ardupilot [Ardu], el cual se basa en la conocida plataforma de desarrollo Arduino para


generar una tarjeta de bajo coste que dispone de un microprocesador, sensores de presi´on y sensores


inerciales, que permiten programar de forma r´apida leyes de control sencillas.


Aunque estos sistemas son abiertos y ofrecen la posibilidad de implementar leyes de control espec´ıficas


para cada caso, hay que tener en cuenta que se basan en microcontroladores de bajo coste, que no


permiten demasiada potencia computacional. Por ejemplo, la ´ultima versi´on de Paparazzi se basa en


el microcontrolador ARM7 LPC2148 [NXP ], con una velocidad de reloj de 60 MHz, y una memoria


de 32 KB, valores claramente inferiores a las posibilidades que ofrecen los procesadores convencionales


que se pueden encontrar en los ordenadores personales. Estas prestaciones pueden ser adecuadas para


leyes de control simples, pero resultan insuficientes para implementar leyes avanzadas, como puede ser


el sistema de guiado del cap´ıtulo 4.


Otra caracter´ıstica com´un de estos sistemas es que se han desarrollado con un gran nivel de integra

ci´on. Esto permite conseguir computadores con tama˜nos y pesos muy reducidos, a la vez que consiguen


disminuir sensiblemente el consumo de potencia el´ectrica. Esto supone una ventaja para implementar


leyes de control y guiado cerradas. Sin embargo, de cara al desarrollo de nuevas leyes de control de vue

lo puede llegar a ser un inconveniente, ya que el computador embarcado puede resultar excesivamente


r´ıgido, siendo dif´ıcil adaptarlo a las necesidades de nuevas leyes de control de vuelo.


Para una revisi´on m´as exhaustiva tanto de estos sistemas open-source como de los autopilotos co

merciales descritos anteriormente, se puede consultar [Chao 07], donde se hace una comparaci´on de


las prestaciones de cada uno de ellos.


7.1. INTRODUCCI ON [´] 223


Adem´as de estos trabajos, en la literatura cient´ıfica pueden encontrarse algunas implementaciones


de sistemas de control de vuelo, con un dise˜no abierto que permiten la programaci´on de nuevas leyes


de control y guiado, a la vez ofrecen una mayor capacidad computacional. Por ejemplo en [Jang 02] se


presenta el dise˜no y la implementaci´on de los sistemas avi´onicos del DragonFly UAV, desarrollado en


la Universidad de Stanford. Se propone una arquitectura del sistema modular, basada en el est´andar


PC104 [PC10 08b]. Esto permite hacer uso de procesadores con mayor capacidad computacional, a la


vez que se vuelve un dise˜no mucho m´as flexible, permitiendo a˜nadir o modificar los distintos m´odulos


del bus PC104 en funci´on de las necesidades.


Concretamente, la arquitectura propuesta en dicho trabajo se basa en una placa base con el proce

sador AMD K6-2e a 266 MHz y con 128 MB de memoria. Adem´as, se incorporan al bus PC104 una


tarjeta de adquisici´on de datos anal´ogicos, y otra de comunicaciones con varios puertos RS-232 que


son usados para conectar al sistema la IMU y el receptor GPS. Por otra parte, el incremento de las


capacidades del procesador hace posible usar un sistema operativo en tiempo real (concretamente en


dicho trabajo se propone QNX Neutrino [Krte 99]), lo cual facilita enormemente la programaci´on de


funciones m´as sofisticadas.


En otro trabajo como [Chri 04] puede encontrarse otra arquitectura para el computador de vuelo,

en la cual se integra un DSP [1] y una FPGA [2] para conseguir aumentar potencia de c´alculo del sistema.


Esta arquitectura se detalla en [Chri 06], donde se puede ver que se propone el uso de la FPGA para


sintetizar en ella un microcontrolador que implemente las comunicaciones con los sensores de presi´on,


IMU, GPS, etc (los cuales son integrados dentro del propio sistema). Adicionalmente, se usa un bus


dedicado para la comunicaci´on entre el microcontrolador sintetizado en la FPGA y el DSP, en el cual


se implementan las leyes de control de vuelo. Adem´as, teniendo en cuenta las limitaciones del DSP, se


emplea un sistema operativo en tiempo real como es MicroC/OS-II (ver [Labr 03]), el cual se adapta


adecuadamente a sistemas empotrados como es este caso. El resultado de dicho trabajo es un compu

tador de vuelo altamente integrado, cuyo procesador principal (DSP) se ha liberado de las labores de


gesti´on de la comunicaci´on con los distintos sensores gracias al empleo de la FPGA, que permite con

centrar la informaci´on de los sensores y enviarla al procesador principal a trav´es de un bus dedicado a


alta velocidad cuando ´este lo requiera. Adem´as, otra importante ventaja es que cuenta con un sistema


operativo en tiempo real (en una versi´on reducida), lo que facilita considerablemente el desarrollo de


las leyes de control, a la vez que permite extender el computador de vuelo a otras funcionalidades. El


elevado nivel de integraci´on permite generar un sistema de dimensiones considerablemente reducidas.


Se muestran en estas referencias aplicaciones de este sistema en helic´opteros no tripulados.


Como se desprende de los p´arrafos anteriores, pueden encontrarse en la pr´actica numerosos compu

1 Un procesador digital de se˜nales (conocido por sus siglas inglesas DSP) es un microcontrolador dise˜nado
espec´ıficamente para tareas de procesado digital de se˜nales. A diferencia de los microcontroladores de prop´osito
general, que no est´an especializados en ninguna tarea en particular, los DSP se dise˜nan espec´ıficamente para
soportar tareas de altas prestaciones, repetitivas y num´ericamente intensas, lo que les permite acelerar los
c´alculos matem´aticos implicados en el procesado de se˜nales en tiempo real.
2 Una FPGA (Field Programmable Gate Array) es un circuito integrado que contiene miles de bloques l´ogicos
cuyas interconexiones y funcionalidades son configurables. Usando un lenguaje de descripci´on de hardware (como
VHDL), se pueden sintetizar en estos dispositivos infinidad de funciones l´ogicas, tanto combinacionales como
secuenciales, las cuales permiten implementar desde elementos simples (como un multiplexor), hasta elementos
de gran complejidad (como un microprocesador).


224 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


tadores de vuelo, con caracter´ısticas visiblemente distintas. Sin embargo hay que decir que ninguno de


ellos permite satisfacer completamente todos los objetivos impuestos a la hora de llevar a cabo esta


tesis.


En primer lugar, hay que tener en cuenta que se est´a abordando aqu´ı un problema de investigaci´on


y desarrollo de nuevas leyes de control y guiado, para lo cual se necesita una plataforma de desarrollo


flexible y f´acil de adaptar a nuevas situaciones. Esto hace desaconsejable emplear algunos de los


sistemas integrados que se han descrito anteriormente, ya que en caso de presentarse nuevos requisitos


hardware para llevar a cabo las leyes de control y guiado, ser´ıa costoso adaptar el computador de vuelo


para satisfacerlos.


Por otra parte es necesario contar con gran capacidad computacional, que permita prototipar nuevas

leyes de control y guiado sin tener restricciones de capacidad de c´alculo en tiempo real [3] . Esto hace


aconsejable acudir a un sistema basado en microprocesadores convencionales (similares a los usados en


los ordenadores personales), de mayor potencia que los microcontroladores empleados en algunos de


los sistemas descritos en los p´arrafos anteriores. Con este incremento de la potencia de c´alculo tambi´en


se abre la puerta a usar el propio FC para gestionar posibles m´odulos de carga de pago embarcados


en el avi´on, lo cual aumentar´ıa la versatilidad del sistema.


Otro aspecto fundamental que hay que tener en cuenta es que el FC debe encargarse de gestionar


las comunicaciones con los distintos sensores y actuadores del avi´on, lo cual supone controlar un flujo


considerable de datos. As´ı, resulta ´util disponer de un m´odulo de gesti´on de estos sistemas avi´onicos,


de forma que se pueda liberar al procesador de estas tareas (ganando as´ı capacidad computacional).


En este sentido resulta interesante la arquitectura propuesta en [Chri 04] (anteriormente comentada),


pero cuenta con el inconveniente de plantear un sistema altamente integrado, lo que hace que sea dif´ıcil


realizar modificaciones en el hardware.


Hay que decir adem´as que para el proceso de desarrollo de leyes de control y guiado, es importante


contar con un buen modelo de la aeronave con la que se est´a trabajando. As´ı, para realizar una


identificaci´on realista de dicho modelo, resulta bastante ´util disponer de la capacidad de realizar


vuelos en “modo manual” (esto es, con un piloto en tierra controlando el avi´on), durante los cuales se


pueden recoger todas las variables de estado del avi´on, incluidas las se˜nales de control comandadas


por el piloto (para lo cual el FC necesitar´ıa disponer de un lector de se˜nales PWM provenientes de


la radio). Sin embargo, ninguno de los computadores de vuelo descritos anteriormente incorpora un


lector de se˜nales PWM que permita realizar estos vuelos de identificaci´on.


Por ´ultimo, hay que tener en cuenta que todos los objetivos anteriores deben poder satisfacerse dentro


de las limitaciones presupuestarias de esta tesis, y que el sistema resultante debe ser los suficientemente


robusto como para garantizar la seguridad del vuelo.


Con todos estos requisitos, se ha considerado conveniente desarrollar un FC adaptado a los obje

tivos de esta tesis. As´ı, entrando en la arquitectura propuesta, se va a dise˜nar un sistema modular,

basando el computador de vuelo en el est´andar PC-104+ [4] . El uso de este formato permite incorpo

3 N´otese que una vez desarrolladas, estas leyes podr´ıan ser optimizadas e implementadas en un procesador
m´as reducido, acorde con los requisitos finales.
4 Como se puede ver en [PC10 08a], se trata de una extensi´on del est´andar PC104 original, mediante la cual


7.1. INTRODUCCI ON [´] 225


rar un microprocesador de potencia notablemente superior a los microcontroladores presentes en los


sistemas integrados descritos anteriormente, lo cual permite instalar un sistema operativo en tiempo


real que facilite la labor de desarrollo de leyes de control de vuelo, a la vez que permita extender las


funcionalidades del ordenador de a bordo a otras tareas.


Sobre la placa procesadora, haciendo uso del bus PC-104+, se ha desarrollado un sistema de gesti´on


de sensores y actuadores del avi´on, que permite al microprocesador operar los sensores y actuadores


de forma transparente, sin dedicar m´as recursos que simples transacciones de datos mediante el bus


PCI104 (n´otese que este bus opera a una velocidad de transferencia de 132 Mbytes/s, lo cual permite


acceder a los sensores y actuadores de forma casi instant´anea).


Para conseguir estas funcionalidades, se ha desarrollado el m´odulo de control de sensores y actuadores


a partir de una FPGA, en la cual se implementan todos los protocolos espec´ıficos de comunicaciones


con los sensores y actuadores. La FPGA siempre permanece capturando los datos enviados por los


sensores, los cuales son interpretados y almacenados en posiciones de memoria a las que puede acceder


el microprocesador cuando los requiera. Esto permite descargar considerablemente la CPU del sistema,


que ya no tiene por qu´e interrumpir ninguna tarea en ejecuci´on para atender a los datos que los sensores


env´ıan de forma as´ıncrona.


Adem´as, otra consecuencia de emplear esta arquitectura es que hace el sistema de control de vuelo


considerablemente m´as vers´atil. As´ı, una de las grandes ventajas de esta arquitectura es que permite


aislar todos los elementos avi´onicos presentes en un avi´on no tripulado en un m´odulo compatible con el


est´andar PCI-104. Este m´odulo puede ser instalado en cualquier placa base, lo que permite seleccionar


el microprocesador del sistema de acuerdo con las necesidades espec´ıficas de cada avi´on.


Se puede ver esta arquitectura como un punto intermedio entre la propuesta mostrada en [Jang 02]


y la que se puede ver [Chri 06]. As´ı, en la primera de ellas se presenta un sistema modular, en el que


el microprocesador debe encargarse de gestionar todas las comunicaciones con los sensores; mientras


que en la segunda se propone un sistema altamente integrado, en el que la FPGA interna gestiona


todos los sensores incorporados, liberando al microprocesador principal (en este caso un DSP) de estas


labores. El principal inconveniente de la primera aproximaci´on es que se dedican demasiados recursos


de la CPU a gestionar las comunicaciones con los sensores y actuadores, los cuales suelen enviar los


datos de forma as´ıncrona y suele se necesario incluir tiempos de espera durante los que se desaprovecha

capacidad computacional. [5] Por otro lado, la segunda aproximaci´on permite conseguir un sistema muy


reducido, pero es dif´ıcilmente adaptable a nuevas necesidades, ya que el microprocesador principal est´a


integrado en ´el, por lo que si se requiriese mayor capacidad computacional, ser´ıa necesario redise˜nar


por completo el sistema para incluir un nuevo microprocesador.


Estas desventajas son superadas por la arquitectura propuesta en esta tesis. As´ı, se mantiene una


estructura modular que permite evolucionar con facilidad el sistema, al mismo tiempo que se libera


se a˜nade un bus PCI en paralelo al bus ISA del est´andar PC104.
5 En [Chri 06] se hace ´enfasis en que hay que ser muy cuidadoso a la hora de atender la comunicaci´on
as´ıncrona de los sensores, ya que si no se atiende el buffer de entrada con la adecuada frecuencia, se pueden
producir desbordamientos, lo que puede dar lugar a corrupci´on de datos (en este caso, se comenta que esta
corrupci´on de datos puede producir efectos indeseables en el sistema de navegaci´on). Esto no ocurre con el
sistema propuesto aqu´ı, ya que existe un m´odulo de la FPGA dedicado a tratar estas comunicaciones y a
guardar cada dato recibido en la posici´on correspondiente.


226 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


al microprocesador de las labores de gesti´on de los sistemas, ya que el m´odulo de control de sensores


y actuadores basado en la FPGA permite realizar todas estas tareas en paralelo. Adem´as, el uso


de la FPGA, facilita enormemente las labores de programaci´on, ya que la gesti´on de los sensores y


actuadores es totalmente transparente.


El resultado es un sistema modular, f´acilmente adaptable a nuevas necesidades y con una capaci

dad computacional adecuada para implementar leyes de control y guiado complejas. Adem´as, permite


abaratar costes, ya que se puede usar una placa base multiprop´osito, a la vez que el hardware sinte

tizado en la FPGA permite ahorrar en perif´ericos auxiliares para controlar los sensores y actuadores


(como tarjetas de comunicaci´on serie, generadores de se˜nales PWM, dispositivos conmutadores ma

nual/autom´atico, etc). De esta forma, se dispone de un computador capaz de responder a los objetivos


que se fijaron anteriormente.


Como inconveniente, hay que decir que el tama˜no del computador propuesto es mayor que el de los


sistemas integrados descritos anteriormente. Sin embargo, se ha optado por pagar este precio para


conseguir un sistema mucho m´as flexible, que facilite la tarea de desarrollo de nuevas leyes de control


de vuelo.


Entrando en la estructura de este cap´ıtulo, en la secci´on 7.2 se va a tratar la implementaci´on hard

ware del computador de vuelo. Se mostrar´a una visi´on detallada de todo el sistema en su conjunto,


pasando posteriormente a comentar los detalles de cada subsistema por separado. Por otra parte, en


la secci´on 7.3 se har´a una descripci´on del software desarrollado para este sistema.

### 7.2. Implementaci´on hardware del sistema de control de vuelo

##### 7.2.1. Arquitectura general


En la figura 7.1 se muestra una visi´on general de la arquitectura del sistema. Como se puede ver, la


implementaci´on del FC se basa en dos m´odulos principales: la placa base del sistema, que contiene el


microprocesador, los conversores anal´ogico-digitales (conocidos como ADC, por sus siglas en ingl´es) y


la conexi´on a la estaci´on de tierra; y la placa FPGA, donde se han sintetizado m´odulos que permiten


gestionar las comunicaciones con los sensores, los generadores de se˜nales PWM usados para controlar


los mandos de vuelo, y un conmutador manual-autom´atico, que permite a un piloto de seguridad en


tierra tomar el control de la aeronave en caso de ser necesario. Como se puede apreciar en la figura,


estos dos m´odulos est´an unidos por el bus PCI-104.


A continuaci´on se va a hacer una descripci´on pormenorizada de cada uno de estos m´odulos.

##### 7.2.2. Placa base


El n´ucleo del sistema reside en la placa base HERCULES II. Se trata de un computador empotrado,


con arquitectura Intel x86, que dispone de un procesado VIA Mark CoreFusion operando a 800MHz, y


7.2. IMPLEMENTACI ON HARDWARE [´] 227







































Figura 7.1: Arquitectura general del computador de vuelo.


228 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


con una memoria de 512 MB (ver figura 7.2). En este sistema se ha instalado un sistema operativo Linux

basado en el kernel 2.6.23, parcheado con la versi´on 3.8 de RTAI [6] para generar un sistema operativo


en tiempo real estricto (posteriormente se ofrecer´an m´as detalles sobre el sistema operativo).


Figura 7.2: Placa base HERCULES II.


Adem´as de la unidad procesadora (CPU), la HERCULES II dispone de conversores anal´ogico

digitales integrados, los cuales son gestionados por una FPGA interna en la que se programan los


distintos par´ametros de lectura de los canales anal´ogicos, a la vez que almacena las medias obteni

das por ´estos para ser enviados a la CPU a trav´es de un bus interno cuando ´esta lo requiera. Estos


conversores tienen una resoluci´on de 16 bits, y disponen de calibraci´on interna y de compensaci´on de


temperatura, lo cual permite obtener medidas precisas de los sensores anal´ogicos de los que dispone


el avi´on.


Como se puede ver en la figura, los sensores conectados a estos ADC son las sondas de presi´on para


medir la presi´on est´atica y din´amica, junto con los potenci´ometros de las veletas de ´angulo de ataque


y resbalamiento. Adem´as, se ha incorporado un sistema de monitorizaci´on de bater´ıas que permite


medir la tensi´on e intensidad que proporcionan las bater´ıas principales del avi´on en cada instante. Esto


permite conocer la potencia consumida y ofrecer una estimaci´on del tiempo de vuelo restante.


Es importante mencionar que aunque tanto el sistema de datos aerodin´amicos como el sistema de


6 Real-Time Application Interface [RTAI] es una extensi´on del kernel de Linux que permite dotarlo de capacidades de tiempo real estricto. La clave est´a en que RTAI instala un micro-kernel entre el hardware del
sistema y el propio kernel de Linux. Eso permite tratar los procesos de Linux como tareas de menos prioridad
que las tareas en tiempo real programadas. Se har´a una descripci´on m´as detallada del software instalado en la
secci´on 7.3.


7.2. IMPLEMENTACI ON HARDWARE [´] 229


monitorizaci´on de bater´ıas entrar´ıan dentro de lo que antes se llamaron los sistemas avi´onicos (es decir,


aquellos sensores y actuadores espec´ıficos de un avi´on no tripulado), se han conectado directamente a


la placa base en lugar de hacerlo a la FPGA (que se encarga del resto de sensores y actuadores). La


raz´on est´a es que estos sistemas son anal´ogicos, por lo que precisan los conversores anal´ogico digitales


que se han mencionado antes. As´ı, teniendo en cuenta que la placa HERCULES II ya dispone de


un sistema de adquisici´on de datos anal´ogicos de precisi´on, se opt´o por esta opci´on en lugar de usar


ADCs adicionales conectados a la FPGA. Adem´as, esto tampoco supone una merma en la capacidad


computacional, ya que la propia placa base dispone de una FPGA que se encarga de gestionar dichos


convertidores. [7]


Por otra parte, la placa base dispone de varios puertos RS-232, los cuales son usados para conectar el


FC a la estaci´on de tierra. As´ı, en uno de los puertos se ha instalado un radio-enlace Digi XBee-PRO


868 MHz que permite un alcance de 40 km en campo abierto, lo cual se ajusta a las necesidades del


avi´on. Este radio-enlace ofrece una comunicaci´on a trav´es del puerto serie totalmente transparente, de


manera que desde el PC de tierra se puede abrir un terminal virtual como si estuviese conectado al FC


a trav´es de un cable de m´odem nulo. Esto permite tener el control total del FC de forma inal´ambrica,


siempre que la aeronave est´e dentro del alcance especificado.


El inconveniente de este radio-enlace es que para obtener ese excelente alcance, debe sacrificar


bastante ancho de banda (el enlace serie soporta una velocidad m´axima de 2.4 kbps), lo cual limita el


flujo de telemetr´ıa que se puede enviar. En este sentido, se estudi´o incluir otro tipo de comunicaci´on


inal´ambrica que ofreciera una tasa de transferencia mayor, como es el caso de WiFi. Sin embargo,


esta tecnolog´ıa ofrece un alcance bastante limitado, llegando hasta los 400 metros en campo abierto,


lo cual resulta insuficiente para monitorizar la aeronave durante el vuelo.


Para permitir una conexi´on m´as r´apida al FC cuando el avi´on este en tierra, se ha usado otro puerto


RS-232 de la placa base para instalar una conexi´on serie mediante un cable de m´odem nulo. Al igual


que el radio-enlace, esta conexi´on permite abrir en el PC de tierra una terminal virtual con la que se


puede tomar el control del FC. La diferencia es que el enlace f´ısico permite alcanzar velocidades de


transferencia considerablemente mayores.

##### 7.2.3. Placa FPGA


Como se puede ver en la figura 7.1, la arquitectura propuesta incorpora una FPGA que permite


gestionar los distintos sensores del avi´on, a la vez que permite generar las se˜nales PWM usadas para


controlar los mandos de vuelo.


Tal y como se ha mencionado antes, una FPGA es un dispositivo l´ogico programable, compuesto por

miles de bloques l´ogicos cuyas funcionalidades y conexiones pueden ser programados [8], permitiendo


realizar funciones l´ogicas espec´ıficas. As´ı, mediante un lenguaje de descripci´on de hardware (en este


7 En cualquier caso, si se decidiera usar una placa base sin estos conversores, ´unicamente ser´ıa necesario
incorporar elementos ADC a la placa FPGA, conectando sus salidas digitales a cualquiera de las entradas/salidas
multiprop´osito (GPIO) que se han dejado libres en la FPGA (ver figura 7.1).
8 N´otese en este caso el t´ermino “programar” no se refiere a instalar en la FPGA un software espec´ıfico, sino
a sintetizar a nivel hardware un conjunto de funciones l´ogicas en la propia FPGA.


230 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


caso se ha usado VHDL), se puede sintetizar en ella cualquier funci´on l´ogica deseada. Esta capacidad


para sintetizar hardware“a medida”en la FPGA, supone una enorme ventaja, ya que permite integrar


en un ´unico dispositivo todos los elementos necesarios para gestionar los sensores y actuadores del


avi´on, lo cual supone un notable ahorro de coste, peso y complejidad del sistema.


Para ilustrar este efecto, consid´erese el caso de un computador de vuelo est´andar, basado un mi

crocontrolador que se encarga de gestionar todos los sistemas avi´onicos. En este caso, adem´as del


procesador, se necesitar´ıan los siguientes elementos:


Sistema de generaci´on de se˜nales PWM. Aunque existen microcontroladores con salidas PWM,


resulta muy dif´ıcil encontrar alguno que posea el n´umero de canales necesarios en esta tesis. Adem´as,


las salidas PWM suelen ser compartidas con otras salidas potencialmente necesarias, como puertos


serie, o entradas anal´ogicas. Esto hace que en la pr´actica sea necesario incluir una placa auxiliar con


otro elemento (como puede ser otro microcontrolador) dedicado a la generaci´on de se˜nales PWM.


Lector de se˜nales PWM. Si se quisieran leer todos los canales PWM con el procesador principal,


ser´ıa necesario dedicar una l´ınea de interrupci´on y un contador a cada canal PWM (para detectar


el comienzo el pulso y contabilizar su duraci´on). Puesto que no se tienen microcontroladores con


tantas l´ıneas de interrupci´on ni contadores disponibles, es necesario usar un perif´erico externo que


implemente estas funciones.


Conmutador manual/autom´atico. Se debe incorporar un multiplexor externo junto con un circuito


que contenga l´ogica de decisi´on para comandar el modo manual o el modo autom´atico en funci´on


de una se˜nal de control gestionada por el piloto.


Placa de comunicaciones. Si se incorporan los tres perif´ericos anteriores, junto con la IMU, el GPS,


o las se˜nales que provienen de los ADC, es muy probable que el microcontrolador no disponga


de suficientes puertos de entrada, lo que implicar´ıa a˜nadir adem´as un concentrador de puertos de


comunicaciones.


Con la aproximaci´on planteada en esta tesis, todos estos perif´ericos se van a sintetizar en la propia


FPGA, lo que permite obtener un sistema mucho m´as integrado, con menor consumo y coste.


La FPGA usada es el modelo Xilinx Spartan-3 XC3S400, contenida en una placa de desarrollo


Enterpoint Hollybush 1 HB1-400. En la figura 7.3 se puede ver una imagen de esta placa de desarrollo,


con los distintos componentes.


Este m´odulo se conecta a la CPU a trav´es del bus PCI-104, el cual es uno de los buses presentes en


el est´andar PC-104+. Esto permite conectar este m´odulo de gesti´on de sensores del avi´on a cualquier


placa base compatible con este est´andar, lo cual hace que el computador de vuelo sea mucho m´as


vers´atil, pudiendo ampliar la capacidad computacional sin m´as que sustituir la placa base por otra


versi´on m´as potente.


Por otro lado, hay que decir que otra de las ventajas de usar una FPGA para gestionar los distintos


sensores es que permite atender en todo momento a estos sistemas de forma simult´anea, recibiendo


todos los datos que ´estos env´ıan de forma as´ıncrona, y almacenando cada dato en una posici´on concreta


7.2. IMPLEMENTACI ON HARDWARE [´] 231



Conetor JTAG
Progamación


FPGA Xilinx

Spartan-3


Entradas/Salidas
programables



RS-232


Entradas/Salidas
programables


Bus

PCI104


Figura 7.3: Placa Hollybush 1 HB1-400.



de la memoria interna del sistema. De este modo, cuando la CPU requiera un dato concreto, s´olo debe


ejecutar una operaci´on de lectura de una posici´on de memoria conocida, lo cual se realiza de forma


casi instant´anea [9] .



Salida PWM

(hacia los servos)


Alimentación



RS-232 IMU



LEDs

manual/automático


GPIO: GPS y RPM.



Hollybush 1



Conector PCI-104


Figura 7.4: Interfaz exterior del m´odulo FPGA.



Por otra parte, hay que decir que la placa Hollybush 1 mostrada en la figura 7.3 no es por s´ı misma


un componente funcional, ya que se trata de una tarjeta con entradas y salidas gen´ericas, a la que no


pueden ser conectados directamente los distintos sensores del avi´on. As´ı, es necesario dise˜nar una placa


de interfaz que permita llevar las l´ıneas de datos digitales a los puertos de entrada/salida de la FPGA,


9 T´engase en cuenta que el bus PCI104 trabaja a una frecuencia de 33 MHz. Como se puede ver en [Shan 99],
una transacci´on de lectura de una palabra de 32 bits (que es el tama˜no de una variable tipo float) requiere 4
ciclos de reloj, lo que implica que dicha transacci´on se realizar´ıa en 120 ns aproximadamente, valor despreciable
frente al tiempo de muestreo de 20 ms al que operan los servos del sistema (y por tanto el control de actitud
del avi´on).


232 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


al mismo tiempo que provea de la alimentaci´on adecuada a cada sensor. Todo ello teniendo en cuenta


que cada sensor se conecta al FC mediante un ´unico conector que integra las l´ıneas de alimentaci´on,


tierra y datos.


En la figura 7.4 puede verse la placa de interfaz desarrollada espec´ıficamente en esta tesis. Como


se puede apreciar, esta placa se superpone sobre la Hollybush 1 (conect´andose a las l´ıneas de en

trada/salida), y sobre ella se han dispuesto distintos conectores para ubicar los sistemas que debe


gestionar la FPGA. El dise˜no de la placa de interfaz permite llevar las l´ıneas de datos de cada sensor


conectado a los correspondientes puertos de entrada/salida de la FPGA, a la vez que gestiona las

lineas de alimentaci´on y tierra para proporcionarle la potencia adecuada [10] .


Describiendo los elementos dispuestos en la placa de interfaz, por un lado pueden verse dos conectores


DB-44, de manera que a uno de ellos se conectan los distintos canales PWM generados por la radio (la


cual recibe las ´ordenes del piloto de tierra), mientras que al conector de salida se conectan directamente

los mandos de vuelo (asociados a cada canal) [11] . De esta forma, la funci´on que realiza este m´odulo de


interfaz es recibir las se˜nales de la radio, derivando los canales de se˜nal a los puertos de entrada de la


FPGA para que puedan ser registradas las acciones del piloto.


Por otra parte, estos canales son enviados a los multiplexores mostrados en la figura 7.4, a los cuales


tambi´en llegan las se˜nales PWM generadas por el FC. Para decidir la salida del sistema (esto es, cu´al


de las entradas del multiplexor se env´ıan a los mandos de vuelo a trav´es conector DB-44 de salida),


el piloto dispone de un canal de radio que es interpretado por la FPGA, la cual gestiona la se˜nal de

conmutaci´on de los multiplexores. [12]


En la figura 7.4 se puede ver tambi´en la presencia de una serie de puertos de entrada/salida gen´ericos,


dos de los cuales son usados para conectar el GPS y el sensor de RPM (dejando libre el resto para


futuras ampliaciones). Se trata de grupos de puertos con alimentaci´on a 3.3V y 5V (que son las


tensiones m´as comunes en los sistemas digitales) con comunicaci´on unidireccional o bidireccional. La


placa de interfaz se encarga de proveer de alimentaci´on a estos puertos, as´ı como de adaptar las


tensiones de las l´ıneas digitales de 5V para ser enviadas a la FPGA (ya que la tensi´on m´axima a la


entrada de ´esta es de 3.3V).


Como se describir´a posteriormente, el protocolo de comunicaciones de la IMU es RS-232 (cuyos


niveles de tensi´on no son soportados por la FPGA), adem´as de estar alimentada a 9V. As´ı, se ha


ubicado un conector dedicado que le proporciona la tensi´on adecuada, a la vez que lleva las l´ıneas de


datos a un integrado MAX-232 que funciona como puente entre los niveles l´ogicos de la FPGA y del


protocolo RS-232.


Todas las l´ıneas de datos que llegan a la placa de interfaz son enviadas a la FPGA, en la cual se


implementan los distintos protocolos de comunicaciones. La arquitectura que se ha sintetizado en la


FPGA, se puede resumir en la figura 7.5. Como se puede apreciar, se tiene un driver del bus PCI, que


10 N´otese que se disponen de varios conectores de alimentaci´on, de manera que la placa de interfaz dispone de
l´ıneas internas a 3.3V, 5V y 9V; por lo que se puede proporcionar potencia a cualquier sensor que opere a una
de estas tensiones.
11 Como se describir´a posteriormente, cada canal que controla cada mando de vuelo consta de un cable tierra,
otro de alimentaci´on y otro con una se˜nal PWM cuyo ancho de pulso indica la posici´on de los servos.
12 Se han incorporado dos circuitos multiplexores debido al elevado n´umero de canales.


7.2. IMPLEMENTACI ON HARDWARE [´] 233


se conecta directamente al puerto de expansi´on PCI-104 de la placa base, en el cual se implementa


el protocolo de comunicaciones propio de este bus. Al mismo tiempo, este controlador gestiona el bus


interno del sistema, compuesto por dos buses de datos (uno de para lectura y otro para escritura),


junto con un bus de direcciones.


Estos buses internos van conectados a cada uno de los distintos m´odulos, en los cuales se han


sintetizado diversas funciones, como la gesti´on de los protocolos de comunicaciones con la IMU y el


GPS, la medida de las revoluciones a partir de los pulsos generados por el sensor de efecto Hall del


motor, la lectura y generaci´on de se˜nales PWM, o el controlador de los multiplexores que permiten


establecer el modo manual o autom´atico del avi´on.


Todos estos m´odulos operan de forma simult´anea e independiente, de manera que la CPU no tiene


que dedicar ning´un recurso a gestionarlos, m´as all´a de establecer las consignas correspondientes (en


el caso de los lectores PWM) o de leer la informaci´on que contienen los m´odulos (en el caso de los


sensores).


En este sentido, los m´odulos que gestionan sensores del avi´on disponen de una memoria interna (con


un mapa definido), de manera que cada dato se guarda en una posici´on concreta. Para que la CPU


pueda acceder a cada dato, debe acceder a la posici´on de memoria correspondiente (lo cual se hace a


trav´es de un driver desarrollado para el sistema operativo instalado en la placa base). El m´odulo PCI


interpreta esta direcci´on y la traslada al bus de direcciones, de manera que el m´odulo seleccionado


puede identificar la petici´on, cargando el dato correspondiente en un bus de salida.


Este dato se dirige a un multiplexor, donde se recogen las salidas de todos los m´odulos. En funci´on


de la direcci´on de la transacci´on, se puede determinar a qu´e m´odulo concreto se est´a seleccionando, por


lo que el multiplexor establece como salida la entrada que le est´a llegando desde ese m´odulo concreto.


Finalmente, la salida del multiplexor es recogida por el controlador PCI, que se encarga de trasladarla


al bus PCI-104 para que pueda ser le´ıda por la CPU.


Una vez hecha esta visi´on general del funcionamiento del sistema, se va ha hacer una descripci´on


m´as detallada de cada m´odulo implementado en la FPGA. Ser´a una descripci´on cualitativa, ya que las


restricciones de espacio en este documento impiden escribir a fondo los distintos protocolos, as´ı como


la implementaci´on en VHDL de los mismos (pude consultarse [Payo 11] para ver la implementaci´on


en detalle de algunos de los m´odulos que se van a describir).


PCI Core


Este m´odulo sirve de driver de comunicaciones entre la FPGA y la CPU del sistema. Teniendo en


cuenta que el bus PCI se implementa mediante un protocolo complejo, no resulta eficiente implementar


dicho protocolo en cada uno de los m´odulos descritos en la figura 7.5, por lo que se ha optado por este


driver de comunicaciones centralizado. As´ı, se ha dise˜nado el PCI Core para que act´ue como puente


entre el bus PCI y los buses internos de datos y direcciones que permiten la comunicaci´on con el resto


de m´odulos.


Adem´as, implementa otra funcionalidad fundamental de todo dispositivo PCI, como es el protocolo


de autoconfiguraci´on del sistema. As´ı, durante el inicio del computador de vuelo, la placa base accede


234 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO



PWM_in 1


PWM_in 2


PWM_in 3


PWM_in 4


PWM_in 5


PWM_in 6


PWM_in 7


PWM_in 8


PWM_in 9


PWM_in 10


PWM_in 11


PWM_in 12


PWM_in 13


PWM_in 14


Control
Multiplexor









Sensor

Hall





IMU_RX


IMU_TX


GPS_RX


GPS_TX











Figura 7.5: Arquitectura implementada en la FPGA.


7.2. IMPLEMENTACI ON HARDWARE [´] 235


a este m´odulo para conocer las caracter´ısticas b´asicas del dispositivo PCI conectado, al mismo tiempo


que ´este informa a la CPU de la cantidad de memoria interna que necesita reservar en el mapa general


de memoria del sistema.


Bus Interno


Se trata de un conjunto de tres buses (dos de datos y uno de direcciones) que permiten la comuni

caci´on de los m´odulos con el bus PCI, a trav´es del PCI Core. Se compone de un bus de direcciones,


Ad de 11 bits (tama˜no que permite direccionar 2048 posiciones de memoria, lo cual es suficiente para


almacenar toda la informaci´on que gestionan los sensores y actuadores del avi´on); un bus de datos de


entrada de 32 bits, D in, que transfiere datos del bus PCI hacia los m´odulos; y otro bus de datos,


D out, de 32 bits, que comunica los m´odulos con el bus PCI.


Con esta informaci´on se puede tener una idea del tama˜no de memoria que ocupar´a la FPGA en el


mapa de memoria de la HERCULES II. Con un bus de direcciones de 11 bits, y con un bus de datos


de 32 bits, se demandar´a una zona de memoria de 8 KB, m´as que suficiente para implementar todas


las funcionalidades requeridas.


Multiplexor


El bus de datos de salida, D out, es un recurso compartido en el que todos los m´odulos escriben.


La escritura de m´as de un m´odulo en un mismo bus debe de ser controlada para evitar que dos


m´odulos escriban al mismo tiempo en ´el. Eso provocar´ıa un cortocircuito, haciendo que el sistema no


se comporte correctamente.


Para evitar ese conflicto, se introduce un multiplexor entre los buses de salida de los m´odulos y el


bus D out. Cuando un m´odulo requiera el uso del bus, lo comunicar´a a trav´es de una se˜nal interna y


se le conectar´a en exclusiva al bus. Un m´odulo sabr´a que es el destino de una transacci´on por los bits


m´as significativos del bus Ad.


Core Version


Este m´odulo implementa una memoria ROM y en ella se almacena la versi´on y la fecha del ultimo


dise˜no realizado. A la HERCULES II le podr´a servir para confirmar que la comunicaci´on con la FPGA


es correcta.


Reloj Interno


En este m´odulo se implementa un contador de tiempo, con una resoluci´on de un milisegundo, que se


a˜nadir´a como “timestamp” (o marca de tiempo) a cada lectura que hagan los m´odulos de sus sensores


para tener una secuenciaci´on temporal de cada dato recogido por la FPGA.


236 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


Generador PWM


Para que FC pueda gobernar el avi´on, es necesario que disponga de un m´odulo capaz de generar


las se˜nales PWM que controlan tanto los servos de las superficies aerodin´amicas como el controlador


electr´onico de velocidad del motor.


Como se puede ver en la figura 7.6, para controlar un servo, es necesario proporcionar una se˜nal


peri´odica (normalmente a 50 Hz, aunque existen algunos modelos que admiten frecuencias superiores),


de manera que cada periodo comienza con un pulso cuya anchura var´ıa entre 500 µs y 2500 µs. La


posici´on alcanzada por el servo es proporcional a esta anchura de pulso.





Anchura
(us)



2500


1500


500


0


0 2000 4000 Valor

|Col1|20 ms (50Hz)|
|---|---|
|||
|||


0 500 us 2500 us 0 500 us 2500 us

1500 us 1500 us


Figura 7.6: Se˜nales PWM en servos radio control (izquierda). Relaci´on valor-anchura del generador PWM (derecha)


La funci´on de este m´odulo es generar en paralelo las distintas se˜nales PWM que gobiernan cada


mando de vuelo del avi´on, a partir de las consignas envidadas por la CPU. As´ı, este m´odulo dispone


de 14 registros internos (uno por cada canal PWM), en los que la CPU puede escribir un valor entero


correspondiente a la posici´on de cada servo. Como se aprecia en el lado derecho de la figura 7.6, este


m´odulo convierte el valor entre 0 y 4000 escrito en el registro, en una se˜nal PWM con una anchura de


pulso comprendida entre 500 µs y 2500 µs, con una resoluci´on de 0.5 µs (lo que se corresponde con el


0.025 % del recorrido del servo).


Adem´as, hay que rese˜nar que una vez que la CPU escribe en el correspondiente registro, el m´odulo


mantiene la se˜nal PWM en el tiempo, de manera que la CPU no tiene que dedicar ning´un recurso


adicional, m´as que actualizar el registro cuando requiera un cambio de posici´on del servo.


Lector PWM


De forma an´aloga al caso anterior, la funci´on de este m´odulo es interpretar los distintos canales


PWM provenientes de la radio del avi´on, de manera que el FC pueda registrar las acciones que el


piloto de tierra est´a realizando. Como se mencion´o en la introducci´on, este m´odulo abre la puerta a


realizar ensayos en vuelo para identificar el modelo aerodin´amico del avi´on.


Con esta premisa, se ha incorporado en la FPGA un m´odulo capaz de interpretar las se˜nales PWM


de todos los canales de la radio, de manera que se puedan registrar en todo momento las acciones del


piloto.


7.2. IMPLEMENTACI ON HARDWARE [´] 237


El funcionamiento de este m´odulo es el inverso al del Generador PWM. As´ı, se disponen de 14


contadores internos que permiten medir en paralelo las anchuras de los pulsos de los 14 canales de


radio. Cada vez que se registra una medida de un canal, se guarda en una posici´on espec´ıfica de la


memoria, junto con la marca de tiempo (generada por el Reloj Interno) en el que fue registrado. La


posici´on de memoria en la que se registra la medida de cada servo es fija, de manera que la CPU


´unicamente debe realizar una operaci´on de lectura (que se lleva a cabo en aproximadamente 120 ns)


para conocer la informaci´on de un canal de la radio.


Conmutador Manual/Autom´atico


Se trata de un mecanismo de seguridad incorporado para evitar que se pierda el control de la aeronave


en caso de que se produzca un mal funcionamiento del FC durante el vuelo. As´ı, uno de los canales


del receptor de radio est´a asociado a un interruptor que posee el piloto, de manera que ´este puede


controlar desde tierra si toma los mandos o deja que opere el computador de vuelo.


Para implementar esta funcionalidad, todas las se˜nales del receptor de radio (generadas por el piloto),


junto con las se˜nales PWM generadas por el FC, van a los multiplexores de la placa de interfaz


descritos anteriormente. La salida de estos multiplexores se conecta directamente a los mandos de


vuelo, mientras que la se˜nal de conmutaci´on (que se encarga de decidir cu´al de las dos entradas es


traducida a la salida), la gestiona el m´odulo que se est´a describiendo aqu´ı.


As´ı, este m´odulo es en esencia un lector de se˜nales PWM como los descritos anteriormente, que se


encarga de interpretar el canal de conmutaci´on de la radio, generando la se˜nal de control adecuada


para configurar los multiplexores en modo manual o autom´atico en funci´on de la se˜nal recibida (la

cual es generada del piloto de seguridad). [13]


Este m´odulo es en esencia un lector de se˜nales PWM similar a los que existen en el m´odulo descrito


anteriormente. Sin embargo, se le ha incorporado l´ogica adicional para interpretar la se˜nal PWM


de entrada, decidiendo si el avi´on debe operar en modo autom´atico (de manera que es el FC quien


gobierna los mandos de vuelo, o es un piloto en tierra el que controla el avi´on).


IMU


El C´efiro est´a provisto de un sensor de medidas inerciales, que contiene aceler´ometros, gir´oscopos


y magnet´ometros en los tres ejes. Se trata de uno de los pilares b´asicos del sistema de navegaci´on


descrito en el cap´ıtulo 6, el cual hace uso de estos tres sensores, junto con las medidas proporcionadas


por el GPS para estimar con mayor precisi´on la posici´on y velocidad de la aeronave.


La unidad seleccionada es el 3DM-GX1 de Microstrain. Este dispositivo dispone de un procesador


interno con sus correspondientes conversores anal´ogico digitales calibrados, el cual realiza un filtra

do de las medidas obtenidas directamente de los sensores, al mismo tiempo que tiene internamente


implementado un Filtro de Kalman para proporcionar valores de la velocidad y actitud del veh´ıculo.


13 En este momento se ha configurado el conmutador para que se sit´ue en modo manual por defecto, de manera
que siempre predomina la acci´on del piloto de seguridad. Esto resulta ´util para los primeros ensayos del sistema
de control de vuelo, en los que se espera mantener el avi´on en todo momento en la l´ınea de visi´on del piloto.


238 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


La salida de la IMU es digital, enviando los datos por un puerto RS-232 de acuerdo al protocolo de


comunicaciones descrito en [3DM 10].


Debido a la gran cantidad de datos que puede proporcionar la IMU, ´esta no facilita ninguna infor

maci´on por defecto, sino que lo hace bajo petici´on de un controlador externo (en este caso la FPGA),


el cual especifica el tipo de dato de salida requerido. En la figura 7.7 se muestra un ejemplo de peti

ci´on de datos y de respuesta de la IMU. Como se puede apreciar, el controlador env´ıa el comando de


petici´on de n´umero de serie (en este caso 0xF1) mediante el puerto RS-232. Una vez recibido, la IMU


emplea cierto tiempo en procesarlo (el cual depende del comando requerido) tras el cual devuelve la


respuesta seg´un el formato mostrado en la figura (en este caso, se devuelve primero un byte con la


petici´on realizada, seguido por dos bytes con el n´umero de serie y otros dos bytes con un “checksum”


del mensaje que permite comprobar errores).



0xF1



0xF1


Serial MSB


Serial LSB


CheckSum MSB


CheckSum LSB



Figura 7.7: Env´ıo y respuesta de la IMU. N´umero de serie.


Por otra parte, tambi´en hay que se˜nalar que la IMU tiene dos modos de operaci´on en funci´on de c´omo


env´ıa su respuesta: el modo Continuo y el modo Polled. En modo Polled, cada vez que se requiera una


respuesta de la IMU, es necesario enviarle previamente el comando correspondiente (una respuesta por


cada comando). Por el contrario, si se configura la IMU en modo continuo, ´esta se pasa a transmitir


peri´odicamente el comando seleccionado, enviando los datos con una frecuencia que depende del tipo


informaci´on requerida. Este ser´a el modo de funcionamiento durante el vuelo, de manera que durante la


inicializaci´on se configurar´a la IMU para que devuelva de forma continua los cuaterniones, velocidades


y aceleraciones lineales, velocidades y aceleraciones angulares, y medidas del campo magn´etico.


De este modo, la funci´on del m´odulo implementado en la FPGA ser´a gestionar estas comunicaciones,


de manera que la CPU no tenga que dedicar recursos a atender el puerto serie, interrumpiendo sus

procesos cada vez que se detecte un env´ıo de la IMU. [14]


14 Hay que se˜nalar que aunque la transacci´on de la figura 7.7 sea trivial, durante la operaci´on normal del avi´on
se incrementa notablemente el flujo de datos. As´ı, como se ha comentado antes, durante el vuelo se configurar´a
la IMU en modo continuo, de forma que ´esta proporcionar´a peri´odicamente medidas de los cuaterniones, velocidades y aceleraciones lineales y velocidades y aceleraciones angulares, sumando un total de 31 bytes por paquete
a una frecuencia de 76.26 Hz. Si se usase la CPU para gestionar este flujo de datos, requerir´ıa una atenci´on
constante para evitar que se produjeran desbordamientos del buffer de entrada que dieran lugar a corrupci´on
de datos.


7.2. IMPLEMENTACI ON HARDWARE [´] 239


As´ı, se ha sintetizado una UART [15] que permite establecer la comunicaci´on serie con la IMU, a la


vez que se tiene una l´ogica de decisi´on para implementar el protocolo de comunicaciones. Para enviar


un comando a la IMU, la CPU ´unicamente debe escribir el c´odigo del comando correspondiente en un


registro de la memoria interna de la FPGA. Cuando el m´odulo de la IMU detecta una escritura en


este registro, procede a enviar el comando seleccionado.


En paralelo, el hilo de recepci´on de la UART est´a atendiendo continuamente las respuestas enviadas


por la IMU. Cuando se detecta una transacci´on, el m´odulo de recepci´on identifica el tipo de dato

enviado por la IMU [16] y guarda el paquete recibido en una posici´on espec´ıfica de la memoria interna de


la FPGA, la cual es ´unica para cada tipo de paquete de respuesta de la IMU. De este modo, cuando


la CPU necesite leer un tipo de dato, ´unicamente deber´a acceder a una zona espec´ıfica de la memoria,


donde encontrar´a la informaci´on ya formateada. N´otese que esta operaci´on requiere un tiempo de


procesador muy reducido, a la vez que se garantiza que no se pierde informaci´on, ya que el buffer de


entrada est´a constantemente atendido.


Adem´as, presenta otra notable ventaja, ya que cada vez que la FPGA recibe un paquete de la IMU


y lo almacena, le incorpora una marca de tiempo (haciendo uso del Reloj Interno). Esto permite a la


CPU conocer exactamente en qu´e momento se gener´o la medida, lo cual ayuda a la implementaci´on


del sistema de navegaci´on.


GPS


Este es el m´odulo se encarga de implementar el protocolo de comunicaciones del GPS, de manera


que pueda atender de forma aut´onoma los datos enviados por ´este, almacen´andolos en la memoria


interna de la FPGA para que puedan ser usados por la CPU cuando los necesite.


Se trata del otro pilar b´asico para implementar el sistema de navegaci´on del cap´ıtulo 6, mediante


el cual se obtienen medidas complementarias de la posici´on y la velocidad en el plano horizontal del


veh´ıculo (debido a la p´erdida de precisi´on en el canal vertical, los receptores GPS de bajo coste no


proporcionan medidas de la componente vertical de la velocidad).


El m´odulo GPS usado en el C´efiro UAV es el modelo GT-310F de RF Solutions. Como la mayor´ıa


de los m´odulos del mercado usa el protocolo de comunicaciones establecido en la especificaci´on NMEA

0182 [Asso 08]. [17]


Entrando en el modo de funcionamiento del GPS, hay que decir que a diferencia de la IMU, su


operaci´on no requiere interaccionar con un controlador externo. As´ı, cuando se enciende el dispositivo,


comienza a enviar por el puerto serie distintos paquetes de datos con informaci´on acerca de los los


sat´elites detectados, la posici´on del dispositivo, su velocidad, etc; estando estos datos encapsulados


seg´un el protocolo NMEA 0182.


15 UART son las siglas de “Universal Asynchronous Receiver-Transmitter”. Se trata de un dispositivo (que en
este caso est´a implementado en la FPGA) que permite enviar y recibir datos mediante comunicaci´on serie.
16 Cada respuesta de la IMU comienza con un byte de cabecera que indica el tipo de paquete que se va a
enviar a continuaci´on.
17 Se trata una combinaci´on de especificaciones el´ectricas y de datos utilizada no solo por receptores GPS sino
tambi´en por sonars, anem´ometros o br´ujulas girosc´opicas.


240 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


La estructura de los mensajes enviados es de la forma


$GPGSV, 3, 3, 11, 29, 09, 301, 24, 16, 09, 020,, 36,,, ∗76


donde se muestra un ejemplo de datagrama enviado por el GPS. Como se puede apreciar, el protocolo


NMEA 0182 codifica la informaci´on usando caracteres ASCII. As´ı, cada mensaje comienza con el


caracter $ (el cual no puede ser repetido durante el resto del mensaje), seguido de un c´odigo que


identifica el tipo de datagrama que se est´a enviando (en este caso GPGSV, el cual indica que es un


mensaje con informaci´on acerca de los sat´elites detectados). Tras la cabecera del mensaje, se env´ıa


una secuencia de datos separados por comas, en formato ASCII. El mensaje finaliza con el identificador


*, el cual es seguido de una suma de verificaci´on para detectar errores.


El m´odulo GPS sintetizado en la FPGA se encarga de escuchar constantemente los datos enviados


por el dispositivo. Cuando recibe un datagrama nuevo, realiza la identificaci´on del tipo de paquete


enviado, guardando la informaci´on en una zona de la memoria espec´ıfica para cada tipo de datagrama


(se registra adem´as una marca de tiempo, para saber en qu´e instante lleg´o a la FPGA cada datagra

ma). La CPU dispone del mapa de memoria donde se guarda cada paquete, de manera que cuando


necesita alguna informaci´on, s´olo debe realizar una lectura de una regi´on concreta de la memoria del


dispositivo.


RPM


Para implementar el controlador de velocidad del veh´ıculo, es necesario disponer de un sensor de


revoluciones que permita conocer el r´egimen de giro del motor. As´ı, se ha dise˜nado un sensor de


revoluciones basado en un dispositivo de efecto Hall.


Rotor del motor

Sensor de efecto

Hall


Imanes


Figura 7.8: Montaje del motor del avi´on.


Como se puede ver en la figura 7.8, se ha acoplado al rotor del motor una pletina con dos imanes de


neodimio, al mismo tiempo que en la bancada se ha instalado un sensor de efecto Hall (concretamente


es el circuito integrado A1121 de Allegro MicroSystems). El dispositivo de efecto Hall funciona como


un interruptor controlador por el cambo magn´etico detectado. As´ı, si el flujo magn´etico que lo atraviesa


sobrepasa un cierto umbral (lo cual ocurre cuando un im´an se sit´ua justo delante del sensor, como se


7.3. IMPLEMENTACI ON SOFTWARE [´] 241


puede ver en la figura 7.8), la tensi´on de salida del mismo es cero; mientras que esta tensi´on es igual


a la de alimentaci´on si el flujo detectado no sobrepasa el umbral de conmutaci´on.


Durante la operaci´on del motor, esto se traducir´a en una secuencia de pulsos detectados cada vez


que uno de los dos imanes pase delante del sensor. As´ı, midiendo el tiempo entre dos flancos de bajada


consecutivos de la se˜nal de salida del sensor, se obtendr´a el semiperiodo de giro del motor, a partir


del cual resulta trivial conocer la frecuencia de giro. De este modo, se ha sintetizado en la FPGA un

contador de 32 bits con una frecuencia de incremento de 2 MHz [18], el cual se resetear´a cada vez que


se la FPGA detecte un flanco de bajada, registrando el valor resultante del contador en una posici´on


espec´ıfica de la memoria interna (junto con la marca de tiempo en el que fue registrado el dato).

### 7.3. Implementaci´on software


En esta secci´on se va a proporcionar una descripci´on del software implementado en computador


de vuelo desarrollado en esta tesis, abarcando desde el sistema operativo hasta las aplicaciones de


usuario.


A la hora de plantearse el desarrollo del software embarcado en el FC, es necesario tener presente


las funcionalidades que se requiere que tenga este sistema. Concretamente, el computador embarcado


en el avi´on debe encargarse de las siguientes tareas:


Control de actitud y guiado. Para permitir el vuelo aut´onomo, deben implementarse las leyes


de control y guiado de los cap´ıtulos 3 y 4. Para ello, es necesario incorporar tareas peri´odicas (a la


frecuencia de trabajo del sistema de control de actitud y del sistema de guiado) en las que se realice


una medida de las variables de estado del avi´on, se obtengan las se˜nales de control generadas por


las leyes de control y guiado, y se env´ıen estas consignas a los mandos de vuelo del avi´on. Esta tarea


es cr´ıtica, ya que de ella depende la seguridad del vuelo, por lo que deber´a tener prioridad absoluta


en el computador de vuelo.


Sistema de navegaci´on. Para obtener medidas fiables de la posici´on y de la actitud del avi´on


(las cuales son requeridas por las leyes de control y guiado), es necesario implementar el sistema


de navegaci´on que se describi´o en el cap´ıtulo 6. Al igual que se mencion´o en el punto anterior, este


algoritmo debe ejecutarse de forma peri´odica, garantizando que no existen retardos significativos


que pongan en peligro la seguridad del vuelo debido a una medida imprecisa de estas variables de


estado.


Registro de datos en vuelo. A la hora de realizar ensayos en vuelo, resulta fundamental disponer


de un registro de todas las variables de estado del avi´on, de manera que pueda ser descargado en


tierra para el an´alisis exhaustivo del vuelo. As´ı, todas variables de inter´es son enviadas continuamente


a un proceso que se encarga de registrarlas en el disco duro embarcado.


18 Lo cual conseguir una resoluci´on de 0.5 µs en la medida del semiperiodo. A un r´egimen de vueltas t´ıpico de
3000 rpm, esto se traduce en una resoluci´on de 0,075 rpm.


242 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


Env´ıo de telemetr´ıa. Adem´as de registrar todos los datos de inter´es en un disco interno, es


necesario enviar peri´odicamente informaci´on a una estaci´on de tierra para poder monitorizar el


vuelo.


Gesti´on de la carga de pago. Aparte de todas estas funciones espec´ıficas del sistema de control


de vuelo, resulta ´util usar la capacidad sobrante del procesador embarcado para gestionar otros


dispositivos externos.


Entrando en la selecci´on del sistema operativo adecuado para el computador de vuelo de esta tesis, lo


primero que hay que tener en cuenta es que, como se ha mencionado antes, existen algunas tareas (como


las relacionadas con el sistema de control y guiado, y con el sistema de navegaci´on) que resultan cr´ıticas


para la seguridad del vuelo, siendo fundamental garantizar que no existen retrasos en la ejecuci´on


de este tipo de funciones. Esta restricci´on hace que no sea viable incorporar un sistema operativo


convencional, ya que no ofrecen garant´ıas acerca del cumplimiento de los tiempos de ejecuci´on de


tareas programadas.


Para tener garant´ıas de que las funciones cr´ıticas para la seguridad del vuelo se realizan en el momento


adecuado y tienen prioridad absoluta sobre cualquier otro proceso del sistema, es necesario emplear


un sistema operativo en tiempo real (denominados RTOS, por sus siglas en ingl´es).


En el mercado existen numerosos RTOS, tanto comerciales como libres, que ofrecen garant´ıas de


tiempo real estricto. Entre los sistemas comerciales m´as destacados pueden citarse VxWorks o QNX,


pudiendo encontrarse numerosos ejemplos de aplicaci´on de estos sistemas en UAVs [Jang 02, Ma 08,


Chan 10, Tang 11]. Se trata de sistemas operativos sobradamente probados, que adem´as tienen detr´as


empresas que comercializan entornos de desarrollo que facilitan considerablemente el desarrollo del


software. No obstante, su coste es elevado y por tanto no son adecuados para los objetivos plantea

dos.


Otras opciones libres para dotar al FC de un sistema operativo en tiempo real son RTAI [RTAI]


o Xenomai [Xeno]. Estas opciones no constituyen por s´ı mismas un sistema operativo completo (al


contrario de lo que ocurr´ıa con QNX o VxWorks), ya que en realidad son adaptaciones (conocidas


como parches) del kernel est´andar de Linux para dotarlo de capacidades de tiempo real estricto.


As´ı, ambas aproximaciones se basan en incluir un microkernel entre el hardware del sistema y el


kernel Linux est´andar. Este microkernel permite tratar al kernel de Linux como una tarea m´as del


sistema, dot´andola de una prioridad inferior a cualquier aplicaci´on en tiempo real que se programe


en el sistema. Adem´as, hay que decir que Xenomai y RTAI son bastante similares (en realidad ambos


nacieron del mismo proyecto), aunque RTAI evolucion´o para buscar las mejores prestaciones de tiempo


real posibles, mientras que Xenomai se centr´o en la portabilidad del software. Se puede encontrar una


comparativa de las prestaciones de estos sistemas, junto con VxWorks en [Barb 08].


Por razones de coste y prestaciones, se escogi´o el kernel Linux 2.6.23, parcheado con RTAI 3.8.


Adem´as, para gestionar los componentes espec´ıficos del sistema de control de vuelo, es necesario incluir


m´odulos adicionales al kernel de este sistema operativo. De este modo, por un lado se ha incluido el


m´odulo del kernel facilitado por el fabricante de la placa base HERCULES II, el cual implementa el


driver para gestionar los conversores anal´ogico-digitales del sistema (entre otras funciones).


7.3. IMPLEMENTACI ON SOFTWARE [´] 243


Por otro lado, ha sido necesario generar un driver propio que permita a las aplicaciones de usuario


acceder a la memoria interna de la FPGA, ya que el mapa global de memoria no es fijo (depende de


la memoria interna instalada y del orden de los dispositivos conectados a la placa base), por lo que no


puede se puede acceder directamente a dicha memoria. As´ı, a partir de la referencia [Corb 05], se ha


creado un m´odulo del kernel que permite gestionar este dispositivo PCI. Conociendo el identificador de


dispositivo sintetizado en el PCI Core de la FPGA, este driver permite identificar la zona de memoria


en la que se ubica la FPGA, reserv´andola para que no pueda ser accedida por ning´un otro elemento del


sistema. Adem´as, para permitir a las aplicaciones de usuario acceder a esta regi´on de la memoria, se


registra un “character device” (en este caso /dev/cefiro), al mismo tiempo que se realiza un “mapeo”


de la memoria de la FPGA en este fichero.


Como resultado de este proceso, para que una aplicaci´on pueda acceder a la FPGA, s´olo debe abrir el


fichero /dev/cefiro, al cual se asocia una regi´on de memoria del mismo tama˜no que la de la FPGA y su


direcci´on base es conocida. Cualquier acceso a una posici´on de la memoria de este fichero es traducido


por el kernel a un acceso a la posici´on equivalente de memoria en la FPGA, permitiendo as´ı a las


aplicaciones de usuario un mecanismo para leer y escribir en la memoria interna de la misma.


Completado el kernel del sistema operativo instalado en el FC, se pueden desarrollar las aplicaciones


de usuario que implementen las funciones que debe realizar el computador de vuelo. Por restricciones


de espacio en este documento, no se va a detallar el c´odigo con la implementaci´on en el lenguaje de


programaci´on usado (en este caso ANSI C) de las distintas funciones necesarias para hacer operativo el


sistema de control de vuelo. En lugar de esto, se va a realizar una descripci´on funcional de la estructura


del software desarrollado, cuya visi´on general se muestra en la figura 7.9.

















Figura 7.9: Estructura del software embarcado.


A continuaci´on se describe someramente el “espacio de usuario” del software desarrollado. Como


se puede apreciar, las aplicaciones de usuario se han dividido en tres m´odulos b´asicos, los cuales se


interconectan mediante“buzones de datos”que permiten la comunicaci´on entre los procesos que tienen


244 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


lugar en dichos bloques.


Entrando en la descripci´on de estos tres bloques, de forma destacada se tiene el m´odulo de tiempo


real, en el cual se implementan las funciones de control y guiado, as´ı como el sistema de navegaci´on.


De forma peri´odica, este proceso realiza una lectura de todos los sensores del avi´on, en base a los


cuales se calculan las consignas que deben enviarse a los mandos de vuelo del avi´on para llevar a cabo


la misi´on requerida.


Como se puede intuir, es crucial que esta tarea se ejecute con un tiempo de muestreo totalmente


estable, ya que un retraso excesivo podr´ıa dar lugar a la p´erdida del avi´on. De este modo, este bloque


se ha implementado como una tarea de tiempo real estricto, haciendo uso de la API LXRT que pro
porciona RTAI. [19] . Por otra parte, este proceso es el responsable de acceder a los sensores y actuadores


del avi´on, por lo que toma el control del fichero /dev/cefiro, de manera que ning´un otro proceso


puede acceder a ´el (es decir, s´olo este proceso puede acceder al mapa de memoria de la FPGA para


leer los sensores o controlar los actuadores).


Para que las variables de estado del avi´on puedan ser usadas para otros fines ajenos a las labores de


control y guiado, se han habilitado distintos “mailboxes” que permiten la comunicaci´on entre distintos


procesos del sistema. Estos elementos son esencialmente buffers FIFO (First In First Out) con un


tama˜no de determinado, de manera que por un lado se tiene un emisor que va escribiendo datos en


´el (en este caso el proceso de tiempo real), y por otro existe uno o varios procesos receptores de


informaci´on, que pueden acceder a los “mailboxes” para obtener el dato m´as antiguo presente en el


buffer (el primero que entr´o). Esto permite una comunicaci´on as´ıncrona entre los distintos procesos


del sistema, que es usada para establecer una clara separaci´on entre el m´odulo de tiempo real y el


resto de procesos del sistema.


Gracias a estos “mailboxes” se ha implementado un proceso para realizar las funciones de “Flight


Data Recorder” (FDR), de manera que permite registrar en el disco duro todas las variables de estado


de inter´es, pudiendo ser descargadas en tierra para realizar un an´alisis del vuelo. Teniendo en cuenta


que este proceso no puede acceder directamente a los sensores del avi´on, se tienen distintos mailboxes


dedicados en los que la aplicaci´on de tiempo real escribe toda la informaci´on que tenga disponible. En


el otro extremo, el FDR se encarga de almacenar en disco todos los datos existentes en los buzones,


quedando suspendido cuando se complete esta tarea a la espera de que se registren datos nuevos.


Por otra parte, hay que se˜nalar que resulta fundamental separar el control del avi´on y el FDR en dos


tareas distintas. Esto permite asignar una prioridad mayor a las tareas de control y guiado, de manera


que la CPU ´unicamente se dedicar´a a registrar datos en la unidad de almacenamiento (en este caso


es una memoria flash) cuando no necesite ser usada para otra tarea m´as urgente. Hay que tener en


cuenta que el almacenamiento de datos en disco es un proceso relativamente lento que puede generar


retardos (t´engase en cuenta que la velocidad de escritura en el disco es sensiblemente menor que en


19 LXRT es una API (Aplication Programming Interface) de RTAI que permite desarrollar aplicaciones de
tiempo real estricto en entorno de usuario, en lugar de hacerlo programando directamente en espacio kernel. La
ventaja de usar LXRT es que las aplicaciones gozan de la protecci´on de memoria que ofrece el kernel de Linux,
al mismo tiempo que se tienen las herramientas est´andares para el desarrollo de software. Por contra, hay que
decir que LXRT ofrece peores prestaciones desde el punto de vista del tiempo de respuesta, comparado con
un m´odulo de tiempo real desarrollado en espacio kernel. Como se ver´a m´as adelante, la respuesta del sistema
usando LXRT es aceptable, lo que justifica la elecci´on de este entorno de programaci´on.


7.3. IMPLEMENTACI ON SOFTWARE [´] 245


la RAM del sistema). Esto se ve agravado con el paso del tiempo, ya el tama˜no de los archivos en los


que se almacenan los datos va creciendo notablemente, de manera que el sistema operativo tendr´a que


realizar labores de gesti´on del disco que consumen un tiempo apreciable de la CPU. Si no se realizara


la separaci´on entre el proceso asociado al FDR y el proceso de tiempo real, las tareas asociadas a la


gesti´on del disco podr´ıan bloquear la CPU, impidiendo calcular a tiempo las consignas de los mandos


de vuelo, lo cual pondr´ıa en peligro la seguridad del vuelo.


Finalmente, en un tercer bloque se implementan las funciones de telemetr´ıa. Debido al reducido ancho


de banda del radio-m´odem empleado, ´unicamente es posible enviar un reducido n´umero de variables


de estado, a una frecuencia de 1 Hz. Concretamente, la aplicaci´on desarrollada permite enviar al PC


de tierra la posici´on GPS (latitud, longitud y altitud), la velocidad aerodin´amica, los ´angulos de Euler,


el r´egimen de revoluciones del motor y la potencia consumida por ´este. Estos son los datos principales


que permiten monitorizar el vuelo, as´ı como detectar si existe alguna anomal´ıa que ponga en peligro


la misi´on para ordenar la vuelta a la base.


Al igual que ocurre con el FDR, el proceso de env´ıo de datos por telemetr´ıa no tiene acceso directo a


las lecturas de los sensores, por lo que se implementa de nuevo un buz´on que permite la comunicaci´on


entre la tarea de tiempo real y el proceso de env´ıo de datos por telemetr´ıa. Como particularidad, hay


que decir que este buz´on se ha dise˜nado con una capacidad que ´unicamente le permite almacenar un


´unico paquete de datos de telemetr´ıa. As´ı, el proceso de tiempo real est´a constantemente realizando


env´ıos al buz´on (sobrescribiendo cualquier dato existente), lo que permite que cuando el proceso de


telemetr´ıa acceda a ´el, siempre est´e disponible la ´ultima medida capturada.

##### 7.3.1. Ensayos de respuesta en tiempo real


En esta secci´on, se van a exponer algunos resultados obtenidos tras realizar pruebas de funciona

miento del sistema, sobre todo en lo referente a tiempos de respuesta para tener garant´ıas que el


proceso de tiempo real no sufre retardos relevantes.


As´ı, se ha puesto en funcionamiento el computador de vuelo durante un tiempo de 20 minutos,


haciendo un muestreo intensivo de las variables de estado del avi´on. De este modo, se asign´o un

periodo de 3 ms a la tarea de tiempo real [20], de manera que en cada instante de muestreo se hace una


lectura de todos los sensores anal´ogicos y se comprueba si existe un dato nuevo en cualquiera de los


sensores digitales que gestiona la FPGA.


Todos los datos que recoge el proceso de tiempo real son enviados mediante los buzones descritos


anteriormente a un registrador de datos, que permite almacenar en disco todas las medidas recogidas.


Al mismo tiempo, se tiene otro buz´on que permite enviar las variables de estado de inter´es al proceso


que gestiona el env´ıo de datos por telemetr´ıa.


Para analizar la respuesta temporal del sistema, en la figura 7.10 se puede ver cu´al fue el intervalo


de tiempo entre dos ejecuciones consecutivas del proceso de tiempo real. Como se puede apreciar, los


20 T´engase en cuenta que se trata de una frecuencia de muestreo (333.33 Hz) considerablemente m´as elevada
a la que se usar´ıa durante la operaci´on normal del sistema de control de vuelo, la cual ser´ıa de 50 Hz.


246 CAP [´] ITULO 7. DESARROLLO DEL COMPUTADOR DE VUELO


6


5


4


3


2


1


0

0 0.5 1 1.5 2 2.5 3 3.5



Muestreo



x 10 5



Figura 7.10: Tiempo medido entre dos ejecuciones consecutivas del proceso de tiempo real.


35


30


25


20


15


10


5


0
2.6 2.8 3 3.2 3.4 3.6 3.8

Tiempo de muestreo [ms]


Figura 7.11: Histograma de los tiempos medidos entre dos ejecuciones consecutivas del proceso
de tiempo real.


7.3. IMPLEMENTACI ON SOFTWARE [´] 247


tiempos de ejecuci´on se disponen en una estrecha banda en torno al tiempo de muestreo establecido


(3 ms), estando la gran mayor´ıa en una banda de ±130µs.


Esto puede verse con m´as claridad en la figura 7.11, donde se expone el histograma de los tiempos de


muestreo obtenidos. Como se puede apreciar, un 46.68 % de las ejecuciones se realizaron con tiempos de


muestreo comprendidos entre 2.99 y 3.01 ms, mientras que un 96.96 % de las ejecuciones tuvieron lugar


con tiempos de muestreo comprendidos entre 2.85 y 3.15 ms. Finalmente, es tambi´en de destacar que


en ning´un caso se produjo un desfase una variaci´on en el tiempo de muestreo superior a 300 µs.


Estos resultados permiten tener garant´ıas de que el computador se comportar´a adecuadamente


durante la operaci´on en vuelo, ejecutando las tareas cr´ıticas de tiempo real sin retrasos significati

vos.


P´agina en blanco



248


# Cap´ıtulo 8 Conclusiones y trabajos futuros

El objetivo fundamental de esta tesis era avanzar en el desarrollo de sistemas de control y guiado para


aviones no tripulados. En este sentido, se ha considerado un enfoque integral del problema, investigando


tanto en algoritmos y leyes de control, como en la definici´on general de la arquitectura del avi´on


y su implementaci´on f´ısica. Teniendo en cuenta que se ha avanzado en campos bien diferenciados,


a continuaci´on se van analizar separadamente las conclusiones extra´ıdas y los trabajos futuros que


podr´ıan derivarse de cada uno de los temas tratados en testa tesis. Se finalizar´a este cap´ıtulo con


algunas conclusiones globales de esta disertaci´on, indicando al mismo tiempo las l´ıneas de trabajo


generales que podr´ıan llevarse a cabo.


Sistemas de Control de Actitud


Se han conseguido avances en t´ecnicas de control adaptativo no lineales aplicadas a aviones no


tripulados (las cuales han sido publicadas en congresos internacionales de primer nivel). As´ı, se ha


hecho uso del conocimiento de la f´ısica del avi´on para dise˜nar leyes longitudinales con la m´ınima


informaci´on sobre el modelo aerodin´amico del mismo, obteniendo controladores adaptativos generales,


v´alidos para estabilizar el avi´on en todo su rango operativo. Esta estructura adaptativa hace que


dichos sistemas de control sean f´acilmente portables a otras aeronaves similares, sin m´as que sintonizar


ligeramente algunas ganancias, ya que las diferencias en el modelo aerodin´amicos son compensadas


por los mecanismos de adaptaci´on (se consiguen as´ı leyes de control “plug & play”). En este sentido,


se han realizado pruebas ensayando estas leyes de control en otros aviones similares (cuyos modelos

estaban disponibles en el Area de Ingenier´ıa Aeroespacial), consiguiendo buenos resultados incluso con [´]


las mismas ganancias que se han empleado en esta disertaci´on.


Por otra parte, se ha dividido la din´amica longitudinal del avi´on en el problema de control de veloci

dad y en el problema de control de ´angulo de trayectoria, realizando el dise˜no de ambos controladores


separadamente. Adem´as, se han usado t´ecnicas cl´asicas de control para disponer de un controlador


lateral-direccional que permita cerrar el control de actitud del avi´on. Se ha observado c´omo esta sepa

raci´on ha resultado satisfactoria, obteni´endose buenos resultados en simulaciones realizadas con todos


los controladores operando conjuntamente.


249


250 CAP [´] ITULO 8. CONCLUSIONES Y TRABAJOS FUTUROS


Al hilo de esta separaci´on de controladores, resultar´ıa interesante abrir una l´ınea de trabajo futuro


que aborde el problema del estudio de la estabilidad de la aeronave con los controladores anteriores


operando de forma acoplada. As´ı, se podr´ıan emplear t´ecnicas de separaci´on de escalas de tiempo para


proporcionar algunas garant´ıas matem´aticas (aparte de la evidencia pr´actica) del funcionamiento de


los controladores operando de forma acoplada.


Otra conclusi´on que puede extraerse de este cap´ıtulo es la necesidad de incluir los efectos de las


saturaciones en el controlador de velocidad aerodin´amica. Como se ha comprobado, la din´amica de


la velocidad es relativamente lenta, debido a la inercia de la aeronave y al limitado nivel de empuje.


Esto hace que cuando se demandan cambios bruscos en la velocidad de referencia se incurren en


saturaciones del mando de motor que pueden provocar oscilaciones importantes en la respuesta si no


se toman medidas. En este sentido, en esta disertaci´on se han propuesto mecanismos para que las leyes


de adaptaci´on consideren estos efectos, consiguiendo un excelente seguimiento de consigna.


Se ha podido comprobar tambi´en la eficacia de los command filters en el control de velocidad. Estos


elementos permiten incluir f´acilmente limitaciones en la magnitud de la se˜nal de control, as´ı como en


su tasa de cambio, mostrando buenos resultados en simulaci´on. No obstante, el precio a pagar por


estas ventajas es la ausencia de demostraci´on formal de estabilidad.


En este sentido, otra tarea que podr´ıa abordarse como continuaci´on de este trabajo es la incorporaci´on


de las saturaciones en el sistema de control de ´angulo de trayectoria. Debido a su peculiar formulaci´on,


en la que algunos efectos aerodin´amicos se modelan a trav´es de una funci´on desconocida (en lugar


de usar el cl´asico modelo de incertidumbre param´etrica), no resulta trivial aplicar las t´ecnicas para


incorporar las saturaciones que se emplearon con el controlador de velocidad. As´ı, aunque se ha


comprobado que el sistema dise˜nado presenta una respuesta satisfactoria en presencia de saturaciones,


ser´ıa interesante explorar nuevos mecanismos para dar garant´ıas matem´aticas de la estabilidad del


controlador de ´angulo de trayectoria en presencia de dichas limitaciones.


Siguiendo con las l´ıneas de trabajo futuro, ser´ıa interesante tratar de eliminar algunas de las hip´otesis


realizadas en la formulaci´on de las leyes de control, para lo que se necesitar´ıa desarrollar t´ecnicas que


permitan alcanzar los objetivos propuestos sin necesidad de realizar algunas de las simplificaciones


mostradas en esta tesis. Otro aspecto que se podr´ıa abordar es el estudio de las prestaciones de


las leyes de control en caso de producirse fallos que impliquen cambios sustanciales en el modelo


aerodin´amico del avi´on. De este modo, se podr´ıa usar el car´acter adaptativo de las leyes propuestas


para generar un sistema fault tolerant con capacidad para adaptarse a cambios bruscos en el modelo


del avi´on.


Sistemas de Guiado


En este campo se puede identificar uno de los grandes avances de esta tesis. As´ı, se ha desarrollado


un nuevo sistema de guiado basado en una estructura multicapa, la cual combina una ley de guiado


cl´asica de bajo nivel (robusta y f´acil de implementar), que asegura la disponibilidad de soluciones


factibles al problema, a la vez que sirve como soluci´on inicial para la estrategia de guiado avanzada


situada en un nivel superior, la cual se basa en t´ecnicas de control predictivo. Esta estrategia de


nivel superior incorpora un mecanismo de optimizaci´on no lineal, que permite encontrar soluciones


251


de guiado que aumentan la eficiencia de la misi´on, a la vez que satisfacen las restricciones impuestas.


Se ha comprobado que esta combinaci´on de t´ecnicas resulta de gran utilidad, ya que por un lado se


incrementa la seguridad del vuelo (al garantizarse la presencia de soluciones de guiado factibles en


cada instante), a la vez que se aceleran considerablemente los procesos de optimizaci´on, ya que la


soluci´on inicial proporcionada por el sistema de bajo nivel es una buena primera aproximaci´on para


encontrar una soluci´on optimizada del problema (se facilita as´ı la implementaci´on de este algoritmo en


tiempo real). Se ha comprobado como esta soluci´on basada en m´etodos de control predictivo mejora


notablemente a las leyes de guiado cl´asicas.


Adem´as, se ha constatado la utilidad de incluir un mecanismo de estimaci´on en l´ınea de perturbacio

nes. As´ı, en las simulaciones realizadas se ha visto que este elemento mejora notablemente la soluci´on


de la ley de guiado basada en control predictivo en entornos con viento, o en presencia de otras pertur

baciones no modeladas (como por ejemplo el ruido introducido por el sistema de navegaci´on).


Otra conclusi´on interesante que puede extraerse es que los algoritmos desarrollados son aplicables a


otros problemas m´as all´a del control de vuelo de aeronaves. De esta forma, se ha mostrado c´omo estos


m´etodos pueden ser empleados para resolver problemas de guiado de veh´ıculos espaciales, considerando


en particular la maniobra de “rendezvous”, en la que se controla la aproximaci´on de un veh´ıculo


perseguidor para acoplarse a un veh´ıculo objetivo, en presencia de restricciones asociadas a la seguridad


de la maniobra, y empleando actuadores PWM.


Entrando en las l´ıneas de trabajo futuras, hay que tener en cuenta que el uso de los m´etodos de control


predictivo abre un notable abanico de posibilidades para mejorar este sistema de guiado con nuevas


funcionalidades. Por ejemplo, se podr´ıa estudiar la posibilidad de incluir restricciones adicionales al


problema, las cuales podr´ıan tener en cuenta aspectos como la presencia de zonas de exclusi´on (en las


que no se permite volar), o la existencia de puntos con tiempo de paso obligado. Al mismo tiempo,


tambi´en se podr´ıa estudiar el uso de los m´etodos de optimizaci´on asociados al control predictivo para


realizar el c´alculo de la trayectoria de referencia de la misi´on en el propio computador embarcado,


en lugar de hacerlo en tierra, en un generador de trayectorias externo. Otro aspecto de inter´es ser´ıa


incorporar en la estrategia de control predictivo la capacidad de coordinaci´on con otras aeronaves,


componiendo un sistema de control distribuido. Esto permitir´ıa abordar problemas de gran inter´es en


la actualidad, como son el vuelo en formaci´on, o la resoluci´on de conflictos para evitar colisiones entre


aviones en espacios a´ereos con gran densidad de tr´afico.


Finalmente, aunque se han obtenido buenos resultados en simulaci´on, ser´ıa deseable realizar un


estudio que permitiera demostrar la estabilidad del sistema de guiado propuesto. Para ello, siguien

do algunas aproximaciones propuestas en la literatura, se podr´ıa comenzar considerando situaciones


simplificadas, como el seguimiento de una recta, o un patr´on de vuelo circular; dejando para eta

pas futuras esta demostraci´on en un caso m´as general, con trayectorias arbitrarias y en presencia de


restricciones.


252 CAP [´] ITULO 8. CONCLUSIONES Y TRABAJOS FUTUROS


Sistemas de Datos Aerodin´amicos


Durante el desarrollo de los sistemas de control de actitud, se ha constatado que es imperativo disponer


de medidas precisas de la velocidad aerodin´amica, del ´angulo de ataque y del ´angulo de resbalamiento


del avi´on, ya que estas magnitudes condicionan notablemente las fuerzas y momentos aerodin´amicos


que act´uan sobre la aeronave. Teniendo en cuenta la ausencia en el mercado de sistemas con una


relaci´on precisi´on-coste adecuada, se ha optado por desarrollar un sistema de anemometr´ıa adaptado


a las necesidades del avi´on con el que se est´a trabajando. As´ı, se ha comprobado por medio de ensayos


en t´unel de viento, que con un adecuado estudio de configuraci´on se puede conseguir un sistema con


un buen nivel de precisi´on, a un coste razonable.


Queda como trabajo futuro la realizaci´on de una campa˜na m´as exhaustiva de experimentaci´on en


el t´unel aerodin´amico. As´ı, ser´ıa necesario realizar un montaje que permitiera ensayar la lanza de


anemometr´ıa instalada en un modelo del morro del avi´on, con el fin de cuantificar los errores intro

ducidos por la interferencia aerodin´amica, midiendo adem´as sus variaciones con los ´angulos de ataque


y resbalamiento. Estos ensayos permitir´ıan obtener un mapa de calibraci´on, que puede ser usado en


vuelo para corregir por software las medidas obtenidas en tiempo real, lo cual se traducir´ıa en una


mayor precisi´on del sistema.


Hay que tener en cuenta que una vez obtenida la calibraci´on correcta del sistema de datos aerodin´a

micos instalado en el avi´on, se puede utilizar esta lanza de anemometr´ıa como sistema de referencia


para realizar calibraciones en vuelo de otras unidades que se instalen en la aeronave. Esto abrir´ıa la


puerta a emplear sistemas de datos aerodin´amicos de dimensiones mucho m´as reducidas, que tienen


un peso y un coste sensiblemente menor. As´ı, si se tiene en cuenta que el problema de estos sistemas


reducidos es el error que cometen debido a que se ven influenciados por la interferencia aerodin´ami

ca del avi´on, se podr´ıan realizar vuelos de calibraci´on operando de forma conjunta con la lanza de


anemometr´ıa dise˜nada en esta tesis, cuantificando el error introducido en funci´on de las condiciones de


vuelo. Esto permitir´ıa obtener una curva de calibraci´on que har´ıa que el sistema de bajo coste tuviera


una precisi´on aceptable operando de forma independiente.


Sistemas de Navegaci´on


En esta tesis se ha proporcionado una nueva versi´on del Filtro Multiplicativo Extendido de Kalman


para obtener estimaciones de la posici´on y actitud mediante la integraci´on de las medidas de los


sensores inerciales y del GPS. La utilizaci´on de los cuaterniones para describir la actitud, as´ı como el


uso de t´ecnicas matem´aticas asociadas a ellos, ha permitido desarrollar una versi´on discreta de este


filtro que no requiere realizar ni integraciones ni renormalizaciones. Esto facilita la implementaci´on


del algoritmo en el computador de vuelo, a la vez que se obtiene una mejora de la precisi´on.


A partir del desarrollo realizado, ser´ıa necesario realizar experimentos en los que se pueda comprobar


la precisi´on del sistema en la pr´actica. Adem´as, estos experimentos permitir´ıan estimar las propiedades


de los errores de los sensores, con las que se podr´ıa realizar un reajuste fino de las matrices de


sintonizaci´on del filtro desarrollado. Por otra parte, para mejorar la precisi´on del filtro, resultar´ıa de


inter´es disponer de otras medidas complementarias al magnet´ometro que proporcionen una direcci´on


253


espacial conocida, ayudando as´ı a estabilizar estimaci´on de la actitud. En este sentido, se podr´ıan


explorar t´ecnicas que identifiquen los tramos de vuelo rectil´ıneo uniforme de la aeronave, durante los


cuales se podr´ıa emplear la medida indirecta de la gravedad que proporcionan los aceler´ometros para


estimar la direcci´on de la vertical local.


Computador de Vuelo


En esta tesis se ha abordado el dise˜no de un computador adecuado a las necesidades de la aeronave


con la que se est´a trabajando (se han tenido en cuenta restricciones relacionadas con el peso, el volumen,


el coste y la capacidad de c´alculo). Se ha realizado un dise˜no modular, de manera que el computador


de vuelo se sustenta en dos bloques principales. As´ı, se tiene la una placa base procesadora, sobre


la que se ha construido un m´odulo que integra el hardware de gesti´on de los sensores y actuadores


espec´ıficos en este tipo de aviones no tripulados. Ambos bloques est´an unidos mediante el bus PCI-104


(perteneciente al est´andar PC-104+), el cual puede encontrarse en multitud de equipos electr´onicos


destinados a sistemas embebidos. Adem´as, el hecho de usar un bus est´andar aumenta la versatilidad del


sistema, ya que abre la posibilidad de incluir nuevos elementos hardware (comerciales o desarrollados


a medida), sin m´as que conectarlos al bus compartido.


El uso de una FPGA en el m´odulo de gesti´on de sensores y actuadores permite liberar al procesador


principal de la aeronave de las tareas asociadas a las comunicaciones con estos elementos. N´otese que


los sensores env´ıan la informaci´on al computador de vuelo de forma as´ıncrona, por lo que es necesario


muestrear constantemente las l´ıneas de entrada para atender una posible llegada de paquetes de


datos. El hardware sintetizado en la FPGA permite atender a todos los sensores simult´aneamente,


almacenando los datos de entrada para ponerlos a disposici´on del procesador principal cuando ´este los


requiera.


Se ha constatado que esta aproximaci´on presenta notables ventajas. As´ı, se obtiene un aumento


del tiempo de c´alculo disponible para tareas espec´ıficas del control de vuelo, como son los algoritmos


de control de actitud, guiado o navegaci´on; ya que el procesador no se encarga de la gesti´on de los


sensores y actuadores. Adem´as, se eliminan los tiempos de espera asociados a la lectura de los mismos,


ya que cuando el procesador necesita una nueva medida, ´unicamente debe realizar una operaci´on


de lectura de una posici´on de memoria (lo cual se realiza en un tiempo muy reducido), en lugar


de esperar a que llegue un nuevo dato por uno de los puertos de entrada. N´otese que esto supone


tambi´en un aumento de la robustez de las comunicaciones, ya que ahora no existe el peligro de que


se produzca un desbordamiento de alg´un buffer de entrada de datos por quedar desatendido, ya que


la FPGA monitoriza continuamente (y en paralelo) todas estas l´ıneas. Tambi´en hay que destacar que


ha conseguido una gran integraci´on del hardware de gesti´on de sensores y actuadores, disminuyendo


peso, volumen y consumo. As´ı, ahora no es necesario incluir elementos hardware adicionales para leer o


generar se˜nales PWM (asociadas a los mandos de vuelo avi´on), o para interpretar los pulsos generados


por el lector de revoluciones, ya que estas funcionalidades han sido sintetizadas espec´ıficamente dentro


de la FPGA.


Entrando en las l´ıneas de trabajos futuras que se podr´ıan abrir para mejorar las prestaciones de este


computador de vuelo, se podr´ıa estudiar el uso de la FPGA realizar tareas de control de actitud o


254 CAP [´] ITULO 8. CONCLUSIONES Y TRABAJOS FUTUROS


para implementar el algoritmo del sistema de navegaci´on. Para ello, se puede explorar la posibilidad


de sintetizar en la propia FPGA microcontroladores espec´ıficos para realizar estas labores, lo cual


redundar´ıa en un aumento global de la robustez del sistema, al mismo tiempo que se obtiene un


aumento de la capacidad de c´alculo, ya que se liberar´ıa una considerable carga computacional del


procesador principal, que puede ser usada para aumentar las capacidades del sistema de guiado.


Conclusiones globales


Analizando ahora el trabajo realizado en esta tesis desde un punto de vista global, hay que resaltar


que se ha abordado el dise˜no de un sistema de control de vuelo de forma integral, esto es, en base a


una arquitectura general, se ha considerado tanto el desarrollo de las leyes de control y guiado como


de los sistemas auxiliares que proporcionan las medidas de los estados que necesitan estos bucles de


control. Esto ha permitido mejorar la integraci´on de dichos sistemas, a la vez que se ha llegado a una


soluci´on global con un coste reducido.


Adem´as, se ha constatado que resulta adecuado emplear una arquitectura multicapa en la que se


separan los problemas de guiado y de control de actitud. Esta separaci´on permite abordar ambos


problemas con t´ecnicas distintas, adaptadas a la problem´atica espec´ıfica de cada uno de ellos, lo cual


redunda en un aumento de las prestaciones de las soluciones adoptadas, lo que se traduce en una


mejora global del sistema de control de vuelo.


Al finalizar esta tesis, se disponen de todos los elementos hardware necesarios, as´ı como de las leyes


de control y guiado, junto con el sistema de navegaci´on; los cuales abren la puerta al desarrollo de una


de las principales l´ıneas de trabajo futuro, como es la experimentaci´on en vuelo. En primer lugar, ser´ıa


necesario realizar una campa˜na de ensayos para la validaci´on de los modelos de avi´on considerados.


As´ı, habr´ıa que realizar distintos vuelos de prueba en modo manual (esto es, con un piloto en tierra


controlando el avi´on), monitorizando todas las variables de estado del avi´on, as´ı como las acciones


de control realizadas por el piloto (esto permitir´ıa utilizar t´ecnicas de identificaci´on para validar los


modelos desarrollados en el cap´ıtulo 2). Una vez validado el modelo, el siguiente paso en la campa˜na


de ensayos ser´ıa realizar distintos vuelos para testear el sistema de control de actitud. As´ı, en lugar


de usar el sistema de guiado descrito en esta tesis, se podr´ıan enviar desde tierra las consignas en


velocidad, ´angulo de trayectoria y ´angulo de balance, con el fin de evaluar las prestaciones del sistema


de control de actitud aislado. En un tercer nivel, se podr´ıan comenzar las pruebas con el sistema de


control y guiado operando de forma integrada. Ser´ıa necesario realizar distintas misiones de prueba


(con un piloto de seguridad en tierra) que permitieran evaluar las prestaciones globales del sistema en


una situaci´on real.


Adem´as de esta campa˜na de ensayos en vuelo, ser´ıa de gran utilidad disponer de la capacidad de


realizar simulaciones hadware in the loop. As´ı, con el fin de simular el comportamiento de todo el


sistema de control de vuelo (tanto desde un punto de vista hardware como software), ser´ıa necesario


emplear un simulador de vuelo con capacidad para generar las se˜nales que los sensores env´ıan al


computador embarcado durante un vuelo real, al mismo tiempo que permita interpretar las se˜nales


PWM que controlan los mandos de vuelo. De esta forma, el simulador reproducir´ıa el movimiento del


avi´on, enviando las correspondientes medidas de las variables de estado al computador de vuelo, en el


255


cual se implementan las leyes de control y guiado. Esto permitir´ıa ensayar nuevas leyes de control y


guiado en unas condiciones muy realistas, antes de comenzar con la campa˜na de ensayos en vuelo, lo


cual disminuye el riesgo de fallo (y por tanto de p´erdida del avi´on).


Finalmente, para concluir esta disertaci´on, hay que resaltar que a pesar de que existen multitud de


grupos dedicados a la investigaci´on sobre aviones no tripulados, se ha comprobado que se trata de un


campo todav´ıa abierto. As´ı, se han podido realizar avances respecto al estado del arte en los distintos


temas tratados en esta tesis. Adem´as, se ha constatado que el desarrollo de sistemas de control de vuelo


requiere un perfil investigador multidisciplinar, ya que aparecen involucrados aspectos tanto te´oricos


(como el desarrollo de nuevas leyes de control a partir de modelos matem´aticos), como pr´acticos (que


involucran la implementaci´on hardware y software de los sistemas dise˜nados, as´ı como la realizaci´on


de ensayos en vuelo y en t´unel aerodin´amico). En este sentido, el autor de esta disertaci´on se ha


beneficiado enormemente de la colaboraci´on con investigadores de distinto perfil para llevar a cabo


esta tesis de car´acter multidisciplinar.


P´agina en blanco



256


# Bibliograf´ıa


[3DM 10] 3DM-GX1 - Data Communications Protocol. Version 3.1.02. Microstrain, Inc, 2010.


[Abot 59] I. H. Abot and A. E. Von Doenhoff. Theory of wings and sections. Dover, 1959.


[Adam 94] R. J. Adams, J. M. Buffington, and S. S. Banda. “Design of nonlinear control laws for


high-angle-of-attack flight”. Journal of Guidance, Control, and Dynamics, Vol. 17, No. 4,


pp. 737–746, 1994.


[Adle 56] F. Adler. “Missile guidance by three-dimensional proportional navigation”. Journal of


Applied Physics, Vol. 27, No. 5, pp. 500–507, 1956.


[Alex 05] F. Alexander, A. Boris, S. Alexander, T. Antonios, and W. B. A. “Combined adaptive


controller for UAV guidance”. European Journal of Control, Vol. 11, No. 1, pp. 71–81,


2005.


[Ande 79] B. D. O. Anderson and J. B. Moore. Optimal Filtering. Prentice-Hall, Englewood Cliffs,


New Jersey, 1979.


[Ande 90] B. D. O. Anderson and J. B. Moore. Optimal Control. Linear Quadratic Methods. Prentice


Hall, 1990.


[Andr 10] Andr´es Fern´andez Luecena. “Dise˜no, fabricaci´on, integraci´on y pruebas de uns sistema de


anemometr´ıa para UAVs.”. Proyecto Fin de Carrera. ETSI, Universidad de Sevilla, 2010.


Tutor: Francisco Gavil´an Jim´enez.


[Ardu] “Ardupilot Website”. http://www.ardupilot.co.uk/.


[Asso 08] N. M. E. Association. “NMEA 0183 Version 4.00”. Disponible en http://www.nmea.org/,


November 2008.


[B Et 96] B. Etkin and L. D. Reid. Dynamics of Flight. Stability and Control. John Wiley and Sons,


Inc, Third Ed., 1996.


[Bail 78] J. E. Bailey. “Mini-RPV Engine-Propeller Wind Tunnel Tests”. In: Proceedings of theNa

tional Free Flight Society Annual Symposium. 1978.


[Barb 08] A. Barbalace, A. Luchetta, G. Manduchi, M. Moro, A. Soppelsa, and C. Taliercio. “Per

formance comparison of VxWorks, Linux, RTAI, and Xenomai in a hard real-time appli

cation”. IEEE Transactions on Nuclear Science, Vol. 55, No. 1, pp. 435–439, 2008.


257


258 BIBLIOGRAF [´] IA


[Bear 05] R. Beard, D. Kingston, M. Quigley, D. Snyder, R. Christiansen, W. Johnson, T. McLain,


and M. Goodrich. “Autonomous vehicle technologies for small fixed-wing UAVs”. Journal


of Aerospace Computing, Information and Communication, pp. 92–108, 2005.


[Beki 07] E. Bekir. Introduction to modern navigation systems. World Scientific, 2007.


[Bela 07] J. Belanger, A. Desbiens, and E. Gagnon. “UAV Guidance with Control of Arrival Time”.


In: Proceedings of the 2007 American Control Conference. 2007.


[Bern 98] F. Bernelli-Zazzera, P. Mantegazza, and V. Nurzia. “Multi-pulse-width modulated control


of linear systems”. Journal of Guidance, Control, and Dynamics, Vol. 21, No. 1, pp. 64–70,


1998.


[Biez 99] D. J. Biezad. Integrated navigation and guidance systems. AIAA, 1999.


[Bijk 08] J. Bijker and W. Steyn. “Kalman Filter Configurations for a Low-Cost Loosely Integrated


Inertial Navigation System on an Airship”. Control Engineering Practice, Vol. 16, No. 12,


pp. 1509–1518, 2008.


[BL S 03] B.L. Stevens and F.L. Lewis. Aircraft Control and Simulation. John Wiley and Sons, Inc,


Second Ed., 2003.


[Blak 85] W. B. Blake. “Prediction of Fighter Aircraft Dynamic Derivatives Using Digital Datcom”.


In: Proceedings of the AlAA 3rd Applied Aerodynamics Conference. 1985.


[Blak 91] J. H. Blakelock. Automatic control of aircraft and missiles. John Wiley & Sons, Second


Ed., 1991.


[Bonn 08] S. Bonnabel, P. Martin, and P. Rouchon. “Symmetry-Preserving Observers”. IEEE Tran

sactions on Automatic Control, Vol. 53, No. 11, pp. 2514–2526, 2008.


[Bonn 09] S. Bonnabel, P. Martin,, and P. Rouchon. “Non-Linear Symmetry-Preserving Observers


on Lie Groups”. IEEE Transactions on Automatic Control, Vol. 54, No. 7, pp. 1709–1713,


2009.


[Bosc 10] P. J. Boschetti, E. M. C´ardenas, and A. Amerio. “Stability of an Unmanned Airplane


using a Low-Order Panel Method”. In: Proceedings of the AIAA Guidance, Navigation,


and Control Conference. 2010.


[Boyl 99] D. Boyle and G. Chamitoff. “Autonomous maneuver tracking for self-piloted vehicles”.


Journal of Guidance, Control, and Dynamics, Vol. 22, No. 1, pp. 58–67, 1999.


[Breg 08] L. Breger and J. P. How. “Safe trajectories for autonomous rendezvous of spacecraft”.


Journal of Guidance, Control and Dynamics, Vol. 31, No. 5, pp. 1478–1489, 2008.


[Cama 04] E. Camacho and C. Bordons. Model Predictive Control. Springer-Verlag, 2004.


[Cama 94] E. Camacho, M. Berenguel, and C. Bordons. “Adaptive Generalized Predictive Control of


a Distributed Collector Field”. IEEE Transactions on Control Systems Technology, Vol. 2,


pp. 462–468, 1994.


BIBLIOGRAF [´] IA 259


[Cao 11] L. Cao, S. Zhang, X. Li, Y. Liu, and Y. Liu. “Nonlinear adaptive block backstepping con

trol using command filter and neural networks approximation”. Information Technology


Journal, Vol. 10, No. 12, pp. 2284–2291, 2011.


[Cart 98] T. E. Carter. “State Transition Matrices for Terminal Rendezvous Studies: Brief Survey


and New Example”. Journal of Guidance, Control and Dynamics, Vol. 21, No. 1, pp. 148–


155, 1998.


[Chan 10] V. Chandhrasekaran and E. Choi. “Fault tolerance system for UAV using hardware in


the loop simulation”. In: NISS2010 - 4th International Conference on New Trends in


Information Science and Service Science. pp. 293–300, 2010.


[Chao 07] H. Chao, Y. Cao, and Y. Chen. “Autopilots for small fixed-wing unmanned air vehicles:


A survey”. In: Proceedings of the 2007 IEEE International Conference on Mechatronics


and Automation, ICMA 2007. pp. 3144–3149, 2007.


[Chri 04] H. Christophersen, W. Pickell, A. Koller, S. Kannan, and E. Johnson. “Small adaptive


flight control systems for UAVs using FPGA/DSP technology”. In: Collection of Technical


Papers - AIAA 3rd Unmanned-Unlimited Technical Conference, Workshop, and Exhibit.


pp. 780–787, 2004.


[Chri 06] H. Christophersen, R. Pickell, J. Neidhoefer, A. Koller, S. Kannan, and E. Johnson. “A


compact guidance, navigation, and control system for unmanned aerial vehicles”. Journal


of Aerospace Computing, Information and Communication, Vol. 3, No. 5, pp. 187–213,


2006.


[Cloh 60] W. H. Clohessy and R. S. Wiltshire. “Terminal guidance systems for satellite rendezvous”.


Journal of the Aerospace Sciences, Vol. 27, No. 9, pp. 653–658, 1960.


[Clou] “Cloud Cap Technology Official Website”. http://www.cloudcaptech.com/.


[Corb 05] J. Corbet, A. Rubini, and G. Kroah-Hartman. Linux Device Drivers. O’Reilly Media,


2005.


[Daum 05] F. Daum. “Nonlinear filters: beyond the Kalman filter”. IEEE Aerospace and Electronic


Systems Magazine, Vol. 20, pp. 57–69, 2005.


[Dong 12] W. Dong, J. Farrell, M. Polycarpou, V. Djapic, and M. Sharma. “Command filtered


adaptive backstepping”. IEEE Transactions on Control Systems Technology, Vol. 20,


No. 3, pp. 566–580, 2012.


[Farr 03] J. Farrell, M. Polycarpou, and M. Sharma. “Adaptive backstepping with magnitude, rate,


and bandwidth constraints: Aircraft longitude control”. In: Proceedings of the American


Control Conference. pp. 3898–3904, 2003.


[Farr 05] J. Farrell, M. Sharma, and M. Polycarpou. “Backstepping-based flight control with adapti

ve function approximation”. Journal of Guidance, Control, and Dynamics, Vol. 28, No. 6,


pp. 1089–1102, 2005.


260 BIBLIOGRAF [´] IA


[Farr 06] J. A. Farrell and M. M. Polycarpou. Adaptive approximation based control. Unifying


neural, fuzzy and traditional adaptive approximation approaches. Wiley-Interscience, 2006.


[Farr 09] J. Farrell, M. Polycarpou, M. Sharma, and W. Dong. “Command filtered backstepping”.


IEEE Transactions on Automatic Control, Vol. 54, No. 6, pp. 1391–1395, 2009.


[Fehs 03] W. Fehse. Automated Rendezvous and Docking of Spacecraft. Cambridge University Press,


Cambridge, UK, 1st Ed., 2003. pp. 171–215.


[Finc 60] R. D. Finck. USAF Stability and Control Datcom. Air Force Wright Aeronautical Labo

ratories, october 1960. AFWAL-TR-83-3048.


[Gavi 09] F. Gavilan, R. Vazquez, and E. F. Camacho. “Robust Model Predictive Control for


Spacecraft Rendezvous with Online Prediction of Disturbance Bounds”. In: IFAC Aeros

pace Guidance, Navigation and Flight Control Systems (AGNFCS’09) Workshop. Samara


(Russia). 2009.


[Gavi 10] F. Gavilan, R. Vazquez, and E. F. Camacho. “Control Predictivo Robusto Aplicado a


Rendezvous de Veh´ıculos Espaciales”. In: Comunicaciones en las XXXI Jornadas de


Autom´atica. Ja´en. CEA-IFAC, 2010.


[Gavi 11a] F. Gavilan, J. A. Acosta, and R. Vazquez. “Control of the longitudinal flight dynamics of


an UAV using adaptive backstepping”. In: IFAC World Congress. Milano. 2011.


[Gavi 11b] F. Gavilan, R. Vazquez, and J. A. Acosta. “Output-Feedback Control of the Longitudinal


Flight Dynamics Using Adaptative Backstepping”. In: CDC/ECC Orlando, Florida. 2011.


[Gavi 12] F. Gavilan, R. Vazquez, and E. Camacho. “Chance-constrained model predictive control


for spacecraft rendezvous with disturbance estimation”. Control Engineering Practice,


Vol. 20, No. 2, pp. 111–122, 2012.


[Gell 06] D. Geller. “Linear Covariance Techniques for Orbital Rendezvous Analysis and Autono

mous Onboard Mission Planning”. Journal of Guidance, Control and Dynamics, Vol. 29,


No. 6, pp. 1404–1414, 2006.


[Grac 57] W. Gracey. “Measurement of Static Preassure on Aircraft”. Tech. Rep., NACA TN 1364,


1957.


[Grac 58] W. Gracey. “Summary of Methods of Measuring Angle of Attack on Aircraft”. Tech. Rep.,


NACA TN 4351, 1958.


[Grac 80] W. Gracey. “Measurement of Aircraft Speed and Altitude”. Tech. Rep., NASA Reference


Publication 1046, 1980.


[Grew 01] M. S. Grewal and A. P. Andrews. Kalman Filtering: Theory and Practice. Wiley, 2001.


[Grew 07] M. S. Grewal, L. R. Weill, and A. P. Andrews. Global Positioning Systems, Inertial


Navigation and Integration. Wiley, 2007.


BIBLIOGRAF [´] IA 261


[Gugl 11] G. Guglieri, F. Quagliotti, and G. Speciale. “Optimal Trajectory Tracking for an Auto

nomous UAV”. Automatic Control in Aerospace Journal, march 2011.


[Hans 06] A. J. Hanson. Visualizing quaternions. Morgan Kauffman, 2006.


[Hark 03] O. H¨arkeg˚ard. Backstepping and Control Allocation with Applications to Flight Control.


PhD thesis, Link¨oping Universtity, 2003.


[Hart 03] R. Hartley and A. Zisserman. Multiple View Geometry in Computer Vision. Cambridge


University Press, Cambridge, UK, 2nd Ed., 2003. pp. 26–36.


[Hens 98] M. A. Henson. “Nonlinear model predictive control: current status and future directions”.


Computers & Chemical Engineering, Vol. 23, No. 2, pp. 187 – 202, 1998.


[Hill 78] G. Hill. “Researches in lunar theory”. American Journal of Mathematics, Vol. 1, No. 3,


pp. 5–26, 129–147, 245–260, 1878.


[Houg] E. L. Houghton and P. W. Carpenter. Aerodynamics for Engineering Students.


Butterworth-Heinemann, Fifth Ed.


[How 01] J. How and M. Tillerson. “Analysis of the impact of sensor noise on formation flying


control”. In: American Control Conference. pp. 3986–3991, 2001.


[Hugh 04] P. C. Hughes. Spacecraft Attitude Dynamics. Dover, 2004.


[Hull 07] D. G. Hull. Fundamentals of Airplane Flight Mechanics. Springer-Verlag, 2007.


[Humi 08] M. Humi and T. Carter. “Orbits and Relative Motion in the Gravitational Field of an


Oblate Body”. Journal of Guidance, Control and Dynamics, Vol. 31, No. 3, pp. 522–532,


2008.


[Ieko 99] T. Ieko, Y. Ochi, and K. Kanai. “New design method for pulse-width modulation control


systems via digital redesign”. Journal of Guidance, Control, and Dynamics, Vol. 22, No. 1,


pp. 123–128, 1999.


[Inal 02] G. Inalhan, M. Tillerson, and J. P. How. “Relative Dynamics and Control of Spacecraft


Formations in Eccentric Orbits”. Journal of Guidance, Control and Dynamics, Vol. 25,


No. 1, pp. 48–59, 2002.


[ISO 75] ISO 2533-1975. May 1975. Standard Atmosphere.


[Jack 08] S. Jackson, J. Tisdale, M. Kamgarpour, B. Basso, and J. Hedrick. “Tracking controllers


for small UAVs with wind disturbances: Theory and flight results”. In: Proceedings of the


IEEE Conference on Decision and Control. pp. 564–569, 2008.


[Jang 02] J. S. Jang and C. Tomlin. “Design and Implementation of a Low Cost, Hierarchical and


Modular Avionics Architecture for the DragonFly UAVs”. In: AIAA Guidance, Naviga

tion, and Control Conference and Exhibit. Monterey, California. 2002.


262 BIBLIOGRAF [´] IA


[Joel 11] E. Joelianto, E. Sumarjono, A. Budiyono, and D. Penggalih. “Model predictive control


for autonomous unmanned helicopters”. Aircraft Engineering and Aerospace Technology,


Vol. 83, No. 6, pp. 375–387, 2011.


[Kalm 60] R. E. Kalman. “A new approach to linear filtering and prediction problems”. Trans.


ASME J. Basic Eng., Vol. 82, pp. 35–45, 1960.


[Kalm 61] R. E. Kalman and R. S. Bucy. “New results in linear filtering and prediction theory”.


Trans. ASME J. Basic Eng., Vol. 83, pp. 95–108, 1961.


[Kami 98] I. Kaminer, A. Pascoal, E. Hallberg, and C. Silvestre. “Trajectory tracking for autonomous


vehicles: An integrated approach to guidance and control”. Journal of Guidance, Control,


and Dynamics, Vol. 21, No. 1, pp. 29–38, 1998.


[Kang 09] Y. Kang and J. Hedrick. “Linear tracking for a fixed-wing UAV using nonlinear model


predictive control”. IEEE Transactions on Control Systems Technology, Vol. 17, No. 5,


pp. 1202–1210, 2009.


[Kapl 06] E. D. Kaplan and C. J. Hegarty. Understanding GPS. Artech House, 2006.


[Kayt 97] M. Kayton and W. R. Fried. Avionics navigation systems. John Wiley and Sons, 1997.


[Kevi 06] T. Keviczky and G. Balas. “Receding horizon control of an F-16 aircraft: A comparative


study”. Control Engineering Practice, Vol. 14, No. 9, pp. 1023–1033, 2006.


[Khal 02] H. Khalil. Nonlinear Systems. Prentice-Hall, 3rd Ed., 2002.


[Kim 02] H. Kim, D. Shim, and S. Sastry. “Nonlinear model predictive tracking control for


rotorcraft-based unmanned aerial vehicles”. In: Proceedings of the American Control Con

ference. pp. 3576–3581, 2002.


[Kimb 03] R. D. Kimberlin. Flight Testing Of Fixed-Wing Aircraft. AIAA Education Series, 2003.


[Klei 06] V. Klein and E. A. Morelli. Aircraft system identification : theory and practice. AIAA


Education Series, 2006.


[Krst 95a] M. Krsti´c, I. Kanellakopoulos, and P. Kokotovi´c. Nonlinear and Adaptive Control Design.


John Wiley, 1995.


[Krst 95b] M. Krstic and P. V. Kokotovic. “Lean backstepping design for a jet engine compressor


model”. In: IEEE Conference on Control Applications. pp. 1047–1052, 1995.


[Krte 99] R. Krten. Getting Started with QNX Neutrino 2: A Guide for Realtime Programmers.


Parse Software Devices, 1999.


[Labr 03] J. J. Labrosse. MircoC/OS-II, The Real-Time Kernel. CMP Books, 2003.


[Li 00] P. Li, M. Wendt, and G. Wozny. “Robust model predictive control under chance cons

traints”. Computers and Chemical Engineering, Vol. 24, No. 2-7, pp. 829–834, 2000.


BIBLIOGRAF [´] IA 263


[Loui 98] Louis V. Schmidt. Introduction to Aircraft Flight Dynamics. AIAA Education Series,


1998.


[Ma 08] X. Ma, J. Fang, and W. Sheng. “Development of an onboard software system for mini un

manned aerial vehicle based on VxWorks”. Lecture Notes in Computer Science (including


subseries Lecture Notes in Artificial Intelligence and Lecture Notes in Bioinformatics),


Vol. 5314 LNAI, No. PART 1, pp. 362–370, 2008.


[Mark 03] F. Markley. “Attitude Error Representations for Kalman Filtering”. Journal of Guidance,


Control and Dynamics, Vol. 26, No. 2, pp. 311–317, 2003.


[Mart 10] P. Martin and E. Sala¨un. “Generalized Multiplicative Extended Kalman Filter for Aided


Attitude and Heading Reference System”. In: AIAA Guidance, Navigation, and Control


Conference. 2010.


[McGe 06] T. McGee and J. Hedrick. “Path planning and control for multiple point surveillance


by an unmanned aircraft in wind”. In: Proceedings of the American Control Conference.


pp. 4261–4266, 2006.


[McLe 90] D. McLean. Automatic Flight Control Systems. Prentice Hall, 1990.


[McRu 73] D. McRuer, I. Ashkenas, and D. Graham. Aircraft Dynamics and Automatic Control.


Princeton University Press, 1973.


[Nich 93] R. A. Nichols, R. T. Reichert, and W. J. Rugh. “Gain scheduling for H ∞ controllers: A


flight control example”. IEEE Trans. Contr. Syst. Tech., Vol. 1, No. 2, pp. 69–78, 1993.


[NIMA 00] NIMA TR8350.2. Department of Defense World Geodetic System 1984, Third Ed., Ja

nuary 2000. Amendment 1.


[NXP ] “NXP LPC2148 Datasheet”. Disponible en:


http://www.nxp.com/products/microcontrollers/arm7/lpc2100/.


[Ochi 91] Y. Ochi and K. Kanai. “Design of restructurable flight control systems using feedback


linearization”. Journal of Guidance, Control, and Dynamics, Vol. 14, No. 5, pp. 903–911,


1991.


[Ol 08] M. Ol, C. Zeune, and M. Logan. “Analytical - Experimental comparison for small electric


unmanned air vehicle propellers”. In: Collection of Technical Papers - AIAA Applied


Aerodynamics Conference. 2008.


[Pama 98] B. Pamadi. Performance, Stability, Dynamics, and Control of Airplanes. AIAA Education


Series, 1998.


[Papa] “Paparazzi Official Website”. http://paparazzi.enac.fr/.


[Par 08] M. Par, S. Kim, C. Ryoo, K. Choi, and C. Park. “Development of Alpha Sensor for


Unmanned Aerial Systems”. In: SICE Annual Conference. Society of Instrument and


Control Engineers, 2008.


264 BIBLIOGRAF [´] IA


[Park 04] S. Park, J. Deyst, and J. P. How. “A new nonlinear guidance logic for trajectory tracking”.


In: Proceedings of Guidance, Navigation and Control Conference, AIAA 2004-4900. 2004.


[Park 07] S. Park, J. Deyst, and J. How. “Performance and lyapunov stability of a nonlinear path

following guidance method”. Journal of Guidance, Control, and Dynamics, Vol. 30, No. 6,


pp. 1718–1728, 2007.


[Payo 11] V. Payo. “Dise˜no e implementaci´on de un Figlth Data Recorder para un avi´on no tripu

lado.”. Proyecto Fin de Carrera. ETSI, Universidad de Sevilla, 2011. Tutor: Francisco


Gavil´an Jim´enez.


[PC10 08a] PC/104 Embedded Consortium. “PC/104-plus Specification. Version 2.3”. Disponible en


http:/www.pc104.org/, October 2008.


[PC10 08b] PC/104 Embedded Consortium. “PC/104 Specification. Version 2.6”. Disponible en


http:/www.pc104.org/, October 2008.


[Pedd 08] I. K. Peddle. Acceleration Based Manoeuvre Flight Control System for Unmanned Aerial


Vehicles. PhD thesis, Stellenbosch University, December 2008.


[Phil 09] W. F. Phillips. Mechanics of Flight. Wiley, Second Ed., 2009.


[Ren 04] W. Ren and R. Beard. “Trajectory tracking for unmanned air vehicles with velocity and


heading rate constraints”. IEEE Transactions on Control Systems Technology, Vol. 12,


No. 5, pp. 706–716, 2004.


[Renc 98] A. C. Rencher. Multivariate Statistical Inference and Applications. Wiley, New York, 1st


Ed., 1998. pp. 40–42.


[Rich 02] A. Richards, T. Schouwenaars, J. P. How, and E. Feron. “Spacecraft Trajectory Plan

ning with Avoidance Constraints Using Mixed-Integer Linear Programming”. Journal of


Guidance, Control, and Dynamics, Vol. 25, No. 4, pp. 755–764, 2002.


[Rich 03] A. G. Richards and J. How. “Performance evaluation of rendezvous using model predictive


control”. AIAA Paper 2003-5507, 2003.


[Rich 04] A. G. Richards. Robust Constrained Model Predictive Control. PhD thesis, Massachusetts


Institute of Technology, Cambridge, MA, 2004. pp. 27–77.


[Rich 59] N. R. Richardson and A. O. Pearson. “Wind-tunnel calibrations of a combined pitot-static


tube vane-type flow-direction transmitter, and stagnation-temperature element at mach


numbers from 0.60 to 2.87”. Tech. Rep., NACA TN D-192, 1959.


[Rick 90] N. Ricker. “Model predictive control with state estimation”. Industrial and Engineering


Chemistry Research, Vol. 29, No. 3, pp. 374–382, 1990.


[Roge 01] R. M. Rogers. Applied mathematics in integrated navigation systems. AIAA, 2001.


[Rosk 95] J. Roskam. Airplane Flight Dynamics and Automatic Flight Controls - Part II. DARCor

poration, 1995.


BIBLIOGRAF [´] IA 265


[RTAI] “RTAI Official Website”. https://www.rtai.org/.


[Rugh 00] W. Rugh and J. Shamma. “Research on gain scheduling”. Automatica, Vol. 36, No. 10,


pp. 1401–1425, 2000.


[Savk 03] A. Savkin, P. Pathirana, and F. Faruqi. “Problem of precision missile guidance: LQR


and H ∞ control frameworks”. IEEE Transactions on Aerospace and Electronic Systems,


Vol. 39, No. 3, pp. 901–910, 2003.


[Schw 99] A. Schwarm and M. Nikolaou. “Chance-constrained model predictive control”. AIChE


Journal, Vol. 45, No. 8, pp. 1743–1752, 1999.


[Shan 99] T. Shanley and D. Anderson. PCI System Architecture. Mindshare, 1999.


[Shie 96] L. S. Shieh, W. M. Wang, and J. Sunkel. “Design of PAM and PWM controllers for


sampled-data interval systems”. ASME Journal of Dynamic Systems, Measurement and


Control, Vol. 118, No. 4, pp. 673–681, 1996.


[Shne 98a] N. A. Shneydor. Missile Guidance and Pursuit: Kinematics, Dynamics and Control.


Woodhead Publishing, 1998.


[Shne 98b] N. Shneydor. Missile Guidance and Pursuit. Horwood Publishing, 1998.


[Slat 97] R. Slattery and Y. Zhao. “Trajectory synthesis for air traffic automation”. Journal of


Guidance, Control, and Dynamics, Vol. 20, No. 2, pp. 232–238, 1997.


[Sleg 06] N. Slegers, J. Kyle, and M. Costello. “Nonlinear model predictive control technique for


unmanned air vehicles”. Journal of Guidance, Control, and Dynamics, Vol. 29, No. 5,


pp. 1179–1188, 2006.


[Sonn 07] L. Sonneveldt, Q. Chu, and J. Mulder. “Nonlinear flight control design using constrained


adaptive backstepping”. Journal of Guidance, Control, and Dynamics, Vol. 30, No. 2,


pp. 322–336, 2007.


[Sonn 09] L. Sonneveldt, E. Van Oort, Q. Chu, and J. Mulder. “Nonlinear adaptive trajectory control


applied to an F-16 model”. Journal of Guidance, Control, and Dynamics, Vol. 32, No. 1,


pp. 25–39, 2009.


[Sonn 10] L. Sonneveldt. Adaptive Backstepping Flight Control for Modern Fighter Aircraft. PhD


thesis, Delft University of Techonolgy, 2010.


[Tang 11] Y.-R. Tang and Y. Li. “The software architecture of a reconfigurable real-time onboard


control system for a small UAV helicopter”. In: URAI 2011 - 2011 8th International


Conference on Ubiquitous Robots and Ambient Intelligence. pp. 228–233, 2011.


[Titt 05] D. Titterton and J. Weston. Strapdown inertial navigation technology. IEEE, 2005.


[Torn] “Tornado Vortex Lattice Website”. http://www.redhammer.se/tornado/.


266 BIBLIOGRAF [´] IA


[Tsou 11] A. Tsourdos, B. White, and M. Shanmugavel. Cooperative Path Planning of Unmanned


Aerial Vehicles. John Wiley & Sons, 2011.


[UAV ] “UAV Navigation Official Website”. http://uavnavigation.org/.


[Vale 11] A. Valenzuela, D. Rivas, F. Gavil´an, and R. V´azquez. “Optimal Trajectory Generation for


UAVs Using Dynamic Trajectory Modeling”. In: Proceedings of the Research, Development


and Education on Unmanned Aerial Systems Workshop (RED-UAS). 2011.


[Vazq 11] R. Vazquez, F. Gavilan, and E. F. Camacho. “Trajectory Planning for Spacecraft Ren

dezvous with On/Off Thrusters”. In: IFAC World Congress. Milano. 2011.


[Wang 03] P. Wang, M. Mokuno, and F. Hadaegh. “Formation Flying of multiple spacecraft with


automatic rendezvous and docking capability”. AIAA Paper 2003-5363, 2003.


[Wie 98] B. Wie. Space vehicle dynamics and control. AIAA Education Series, 1998.


[Will 79] J. E. Williams and S. R. Vukelich. “The USAF stability and control DATCOM. Volume


I, users manual”. Tech. Rep., Air Force Wright Aeronautical Laboratories, april 1979.


[Woff 08] D. C. Woffinden and D. K. Geller. “Navigating the road to autonomous orbital rendez

vous”. Journal of Spacecraft and Rockets, Vol. 44, No. 4, pp. 898–909, 2008.


[Xeno] “Xenomai Official Website”. http://www.xenomai.org/.


[Yama 07] T. Yamasaki, H. Sakaida, K. Enomoto, H. Takano, and Y. Baba. “Robust Trajectory

Tracking Method for UAV Guidance Using Proportional Navigation”. In: Proceedings of


the International Conference on Control, Automation and Systems 2007. 2007.


# Ap´endice A Sistemas de Referencia

En este ap´endice se van a detallar los distintos sistemas de referencia usados en los distintos modelos


de aeronave.

##### Sistema de ejes tierra F E


Se trata de un sistema de referencia fijo en el centro de la Tierra y que participa de su movimiento de


rotaci´on. Resulta de gran utilidad, por ser el sistema de referencia base para expresar las coordenadas


GPS. Se considerar´a inercial.


Se define de la siguiente forma:


Origen (O E ): centro de la Tierra.


x E : en el plano ecuatorial, hacia un punto de referencia de la superficie terrestre.


z E : en el eje polar, apuntando hacia el norte.


y E : completando el triedro a derechas.


Otra forma de expresar una posici´on en este sistema de referencia es mediante coordenadas geod´eti

cas, que se definen sobre el elipsoide WGS84. En particular, ´estas son las coordenadas que emplea el


sistema de navegaci´on por sat´elite GPS.


Las coordenadas geod´eticas de un punto se definen de la siguiente forma:


Longitud λ: ´angulo formado entre el meridiano determinado por la perpendicular al elipsoide que


pasa por el punto y el meridiano de Greenwich, medido hacia el este.


Latitud φ: ´angulo formado entre el plano del Ecuador y la perpendicular al elipsoide que pasa por


el punto, medido hacia el norte.


Altitud h: distancia del punto al elipsoide WGS84, medida sobre la perpendicular al elipsoide que


pasa por el punto.


267


268 APENDICE A. SISTEMAS DE REFERENCIA [´]


La relaci´on entre las coordenadas geod´eticas de un punto y sus coordenadas cartesianas expresadas


en ejes Tierra es la siguiente:



x =


y =


z =



�

�

�



h + r e
�1 − f (2 − f ) sin [2] φ



r e (1 − f ) [2]
h +
�1 − f (2 − f ) sin [2] φ



h + r e
�1 − f (2 − f ) sin [2] φ



�

�

�



cos φ cos λ, (A.1)


cos φ sin λ, (A.2)


sin φ. (A.3)



En estas ecuaciones aparecen los par´ametros del elipsoide WGS84 r e y f, que son respectivamente su


radio ecuatorial y aplanamiento, siendo sus valores


r e = 6378, 137 km, (A.4)


1

=
f (A.5)
298, 257224 [.]

##### Sistema topoc´entrico F T


Se considerar´a inercial (hip´otesis de Tierra Plana). Se usar´a para expresar la posici´on de la aeronave


respecto a un punto fijo en tierra.


Origen (O T ): cualquier punto de la superficie terrestre.


x T : en el plano horizontal local, hacia el norte.


y T : en el plano horizontal local, hacia el este.


z T : formando un triedro a derechas.

##### Sistema de ejes cuerpo F B


Se usar´a para expresar las fuerzas y momentos que act´uan
sobre el avi´on.

Origen (O B ): en el centro de gravedad del avi´on.
x B : en el plano de simetr´ıa, seg´un una l´ınea de referencia hacia el morro.

z B : en el plano de simetr´ıa, perpendicular a x B, hacia
abajo.
y B : formando un triedro a derechas (hacia el ala derecha).


A.1. MATRICES DE TRANSFORMACI ON [´] 269

##### Sistema de ejes horizonte local F H


Se usar´a como referencia para expresar la actitud de la aeronave. Resulta de trasladar el sistema de


ejes topoc´entrico al centro de gravedad del avi´on.


Origen (O H ): en el centro de gravedad del avi´on.


x H en el plano horizontal local, hacia el norte.


y H en el plano horizontal local, hacia el este.


z H completando el triedro a derechas.

##### Sistema de ejes viento F W


Se trata del sistema de referencia sobre el que expresan de forma natural las fuerzas y momentos


aerodin´amicos.


Origen (O W ): en el centro de gravedad del avi´on.


x W : misma direcci´on y sentido que el vector velocidad aerodin´amica del avi´on.


z W : en el plano de simetr´ıa, perpendicular a x W, hacia abajo.


y W : formando un triedro a derechas.

##### Sistema de ejes estabilidad F S


Resulta ´util para linealizar las ecuaciones del movimiento del avi´on.


Origen (O S ): en el centro de gravedad del avi´on.


x S : coincide con la proyecci´on del vector velocidad de referencia sobre el plano de simetr´ıa del avi´on.


y S : perpendicular al plano de simetr´ıa, seg´un el ala derecha.


z S : formando un triedro a derechas.

### A.1. Matrices de transformaci´on


A continuaci´on se van a exponer las distinas matrices de transformaci´on entre los sistemas de refe

rencia que se acaban de describir.


Hay que tener en cuenta que las matrices que se van a mostrar son ortonormales, por lo que la matriz


de transformaci´on inversa ser´a la transpuesta.


270 APENDICE A. SISTEMAS DE REFERENCIA [´]

##### Sistema de ejes tierra a sistema topoc´entrico


La transformaci´on se realiza mediante los ´angulos de latitud (φ) y longitud (λ):









R [TE] =



 − sin− sin φ cos λ λ − sincos φ λ sin λ cos0 φ

 − cos φ cos λ − cos φ sin λ − sin φ



(A.6)

##### Sistema horizonte local a sistema de ejes cuerpo


La transformaci´on de F H a F B viene definido por la siguiente secuencia de rotaciones:


ψ θ φ
F H −−→ −−→ F X 2 −−→ F B (A.7)
z H [F] [X] [1] y X1 x X2


donde θ es el ´angulo de cabeceo, φ es el ´angulo de balance y ψ es el ´angulo de gui˜nada.


Definiendo esta secuencia mediante operaciones matriciales:


[x] [B] = R [BH] [x] [H] ; R [BH] = R [BX] [2] R [X] [2] [X] [1] R [X] [1] [H]





 (A.8)




R [BH] =











cos θ cos ψ cos θ sin ψ − sin θ


sin θ sin φ cos ψ − sin ψ cos φ sin ψ sin θ sin φ + cos ψ cos φ sin φ cos θ


sin θ cos φ cos ψ + sin ψ sin φ sin θ cos φ sin ψ − cos ψ sin φ cos φ cos θ


##### Sistema de ejes viento a sistema de ejes cuerpo

La transformaci´on se define mediante el ´angulo de ataque (α) y el ´angulo de resbalamiento (β).





 (A.9)




R [BW] =











cos α cos β − cos α sin β − sin α


sin β cos β 0


sin α cos β − sin α sin β cos α


# Ap´endice B Sistema b´asico de control lateral-direccional

En este ap´endice se va a mostrar el controlador lateral-direccional usado para cerrar el problema de


control de actitud del avi´on. Como se ha mencionado en el cap´ıtulo 3, la contribuci´on de esta tesis se


centra en la din´amica longitudinal, ya que su fuerte dependencia del punto de operaci´on hace que se


obtengan visibles ventajas al usar un controlador adaptativo no lineal.


Sin embargo, para cerrar el problema de control de actitud, es necesario proporcionar un controlador


lateral-direccional. En este sentido, aunque esto no suponga una contribuci´on original, se va obtener


en este ap´endice un controlador LQR con un t´ermino integral que permita seguir consignas en ´angulo


de balance, a la vez que mantenga el ´angulo de resbalamiento del avi´on nulo.

### B.1. Modelo linealizado de la din´amica lateral- direccional


Teniendo en cuenta que se est´a proponiendo una t´ecnica de control lineal, es necesario obtener


un modelo linealizado de la din´amica lateral-direccional. Como puede verse en referencias cl´asicas


de Mec´anica del Vuelo (por ejemplo [B Et 96]), las ecuaciones correspondientes a la din´amica lateral

direccional (2.21), (2.23), (2.25) y (2.29) pueden linealizarse en torno a una condici´on de vuelo rectil´ıneo


uniforme (en este caso se ha seleccionado como velocidad de referencia u s = 19 m/s) de la siguiente


manera

2µ [dβ] dt [ˆ] = C Y β β + C Y pˆ ˆp + (C Y rˆ − 2µ) ˆr − C Z s φ + C Y δr δ r, (B.1)



ˆ
ˆ dp
I x [ˆ]



dt [ˆ] = C l β β + C l pˆ ˆp + C l rˆ ˆr + C l δa δ a + C l δr δ r, (B.2)



dpˆ drˆ

dt [ˆ] [−] [I][ˆ] [xz] dt [ˆ]

drˆ dpˆ

dt [ˆ] [−] [I][ˆ] [xz] dt [ˆ]



ˆ
ˆ dr
I z [ˆ]



ˆ
dt [ˆ] = C n β β + C n pˆ ˆp + C n rˆ r + C n δa δ a + C n δr δ r, (B.3)

dφ ˆ

= p, (B.4)
dt [ˆ]



dφ



271


272 APENDICE B. SISTEMA B [´] ASICO DE CONTROL LATERAL-DIRECCIONAL [´]


pb rb

donde µ = ρSb [2][m] [, ˆ][p][ =] 2u s [y ˆ][r][ =] 2u s [. Adem´as los par´ametros ˆ][I] [x] [, ˆ][I] [z] [ y ˆ][I] [xz] [ representan las correspondientes]

inercias I x, I z y I xz normalizadas por ρS � 2b � 3 . Finalmente, los coeficientes C (·) son las derivadas de

estabilidad del avi´on, las cuales resultan de linealizar el modelo aerodin´amico (2.43)–(2.48) en torno a


la condici´on de vuelo de referencia. Concretamente, para este caso se obtienen las siguientes derivadas


de estabilidad:


                     - C Y C l C n

− −
β 0,5829 0,1035 0,2021

ˆ

− − −
p 0,1136 0,4638 0,0326

ˆ
r 0,4431 0,0716 −0,2194
δ a − 0,1731 −0,0073
δ r −0,3134 −0,0361 0,1576


Cuadro B.1: Derivadas de estabilidad laterales-direccionales del C´efiro UAV.


Con esta linealizaci´on, se pueden escribir las ecuaciones del movimiento laterales-direccionales de la


forma


˙
⃗x = A⃗x + B⃗u, (B.5)


donde los vectores de estados y de control vienen dados por


⃗x = [β ˆp ˆr φ] [T], ⃗u = [δ a δ r ] [T] . (B.6)

### B.2. Controlador LQR con t´ermino integral


Para obtener un controlador LQR est´andar, a partir del sistema lineal expresado en espacio de


estados (B.5), se calcula una ley de realimentaci´on lineal ⃗u = K⃗x, de forma que se minimiza una


funci´on de coste cuadr´atica



∞

J =
� 0



�⃗x [T] (τ )Q⃗x(τ ) + ⃗u [T] (τ )R⃗u(τ )� dτ. (B.7)



Seleccionando los valores adecuados de las matrices de ponderaci´on Q y R, se pueden obtener las


propiedades deseadas del sistema en bucle cerrado, estableciendo el compromiso adecuado entre segui

miento de la referencia y potencia de control usada.


Adem´as, es importante resaltar que la ley de control resultante se escribe como ⃗u = K⃗x, donde K


es una matriz constante que se puede calcular con facilidad, ya que se demuestra lo siguiente (ver


[Ande 90])


K = −R [−][1] B [T] P, (B.8)


B.2. CONTROLADOR LQR CON TERMINO INTEGRAL [´] 273


donde P es la matriz soluci´on de la ecuaci´on de Riccati:


A [T] P + PA − PBR [−][1] B [T] P + Q = 0, (B.9)


que s´olo se tiene que resolver una ´unica vez, fuera de l´ınea.


El problema de esta formulaci´on cl´asica del control LQR es que al carecer de efecto integral, no


permite eliminar completamente el error en r´egimen permanente durante el seguimiento de la consigna.


Al trabajar con un modelo linealizado, los propios errores de modelado pueden hacer que se incurran


en estos errores durante la operaci´on del controlador.


Para eliminar este problema, se va a hacer uso de una formulaci´on alternativa del control LQR, la


cual permite incluir t´erminos integrales en la ley de control que ayuden a compensar estos errores. As´ı,


siguiendo [McLe 90], en primer lugar se parte del sistema linealizado en el espacio de estados


˙
⃗x = A⃗x + B⃗u, (B.10)


⃗y = C⃗x + D⃗u.


En este caso, se tiene ⃗x = [β ˆp ˆr φ] [T], ⃗y = [β φ] [T] y ⃗u = [δ a δ r ] [T] . En base a esto, las matrices A, B,


C y D se deducen f´acilmente de las ecuaciones linealizadas (B.1)–(B.4). Se define adem´as la siguiente


variable



�



�



⃗ξ =



⃗y
� ⃗η



=



C


L

�



⃗x = T⃗x, (B.11)



donde ⃗y es el vector con las variables de salida que se quieren controlar, y ⃗η es un vector de variables

de estado internas, seleccionadas adecuadamente para que ξ [⃗] tenga las mismas dimensiones que ⃗x y T

sea invertible. Como se ha comentado antes, en este caso se elige ⃗η = [ˆp ˆr] [T] .


La din´amica de ξ [⃗] se puede escribir de la forma


˙
1
⃗ξ = T (A⃗x + B⃗u) = TAT − ⃗ξ + TB⃗u = F ⃗ξ + H⃗u, (B.12)


o lo que es lo mismo


˙
⃗y = F 11 ⃗y + F 12 ⃗η + H 1 ⃗u, (B.13)


˙
⃗η = F 21 ⃗y + F 22 ⃗η + H 2 ⃗u. (B.14)


Introduciendo el error de seguimiento ⃗e = ⃗y ref − ⃗y (donde la consigna ⃗y ref se considera constante),

se puede definir el nuevo juego de variables


⃗σ 1 = ⃗e, ⃗σ 2 = ⃗e, [˙] ⃗σ 3 = ⃗η, [˙] (B.15)


las cuales tienen que cumplir la siguiente din´amica


˙
⃗σ 1 = σ 2, (B.16)


˙
⃗σ 2 = −F 11 ⃗y [˙] − F 12 ⃗η [˙] − H 1 ⃗u, [˙]


˙
⃗σ 3 = F 21 ⃗y [˙] + F 22 ⃗η [˙] + H 2 ⃗u. [˙]


274 APENDICE B. SISTEMA B [´] ASICO DE CONTROL LATERAL-DIRECCIONAL [´]


Reescribiendo el vector de estados φ [⃗] = [σ 1 σ 2 σ 3 ] [T], y el vector de control ⃗v = ⃗u [˙], se puede expresar


el sistema (B.16) de la siguiente forma compacta


˙
⃗φ = Φ⃗φ + Γ⃗v, (B.17)


donde se ha definido











, Γ =






 . (B.18)



Φ =









0 I 0


0 F 11 −F 12

0 −F 21 F 22



0


−H 1

H 2



Ahora se puede calcular una ley de control ´optima para el sistema (B.17), usando la misma formu

laci´on vista para el control LQR est´andar, lo cual da lugar a la siguiente ley de control













⃗σ 1

⃗σ 2

⃗σ 3





 siendo K = −R [−][1] B [T] P, (B.19)



⃗v = Kφ [⃗] = [K 1 K 2 K 3 ]



donde P se obtiene resolviendo la ecuaci´on de Riccati


Φ [T] P + P Φ − P ΓR [−][1] Γ [T] P + Q = 0. (B.20)


Por ´ultimo, la ley de control (B.19) se puede reescribir en variables f´ısicas de la siguiente forma



⃗u = K 1



(⃗y ref − ⃗y) dt + K 2 (⃗y ref − ⃗y) + K 3 ⃗η. (B.21)
�



Como se puede comprobar, en esta ley de control aparece expl´ıcitamente el error de las variables


de salida respecto a sus referencias, adem´as de otras variables de estado (que son medibles). Adem´as,


la formulaci´on utilizada la lugar a la aparici´on de un t´ermino integral en la ley de control, el cual se


encargar´a de eliminar los errores en r´egimen permanente que puedan aparecer.


Aplicando este procedimiento, se han obtenido las siguientes matrices del control lateral

direccional.



, K 2 =

�



−0,7104 2,2181
� −43,0448 −17,7209



�



�



K 1 =



−0,0026 0,1365
� −0,3053 −1,1672



, K 3 =



−2,3301 −1,5493
� 13,1087 −37,4582



.



(B.22)


Teniendo en cuenta que esta ley de control no es un tema central de esta tesis, no se va a alargar m´as


este ap´endice incluyendo resultados de simulaci´on usando este controlador cl´asico. Las prestaciones


del mismo pueden apreciarse en el cap´ıtulo 3, donde se realizan simulaciones con el sistema de control


de la din´amica longitudinal funcionando de forma acoplada.


# Ap´endice C Aproximaci´on lineal a la ecuaci´on de predicci´on del estado.

En este ap´endice se va a detallar el c´alculo de la aproximaci´on lineal al vector f de la secci´on


4.3.2.


Como se detalla en esta secci´on, la ecuaci´on de predicci´on del estado viene dada por


x k+1 = f k (V k, γ k, κ k, κ k−1, . . ., κ 0, χ 0 ) + x k, (C.1)


donde se ha definido el vector f k de la forma



k i=0 κ i + χ 0 sin [κ] [k]

2 [+][ �] [i][=][k][−][1] � 2

k i=0 κ i + χ 0 sin [κ] [k]

2 [+][ �] [i][=][k][−][1] � 2



2 [V] [k] [ cos][ γ] [k] [T] [s]

κ k

2 [V] [k] [ cos][ γ] [k] [T] [s]



. (C.2)



2













f k =










[ γ] [k] [s] κ k

cos
κ k �

[ γ] [k] [T] [s] κ k

sin
κ k �



2 2


−V k sin γ k T s

κ k



Este modelo de predicci´on puede ser linealizado en torno a una secuencia de se˜nales de control de


referencia de la siguiente forma



+ x 0, (C.3)
�



x k+1 =



i=k
�


i=0



f i (¯u S, χ 0 ) + [∂][f] [i] (¯u S, χ 0 )∆u S
� ∂u S



donde la matriz [∂][f] [i] (¯u S, χ 0 ) viene dada por

∂u S


∂f i ∂f i ∂f i ∂f i
(¯u S, χ 0 ) = Θ 4×2 | Θ 4×2 |     - · · |
∂u S � ∂κ 0 ∂κ 1 ∂V i



∂f i

∂γ i



∂f i
∂κ i | Θ 4×(N p −1−i)



,
�



(C.4)


275


276 APENDICE C. APROXIMACI [´] ON DE LA ECUACI [´] ON DEL PREDICCI [´] ON [´]


siendo sus vectores columna



k ¯

i=0 κ i + χ 0 sin [κ][¯] [k]
2 [+][ �] [i][=][k][−][1] � 2


k ¯

i=0 κ i + χ 0 sin [κ][¯] [k]
2 [+][ �] [i][=][k][−][1] � 2



2 [cos ¯] κ¯ [γ] k [k] [T] [s]

2 [cos ¯][γ] [k] [T] [s]




[γ] [k] [T] [s] κ¯ k

¯ cos
κ [γ] k [k] [T] [s] �κ¯2 k

¯ sin
κ k � 2



2













∂f k

=
∂V k


∂f k

=
∂γ k


∂f k

=
∂κ k


∂f k

=
∂κ i















2 2


0



2

− sin γ k T s

0



, (C.5)



k ¯

i=0 κ i + χ 0 sin [κ][¯] [k]
2 [+][ �] [i][=][k][−][1] � 2


k ¯

i=0 κ i + χ 0 sin [κ][¯] [k]
2 [+][ �] [i][=][k][−][1] � 2









−2 V¯¯ k sin ¯κ¯ k γ k T s

−2 V k sin ¯γ k T s



γ k T s κ¯ k

¯ cos
κ k γ k T s �κ¯ k

¯ sin
κ k �



2









2 2


−V k cos ¯γ k T s

0



, (C.6)















V¯ k cos ¯γ k T s


V¯ k cos ¯γ k T s



¯
κ k cos (¯κ k + ¯χ k ) − sin (¯κ k + ¯χ k ) + sin ¯χ k
�¯ κ¯ [2] k

κ k sin (¯κ k + ¯χ k ) + cos (¯κ k + ¯χ k ) − cos ¯χ k
� κ¯ [2] k



κ¯ [2]
k



κ¯ [2]
k



�

�



, (C.7)



0


1



k

2 [+ ¯][χ] [k] � sin [κ][¯] 2 [k]



−2 V¯ k cos ¯γ k T s



γ k T s κ¯ k

¯ sin
κ k �



2









V¯ k cos ¯γ k T s
2



k

2 [+ ¯][χ] [k] � sin [κ][¯] 2 [k]



γ k T s κ¯ k

cos
κ k �



, i < k, (C.8)



0



donde ¯χ k = [�] i [i] =0 [=][k][−][1] κ¯ i + χ 0 .


Como se puede ver, al calcular los vectores (C.5)–(C.8) en segmentos de vuelo rectil´ıneo (con par´a

metro de curvatura ¯κ k = 0) se presentan problemas num´ericos debido a las divisiones por cero que


aparecen. Sin embargo, como se va a mostrar a continuaci´on, el l´ımite de todas las componentes de


los vectores (C.5)–(C.8) es finito (son funciones continuas y derivables de ¯κ k ).


As´ı, para solventar los problemas de implementaci´on que aparecen en estas situaciones, se va a


proporcionar una aproximaci´on lineal de (C.5)–(C.8) en torno a ¯κ k = 0, la cual ser´a usada el lugar de


las expresiones originales para valores muy cercanos a cero del par´ametro de curvatura.


De forma general, para valores peque˜nos del par´ametro de curvatura (concretamente |κ¯| ≤ 10 [−][4] ), se


van a considerar las siguientes aproximaciones



∂f k

f k ≈ ¯ l´ım + ¯ l´ım ¯
� κ k →0 [f] [k] � � κ→0 ∂κ



κ,¯ (C.9)
�



κ.¯ (C.10)
�



∂f k ∂f k
∂(·) ≈ � κ¯ l´ım k →0 ∂(·)



∂ [2] f k
� + � κ¯ l´ım k →0 ∂κ∂¯ (·)


277



Entrando en el c´alculo de los t´erminos de (C.9)–(C.10), se tienen las siguientes expresiones



¯ l´ım =
κ k →0 [f] [k]


∂f k
κ¯ l´ım k →0 ∂κ k =


∂f k
κ¯ l´ım k →0 ∂V k =


∂f k
κ¯ l´ım k →0 ∂γ k =


∂f k
κ¯ l´ım k →0 ∂κ i =















V¯ k cos ¯γ k T s cos ¯χ k
V¯ k cos ¯γ k T s sin ¯χ k
−V [¯] k sin ¯γ k T s

0









−V [¯] k cos ¯γ k T s sin ¯χ k






, (C.11)





, (C.12)




s 2

V¯ k cos ¯γ k T s cos ¯χ k



s 2


0






, (C.13)










1


cos γ k T s cos ¯χ k

cos γ k T s sin ¯χ k

− sin ¯γ k T s

0












, (C.14)







. (C.15)




−V [¯] k sin ¯γ k T s cos ¯χ k
−V [¯] k sin ¯γ k T s sin ¯χ k
−V [¯] k cos ¯γ k T s

0


−V [¯] k cos γ k T s sin ¯χ k
V¯ k cos γ k T s cos ¯χ k

0


0



Adem´as, los l´ımites de las derivadas segundas de (C.10) vienen dados por:



− cos ¯γ k T s sin ¯χ k






, (C.16)




∂f k
κ¯ l´ım k →0 ∂κ¯ k ∂V k =


∂f k
κ¯ l´ım k →0 ∂κ¯ k ∂γ k =


∂f k
κ¯ l´ım k →0 ∂κ¯ k ∂κ i =


∂f k
κ¯ l´ım k →0 ∂κ¯ k ∂κ k =















s 2

cos ¯γ k T s cos ¯χ k



s 2


0



0









V¯ k sin ¯γ k T s sin ¯χ k



s 2

−V [¯] k sin ¯γ k T s cos ¯χ k



s 2


0



0









V¯ k cos ¯γ k T s cos ¯χ k



s 2

−V [¯] k cos ¯γ k T s sin ¯χ k



s 2


0






, (C.17)





, (C.18)





. (C.19)




0


−V [¯] k cos ¯γ k T s cos ¯3χ k

−V [¯] k cos ¯γ k T s sin ¯3χ k


0


0


278 APENDICE C. APROXIMACI [´] ON DE LA ECUACI [´] ON DEL PREDICCI [´] ON [´]



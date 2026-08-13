# Interceptación Dinámica de un UAV de Ala Fija mediante Multirrotor

## Descripción
Este repositorio contiene el Trabajo de Fin de Grado (TFG) titulado "Interceptación Dinámica de un UAV de Ala Fija mediante Multirrotor". 
Incluye la memoria redactada en LaTeX, así como los scripts y modelos de simulación desarrollados en MATLAB/Simulink.

## Estructura del Repositorio

- `raw/`: Documentos de referencia originales (TFG, TFM, Tesis de Gavilán) y sus conversiones a Markdown.
- `latex/`: Archivos `.tex` y recursos asociados (imágenes, bibliografía) que componen la memoria del proyecto.
- `matlab/`: Scripts `.m`, funciones y modelos de Simulink utilizados para la simulación y análisis del sistema.

## Requisitos de Software

- **MATLAB R2026a** (o versión compatible, con los toolboxes necesarios para simulaciones espaciales/UAV y Simulink).
- **MacTeX** (macOS) o **MiKTeX** (Windows/Linux) para la compilación de la memoria LaTeX.
- **VS Code** con extensiones para LaTeX/MATLAB, o el entorno integrado **AntiGravity**.

## Instrucciones de Uso
1. Para modificar la memoria, editar los archivos en `/latex` asegurando utilizar `\input{...}` para la modularidad.
2. Para simulaciones, abrir los proyectos y scripts en la carpeta `/matlab`.


# 🎯 Plan de Trabajo y Hoja de Ruta del TFG

Este documento detalla la planificación y las fases de desarrollo para el Trabajo de Fin de Grado centrado en la **Interceptación Dinámica y Neutralización Kinética de UAVs mediante Guiado por Radar**.

La metodología es incremental: primero se valida toda la física y control en **código puro MATLAB (.m)**, posteriormente se traslada a **Simulink (.slx)**, y finalmente se documentan los casos de estudio para la memoria y defensa.

---

## FASES

## 💻 FASE 1: Desarrollo y Validación en Código MATLAB (.m)
> **Objetivo:** Disponer de todos los subsistemas validados por código para depurar errores de forma rápida y transparente antes de abrir Simulink.

* [ ] **1.1. Módulo del Multirrotor Interceptor (`quad_module.m`):**
  * Incluir la planta 6-DOF con la masa de la carga explosiva.
  * Implementar el bucle cerrado de control (actitud y posición).
  * Integrar la **Ley de Guiado por Navegación Proporcional (PN)** dentro del módulo del multirrotor para calcular las aceleraciones de colisión.
* [ ] **1.2. Módulo del Ala Fija Target (`cefiro_module.m`):**
  * Configurar la planta no lineal del dron Céfiro y su lógica de seguimiento de waypoints a velocidad constante (~20 m/s).
* [ ] **1.3. Módulo del Radar de Tierra (`radar_module.m`):**
  * Simular la captación de posición con tasa de refresco a 10 Hz y ruido gaussiano.
  * Implementar la lógica de envolvente: estado de búsqueda hasta que el target entra en la zona de cobertura y se activa la transmisión de coordenadas.
* [ ] **1.4. Módulo de Entorno / Viento (`wind_environment.m`):**
  * Crear la función de perturbación atmosférica externa (viento constante + ráfagas) que afecta dinámicamente tanto al ala fija como al multirrotor.
* [ ] **1.5. Bucle Principal de Simulación (`main_sim.m`):**
  * Script ejecutable que unifica la simulación en el tiempo, intercambia las salidas/entradas entre los módulos (Entorno -> Drones -> Radar -> Guiado Multirrotor) y calcula la distancia final de impacto.

---

## 🧩 FASE 2: Migración a Simulink (.slx)
> **Objetivo:** Trasladar la estructura de código ya validada en la Fase 1 a esquemas visuales de Simulink.

* [ ] **2.1. Bloque del Interceptor:** Trasladar la planta, el control en cascada y el bloque de guiado PN a un subsistema modular en Simulink.
* [ ] **2.2. Bloque del Ala Fija:** Crear el subsistema visual del Céfiro con sus ecuaciones 6-DOF y su generador de trayectorias.
* [ ] **2.3. Bloque del Radar:** Crear el subsistema con el muestreo a 10 Hz, adición de ruido y la máquina de estados para la activación por envolvente.
* [ ] **2.4. Bloque de Entorno:** Conectar el modelo de viento externo a los puertos de perturbación de ambas aeronaves.
* [ ] **2.5. Ensamblaje Global (`simulacion_global.slx`):** Interconectar los subsistemas y añadir el bloque de detención de simulación por proximidad (detonación de la espoleta).

---

## 📊 FASE 3: Casos de Estudio y Memoria Técnico-Académica

* [ ] **3.1. Caso de Estudio A (Trayectoria Nominada con Maniobra):** Evaluar la interceptación cuando el ala fija realiza cambios de rumbo dinámicos entre waypoints.
* [ ] **3.2. Caso de Estudio B (Efecto del Entorno Atmosférico):** Analizar el impacto de ráfagas de viento sobre la precisión de colisión actuando simultáneamente en ambos UAVs.
* [ ] **3.3. Caso de Estudio C (Sensibilidad de Guiado y Sensor):** Comparar el desempeño de la Navegación Proporcional (PN) frente a ruido elevado en la medida del radar o realizar una comparativa frente a una ley de Persecución Pura.
* [ ] **3.4. Redacción en LaTeX:** Documentar en los capítulos correspondientes la deducción matemática de las plantas, la arquitectura G-C-N-P y la discusión de resultados con las gráficas extraídas de la simulación.

---

## 🎓 FASE 4: Tutoría, Justificación de Horas y Defensa

* [ ] **4.1. Propuesta al Tutor:** Presentar el trabajo avanzado indicando la carga de trabajo completada durante el periodo estival (cubriendo las 450 horas normativas del TFG) para ajustar únicamente los matices que requiera el profesor.
* [ ] **4.2. Preparación Dominios Teóricos:** Revisar exhaustivamente los fundamentos teóricos (matrices de inercia, deducción de la PN, bucles de control y ecuaciones de Newton-Euler) para responder con solidez ante el tribunal.
* [ ] **4.3. Diapositivas de Presentación:** Diseñar una presentación concisa (15-20 minutos) enfocada en los esquemas de Simulink, diagramas de bloques y animación de las trayectorias de impacto.
# CONTEXTO DEL PROYECTO: TFG Interceptación Autónoma de UAVs

## 1. Información General
* **Título sugerido:** Sistema de Interceptación Dinámica y Neutralización Kinética de UAVs de Ala Fija mediante Multirrotor Guiado por Radar
* **Autor:** Pedro (Estudiante)
* **Co-desarrollador / Tutor informal:** Martín
* **Entorno de desarrollo:** AntiGravity / VS Code + MacTeX (Mac M2) / MiKTeX (Windows) + GitHub + MATLAB R2026a
* **Estrategia de extensión:** Memoria acotada y directa (evitar inflación a >100 páginas), enfocada en la viabilidad técnica del choque.

---

## 2. Modelos Físicos y Aeronaves

### A. Dron Objetivo (Target)
* **Nombre:** *Céfiro* (Ala Fija - Procedente del TFM).
* **Modelo dinámico:** 6-DOF masa fija (posibilidad de incluir variación ligera de combustible si aporta valor).
* **Velocidad de crucero ($V_{\text{crucero}}$):** $\approx 20\text{ m/s}$.
* **Navegación:** Trayectoria previa por waypoints.
* **Estado del código:** Modelo implementado principalmente en Simulink (`/raw`).

### B. Dron Interceptor (Chaser)
* **Nombre:** Cuadricóptero (Procedente del TFG original, mejorado).
* **Modelo dinámico:** 6-DOF no lineal + masa adicional de carga explosiva $m_{\text{carga}}$.
* **Arquitectura de control:** Pasamos de lazo abierto (basado en tiempo) a bucle cerrado en cascada (G-C-N-P).
* **Potencia y maniobra:** Operación sostenida al $85-90\%$ del empuje máximo para velocidad de aproximación.
* **Estado del código:** Scripts modulares `.m` estructurados en `/matlab` (basados en el código original pero refactorizados).

### C. Sistema de Detección y Guiado (Radar + Interceptación)
* **Radar de Tierra:** Modelo simplificado con frecuencia de refresco ($f = 10\text{ Hz}$) y ruido gaussiano blanco en las medidas $(X,Y,Z)$. Sin límites estritos de alcance para simplificar.
* **Filtro de Estimación:** Estimador de estado del objetivo (EKF o Alfa-Beta).
* **Ley de Guiado:** Navegación Proporcional (PN / APN) para calcular el punto de colisión (*rendezvous*).

### D. Entorno y Perturbaciones
* **Modelo de Viento:** Común para ambas aeronaves. Incluye componente continua y ráfagas estocásticas como perturbación aerodinámica.

---

## 3. Estructura del Trabajo y Repositorio

```text
tfg_pedro/
├── CONTEXT.md                  # Este archivo de contexto
├── README.md                   # Descripción general
├── .gitignore                  # Exclusiones de LaTeX y MATLAB
├── raw/                        # TFG, TFM (MD/PDF) y Tesis Gavilán
├── latex/                      # Código fuente de la memoria (.tex)
│   ├── versionAntigravity/     # Nueva generación de memoria por IA
│   │   └── capitulos/          # 02_modelado.tex, 03_guiado_control.tex
│   ├── main.tex
│   ├── capitulos/
│   └── figuras/
└── matlab/                     # Scripts .m, funciones y modelos .slx
    ├── 1_TFG_ChoqueMultirrotorConRPAS/ # Funciones base heredadas
    └── 2_SimulacionScript/     # Modelos y simulación basada en scripts
        ├── AlaFija/
        │   ├── cefiro_plant.m
        │   └── params_alafija.m
        ├── GuiadoRadar/
        │   ├── guidance_block.m
        │   ├── guidance_pn.m
        │   ├── params_radar.m
        │   └── radar_sim.m
        ├── Multirrotor/
        │   ├── control_ff.m
        │   ├── controller_attitude.m
        │   ├── controller_xyz.m
        │   ├── params_multirrotor.m
        │   └── quad_plant.m
        ├── params_init.m       # Inicializador general
        └── run_sim.m           # Script principal de prueba y ejecución
```

---

## 4. Estado de Desarrollo (Avances)

| Tarea | Estado | Descripción |
|---|---|---|
| Extracción Matemática | ✅ Completado | Modelos y matrices extraídos de `raw/` (TFM, TFG, Tesis). |
| Refactorización MATLAB | ✅ Completado | Scripts modulares (`params_*.m`, plantas y guiado) creados en `/matlab`. |
| Memoria LaTeX | ✅ Completado | Estructura UNE 157001 completa: Portadas, Resumen, Memoria (Objeto→Resultados), Anexos, Planos, Pliego, Presupuesto. 76 páginas compiladas. |

---

## 5. Arquitectura del Proyecto LaTeX (versionAntigravity)

Para mantener una estructura profesional, el proyecto se divide en:
* `config/`: Configuración, paquetes (`preambulo.tex`).
* `frontmatter/`: Portadas, dedicatorias, agradecimientos, resúmenes.
* `memoria/`: Documentos formales y directos (Objeto, Alcance, Antecedentes, Normas+Bibliografía, Definiciones, Requisitos, Análisis de Soluciones, Resultados, Planificación).
* `anexos/`: Desarrollo técnico profundo (Modelado, Controladores, Código). Aquí se aloja la teoría de TFG/TFM.
* `planos/`: Plano del Céfiro (pendiente de insertar PDF).
* `pliego/` y `presupuesto/`: Documentos obligatorios del proyecto de ingeniería.
# 🏁 BMW M3: 40 Años de Evolución (1986 – 2026)

Proyecto de análisis de datos y visualización desarrollado en Python (`pandas`, `matplotlib` y `seaborn`) para conmemorar el **40 aniversario del BMW M3**. El estudio recorre cuatro décadas de evolución técnica, mecánica y comercial —desde el lanzamiento del E30 de homologación del Grupo A en 1986 hasta el actual G80 xDrive LCI—, incorporando además un análisis de su revalorización en el mercado de vehículos clásicos y una simulación de techo de cotización.

---

## 📊 Resumen Ejecutivo (1986 – 2026)

| Hito / Métrica | M3 E30 (1986) | M3 G80 xDrive (2024) | Variación Total (40 años) |
| :--- | :---: | :---: | :---: |
| **Potencia máxima** | 200 CV | 530 CV | **+165,0 %** (+330 CV) |
| **Precio base (PVP)** | 41.529 € | 133.300 € | **+221,0 %** (+91.771 €) |
| **Coste por caballo** | 207,65 €/CV | 251,51 €/CV | **+21,1 %** (+43,86 €/CV) |
| **Motor / Cilindrada** | 2.3 L4 Atmosférico | 3.0 L6 Biturbo | +0,7 L / +2 cilindros |

---

## 📈 Visualizaciones Incluidas en el Cuaderno

1. **Cronología Histórica (1986 – 2026):** Línea temporal a escala real con los hitos principales de todas las generaciones y carrocerías.
2. **Evolución del Precio Base (PVP):** Crecimiento nominal de las tarifas de lanzamiento en España a lo largo de cuatro décadas, destacando el punto de inflexión de la serie G80.
3. **Potencia y Arquitectura de Motor:** Transición mecánica desde el 4 cilindros atmosférico original (E30), pasando por la era de los 6 cilindros en línea atmosféricos (E36/E46) y el paréntesis del V8 (E90/E92/E93), hasta los actuales bloques L6 biturbo (F80/G80).
4. **Relación Precio / Potencia (€/CV):** Curva de eficiencia en forma de "U" que muestra cómo BMW ofreció más caballos por euro que el E30 original durante casi treinta años (1992–2014).
5. **El Efecto Clásico — Revalorización del M3 E30 (2021 – 2026):** Análisis de la subida del **+88,9 %** en los últimos cinco años para unidades estándar (de **36.504 €** a **68.962 €**), superando ampliamente su PVP original de concesionario en 1986 (41.529 €).
6. **Simulación de Techo de Cotización (Modelo Logístico):** Proyección exploratoria mediante curva sigmoide (*curva en S*) que estima una zona de estabilización para modelos base en el entorno de los **90.000 €** hacia 2029–2030.

---

## 🎨 Paleta de Colores Corporativa (BMW Motorsport)

Todas las gráficas siguen una guía de estilo unificada basada en los colores oficiales de **BMW M**:

| Muestra | Nombre del Color | Código Hex | Uso en las Visualizaciones |
| :---: | :--- | :---: | :--- |
| 🟦 | **Azul BMW Principal** | `#0066B1` | Series principales, líneas de tendencia base y marcadores estándar. |
| 🟦 | **Azul Marino BMW M** | `#031E49` | Umbrales de referencia histórica (E30) y categorías de motor. |
| 🩵 | **Azul Claro BMW M** | `#4599FE` | Áreas de sombreado bajo curva (*fill_between*) y elementos secundarios. |
| 🟥 | **Rojo BMW M** | `#EE0405` | Hitos destacados (40 Aniversario), valores máximos actuales y alertas de umbral. |
| ⬛ | **Negro Carbón BMW** | `#1C1C1C` | Tipografía, títulos, ejes, etiquetas de datos y contornos de marcadores. |
| ⬜ | **Gris Plata BMW** | `#D6D6D6` | Marcos de leyendas y bordes de tarjetas en la línea cronológica. |

---

## 📚 Fuentes de Datos y Metodología

* **Precios Históricos de Lanzamiento (España):**
  * *Modelos comercializados en pesetas (1986 – 1996: E30, E36 y E36 Evo):* Tarifas originales convertidas a euros aplicando el tipo de cambio fijo oficial (**1 € = 166,386 pesetas**), sin ajustar por inflación (IPC) para mantener su valor nominal histórico. Documentado a partir de hemeroteca especializada (*Autopista* / *Automóvil*) y [8000vueltas](https://8000vueltas.com).
  * *Modelos comercializados en euros (2000 – 2024: E46, E90/E92/E93, F80 y G80):* Tarifas oficiales de lanzamiento en España extraídas del archivo histórico de [km77.com](https://km77.com) y [BMW España](https://bmw.es).
* **Cotizaciones de Mercado Clásico (M3 E30, 2021 – 2026):**
  * Datos de mercado extraídos de [AutoBild España / Classic Trends (2026)](https://autobild.es) y [AutoScout24 España (2026)](https://autoscout24.es).

---

## 📁 Estructura del Repositorio

```text
├── evo_m3.ipynb       # Cuaderno Jupyter principal con código, gráficas y análisis
├── m3_data.csv        # Dataset histórico limpio (1986–2024)
└── README.md          # Documentación del proyecto
```

---

## 🚀 Cómo Ejecutarlo en Local

1. **Clona el repositorio:**
   ```bash
   git clone https://github.com
   cd BMW_M3_40th_Anniversary
   ```
2. **Instala las dependencias necesarias:**
   ```bash
   pip install pandas numpy seaborn matplotlib jupyter
   ```
3. **Abre el cuaderno en Jupyter:**
   ```bash
   jupyter notebook evo_m3.ipynb
   ```

├── evo_m3.ipynb          # Cuaderno Jupyter principal con código, gráficas y análisis
├── SQL_queries.sql       # Script DDL/DML y consultas analíticas en PostgreSQL
├── m3_data.csv           # Dataset histórico (1986–2024)
└── README.md             # Documentación del proyecto


# 📈 Estrategia de Pricing, Ciclo de Vida y Revalorización de Producto: Caso BMW M3 (1986 – 2026)

Proyecto de **Product Analytics**, modelado predictivo y visualización desarrollado en **Python** (`pandas`, `numpy`, `matplotlib`, `seaborn`) y **PostgreSQL**. El estudio evalúa cuatro décadas de evolución comercial y técnica de una línea de producto insignia —desde el lanzamiento del E30 en 1986 hasta el actual G80 xDrive LCI—, analizando la **elasticidad precio-rendimiento**, el **posicionamiento de gama (*premiumización*)** y la **apreciación en el mercado secundario (*re-commerce*)** mediante simulaciones de techo de precio.

---

## 📊 Resumen Ejecutivo y KPIs de Producto (1986 – 2026)

| KPI / Métrica de Negocio | Modelo Base (E30, 1986) | Modelo Actual (G80, 2024) | Variación Acumulada (40 años) |
| :--- | :---: | :---: | :---: |
| **Precio de Venta al Público (PVP)** | 41.529 € | 133.300 € | **+221,0 %** (+91.771 €) |
| **Rendimiento Técnico (Potencia)** | 200 CV | 530 CV | **+165,0 %** (+330 CV) |
| **Coste Unitario por Prestación (€/CV)** | 207,65 €/CV | 251,51 €/CV | **+21,1 %** (+43,86 €/CV) |
| **Arquitectura de Producto** | 2.3 L4 Atmosférico | 3.0 L6 Biturbo | Evolución tecnológica (+0,7 L) |

---

## 💡 Principales Hallazgos de Negocio (*Key Insights*)

1. **Punto de Inflexión hacia la *Premiumización* (2014 – 2026):** Durante 22 años (1992–2014), la marca mantuvo el coste unitario por prestación (€/CV) por debajo del modelo original, entregando mayor valor técnico por euro invertido. La serie G80 rompe esta tendencia (+21,1 %), reflejando una estrategia deliberada de expansión de margen y reposicionamiento en el segmento de lujo.
2. **Inversión de la Curva de Depreciación (*Re-commerce*):** El seguimiento de precios en el mercado secundario (2021–2026) demuestra una revalorización del **+88,9 %** en unidades estándar de primera generación (de **36.504 €** a **68.962 €**), superando en un **+66 %** su precio original de salida al mercado (41.529 €).
3. **Estimación de Techo de Demanda (*Price Ceiling*):** El modelado mediante función logística (*curva en S*) proyecta que la disposición a pagar (*willingness to pay*) en el canal secundario alcanzará su zona de saturación y estabilidad alrededor de los **90.000 €** en el horizonte 2029–2030.

---

## 📈 Análisis y Visualizaciones Incluidas (`evo_m3.ipynb`)

1. **Roadmap de Producto (1986 – 2026):** Línea temporal a escala real con los hitos de lanzamiento, ciclos de renovación y actualizaciones de catálogo (*LCI*).
2. **Evolución de Tarifa Base (PVP):** Crecimiento nominal de precios en el mercado español a lo largo de cuatro décadas, identificando saltos de escalón tarifario.
3. **Evolución de Especificaciones Técnicas:** Transición de arquitectura de producto a través de 6 generaciones (L4, L6 atmosférico, V8 y L6 biturbo).
4. **Eficiencia Precio-Valor (€/CV):** Curva en forma de "U" que evalúa el equilibrio entre el incremento de prestaciones y el precio final al consumidor.
5. **Dinámica de Mercado Secundario (*Re-commerce*, 2021 – 2026):** Evolución de cotizaciones de reventa del modelo E30 frente a su tarifa histórica de concesionario.
6. **Simulación de Techo de Cotización (Modelo Logístico):** Proyección exploratoria mediante curva sigmoide para estimar el límite de apreciación del activo.

---

## 🗄️ Modelado Relacional y SQL (`SQL_queries.sql`)

El repositorio incluye un script completo en **PostgreSQL** (`DDL/DML`) para estructurar el catálogo histórico y resolver consultas analíticas orientadas a negocio:
* Cálculo de variaciones porcentuales intergeneracionales mediante *Window Functions* (`LAG`).
* Ranking de eficiencia comercial y ratios de coste por unidad de rendimiento.
* Segmentación de generaciones según arquitectura y posicionamiento de precio.

---

## 🎨 Sistema de Diseño Visual

Todas las visualizaciones aplican una guía de estilo corporativa consistente para facilitar la lectura ejecutiva:

| Muestra | Identificador | Código Hex | Aplicación en Gráficos |
| :---: | :--- | :---: | :--- |
| 🟦 | **Azul Principal** | `#0066B1` | Series principales, líneas de tendencia base y marcadores estándar. |
| 🟦 | **Azul Marino** | `#031E49` | Umbrales de referencia histórica (*benchmark* E30) y segmentación. |
| 🩵 | **Azul Claro** | `#4599FE` | Áreas de sombreado bajo curva (*fill_between*) e intervalos. |
| 🟥 | **Rojo Acento** | `#EE0405` | Hitos críticos, máximos históricos y alertas de umbral de precio. |
| ⬛ | **Negro Carbón** | `#1C1C1C` | Tipografía, títulos, ejes y etiquetas de datos. |
| ⬜ | **Gris Plata** | `#D6D6D6` | Marcos de leyendas y contenedores de anotaciones. |

---

## 📚 Fuentes de Datos y Metodología

* **Catálogo Histórico de Precios (España):**
  * *Periodo 1986 – 1996 (E30, E36 y E36 Evo):* Tarifas originales en pesetas convertidas a euros aplicando el tipo de cambio fijo oficial (**1 € = 166,386 pesetas**), sin ajustar por inflación (IPC) para mantener su valor nominal histórico. Documentado vía hemeroteca (*Autopista* / *Automóvil*) y [8000vueltas](https://8000vueltas.com).
  * *Periodo 2000 – 2024 (E46, E90/E92/E93, F80 y G80):* Tarifas oficiales de lanzamiento en España extraídas de [km77.com](https://km77.com) y [BMW España](https://bmw.es).
* **Datos de Mercado Secundario (2021 – 2026):**
  * Precios de oferta y cotización recopilados de [AutoBild España / Classic Trends (2026)](https://autobild.es) y [AutoScout24 España (2026)](https://autoscout24.es).

---

## 📁 Estructura del Repositorio

```text
├── evo_m3.ipynb          # Notebook principal: limpieza, análisis estadístico, modelado y gráficos
├── SQL_queries.sql       # Esquema DDL/DML y consultas analíticas en PostgreSQL
├── m3_data.csv           # Dataset estructurado (1986–2024)
└── README.md             # Documentación ejecutiva y técnica
```

---

## 🚀 Cómo Ejecutarlo en Local

1. **Clona el repositorio:**
   ```bash
   git clone https://github.com
   cd BMW_M3_40thAnniversary
   ```
2. **Instala las dependencias necesarias:**
   ```bash
   pip install pandas numpy seaborn matplotlib jupyter
   ```
3. **Abre el cuaderno en Jupyter:**
   ```bash
   jupyter notebook evo_m3.ipynb
   ```
## 📈 Análisis y Visualizaciones Incluidas (`evo_m3.ipynb`)

1. **Roadmap de Producto (1986 – 2026):** Línea temporal a escala real con los hitos de lanzamiento, ciclos de renovación y actualizaciones de catálogo (*LCI*).
   ![Roadmap de Producto](graphics/output1.png)

2. **Evolución de Tarifa Base (PVP):** Crecimiento nominal de precios en el mercado español a lo largo de cuatro décadas, identificando saltos de escalón tarifario.
   ![Evolución Precio Base PVP](graphics/output2.png)

3. **Evolución de Especificaciones Técnicas:** Transición de arquitectura de producto a través de 6 generaciones (L4, L6 atmosférico, V8 y L6 biturbo).
   ![Evolución Especificaciones Técnicas](graphics/output3.png)

4. **Eficiencia Precio-Valor (€/CV):** Curva en forma de "U" que evalúa el equilibrio entre el incremento de prestaciones y el precio final al consumidor.
   ![Eficiencia Precio-Valor](graphics/output4.png)

5. **Dinámica de Mercado Secundario (*Re-commerce*, 2021 – 2026):** Evolución de cotizaciones de reventa del modelo E30 frente a su tarifa histórica de concesionario.
   ![Dinámica Mercado Secundario](graphics/output5.png)

6. **Simulación de Techo de Cotización (Modelo Logístico):** Proyección exploratoria mediante curva sigmoide para estimar el límite de apreciación del activo.
   ![Simulación Techo de Cotización](graphics/output6.png)

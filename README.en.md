🌐 **Idioma / Language:** [Español](README.md) | [English](README.en.md)

# 🏁 BMW M3: 40 Years of Evolution (1986 – 2026)

Data analysis and visualization project developed in Python (`pandas`, `matplotlib`, and `seaborn`) to commemorate the **40th anniversary of the BMW M3**. The study covers four decades of technical, mechanical, and commercial evolution —from the launch of the Group A homologation E30 in 1986 to the current G80 xDrive LCI—, also incorporating an analysis of its appreciation in the classic car market and a price ceiling simulation.

---

## 📊 Executive Summary (1986 – 2026)

| Milestone / Metric | M3 E30 (1986) | M3 G80 xDrive (2024) | Total Change (40 years) |
| :--- | :---: | :---: | :---: |
| **Max Power** | 200 hp | 530 hp | **+165.0 %** (+330 hp) |
| **Base Price (MSRP)** | €41,529 | €133,300 | **+221.0 %** (+€91,771) |
| **Cost per Horsepower** | €207.65/hp | €251.51/hp | **+21.1 %** (+€43.86/hp) |
| **Engine / Displacement** | 2.3L Naturally Aspirated I4 | 3.0L Twin-Turbo I6 | +0.7 L / +2 cylinders |

---

## 📈 Visualizations Included in the Notebook

1. **Historical Timeline (1986 – 2026):** Full-scale timeline highlighting the major milestones across all generations and body styles.
2. **Base Price Evolution (MSRP):** Nominal growth of launch prices in Spain over four decades, highlighting the inflection point of the G80 series.
3. **Power Output & Engine Architecture:** Mechanical transition from the original naturally aspirated 4-cylinder (E30), through the naturally aspirated inline-6 era (E36/E46) and the V8 interlude (E90/E92/E93), to the modern twin-turbo inline-6 engines (F80/G80).
4. **Price-to-Power Ratio (€/hp):** U-shaped efficiency curve showing how BMW offered more horsepower per euro than the original E30 for nearly thirty years (1992–2014).
5. **The Classic Effect — M3 E30 Appreciation (2021 – 2026):** Analysis of the **+88.9 %** price surge over the last five years for standard units (from **€36,504** to **€68,962**), far surpassing its original 1986 dealership MSRP (€41,529).
6. **Price Ceiling Simulation (Logistic Model):** Exploratory projection using a sigmoid curve (*S-curve*) estimating a stabilization zone for base models around **€90,000** by 2029–2030.

---

## 🎨 Corporate Color Palette (BMW Motorsport)

All charts follow a unified style guide based on the official **BMW M** colors:

| Swatch | Color Name | Hex Code | Usage in Visualizations |
| :---: | :--- | :---: | :--- |
| 🟦 | **Primary BMW Blue** | `#0066B1` | Primary series, baseline trend lines, and standard markers. |
| 🟦 | **BMW M Navy Blue** | `#031E49` | Historical reference thresholds (E30) and engine categories. |
| 🩵 | **BMW M Light Blue** | `#4599FE` | Area shading under curves (*fill_between*) and secondary elements. |
| 🟥 | **BMW M Red** | `#EE0405` | Key milestones (40th Anniversary), current peak values, and threshold alerts. |
| ⬛ | **BMW Carbon Black** | `#1C1C1C` | Typography, titles, axes, data labels, and marker outlines. |
| ⬜ | **BMW Silver Grey** | `#D6D6D6` | Legend frames and card borders on the timeline. |

---

## 📚 Data Sources & Methodology

* **Historical Launch Prices (Spain):**
  * *Models sold in Spanish pesetas (1986 – 1996: E30, E36, and E36 Evo):* Original prices converted to euros using the official fixed exchange rate (**€1 = 166.386 pesetas**), unadjusted for inflation (CPI) to preserve their nominal historical value. Documented from specialized automotive archives (*Autopista* / *Automóvil*) and [8000vueltas](https://8000vueltas.com).
  * *Models sold in euros (2000 – 2024: E46, E90/E92/E93, F80, and G80):* Official launch prices in Spain sourced from the historical archives of [km77.com](https://km77.com) and [BMW Spain](https://bmw.es).
* **Classic Market Valuations (M3 E30, 2021 – 2026):**
  * Market data extracted from [AutoBild Spain / Classic Trends (2026)](https://autobild.es) and [AutoScout24 Spain (2026)](https://autoscout24.es).

---

## 📁 Repository Structure

```text
├── graphics/             # Exported charts and visual assets
├── evo_m3.ipynb          # Main Jupyter Notebook with code, charts, and analysis
├── SQL queries.sql       # DDL/DML script and analytical queries in PostgreSQL
├── m3_data.csv           # Historical dataset (1986–2024)
├── README.md             # Project documentation (Spanish)
└── README.en.md          # Project documentation (English)
```

---

## 🚀 Run Locally

1. **Clone repository:**
   ```bash
   git clone https://github.com
   cd BMW_M3_40thAnniversary
   ```
2. **Install the required dependencies:**
   ```bash
   pip install pandas numpy seaborn matplotlib jupyter
   ```
3. **Open the notebook in Jupyter:**
   ```bash
   jupyter notebook evo_m3.ipynb
   ```







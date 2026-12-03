# BMW_M3_40thAnniversary
A brief repository about the evolution of the iconic BMW M3 from its launching in 1986 until its current version, in 2024. 
# 🏁 BMW M3: 40th Anniversary Evolution (1986 – 2026)

Data analysis and visualization project commemorating the **40th anniversary of the iconic BMW M3**. Built with Python (`pandas`, `matplotlib`, and `seaborn`), this repository explores four decades of technical, mechanical, and market evolution—from the original 1986 E30 Group A homologation special to the 2024 G80 xDrive LCI—alongside a valuation and saturation study of the E30 in the classic car market.

---

## 📊 Executive Summary (1986 – 2026)

| Metric | M3 E30 (1986) | M3 G80 xDrive (2024) | 40-Year Change |
| :--- | :---: | :---: | :---: |
| **Max Power** | 200 HP | 530 HP | **+165.0%** (+330 HP) |
| **Base Price (MSRP)** | €41,529 | €133,300 | **+221.0%** (+€91,771) |
| **Cost per HP** | €207.65 / HP | €251.51 / HP | **+21.1%** (+€43.86 / HP) |
| **Engine Architecture** | 2.3L Inline-4 NA | 3.0L Inline-6 Twin-Turbo | +0.7L / +2 Cylinders |

---

## 📈 Visual Analysis Included

1. **Historical Timeline (1986 – 2026):** Chronological milestone overview across all six generations on a true time scale.
2. **Base Price Progression:** Nominal launch MSRP growth across generations in Spain, highlighting the sharp surge in the G80 era.
3. **Power & Engine Architecture:** Mechanical evolution from the high-revving 4-cylinder (E30), through the naturally aspirated Inline-6 (E36/E46) and V8 parenthesis (E90/E92/E93), to modern TwinPower Turbo Inline-6 powertrains (F80/G80).
4. **Price-to-Power Ratio (€/HP):** Historical efficiency curve showing how BMW delivered more horsepower per euro than the original E30 for nearly three decades (1992–2014).
5. **The Classic Effect — M3 E30 Revaluation (2021 – 2026):** Analysis of standard E30 market prices rising **+88.9%** in five years (from **€36,504** to **€68,962**), surpassing its original 1986 dealership MSRP (€41,529).
6. **Market Ceiling Simulation (Generalized Logistic Model):** Exploratory S-curve projection estimating market maturity for standard E30 units around **€90,000** by 2029–2030.

---

## 🎨 Corporate Color Palette (BMW Motorsport)

All visualizations follow a unified style guide inspired by official **BMW M** brand colors:

| Swatch | Color Name | Hex Code | Role in Visualizations |
| :---: | :--- | :---: | :--- |
| 🟦 | **BMW Primary Blue** | `#0066B1` | Main series, baseline trend curves, and standard markers. |
| 🟦 | **BMW M Navy Blue** | `#031E49` | Historical reference thresholds (E30) and engine categories. |
| 🩵 | **BMW M Light Blue** | `#4599FE` | Area fills (`fill_between`) and secondary accents. |
| 🟥 | **BMW M Red** | `#EE0405` | Key milestones (40th Anniversary), current peaks, and alerts. |
| ⬛ | **BMW Carbon Black** | `#1C1C1C` | Typography, titles, axes, data labels, and marker borders. |
| ⬜ | **BMW Silver Grey** | `#D6D6D6` | Legend frames and timeline card borders. |

---

## 📚 Data Sources & Methodology

* **Historical Launch Prices (Spain):**
  * *Peseta-era models (1986–1996: E30, E36, E36 Evo):* Original launch prices converted to euros at the official fixed exchange rate (**€1 = 166.386 Ptas.**) without inflation adjustment to preserve nominal historical values. Based on period automotive press (*Autopista* / *Automóvil*) and [8000vueltas](https://8000vueltas.com).
  * *Euro-era models (2000–2024: E46, E90/E92/E93, F80, G80):* Official Spanish launch MSRP from [km77.com](https://km77.com) and [BMW Spain](https://bmw.es).
* **Classic Market Valuations (M3 E30):**
  * [AutoBild Spain / Classic Trends (2026)](https://autobild.es) & [AutoScout24 Spain (2026)](https://autoscout24.es).

---

## 📁 Repository Structure

```text
├── evo_m3.ipynb       # Main Jupyter Notebook with code, charts & analysis
├── m3_data.csv        # Historical dataset (1986–2024)
└── README.md          # Project documentation
```

---

## 🚀 How to Run Locally

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd BMW_M3_40th_Anniversary
   ```
2. **Install dependencies:**
   ```bash
   pip install pandas numpy seaborn matplotlib jupyter
   ```
3. **Launch the notebook:**
   ```bash
   jupyter notebook evo_m3.ipynb
   ```

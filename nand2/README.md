# Custom CMOS NAND2 Cell — SKY130A

Diseño, verificación física y caracterización post-layout de una compuerta **NAND2 CMOS** en el PDK open-source **SkyWater 130 nm (`sky130A`)**.

## Flujo y Herramientas
* **Esquemático y símbolo:** Xschem (`nand2.sch`, `nand2.sym`, `tb_nand2.sch`)
* **Layout y DRC:** Magic VLSI (`nand2.mag`, `nand2.gds`)
* **LVS:** Netgen (`lvs_report.txt`)
* **Simulación y PVT:** ngspice + Python (`run_pvt.py`)

## Especificaciones y Verificación
* **Tecnología:** `sky130A` ($V_{DD,\text{nom}} = 1.8\,\text{V}$)
* **Dimensionamiento:** 2× `sky130_fd_pr__pfet_01v8` y 2× `sky130_fd_pr__nfet_01v8` ($W = 2\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$)
* **DRC (Magic):** `0` errores
* **LVS (Netgen):** `Circuits match uniquely.` (4 dispositivos, 6 redes, 5 pines equivalentes: `A`, `B`, `Y`, `VDD`, `GND`)

## Archivos principales
* `nand2.sch` / `nand2.sym`: Esquemático y símbolo de la celda.
* `nand2.mag` / `nand2.gds`: Layout en Magic y archivo GDSII final.
* `nand2_sch.spice` / `nand2_lay.spice` / `nand2_pex.spice`: Netlists pre-layout, LVS y post-layout con capacitancias parásitas (`cthresh 0`).
* `lvs_report.txt`: Reporte completo de verificación LVS.
* `run_pvt.py`: Automatización del barrido PVT en `ngspice` y generación de gráficos.

---

## Caracterización PVT — Pre-Layout vs. Post-Layout PEX ($C_L = 10\,\text{fF}$)

Se comparó el retardo de propagación promedio $t_p = \frac{t_{pHL} + t_{pLH}}{2}$ (medido al 50% de $V_{DD}$) entre el esquemático ideal y el netlist extraído con parásitos en 5 corners PVT:

| Corner | $V_{DD}$ (V) | $T$ (°C) | Pre-Layout $t_p$ (ps) | Post-Layout PEX $t_p$ (ps) | Degradación |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **TT (Nom)** | 1.80 | 27 | 41.35 | 49.13 | +18.8% |
| **FF (Fast)** | 1.98 | -40 | 33.75 | 39.53 | +17.1% |
| **SS (Slow)** | 1.62 | 125 | 53.28 | 64.47 | +21.0% |
| **SF (Skew)** | 1.80 | 27 | 43.06 | 51.22 | +18.9% |
| **FS (Skew)** | 1.80 | 27 | 40.29 | 47.80 | +18.6% |

### Observaciones
* **Impacto de parásitos:** El +17.1% a +21.0% proviene principalmente de las capacitancias de difusión (`ad/as`, `pd/ps`) extraídas por Magic frente al esquemático ideal.
* **Asimetría `FS` vs. `SF`:** `FS` (47.80 ps) resulta más rápido que `SF` (51.22 ps) porque la red de pull-down tiene los dos NMOS en serie, haciendo que la velocidad del NMOS domine el retardo promedio.

![PVT Sweep NAND2](pvt_nand2.png)

## Reproducción

```bash
cd nand2
python3 run_pvt.py
```

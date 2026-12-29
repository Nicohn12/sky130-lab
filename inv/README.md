# Inversor CMOS Full-Custom — SkyWater 130 nm (`sky130A`)

Flujo completo de diseño full-custom de un inversor CMOS en el PDK open-source **SkyWater 130 nm (`sky130A`)**: captura de esquemático, layout físico limpio de DRC, verificación LVS, generación de GDSII y simulación post-layout con extracción de capacitancias parásitas (PEX).

## Flujo y Herramientas

| Etapa | Herramienta | Salida |
| :--- | :--- | :--- |
| **Captura de Esquemático** | Xschem | `inversor.sch`, `inversor_sch.spice` |
| **Layout Físico y DRC** | Magic VLSI (`drc(full)`) | `inversor.mag`, `inversor.gds` |
| **Verificación LVS** | Netgen | `lvs_report.log` |
| **PEX y Simulación** | Magic (`cthresh 0`) + ngspice | `inversor_pex.spice`, `tb_pex.spice` |
| **Post-Procesamiento** | Python (NumPy, Matplotlib) | `plot_pex.py`, `pex_comparison.png` |

## Dimensionamiento

* **PMOS (`sky130_fd_pr__pfet_01v8`):** $W = 2\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$, $nf = 1$
* **NMOS (`sky130_fd_pr__nfet_01v8`):** $W = 1\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$, $nf = 1$
* **Alimentación ($V_{DD}$):** $1.8\,\text{V}$ (corner típico `tt`, $27\,^\circ\text{C}$)
* **Ruteo:** `m1` para señales (`vin`, `vout`) y puertos superiores (`vdd`, `gnd`, `vin`, `vout`); `locali` (`li1`) para conexiones Source-Bulk.

## Resultados de Verificación

### 1. DRC y LVS
* **DRC (`drc(full)`):** `0` errores.
* **LVS (Netgen):**
  ```text
  Number of devices: 2 | Number of devices: 2
  Number of nets: 4    | Number of nets: 4
  Netlists match uniquely.
  Cell pin lists are equivalent.
  Final result: Circuits match uniquely.
  ```

### 2. Comparación Transitoria Pre-Layout vs. Post-Layout (PEX)

Simulación sin carga ($C_L = 0$) con un pulso de $1.8\,\text{V}$ ($t_r = t_f = 50\,\text{ps}$):

| Métrica | Pre-Layout (Esquemático) | Post-Layout (PEX) | Impacto |
| :--- | :---: | :---: | :---: |
| **$t_{pHL}$** (bajada al 50%) | $15.47\,\text{ps}$ | $20.33\,\text{ps}$ | $+4.86\,\text{ps}$ |
| **$t_{pLH}$** (subida al 50%) | $17.98\,\text{ps}$ | $23.63\,\text{ps}$ | $+5.65\,\text{ps}$ |
| **$t_{pd}$** (promedio) | **$16.73\,\text{ps}$** | **$21.98\,\text{ps}$** | **$+31.4\%$** |

![Comparación Pre-Layout vs Post-Layout PEX](pex_comparison.png)

**Observaciones físicas:**
* **Penalización por parásitos ($+31.4\%$):** Al no tener carga externa, las capacitancias parásitas de interconexión compiten directamente con las intrínsecas de los MOSFET. Las contribuciones dominantes extraídas del layout son el acoplamiento lateral entre las pistas paralelas de `m1` para `vin`/`vout` ($C_2 \approx 0.201\,\text{fF}$, amplificada por efecto Miller durante la conmutación) y la capacitancia de `vout` a sustrato ($C_4 \approx 0.157\,\text{fF}$).
* **Acoplamiento capacitivo (overshoot/undershoot):** El flanco rápido de entrada de $50\,\text{ps}$ se acopla directamente a `vout` a través de $C_{gd} + C_2$ antes de que el transistor de pull-down/pull-up entre en conducción plena, generando un breve sobrepico ($\approx 1.96\,\text{V}$) en el flanco ascendente — apenas más pronunciado en la curva PEX por la capacitancia adicional entre pistas `m1`.
* **Asimetría subida/bajada ($t_{pLH} > t_{pHL}$):** Con $W_p / W_n = 2$, el PMOS sigue siendo ligeramente más débil que el NMOS en `sky130A` ($\mu_n / \mu_p > 2$), por lo que la transición bajo-a-alto resulta un poco más lenta.

## Reproducción

```bash
ngspice -b tb_pex.spice
python3 plot_pex.py
```
# Full-Custom CMOS Inverter — SkyWater 130nm (`sky130A`)

End-to-end full-custom analog/digital IC design flow for a CMOS inverter in the open-source **SkyWater 130nm (`sky130A`)** PDK, covering schematic capture, DRC-clean physical layout, LVS verification, GDSII tape-out generation, and post-layout parasitic extraction (PEX) simulation.

## Tooling & Flow

| Stage | Tool | Output |
| :--- | :--- | :--- |
| **Schematic Capture** | Xschem | `inversor.sch`, `inversor_sch.spice` |
| **Physical Layout & DRC** | Magic VLSI (`drc(full)`) | `inversor.mag`, `inversor.gds` |
| **LVS Verification** | Netgen | `lvs_report.log` |
| **PEX & Simulation** | Magic (`cthresh 0`) + Ngspice | `inversor_pex.spice`, `tb_pex.spice` |
| **Post-Processing** | Python (NumPy, Matplotlib) | `plot_pex.py`, `pex_comparison.png` |

## Device Sizing

* **PMOS (`sky130_fd_pr__pfet_01v8`):** $W = 2\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$, $nf = 1$
* **NMOS (`sky130_fd_pr__nfet_01v8`):** $W = 1\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$, $nf = 1$
* **Supply ($V_{DD}$):** $1.8\,\text{V}$ (Typical corner `tt`, $27\,^\circ\text{C}$)
* **Routing:** `m1` for signal routing (`vin`, `vout`) and top-level ports (`vdd`, `gnd`, `vin`, `vout`); `locali` (`li1`) for Source-to-Bulk guard-ring ties.

## Verification Results

### 1. DRC & LVS
* **DRC (`drc(full)`):** `0` errors.
* **LVS (Netgen):**
  ```text
  Number of devices: 2 | Number of devices: 2
  Number of nets: 4    | Number of nets: 4
  Netlists match uniquely.
  Cell pin lists are equivalent.
  Final result: Circuits match uniquely.
  ```

### 2. Pre-Layout vs. Post-Layout (PEX) Transient Comparison

Simulated unloaded ($C_L = 0$) with a $1.8\,\text{V}$ pulse ($t_r = t_f = 50\,\text{ps}$):

| Metric | Pre-Layout (Schematic) | Post-Layout (PEX) | Impact |
| :--- | :---: | :---: | :---: |
| **$t_{pHL}$** (50% fall) | $15.47\,\text{ps}$ | $20.33\,\text{ps}$ | $+4.86\,\text{ps}$ |
| **$t_{pLH}$** (50% rise) | $17.98\,\text{ps}$ | $23.63\,\text{ps}$ | $+5.65\,\text{ps}$ |
| **$t_{pd}$** (average) | **$16.73\,\text{ps}$** | **$21.98\,\text{ps}$** | **$+31.4\%$** |

![Pre-layout vs Post-layout PEX Comparison](pex_comparison.png)

**Key physical takeaways:**
* **Parasitic delay penalty ($+31.4\%$):** Because the inverter is unloaded, interconnect parasitics compete directly with intrinsic MOSFET capacitances. The dominant contributors extracted from layout are the lateral coupling between parallel `vin`/`vout` `m1` tracks ($C_2 \approx 0.201\,\text{fF}$, amplified by the Miller effect during switching) and `vout`-to-substrate capacitance ($C_4 \approx 0.157\,\text{fF}$).
* **Capacitive feedthrough (overshoot/undershoot):** The sharp $50\,\text{ps}$ input edge couples directly to `vout` through $C_{gd} + C_2$ before the pull-down/pull-up transistor fully turns on, causing a brief overshoot ($\approx 1.96\,\text{V}$) on the rising input edge—slightly more pronounced in the PEX curve due to the extra `m1` coupling capacitance.
* **Rise/fall asymmetry ($t_{pLH} > t_{pHL}$):** With $W_p / W_n = 2$, the PMOS remains slightly weaker than the NMOS in `sky130A` ($\mu_n / \mu_p > 2$), making the low-to-high transition slightly slower.

## Reproducing the Simulation & Plot

```bash
ngspice -b tb_pex.spice
python3 plot_pex.py
```
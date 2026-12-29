# SKY130 Full-Custom Standard Cell Lab (`sky130A`)

End-to-end full-custom CMOS standard cell design flow in the open-source **SkyWater 130nm (`sky130A`)** PDK using **IIC-OSIC-TOOLS** (Xschem, Magic VLSI, Netgen, Ngspice, and Python).

Each cell covers schematic capture, DRC-clean physical layout, LVS verification, GDSII tape-out generation, and post-layout parasitic extraction (PEX) characterization.

## Cells Summary

| Cell | Topology & Sizing | DRC | LVS (Netgen) | Timing (Pre-Layout vs. Post-Layout PEX) | Details |
| :--- | :--- | :---: | :---: | :--- | :---: |
| **CMOS Inverter** (`inv/`) | PMOS $W = 2\,\mu\text{m}$, NMOS $W = 1\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$ | `0` errors | Match uniquely (2 dev, 4 nets) | Unloaded TT ($1.8\,\text{V}$, $27\,^\circ\text{C}$): $t_{pd}$ $16.73\,\text{ps} \to 21.98\,\text{ps}$ (`+31.4%`) | [inv/README.md](inv/README.md) |
| **CMOS NAND2** (`nand2/`) | 2× PMOS + 2× NMOS ($W = 2\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$) | `0` errors | Match uniquely (4 dev, 6 nets) | 5-corner PVT ($C_L = 10\,\text{fF}$): TT $t_p$ $41.35\,\text{ps} \to 49.13\,\text{ps}$ (`+18.8%`), range `+17.1%` (FF) to `+21.0%` (SS) | [nand2/README.md](nand2/README.md) |

## Visual Results

### CMOS Inverter — Pre-Layout vs. Post-Layout PEX
![Inverter Pre-Layout vs Post-Layout PEX](inv/pex_comparison.png)

### CMOS NAND2 — 5-Corner PVT Sweep ($C_L = 10\,\text{fF}$)
![NAND2 PVT Sweep](nand2/pvt_nand2.png)

## Repository Structure

```text
sky130-lab/
├── .devcontainer/       # IIC-OSIC-TOOLS devcontainer configuration
├── inv/                 # CMOS inverter (schematic, layout, GDSII, LVS, PEX, README)
├── nand2/               # CMOS NAND2 (schematic, symbol, layout, GDSII, LVS, PEX, PVT, README)
├── start_gui.sh         # noVNC + Xtigervnc launcher for Codespaces (port 6080)
├── .gitignore
└── README.md
```

## Environment & Reproduction

This repository is configured for **GitHub Codespaces** / VS Code Dev Containers with `hpretl/iic-osic-tools:latest`. To launch the GUI desktop (noVNC on port `6080`):

```bash
./start_gui.sh
```

To reproduce the simulations and plots for each cell:

```bash
# CMOS Inverter (PEX transient comparison)
cd inv
ngspice -b tb_pex.spice
python3 plot_pex.py

# CMOS NAND2 (5-corner PVT sweep)
cd ../nand2
python3 run_pvt.py
```
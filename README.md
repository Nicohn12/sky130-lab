# Laboratorio de Celdas Estándar CMOS Full-Custom — SkyWater 130 nm (`sky130A`)

Flujo completo de diseño full-custom de celdas estándar CMOS en el PDK open-source **SkyWater 130 nm (`sky130A`)** usando **IIC-OSIC-TOOLS** (Xschem, Magic VLSI, Netgen, ngspice y Python).

Cada celda abarca captura de esquemático, layout físico limpio de DRC, verificación LVS, generación de GDSII y caracterización post-layout con extracción de parásitos (PEX) y barrido PVT.

## Resumen de Celdas

| Celda | Topología y Dimensionamiento | DRC | LVS (Netgen) | Retardo (Pre-Layout vs. Post-Layout PEX) | Detalle |
| :--- | :--- | :---: | :---: | :--- | :---: |
| **Inversor CMOS** (`inv/`) | PMOS $W = 2\,\mu\text{m}$, NMOS $W = 1\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$ | `0` errores | `Circuits match uniquely` (2 disp., 4 redes) | Sin carga, TT ($1.8\,\text{V}$, $27\,^\circ\text{C}$): $t_{pd}$ $16.73\,\text{ps} \to 21.98\,\text{ps}$ (`+31.4%`) | [inv/README.md](inv/README.md) |
| **NAND2 CMOS** (`nand2/`) | 2× PMOS + 2× NMOS ($W = 2\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$) | `0` errores | `Circuits match uniquely` (4 disp., 6 redes) | Barrido PVT de 5 corners ($C_L = 10\,\text{fF}$): TT $t_p$ $41.35\,\text{ps} \to 49.13\,\text{ps}$ (`+18.8%`), rango `+17.1%` (FF) a `+21.0%` (SS) | [nand2/README.md](nand2/README.md) |

## Resultados Visuales

### Inversor CMOS — Pre-Layout vs. Post-Layout PEX
![Comparación Pre-Layout vs Post-Layout PEX del Inversor](inv/pex_comparison.png)

### NAND2 CMOS — Barrido PVT de 5 Corners ($C_L = 10\,\text{fF}$)
![Barrido PVT NAND2](nand2/pvt_nand2.png)

## Estructura del Repositorio

```text
sky130-lab/
├── .devcontainer/       # Configuración del devcontainer IIC-OSIC-TOOLS
├── inv/                 # Inversor CMOS (esquemático, layout, GDSII, LVS, PEX, README)
├── nand2/               # NAND2 CMOS (esquemático, símbolo, layout, GDSII, LVS, PEX, PVT, README)
├── start_gui.sh         # Script noVNC + Xtigervnc para Codespaces (puerto 6080)
├── .gitignore
└── README.md
```

## Entorno y Reproducción

El repositorio está configurado para **GitHub Codespaces** / VS Code Dev Containers con la imagen `hpretl/iic-osic-tools:latest`. Para levantar el escritorio gráfico (noVNC en el puerto `6080`):

```bash
./start_gui.sh
```

Para reproducir las simulaciones y gráficos de cada celda:

```bash
# Inversor CMOS (comparación transitoria PEX)
cd inv
ngspice -b tb_pex.spice
python3 plot_pex.py

# NAND2 CMOS (barrido PVT en 5 corners)
cd ../nand2
python3 run_pvt.py
```
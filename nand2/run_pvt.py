import os
import re
import subprocess
import matplotlib.pyplot as plt

CORNERS = [
    ("TT (Nom)",  "tt", 1.80,  27),
    ("FF (Fast)", "ff", 1.98, -40),
    ("SS (Slow)", "ss", 1.62, 125),
    ("SF (Skew)", "sf", 1.80,  27),
    ("FS (Skew)", "fs", 1.80,  27),
]

def load_subckt(filename, target_name, new_name):
    with open(filename) as f:
        text = f.read()
    m = re.search(rf"^\.subckt\s+{target_name}\s+(.+)$", text, re.MULTILINE | re.IGNORECASE)
    if not m:
        raise ValueError(f"No se encontró .subckt {target_name} en {filename}")
    pins = m.group(1).strip().split()
    renamed = re.sub(
        rf"^(\.subckt\s+){target_name}\b",
        rf"\g<1>{new_name}",
        text,
        count=1,
        flags=re.MULTILINE | re.IGNORECASE,
    )
    return renamed, pins

def map_pins(pins, out_node):
    mapping = {"A": "a", "B": "b", "Y": out_node, "VDD": "vdd", "GND": "0"}
    return " ".join(mapping[p.upper()] for p in pins)

sch_code, sch_pins = load_subckt("nand2_sch.spice", "nand2", "nand2_sch")
pex_code, pex_pins = load_subckt("nand2_pex.spice", "nand2", "nand2_pex")

results = []

for label, corner, vdd, temp in CORNERS:
    v_half = vdd / 2.0
    tb = f"""* PVT Testbench: {label}
.lib /foss/pdks/sky130A/libs.tech/combined/sky130.lib.spice {corner}
.temp {temp}

{sch_code}

{pex_code}

Vdd vdd 0 {vdd}
Vb  b   0 {vdd}
Va  a   0 PULSE(0 {vdd} 0.5n 50p 50p 1.5n 4n)

Xsch {map_pins(sch_pins, "y_sch")} nand2_sch
Xpex {map_pins(pex_pins, "y_pex")} nand2_pex

Cl_sch y_sch 0 10f
Cl_pex y_pex 0 10f

.tran 2p 3.5n
.meas tran tphl_sch trig v(a) val={v_half} rise=1 targ v(y_sch) val={v_half} fall=1
.meas tran tplh_sch trig v(a) val={v_half} fall=1 targ v(y_sch) val={v_half} rise=1
.meas tran tphl_pex trig v(a) val={v_half} rise=1 targ v(y_pex) val={v_half} fall=1
.meas tran tplh_pex trig v(a) val={v_half} fall=1 targ v(y_pex) val={v_half} rise=1
.end
"""
    with open("_tb_pvt.spice", "w") as f:
        f.write(tb)

    proc = subprocess.run(["ngspice", "-b", "_tb_pvt.spice"], capture_output=True, text=True)
    out = proc.stdout + proc.stderr

    def grab(name):
        m = re.search(rf"{name}\s*=\s*([0-9.eE+-]+)", out)
        return float(m.group(1)) * 1e12 if m else float("nan")

    tphl_s, tplh_s = grab("tphl_sch"), grab("tplh_sch")
    tphl_p, tplh_p = grab("tphl_pex"), grab("tplh_pex")
    tp_s = (tphl_s + tplh_s) / 2.0
    tp_p = (tphl_p + tplh_p) / 2.0
    deg = ((tp_p - tp_s) / tp_s) * 100.0 if tp_s else float("nan")
    results.append((label, vdd, temp, tp_s, tp_p, deg, tphl_p, tplh_p))

print(f"{'Corner':<12} | {'Vdd':>4} | {'T(C)':>4} | {'Pre tp (ps)':>11} | {'PEX tp (ps)':>11} | {'Degrad.':>7}")
print("-" * 66)
for r in results:
    print(f"{r[0]:<12} | {r[1]:>4.2f} | {r[2]:>4d} | {r[3]:>11.2f} | {r[4]:>11.2f} | {r[5]:>+6.1f}%")

labels = [r[0] for r in results]
x = range(len(labels))
w = 0.35
plt.figure(figsize=(8, 4.5))
plt.bar([i - w/2 for i in x], [r[3] for r in results], width=w, label="Pre-Layout (SCH)")
plt.bar([i + w/2 for i in x], [r[4] for r in results], width=w, label="Post-Layout (PEX)")
plt.xticks(x, labels)
plt.ylabel("Propagation Delay $t_p$ (ps)")
plt.title("SKY130A NAND2 — PVT Sweep ($C_L = 10\\,\\mathrm{fF}$)")
plt.grid(axis="y", linestyle="--", alpha=0.5)
plt.legend()
plt.tight_layout()
plt.savefig("pvt_nand2.png", dpi=150)
print("\nGráfico guardado en pvt_nand2.png")

if os.path.exists("_tb_pvt.spice"):
    os.remove("_tb_pvt.spice")

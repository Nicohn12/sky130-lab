import numpy as np
import matplotlib.pyplot as plt

data = np.loadtxt("pex_waves.txt")
t_ns = data[:, 0] * 1e9
vin, vout_sch, vout_pex = data[:, 1], data[:, 2], data[:, 3]

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11, 4.2))

# Ciclo completo
ax1.plot(t_ns, vin, "--", color="gray", label="vin", alpha=0.8)
ax1.plot(t_ns, vout_sch, label="vout (Esquemático)", lw=1.8)
ax1.plot(t_ns, vout_pex, label="vout (Post-layout PEX)", lw=1.8)
ax1.set_title("Respuesta Transitoria Completa")
ax1.set_xlabel("Tiempo [ns]")
ax1.set_ylabel("Tensión [V]")
ax1.grid(True, alpha=0.3)
ax1.legend()

# Zoom en el flanco de bajada (t_pHL)
ax2.plot(t_ns, vin, "--", color="gray", label="vin", alpha=0.8)
ax2.plot(t_ns, vout_sch, label="vout (Esquemático)", lw=2)
ax2.plot(t_ns, vout_pex, label="vout (Post-layout PEX)", lw=2)
ax2.axhline(0.9, color="black", ls=":", lw=1, alpha=0.6)
ax2.set_xlim(1.00, 1.10)
ax2.set_title("Zoom Flanco de Bajada (+31.4% t_pd)")
ax2.set_xlabel("Tiempo [ns]")
ax2.grid(True, alpha=0.3)
ax2.legend()

plt.tight_layout()
plt.savefig("pex_comparison.png", dpi=200)
print("Guardado pex_comparison.png")

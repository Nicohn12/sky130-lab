import numpy as np
import matplotlib.pyplot as plt

# Cargar simulación pre-layout (columnas: time, v(a), v(b), v(y))
pre = np.loadtxt("/workspaces/sky130-lab/nand2/prelayout.txt", skiprows=1)
t_pre = pre[:, 0] * 1e9  # pasar a ns
va_pre, vb_pre, vy_pre = pre[:, 1], pre[:, 2], pre[:, 3]

fig, axs = plt.subplots(3, 1, figsize=(9, 6), sharex=True)

# Entrada A
axs[0].plot(t_pre, va_pre, color="tab:red", label="A (pre-layout)")
axs[0].set_ylabel("V(A) [V]")
axs[0].set_ylim(-0.2, 2.0)
axs[0].grid(True, linestyle=":", alpha=0.6)
axs[0].legend(loc="upper right")

# Entrada B
axs[1].plot(t_pre, vb_pre, color="tab:blue", label="B (pre-layout)")
axs[1].set_ylabel("V(B) [V]")
axs[1].set_ylim(-0.2, 2.0)
axs[1].grid(True, linestyle=":", alpha=0.6)
axs[1].legend(loc="upper right")

# Salida Y
axs[2].plot(t_pre, vy_pre, color="tab:green", linewidth=1.8, label="Y (pre-layout)")

# --- DESCOMENTAR CUANDO TENGAS EL POST-LAYOUT DE MAGIC ---
# post = np.loadtxt("/workspaces/sky130-lab/nand2/postlayout.txt", skiprows=1)
# axs[2].plot(post[:, 0] * 1e9, post[:, 3], "--", color="black", linewidth=1.5, label="Y (post-layout)")

axs[2].set_ylabel("V(Y) [V]")
axs[2].set_xlabel("Tiempo [ns]")
axs[2].set_ylim(-0.2, 2.0)
axs[2].grid(True, linestyle=":", alpha=0.6)
axs[2].legend(loc="upper right")

plt.tight_layout()
plt.savefig("/workspaces/sky130-lab/nand2/comparacion_nand2.png", dpi=200)
print("Gráfico guardado en /workspaces/sky130-lab/nand2/comparacion_nand2.png")
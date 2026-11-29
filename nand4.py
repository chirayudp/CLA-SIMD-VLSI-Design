import matplotlib.pyplot as plt
import matplotlib.patches as patches

def draw_nmos(ax, x, y, gate_label, src_label=None):
    # Channel vertical line
    ax.plot([x - 0.15, x + 0.15], [y + 0.12, y + 0.12], 'k-', lw=1.8)
    # Source & Drain leads
    ax.plot([x - 0.35, x - 0.15], [y, y], 'k-', lw=1.5)
    ax.plot([x - 0.15, x - 0.15], [y, y + 0.12], 'k-', lw=1.5)
    ax.plot([x + 0.15, x + 0.15], [y, y + 0.12], 'k-', lw=1.5)
    ax.plot([x + 0.15, x + 0.35], [y, y], 'k-', lw=1.5)
    # Gate line
    ax.plot([x - 0.15, x + 0.15], [y + 0.22, y + 0.22], 'k-', lw=1.8)
    ax.plot([x, x], [y + 0.22, y + 0.42], 'k-', lw=1.5)
    ax.text(x, y + 0.46, gate_label, ha='center', va='bottom', fontsize=10, fontweight='bold')
    if src_label:
        ax.text(x - 0.4, y, src_label, ha='right', va='center', fontsize=10, fontweight='bold')

def draw_pmos_vertical(ax, x, y, gate_side='right'):
    # Vertical channel
    ax.plot([x, x], [y - 0.15, y + 0.15], 'k-', lw=1.8)
    ax.plot([x, x], [y + 0.15, y + 0.35], 'k-', lw=1.5)  # Drain/Source top
    ax.plot([x, x], [y - 0.35, y - 0.15], 'k-', lw=1.5)  # Drain/Source bottom
    # Gate with bubble
    gx = x + 0.14 if gate_side == 'right' else x - 0.14
    bx = x + 0.07 if gate_side == 'right' else x - 0.07
    ax.add_patch(patches.Circle((bx, y), 0.05, fill=False, ec='k', lw=1.5))
    ax.plot([gx, gx], [y - 0.15, y + 0.15], 'k-', lw=1.8)
    return gx, y

def draw_inverter(ax, x, y, out_label):
    tri = patches.Polygon([[x, y + 0.22], [x, y - 0.22], [x + 0.38, y]], closed=True, fill=False, ec='k', lw=1.6)
    ax.add_patch(tri)
    ax.add_patch(patches.Circle((x + 0.44, y), 0.06, fill=False, ec='k', lw=1.6))
    ax.plot([x + 0.50, x + 0.75], [y, y], 'k-', lw=1.5)
    ax.text(x + 0.8, y, out_label, ha='left', va='center', fontsize=10, fontweight='bold')

fig, ax = plt.subplots(figsize=(12, 5.5))
ax.set_xlim(-0.5, 11.5)
ax.set_ylim(-0.5, 5.2)
ax.axis('off')

# --- LEFT: 2-Input CPL Cell ---
ax.text(3.2, 4.9, "2-Input CPL AND/NAND Cell (Building Block)", ha='center', fontsize=11, fontweight='bold')

# Top Rail (True Pass Network -> X_int)
draw_nmos(ax, 1.0, 3.6, "B", "A")
draw_nmos(ax, 1.0, 2.7, "B'", "GND")
ax.plot([1.35, 1.8], [3.6, 3.6], 'k-', lw=1.5)
ax.plot([1.35, 1.8], [2.7, 2.7], 'k-', lw=1.5)
ax.plot([1.8, 1.8], [2.7, 3.6], 'k-', lw=1.5)
ax.plot([1.8, 3.8], [3.2, 3.2], 'k-', lw=1.5)
ax.text(2.3, 3.3, r"$X_{int}$", fontsize=10, color='blue')

# Bottom Rail (Complement Pass Network -> X'_int)
draw_nmos(ax, 1.0, 1.4, "B", "A'")
draw_nmos(ax, 1.0, 0.5, "B'", "Vdd")
ax.plot([1.35, 1.8], [1.4, 1.4], 'k-', lw=1.5)
ax.plot([1.35, 1.8], [0.5, 0.5], 'k-', lw=1.5)
ax.plot([1.8, 1.8], [0.5, 1.4], 'k-', lw=1.5)
ax.plot([1.8, 3.8], [1.0, 1.0], 'k-', lw=1.5)
ax.text(2.3, 1.1, r"$\overline{X}_{int}$", fontsize=10, color='blue')

# Cross-coupled PMOS Restorers
gx1, gy1 = draw_pmos_vertical(ax, 2.8, 2.55, gate_side='right')
ax.plot([2.8, 2.8], [2.9, 3.2], 'k-', lw=1.5)  # Drain to top rail
ax.text(2.8, 2.1, "Vdd", ha='center', va='top', fontsize=9, fontweight='bold')

gx2, gy2 = draw_pmos_vertical(ax, 3.3, 1.65, gate_side='left')
ax.plot([3.3, 3.3], [1.0, 1.3], 'k-', lw=1.5)  # Drain to bottom rail
ax.text(3.3, 2.05, "Vdd", ha='center', va='bottom', fontsize=9, fontweight='bold')

# Cross-coupling wires
ax.plot([gx1, 3.55, 3.55], [gy1, gy1, 1.0], 'k--', lw=1.2)
ax.plot([gx2, 2.55, 2.55], [gy2, gy2, 3.2], 'k--', lw=1.2)

# Output Inverters
draw_inverter(ax, 3.8, 3.2, r"$\overline{X} = \overline{A \cdot B}$")
draw_inverter(ax, 3.8, 1.0, r"$X = A \cdot B$")

# --- RIGHT: 4-Input Tree Block Diagram ---
ax.plot([5.8, 5.8], [0.2, 4.8], 'k:', lw=1.2)
ax.text(8.7, 4.9, "4-Input AND / NAND CPL Tree", ha='center', fontsize=11, fontweight='bold')

def draw_block(ax, x, y, title, in1, in2, out_lbl):
    rect = patches.FancyBboxPatch((x, y), 1.6, 1.1, boxstyle="round,pad=0.05", fc="#f4f6f9", ec="k", lw=1.5)
    ax.add_patch(rect)
    ax.text(x + 0.8, y + 0.55, title, ha='center', va='center', fontsize=9.5, fontweight='bold')
    ax.plot([x - 0.4, x], [y + 0.8, y + 0.8], 'k-', lw=1.5)
    ax.text(x - 0.45, y + 0.8, in1, ha='right', va='center', fontsize=9.5)
    ax.plot([x - 0.4, x], [y + 0.3, y + 0.3], 'k-', lw=1.5)
    ax.text(x - 0.45, y + 0.3, in2, ha='right', va='center', fontsize=9.5)
    ax.plot([x + 1.6, x + 2.0], [y + 0.55, y + 0.55], 'k-', lw=1.5)
    if out_lbl:
        ax.text(x + 2.05, y + 0.55, out_lbl, ha='left', va='center', fontsize=9.5, fontweight='bold')

draw_block(ax, 6.6, 3.1, "CPL Cell 1\n(A·B)", "A, A'", "B, B'", "")
draw_block(ax, 6.6, 0.9, "CPL Cell 2\n(C·D)", "C, C'", "D, D'", "")
draw_block(ax, 9.2, 2.0, "CPL Cell 3\n(X1·X2)", "", "", "Y = A·B·C·D\nY' = (A·B·C·D)'")

# Inter-stage routing
ax.plot([8.6, 8.6, 8.8], [3.65, 2.8, 2.8], 'k-', lw=1.5)
ax.text(8.45, 3.8, "X1, X1'", fontsize=9)
ax.plot([8.6, 8.6, 8.8], [1.45, 2.3, 2.3], 'k-', lw=1.5)
ax.text(8.45, 1.15, "X2, X2'", fontsize=9)

plt.tight_layout()
plt.savefig("cpl_4input_and_nand.png", dpi=300)
plt.show()
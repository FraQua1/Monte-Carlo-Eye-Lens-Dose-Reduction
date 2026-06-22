"""
plot_dose_slice.py
------------------
Plots the XY dose map at a chosen z-slice from a penEasy
tallySpatialDoseDistrib-3D.dat file.

Usage (command line):
    python plot_dose_slice.py tallySpatialDoseDistrib-3D.dat --title "Lead 5" --vmax 150  [options]

Options:
    --zslice   Z-bin index to plot (1-indexed, default: 25)
    --title    Plot title (default: filename without extension)
    --out      Output PNG filename (default: dose_slice_zXX.png)
    --vmax     Colorbar max in keV/g per history (default: auto)

Examples:
    python plot_dose_slice.py tallySpatialDoseDistrib-3D.dat
    python plot_dose_slice.py tallySpatialDoseDistrib-3D.dat --zslice 26 --title "Lead glass 2mm"
    python plot_dose_slice.py tallySpatialDoseDistrib-3D.dat --title "PMMA 5mm" --vmax 150
"""

import argparse
import os
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.colors as mcolors

# ------------------------------------------------------------------ #
#  Parse arguments                                                     #
# ------------------------------------------------------------------ #
parser = argparse.ArgumentParser(description='Plot XY dose slice from penEasy 3D dat file.')
parser.add_argument('dat_file',         type=str, help='Path to tallySpatialDoseDistrib-3D.dat')
parser.add_argument('--zslice',         type=int, default=25,   help='Z-bin index (1-indexed)')
parser.add_argument('--title',          type=str, default=None, help='Plot title')
parser.add_argument('--out',            type=str, default=None, help='Output PNG path')
parser.add_argument('--vmax',           type=float, default=None, help='Colorbar max (keV/g/hist)')
args = parser.parse_args()

# ------------------------------------------------------------------ #
#  Read header to get grid info                                        #
# ------------------------------------------------------------------ #
nx = ny = nz = None
xmin = ymin = zmin = None
dx = dy = dz = None

with open(args.dat_file, 'r') as f:
    for line in f:
        line = line.strip()
        if 'No. of bins in x,y,z' in line:
            next_line = f.readline().strip().lstrip('#').split()
            nx, ny, nz = int(next_line[0]), int(next_line[1]), int(next_line[2])
        if 'Min values for x,y,z' in line:
            next_line = f.readline().strip().lstrip('#').split()
            xmin, ymin, zmin = float(next_line[0]), float(next_line[1]), float(next_line[2])
        if 'Bin widths for x,y,z' in line:
            next_line = f.readline().strip().lstrip('#').split()
            dx, dy, dz = float(next_line[0]), float(next_line[1]), float(next_line[2])
        if nx and xmin is not None and dx:
            break

print(f"Grid: nx={nx}, ny={ny}, nz={nz}")
print(f"x: [{xmin:.3f}, {xmin+nx*dx:.3f}] cm,  bin={dx:.3f} cm")
print(f"y: [{ymin:.3f}, {ymin+ny*dy:.3f}] cm,  bin={dy:.3f} cm")
print(f"z: [{zmin:.3f}, {zmin+nz*dz:.3f}] cm,  bin={dz:.3f} cm")

z_low    = zmin + (args.zslice - 1) * dz
z_mid    = z_low + dz / 2.0
print(f"\nSelecting z-slice {args.zslice}: zLow={z_low:.4f} cm, zMid={z_mid:.4f} cm")

# ------------------------------------------------------------------ #
#  Read data (skip # comment lines)                                    #
# ------------------------------------------------------------------ #
print("Reading data file...")
df = pd.read_csv(
    args.dat_file,
    comment='#',
    sep=r'\s+',
    header=None,
    names=['xi', 'xlow', 'xmid', 'yi', 'ylow', 'ymid', 'zi', 'zlow', 'zmid', 'dose', 'sigma2'],
    engine='python'
)

# Filter z-slice
slice_df = df[df['zi'] == args.zslice].copy()
print(f"Found {len(slice_df)} rows for z-slice {args.zslice} (expected {nx*ny})")

# ------------------------------------------------------------------ #
#  Build 2D dose matrix: shape (ny, nx)                               #
# ------------------------------------------------------------------ #
dose_matrix = np.zeros((ny, nx))

for _, row in slice_df.iterrows():
    ix = int(row['xi']) - 1   # 0-indexed
    iy = int(row['yi']) - 1
    dose_matrix[iy, ix] = row['dose'] / 1000.0   # eV/g -> keV/g

# Axis coordinates (bin mid-points)
x_coords = xmin + (np.arange(nx) + 0.5) * dx
y_coords = ymin + (np.arange(ny) + 0.5) * dy

# ------------------------------------------------------------------ #
#  Plot                                                                #
# ------------------------------------------------------------------ #
fig, ax = plt.subplots(figsize=(10, 6))

vmax = args.vmax if args.vmax else np.percentile(dose_matrix[dose_matrix > 0], 99)
vmin = 0

# 1. Maschera i valori pari a zero (o vicinissimi a zero)
import numpy as np
dose_matrix_masked = np.ma.masked_where(dose_matrix <= 1e-6, dose_matrix)

# 2. Imposta il colore di sfondo degli assi (es. grigio chiaro, bianco, ecc.)
ax.set_facecolor('lightgray') # Puoi provare anche 'white' o 'gainsboro'

# 3. Disegna il grafico usando la matrice mascherata
im = ax.pcolormesh(
    x_coords, y_coords, dose_matrix_masked,
    cmap='inferno',
    vmin=vmin, vmax=vmax,
    shading='nearest'
)

cbar = fig.colorbar(im, ax=ax, pad=0.02)
cbar.set_label('Dose (keV/g per history)', fontsize=12)

ax.set_xlabel('x (cm)', fontsize=13)
ax.set_ylabel('y (cm)', fontsize=13)
ax.set_aspect('equal')

# Title
plot_title = args.title if args.title else os.path.splitext(os.path.basename(args.dat_file))[0]
ax.set_title(f'{plot_title}\n3D Dose Distribution — z-slice {args.zslice}  (z = {z_mid:.3f} cm)',
             fontsize=12, fontweight='bold')

# Annotation with z info
ax.text(0.99, 0.02, f'5 MeV electron beam  |  z = {z_mid:.3f} cm',
        transform=ax.transAxes, ha='right', va='bottom',
        fontsize=8.5, color='white', alpha=0.8)

plt.tight_layout()

# ------------------------------------------------------------------ #
#  Save                                                                #
# ------------------------------------------------------------------ #
if args.out:
    out_path = args.out
else:
    base = os.path.splitext(args.dat_file)[0]
    out_path = f"{base}_z{args.zslice:02d}.png"

plt.savefig(out_path, dpi=150, bbox_inches='tight')
print(f"\nSaved: {out_path}")
plt.show()

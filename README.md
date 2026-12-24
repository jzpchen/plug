# Vanity Faucet Hole Wire Plug (Side-Exit Flat-Top Cap)

3D-printable single-piece flat-top cap designed to cover a bathroom vanity faucet hole (`~35 mm` / `1-3/8"`) while cleanly routing an existing `~8.5 mm` cable bent along the countertop — **no unplugging or rethreading required**. Optimized for printing **face-down with zero supports** on a **Bambu Lab A1**.

| Top & Side-Exit Arch | Print Orientation (5 Detached Spring Leaves) | Internal 90° Wire Bend Cutaway |
| :---: | :---: | :---: |
| ![Installed arch](renders/side_cap_installed_arch.png) | ![Barrel up](renders/side_cap_barrel_up.png) | ![Cross section](renders/side_cap_section.png) |

## Files to Download

- **[`faucet_side_exit_cap.stl`](faucet_side_exit_cap.stl)** — **Main single-piece flat-top side-exit cap** (print this!).
- **[`faucet_side_exit_fit_test_ring.stl`](faucet_side_exit_fit_test_ring.stl)** — Fast (~8 min) slotted test ring to verify the 5-leaf snugness right over the existing wire before printing the full cap.
- **[`faucet_side_exit_cap.scad`](faucet_side_exit_cap.scad)** — Fully parametric OpenSCAD source file for adjusting tolerances (`hole_d`, `wire_slot_w`, `wire_arch_h`, `cap_d`, `cap_top_t`, `spring_od`).

## Key Dimensions

- **Vanity faucet hole (upper white bore):** `34.9 mm` nominal (`1-3/8"` standard; compliant springs absorb `~33.8 – 35.6 mm`)
- **Barrel depth:** `12.0 mm` (stays cleanly inside the smooth white bore, clearing the narrower `~27 mm` brown sub-top ledge underneath)
- **Cable OD:** `~8.5 mm` → side-exit arch is `10.4 mm` wide × `10.5 mm` tall (`~1 mm` uniform caulk/filler gap)
- **Cap exterior:** `Ø48.0 mm × 13.1 mm` tall above vanity (`2.6 mm` solid flat sealed roof, `1.5 mm × 45°` top bevel, `0.6 mm × 45°` bottom caulk chamfer)

## Bambu Lab A1 Print Settings (0.4 mm Nozzle)

- **Orientation:** **Face-down** (already pre-oriented in the STL — flat sealed top sits at `Z = 0` on the build plate).
- **Build plate:** Bambu Smooth PEI / High Temp Plate (smoothest top) or stock Textured PEI Plate (uniform satin matte).
- **Filament:** Matte White PETG (recommended for bathroom moisture & spring flex) or PLA Matte White.
- **Layer height:** `0.16 mm Optimal`
- **Wall generator:** `Arachne`
- **Wall loops:** `3`
- **Sparse infill:** `15–20% Gyroid`
- **Supports:** **Off** (all overhangs ≤ 45°)
- **Brim:** **Off** (keeps the beveled top edge pristine; wash PEI plate with dish soap first)

## Installation & Sealing

1. Wipe the vanity around the hole with isopropyl alcohol.
2. Lower the cap straight down over the bent wire (side arch aligned to the cable) and press firmly until flush.
3. Apply a neat bead of 100% silicone kitchen & bath caulk (white or clear) around the bottom perimeter cove and around the `~1 mm` gap at the wire exit arch.

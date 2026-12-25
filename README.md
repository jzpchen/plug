# Vanity Faucet Hole Wire Plug (Side-Exit Flat-Top Cap — v3)

3D-printable single-piece flat-top cap designed to cover a bathroom vanity faucet hole (`~35 mm` / `1-3/8"`) while cleanly routing an existing `~8.5 mm` cable bent along the countertop — **no unplugging or rethreading required**. Optimized for printing **face-down with zero supports** on a **Bambu Lab A1**.

| Extended 5 mm Flat Collar | High-Force Barrel Grip (Crush Ribs + Dual Barbs) | Side Profile of Retention Barbs |
| :---: | :---: | :---: |
| ![v3 collar](renders/v3_installed_collar_3q.png) | ![v3 barrel grip](renders/v3_barrel_grip_closeup.png) | ![v3 side barbs](renders/v3_barrel_side_barbs.png) |

## Files to Download

- **[`faucet_side_exit_cap.stl`](faucet_side_exit_cap.stl)** — **Main single-piece flat-top side-exit cap (v3)** (print this!).
- **[`faucet_side_exit_fit_test_ring.stl`](faucet_side_exit_fit_test_ring.stl)** — Fast (~8 min) slotted test ring with the identical v3 high-force barrel to test snugness right over the existing wire.
- **[`faucet_side_exit_cap.scad`](faucet_side_exit_cap.scad)** — Fully parametric OpenSCAD source file for adjusting tolerances (`hole_d`, `collar_ext`, `spring_crest_d`, `crush_rib_d`, `wire_slot_w`, `wire_arch_h`).

## What's New in v3

1. **Extended `5.0 mm` Flat-Faced Cable Collar (`53.0 mm × 48.0 mm`):** Smoothly blended teardrop-to-flat-nose profile with a `12.8 mm` dead-flat vertical exit face perpendicular to the cable — eliminates the curved-wall crescent gap and makes packing silicone/filler around the cord effortless.
2. **3-Layer High-Force, Zero-Wobble Retention:**
   - **5 Upper Anti-Tilt Crush-Rib Pads (`0 – 3.5 mm` deep):** Rigid `Ø34.0 mm` locating shoulders with triangular crush ribs peaking at `Ø35.1 mm` right under the vanity surface to lock out rocking/tilt.
   - **5 Heavy-Duty Detached XY Leaf Springs (`4.5 – 10.5 mm` deep):** `1.60 mm` thick (4 solid walls) blades with taller contact height (~3.8× clamping force vs v1) while flexing purely in the XY filament plane.
   - **Dual Asymmetric Grip Micro-Barbs (`Ø35.6 mm` valley / `Ø36.5 mm` crest):** Gentle `17°` push-in ramp paired with a steeper `39°` pull-out catch shoulder (still 100% support-free) that keys into the drilled marble bore wall.

## Key Dimensions

- **Vanity faucet hole (upper white bore):** `34.9 mm` nominal (`1-3/8"` standard)
- **Barrel depth:** `12.5 mm` (stays cleanly inside the smooth white bore, clearing the narrower `~27 mm` brown sub-top ledge underneath)
- **Cable OD:** `~8.5 mm` → side-exit arch is `10.4 mm` wide × `10.5 mm` tall (`~1 mm` uniform caulk/filler gap)
- **Cap exterior:** `48.0 mm` wide × `53.0 mm` long × `13.1 mm` tall above vanity (`2.6 mm` solid flat sealed roof, `1.5 mm × 45°` continuous top bevel, `0.6 mm × 45°` bottom caulk chamfer)

## Bambu Lab A1 Print Settings (0.4 mm Nozzle)

- **Orientation:** **Face-down** (already pre-oriented in the STL — flat sealed top sits at `Z = 0` on the build plate).
- **Build plate:** Bambu Smooth PEI / High Temp Plate (smoothest top) or stock Textured PEI Plate (uniform satin matte).
- **Filament:** Matte White/Grey PETG (recommended for bathroom moisture & spring flex) or PLA Matte.
- **Layer height:** `0.16 mm Optimal`
- **Wall generator:** `Arachne`
- **Wall loops:** **`4`** *(ensures the `1.60 mm` heavy-duty spring leaves print as solid walls)*
- **Sparse infill:** `15–20% Gyroid`
- **Seam position:** `Back` (tucks the Z-seam cleanly away from the main viewing angle)
- **Supports:** **Off** (all overhangs ≤ 45°)
- **Brim:** **Off** (keeps the beveled top edge pristine; wash PEI plate with dish soap first)

## Installation & Sealing

1. Wipe the vanity around the hole with isopropyl alcohol.
2. Lower the cap straight down over the bent wire (flat collar arch aligned to the cable) and press firmly with your thumb — you'll feel the conical nose center it, the dual barbed springs engage firmly, and the upper crush ribs seat it dead-steady against the vanity.
3. Apply a neat bead of 100% silicone kitchen & bath caulk around the bottom perimeter cove and flush across the flat collar exit face around the cable.

# Vanity Faucet Hole Wire Plug (Bambu Lab A1)

3D-printable single-piece flat-top cap (`Ø48 mm` + `5.0 mm` flat cable collar) designed to cover a bathroom vanity faucet hole (`~35 mm` / `1-3/8"`) while routing an existing `~8.5 mm` cable bent along the countertop — **no unplugging or rethreading required**, **zero supports** on a **Bambu Lab A1**.

> **Design Options & Tradeoffs:** See **[`LOCKING_OPTIONS.md`](LOCKING_OPTIONS.md)** for all **4 under-sink locking recommendations** with illustrated diagrams (plus the offline interactive visualizer in [`docs/locking_options_interactive.html`](docs/locking_options_interactive.html)).

## Recommended: Option #1 — C-Slotted Faucet Clamp (100% Mechanical Hold)

Clamps the vanity solidly between the flat-top cap above and an open 3-wing C-nut underneath (just like a real bathroom faucet), using coarse `3.6 mm` pitch `45°` 3D-printed threads — **zero metal hardware, zero supports, auto-fits `~14–40 mm` thick vanities**.

| Assembled Clamp | Print Plate (Face-Down, Zero Supports) | Thread & Wire Cutaway |
| :---: | :---: | :---: |
| ![Assembled clamp](renders/clamp_assembled_upright.png) | ![Print plate](renders/clamp_print_plate.png) | ![Thread section](renders/clamp_thread_section.png) |

### Files to Download (Option #1 — Threaded Clamp)
- **[`faucet_clamped_cap_plate.stl`](faucet_clamped_cap_plate.stl)** — **Both parts pre-arranged on one Bambu Lab A1 plate** (print this!).
- Separate STLs (if printing individually): [`faucet_clamped_cap_body.stl`](faucet_clamped_cap_body.stl) and [`faucet_clamped_cap_nut.stl`](faucet_clamped_cap_nut.stl).
- Parametric OpenSCAD source: [`faucet_clamped_cap.scad`](faucet_clamped_cap.scad).

### Bambu Studio Settings for Option #1 (0.4 mm Nozzle)
- **Orientation:** Already face-down / flat at `Z = 0`.
- **Layer height:** **`0.16 mm Optimal`** *(keeps the 45° coarse threads butter-smooth)*
- **Wall generator:** `Arachne`
- **Wall loops:** **`4`** *(makes the C-slotted threaded walls super strong)*
- **Sparse infill:** `20% Gyroid`
- **Seam position:** `Back`
- **Supports / Brim:** **Off** *(all threads, start ramps, and bevels are ≤ 45°)*

### How to Install Option #1 (Zero Unplugging)
1. Lower the cap straight down over the bent black cable so the cable sits inside the `5.0 mm` flat side arch and the C-slotted threaded shank drops through the `~Ø27 mm` sub-top hole. The 5 upper `Ø34.2 mm` centering ribs auto-center the cap in the `Ø35 mm` white marble bore.
2. From underneath the vanity, slip the **open C-wingnut** sideways around the black cable via its `10.2 mm` flared slot.
3. Spin the C-wingnut freely `360°` around the cable up the threads until clamped dead-tight against the underside of the vanity!
4. Run a neat bead of 100% kitchen & bath silicone around the base cove and across the flat cable collar exit face.

---

## Alternative: Friction-Fit Version (v3 — No Under-Sink Access Needed)

- **[`faucet_side_exit_cap.stl`](faucet_side_exit_cap.stl)** — Same `5.0 mm` flat-collar top with 5 upper crush-rib anti-tilt pads + 5 heavy-duty barbed detached XY leaf springs (`12.5 mm` barrel depth).
- **[`faucet_side_exit_fit_test_ring.stl`](faucet_side_exit_fit_test_ring.stl)** — Fast (~8 min) slotted test ring for the v3 friction barrel.
- Parametric source: [`faucet_side_exit_cap.scad`](faucet_side_exit_cap.scad).

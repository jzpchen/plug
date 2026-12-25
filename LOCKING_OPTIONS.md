# Under-Sink Locking Options (4 Recommendations)

When routing a stiff `~8.5 mm` cable through a bathroom vanity faucet hole (`Ø35 mm` cultured marble top over a narrower `~Ø27 mm` sub-top hole) **without unplugging or rethreading the wire**, friction-fit plugs can feel loose against cable pushback.

Here are the **4 under-sink mechanical locking approaches** we evaluated — all install in place around the existing wire.

> 💡 **Want the interactive animated version?** Download [`docs/locking_options_interactive.html`](docs/locking_options_interactive.html) and open it in any browser (works offline on desktop or phone) to animate each mechanism step-by-step.

---

## Quick Comparison

| Option | Locking Mechanism | Extra Hardware | Countertop Thickness Tolerance | Best For |
|---|---|---|---|---|
| **1. C-Slotted Threaded Shank + Open C-Wingnut** *(Chosen & Modeled)* | True faucet-style sandwich clamp (top cap + bottom nut) | **None** (100% 3D-printed) | **Any (~14–40 mm)** | 100% locked hold, zero hardware store trips, easy to remove later |
| **2. Horseshoe Plate + Single Offset Bolt** | Classic single-hole faucet kit (1 stud on non-wire side + U-plate) | 1× `M6` or `1/4"-20` bolt + wingnut | **Any** (pick bolt length) | Maximum steel clamping strength & widest open wire passage |
| **3. Expanding Wedge / Collet Plug** | Bottom screw pulls cone upward, spreading barrel jaws outward inside `Ø35 mm` bore | 1× bolt + nut | **Any** (nothing hangs below) | Ultra-clean underside or very thick/uneven sub-tops |
| **4. Quarter-Turn Bayonet Cam-Lock** | Slip C-washer over wire past ramped lugs and twist 90° | **None** (100% 3D-printed) | **Tight (±2 mm)** | Super fast 1-handed install when exact vanity thickness is known |

---

## Option 1: C-Slotted Threaded Shank + Open C-Wingnut *(Recommended — STL Ready)*

![Option 1 Diagram](docs/option1_cnut.svg)

- **How it works without unplugging the wire:** The cap's barrel extends downward as a C-slotted externally threaded shank (`Ø24.4 mm` OD, easily clearing the `~Ø27 mm` sub-top hole, with a `10.6 mm` wire slot). From underneath the vanity, you slip the **open 3-wing C-nut** sideways around the `~8.5 mm` wire via its `10.2 mm` flared slot. Because the wire sits safely in the center (`r ≤ 4.5 mm`) while the threads are on the outside (`r ≈ 12 mm`), **the C-nut spins freely 360° around the wire** until it clamps the vanity rock-solid between cap and nut.
- **3D-printing note:** Uses coarse `3.6 mm` pitch `45°` trapezoidal threads — prints 100% support-free on a Bambu Lab A1.
- **Ready-to-print files:** [`faucet_clamped_cap_plate.stl`](faucet_clamped_cap_plate.stl) · [`faucet_clamped_cap.scad`](faucet_clamped_cap.scad)

---

## Option 2: Faucet Horseshoe Plate + Single Offset Bolt

![Option 2 Diagram](docs/option2_horseshoe.svg)

- **How it works:** Mirrors how modern single-hole bathroom faucets mount. A single vertical `M6` or `1/4"-20` bolt (or printed `M10` stud) drops down on the side opposite the wire. Underneath, a U-shaped horseshoe backing plate slips around the wire and over the bolt, and one wingnut clamps everything tight against the sub-top.
- **Pros:** Steel clamping strength; leaves maximum unobstructed room for the wire.
- **Cons:** Requires 1 bolt + wingnut; slightly off-center clamping (balanced by upper centering ribs inside the `Ø35 mm` marble bore).

---

## Option 3: Expanding Wedge / Collet Plug

![Option 3 Diagram](docs/option3_wedge.svg)

- **How it works:** Like a bicycle stem quill or concrete expansion anchor — split barrel jaws sit inside the `Ø35 mm` white marble bore, and turning a bottom screw pulls a tapered wedge upward to force the jaws outward tightly against the bore wall.
- **Pros:** Nothing hangs below the vanity; works regardless of countertop thickness or uneven undersides.
- **Cons:** More moving parts and tighter tolerances; still relies on bore friction rather than a true sandwich clamp across the countertop.

---

## Option 4: Quarter-Turn Bayonet Cam-Lock

![Option 4 Diagram](docs/option4_bayonet.svg)

- **How it works:** Two ramped bayonet lugs hang below the sub-top. From underneath, you slip a C-slotted cam washer sideways over the wire, lift it past the lugs, and give it a single **90° twist** up the helical ramp to lock tight.
- **Pros:** Fastest tool-free, one-handed installation in cramped under-sink cabinets; 100% 3D-printed.
- **Cons:** Sensitive to exact marble + sub-top thickness (needs to be within ~2 mm to cam tightly).

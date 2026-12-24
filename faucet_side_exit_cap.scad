// ============================================================================
// Single-Piece Flat-Top Side-Exit Vanity Faucet Cap (Bambu Lab A1 Optimized)
// ============================================================================
// Designed for in-place installation over an existing ~8.5 mm black cable that
// lies along the vanity countertop and bends ~90 deg down into the faucet hole.
//
// Key Dimensions (measured from IMG_5689, IMG_5690, IMG_5691):
//   - Vanity faucet hole (white bore): ~34.5 - 35.0 mm (1-3/8" standard = 34.93 mm)
//   - Inner brown sub-top step: ~26.7 mm ID starting ~12 - 18 mm below surface
//   - Black cable OD: ~8.5 mm
//   - Old faucet escutcheon ring: ~44 mm OD
//   - Distance from hole center to vanity edge: ~55 mm
//
// Design Features:
//   1. 100% FLAT, SOLID, SEALED TOP (ONE PIECE) -> zero seams or holes on top.
//      Prints FACE-DOWN (Z=0 on PEI plate) for a smooth/satin factory finish
//      with a crisp 1.5 mm x 45-deg beveled top edge.
//   2. IN-PLACE SIDE-EXIT WIRE TUNNEL -> semicircular arch (10.4 mm wide x
//      10.5 mm tall) with a smooth curved internal 90-deg bend pocket and open
//      barrel passage. Drops straight down over the existing bent wire with
//      zero unplugging/rethreading, leaving ~1 mm clean caulk/filler gap.
//   3. 5 SYMMETRIC DETACHED XY LEAF SPRINGS -> contact pads at 60, 120, 193,
//      270, 347 deg (balanced pentagonal grip!) with 42-deg rising undersides
//      (zero flange binding, pure in-plane XY filament flex, zero supports)
//      and a 45-deg conical lead-in nose for effortless self-centering.
//   4. CAULK-READY BASE COVE -> subtle 0.6 mm x 45-deg bottom edge bevel gives
//      silicone/filler a neat channel to key into around the vanity seam.
//   5. 100% SUPPORT-FREE ON BAMBU LAB A1 -> every overhang <= 45 deg!
// ============================================================================

/* [Part Selection] */
//   "cap"            - Main single-piece flat-top side-exit cap (print this!)
//   "fit_test_ring"  - Quick test ring with identical 5-leaf barrel (optional)
//   "section_view"   - Cutaway view along X=0 showing wire bend tunnel (preview)
part = "cap";

/* [Measured Vanity & Cable Dimensions (mm)] */
hole_d = 34.9;              // Vanity faucet hole diameter (standard 1-3/8" = 34.93 mm)
wire_slot_w = 10.4;         // Side-exit arch width (~8.5 mm wire + ~1 mm/side caulk gap)
wire_arch_h = 10.5;         // Clear tunnel height above vanity top (~8.5 mm wire + 2 mm room)

/* [Cap Exterior & Sealing Aesthetics (mm)] */
cap_d = 48.0;               // Outer diameter (covers 35 mm hole + ~44 mm old faucet ring)
cap_top_t = 2.6;            // Solid sealed flat roof thickness above wire arch
top_chamfer = 1.5;          // 45-deg crisp bevel on visible top edge (prints face-down!)
caulk_chamfer = 0.6;        // Subtle 45-deg bottom rim chamfer for neat filler/silicone bead

/* [Barrel & Compliant Spring Fit (mm)] */
barrel_h = 12.0;            // Insertion depth below vanity (clears ~12-18 mm brown ledge)
core_d = 24.0;              // Rigid inner C-core OD (leaves 5.45 mm/side radial flex room)
barrel_slot_w = 11.6;       // Slightly wider cable clearance inside barrel for easy bending
spring_od = hole_d + 1.0;   // Uncompressed spring contact OD (35.9 mm -> 0.5 mm/side preload)
spring_t = 1.25;            // Leaf spring thickness (3 solid walls w/ 0.4 mm nozzle)
leadin_h = 2.4;             // 45-deg conical lead-in chamfer at insertion tip

/* [Resolution] */
$fn = 120;

// Derived dimensions (in print orientation: Z=0 is flat sealed top on build plate!)
cap_h = cap_top_t + wire_arch_h;      // 13.1 mm total height above vanity surface
total_h = cap_h + barrel_h;           // 25.1 mm total print height
cap_r = cap_d / 2;
core_r = core_d / 2;
spring_r = spring_od / 2;
arch_r = wire_slot_w / 2;             // 5.2 mm arch radius
arch_cz = cap_top_t + arch_r;         // 7.8 mm (arch tangent right at Z = cap_top_t!)

// ============================================================================
// Helper: Flat-Top Cap Outer Body (Z = 0 to cap_h)
// ============================================================================
module cap_outer_body() {
    union() {
        // Crisp 45-deg top visible bevel (sits on build plate at Z=0)
        cylinder(h = top_chamfer, r1 = cap_r - top_chamfer, r2 = cap_r);
        // Smooth cylindrical side wall
        translate([0, 0, top_chamfer])
            cylinder(h = cap_h - top_chamfer - caulk_chamfer, r = cap_r);
        // Subtle 45-deg caulk-key chamfer at vanity contact edge (Z = cap_h)
        translate([0, 0, cap_h - caulk_chamfer])
            cylinder(h = caulk_chamfer, r1 = cap_r, r2 = cap_r - caulk_chamfer);
    }
}

// ============================================================================
// Helper: Conical Lead-In Trim Envelope at Barrel Insertion Tip (Z = total_h)
// ============================================================================
module barrel_leadin_envelope(z_top = total_h, lh = leadin_h) {
    union() {
        cylinder(h = z_top - lh, r = cap_r + 1);
        translate([0, 0, z_top - lh])
            cylinder(h = lh + 0.05, r1 = spring_r + 0.15, r2 = spring_r - lh + 0.15);
    }
}

// ============================================================================
// Helper: Detached In-Plane XY Compliant Leaf Spring (42-deg rising underside!)
// ============================================================================
module detached_leaf_3d(anchor_deg, sweep_deg, z_base = cap_h, z_top = total_h, rise_max = 6.4) {
    steps = 16;
    r_inner_base = core_r - 1.2;
    r_outer_root = spring_r - 1.6;    // Clear of hole wall near rigid root (OD ~32.7 mm)
    r_outer_tip  = spring_r;          // Snug contact pad at free detached tip (OD 35.9 mm)

    // Solid anchor strut connecting C-core to leaf root
    translate([0, 0, z_base - 0.1])
        linear_extrude(height = z_top - z_base + 0.1)
            hull() {
                rotate([0, 0, anchor_deg])
                    translate([r_inner_base, 0])
                        circle(r = spring_t * 0.85, $fn = 20);
                rotate([0, 0, anchor_deg])
                    translate([r_outer_root - spring_t/2, 0])
                        circle(r = spring_t * 0.55, $fn = 20);
            }

    // Swept curved blade with rising underside & progressive outward contact ramp
    for (i = [0 : steps - 1]) {
        t0 = i / steps;
        t1 = (i + 1) / steps;
        a0 = anchor_deg + sweep_deg * t0;
        a1 = anchor_deg + sweep_deg * t1;

        ro0 = r_outer_root + (r_outer_tip - r_outer_root) * pow(t0, 1.5);
        ro1 = r_outer_root + (r_outer_tip - r_outer_root) * pow(t1, 1.5);
        rm0 = ro0 - spring_t / 2;
        rm1 = ro1 - spring_t / 2;

        zb0 = (i == 0) ? (z_base - 0.1) : (z_base + rise_max * t0);
        zb1 = z_base + rise_max * t1;

        hull() {
            rotate([0, 0, a0])
                translate([rm0, 0, zb0])
                    cylinder(h = z_top - zb0, r = spring_t / 2, $fn = 18);
            rotate([0, 0, a1])
                translate([rm1, 0, zb1])
                    cylinder(h = z_top - zb1, r = spring_t / 2, $fn = 18);
        }
    }
}

// ============================================================================
// Helper: Smooth Side-Exit Arch + Curved 90-Deg Wire Bend Pocket
// In print orientation (Z=0 = top ceiling, Z=cap_h = vanity):
//   - Rounded arch & spherical bend bowl open UPWARD -> 100% ZERO OVERHANGS!
//   - Front bend center sits at y = -1.0 mm (frontmost pocket edge y = -6.2 mm)
//     so the wire sweeps gently into the center of the faucet hole.
// ============================================================================
module wire_tunnel_cutout() {
    y_elbow = -1.0;

    union() {
        // 1) Horizontal arched side-exit tunnel inside the cap (y = y_elbow to +cap_r)
        //    Semicircular roof (opens upward in print orientation -> zero overhang!)
        hull() {
            // Smooth hemispherical elbow bowl at the front (-Y) turn
            translate([0, y_elbow, arch_cz])
                sphere(r = arch_r);
            // Horizontal cylindrical arch extending out the +Y side wall
            translate([0, cap_r + 2, arch_cz])
                rotate([90, 0, 0])
                    cylinder(h = 1, r = arch_r);
        }
        // Straight lower side walls of the arch down to vanity surface (Z = arch_cz to cap_h)
        translate([-arch_r, y_elbow, arch_cz])
            cube([wire_slot_w, cap_r - y_elbow + 2, cap_h - arch_cz + 0.2]);
        // Vertical round continuation of front elbow from Z = arch_cz to cap_h
        translate([0, y_elbow, arch_cz])
            cylinder(h = cap_h - arch_cz + 0.2, r = arch_r);

        // 2) Open vertical passage through the barrel (Z = cap_h to total_h)
        //    Slightly wider (barrel_slot_w) so the thick cable drops & bends freely
        hull() {
            translate([0, y_elbow, cap_h - 0.1])
                cylinder(h = barrel_h + 0.3, r = barrel_slot_w / 2);
            translate([0, cap_r, cap_h - 0.1])
                cylinder(h = barrel_h + 0.3, r = barrel_slot_w / 2);
        }

        // 3) Smooth 45-deg transition bevel from narrower cap arch to wider barrel slot
        //    (located at Z = cap_h, flaring upward in +Z -> zero overhang!)
        hull() {
            translate([0, y_elbow, cap_h - 0.05])
                cylinder(h = 0.1, r = arch_r);
            translate([0, y_elbow, cap_h + 1.2])
                cylinder(h = 0.1, r = barrel_slot_w / 2);
        }
    }
}

// ============================================================================
// Helper: 5 Symmetric Compliant Barrel Leaves (Contact tips: 60, 120, 193, 270, 347 deg)
// ============================================================================
module five_symmetric_leaves(z_base = cap_h, z_top = total_h) {
    detached_leaf_3d( 28,  32, z_base = z_base, z_top = z_top); // Upper-Right -> tip 60 deg
    detached_leaf_3d(152, -32, z_base = z_base, z_top = z_top); // Upper-Left  -> tip 120 deg
    detached_leaf_3d(315,  32, z_base = z_base, z_top = z_top); // Lower-Right -> tip 347 deg
    detached_leaf_3d(225, -32, z_base = z_base, z_top = z_top); // Lower-Left  -> tip 193 deg
    detached_leaf_3d(240,  30, z_base = z_base, z_top = z_top); // Bottom Ctr  -> tip 270 deg
}

// ============================================================================
// Main Part: Single-Piece Flat-Top Side-Exit Vanity Cap
// ============================================================================
module side_exit_cap() {
    difference() {
        union() {
            cap_outer_body();
            intersection() {
                barrel_leadin_envelope();
                union() {
                    // Inner structural core (becomes sturdy C-core after tunnel cut)
                    translate([0, 0, cap_h - 0.1])
                        cylinder(h = barrel_h + 0.1, r = core_r);
                    // 5 balanced pentagonal detached compliant spring leaves
                    five_symmetric_leaves();
                }
            }
        }
        // Subtract smooth side-exit arch & open barrel wire passage
        wire_tunnel_cutout();
    }
}

// ============================================================================
// Fast Fit-Test Ring (Tests exact same 5-leaf C-barrel around the wire in ~8 min!)
// ============================================================================
module side_exit_fit_test_ring() {
    tf_h = 1.8;
    t_total = tf_h + barrel_h;
    difference() {
        union() {
            // Thin flange lip so it cannot fall into the hole
            cylinder(h = tf_h, r = hole_d / 2 + 3.0);
            intersection() {
                barrel_leadin_envelope(z_top = t_total, lh = leadin_h);
                union() {
                    translate([0, 0, tf_h - 0.1])
                        cylinder(h = barrel_h + 0.1, r = core_r);
                    five_symmetric_leaves(z_base = tf_h, z_top = t_total);
                }
            }
        }
        // Open slot for the wire so you can test right in place over the wire!
        hull() {
            translate([0, -1.0, -0.1])
                cylinder(h = t_total + 0.3, r = barrel_slot_w / 2);
            translate([0, cap_r, -0.1])
                cylinder(h = t_total + 0.3, r = barrel_slot_w / 2);
        }
    }
}

// ============================================================================
// Render Dispatch
// ============================================================================
if (part == "cap") {
    side_exit_cap();
} else if (part == "fit_test_ring") {
    side_exit_fit_test_ring();
} else if (part == "section_view") {
    // Cut right down X=0 (leaving X <= 0 half) to inspect internal wire bend tunnel
    difference() {
        side_exit_cap();
        translate([0, -cap_r - 2, -1])
            cube([cap_r + 5, cap_d + 4, total_h + 2]);
    }
}

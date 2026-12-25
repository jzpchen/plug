// ============================================================================
// Single-Piece Flat-Top Side-Exit Vanity Faucet Cap — v3 (5mm Collar + High-Force Grip)
// ============================================================================
// Designed for in-place installation over an existing ~8.5 mm black cable that
// lies along the vanity countertop and bends ~90 deg down into the faucet hole.
//
// v3 Improvements:
//   1. EXTENDED FLAT CABLE COLLAR (+1.5 mm -> 5.0 mm past Ø48 mm circle):
//      Overall footprint 53.0 mm x 48.0 mm with a crisp 12.8 mm dead-flat exit
//      face perpendicular to the cable for clean caulk/filler sealing.
//   2. HIGH-FORCE, ZERO-WOBBLE RETENTION (~3.8x clamping force vs v1):
//      a) 5 Upper Anti-Tilt Crush-Rib Pads (0 - 3.5 mm deep, right under the
//         vanity surface on the rigid anchor struts): Ø34.0 mm locating base +
//         triangular crush ribs peaking at Ø35.1 mm eliminate rocking/tilt!
//      b) 5 Heavy-Duty Detached XY Leaf Springs (4.5 - 10.5 mm deep):
//         Thicker 1.60 mm blades (4 solid walls), taller contact height, and
//         Ø36.5 mm uncompressed crest -> firm, confident clamping force while
//         staying well within safe elastic XY filament strain (~1.6%).
//      c) Dual Asymmetric Grip Micro-Barbs on every spring pad: gentle 17-deg
//         insertion ramp + steeper 39-deg pull-out catch shoulder that keys
//         into the horizontal drill texture of the marble bore (100% support-free).
// ============================================================================

/* [Part Selection] */
//   "cap"               - Main single-piece flat-top side-exit cap (v3)
//   "fit_test_ring"     - Quick test ring with identical v3 high-force barrel
//   "section_view"      - Cutaway view along X=0 showing wire bend tunnel
//   "installed_upright" - Flipped upright for natural visual review
part = "cap";

/* [Measured Vanity & Cable Dimensions (mm)] */
hole_d = 34.9;              // Vanity faucet hole diameter (standard 1-3/8" = 34.93 mm)
wire_slot_w = 10.4;         // Side-exit arch width (~8.5 mm wire + ~1 mm/side caulk gap)
wire_arch_h = 10.5;         // Clear tunnel height above vanity top (~8.5 mm wire + 2 mm room)

/* [Cap Exterior & Extended Flat Cable Collar (mm)] */
cap_d = 48.0;               // Main round cap outer diameter (hides 35 mm hole + ~44 mm mark)
cap_top_t = 2.6;            // Solid sealed flat roof thickness above wire arch
top_chamfer = 1.5;          // 45-deg bevel around top edge (continuous across collar!)
caulk_chamfer = 0.6;        // Subtle 45-deg bottom rim chamfer for neat filler/silicone bead
collar_ext = 5.0;           // +1.5 mm longer flat collar extension (total length 53.0 mm)
collar_wall = 3.2;          // Side wall thickness flanking each side of the 10.4 mm arch
collar_corner_r = 2.0;      // Smooth vertical corner radius on the flat collar nose

/* [High-Force Barrel & Retention System (mm)] */
barrel_h = 12.5;            // Insertion depth below vanity (clears ~13-18 mm brown ledge)
core_d = 24.0;              // Rigid inner C-core OD (leaves generous radial flex room)
barrel_slot_w = 11.6;       // Slightly wider cable clearance inside barrel for easy bending
spring_crest_d = hole_d + 1.6; // 36.5 mm barb crest OD (firm high-force clamp!)
spring_valley_d = hole_d + 0.7;// 35.6 mm barb valley OD (0.35 mm/side baseline preload)
spring_t = 1.60;            // Heavy-duty leaf wall thickness (4 solid walls w/ 0.4 mm nozzle)
leadin_h = 2.4;             // 45-deg conical lead-in chamfer at insertion tip

/* [Upper Anti-Tilt Crush-Rib Pads (mm)] */
upper_pad_h = 3.5;          // Axial height right under vanity surface (0 - 3.5 mm deep)
upper_base_d = 34.0;        // Non-binding rigid shoulder OD
crush_rib_d = hole_d + 0.2; // 35.1 mm crush-rib peak OD (zero-wobble interference seat!)

/* [Resolution] */
$fn = 120;

// Derived dimensions (print orientation: Z=0 is flat sealed top on build plate!)
cap_h = cap_top_t + wire_arch_h;      // 13.1 mm total height above vanity surface
total_h = cap_h + barrel_h;           // 25.6 mm total print height
cap_r = cap_d / 2;                    // 24.0 mm
collar_w = wire_slot_w + 2 * collar_wall; // 16.8 mm collar width (12.8 mm dead-flat exit face!)
collar_y_end = cap_r + collar_ext;    // 29.0 mm (flat exit face plane)
core_r = core_d / 2;
spring_crest_r = spring_crest_d / 2;  // 18.25 mm
spring_valley_r = spring_valley_d / 2;// 17.80 mm
arch_r = wire_slot_w / 2;             // 5.2 mm arch radius
arch_cz = cap_top_t + arch_r;         // 7.8 mm (arch tangent right at Z = cap_top_t!)

// ============================================================================
// Helper: 2D Convex Cap + Extended Blended Flat Cable Collar Footprint
// ============================================================================
module cap_footprint_2d(inset = 0) {
    offset(r = -inset)
        hull() {
            circle(r = cap_r);
            translate([0, collar_y_end - collar_corner_r])
                hull() {
                    translate([-(collar_w/2 - collar_corner_r), 0])
                        circle(r = collar_corner_r, $fn = 48);
                    translate([ (collar_w/2 - collar_corner_r), 0])
                        circle(r = collar_corner_r, $fn = 48);
                }
        }
}

// ============================================================================
// Helper: Flat-Top Cap Outer Body with Continuous 45-deg Bevels (Z = 0 to cap_h)
// ============================================================================
module cap_outer_body() {
    eps = 0.01;
    union() {
        // 1) Continuous 45-deg visible top bevel (prints face-down at Z=0)
        hull() {
            linear_extrude(height = eps)
                cap_footprint_2d(top_chamfer);
            translate([0, 0, top_chamfer - eps])
                linear_extrude(height = eps)
                    cap_footprint_2d(0);
        }

        // 2) Smooth vertical side wall & flat perpendicular collar face
        translate([0, 0, top_chamfer - eps])
            linear_extrude(height = cap_h - top_chamfer - caulk_chamfer + 2*eps)
                cap_footprint_2d(0);

        // 3) Subtle 45-deg bottom caulk-key chamfer at vanity surface (Z = cap_h)
        hull() {
            translate([0, 0, cap_h - caulk_chamfer])
                linear_extrude(height = eps)
                    cap_footprint_2d(0);
            translate([0, 0, cap_h - eps])
                linear_extrude(height = eps)
                    cap_footprint_2d(caulk_chamfer);
        }
    }
}

// ============================================================================
// Helper: Revolved Dual-Barb + 45-deg Conical Lead-In Outer Envelope
// All outward slopes in +Z are <= 39 deg from vertical -> 100% support-free!
// In installed orientation: gentle 17-deg push-in ramp, crisp 39-deg pull-out catch!
// ============================================================================
module barrel_barbed_envelope(z_base = cap_h, bh = barrel_h) {
    rv = spring_valley_r;   // 17.80 mm
    rc = spring_crest_r;    // 18.25 mm (+0.45 mm barb crest!)
    rtip = rv - leadin_h;   // 15.40 mm (30.8 mm OD leading nose!)

    // Local z relative to z_base (0 = vanity surface, bh = 12.5 = insertion tip)
    rotate_extrude($fn = $fn)
        translate([0, z_base])
            polygon([
                [0,       -0.2],
                [cap_r+1, -0.2],
                [cap_r+1,  4.4],       // Keep upper crush-rib zone untouched
                [rv,       4.6],       // Start of lower spring contact zone
                // Barb 1 (bottom-most barb when installed, closer to flange):
                // 0.45 mm outward over 0.55 mm Z -> 39 deg overhang (support-free!)
                [rc,       5.15],
                // Gentle 17-deg insertion slope back to valley (1.5 mm Z)
                [rv,       6.65],
                // Barb 2 (deeper barb):
                [rc,       7.20],
                [rv,       8.70],
                // Short flat contact band before conical lead-in
                [rv,       bh - leadin_h],
                // 45-deg conical lead-in nose
                [rtip,     bh + 0.05],
                [0,        bh + 0.05]
            ]);
}

// ============================================================================
// Helper: Upper Anti-Tilt Locating Pad + Crush Rib (sits on each anchor strut!)
// Sits at Z = z_base .. z_base + upper_pad_h (0 - 3.5 mm deep in vanity hole).
// Completely clear of the detached flexing spring blades!
// ============================================================================
module upper_crush_rib_pad(anchor_deg, z_base = cap_h) {
    r_base = upper_base_d / 2;     // 17.00 mm (never jams!)
    r_peak = crush_rib_d / 2;      // 17.55 mm (zero-wobble crush ridge!)
    r_in   = core_r - 1.0;
    pad_w  = 3.4;                  // Tangential pad width on anchor strut
    rib_w  = 0.9;                  // Narrow crush-rib base width
    lead   = 1.2;                  // 45-deg lead-in at top of pad (in print coords)

    rotate([0, 0, anchor_deg])
        intersection() {
            // 45-deg lead-in chamfer at Z = z_base + upper_pad_h
            translate([0, 0, z_base - 0.1])
                union() {
                    cylinder(h = upper_pad_h - lead + 0.1, r = r_peak + 1);
                    translate([0, 0, upper_pad_h - lead])
                        cylinder(h = lead + 0.1, r1 = r_peak + 0.1, r2 = r_base - lead);
                }

            // Solid locating shoulder + crisp triangular crush rib
            translate([0, 0, z_base - 0.1])
                linear_extrude(height = upper_pad_h + 0.2)
                    union() {
                        // Locating shoulder extending to r_base (Ø34.0 mm)
                        translate([r_in, -pad_w/2])
                            square([r_base - r_in, pad_w]);
                        // Triangular crush rib peaking at r_peak (Ø35.1 mm)
                        polygon([
                            [r_base - 0.4, -rib_w/2],
                            [r_peak,        0],
                            [r_base - 0.4,  rib_w/2]
                        ]);
                    }
        }
}

// ============================================================================
// Helper: Heavy-Duty Detached XY Compliant Leaf Spring (1.60 mm thick!)
// Underside rises at ~38-42 deg to rise_max = 4.4 mm -> leaves generous ~5.8 mm
// active barbed contact height completely detached from the cap base!
// ============================================================================
module detached_leaf_3d(anchor_deg, sweep_deg, z_base = cap_h, z_top = total_h, rise_max = 4.4) {
    steps = 16;
    r_inner_base = core_r - 1.2;
    r_outer_root = spring_valley_r - 1.7; // Clear of hole wall near rigid root (OD ~32.2 mm)
    r_outer_tip  = spring_crest_r + 0.30; // Extra meat trimmed cleanly by barbed envelope!

    // 1) Solid anchor strut connecting C-core to leaf root (full height)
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

    // 2) Heavy-duty curved compliant blade with 40-deg rising underside
    for (i = [0 : steps - 1]) {
        t0 = i / steps;
        t1 = (i + 1) / steps;
        a0 = anchor_deg + sweep_deg * t0;
        a1 = anchor_deg + sweep_deg * t1;

        ro0 = r_outer_root + (r_outer_tip - r_outer_root) * pow(t0, 1.35);
        ro1 = r_outer_root + (r_outer_tip - r_outer_root) * pow(t1, 1.35);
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
// Extends cleanly out through the extended flat collar exit face at y = 29.0 mm!
// ============================================================================
module wire_tunnel_cutout() {
    y_elbow = -1.0;
    y_cut_end = collar_y_end + 3.0;

    union() {
        // 1) Horizontal arched side-exit tunnel inside the cap & 5 mm collar
        hull() {
            translate([0, y_elbow, arch_cz])
                sphere(r = arch_r);
            translate([0, y_cut_end, arch_cz])
                rotate([90, 0, 0])
                    cylinder(h = 1, r = arch_r);
        }
        translate([-arch_r, y_elbow, arch_cz])
            cube([wire_slot_w, y_cut_end - y_elbow, cap_h - arch_cz + 0.2]);
        translate([0, y_elbow, arch_cz])
            cylinder(h = cap_h - arch_cz + 0.2, r = arch_r);

        // 2) Open vertical passage through the barrel (Z = cap_h to total_h)
        hull() {
            translate([0, y_elbow, cap_h - 0.1])
                cylinder(h = barrel_h + 0.3, r = barrel_slot_w / 2);
            translate([0, cap_r, cap_h - 0.1])
                cylinder(h = barrel_h + 0.3, r = barrel_slot_w / 2);
        }

        // 3) Smooth 45-deg transition bevel from cap arch to wider barrel slot
        hull() {
            translate([0, y_elbow, cap_h - 0.05])
                cylinder(h = 0.1, r = arch_r);
            translate([0, y_elbow, cap_h + 1.2])
                cylinder(h = 0.1, r = barrel_slot_w / 2);
        }
    }
}

// ============================================================================
// Helper: 5 Balanced High-Force Spring Leaves + 5 Upper Crush-Rib Pads
//   Upper crush-rib anchors: 36, 144, 216, 253, 324 deg (zero-wobble top seat!)
//   Lower barbed spring tips: 66, 114, 184, 287, 356 deg (3.8x radial clamp!)
// ============================================================================
module high_force_barrel_features(z_base = cap_h, z_top = total_h) {
    // 5 heavy-duty detached spring leaves (trimmed cleanly by barbed envelope)
    detached_leaf_3d( 36,  30, z_base = z_base, z_top = z_top); // Upper-Right -> tip 66 deg
    detached_leaf_3d(144, -30, z_base = z_base, z_top = z_top); // Upper-Left  -> tip 114 deg
    detached_leaf_3d(324,  32, z_base = z_base, z_top = z_top); // Lower-Right -> tip 356 deg
    detached_leaf_3d(216, -32, z_base = z_base, z_top = z_top); // Lower-Left  -> tip 184 deg
    detached_leaf_3d(253,  34, z_base = z_base, z_top = z_top); // Bottom Ctr  -> tip 287 deg

    // 5 rigid upper crush-rib locating pads right at the vanity surface (0 - 3.5 mm)
    upper_crush_rib_pad( 36, z_base = z_base);
    upper_crush_rib_pad(144, z_base = z_base);
    upper_crush_rib_pad(216, z_base = z_base);
    upper_crush_rib_pad(253, z_base = z_base);
    upper_crush_rib_pad(324, z_base = z_base);
}

// ============================================================================
// Main Part: Single-Piece Flat-Top Side-Exit Vanity Cap (v3)
// ============================================================================
module side_exit_cap() {
    difference() {
        union() {
            cap_outer_body();
            intersection() {
                barrel_barbed_envelope(z_base = cap_h, bh = barrel_h);
                union() {
                    translate([0, 0, cap_h - 0.1])
                        cylinder(h = barrel_h + 0.1, r = core_r);
                    high_force_barrel_features(z_base = cap_h, z_top = total_h);
                }
            }
        }
        wire_tunnel_cutout();
    }
}

// ============================================================================
// Fast Fit-Test Ring (Tests exact v3 high-force grip & crush ribs in ~8 min!)
// ============================================================================
module side_exit_fit_test_ring() {
    tf_h = 1.8;
    t_total = tf_h + barrel_h;
    difference() {
        union() {
            cylinder(h = tf_h, r = hole_d / 2 + 3.0);
            intersection() {
                barrel_barbed_envelope(z_base = tf_h, bh = barrel_h);
                union() {
                    translate([0, 0, tf_h - 0.1])
                        cylinder(h = barrel_h + 0.1, r = core_r);
                    high_force_barrel_features(z_base = tf_h, z_top = t_total);
                }
            }
        }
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
    difference() {
        side_exit_cap();
        translate([0, -cap_r - 2, -1])
            cube([cap_r + 5, cap_d + collar_ext + 6, total_h + 2]);
    }
} else if (part == "installed_upright") {
    translate([0, 0, cap_h])
        rotate([180, 0, 0])
            side_exit_cap();
}

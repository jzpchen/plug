// ============================================================================
// Single-Piece Flat-Top Side-Exit Vanity Cap + C-Slotted Faucet Clamp (Option #1)
// ============================================================================
// 100% 3D-printable on Bambu Lab A1 (ZERO supports, ZERO metal hardware!)
// Installs completely in-place around an existing ~8.5 mm bent black wire
// without unplugging or rethreading!
//
// How It Works:
//   1. TOP CAP + C-SLOTTED THREADED SHANK:
//      - Approved v3 exterior: Ø48 mm flat sealed top + 5.0 mm blended flat
//        cable collar (53.0 x 48.0 mm, 12.8 mm dead-flat exit face perpendicular
//        to the wire, 1.5 mm x 45-deg top bevel, 0.6 mm bottom caulk chamfer).
//      - 5 upper self-centering ribs (Ø34.2 mm OD, 0 - 5.5 mm deep, tapering
//        45-deg inward to the shank) auto-center the cap in the Ø34.9 mm white
//        marble bore while clearing the narrower ~Ø26.7 mm brown sub-top below.
//      - Sturdy C-slotted externally threaded shank (Ø24.4 mm major OD, 4.9 mm
//        solid wall thickness, 10.6 mm side wire slot, 46 mm length below vanity)
//        passes cleanly through the ~Ø26.7 mm brown sub-top opening and fits
//        any countertop + sub-top thickness from ~14 mm up to ~40 mm!
//   2. OPEN C-SLOTTED CLAMPING WINGNUT (underneath vanity):
//      - Slips sideways over the ~8.5 mm black wire via its 10.2 mm radial slot.
//      - Once the wire sits inside the Ø22.4 mm open center bore, the C-nut
//        spins freely 360° for unlimited full turns right around the wire!
//      - Coarse 3.6 mm pitch 45° trapezoidal threads (0.35 mm radial / 0.25 mm
//        perpendicular flank clearance) print razor-clean with zero supports
//        and clamp the vanity solidly between cap and nut like a real faucet.
// ============================================================================

/* [Part Selection] */
//   "plate"             - Both parts pre-oriented flat on plate (ready to slice!)
//   "cap"               - Top cap + C-slotted threaded shank only
//   "nut"               - Open C-slotted clamping wingnut only
//   "assembled_upright" - Assembled upright preview (for visual inspection)
//   "section_assembled" - Cutaway showing exact thread clearance & wire path
part = "plate";

/* [Measured Vanity & Cable Dimensions (mm)] */
hole_d = 34.9;              // Upper white marble faucet bore (standard 1-3/8" = 34.93 mm)
wire_slot_w = 10.4;         // Side-exit arch width (~8.5 mm cable + ~1 mm/side caulk gap)
wire_arch_h = 10.5;         // Clear tunnel height above vanity top (~8.5 mm cable + 2 mm room)

/* [Cap Exterior & 5 mm Flat Cable Collar (mm) — Same as Approved v3] */
cap_d = 48.0;               // Main round cap OD (covers 35 mm hole + ~44 mm old faucet ring)
cap_top_t = 2.6;            // Solid sealed flat roof thickness above wire arch
top_chamfer = 1.5;          // Continuous 45-deg visible top bevel
caulk_chamfer = 0.6;        // Subtle 45-deg bottom caulk-key chamfer
collar_ext = 5.0;           // 5.0 mm flat cable collar extension (53.0 mm overall length)
collar_wall = 3.2;          // Side walls flanking the 10.4 mm arch (12.8 mm flat face)
collar_corner_r = 2.0;      // Smooth vertical corner radius on collar nose

/* [Upper Centering Ribs & C-Slotted Threaded Shank (mm)] */
center_rib_d = 34.2;        // Smooth slip-fit centering diameter inside Ø34.9 mm marble bore
center_rib_h = 5.5;         // Straight centering depth before 45-deg taper to shank
shank_len = 46.0;           // Total shank length below vanity (fits ~14 - 40 mm thick tops)
shank_id = 11.6;            // Generous wire bore inside shank (3.1 mm clearance over wire)
shank_slot_w = 10.6;        // Open side slot along shank (+Y) for in-place wire drop-over

/* [Coarse 45-Deg Trapezoidal Thread Parameters (mm)] */
thread_major_d = 24.4;      // Male outer OD (comfortably clears ~26.7 mm brown sub-top!)
thread_pitch = 3.6;         // Coarse plumbing pitch (fast spin, huge strength)
thread_depth = 1.35;        // Radial tooth height (45-deg flanks + 0.45 mm flats!)
thread_clear = 0.35;        // Radial clearance for nut (~0.25 mm flank gap -> Bambu A1 sweet spot!)
thread_segs = 64;           // Smooth circumferential resolution per revolution

/* [Under-Vanity Open C-Wingnut Parameters (mm)] */
nut_od = 44.0;              // Wide flat clamping ring spanning across ~27 mm sub-top opening
nut_h = 13.0;               // 3.6 full coarse thread turns -> massive clamping strength
nut_slot_w = 10.2;          // Radial wire pass-through slot (~8.5 mm wire slips right in!)
wing_reach = 28.5;          // Radius of 3 ergonomic finger wings (Ø57 mm grip span)
wing_w = 9.0;               // Comfortable rounded wing width

/* [Resolution] */
$fn = 120;

// Derived dimensions (in print orientation: Z=0 is flat sealed top of cap on build plate!)
cap_h = cap_top_t + wire_arch_h;      // 13.1 mm above vanity
total_h = cap_h + shank_len;          // 59.1 mm total cap print height
cap_r = cap_d / 2;                    // 24.0 mm
collar_w = wire_slot_w + 2 * collar_wall; // 16.8 mm
collar_y_end = cap_r + collar_ext;    // 29.0 mm
arch_r = wire_slot_w / 2;             // 5.2 mm
arch_cz = cap_top_t + arch_r;         // 7.8 mm
thread_r_crest = thread_major_d / 2;  // 12.20 mm
thread_r_root  = thread_r_crest - thread_depth; // 10.85 mm

// ============================================================================
// Watertight Helical 45-Deg Trapezoidal Thread Generator (Single Polyhedron!)
// Generates a solid cylinder with an external helical thread from z = 0 to h.
//   r_root:  thread root radius
//   r_crest: thread crest radius
//   pitch:   axial pitch (must be >= 2*(r_crest - r_root) + 0.4 for 45-deg flanks)
//   h:       total threaded cylinder height
//   segs:    angular segments per full 360-deg revolution
// ============================================================================
module trapezoid_thread_solid(r_root, r_crest, pitch, h, segs = 64) {
    depth = r_crest - r_root;
    // 45-deg symmetric trapezoid: flank_dz = depth, equal flat crest & root
    flat_dz = (pitch - 2 * depth) / 2;
    assert(flat_dz > 0.05, "Pitch too small for 45-deg thread depth");

    // Axial profile fractions within one pitch [0, 1):
    //   0: start of root flat
    //   1: end of root flat / start of lower 45-deg flank
    //   2: start of crest flat
    //   3: end of crest flat / start of upper 45-deg flank
    z_fracs = [
        0,
        flat_dz / pitch,
        (flat_dz + depth) / pitch,
        (2 * flat_dz + depth) / pitch
    ];
    radii = [r_root, r_root, r_crest, r_crest];

    // Generate extra turns above & below and cleanly clip to [0, h] via intersection()!
    extra_turns = 2;
    turns = ceil(h / pitch) + 2 * extra_turns;
    n_rings = turns * 4 + 1;   // 4 axial stations per turn along a continuous helical mesh?
    // Even simpler & 100% mathematically watertight:
    // Build a cylindrical grid of (ring = turn*4 + k, step = 0..segs-1) where z(ring, step)
    // advances helically with angle: z = z_base(ring) + pitch * (step / segs)!
    // Wait: at step = segs, z advances by +pitch = exact same point as (ring + 4, step = 0)!
    // So the mesh wraps seamlessly into ONE single closed helix cylinder with top & bottom caps!

    z_start = -extra_turns * pitch;

    // Points layout:
    //   For ring i in [0 .. turns*4], step j in [0 .. segs-1]:
    //     turn_idx = floor(i / 4), k = i % 4
    //     theta = j * 360 / segs
    //     z = z_start + (turn_idx + z_fracs[k] + j / segs) * pitch
    //     r = radii[k]
    // Plus 2 center pole points for closing bottom & top caps cleanly!
    n_pts_per_ring = segs;
    total_ring_pts = n_rings * n_pts_per_ring;

    pts = concat(
        [for (i = [0 : n_rings - 1])
            let(
                t_idx = floor(i / 4),
                k = i % 4,
                r = radii[k],
                z0 = z_start + (t_idx + z_fracs[k]) * pitch
            )
            for (j = [0 : segs - 1])
                let(
                    ang = j * 360 / segs,
                    z = z0 + (j / segs) * pitch
                )
                [r * cos(ang), r * sin(ang), z]
        ],
        // Bottom center cap pole (index = total_ring_pts)
        [[0, 0, z_start - pitch]],
        // Top center cap pole (index = total_ring_pts + 1)
        [[0, 0, z_start + (turns + 1) * pitch]]
    );

    bot_pole = total_ring_pts;
    top_pole = total_ring_pts + 1;

    function idx(i, j) = i * segs + j;

    // Side faces: connect (i, j) -> (i, j+1) -> (i+1, j+1) -> (i+1, j)
    // Wait: when j == segs - 1, wrapping to j = 0 jumps UP by 1 turn (+4 rings)!
    // Let's handle j = 0..segs-2 directly, and for j = segs-1 connect to (i + 4, 0) where i + 4 < n_rings!
    // Even cleaner & zero wrap-seam edge cases:
    // Use standard unrolled helical strips from i = 0 .. n_rings - 5 so ALL quads connect cleanly!
    // Let's verify: at j = segs - 1, next point along the SAME helix at angle 360 (= 0) is (i + 4, 0)!
    // Every single edge is shared by exactly 2 triangles! Let's close the 4-ring helical boundary
    // at bottom (i = 0..3) and top (i = n_rings-5..n_rings-1) cleanly to bot_pole and top_pole!

    side_faces = concat(
        // Interior quads for j = 0 .. segs - 2, i = 0 .. n_rings - 2
        [for (i = [0 : n_rings - 2], j = [0 : segs - 2])
            each [
                [idx(i, j), idx(i, j+1), idx(i+1, j+1)],
                [idx(i, j), idx(i+1, j+1), idx(i+1, j)]
            ]
        ],
        // Seam quads at j = segs - 1 connecting to (i + 4, 0) for i = 0 .. n_rings - 6
        [for (i = [0 : n_rings - 6])
            each [
                [idx(i, segs-1), idx(i+4, 0), idx(i+5, 0)],
                [idx(i, segs-1), idx(i+5, 0), idx(i+1, segs-1)]
            ]
        ]
    );

    // Bottom cap: trace the open bottom boundary loop in order:
    //   (0, 0) -> (0, 1) -> ... -> (0, segs-1) -> (4, 0) -> (3, 0) -> (2, 0) -> (1, 0) -> (0, 0)
    bot_loop = concat(
        [for (j = [0 : segs - 1]) idx(0, j)],
        [idx(4, 0), idx(3, 0), idx(2, 0), idx(1, 0)]
    );
    bot_faces = [for (m = [0 : len(bot_loop) - 1])
        [bot_pole, bot_loop[(m + 1) % len(bot_loop)], bot_loop[m]]
    ];

    // Top cap: trace the open top boundary loop in order:
    //   (n_rings-1, 0) -> (n_rings-1, 1) -> ... -> (n_rings-1, segs-1)
    //   -> (n_rings-2, segs-1) -> (n_rings-3, segs-1) -> (n_rings-4, segs-1) -> (n_rings-5, segs-1)
    //   -> (n_rings-1, 0)
    top_loop = concat(
        [for (j = [0 : segs - 1]) idx(n_rings - 1, j)],
        [idx(n_rings - 2, segs - 1), idx(n_rings - 3, segs - 1),
         idx(n_rings - 4, segs - 1), idx(n_rings - 5, segs - 1)]
    );
    top_faces = [for (m = [0 : len(top_loop) - 1])
        [top_pole, top_loop[m], top_loop[(m + 1) % len(top_loop)]]
    ];

    intersection() {
        polyhedron(points = pts, faces = concat(side_faces, bot_faces, top_faces), convexity = 10);
        cylinder(h = h, r = r_crest + 1, $fn = segs);
    }
}

// ============================================================================
// Helper: 2D Convex Cap + 5 mm Blended Flat Cable Collar Footprint (v3 approved)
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
// Helper: Flat-Top Cap Outer Body (Z = 0 to cap_h)
// ============================================================================
module cap_outer_body() {
    eps = 0.01;
    union() {
        hull() {
            linear_extrude(height = eps)
                cap_footprint_2d(top_chamfer);
            translate([0, 0, top_chamfer - eps])
                linear_extrude(height = eps)
                    cap_footprint_2d(0);
        }
        translate([0, 0, top_chamfer - eps])
            linear_extrude(height = cap_h - top_chamfer - caulk_chamfer + 2*eps)
                cap_footprint_2d(0);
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
// Helper: 5 Upper Self-Centering Ribs (Ø34.2 mm OD, 0-5.5 mm deep, 45° taper)
// Auto-centers the cap in the Ø34.9 mm white marble bore while staying well
// above the narrower ~Ø26.7 mm brown sub-top ledge!
// ============================================================================
module upper_centering_ribs() {
    r_cent = center_rib_d / 2;   // 17.10 mm
    taper_h = r_cent - thread_r_root + 0.5; // ~6.75 mm -> smooth 45-deg taper into shank!
    rib_w = 4.2;

    intersection() {
        // Outer conical envelope: straight up to center_rib_h, then 45-deg inward ramp
        translate([0, 0, cap_h - 0.1])
            union() {
                cylinder(h = center_rib_h + 0.1, r = r_cent);
                translate([0, 0, center_rib_h])
                    cylinder(h = taper_h, r1 = r_cent, r2 = thread_r_root - 0.5);
            }
        // 5 radially symmetric locating fins (clear of +Y wire slot!)
        translate([0, 0, cap_h - 0.1])
            linear_extrude(height = center_rib_h + taper_h + 0.2)
                for (ang = [36, 144, 210, 270, 330]) {
                    rotate([0, 0, ang])
                        translate([shank_id/2, -rib_w/2])
                            square([r_cent - shank_id/2 + 1, rib_w]);
                }
    }
}

// ============================================================================
// Helper: Wire Tunnel & Open Shank Slot Cutout (Zero Overhangs!)
// ============================================================================
module wire_passage_cutout() {
    y_elbow = 0.0;
    y_cut_end = collar_y_end + 3.0;

    union() {
        // 1) Horizontal arched side-exit tunnel inside cap & 5 mm collar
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

        // 2) Full-length central wire bore through threaded shank
        translate([0, 0, cap_h - 0.2])
            cylinder(h = shank_len + 0.5, r = shank_id / 2);

        // 3) Open side wire slot along +Y through entire threaded shank
        //    Allows dropping cap straight down over the bent wire in place!
        translate([-shank_slot_w / 2, 0, cap_h - 0.2])
            cube([shank_slot_w, cap_r + 2, shank_len + 0.5]);

        // 4) Smooth 45-deg transition flare at Z = cap_h from arch to shank bore
        hull() {
            translate([0, y_elbow, cap_h - 0.05])
                cylinder(h = 0.1, r = arch_r);
            translate([0, 0, cap_h + 1.0])
                cylinder(h = 0.1, r = shank_id / 2);
        }
    }
}

// ============================================================================
// Part 1: Flat-Top Side-Exit Cap + C-Slotted Externally Threaded Shank
// ============================================================================
module clamped_cap_body() {
    thread_z0 = cap_h + center_rib_h + 4.5; // Threads start 10 mm below vanity (clears taper)
    thread_h  = total_h - thread_z0;        // ~36.0 mm of active coarse threads!
    leadin_c  = 2.0;                        // 45-deg conical lead-in at shank tip
    start_c   = 1.6;                        // 45-deg smooth start ramp (zero first-thread lip!)

    difference() {
        union() {
            cap_outer_body();
            upper_centering_ribs();

            // Smooth unthreaded upper shank transition (Z = cap_h to thread_z0)
            translate([0, 0, cap_h - 0.1])
                cylinder(h = (thread_z0 - cap_h) + 0.8, r = thread_r_root);

            // Externally threaded shank with 45-deg start & tip ramps (100% support-free!)
            intersection() {
                translate([0, 0, thread_z0])
                    trapezoid_thread_solid(
                        r_root = thread_r_root,
                        r_crest = thread_r_crest,
                        pitch = thread_pitch,
                        h = thread_h,
                        segs = thread_segs
                    );
                translate([0, 0, thread_z0 - 0.1])
                    union() {
                        // 45-deg smooth start ramp from unthreaded shank out to full thread
                        cylinder(h = start_c + 0.1, r1 = thread_r_root, r2 = thread_r_crest + 0.2);
                        translate([0, 0, start_c])
                            cylinder(h = thread_h - start_c - leadin_c, r = thread_r_crest + 1);
                        // 45-deg conical lead-in at tip so nut catches effortlessly!
                        translate([0, 0, thread_h - leadin_c])
                            cylinder(h = leadin_c + 0.2, r1 = thread_r_crest + 0.1, r2 = thread_r_crest - leadin_c);
                    }
            }
        }

        // Subtract smooth arched wire tunnel + open C-slot through shank
        wire_passage_cutout();
    }
}

// ============================================================================
// Part 2: Open C-Slotted Clamping Wingnut (Prints flat at Z=0, ZERO supports!)
// Slips sideways around the ~8.5 mm wire via its 10.2 mm slot, then spins
// freely 360° around the wire up the threaded shank until clamped tight!
// ============================================================================
module open_c_wingnut() {
    r_nut = nut_od / 2;         // 22.0 mm bearing ring radius
    bevel = 1.0;                // Comfortable 45-deg chamfer on top & bottom outer edges
    r_root_f  = thread_r_root  + thread_clear; // 11.20 mm (Ø22.4 mm female minor!)
    r_crest_f = thread_r_crest + thread_clear; // 12.55 mm (Ø25.1 mm female major!)

    // Helper: chamfered extrusion of any convex 2D child (bevel on top & bottom)
    module chamfered_convex(h_tot, b) {
        eps = 0.01;
        union() {
            hull() {
                linear_extrude(height = eps) offset(r = -b) children();
                translate([0, 0, b - eps]) linear_extrude(height = eps) children();
            }
            translate([0, 0, b - eps])
                linear_extrude(height = h_tot - 2*b + 2*eps) children();
            hull() {
                translate([0, 0, h_tot - b]) linear_extrude(height = eps) children();
                translate([0, 0, h_tot - eps]) linear_extrude(height = eps) offset(r = -b) children();
            }
        }
    }

    difference() {
        // 1) Solid chamfered wingnut blank: circular bearing ring + 3 sculpted finger wings
        //    (Z = 0 is flat bearing face against sub-top!)
        union() {
            chamfered_convex(nut_h, bevel)
                circle(r = r_nut);
            for (ang = [10, 170, 270]) {
                rotate([0, 0, ang])
                    chamfered_convex(nut_h, bevel)
                        hull() {
                            translate([r_nut - 5, 0]) circle(r = wing_w / 2, $fn = 36);
                            translate([wing_reach - wing_w/2, 0]) circle(r = wing_w / 2, $fn = 36);
                        }
            }
        }

        // 2) Internal female helical 45-deg trapezoidal thread cutout
        translate([0, 0, -0.5])
            trapezoid_thread_solid(
                r_root = r_root_f,
                r_crest = r_crest_f,
                pitch = thread_pitch,
                h = nut_h + 1.0,
                segs = thread_segs
            );

        // 3) 45-deg entry lead-in chamfers on BOTH ends of the internal thread
        //    (so it catches smoothly by feel under the sink!)
        translate([0, 0, -0.05])
            cylinder(h = 1.65, r1 = r_crest_f + 0.6, r2 = r_root_f);
        translate([0, 0, nut_h - 1.60])
            cylinder(h = 1.65, r1 = r_root_f, r2 = r_crest_f + 0.6);

        // 4) Open radial wire-entry slot along +Y (10.2 mm wide -> slips right over ~8.5 mm cable!)
        //    Chamfered slightly at the outer entry mouth for effortless sideways slip-on!
        translate([-nut_slot_w / 2, 0, -0.2])
            cube([nut_slot_w, wing_reach + 2, nut_h + 0.4]);
        // Gentle entry flare at the outer mouth of the slot
        translate([0, r_nut, -0.2])
            linear_extrude(height = nut_h + 0.4)
                polygon([
                    [-nut_slot_w/2, -2.0],
                    [ nut_slot_w/2, -2.0],
                    [ nut_slot_w/2 + 2.5, 4.0],
                    [-nut_slot_w/2 - 2.5, 4.0]
                ]);
    }
}

// ============================================================================
// Render Dispatch
// ============================================================================
if (part == "plate") {
    // Both parts pre-arranged flat on Bambu Lab A1 build plate (Z=0, zero supports!)
    clamped_cap_body();
    translate([56, 2, 0])
        open_c_wingnut();
} else if (part == "cap") {
    clamped_cap_body();
} else if (part == "nut") {
    open_c_wingnut();
} else if (part == "assembled_upright") {
    // Flipped upright (Z=0 = vanity top surface!) with nut threaded ~28 mm down
    // Note: nut internal thread begins at local z = -0.5, so phase-matched Z is
    //   thread_z0 + 0.5 + (turns + rot_deg/360) * thread_pitch
    nut_rot = 140;
    nut_z = cap_h + center_rib_h + 4.5 + 0.5 + (4 + nut_rot/360) * thread_pitch;
    translate([0, 0, cap_h])
        rotate([180, 0, 0]) {
            color("CadetBlue") clamped_cap_body();
            color("RoyalBlue")
                translate([0, 0, nut_z])
                    rotate([0, 0, nut_rot])
                        open_c_wingnut();
        }
} else if (part == "section_assembled") {
    // Cross-section through X=0 at exact helical phase -> verifies uniform 0.25 mm flank gap!
    nut_rot = 180;
    nut_z = cap_h + center_rib_h + 4.5 + 0.5 + (4 + nut_rot/360) * thread_pitch;
    difference() {
        union() {
            color("CadetBlue") clamped_cap_body();
            color("RoyalBlue")
                translate([0, 0, nut_z])
                    rotate([0, 0, nut_rot])
                        open_c_wingnut();
        }
        translate([0, -40, -1])
            cube([50, 90, total_h + 5]);
    }
}

// Parametric 39.0 mm OD RGB Candle Base (IKEA SKATGAS & standard tealight size)
// Designed for the 35.0 mm circular custom PCB (electronics/pcb/rgb-candle.kicad_pcb)
// and a 601730 (6.0 x 17 x 30 mm) 250 mAh LiPo battery.

$fn = 96;

// --- Core Parametric Dimensions (mm) ---
outer_d        = 39.0;   // Matches IKEA SKATGAS & standard tealight holders
wall_t         = 1.2;    // 36.6 mm ID cavity (3 perimeters @ 0.4mm nozzle; fits 35.0 mm PCB & 6x17x32mm LiPo)
total_h        = 25.4;   // Matches original base.stl height
floor_t        = 1.6;

// 601730 LiPo battery cradle (internal cavity — sized for 6.0 x 17 x 32 mm w/ PCM)
bat_len        = 32.5;   // 32 mm cell w/ PCM + 0.5 mm clearance
bat_wid        = 17.6;   // 17 mm cell + 0.6 mm clearance
bat_h          = 6.8;    // 6.0 mm cell + 0.8 mm clearance
cradle_wall    = 1.2;

// Top snap-fit groove for 39 mm swappable tops
groove_z       = 23.8;
groove_h       = 1.0;
groove_depth   = 0.35;

// Future IKEA SKATGAS bottom charging contact cutouts (enable after caliper measurement)
enable_skatgas_cutouts = false;
skatgas_ring_r1        = 4.0;   // Placeholder inner contact radius (mm)
skatgas_ring_r2        = 11.0;  // Placeholder outer contact radius (mm)
skatgas_slot_w         = 2.2;

inner_d = outer_d - 2 * wall_t;

module base_39mm() {
    difference() {
        union() {
            // Outer shell + floor
            difference() {
                cylinder(d = outer_d, h = total_h);
                translate([0, 0, floor_t])
                    cylinder(d = inner_d, h = total_h - floor_t + 0.1);
                // Top snap-fit recess groove
                translate([0, 0, groove_z])
                    cylinder(d = inner_d + 2 * groove_depth, h = groove_h);
            }

            // Internal 601730 LiPo battery cradle walls (clipped to inner cylinder)
            intersection() {
                translate([0, 0, floor_t])
                    cylinder(d = inner_d + 0.4, h = bat_h);
                translate([0, 0, floor_t + bat_h / 2])
                    difference() {
                        cube([bat_len + 2 * cradle_wall, bat_wid + 2 * cradle_wall, bat_h], center = true);
                        cube([bat_len, bat_wid, bat_h + 0.2], center = true);
                        // Wire exit notch on +X side for JST-PH leads
                        translate([bat_len / 2 + cradle_wall / 2, 0, 1.5])
                            cube([cradle_wall + 1.0, 8.0, bat_h], center = true);
                    }
            }
        }

        // Optional SKATGAS bottom contact-ring access cutouts
        if (enable_skatgas_cutouts) {
            translate([0, 0, -0.1])
                cylinder(r = skatgas_ring_r1, h = floor_t + 0.2);
            translate([0, 0, -0.1])
                difference() {
                    cylinder(r = skatgas_ring_r2 + skatgas_slot_w / 2, h = floor_t + 0.2);
                    cylinder(r = skatgas_ring_r2 - skatgas_slot_w / 2, h = floor_t + 0.4);
                }
        }
    }
}

base_39mm();

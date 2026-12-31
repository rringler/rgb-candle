// Parametric 39.0 mm OD Swappable Tops for RGB Candle (mates with base_39mm.scad)
// Preserves the original flame.stl / star.stl / tree.stl upper geometry above Z = 2.2 mm
// while adapting the bottom flange and snap-fit collar to 39.0 mm OD / 36.6 mm base ID.
//
// Build from CLI:
//   openscad -D 'top_stl="flame.stl"' -o flame_39mm.stl tops_39mm.scad
//   openscad -D 'top_stl="star.stl"'  -o star_39mm.stl  tops_39mm.scad
//   openscad -D 'top_stl="tree.stl"'  -o tree_39mm.stl  tops_39mm.scad

$fn = 96;

top_stl = "flame.stl";

// Mating dimensions matching base_39mm.scad (outer_d=39.0, inner_d=36.6, groove_od=37.3)
outer_d      = 39.0;
collar_d     = 36.3;   // 0.15 mm radial clearance inside 36.6 mm base ID
snap_bead_d  = 37.0;   // 0.20 mm radial snap interference over 36.6 mm rim into 37.3 mm groove
lead_in_d    = 35.9;
led_hole_d   = 13.0;
flange_top_z = 2.2;

module flange_39mm() {
    difference() {
        union() {
            // Chamfered lead-in (Z = 0.0 .. 0.2)
            cylinder(d1 = lead_in_d, d2 = collar_d, h = 0.2);
            // Snap bead (Z = 0.2 .. 0.8)
            translate([0, 0, 0.2])
                cylinder(d1 = collar_d, d2 = snap_bead_d, h = 0.3);
            translate([0, 0, 0.5])
                cylinder(d1 = snap_bead_d, d2 = collar_d, h = 0.3);
            // Upper collar (Z = 0.8 .. 1.4)
            translate([0, 0, 0.8])
                cylinder(d = collar_d, h = 0.6);
            // Outer flush flange (Z = 1.4 .. 2.2)
            translate([0, 0, 1.4])
                cylinder(d = outer_d, h = flange_top_z - 1.4);
        }
        // Center LED opening (Z = 0.0 .. 1.4)
        translate([0, 0, -0.1])
            cylinder(d = led_hole_d, h = 1.5);
    }
}

module adapted_top(stl_file) {
    union() {
        flange_39mm();
        // Keep original decorative top above Z = 2.2 mm (slight 0.05 mm overlap into flange for manifold union)
        intersection() {
            import(stl_file, convexity = 10);
            translate([0, 0, flange_top_z - 0.05])
                cylinder(d = outer_d, h = 60.0);
        }
    }
}

adapted_top(top_stl);

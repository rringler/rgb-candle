// Parametric Asymmetrical Organic Flame Top (39.0 mm OD, mates with base_39mm.scad)
// Smooth polyhedron-lofted S-curve flame with elliptical cross-section and 1.2 mm hollow diffusing wall.

$fn = 96;

// Mating dimensions matching base_39mm.scad (outer_d=39.0, inner_d=36.6, groove_od=37.3)
outer_d      = 39.0;
collar_d     = 36.3;
snap_bead_d  = 37.0;
lead_in_d    = 35.9;
led_hole_d   = 13.0;
flange_top_z = 2.2;

// Organic flame parameters (mm)
flame_h      = 24.5;   // Height above flange
wall_t       = 1.2;    // Diffusing wall thickness (3 perimeters @ 0.4 mm nozzle)
rings        = 40;     // Vertical loft resolution
segs         = 48;     // Radial segments around flame

// Flame profile functions for normalized height t in [0, 1]
function rx(t) =
    t <= 0.001 ? 6.0 :
    t < 0.12 ? 6.0 - 0.8 * (t / 0.12) :
    5.6 * pow(sin(pow(t, 0.70) * 180), 0.78) * (1.0 - 0.15 * t) + 0.35 * (1.0 - t);

function ry(t) = rx(t) * (0.78 + 0.18 * (1.0 - t));

// Asymmetrical S-curve centerline drift (looks organic from every angle)
function cx(t) = 2.4 * sin(t * 205) * pow(t, 1.1) + 1.0 * pow(t, 2.0);
function cy(t) = 0.8 * sin(t * 175) * pow(t, 1.25);

module flame_poly(inset = 0, z0 = flange_top_z - 0.2, h = flame_h, tip_r = 0.35) {
    // Build rings from i = 0..rings
    pts = concat(
        [[cx(0), cy(0), z0]],  // bottom center (index 0)
        [for (i = [0 : rings])
            let(
                t = i / rings,
                r_x = (i == rings) ? tip_r : max(tip_r, rx(t) - inset),
                r_y = (i == rings) ? tip_r * 0.85 : max(tip_r * 0.85, ry(t) - inset),
                z = z0 + t * h
            )
            for (j = [0 : segs - 1])
                let(a = j * 360 / segs)
                [cx(t) + r_x * cos(a), cy(t) + r_y * sin(a), z]
        ],
        [[cx(1), cy(1), z0 + h + 0.25]]  // top tip center
    );

    top_idx = 1 + (rings + 1) * segs;

    bottom_faces = [for (j = [0 : segs - 1])
        [0, 1 + ((j + 1) % segs), 1 + j]
    ];

    side_faces = [for (i = [0 : rings - 1], j = [0 : segs - 1])
        let(
            r0 = 1 + i * segs,
            r1 = 1 + (i + 1) * segs,
            jn = (j + 1) % segs
        )
        each [
            [r0 + j, r0 + jn, r1 + jn],
            [r0 + j, r1 + jn, r1 + j]
        ]
    ];

    top_faces = [for (j = [0 : segs - 1])
        let(rl = 1 + rings * segs)
        [top_idx, rl + j, rl + ((j + 1) % segs)]
    ];

    polyhedron(points = pts, faces = concat(bottom_faces, side_faces, top_faces), convexity = 6);
}

module flange_39mm() {
    difference() {
        union() {
            cylinder(d1 = lead_in_d, d2 = collar_d, h = 0.2);
            translate([0, 0, 0.2])
                cylinder(d1 = collar_d, d2 = snap_bead_d, h = 0.3);
            translate([0, 0, 0.5])
                cylinder(d1 = snap_bead_d, d2 = collar_d, h = 0.3);
            translate([0, 0, 0.8])
                cylinder(d = collar_d, h = 0.6);
            translate([0, 0, 1.4])
                cylinder(d = outer_d, h = flange_top_z - 1.4);
        }
        translate([0, 0, -0.1])
            cylinder(d = led_hole_d, h = 1.5);
    }
}

difference() {
    union() {
        flange_39mm();
        flame_poly(inset = 0, z0 = flange_top_z - 0.3, h = flame_h + 0.3, tip_r = 0.35);
    }
    // Hollow diffusing interior opening into the 13.0 mm LED hole
    union() {
        translate([0, 0, -0.1])
            cylinder(d1 = led_hole_d, d2 = 9.4, h = flange_top_z + 0.3);
        flame_poly(inset = wall_t, z0 = flange_top_z - 0.2, h = flame_h * 0.84, tip_r = 0.4);
    }
}

// Cat villa concept model based on the agreed furniture layout.
// Units: mm

$fn = 36;

// Overall size
villa_width = 1200;          // [1000:50:1400] Overall width
villa_depth = 600;           // [500:25:700] Overall depth
villa_height = 1800;         // [1500:50:2000] Overall height

// Structural members
frame_size = 20;             // [16:2:30] Tube frame size
board_thickness = 18;        // [12:1:25] Shelf board thickness
panel_thickness = 12;        // [8:1:18] Partition panel thickness

// Floor elevations
level_2_z = 700;             // [600:10:800] Second floor main platform
level_3_z = 1120;            // [980:10:1280] Third floor
level_4_z = 1480;            // [1340:10:1600] Top pod floor

// Shaft widths
shaft_left_w = 300;          // [220:10:380] 1F to 2F shaft width
shaft_right_w = 300;         // [220:10:380] 3F to 4F shaft width
shaft_top_left_w = 500;      // [360:10:600] 3F to top left shaft width

// First-floor functional layout
foyer_w = 300;               // [250:10:400] Entrance hall width
storage_w = 400;             // [300:10:500] Storage width
litter_w = 500;              // [400:10:600] Litter room width

// Second floor litter system
filter_upper_depth = 260;    // [220:10:340] Upper litter filter depth
filter_mid_depth = 240;      // [180:10:320] Mid litter filter depth
filter_mid_y = villa_depth - filter_mid_depth;
filter_mid_z = 340;          // [260:10:420] Mid filter elevation
mid_zone_w = foyer_w + storage_w;
top_pod_platform_w = 600;    // [500:10:700] Top pod platform width

// Visual settings
show_guides = false;        // Show translucent shaft guides
frame_color = [0.75, 0.78, 0.82];
wood_color = [0.75, 0.59, 0.40];
panel_color = [0.97, 0.97, 0.98, 0.55];
filter_color = [0.68, 0.78, 0.86];

module board(x, y, z, w, d, c = wood_color) {
    color(c) translate([x, y, z]) cube([w, d, board_thickness]);
}

module panel_x(x, y, z, h, d, c = panel_color) {
    color(c) translate([x, y, z]) cube([panel_thickness, d, h]);
}

module panel_y(x, y, z, h, w, c = panel_color) {
    color(c) translate([x, y, z]) cube([w, panel_thickness, h]);
}

module beam_x(x, y, z, w) {
    color(frame_color) translate([x, y, z]) cube([w, frame_size, frame_size]);
}

module frame_structure() {
    // Corner posts
    color(frame_color) {
        for (x = [0, villa_width - frame_size]) {
            for (y = [0, villa_depth - frame_size]) {
                translate([x, y, 0]) cube([frame_size, frame_size, villa_height]);
            }
        }

        // Keep front segmentation only on the first floor.
        for (x = [foyer_w - frame_size / 2, foyer_w + storage_w - frame_size / 2]) {
            translate([x, 0, 0]) cube([frame_size, frame_size, level_2_z]);
        }

        // Rear posts continue upward to support the larger open spans.
        for (x = [foyer_w - frame_size / 2, foyer_w + storage_w - frame_size / 2]) {
            translate([x, villa_depth - frame_size, 0]) cube([frame_size, frame_size, villa_height]);
        }

        // Horizontal perimeter rails
        for (z = [0, level_2_z, level_3_z, level_4_z, villa_height - frame_size]) {
            translate([0, 0, z]) cube([villa_width, frame_size, frame_size]);
            translate([0, villa_depth - frame_size, z]) cube([villa_width, frame_size, frame_size]);
            translate([0, 0, z]) cube([frame_size, villa_depth, frame_size]);
            translate([villa_width - frame_size, 0, z]) cube([frame_size, villa_depth, frame_size]);
        }
    }

}

module partitions() {
    // First-floor blocking partitions
    panel_x(foyer_w - panel_thickness / 2, 0, board_thickness, level_2_z - board_thickness, villa_depth);
    panel_x(foyer_w + storage_w - panel_thickness / 2, 0, board_thickness, level_2_z - board_thickness, villa_depth);
}

module boards_and_features() {
    // Base floor
    board(0, 0, 0, villa_width, villa_depth);

    // Mid-height first litter filter / landing.
    board(760, filter_mid_y, filter_mid_z, 440, filter_mid_depth, filter_color);

    // Second floor main platform and upper litter filter.
    board(0, 0, level_2_z, 300, 340);
    board(300, 0, level_2_z, 400, villa_depth);
    board(700, 0, level_2_z, 500, filter_upper_depth, filter_color);

    // Third floor: move the whole platform to the far right
    board(300, 0, level_3_z, 900, villa_depth);

    // Top floor: keep a centered 600x600 pod platform
    board((villa_width - top_pod_platform_w) / 2, 0, level_4_z, top_pod_platform_w, villa_depth);
}

module shaft_guides() {
    if (show_guides) {
        color([0.30, 0.72, 0.92, 0.22]) {
            // 2F -> 3F right shaft, directly reachable from the upper filter deck
            translate([villa_width - shaft_right_w, 0, level_2_z + board_thickness])
                cube([shaft_right_w, villa_depth, level_3_z - level_2_z - board_thickness]);
            // 3F -> top left shaft
            translate([0, 0, level_3_z + board_thickness])
                cube([shaft_top_left_w, villa_depth, level_4_z - level_3_z - board_thickness]);
        }

        color([0.97, 0.65, 0.18, 0.26]) {
            // Upper filter to mid filter litter route
            translate([700, 0, filter_mid_z + board_thickness])
                cube([500, filter_upper_depth, level_2_z - filter_mid_z - board_thickness]);
            // Mid filter to litter box route
            translate([760, filter_mid_y, board_thickness])
                cube([440, filter_mid_depth, filter_mid_z - board_thickness]);
        }
    }
}

union() {
    frame_structure();
    boards_and_features();
    partitions();
    shaft_guides();
}

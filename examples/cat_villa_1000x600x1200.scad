// Cat villa layout for 1 British Shorthair cat.
// Design intent:
// - 1000 x 600 x 1200 mm cabinet for a living room
// - separate litter bay with pull-out tray
// - offset jumping route with simple platforms
// - level 2 food area, level 3 sleeping nook, top observation deck
// Units: mm

$fn = 48;

// Overall envelope
villa_width = 1000;         // [900:10:1200] Overall width
villa_depth = 600;          // [500:10:700] Overall depth
villa_height = 1200;        // [1000:10:1400] Overall height

// Structure
frame_size = 20;            // [16:2:30] Aluminum profile size
board_thickness = 18;       // [12:1:25] Board thickness
panel_thickness = 12;       // [8:1:18] Panel thickness
rail_height = 60;           // [30:5:100] Top safety rail height

// Main zoning
living_width = 560;         // [500:10:650] Main living zone width
litter_width = villa_width - living_width;
litter_inner_margin = 40;   // [20:5:80] Clearance around litter tray

// Floor heights
level_2_z = 350;            // [300:10:420] Main food/activity level
level_3_z = 700;            // [620:10:820] Sleep level
top_level_z = 1010;         // [920:10:1080] Observation deck

// Main openings
level_2_opening_x = 300;    // [180:10:380] 1F -> 2F opening x
level_2_opening_w = 220;    // [180:10:280] 1F -> 2F opening width
level_2_opening_d = 250;    // [180:10:320] 1F -> 2F opening depth

// Platform footprints
level_3_x = 280;            // [220:10:360] Level 3 board x
level_3_w = villa_width - level_3_x;
top_x = 120;                // [80:10:200] Top board x
top_w = 760;                // [700:10:840] Top board width

// Sleeping nook
sleep_box_x = 320;          // [250:10:420] Sleep box x
sleep_box_y = 310;          // [240:10:360] Sleep box y
sleep_box_w = 300;          // [240:10:360] Sleep box width
sleep_box_d = 240;          // [180:10:300] Sleep box depth
sleep_box_h = 220;          // [180:10:260] Sleep box height

// Litter tray
litter_tray_w = 320;        // [260:10:380] Litter tray width
litter_tray_d = 480;        // [380:10:540] Litter tray depth
litter_tray_h = 85;         // [60:5:120] Litter tray height

// View toggles
show_panels = true;         // Show transparent isolation panels
show_litter_tray = false;   // Show litter tray placeholder
show_bowls = false;         // Show food / water bowls
show_sleep_box = false;     // Show sleeping box

frame_color = [0.77, 0.80, 0.84];
wood_color = [0.76, 0.58, 0.38];
panel_color = [0.92, 0.95, 0.98, 0.35];
litter_color = [0.62, 0.66, 0.74, 0.65];
sleep_color = [0.88, 0.84, 0.76];
bowl_food_color = [0.72, 0.88, 0.92];
bowl_water_color = [0.64, 0.78, 0.96];

module board(x, y, z, w, d, c = wood_color) {
    color(c) translate([x, y, z]) cube([w, d, board_thickness]);
}

module board_with_cutout(x, y, z, w, d, cut_x, cut_y, cut_w, cut_d, c = wood_color) {
    color(c)
        translate([x, y, z])
            difference() {
                cube([w, d, board_thickness]);
                translate([cut_x, cut_y, -1]) cube([cut_w, cut_d, board_thickness + 2]);
            }
}

module panel_x(x, y, z, h, d, c = panel_color) {
    color(c) translate([x, y, z]) cube([panel_thickness, d, h]);
}

module panel_y(x, y, z, h, w, c = panel_color) {
    color(c) translate([x, y, z]) cube([w, panel_thickness, h]);
}

module profile_x(x, y, z, len, c = frame_color) {
    color(c) translate([x, y, z]) cube([len, frame_size, frame_size]);
}

module profile_y(x, y, z, len, c = frame_color) {
    color(c) translate([x, y, z]) cube([frame_size, len, frame_size]);
}

module profile_z(x, y, z, len, c = frame_color) {
    color(c) translate([x, y, z]) cube([frame_size, frame_size, len]);
}

module litter_tray() {
    if (show_litter_tray) {
        tray_x = living_width + (litter_width - litter_tray_w) / 2;
        tray_y = (villa_depth - litter_tray_d) / 2;

        difference() {
            color(litter_color)
                translate([tray_x, tray_y, 0]) cube([litter_tray_w, litter_tray_d, litter_tray_h]);
            translate([tray_x + 8, tray_y + 8, 8])
                cube([litter_tray_w - 16, litter_tray_d - 16, litter_tray_h]);
        }

        color(litter_color)
            translate([living_width + litter_inner_margin, -25, 25])
                cube([litter_width - 2 * litter_inner_margin, 25, 40]);
    }
}

module bowl_pair() {
    if (show_bowls) {
        bowl_z = level_2_z + board_thickness;
        color(bowl_food_color)
            translate([120, 470, bowl_z])
                cylinder(h = 28, r1 = 40, r2 = 34);
        color(bowl_water_color)
            translate([235, 470, bowl_z])
                cylinder(h = 28, r1 = 40, r2 = 34);
    }
}

module sleeping_nook() {
    if (show_sleep_box) {
        translate([sleep_box_x, sleep_box_y, level_3_z + board_thickness])
            difference() {
                color(sleep_color) cube([sleep_box_w, sleep_box_d, sleep_box_h]);
                translate([panel_thickness, panel_thickness, panel_thickness])
                    cube([
                        sleep_box_w - 2 * panel_thickness,
                        sleep_box_d - 2 * panel_thickness,
                        sleep_box_h - panel_thickness
                    ]);
                translate([sleep_box_w / 2, -1, sleep_box_h / 2])
                    rotate([-90, 0, 0])
                        cylinder(h = panel_thickness + 2, r = 72);
            }
    }
}

module frame_structure() {
    // Outer corner posts
    for (x = [0, villa_width - frame_size]) {
        for (y = [0, villa_depth - frame_size]) {
            profile_z(x, y, 0, villa_height);
        }
    }

    // Perimeter rails
    for (z = [0, level_2_z, level_3_z, top_level_z, villa_height - frame_size]) {
        profile_x(0, 0, z, villa_width);
        profile_x(0, villa_depth - frame_size, z, villa_width);
        profile_y(0, 0, z, villa_depth);
        profile_y(villa_width - frame_size, 0, z, villa_depth);
    }

    // First-floor divider: separates living side and litter bay.
    profile_z(living_width - frame_size / 2, 0, 0, level_2_z);
    profile_z(living_width - frame_size / 2, villa_depth - frame_size, 0, level_2_z);
    profile_y(living_width - frame_size / 2, 0, 0, villa_depth);
    profile_y(living_width - frame_size / 2, 0, level_2_z, villa_depth);
}

module floor_boards() {
    // Base
    board(0, 0, 0, villa_width, villa_depth);

    // Full roof over the litter bay to contain smell and simplify the structure.
    board(living_width, 0, level_2_z, litter_width, villa_depth);

    // Main second-floor activity and food deck with an opening for the 1F -> 2F route.
    board_with_cutout(
        0, 0, level_2_z,
        living_width, villa_depth,
        level_2_opening_x, 0, level_2_opening_w, level_2_opening_d
    );

    // Third-floor sleeping / activity deck.
    board(level_3_x, 0, level_3_z, level_3_w, villa_depth);

    // Top observation deck.
    board(top_x, 0, top_level_z, top_w, villa_depth);

    // Low rails on the top deck.
    board(top_x, 0, top_level_z + board_thickness, top_w, 18);
    board(top_x, villa_depth - 18, top_level_z + board_thickness, top_w, 18);
}

module isolation_panels() {
    if (show_panels) {
        // Litter compartment enclosure.
        panel_x(living_width - panel_thickness / 2, 0, board_thickness, level_2_z - board_thickness, villa_depth);
        panel_x(villa_width - panel_thickness, 0, board_thickness, level_2_z - board_thickness, villa_depth);
        panel_y(living_width, villa_depth - panel_thickness, board_thickness, level_2_z - board_thickness, litter_width);

        // Partial side guards around the upper decks for a calmer look.
        panel_y(level_3_x, villa_depth - panel_thickness, level_3_z + board_thickness, 180, level_3_w);
        panel_y(top_x, villa_depth - panel_thickness, top_level_z + board_thickness, rail_height, top_w);
    }
}

union() {
    frame_structure();
    floor_boards();
    isolation_panels();
    litter_tray();
    bowl_pair();
    sleeping_nook();
}

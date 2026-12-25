// Keurig tray for top of wardrobe, 2027 Volvo VNL 860 — v0.3 concept model
// Jordan, 2026-12-25. All units mm. NOT print-ready until wardrobe dims confirmed.
//
// Coordinate system: X = left(-) to right(+) across wardrobe top
//                    Y = front(0, facing Jordan) to back(+ , toward outlets)
//                    Z = up. Z=0 is top of the front rubber mat.
// The rear surface drops ~0.5" (12.7 mm) below the mat, so the back half
// of the tray has a deeper underside to keep the Keurig level.
//
// Keurig (from product image): 114 W x 287 D x 307 H, 427 H handle open.
// Main tray prints in two halves (each < 220 x 220 bed), joined by
// dovetail tenons in the floor + glue. Pod bin and sugar bin bolt to the
// tray's right wall: M3 bolts through vertical slots in the bin wall into
// heat-set inserts pressed into boss pads on the tray wall (3 per bin).
// Slots give +/-5 mm height adjustment for the mat/step. Tape tray down.
//
// part = "assembly" | "tray_front" | "tray_back" | "pod_bin" | "sugar_bin"

part = "assembly";
show_ghost = true;
explode = 0;  // assembly preview only: slide bins +X

/* ---- parameters (edit these when exact dims arrive) ---- */
keurig_w   = 114;
keurig_d   = 287;
clearance  = 5;          // per side around Keurig base
wall       = 4;
floor_t    = 4;
lip_front  = 12;         // low front lip so drip tray/mug stay accessible
lip_side   = 20;
lip_back   = 26;
step_drop  = 12.7;       // rear surface drop below front mat (0.5")
split_y    = 150;        // seam between tray halves, from front edge
corner_r   = 8;

bin_w      = 96;         // side bins, X
bin_d      = 146;        // side bins, Y (two bins span the tray depth)
pod_bin_h  = 72;
sugar_bin_h= 56;
bin_gap    = 6;          // gap between the two bins

/* bin mounting hardware */
boss_t     = 8;          // boss pad thickness on tray right wall
boss_w     = 24;         // boss pad width along Y
mount_z    = 11;         // bolt centre height above mat
insert_hole_d = 4.0;     // M3 heat-set insert pocket (insert ~4.6 OD x 5.7)
insert_depth  = 6.2;     // pocket depth from boss outer face
bolt_slot_w   = 3.4;     // M3 clearance, slotted in bin wall
bolt_slot_len = 12;      // vertical slot travel in bin wall
// boss/bolt Y centres, absolute tray coordinates (3 per bin)
sugar_mount_ys = [43, 80, 117];    // front half
pod_mount_ys   = [195, 232, 269];  // back half
mount_ys = concat(sugar_mount_ys, pod_mount_ys);

tray_w = keurig_w + 2*clearance + 2*wall;   // 132
tray_d = keurig_d + 2*clearance + 2*wall;   // 305

$fn = 48;

/* ---- helpers ---- */
// Rounded box, base at z=0, corner at origin. r=0 gives plain box.
module rbox(w, d, h, r=0) {
    if (r <= 0) cube([w, d, h]);
    else hull() for (x=[r, w-r], y=[r, d-r])
        translate([x, y, 0]) cylinder(h=h, r=r);
}

// Trapezoid tenon in plan view, extruded h. Points +Y.
module tenon(w_root, w_tip, len, h) {
    linear_extrude(h)
        polygon([[-w_root/2,0],[w_root/2,0],[w_tip/2,len],[-w_tip/2,len]]);
}

/* ---- main tray ---- */
// Full tray solid (before splitting). Floor top at z=floor_t.
module tray_full() {
    difference() {
        union() {
            // floor
            rbox(tray_w, tray_d, floor_t, corner_r);
            // side walls
            rbox(wall, tray_d, lip_side, 2);
            translate([tray_w-wall, 0, 0]) rbox(wall, tray_d, lip_side, 2);
            // front wall (low)
            rbox(tray_w, wall, lip_front, 2);
            // bin-mount boss pads on right wall outer face
            for (y = mount_ys)
                translate([tray_w-1, y-boss_w/2, 0])
                    rbox(boss_t+1, boss_w, lip_side, 3);
            // back wall (taller, stops reservoir sliding back)
            translate([0, tray_d-wall, 0]) rbox(tray_w, wall, lip_back, 2);
            // rear underside: perimeter skirt + ribs reaching down step_drop
            // so the back half sits on the dropped rear surface, top level.
            translate([0, split_y, -step_drop]) {
                // perimeter skirt (inset 2 from edges)
                difference() {
                    translate([2, 2, 0])
                        rbox(tray_w-4, tray_d-split_y-4, step_drop, corner_r-2);
                    translate([2+wall, 2+wall, -1])
                        rbox(tray_w-4-2*wall, tray_d-split_y-4-2*wall,
                             step_drop+2, corner_r-2);
                }
                // cross ribs (bridge-friendly spacing when printed flat)
                for (y = [28 : 28 : tray_d-split_y-20])
                    translate([wall+2, y, 0])
                        cube([tray_w-2*wall-4, 3, step_drop]);
                // centre rib
                translate([tray_w/2-1.5, wall+2, 0])
                    cube([3, tray_d-split_y-2*wall-4, step_drop]);
            }
        }
        // strap slots through both side walls (hook-and-loop strap over
        // the Keurig body — tape alone is not a crash restraint)
        for (x = [-1, tray_w-wall-1])
            translate([x, 155, lip_side-9])
                cube([wall+2, 26, 5]);
        // heat-set insert pockets in boss pads (axis along X, blind)
        for (y = mount_ys)
            translate([tray_w+boss_t-insert_depth, y, mount_z])
                rotate([0, 90, 0])
                    cylinder(h=insert_depth+1, d=insert_hole_d);
        // cable notch in back wall, right corner
        translate([tray_w-34, tray_d-wall-1, lip_back-14])
            cube([18, wall+2, 15]);
        // tape-pad recesses in front floor underside are skipped in v0.1;
        // underside is flat for VHB pads.
    }
}

tenon_xs = [tray_w*0.25, tray_w*0.5, tray_w*0.75];

module tray_front() {
    union() {
        intersection() {
            tray_full();
            translate([-10, -10, -step_drop-10])
                cube([tray_w+20, split_y+10, step_drop+lip_back+20]);
        }
        // dovetail tenons reaching into the back half
        for (x = tenon_xs)
            translate([x, split_y-2, 0]) tenon(16, 24, 22, floor_t);
    }
}

module tray_back() {
    difference() {
        intersection() {
            tray_full();
            translate([-10, split_y, -step_drop-10])
                cube([tray_w+20, tray_d-split_y+10, step_drop+lip_back+20]);
        }
        // tenon sockets, 0.4 clearance all round
        for (x = tenon_xs)
            translate([x, split_y-2.4, -0.1]) tenon(16.8, 24.8, 22.8, floor_t+0.2);
    }
}

/* ---- side bins ---- */
// Open bin with locating tabs on its left wall that drop into slots
// against the tray side. Stands on the mat (z=0), taped down.
module bin(h, divider=false, mount_ys_local=[]) {
    difference() {
        union() {
            rbox(bin_w, bin_d, floor_t, corner_r);
            // walls
            rbox(wall, bin_d, h, 2);
            translate([bin_w-wall, 0, 0]) rbox(wall, bin_d, h, 2);
            rbox(bin_w, wall, h, 2);
            translate([0, bin_d-wall, 0]) rbox(bin_w, wall, h, 2);
            // reinforcement pad inside left wall around the bolt slots
            translate([wall, 8, 0]) cube([3, bin_d-16, mount_z+bolt_slot_len/2+4]);
            if (divider)
                translate([wall, bin_d/2-1.5, 0])
                    cube([bin_w-2*wall, 3, h-14]);
        }
        // vertical M3 bolt slots through left wall + reinforcement pad
        for (y = mount_ys_local)
            hull() for (dz = [-bolt_slot_len/2, bolt_slot_len/2])
                translate([-1, y, mount_z+dz]) rotate([0, 90, 0])
                    cylinder(h=wall+5, d=bolt_slot_w);
        // finger scoop in front wall
        translate([bin_w/2, -2, h]) rotate([90,0,0])
            cylinder(h=wall+4, r=16);
    }
}

module pod_bin()   bin(pod_bin_h, divider=false,
                       mount_ys_local=[for (y=pod_mount_ys) y-(tray_d-bin_d)]);
module sugar_bin() bin(sugar_bin_h, divider=false,
                       mount_ys_local=[for (y=sugar_mount_ys) y-(tray_d-2*bin_d-bin_gap)]);

/* ---- output ---- */
if (part == "tray_front") tray_front();
else if (part == "tray_back")
    // shifted so underside skirt sits on z=0 for printing
    translate([0, -split_y, step_drop]) tray_back();
else if (part == "pod_bin")   pod_bin();
else if (part == "sugar_bin") sugar_bin();
else {
    // assembly preview, Keurig ghost included
    color("SteelBlue") tray_front();
    color("SlateBlue") tray_back();
    color("DarkOrange")
        translate([tray_w+boss_t+explode, tray_d-bin_d, 0]) pod_bin();
    color("Goldenrod")
        translate([tray_w+boss_t+explode, tray_d-2*bin_d-bin_gap, 0]) sugar_bin();
    if (show_ghost) // Keurig ghost (base footprint, body height)
    color([0.6,0.65,0.6,0.45])
        translate([wall+clearance, wall+clearance, floor_t])
            rbox(keurig_w, keurig_d, 307, 10);
}

echo(str("tray outer: ", tray_w, " x ", tray_d,
         "  front half depth ", split_y,
         "  back half depth ", tray_d-split_y,
         "  total width with bins ", tray_w+boss_t+bin_w));

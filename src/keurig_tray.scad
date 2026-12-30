// Coffee tray v0.4 | 2027 Volvo VNL 860 | mm | OpenSCAD 2021.01+
// Derived from Jordan's nuniesmith/coffee-tray v0.3, 010a0b6.
// Parked use. The printed features and tape are not a vehicle restraint.
// Four pieces. The back prints standing on the OUTLET end, the front
// standing on its FRONT end. Both have the dovetails at the top.
// All models are exported in print orientation. Do not auto-lay the trays flat.
// Origin = front left underside of deck. +X right, +Y toward outlets, +Z up.
// X/Y placement dimensions refer to the assembly, even for the back half.
// F5 for assembly and underside. Select ONE printable part and F6 to export.
// Assembly, underside and pad_map include nonprinted reference geometry.

/* [View or part] */
part = "assembly"; // [assembly, underside, pad_map, tray_front, tray_back, sugar_bin, pod_bin]
show_ghost = false;
show_mat = false;
show_pads = true;
explode = 0; // [0:1:55]

/* [Deck and measured surface] */
flat_d = 203.2;
lower_d = 88.9;
drop = 12.7;             // nominal, before loading the mat
setback = 0;             // actual tray front distance behind usable shelf front
step_relief = 2.8;       // allow for the transition radius, measure before fixing
tray_d = 290;
split_y = 102;           // independent print seam in 6 mm gap between bins
floor_t = 4;
wall = 4;
lip_side = 20;           // from underside, 16 above floor
corner_r = 6;
joint_gap = 0.4;         // offset per mating face
joint_r = 1.2;           // root and tip radius in plan view
first_layer_relief = 0.3; // extra clearance on underside, also fits older flat-printed tenons
build_height = 250;      // nominal printer Z limit
bed = 220;
brim = 6;
foot_w = 10;             // cut-off bed sheet around the upright front, part of its STL
foot_t = 0.4;            // two 0.2 mm layers

/* [Brewer and rear cable opening] */
// Gray K-Mini Go. The cord exits rear centre. Open height 427, cove 184
// without drip tray. 1.24 L removable tank, 5.3 lb dry, 1520 W.
keurig_w = 114;
keurig_d = 287;          // manufacturer envelope with drip tray, cord excluded
keurig_h = 307;
clear_x = 5;
machine_shift_y = 0;     // shift from centred position, positive rearwards
cord_clear_w = 28;       // physical cut, centred on the brewer deck
cord_reach = 12;         // distance in from rear edge
cord_sink = 6;           // depth measured down from deck surface
cord_flat = 4;           // full-depth run at outlet end before shallow ramp
// Optional pad-map overlay only. Leave empty unless measured.
// Each entry [X centre, Y centre, width, depth] from brewer front left.
feet = [];

/* [Hardware and bins] */
bin_w = 96;
bin_d = 95;              // both bins sit entirely on the high front mat
sugar_y = 4;
bin_gap = 6;
pod_h = 72;
sugar_h = 56;
boss_t = 8;
boss_w = 24;
root_flare = 2;
mount_z = 12;
insert_hole_d = 4.0;     // provisional. Match to the insert data sheet
insert_depth = 6.8;      // for the assumed 5.7 long M3 insert
slot_d = 3.4;
slot_cc = 6;             // actual distance between rounded-end centres
reinforce = 3;
sugar_ys = [21,52,82];
pod_ys = [122,153,183];
/* [Loaded support stack] */
// Enter loaded, bare mat-to-mat heights at the left and right of the block.
// Leave both undef for the provisional 0.3 mm differential compression.
// The two loaded values override the crush assumptions. Resolve rocking
// with a dry fit before bonding. A single block cannot correct a twisted top.
drop_left = undef;
drop_right = undef;
front_crush = 0.3;
rear_crush = 0;
// Measure across the ribs. Values describe the support surface for the
// contact report only. Drop is crest to crest, so do not add rib height again.
rib_crest = undef;        // width of a raised flat
rib_pitch = undef;        // crest centre to next crest centre
rib_height = undef;       // crest to trough
high_pad_t = 1.1;         // provisional compressed 5952 thickness on high mat
low_pad_t = 1.1;          // provisional compressed thickness under rear block
// No glue film under the rear tray. Its support is integral and runs
// to the extreme rear edge, giving it a continuous first layer on end.
pad_w = 25;
// Pads above the step: [left centre X, right centre X, centre Y, length].
// Main coordinates are in deck frame. Move each row under the measured loads.
// No printed recesses. Keep the tape clear of the dovetail cutouts.
main_front = [21,111,40,60];
main_join = [21,111,87,20];
main_mid = [21,111,142,30];
main_step = [21,111,182,30];
// The continuous rear block takes three transverse strips of pad stock.
block_pad_inset = 4;   // inset from each side of the tray
block_pad_gap = 1.5;
// Bin rows use X relative to bin left edge, Y relative to tray front.
sugar_a = [19,77,28,36];
sugar_b = [19,77,75,36];
pod_a = [19,77,129,36];
pod_b = [19,77,176,36];

/* [Hidden] */
$fn = 48;
eps = 0.04;
tray_w = keurig_w+2*clear_x+2*wall;
bin_x = tray_w+boss_t;
pod_y = sugar_y+bin_d+bin_gap;
body_x = (tray_w-keurig_w)/2;
body_y = (tray_d-keurig_d)/2+machine_shift_y;
step_y = flat_d-setback;
block_y = step_y+step_relief;
block_d = tray_d-block_y;
have_drop = !is_undef(drop_left) && !is_undef(drop_right);
loaded_drop = have_drop ? (drop_left+drop_right)/2 : drop-front_crush+rear_crush;
have_ribs = !is_undef(rib_crest) && !is_undef(rib_pitch) && !is_undef(rib_height);
block_h = loaded_drop+high_pad_t-low_pad_t;
cord_x = tray_w/2;
block_pad_len = tray_w-2*block_pad_inset;
block_pad_centres = [for(k=[-1:1]) block_y+block_d/2+k*(pad_w+block_pad_gap)];
slot_top = mount_z+slot_cc/2+slot_d/2;
strip_h = mount_z+slot_cc/2+6;
main_rows = [main_front,main_join,main_mid,main_step];
bin_rows = [sugar_a,sugar_b,pod_a,pod_b];
sx = [tray_w/4,tray_w/2,3*tray_w/4];
function area(rows) = 2*pad_w*(rows[0][3]+rows[1][3]+rows[2][3]+rows[3][3]);
function foot_pos(f) = [body_x+f[0],body_y+f[1]];
function lo(r) = r[2]-r[3]/2;
function hi(r) = r[2]+r[3]/2;
function fits(w,d) = max(w,d)+2*brim <= bed;
function in_range(r,a,b) = lo(r)>=a && hi(r)<=b;
function across(r,w,diam) = r[0]>=diam/2+1 && r[1]<=w-diam/2-1 && r[1]-r[0]>=diam+1;

assert(is_undef(drop_left)==is_undef(drop_right),"Enter both loaded drops or leave both undef");
if(have_drop) {
    assert(min(drop_left,drop_right)>0,"Check loaded step measurements");
    echo(str("Loaded left/right difference ",abs(drop_left-drop_right)," mm. Check level at install."));
}
assert(have_ribs || (is_undef(rib_crest) && is_undef(rib_pitch) && is_undef(rib_height)),
       "Enter all three rib measurements together");
if(have_ribs) {
    assert(rib_crest>0 && rib_pitch>=rib_crest && rib_height>=0,"Check rib measurements");
    echo(str("Nominal crest fraction ",100*rib_crest/rib_pitch,
             "% for parallel ribs. Rib height ",rib_height," mm. Verify contact on the mat."));
}
assert(joint_r>0 && joint_r<=2 && first_layer_relief>=0 && first_layer_relief<=0.6,"Check joint relief");
assert(cord_clear_w>=8 && cord_clear_w<=tray_w-2*wall-8 && cord_flat>=2 &&
       cord_sink>=2 && cord_sink<=floor_t+block_h-4 && cord_reach<block_d &&
       cord_reach-cord_flat>=cord_sink,"Check cord notch, ramp and tape face");
assert(min(body_x-wall,tray_w-wall-body_x-keurig_w)>=0,"Brewer too wide");
assert(setback>=0 && tray_d+setback<=flat_d+lower_d+0.001,"Deck exceeds selected shelf zone");
assert(body_y>=0 && body_y+keurig_d<=tray_d,"Brewer overhang. Recheck depth and shift");
assert(block_y>=step_y && block_h>0 && block_d>0 && block_y>=split_y+22,"Check rear block");
assert(block_d>=3*pad_w+2*block_pad_gap+2 && block_pad_len>0 && block_pad_inset>=2 && block_pad_gap>=0,"Three transverse pads do not fit. Adjust pad width or margin");
assert(fits(lip_side+2*foot_w,bin_x+2*foot_w) && fits(bin_w,bin_d) && fits(lip_side+block_h,bin_x),
       "Part plus brim exceeds bed");
assert(max(tray_d-split_y,split_y+20,pod_h,sugar_h)<=build_height,"Part exceeds build height");
assert(max(pod_ys)+boss_w/2+boss_t < tray_d,"Boss ramp passes the rear edge");
assert(sugar_y>=0 && bin_gap>=0 && bin_w<=177.8 && pod_y+bin_d<=step_y-2,"Keep both bins fully on high mat with at least 2 mm rear clearance");
assert(sugar_y+bin_d<=split_y && split_y<=pod_y,"Keep the seam in the gap between bins");
assert(tray_w/4>24+2*joint_gap+3 && joint_gap>0,"Dovetail webs too narrow");
assert(wall>=3 && corner_r>=wall && corner_r<=8 && floor_t>=3 && clear_x>=0,"Wall, radius or floor out of range");
assert(insert_depth>0 && insert_depth<=wall+boss_t-2 && mount_z+insert_hole_d/2+3<=lip_side,"Check insert pocket and backing");
assert(mount_z-slot_cc/2-4>=floor_t && slot_top+1<strip_h,"Check slot and 8 mm washer clearance");
assert(min(sugar_ys)>sugar_y+13 && max(sugar_ys)<sugar_y+bin_d-13 && max(sugar_ys)+boss_w/2+root_flare<split_y,"Front hardware off bin or across seam");
assert(min(pod_ys)>pod_y+13 && max(pod_ys)<pod_y+bin_d-13 && min(pod_ys)-boss_w/2-root_flare>split_y,"Rear hardware off bin or across seam");
assert(min(high_pad_t,low_pad_t,pad_w)>0,"Check loaded stack");
assert(in_range(main_front,4,split_y-2) && in_range(main_join,4,split_y-2) && hi(main_front)<lo(main_join),"Front pads cross seam or edge");
assert(in_range(main_mid,split_y+21+joint_gap,step_y-2) && in_range(main_step,split_y+21+joint_gap,step_y-2) && hi(main_mid)<lo(main_step),"Pad hits tenons, step or neighbour");
assert(in_range(sugar_a,sugar_y+3,sugar_y+bin_d-3) && in_range(sugar_b,sugar_y+3,sugar_y+bin_d-3) && hi(sugar_a)<lo(sugar_b),"Sugar pad out of limits");
assert(in_range(pod_a,pod_y+3,pod_y+bin_d-3) && in_range(pod_b,pod_y+3,pod_y+bin_d-3) && hi(pod_a)<lo(pod_b),"Pod pad out of limits");
for(i=[0:3]) {
    assert(across(main_rows[i],tray_w,pad_w),"Check main pad X");
    assert(across(bin_rows[i],bin_w,pad_w),"Check bin pad X");
}
for(f=feet) {
    assert(len(f)==4 && min(f[2],f[3])>0,"Each foot needs centre X, centre Y, width and depth");
    assert(f[0]>=f[2]/2 && f[1]>=f[3]/2 && f[0]+f[2]/2<=keurig_w && f[1]+f[3]/2<=keurig_d,
           "Foot outside the brewer envelope. Use brewer coordinates");
}

module rounded(w,d,h,r) {
    assert(w>0 && d>0 && h>0 && min(w,d)>=2*r);
    if (r==0) cube([w,d,h]);
    else linear_extrude(h) hull()
        for(x=[r,w-r],y=[r,d-r]) translate([x,y]) circle(r=r);
}
// Share a rounded 2D profile between the tenons and their sockets.
// The 2 mm embedded end blends into a temporary shoulder. Clip that
// shoulder at the seam before offsetting the matching socket.
module tongue_profile() {
    intersection() {
        translate([-15,0]) square([30,21]);
        offset(delta=-joint_r) offset(r=joint_r) union() {
            translate([-17,-6]) square([34,6]);
            offset(r=joint_r) offset(delta=-joint_r)
                polygon([[-8,-2],[8,-2],[12,20],[-12,20]]);
        }
    }
}
module tongue() { linear_extrude(floor_t) tongue_profile(); }
module socket() {
    translate([0,0,-eps]) linear_extrude(floor_t+2*eps)
        offset(delta=joint_gap) tongue_profile();
    // Ease the lower socket edge for any flare on tenons that were printed flat.
    if(first_layer_relief>0) translate([0,0,-eps]) linear_extrude(0.4+eps)
        offset(delta=joint_gap+first_layer_relief) tongue_profile();
}
// In the upright back print, +Y faces the bed. Run the mounting pads
// down to the wall at less than 45 degrees instead of printing ledges.
module boss() {
    half_face = boss_w/2-3;
    root = boss_w/2+root_flare;
    linear_extrude(lip_side)
        polygon([[-1.6,-root],[0,-root],[boss_t,-half_face],
                 [boss_t,half_face],[0,half_face+boss_t+1],[-1.6,half_face+boss_t+1]]);
}
// The front stands on Y = 0. One solid rail from the bed up carries all
// three inserts, with no overhang to curl and catch the nozzle.
module front_rail() {
    translate([tray_w-1.6,0,0]) cube([boss_t+1.6,max(sugar_ys)+boss_w/2,lip_side]);
}
module pilot(d) {
    translate([boss_t-insert_depth,0,mount_z])
        rotate([0,90,0]) cylinder(h=insert_depth+eps,d=d);
}
module bin_slot() {
    hull() for(dz=[-slot_cc/2,slot_cc/2])
        translate([-1,0,mount_z+dz]) rotate([0,90,0]) cylinder(h=wall+reinforce+2,d=slot_d);
}
// Clip the extended rounded sections at Y = 0 and Y = tray_d so each half
// has a square, coplanar end to stand on across the floor and both walls.
module deck_blank(front) {
    y0=front?0:split_y;
    d=front?split_y:tray_d-split_y;
    ys=front?sugar_ys:pod_ys;
    difference() {
        union() {
            intersection() {
                translate([0,-corner_r,0]) rounded(tray_w,tray_d+2*corner_r,floor_t,corner_r);
                translate([-1,y0,-1]) cube([tray_w+2,d,floor_t+2]);
            }
            for(x=[0,tray_w-wall])
                intersection() {
                    translate([x,-wall,0]) rounded(wall,tray_d+2*wall,lip_side,wall/2);
                    translate([-1,y0,-1]) cube([tray_w+2,d,lip_side+2]);
                }
            if(front) front_rail();
            else for(y=ys) translate([tray_w,y,0]) boss();
        }
        for(y=ys) translate([tray_w,y,0]) pilot(insert_hole_d);
    }
}
module front_piece() {
    union() {
        deck_blank(true);
        for(x=sx) translate([x,split_y,0]) tongue();
    }
}
// One continuous pad surface. The small overlap above Z=0 fuses the
// step into the deck. Square rear corners give full bed contact.
module step_solid() {
    translate([0,block_y,-block_h])
        intersection() {
            rounded(tray_w,block_d+4,block_h+eps,4);
            cube([tray_w,block_d,block_h+eps]);
        }
}

// Rounded U opening in the deck AND upper block. The ramp closes the
// notch progressively in the upright print without a bridge across it.
// X comes from tray_w, excluding the right-hand bolt bosses and bins.
module cord_notch() {
    bottom = floor_t-cord_sink;
    intersection() {
        translate([cord_x-cord_clear_w/2,tray_d+eps,bottom])
            rotate([90,0,0]) rounded(cord_clear_w,cord_sink+5,cord_reach+2*eps,2);
        rotate([90,0,90]) linear_extrude(tray_w)
            polygon([[tray_d-cord_reach,floor_t],
                     [tray_d-cord_flat,bottom],[tray_d+1,bottom],
                     [tray_d+1,floor_t+1],[tray_d-cord_reach,floor_t+1]]);
    }
}
module back_piece() {
    difference() {
        union() {
            deck_blank(false);
            step_solid();
        }
        cord_notch();
        for(x=sx) translate([x,split_y,0]) socket();
    }
}
// Outlet edge on the build plate. Long edge parallel to bed travel.
// Print coordinates = [lip_side-Z, X, tray_d-Y]. Sockets face up.
module upright_back() {
    translate([lip_side,0,tray_d])
        rotate([0,0,90]) rotate([-90,0,0]) back_piece();
}
// Front edge on the build plate, long edge parallel to bed travel.
// Print coordinates = [Z, X, Y]. Tenons face up.
module upright_front() {
    rotate([90,0,90]) front_piece();
    // Bed sheet across the whole footprint. Trim it off after printing.
    translate([-foot_w,-foot_w,0]) rounded(lip_side+2*foot_w,bin_x+2*foot_w,foot_t,8);
}
module bin(pod) {
    h=pod?pod_h:sugar_h;
    ys=pod?pod_ys:sugar_ys;
    start=pod?pod_y:sugar_y;
    difference() {
        union() {
            difference() {
                rounded(bin_w,bin_d,h,corner_r);
                translate([wall,wall,floor_t]) rounded(bin_w-2*wall,bin_d-2*wall,h-floor_t+1,max(1,corner_r-wall));
            }
            translate([wall-1,8,0]) cube([reinforce+1,bin_d-16,strip_h]);
        }
        for(y=ys) translate([0,y-start,0]) bin_slot();
        // A 6 mm inter-bin gap cannot accept a finger. Access pods from outside.
        if(pod) translate([bin_w-wall-1,bin_d/2,h]) rotate([0,90,0]) cylinder(r=11,h=wall+2);
        else translate([bin_w/2,-1,h]) rotate([-90,0,0]) cylinder(r=11,h=wall+2);
    }
}
// Pad stock is preview geometry, never part of a print.
module supports(rows,bins=false,map=false) {
    if(!bins) {
        if(map) color("#197870") translate([0,block_y,0]) cube([tray_w,block_d,0.35]);
        if(show_pads || map) for(y=block_pad_centres)
            color("#e88c35") translate([block_pad_inset,y-pad_w/2,map?0.4:-block_h-low_pad_t])
                cube([block_pad_len,pad_w,map?0.35:low_pad_t]);
    }
    if(show_pads || map) for(p=rows)
        for(x=[p[0],p[1]])
            color("#e88c35") translate([x-pad_w/2,lo(p),map?0.4:-high_pad_t])
                cube([pad_w,p[3],map?0.35:high_pad_t]);
}
module map_view() {
    color("#e4ebee") translate([0,0,-1]) cube([tray_w,tray_d,1]);
    for(y=[pod_y,sugar_y]) color("#e4ebee") translate([bin_x,y,-1]) cube([bin_w,bin_d,1]);
    supports(main_rows,false,true);
    translate([bin_x,0,0]) supports(bin_rows,true,true);
    color("#bd4a28") translate([-3,step_y-0.4,0.1]) cube([bin_x+bin_w+6,0.8,0.25]);
    color("#375466") translate([0,split_y-0.35,0.1]) cube([tray_w,0.7,0.25]);
    for(f=feet) {
        xy=foot_pos(f);
        color([0.1,0.2,0.3,0.65]) translate([xy[0]-f[2]/2,xy[1]-f[3]/2,0.8]) cube([f[2],f[3],0.2]);
    }
}
module layout(below=false) {
    color("#315771") render(convexity=6) front_piece();
    color("#467795") render(convexity=6) back_piece();
    supports(main_rows);
    translate([bin_x+explode,0,0]) {
        color("#d3833c") translate([0,pod_y,0]) bin(true);
        color("#e5b35b") translate([0,sugar_y,0]) bin(false);
        supports(bin_rows,true);
    }
    if(!below) {
        if(show_mat) {
            color("#9ca7a9") translate([-6,-setback,-high_pad_t-6]) cube([bin_x+bin_w+12,flat_d,6]);
            color("#707f84") translate([-6,step_y,-high_pad_t-loaded_drop-6]) cube([bin_x+bin_w+12,lower_d,6]);
        }
        // Background envelope and cable path for inspecting fit.
        if(show_ghost) {
            %translate([body_x,body_y,floor_t]) rounded(keurig_w,keurig_d,keurig_h,10);
            %translate([cord_x-4,tray_d-1,floor_t]) cube([8,28,5]);
        }
    }
}
if(part=="assembly") layout();
else if(part=="underside") translate([0,tray_d,lip_side]) rotate([180,0,0]) layout(true);
else if(part=="pad_map") map_view();
else if(part=="tray_front") upright_front();
else if(part=="tray_back") upright_back();
else if(part=="pod_bin") bin(true);
else if(part=="sugar_bin") bin(false);
else assert(false,"Unknown part");

echo(str("Deck ",tray_w," x ",tray_d,", width with bins ",bin_x+bin_w,
    ", free inside width ",tray_w-2*wall,", first bin Y ",sugar_y,", rear bin Y ",pod_y));
echo(str("Front and rear body margins ",body_y," / ",tray_d-body_y-keurig_d,
    ", physical step Y ",step_y,", seam Y ",split_y,", block interval ",block_y,"..",block_y+block_d));
echo(str("Loaded drop ",loaded_drop,", rear block ",tray_w," x ",block_d," x ",block_h,
    ", front mat clearance after pod bin ",step_y-pod_y-bin_d));
echo(str("Cord X ",cord_x," +/- ",cord_clear_w/2,", integrated step ",block_h," mm"));
echo(str("Pad area mm^2 under front of deck / block / bins ",area(main_rows)," / ",3*block_pad_len*pad_w," / ",area(bin_rows),
    ", block strip Y centres ",block_pad_centres));

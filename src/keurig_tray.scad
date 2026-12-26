// Coffee tray v0.4 | 2027 Volvo VNL 860 | mm | OpenSCAD 2021.01+
// Derived from Jordan's nuniesmith/coffee-tray v0.3, 010a0b6.
// Parked use. The printed features and tape are not a vehicle restraint.
// Print the coupon first. Verify fixed foot locations, rib dimensions, pad stock,
// loaded step and insert fit before making the full-size parts.
// Origin = front left underside of deck. +X right, +Y toward outlets, +Z up.
// X/Y placement dimensions refer to the assembly, even for the back half.
// F5 for assembly and underside. Select ONE printable part and F6 to export.
// Assembly, underside and pad_map include nonprinted reference geometry.

/* [View or part] */
part = "assembly"; // [assembly, underside, pad_map, tray_front, tray_back, sugar_bin, pod_bin, rear_block, shim, lid, splice, foot_frame, coupon, pad_coupon, step_coupon]
show_ghost = true;
show_mat = false;
show_pads = true;
show_lids = false;
show_splices = false;    // optional inner wall reinforcement, one per side
explode = 0; // [0:1:55]
frame_index = 0;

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
joint_gap = 0.4;         // offset per mating face, tune on coupon
joint_r = 1.2;           // root and tip radius in plan view
first_layer_relief = 0.3; // extra clearance at the bed face of each socket
splice_len = 44;
splice_h = 12;
splice_t = 2;            // leaves 3 mm nominal side gap before bonding
bed = 220;
brim = 6;

/* [Brewer and optional separate locating frames] */
// Gray K-Mini Go. The cord exits rear centre. Open height 427, cove 184
// without drip tray. 1.24 L removable tank, 5.3 lb dry, 1520 W.
keurig_w = 114;
keurig_d = 287;          // manufacturer envelope with drip tray, cord excluded
keurig_h = 307;
clear_x = 5;
machine_shift_y = 0;     // shift from centred position, positive rearwards
cord_clear_w = 28;       // highlighted route only. Both ends of deck are open.
frame_clear = 0.8;       // clearance per edge around each foot
frame_wall = 2.4;
frame_h = 1.6;           // check underbody clearance including any mounting film
// Only after measuring. Each entry [centre X, centre Y, width X, depth Y].
// X/Y relative to the LEFT and FRONT extremes of the complete machine.
// One common datum, drip tray in place. Do not add removable drip tray feet.
// With feet=[] the floor is plain. One foot_frame per index can be printed
// later, bonded on top around a fixed foot. No drilling or slots in the deck.
feet = [];
make_frames = false;     // enable only after verifying vertical and side clearance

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
insert_hole_d = 4.0;     // provisional. Set from insert data sheet and coupon
insert_depth = 6.8;      // for the assumed 5.7 long M3 insert
slot_d = 3.4;
slot_cc = 6;             // actual distance between rounded-end centres
reinforce = 3;
sugar_ys = [21,52,82];
pod_ys = [122,153,183];
lid_clear = 0.4;
lid_t = 2.0;
band_w = 12;             // shallow lid-edge guides for an optional 10 mm elastic
band_recess = 1.2;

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
block_bond = 0.2;         // measure actual cured adhesive film over block
shim_t = 0.4;             // optional test shim, excluded from calculated height
rear_margin = 4;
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
block_d = tray_d-rear_margin-block_y;
have_drop = !is_undef(drop_left) && !is_undef(drop_right);
loaded_drop = have_drop ? (drop_left+drop_right)/2 : drop-front_crush+rear_crush;
have_ribs = !is_undef(rib_crest) && !is_undef(rib_pitch) && !is_undef(rib_height);
block_h = loaded_drop+high_pad_t-low_pad_t-block_bond;
block_pad_len = tray_w-2*block_pad_inset;
block_pad_centres = [for(k=[-1:1]) block_y+block_d/2+k*(pad_w+block_pad_gap)];
slot_top = mount_z+slot_cc/2+slot_d/2;
strip_h = mount_z+slot_cc/2+6;
main_rows = [main_front,main_join,main_mid,main_step];
bin_rows = [sugar_a,sugar_b,pod_a,pod_b];
sx = [tray_w/4,tray_w/2,3*tray_w/4];
function area(rows) = 2*pad_w*(rows[0][3]+rows[1][3]+rows[2][3]+rows[3][3]);
function foot_pos(f) = [body_x+f[0],body_y+f[1]];
function frame_size(f) = [f[2]+2*(frame_wall+frame_clear),f[3]+2*(frame_wall+frame_clear)];
function lo(r) = r[2]-r[3]/2;
function hi(r) = r[2]+r[3]/2;
function fits(w,d) = max(w,d)+2*brim <= bed;
function in_range(r,a,b) = lo(r)>=a && hi(r)<=b;
function across(r,w,diam) = r[0]>=diam/2+1 && r[1]<=w-diam/2-1 && r[1]-r[0]>=diam+1;

assert(is_undef(drop_left)==is_undef(drop_right),"Enter both loaded drops or leave both undef");
if(have_drop) {
    assert(min(drop_left,drop_right)>0,"Check loaded step measurements");
    echo(str("Loaded left/right difference ",abs(drop_left-drop_right)," mm. Check level before bonding."));
}
assert(have_ribs || (is_undef(rib_crest) && is_undef(rib_pitch) && is_undef(rib_height)),
       "Enter all three rib measurements together");
if(have_ribs) {
    assert(rib_crest>0 && rib_pitch>=rib_crest && rib_height>=0,"Check rib measurements");
    echo(str("Nominal crest fraction ",100*rib_crest/rib_pitch,
             "% for parallel ribs. Rib height ",rib_height," mm. Verify contact on the mat."));
}
assert(joint_r>0 && joint_r<=2 && first_layer_relief>=0 && first_layer_relief<=0.6,"Check joint relief");
assert(splice_t>0 && splice_t<clear_x && splice_h<=lip_side-floor_t && splice_len/2<min(split_y,tray_d-split_y),"Check splice size");
assert(band_recess>=0 && band_recess<wall && band_w>0 && band_w<bin_w-2*corner_r,"Check cover guides");
assert(fits(splice_len,splice_h) && fits(118+pad_w+7,96) && fits(30,32),"Accessory plus brim exceeds bed");
assert(setback>=0 && tray_d+setback<=flat_d+lower_d+0.001,"Deck exceeds selected shelf zone");
assert(body_y>=0 && body_y+keurig_d<=tray_d,"Brewer overhang. Recheck depth and shift");
assert(block_y>=step_y && rear_margin>=2 && block_h>0 && block_d>0 && block_y>=split_y+22,"Check rear block");
assert(block_d>=3*pad_w+2*block_pad_gap+2 && block_pad_len>0 && block_pad_inset>=2 && block_pad_gap>=0,"Three transverse pads do not fit. Adjust pad width or margin");
assert(fits(bin_x,split_y+20) && fits(bin_x,tray_d-split_y) && fits(bin_w,bin_d) && fits(tray_w,block_d),"Part plus brim exceeds bed");
assert(sugar_y>=0 && bin_gap>=0 && bin_w<=177.8 && pod_y+bin_d<=step_y-2,"Keep both bins fully on high mat with at least 2 mm rear clearance");
assert(sugar_y+bin_d<=split_y && split_y<=pod_y,"Keep the seam in the gap between bins");
assert(tray_w/4>24+2*joint_gap+3 && joint_gap>0,"Dovetail webs too narrow");
assert(wall>=3 && corner_r>=wall && corner_r<=8 && floor_t>=3 && clear_x>=0,"Wall, radius or floor out of range");
assert(insert_depth>0 && insert_depth<=wall+boss_t-2 && mount_z+insert_hole_d/2+3<=lip_side,"Check insert pocket and backing");
assert(mount_z-slot_cc/2-4>=floor_t && slot_top+1<strip_h,"Check slot and 8 mm washer clearance");
assert(min(sugar_ys)>sugar_y+13 && max(sugar_ys)<sugar_y+bin_d-13 && max(sugar_ys)+boss_w/2+root_flare<split_y,"Front hardware off bin or across seam");
assert(min(pod_ys)>pod_y+13 && max(pod_ys)<pod_y+bin_d-13 && min(pod_ys)-boss_w/2-root_flare>split_y,"Rear hardware off bin or across seam");
assert(min(high_pad_t,low_pad_t,pad_w)>0 && block_bond>=0,"Check loaded stack");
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
    xy=foot_pos(f); wh=frame_size(f);
    assert(f[0]>=f[2]/2 && f[1]>=f[3]/2 && f[0]+f[2]/2<=keurig_w && f[1]+f[3]/2<=keurig_d,
           "Foot outside the brewer envelope. Use brewer coordinates");
    if(make_frames || part=="foot_frame")
        assert(fits(wh[0],wh[1]) && xy[0]-wh[0]/2>=wall && xy[0]+wh[0]/2<=tray_w-wall && xy[1]-wh[1]/2>=0 && xy[1]+wh[1]/2<=tray_d,"Foot frame outside usable deck. Leave frame off or change size");
}

module rounded(w,d,h,r) {
    assert(w>0 && d>0 && h>0 && min(w,d)>=2*r);
    if (r==0) cube([w,d,h]);
    else linear_extrude(h) hull()
        for(x=[r,w-r],y=[r,d-r]) translate([x,y]) circle(r=r);
}
// Build one rounded 2D profile for the actual joint and the test pair.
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
    // Give the bottom two 0.20 mm layers extra room for first-layer flare.
    if(first_layer_relief>0) translate([0,0,-eps]) linear_extrude(0.4+eps)
        offset(delta=joint_gap+first_layer_relief) tongue_profile();
}
module splice() { rounded(splice_len,splice_h,splice_t,2); }
// A flared root transfers load to more of the wall. The working face is flat.
module boss() {
    hull() {
        translate([-1,-boss_w/2,0]) rounded(boss_t+1,boss_w,lip_side,3);
        translate([-1.6,-boss_w/2-root_flare,0]) cube([1.6,boss_w+2*root_flare,lip_side]);
    }
}
module pilot(d) {
    translate([boss_t-insert_depth,0,mount_z])
        rotate([0,90,0]) cylinder(h=insert_depth+eps,d=d);
}
module bin_slot() {
    hull() for(dz=[-slot_cc/2,slot_cc/2])
        translate([-1,0,mount_z+dz]) rotate([0,90,0]) cylinder(h=wall+reinforce+2,d=slot_d);
}
// Each half prints deck-down. No bottom recess, bridge, or integral skirt.
// A centred cord can leave the deck at floor level through the open rear.
module deck_blank(front) {
    y0=front?0:split_y;
    d=front?split_y:tray_d-split_y;
    ys=front?sugar_ys:pod_ys;
    difference() {
        union() {
            intersection() {
                rounded(tray_w,tray_d,floor_t,corner_r);
                translate([-1,y0,-1]) cube([tray_w+2,d,floor_t+2]);
            }
            for(x=[0,tray_w-wall])
                intersection() {
                    translate([x,0,0]) rounded(wall,tray_d,lip_side,wall/2);
                    translate([-1,y0,-1]) cube([tray_w+2,d,lip_side+2]);
                }
            for(y=ys) translate([tray_w,y,0]) boss();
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
module back_piece() {
    difference() {
        deck_blank(false);
        for(x=sx) translate([x,split_y,0]) socket();
    }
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
// Optional dust cover prints outside face down. Finger access via bin scoop.
// Loose seating skirt. Remove before moving the truck.
module lid() {
    a=wall+lid_clear;
    iw=bin_w-2*a; id=bin_d-2*a;
    union() {
        // Centre a thin removable fore-aft band in the clear space
        // between the pad columns. The lid itself is a loose dust cover.
        difference() {
            rounded(bin_w,bin_d,lid_t,corner_r);
            for(y=[-eps,bin_d-band_recess])
                translate([(bin_w-band_w)/2,y,-eps])
                    cube([band_w,band_recess+eps,lid_t+2*eps]);
        }
        translate([a,a,lid_t-eps]) difference() {
            rounded(iw,id,4+eps,2.5);
            translate([1.6,1.6,-1]) rounded(iw-3.2,id-3.2,6.5,1);
        }
    }
}
module frame(f) {
    size=frame_size(f);
    translate([-size[0]/2,-size[1]/2,0]) difference() {
        rounded(size[0],size[1],frame_h,2);
        translate([frame_wall,frame_wall,-1])
            rounded(size[0]-2*frame_wall,size[1]-2*frame_wall,frame_h+2,0);
    }
}
// Flat, single, full-width printable solid. No ribs, recesses or holes.
// Bond to underside only after checking the loaded step with the coupon.
module rear_block(h=block_h) { rounded(tray_w,block_d,h,4); }

// Coupon plate. One/two/three dots correspond to the pilot array below.
// A plain strip tests contact with a 25 x 60 pad. Test step with straightedge.
pilot_trials=[4.0,4.1,4.2];
module pad_coupon() { rounded(pad_w+7,70,4,2); }
module step_coupon() { rounded(30,32,block_h,2); }
module coupon() {
    assert(wall==4 && boss_t==8 && boss_w==24 && pad_w<=30,"Plate layout uses stock wall, boss and pad widths");
    // A section of the main wall with the very same boss/pilot modules.
    difference() {
        union() {
            cube([16,96,floor_t]);
            translate([16-wall,0,0]) cube([wall,96,lip_side]);
            for(i=[0:2]) translate([16,16+32*i,0]) boss();
        }
        for(i=[0:2]) {
            translate([16,16+32*i,0]) pilot(pilot_trials[i]);
            for(j=[0:i]) translate([20,16+32*i+3*(j-i/2),lip_side-0.8]) cylinder(d=1.7,h=1);
        }
    }
    // Single male/female pair, drop together from above.
    translate([32,0,0]) {
        cube([36,14,floor_t]);
        translate([18,14,0]) tongue();
        difference() {
            translate([0,42,0]) cube([36,32,floor_t]);
            translate([18,42,0]) socket();
        }
    }
    translate([76,0,0]) difference() {
        union() {
            cube([24,24,floor_t]); cube([wall,24,24]);
            cube([wall+reinforce,24,strip_h]);
        }
        translate([0,12,0]) bin_slot();
    }
    translate([76,34,0]) step_coupon();
    translate([118,0,0]) pad_coupon();
}

// Preview geometry. Orange = nonprinted pads, turquoise = single rear block.
module supports(rows,bins=false,map=false) {
    if(!bins) {
        color("#197870") translate([0,block_y,map?0:-block_bond-block_h])
            rear_block(map?0.35:block_h);
        if(!map && block_bond>0 && show_pads)
            color("#59646c") translate([0,block_y,-block_bond]) rear_block(block_bond);
        if(show_pads || map) for(y=block_pad_centres)
            color("#e88c35") translate([block_pad_inset,y-pad_w/2,map?0.4:-block_bond-block_h-low_pad_t])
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
    if(show_splices) for(x=[wall,tray_w-wall-splice_t])
        color("#99bace") translate([x,split_y-splice_len/2,(lip_side+floor_t-splice_h)/2])
            rotate([90,0,90]) splice();
    translate([bin_x+explode,0,0]) {
        color("#d3833c") translate([0,pod_y,0]) bin(true);
        color("#e5b35b") translate([0,sugar_y,0]) bin(false);
        supports(bin_rows,true);
        if(show_lids) for(p=[false,true])
            color("#394d58") translate([0,(p?pod_y:sugar_y)+bin_d,(p?pod_h:sugar_h)+lid_t])
                rotate([180,0,0]) lid();
    }
    if(!below) {
        if(show_mat) {
            color("#9ca7a9") translate([-6,-setback,-high_pad_t-6]) cube([bin_x+bin_w+12,flat_d,6]);
            color("#707f84") translate([-6,step_y,-high_pad_t-loaded_drop-6]) cube([bin_x+bin_w+12,lower_d,6]);
        }
        if(make_frames) for(f=feet) {
            xy=foot_pos(f);
            color("#2a333a") translate([xy[0],xy[1],floor_t]) frame(f);
        }
        // Background only. The envelope, cord and step line never cut a solid.
        if(show_ghost) {
            %translate([body_x,body_y,floor_t]) rounded(keurig_w,keurig_d,keurig_h,10);
            %translate([(tray_w-cord_clear_w)/2,tray_d-1,floor_t]) cube([cord_clear_w,28,5]);
        }
    }
}
if(part=="assembly") layout();
else if(part=="underside") translate([0,tray_d,lip_side]) rotate([180,0,0]) layout(true);
else if(part=="pad_map") map_view();
else if(part=="tray_front") front_piece();
else if(part=="tray_back") translate([0,-split_y,0]) back_piece();
else if(part=="pod_bin") bin(true);
else if(part=="sugar_bin") bin(false);
else if(part=="rear_block") rear_block();
else if(part=="shim") rear_block(shim_t);
else if(part=="lid") lid();
else if(part=="splice") splice();
else if(part=="coupon") {
    // The exporter builds one frame per confirmed fixed foot when enabled.
    echo(str("FOOT_FRAMES=",make_frames?len(feet):0));
    coupon();
}
else if(part=="step_coupon") step_coupon();
else if(part=="pad_coupon") pad_coupon();
else if(part=="foot_frame") {
    assert(frame_index>=0 && frame_index<len(feet),"Enter the measured fixed feet first and choose a frame_index");
    f=feet[frame_index]; wh=frame_size(f);
    translate([wh[0]/2,wh[1]/2,0]) frame(f);
} else assert(false,"Unknown part");

echo(str("Deck ",tray_w," x ",tray_d,", width with bins ",bin_x+bin_w,
    ", free inside width ",tray_w-2*wall,", first bin Y ",sugar_y,", rear bin Y ",pod_y));
echo(str("Front and rear body margins ",body_y," / ",tray_d-body_y-keurig_d,
    ", physical step Y ",step_y,", seam Y ",split_y,", block interval ",block_y,"..",block_y+block_d));
echo(str("Loaded drop ",loaded_drop,", rear block ",tray_w," x ",block_d," x ",block_h,
    ", front mat clearance after pod bin ",step_y-pod_y-bin_d));
echo(str("Pad area mm^2 under front of deck / block / bins ",area(main_rows)," / ",3*block_pad_len*pad_w," / ",area(bin_rows),
    ", block strip Y centres ",block_pad_centres));

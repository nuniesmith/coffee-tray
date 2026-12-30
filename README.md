# Keurig K-Mini Go tray v0.4

Four prints for the wardrobe top in a 2027 Volvo VNL 860. The back tray
includes the full-width step and a centred opening for the power cord.
Both open bins sit entirely on the flat front section.

**Already printed the v0.4 bins?** Keep them. Download only
[tray_front.stl](stl/v0.4/tray_front.stl) and
[tray_back.stl](stl/v0.4/tray_back.stl). All six mounting positions are
unchanged. Print both standing on end as supplied, the front on its front
edge and the back on its outlet edge. **Already printed the v0.4 back?**
Keep it. Only the front has changed and the dovetails are the same.

[Cab guide and full-size pad template](docs/v0.4-cab-guide.pdf) ·
[OpenSCAD model](src/keurig_tray.scad) ·
[All four STLs](stl/v0.4/)

The PDF guide predates the upright front. Where it says to print the front
flat, or lists it as 140 × 122 × 20, follow this page instead.

| Assembled | Underside | Back in print orientation | Front in print orientation |
| --- | --- | --- | --- |
| ![Open sugar and pod bins on the front flat](images/v0.4/assembly.png) | ![Full-width integral step with orange tape positions](images/v0.4/underside.png) | ![Dovetail sockets up and cord notch at the bed](images/v0.4/upright.png) | ![Dovetail tenons up and front edge at the bed](images/v0.4/upright_front.png) |

## Print one of each

All dimensions are in mm. Print at 100% scale. The table includes the
mounting bosses and tenons. Each part fits a 220 × 220 bed with a 6 mm brim.

| File | Exported X × Y × Z | With brim, X × Y | Orientation |
| --- | --- | --- | --- |
| [Tray front](stl/v0.4/tray_front.stl) | 40 × 160 × 122 | Built in | Front edge down, tenons up |
| [Tray back with step](stl/v0.4/tray_back.stl) | 32.4 × 140 × 188 | 44.4 × 152 | Rear edge down, sockets up |
| [Sugar bin](stl/v0.4/sugar_bin.stl) | 96 × 95 × 56 | 108 × 107 | Open side up |
| [Pod bin](stl/v0.4/pod_bin.stl) | 96 × 95 × 72 | 108 × 107 | Open side up |

Use **0.20 mm layers**, **20 mm/s first layer**, **4–5 perimeters**,
**25% gyroid**, **5 top and 5 bottom solid layers** and a **6 mm brim**.
PETG for fitting, ASA for the final parts with a suitable enclosed,
ventilated setup. The files were test-sliced with supports off. Check
the small horizontal insert holes in the slicer.

Keep both tray halves upright with the long bed contact parallel to Y on
the Ender-3 Neo. The front STL includes a 0.4 mm bed sheet reaching
10 mm past the part, so turn the slicer's brim off for it and trim the
sheet off flush with a knife afterwards. On the back, the block and the rear edge sit together on the bed. Keep
the brim attached throughout the print and reduce acceleration if the
188 mm tall part sways. Laying the back flat leaves a large unsupported
area. Remove any brim inside the cord opening after printing.

## Fit and assembly

- The gray K-Mini Go measures 114 × 287 × 307 closed, 427 tall with
  the handle open. The cove is 184 high without the drip tray. The
  removable tank holds 1.24 L. Dry weight is 5.3 lb and rated power
  is 1520 W. Check the cab circuit and inverter capacity before brewing.
- The open-ended deck is 132 × 290 with 4 mm walls and floor. Its
  124 mm clear width leaves 5 mm per side. Centring the brewer puts
  its ends 1.5 mm inside the deck. The assembly spans 236 with bins.
  The notch is 28 wide, 12 into the rear edge and 6 below the deck
  surface, centred on the brewer at X = 66. The underside stays intact.
- From the front left underside, X runs right and Y runs toward the
  outlets. Dry-fit all three dovetails from above at Y = 102, check
  the deck is flush and bond the seam with a compatible adhesive.
  The step is part of the back print and needs no glue.
- Fit **six M3 heat-set inserts** in the right bosses. The assumed
  inserts are 5.7 long, with 4.0 diameter pilots 6.8 deep. Match the
  insert supplier's specification. Start with **six M3 × 12 screws**
  and **six 8 mm OD washers**. Check for bottoming before tightening.
  The slots give ±3 of vertical adjustment. Seat the bins on the mat.
- Sugar sits at Y = 4–99, pods at Y = 105–200. The fastener axes are
  12 above the underside at Y = 21, 52, 82 and 122, 153, 183.
  The rear bin ends 3.2 before the step.
- The front flat is 203.2 deep, followed by 88.9 of lower surface.
  The chosen 292.1 zone leaves 2.1 behind the deck. The integral rear
  block spans Y = 206–290 and measures 132 × 84 × 12.4. Three 124 × 25
  tape strips fit across it. The 12.4 projection assumes a 12.7 drop,
  0.3 extra compression on the front mat and equal tape thicknesses.
  Dry-fit before bonding and make sure the brewer sits level, the cord
  moves freely and the drip tray slides out.

**Parked use only.** Physical fit and adhesion are unverified. Treat
3M VHB 5952 on ribbed rubber as a positioning trial. Tape has no
verified travel rating here. Let the brewer cool, unplug it, empty the
tank and drip tray, and secure the brewer, organizer and contents for travel.

## Optional adjustments

The supplied files use the defaults. No foot measurements are needed to
generate them. In [the SCAD](src/keurig_tray.scad), set `part` to
`assembly`, `underside` or `pad_map` to inspect the layout. Turn on
`show_ghost` for the brewer outline in the assembly preview. To customize
a part, select its file stem, render with F6 and export.

- `feet = []` optionally adds measured contact patches to the pad map
  as `[centre X, centre Y, width, depth]` from the brewer's front left.
- `drop_left` and `drop_right` together override the estimated loaded
  drop. `high_pad_t` and `low_pad_t` adjust the tape thicknesses.
- `rib_crest`, `rib_pitch` and `rib_height` are optional contact notes.
  The guide includes a worksheet and full-size paper templates.

## Automated exports

With OpenSCAD 2021.01+ and Python 3.9+ installed, run
`python3 scripts/export_stls.py` from the repository root. The
[workflow](.github/workflows/export-stls.yml) checks exports on every
pull request with read-only access. A push to main that changes any
SCAD file regenerates the four STLs. The bot commits changed exports
using the built-in GitHub token. SCAD path filters and the skip marker
prevent repeat runs.

Each render starts in a temporary directory. OpenSCAD errors and warnings,
empty files, invalid binary sizes, open edges, disconnected shells and
size violations fail the build. [v0.3 exports](stl/v0.3/) are historical.

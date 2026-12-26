# Keurig wardrobe tray v0.4

Parametric OpenSCAD tray for a 2027 Volvo VNL 860 sleeper. Two bolt-on
bins sit entirely on the high front mat. One full-width block levels
the brewer deck over the lower rear surface.

**Fit prototype for parked use.** Start with the [six-piece test coupon](stl/v0.4/coupon.stl)
and the [cab guide and full-size pad template](docs/v0.4-cab-guide.pdf).
The parts have been rendered and sliced. Physical fit and adhesion still need
testing. The tray, pads and optional foot frames provide no rated travel
restraint. Before driving, unplug and cool the brewer, empty the reservoir
and drip tray, and stow the brewer and organizer securely.

| Assembly | Underside |
| --- | --- |
| ![Both bins on the front section of the deck](images/v0.4/assembly.png) | ![Single teal rear block and orange pad locations](images/v0.4/underside.png) |

## Brewer and layout

Gray **Keurig K-Mini Go**, 114 × 287 × 307 mm closed, 427 mm handle open,
184 mm cove height without the drip tray. The removable rear tank holds
1.24 L. Dry weight is 5.3 lb and rated power is 1520 W. Check the cab
circuit and inverter rating before use. The cord exits the rear centre.

The fixed rubber mat has a 203.2 mm high section followed by an 88.9 mm
lower section across the full width. The 292.1 mm depth is the chosen
zone. The surface continues behind it. Trial 3M VHB 5952 for parked
positioning only. Test adhesion on the ribs and after hot parking.

All dimensions are in millimetres. The origin is the front left corner
of the deck underside. X increases to the right and Y runs toward the outlets.

| Part | Print size (W × D × H) | Position along Y |
| --- | --- | --- |
| Front tray | 140 × 122 × 20 | 0–102 plus three 20 mm tenons |
| Back tray | 140 × 188 × 20 | 102–290 |
| Sugar bin | 96 × 95 × 56 | 4–99 |
| Pod bin | 96 × 95 × 72 | 105–200 |
| Rear block | 132 × 80 × 12.2 | 206–286 |

The 132 × 290 deck has a 124 mm clear width and open ends for drip
tray access and the centred rear cord. The assembly spans 236 mm with
the bins. The 102 mm seam lies in the 6 mm gap between bins. Each bin
bolts to one tray half. The pod bin ends 3.2 mm before the measured step
at Y = 203.2. Only the brewer deck crosses the step.

## Before printing full-size parts

1. Print pages 4 and 5 of the guide on US Letter at 100% and check both
   100 mm scales. The paper join and printed tray seam are independent.
2. Record the three outstanding measurements below in [the source](src/keurig_tray.scad).
3. Print the coupon before any full-size parts. Check the rounded joint,
   slide travel, tape contact and block height. The one-, two- and three-dot
   pilots are 4.0, 4.1 and 4.2 mm. Match the insert manufacturer's specification.

### Truck measurements in mm

- **Feet** — Leave `feet = []` until measured. Each row is
  `[centre X, centre Y, width, depth]` from the brewer's left and front
  extremes with the drip tray installed. X runs right and Y toward the
  reservoir. Trace with and without the drip tray using the same datum.
  Enter only fixed feet. Inspect `pad_map` to adjust the four main pad rows.
  For optional frames, measure the gap to the housing beside each foot,
  allow for mounting film, set `frame_h` and enable `make_frames` only if clear.
- **Loaded step** — Enter `drop_left` and `drop_right` from the loaded
  front rib crests to the lower surface at each edge of the block, excluding tape.
  Their mean replaces the provisional 12.4 mm drop (12.7 minus 0.3 mm crush).
  Check both sides for rocking before bonding. Block height equals loaded
  drop plus `high_pad_t` minus `low_pad_t` minus `block_bond`. The default
  1.1 mm pads and 0.2 mm glue film yield 12.2 mm. Adjust for actual thicknesses.
- **Ribs** — Measure perpendicular to the ribs. Enter flat crest width in
  `rib_crest`, centre spacing in `rib_pitch`, and peak-to-valley height in
  `rib_height`. These inform the contact report only. The loaded step
  already includes the ribs.

## Parts and print settings

Print one of each of the five parts in the table. Use six M3 heat-set
inserts (5.7 mm long assumed), six M3 × 12 screws, six 8 mm OD washers,
compatible glue and pad stock. Optional parts are two identical lids,
two internal splice plates and a 0.4 mm test shim. The six-piece coupon
includes the step and pad samples, also available as separate exports.

| Setting | Value |
| --- | --- |
| Material | PETG for fitting, ASA for final parts |
| Layer height | 0.20 mm |
| First layer | 20 mm/s |
| Perimeters | 4–5 |
| Infill | 25% gyroid |
| Solid layers | 5 top and 5 bottom |
| Bed and brim | 220 × 220 mm, 6 mm brim per side |

## Print and assembly

Open [the model](src/keurig_tray.scad) in OpenSCAD 2021.01 or later.
Use `assembly`, `underside` and `pad_map` for previews. Select one
printable `part`, render with F6 and export. To regenerate the coupon
from the repository root, run

```sh
openscad -D 'part="coupon"' --export-format binstl -o coupon.stl src/keurig_tray.scad
```

- [v0.4 STLs](stl/v0.4/) use the default parameters. Re-export affected
  parts after changing dimensions. [v0.3 STLs](stl/v0.3/) remain available.
- Print the tray halves and rear block flat and the bins open side up.
  Each fits a 220 × 220 bed with a 6 mm brim. Use PETG for fitting or ASA
  for more heat margin if the printer can produce flat, well-bonded parts.
- Lower the three tenons into the sockets from above. Check both deck
  halves sit flush before gluing. Bond the rear block under the back half
  after checking level. The three transverse pad positions are 124 × 25 each.
- Fit six M3 heat-set inserts before mounting the bins. Test M3 × 12 screws
  with 8 mm OD washers. The 3.4 mm slots provide ±3 mm nominal adjustment.
- The optional `lid` is a dust cover shared by both bins. The `shim` is a
  separate 0.4 mm test piece. Generate `foot_frame` only after measuring
  the corresponding fixed foot and checking underbody clearance.
- Optional 44 × 12 × 2 mm splice plates sit on the inner walls across
  Y = 102. Check the remaining 3 mm clearance on each side before bonding.
  The lid guides accept a thin 10 mm elastic loop front to back between
  the pad columns. Verify it clears the mat and leaves the bin level.

## Automated exports

Run `python3 scripts/export_stls.py` from the repository root with
OpenSCAD and Python 3 installed. The [workflow](.github/workflows/export-stls.yml)
checks every pull request with read-only access. Changes to SCAD files
on main regenerate [the STL set](stl/v0.4/) headlessly. The bot commits
only changed exports using the built-in GitHub token. The SCAD path filter
and skip marker prevent repeat runs.

Every render starts in a temporary directory. OpenSCAD errors, warnings,
missing or empty meshes, invalid binary sizes and bed overflows fail the build.
The exporter normalizes triangle order for repeatable files. Foot frames
are generated only for measured entries with `make_frames` enabled.

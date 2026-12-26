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

## Layout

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
2. Verify the brewer footprint with and without the drip tray. The default
   287 mm depth leaves 1.5 mm at each end. Record each fixed foot as
   `[centre X, centre Y, width, depth]` relative to the brewer's left and
   front edges with the drip tray installed. Enter the measurements in
   `feet` and check `pad_map` before positioning pads.
3. Measure the loaded step at both sides. The nominal drop is 12.7 mm.
   The 12.2 mm block assumes 0.3 mm more compression at the front, equal
   1.1 mm pads and a 0.2 mm glue line. If using the loaded difference for
   `drop`, set both crush values to zero. Dry-fit the block before bonding.
4. Check the dovetail, insert fit, slot travel, pad contact and step height
   with the coupon. The one-, two- and three-dot pilots are 4.0, 4.1 and
   4.2 mm in diameter. Match the pocket to the actual insert.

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

# coffee-tray

3D-printed tray to mount a Keurig on top of the wardrobe in a 2027 Volvo
VNL 860 sleeper, with side containers for coffee pods and sugar packets.

![Assembly](images/assembly.png)
![Exploded](images/exploded.png)

## Status

**v0.3 concept model — not print-ready yet.** Waiting on exact wardrobe
measurements: usable width × depth on top, where the rear surface steps
down and by how much, and overhead clearance for the open Keurig handle
(427 mm). The model is parametric (`src/keurig_tray.scad`), so those
numbers drop straight into the parameter block at the top of the file.

## Design

Keurig footprint 114 × 287 mm, 307 mm tall. It sits front-facing with the
reservoir toward the back of the wardrobe (outlets above).

- **Main tray 132 × 305 mm**, 5 mm clearance per side, 4 mm walls, 4 mm
  floor. Low 12 mm front lip (drip tray / mug access), 20 mm side walls,
  26 mm back wall with a cable notch.
- **Prints in two halves** to fit a 220 × 220 mm bed (Ender-3 Neo):
  front half 140 × 170 mm, back half 140 × 155 mm (width includes the
  bin-mount bosses). Halves join with three dovetail tenons in the floor
  plus glue.
- **Stepped underside:** the rear of the wardrobe top drops ~12.7 mm
  (0.5") below the front rubber mat. The back half of the tray has a
  perimeter skirt and ribs reaching down that far, so the Keurig sits
  level. `step_drop` is a parameter.
- **Side containers** (pod bin 72 mm tall at the back, sugar bin 56 mm at
  the front), each 96 × 146 mm, single open bins with no dividers.
  Total footprint with containers: 236 × 305 mm.
- **Container mounting:** 3 boss pads per container on the tray's right
  wall, each with a blind pocket for an M3 heat-set insert (pocket sized
  for the common ~4.6 mm OD × 5.7 mm insert: 4.0 mm hole, 6.2 mm deep —
  adjust `insert_hole_d` / `insert_depth` for other inserts). M3 bolts
  pass through vertical slots in the container wall (3.4 × 12 mm, ±5 mm
  height adjustment) into the inserts. Sugar bin bolts to the front tray
  half, pod bin to the back half.
- **Strap slots** in both tray side walls for a hook-and-loop strap over
  the Keurig body.

## Mounting to the truck

Double-sided tape (VHB) under the tray, and tape the Keurig to the tray.
Tape alone is not a crash restraint for a 307 mm tall appliance — use the
strap slots. Note VHB on ribbed rubber can peel in heat; clean both
surfaces and consider tape pads on the flat areas only.

## Print notes

- **PETG or ASA, not PLA** — a parked cab in summer softens PLA.
- All four parts print flat, no supports expected. The back half's
  underside ribs bridge across the floor skin.
- Press the heat-set inserts into the boss pads before bolting the
  containers on. Hardware: 6× M3 heat-set inserts, 6× M3×12 bolts with
  washers.

## Files

- `src/keurig_tray.scad` — parametric OpenSCAD source.
  `part = "assembly" | "tray_front" | "tray_back" | "pod_bin" | "sugar_bin"`,
  plus `show_ghost` (Keurig outline) and `explode` for previews.
- `stl/v0.3/` — exported STLs for the current version.
- `images/` — assembly and exploded renders.

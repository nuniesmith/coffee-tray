"""Build the v0.4 STL set with headless OpenSCAD and Python's standard library."""

import math
import os
from pathlib import Path
import re
import struct
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
MODEL = ROOT / "src" / "keurig_tray.scad"
OUTPUT = ROOT / "stl" / "v0.4"
PARTS = (
    "tray_front", "tray_back", "rear_block", "pod_bin", "sugar_bin", "lid",
    "splice", "shim", "pad_coupon", "step_coupon", "coupon",
)
BED, BRIM = 220, 6
FACET = struct.Struct("<12fH")


def check_stl(path):
    """Check the actual vertices and give identical geometry a stable file order."""
    if not path.is_file() or path.stat().st_size <= 84:
        raise RuntimeError(f"{path.name}: missing or empty STL")
    data = path.read_bytes()
    count, = struct.unpack_from("<I", data, 80)
    if count == 0 or len(data) != 84 + count * FACET.size:
        raise RuntimeError(f"{path.name}: invalid triangle count or truncated STL")
    points = []
    faces = []
    for facet in FACET.iter_unpack(data[84:]):
        if not all(math.isfinite(v) for v in facet[:12]):
            raise RuntimeError(f"{path.name}: non-finite coordinate or normal")
        # Rotate vertices cyclically to preserve winding. Never reverse a face.
        v = (facet[3:6], facet[6:9], facet[9:12])
        points.extend(v)
        a, b, c = min(v, v[1:] + v[:1], v[2:] + v[:2])
        faces.append(FACET.pack(*facet[:3], *a, *b, *c, facet[-1]))

    dx, dy, dz = (max(axis) - min(axis) for axis in zip(*points))
    if min(dx, dy, dz) <= 0 or max(dx, dy) + 2 * BRIM > BED + 0.001:
        raise RuntimeError(f"{path.name}: invalid bounds or too big with {BRIM} mm brim")
    header = f"Coffee tray v0.4 | {path.stem} | mm".encode("ascii").ljust(80, b" ")
    path.write_bytes(header + data[80:84] + b"".join(sorted(faces)))
    print(f"{path.name}: {dx:g} x {dy:g} x {dz:g} mm, {count} faces, {len(data)} bytes",
          flush=True)


def render(directory, part, index=None):
    name = part if index is None else f"{part}_{index}"
    path = directory / f"{name}.stl"
    command = ["openscad", "--hardwarnings", "--export-format", "binstl",
               "-D", f'part="{part}"', "-o", str(path)]
    if index is not None:
        command.extend(["-D", f"frame_index={index}"])
    result = subprocess.run(command + [str(MODEL)], stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, text=True, timeout=180)
    # Some versions can emit errors but exit successfully if a partial solid exists.
    if result.returncode or re.search(r"ERROR:|WARNING:|Parser error|Simple:\s+no",
                                      result.stdout, re.IGNORECASE):
        raise RuntimeError(f"{name}: OpenSCAD failed ({result.returncode})\n{result.stdout}")
    check_stl(path)
    return result.stdout


def main():
    os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
    subprocess.run(["openscad", "--version"], check=True)
    OUTPUT.mkdir(parents=True, exist_ok=True)
    # Existing tracked meshes cannot satisfy the checks for a new render.
    with tempfile.TemporaryDirectory(dir=OUTPUT.parent) as tmp:
        stage = Path(tmp)
        for part in PARTS:
            log = render(stage, part)
            if part == "coupon":
                match = re.search(r'FOOT_FRAMES=(\d+)', log)
                if not match:
                    raise RuntimeError("Missing foot frame count from the model")
                for index in range(int(match[1])):
                    render(stage, "foot_frame", index)
        for old in OUTPUT.glob("foot_frame_*.stl"):
            if not (stage / old.name).exists():
                old.unlink()
        for path in sorted(stage.glob("*.stl")):
            path.replace(OUTPUT / path.name)


if __name__ == "__main__":
    main()

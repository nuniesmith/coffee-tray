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
PARTS = ("tray_front", "tray_back", "pod_bin", "sugar_bin")
# Retire only the earlier v0.4 generated files, after all new meshes pass.
RETIRED = ("rear_block", "lid", "splice", "shim", "pad_coupon", "step_coupon", "coupon")
BED, BRIM, MAX_HEIGHT = 220, 6, 250
FACET = struct.Struct("<12fH")


def check_shell(name, triangles):
    """Each file is a single part. Catch detached blocks and open seams."""
    edges = {}
    for index, (a, b, c) in enumerate(triangles):
        for edge in ((a, b), (b, c), (c, a)):
            if edge[0] == edge[1] or edge in edges:
                raise RuntimeError(f"{name}: repeated or degenerate directed edge")
            edges[edge] = index
    neighbours = [[] for _ in triangles]
    for (a, b), index in edges.items():
        if (b, a) not in edges:
            raise RuntimeError(f"{name}: open edge")
        neighbours[index].append(edges[b, a])

    seen = set()
    pending = [0]
    while pending:
        index = pending.pop()
        if index not in seen:
            seen.add(index)
            pending.extend(neighbours[index])
    if len(seen) != len(triangles):
        raise RuntimeError(f"{name}: disconnected shells")


def check_stl(path):
    """Check the actual vertices and give identical geometry a stable file order."""
    if not path.is_file() or path.stat().st_size <= 84:
        raise RuntimeError(f"{path.name}: missing or empty STL")
    data = path.read_bytes()
    count, = struct.unpack_from("<I", data, 80)
    if count == 0 or len(data) != 84 + count * FACET.size:
        raise RuntimeError(f"{path.name}: invalid triangle count or truncated STL")
    triangles = []
    faces = []
    for facet in FACET.iter_unpack(data[84:]):
        if not all(math.isfinite(v) for v in facet[:12]):
            raise RuntimeError(f"{path.name}: non-finite coordinate or normal")
        # Rotate vertices cyclically to preserve winding. Never reverse a face.
        v = (facet[3:6], facet[6:9], facet[9:12])
        triangles.append(v)
        a, b, c = min(v, v[1:] + v[:1], v[2:] + v[:2])
        faces.append(FACET.pack(*facet[:3], *a, *b, *c, facet[-1]))

    check_shell(path.name, triangles)
    points = (point for triangle in triangles for point in triangle)
    axes = list(zip(*points))
    dx, dy, dz = (max(axis) - min(axis) for axis in axes)
    if dz > MAX_HEIGHT or abs(min(axes[2])) > 0.001:
        raise RuntimeError(f"{path.name}: exceeds Z limit or does not sit on the bed")
    if min(dx, dy, dz) <= 0 or max(dx, dy) + 2 * BRIM > BED + 0.001:
        raise RuntimeError(f"{path.name}: invalid bounds or too big with {BRIM} mm brim")
    header = f"Coffee tray v0.4 | {path.stem} | mm".encode("ascii").ljust(80, b" ")
    path.write_bytes(header + data[80:84] + b"".join(sorted(faces)))
    print(f"{path.name}: {dx:g} x {dy:g} x {dz:g} mm, {count} faces, {len(data)} bytes",
          flush=True)


def render(directory, part):
    path = directory / f"{part}.stl"
    command = ["openscad", "--hardwarnings", "--export-format", "binstl",
               "-D", f'part="{part}"', "-o", str(path)]
    result = subprocess.run(command + [str(MODEL)], stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, text=True, timeout=180)
    # Some versions can emit errors but exit successfully if a partial solid exists.
    if result.returncode or re.search(r"ERROR:|WARNING:|Parser error|Simple:\s+no",
                                      result.stdout, re.IGNORECASE):
        raise RuntimeError(f"{part}: OpenSCAD failed ({result.returncode})\n{result.stdout}")
    check_stl(path)


def main():
    os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
    subprocess.run(["openscad", "--version"], check=True)
    OUTPUT.mkdir(parents=True, exist_ok=True)
    # Existing tracked meshes cannot satisfy the checks for a new render.
    with tempfile.TemporaryDirectory(dir=OUTPUT.parent) as tmp:
        stage = Path(tmp)
        for part in PARTS:
            render(stage, part)
        for part in RETIRED:
            (OUTPUT / f"{part}.stl").unlink(missing_ok=True)
        for old in OUTPUT.glob("foot_frame_*.stl"):
            old.unlink()
        for path in sorted(stage.glob("*.stl")):
            path.replace(OUTPUT / path.name)


if __name__ == "__main__":
    main()

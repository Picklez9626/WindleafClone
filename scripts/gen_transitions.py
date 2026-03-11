"""Generate transition tiles between terrain pairs by blending seamlessly tileable textures."""
from PIL import Image
import numpy as np
import os

SIZE = 256
TILE_DIR = "assets/img/tiles"
OUT_DIR = "assets/img/transitions"

# Terrain pairs: (base, overlay, label)
PAIRS = [
    ("grass.png", "stone_floor.png", "grass_stone"),
    ("grass.png", "dirt_path.png",   "grass_dirt"),
    ("dirt_path.png", "stone_floor.png", "dirt_stone"),
]

DIRECTIONS = ["east", "west", "north", "south", "se_corner", "sw_corner", "ne_corner", "nw_corner",
              "ew_corridor", "ns_corridor",
              "end_north", "end_south", "end_east", "end_west",
              "cap_north", "cap_south", "cap_east", "cap_west",
              "cap2_north", "cap2_south", "cap2_east", "cap2_west",
              "elbow_nw", "elbow_ne", "elbow_sw", "elbow_se",
              "turn_ne", "turn_nw", "turn_se", "turn_sw",
              "tee_north", "tee_south", "tee_east", "tee_west",
              "cross"]


def load_tile(path):
    return Image.open(path).convert("RGB").resize((SIZE, SIZE), Image.BILINEAR)


def make_tileable(img):
    """Make a texture seamlessly tileable using offset-and-blend.
    Original image: good center, bad edges (seams when tiled).
    Shifted image: good edges, bad center.
    Blend them: take center from original, edges from shifted."""
    arr = np.array(img, dtype=np.float32)
    h, w = arr.shape[:2]

    # Shift by half — moves edge seams to the center
    shifted = np.roll(np.roll(arr, h // 2, axis=0), w // 2, axis=1)

    # Mask: 0 at center (keep original), 1 at edges (use shifted)
    ys = np.abs(np.linspace(-1, 1, h))
    xs = np.abs(np.linspace(-1, 1, w))
    xg, yg = np.meshgrid(xs, ys)
    mask = np.maximum(xg, yg)
    # Smoothstep for clean blend
    mask = mask * mask * (3 - 2 * mask)
    mask = mask[:, :, np.newaxis]

    result = arr * (1 - mask) + shifted * mask
    return Image.fromarray(result.astype(np.uint8))


def blend_with_gradient(base, overlay, gradient):
    """Blend base and overlay using a gradient mask (0=base, 255=overlay)."""
    b = np.array(base, dtype=np.float32)
    o = np.array(overlay, dtype=np.float32)
    mask = np.array(gradient, dtype=np.float32)[:, :, np.newaxis] / 255.0
    result = b * (1 - mask) + o * mask
    return Image.fromarray(result.astype(np.uint8))


def make_gradient(direction):
    """Create a gradient mask. Uses max() for corners so edges align perfectly."""
    xs = np.linspace(0, 1, SIZE)
    ys = np.linspace(0, 1, SIZE)
    xg, yg = np.meshgrid(xs, ys)

    if direction == "east":
        arr = xg
    elif direction == "west":
        arr = 1.0 - xg
    elif direction == "south":
        arr = yg
    elif direction == "north":
        arr = 1.0 - yg
    # Corners use multiply — stone concentrated in one quadrant, blending on 2 sides
    elif direction == "se_corner":
        arr = xg * yg                     # stone bottom-right, blend left+top
    elif direction == "sw_corner":
        arr = (1.0 - xg) * yg             # stone bottom-left, blend right+top
    elif direction == "ne_corner":
        arr = xg * (1.0 - yg)             # stone top-right, blend left+bottom
    elif direction == "nw_corner":
        arr = (1.0 - xg) * (1.0 - yg)    # stone top-left, blend right+bottom
    # Corridors: overlay in center strip, base on two opposite edges (for roads)
    elif direction == "ew_corridor":
        # Stone center, grass on left+right (east-west road: blends on N+S sides)
        # min distance from either horizontal edge → 0 at edges, 0.5 at center
        dist = np.minimum(yg, 1.0 - yg) * 2.0
        arr = np.clip(dist, 0, 1)
    elif direction == "ns_corridor":
        # Stone center, grass on top+bottom (north-south road: blends on E+W sides)
        # min distance from either vertical edge → 0 at edges, 0.5 at center
        dist = np.minimum(xg, 1.0 - xg) * 2.0
        arr = np.clip(dist, 0, 1)
    # End caps: road ends, blending on 3 sides
    elif direction == "end_north":
        # Vertical road ending at top: stone at bottom-center, grass at top + sides
        corridor = np.clip(np.minimum(xg, 1.0 - xg) * 2.0, 0, 1)
        fade = np.clip(yg * 2.0, 0, 1)  # 0 at top, 1 at bottom half
        arr = corridor * fade
    elif direction == "end_south":
        # Vertical road ending at bottom: stone at top-center, grass at bottom + sides
        corridor = np.clip(np.minimum(xg, 1.0 - xg) * 2.0, 0, 1)
        fade = np.clip((1.0 - yg) * 2.0, 0, 1)  # 1 at top half, 0 at bottom
        arr = corridor * fade
    elif direction == "end_east":
        # Horizontal road ending at right: stone at left-center, grass at right + top/bot
        corridor = np.clip(np.minimum(yg, 1.0 - yg) * 2.0, 0, 1)
        fade = np.clip((1.0 - xg) * 2.0, 0, 1)  # 1 at left, 0 at right
        arr = corridor * fade
    elif direction == "end_west":
        # Horizontal road ending at left: stone at right-center, grass at left + top/bot
        corridor = np.clip(np.minimum(yg, 1.0 - yg) * 2.0, 0, 1)
        fade = np.clip(xg * 2.0, 0, 1)  # 0 at left, 1 at right
        arr = corridor * fade
    # Road caps: full-width stone on one edge, narrows to corridor, blends corners on opposite edge
    elif direction == "cap_north":
        # Full stone at bottom, corridor shape at top, top corners blend to grass
        arr = np.clip(np.minimum(xg, 1.0 - xg) * 2.0 + (yg - 0.5) * 2.0, 0, 1)
    elif direction == "cap_south":
        # Full stone at top, corridor shape at bottom, bottom corners blend to grass
        arr = np.clip(np.minimum(xg, 1.0 - xg) * 2.0 + (0.5 - yg) * 2.0, 0, 1)
    elif direction == "cap_east":
        # Full stone at left, corridor shape at right, right corners blend to grass
        arr = np.clip(np.minimum(yg, 1.0 - yg) * 2.0 + (xg - 0.5) * 2.0, 0, 1)
    elif direction == "cap_west":
        # Full stone at right, corridor shape at left, left corners blend to grass
        arr = np.clip(np.minimum(yg, 1.0 - yg) * 2.0 + (0.5 - xg) * 2.0, 0, 1)
    # Cap2: full-width stone, corners rounded to match adjacent edge tiles seamlessly
    # At edges, gradient matches the neighboring edge tile profile exactly
    elif direction == "cap2_north":
        # Edge profile at x=0/1 matches south tile (arr=yg). Center = full stone.
        edge_x = np.abs(xg - 0.5) * 2.0  # 0 at center, 1 at edges
        arr = 1.0 - (1.0 - yg) * edge_x
    elif direction == "cap2_south":
        # Edge profile at x=0/1 matches north tile (arr=1-yg). Center = full stone.
        edge_x = np.abs(xg - 0.5) * 2.0
        arr = 1.0 - yg * edge_x
    elif direction == "cap2_east":
        # Edge profile at y=0/1 matches west tile (arr=1-xg). Center = full stone.
        edge_y = np.abs(yg - 0.5) * 2.0
        arr = 1.0 - xg * edge_y
    elif direction == "cap2_west":
        # Edge profile at y=0/1 matches east tile (arr=xg). Center = full stone.
        edge_y = np.abs(yg - 0.5) * 2.0
        arr = 1.0 - (1.0 - xg) * edge_y
    # Elbows: stone on 2 adjacent sides, grass rounds off the opposite corner
    # These are the inverse of regular corners — grass in ONE corner only
    # Edge profiles match adjacent edge tiles for seamless tiling
    elif direction == "elbow_nw":
        # Grass in NW corner. Stone on south + east. Matches south tile at top, east tile at left.
        arr = 1.0 - (1.0 - xg) * (1.0 - yg)
    elif direction == "elbow_ne":
        # Grass in NE corner. Stone on south + west. Matches south tile at top, west tile at right.
        arr = 1.0 - xg * (1.0 - yg)
    elif direction == "elbow_sw":
        # Grass in SW corner. Stone on north + east. Matches north tile at bottom, east tile at left.
        arr = 1.0 - (1.0 - xg) * yg
    elif direction == "elbow_se":
        # Grass in SE corner. Stone on north + west. Matches north tile at bottom, west tile at right.
        arr = 1.0 - xg * yg
    # Corridor turns: L-shaped corridor bends, edges match adjacent corridor tiles
    elif direction in ("turn_ne", "turn_nw", "turn_se", "turn_sw",
                       "tee_north", "tee_south", "tee_east", "tee_west",
                       "cross"):
        # Base corridor masks (raw linear, smoothstep applied at end)
        ns = np.clip(np.minimum(xg, 1.0 - xg) * 2.0, 0, 1)  # vertical corridor
        ew = np.clip(np.minimum(yg, 1.0 - yg) * 2.0, 0, 1)  # horizontal corridor
        # Directional fades
        fade_n = np.clip((1.0 - yg) * 2.0, 0, 1)  # 1 at top, 0 at bottom
        fade_s = np.clip(yg * 2.0, 0, 1)            # 1 at bottom, 0 at top
        fade_e = np.clip(xg * 2.0, 0, 1)            # 1 at right, 0 at left
        fade_w = np.clip((1.0 - xg) * 2.0, 0, 1)   # 1 at left, 0 at right
        if direction == "turn_ne":
            arr = np.maximum(ns * fade_n, ew * fade_e)
        elif direction == "turn_nw":
            arr = np.maximum(ns * fade_n, ew * fade_w)
        elif direction == "turn_se":
            arr = np.maximum(ns * fade_s, ew * fade_e)
        elif direction == "turn_sw":
            arr = np.maximum(ns * fade_s, ew * fade_w)
        elif direction == "tee_north":
            arr = np.maximum(ns * fade_n, ew)
        elif direction == "tee_south":
            arr = np.maximum(ns * fade_s, ew)
        elif direction == "tee_east":
            arr = np.maximum(ns, ew * fade_e)
        elif direction == "tee_west":
            arr = np.maximum(ns, ew * fade_w)
        elif direction == "cross":
            arr = np.maximum(ns, ew)
    else:
        arr = np.zeros((SIZE, SIZE), dtype=np.float32)

    # Smoothstep
    arr = arr * arr * (3 - 2 * arr)
    return Image.fromarray((arr * 255).astype(np.uint8))


def main():
    os.makedirs(OUT_DIR, exist_ok=True)

    # Load source textures and make them seamlessly tileable
    tile_files = set()
    for base_f, overlay_f, _ in PAIRS:
        tile_files.add(base_f)
        tile_files.add(overlay_f)

    tileable = {}
    for f in tile_files:
        raw = load_tile(os.path.join(TILE_DIR, f))
        t = make_tileable(raw)
        tileable[f] = t
        # Save tileable version back (so tilemap base tiles also tile seamlessly)
        out_path = os.path.join(TILE_DIR, f)
        t.save(out_path)
        print(f"Tileable: {out_path}")

    # Pre-generate gradients
    gradients = {d: make_gradient(d) for d in DIRECTIONS}

    total = 0
    for base_file, overlay_file, label in PAIRS:
        base = tileable[base_file]
        overlay = tileable[overlay_file]

        sub_dir = os.path.join(OUT_DIR, label)
        os.makedirs(sub_dir, exist_ok=True)
        for d in DIRECTIONS:
            blended = blend_with_gradient(base, overlay, gradients[d])
            path = os.path.join(sub_dir, f"T_{label}_{d}.png")
            blended.save(path)
            print(f"Saved: {path}")
            total += 1

    print(f"\nDone! {total} transition tiles generated ({len(PAIRS)} pairs x {len(DIRECTIONS)} directions).")
    print("Source tiles also saved as tileable versions.")


if __name__ == "__main__":
    main()

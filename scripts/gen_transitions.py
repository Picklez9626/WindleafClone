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

DIRECTIONS = ["east", "west", "north", "south", "se_corner", "sw_corner", "ne_corner", "nw_corner"]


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

"""Remove background by color distance from corner-sampled bg color.
Better than rembg for images where the subject color is close to bg."""
import sys
import numpy as np
from PIL import Image

def remove_bg_by_color(input_path, output_path, tolerance=35, feather=10):
    img = Image.open(input_path).convert("RGBA")
    arr = np.array(img, dtype=np.float32)
    h, w, _ = arr.shape

    # Sample bg color from corners (average of 10x10 corner patches)
    corners = [
        arr[:10, :10, :3],
        arr[:10, -10:, :3],
        arr[-10:, :10, :3],
        arr[-10:, -10:, :3],
    ]
    bg_color = np.mean(np.concatenate([c.reshape(-1, 3) for c in corners], axis=0), axis=0)
    print(f"Detected BG color: RGB({bg_color[0]:.0f}, {bg_color[1]:.0f}, {bg_color[2]:.0f})")

    # Calculate distance from bg color for each pixel
    dist = np.sqrt(np.sum((arr[:, :, :3] - bg_color) ** 2, axis=2))

    # Create alpha: 0 where close to bg, 255 where far, feathered in between
    alpha = np.clip((dist - tolerance) / feather * 255, 0, 255).astype(np.uint8)

    result = arr.copy()
    result[:, :, 3] = alpha

    output = Image.fromarray(result.astype(np.uint8))
    output.save(output_path)
    print(f"Saved: {output_path}")

if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python color_remove_bg.py input.png output.png [tolerance] [feather]")
        sys.exit(1)
    tol = int(sys.argv[3]) if len(sys.argv) > 3 else 35
    fea = int(sys.argv[4]) if len(sys.argv) > 4 else 10
    remove_bg_by_color(sys.argv[1], sys.argv[2], tol, fea)

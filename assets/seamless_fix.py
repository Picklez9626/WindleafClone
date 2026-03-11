"""Make a texture seamlessly tileable by cross-fading edges."""
import sys
import numpy as np
from PIL import Image

def make_seamless(input_path, output_path, blend_width=None):
    img = Image.open(input_path).convert("RGB")
    arr = np.array(img, dtype=np.float32)
    h, w, c = arr.shape

    if blend_width is None:
        blend_width = min(w, h) // 4  # 25% blend zone

    result = arr.copy()

    # Create horizontal seamless wrap (left-right)
    for i in range(blend_width):
        alpha = i / blend_width
        # Blend right edge with left edge
        result[:, w - blend_width + i, :] = (
            arr[:, w - blend_width + i, :] * alpha +
            arr[:, i, :] * (1 - alpha)
        )

    # Create vertical seamless wrap (top-bottom)
    for i in range(blend_width):
        alpha = i / blend_width
        # Blend bottom edge with top edge
        result[h - blend_width + i, :, :] = (
            result[h - blend_width + i, :, :] * alpha +
            result[i, :, :] * (1 - alpha)
        )

    output = Image.fromarray(result.astype(np.uint8))
    output.save(output_path)
    print(f"Saved seamless version to {output_path}")

if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python seamless_fix.py input.png output.png [blend_width]")
        sys.exit(1)
    bw = int(sys.argv[3]) if len(sys.argv) > 3 else None
    make_seamless(sys.argv[1], sys.argv[2], bw)

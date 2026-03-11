"""Make a texture seamless using the offset-and-blend method.
Shifts the image by half in both axes (putting seams in the center),
then blends the center cross to hide them."""
import sys
import numpy as np
from PIL import Image, ImageFilter

def make_seamless(input_path, output_path, blend_pct=0.15):
    img = Image.open(input_path).convert("RGB")
    arr = np.array(img, dtype=np.float32)
    h, w, c = arr.shape

    # Shift image by half in both directions (puts seams at center)
    shifted = np.roll(np.roll(arr, w // 2, axis=1), h // 2, axis=0)

    # Create a blend mask: 1.0 everywhere except a smooth falloff cross in the center
    blend_w = int(w * blend_pct)
    blend_h = int(h * blend_pct)

    mask = np.ones((h, w), dtype=np.float32)

    # Horizontal center band
    cx = w // 2
    for i in range(-blend_w, blend_w + 1):
        x = cx + i
        if 0 <= x < w:
            alpha = abs(i) / blend_w
            mask[:, x] = np.minimum(mask[:, x], alpha)

    # Vertical center band
    cy = h // 2
    for i in range(-blend_h, blend_h + 1):
        y = cy + i
        if 0 <= y < h:
            alpha = abs(i) / blend_h
            mask[y, :] = np.minimum(mask[y, :], alpha)

    # Blend: where mask=0 use original (un-shifted), where mask=1 use shifted
    mask3 = mask[:, :, np.newaxis]
    result = shifted * mask3 + arr * (1.0 - mask3)

    # Now shift back
    result = np.roll(np.roll(result, -(w // 2), axis=1), -(h // 2), axis=0)

    output = Image.fromarray(result.astype(np.uint8))
    output.save(output_path)
    print(f"Saved seamless version to {output_path}")

if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python seamless_fix2.py input.png output.png")
        sys.exit(1)
    make_seamless(sys.argv[1], sys.argv[2])

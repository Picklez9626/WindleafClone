"""Tile an image in a 3x3 grid to check for visible seams."""
import sys
from PIL import Image

def test_tile(input_path, output_path, repeats=3):
    img = Image.open(input_path)
    w, h = img.size
    grid = Image.new("RGB", (w * repeats, h * repeats))
    for row in range(repeats):
        for col in range(repeats):
            grid.paste(img, (col * w, row * h))
    grid.save(output_path)
    print(f"Saved {repeats}x{repeats} tiling test to {output_path}")

if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python test_tiling.py input.png output.png")
        sys.exit(1)
    test_tile(sys.argv[1], sys.argv[2])

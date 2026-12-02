"""Combine rendered stills/s_*.jpg (or *.png) into a single visual review sheet: stills/storyboard.png.
Antigravity Edition by github.com/naufal-devs

Run from a reel folder:
  python <engine>/tools/storyboard.py [cols]
"""
import glob
import math
import os
import subprocess
import sys


def main():
    os.makedirs("stills", exist_ok=True)
    imgs = sorted(
        glob.glob("stills/s_*.jpg") + glob.glob("stills/s_*.png"),
        key=lambda p: float(os.path.splitext(os.path.basename(p))[0].replace("s_", ""))
        if os.path.basename(p).startswith("s_")
        else p,
    )
    if not imgs:
        sys.exit("No stills found in stills/s_*.jpg — run render.js stills first.")

    n = len(imgs)
    cols = int(sys.argv[1]) if len(sys.argv) > 1 else min(4, max(2, math.ceil(math.sqrt(n))))
    rows = math.ceil(n / cols)

    # Scale each 1080x1920 still to 360x640 so the combined grid is sharp yet fast to inspect
    inputs = []
    filters = []
    for i, img in enumerate(imgs):
        inputs.extend(["-i", img])
        filters.append(f"[{i}:v]scale=360:640:force_original_aspect_ratio=decrease,pad=360:640:(ow-iw)/2:(oh-ih)/2:color=#141824[v{i}]")

    # Pad empty grid slots with dark neutral tiles if needed
    total_slots = cols * rows
    concat_inputs = "".join(f"[v{i}]" for i in range(n))
    for j in range(n, total_slots):
        filters.append(f"color=c=#141824:s=360x640:d=1[pad{j}]")
        concat_inputs += f"[pad{j}]"

    filters.append(f"{concat_inputs}xstack=inputs={total_slots}:layout=" + "|".join(
        f"{(k % cols) * 360}_{(k // cols) * 640}" for k in range(total_slots)
    ) + "[grid]")

    out_path = "stills/storyboard.png"
    cmd = [
        "ffmpeg", "-v", "error", "-y",
        *inputs,
        "-filter_complex", ";".join(filters),
        "-map", "[grid]",
        "-frames:v", "1",
        out_path,
    ]
    subprocess.run(cmd, check=True)
    print(f"storyboard ready: {out_path} ({n} stills in {cols}x{rows} grid)")


if __name__ == "__main__":
    main()

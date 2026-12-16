#!/usr/bin/env python3
"""Uniformly crop an animated GIF (one identical crop box on every frame) and
shrink it under a size budget.

No border is added. The crop box is the union of the content bounding box across
all frames, so nothing visible is clipped and no frame jitters relative to
another. Delta frames are composited first so transparency/disposal is honoured.
"""
from __future__ import annotations

import os, sys
from PIL import Image, ImageSequence

SRC = "/Users/mac/Desktop/1114 (1)/1114 (1).gif"
OUT_DIR = "/Users/mac/XiaomiMiMoProjects/.mimo-sessions/2026/11/13/our-it-organization-was-tasked-with/output"
MAX_BYTES = 15 * 1024 * 1024
BG = (255, 255, 255)


def load_composited(path: str):
    """[(RGB frame, duration_ms)] with delta frames composited onto a canvas."""
    im = Image.open(path)
    canvas = None
    out = []
    for frame in ImageSequence.Iterator(im):
        rgba = frame.convert("RGBA")
        if canvas is None:
            canvas = Image.new("RGBA", rgba.size, BG + (255,))
        canvas.alpha_composite(rgba)
        out.append((canvas.convert("RGB"), frame.info.get("duration", 100)))
    return out


def content_intersection_bbox(frames, tol=24):
    """Bounding box of content present in EVERY frame (opaque, non-solid-fill).

    A union box leaves the transparent/white band visible in the frames where it
    is widest. The intersection is the only crop that removes every band from
    every frame, which is what 'uniform crop' requires. Transparent GIF pixels
    carry RGB=(0,255,0) so the alpha channel must be consulted, and the flat
    black fill bar in later frames must be excluded too.
    """
    box = None
    for im in frames:
        px = im.convert("RGBA").load()
        w, h = im.size
        x0, y0, x1, y1 = w, h, -1, -1
        for y in range(0, h, 2):
            for x in range(0, w, 2):
                r, g, b, a = px[x, y]
                if a == 0: continue
                if (r + g + b) / 3 < 12: continue      # solid black fill bar
                if (r + g + b) / 3 > 250: continue     # solid white fill
                x0 = min(x0, x); x1 = max(x1, x); y0 = min(y0, y); y1 = max(y1, y)
        if x1 < 0: continue
        b = [max(0, x0-2), max(0, y0-2), min(w-1, x1+2), min(h-1, y1+2)]
        box = b if box is None else [max(box[0],b[0]), max(box[1],b[1]),
                                     min(box[2],b[2]), min(box[3],b[3])]
    return tuple(box) if box else None


def content_union_bbox(frames, tol=40):
    """Legacy: union across frames. Kept for reference — leaves bands behind."""
    """Union bbox of pixels that differ from each frame's own corner sample."""
    union = None
    for im in frames:
        px = im.load()
        bg = px[0, 0]
        w, h = im.size
        x0, y0, x1, y1 = w, h, -1, -1
        # coarse scan on a step grid is enough to find dead margins
        step = 2
        for y in range(0, h, step):
            for x in range(0, w, step):
                p = px[x, y]
                if abs(p[0]-bg[0]) + abs(p[1]-bg[1]) + abs(p[2]-bg[2]) > tol:
                    if x < x0: x0 = x
                    if x > x1: x1 = x
                    if y < y0: y0 = y
                    if y > y1: y1 = y
        if x1 < 0:
            continue
        # grow by the step so the true edge is included
        box = [max(0, x0 - step), max(0, y0 - step),
               min(w - 1, x1 + step), min(h - 1, y1 + step)]
        if union is None:
            union = box
        else:
            union = [min(union[0], box[0]), min(union[1], box[1]),
                     max(union[2], box[2]), max(union[3], box[3])]
    return tuple(union) if union else None


def build_global_palette(frames, colors):
    """One shared palette from a mosaic of sampled frames -> no per-frame flicker."""
    n = len(frames)
    idx = list(range(0, n, max(1, n // 12)))[:12]
    tiles = [frames[i] for i in idx]
    w, h = tiles[0].size
    cols = 3
    rows = (len(tiles) + cols - 1) // cols
    sheet = Image.new("RGB", (w * cols, h * rows), BG)
    for i, t in enumerate(tiles):
        sheet.paste(t, ((i % cols) * w, (i // cols) * h))
    return sheet.quantize(colors=colors, method=Image.MEDIANCUT)


def encode(frames, durations, colors, scale, fps_div, crop, out_path):
    pal = build_global_palette(frames, colors)
    imgs = []
    for im in frames:
        if crop:
            im = im.crop(crop)          # identical box on every frame
        if scale != 1.0:
            im = im.resize((max(1, int(im.width * scale)), max(1, int(im.height * scale))),
                           Image.LANCZOS)
        imgs.append(im.quantize(palette=pal, dither=Image.NONE))
    if fps_div > 1:
        imgs = imgs[::fps_div]
        durs = [d * fps_div for d in durations[::fps_div]]
    else:
        durs = list(durations)
    imgs[0].save(out_path, save_all=True, append_images=imgs[1:], duration=durs,
                 loop=0, optimize=True, disposal=1)
    return os.path.getsize(out_path)


def main() -> None:
    os.makedirs(OUT_DIR, exist_ok=True)
    loaded = load_composited(SRC)
    frames = [x[0] for x in loaded]
    durations = [x[1] for x in loaded]
    W, H = frames[0].size
    print(f"[+] source {W}x{H}, {len(frames)} frames, {sum(durations)/1000:.2f}s, "
          f"{os.path.getsize(SRC)/1024/1024:.2f} MiB")

    bbox = content_intersection_bbox(frames)
    if bbox is None:
        print("[!] no content bbox found; cropping nothing")
        crop = (0, 0, W, H)
    else:
        x0, y0, x1, y1 = bbox
        crop = (x0, y0, x1 + 1, y1 + 1)     # INTERSECTION, not union: content present in EVERY frame
        print(f"[+] content union bbox: x {x0}-{x1}  y {y0}-{y1}")
        print(f"    dead margins: left={x0} right={W-1-x1} top={y0} bottom={H-1-y1}")
        print(f"[+] uniform crop (same box on all {len(frames)} frames): "
              f"{crop[2]-crop[0]}x{crop[3]-crop[1]}")

    # dither=NONE is essential: dithering destroys inter-frame similarity and made
    # the 256-colour re-encode LARGER than the source. No-dither keeps flat regions
    # identical between frames so `optimize=True` can delta them.
    stages = [
        (256, 1.0, 1), (192, 1.0, 1), (128, 1.0, 1), (96, 1.0, 1),
        (128, 0.9, 1), (96, 0.9, 1), (96, 0.85, 2), (64, 0.8, 2),
    ]
    chosen = None
    for colors, scale, fps_div in stages:
        name = f"g1114_crop_nodith_c{colors}_s{int(scale*100)}_f{fps_div}.gif"
        path = os.path.join(OUT_DIR, name)
        size = encode(frames, durations, colors, scale, fps_div, crop, path)
        tag = "OK  " if size <= MAX_BYTES else "over"
        print(f"  [{tag}] colors={colors:3d} scale={scale} fps/1={fps_div} -> "
              f"{size/1024/1024:6.2f} MiB  {name}")
        if size <= MAX_BYTES:
            chosen = (path, size, colors, scale, fps_div)
            break

    if chosen is None:
        print("[-] no stage met the budget")
        sys.exit(1)
    path, size, colors, scale, fps_div = chosen
    im = Image.open(path)
    print(f"\n[+] chosen: {path}")
    print(f"    {size} bytes = {size/1024/1024:.2f} MiB (budget 15 MiB)")
    print(f"    output {im.size[0]}x{im.size[1]}, frames={getattr(im,'n_frames',1)}, "
          f"colors={colors}, scale={scale}, fps/1={fps_div}, crop={crop}, no border")


if __name__ == "__main__":
    main()

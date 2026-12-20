#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$(cd ../.. && pwd)"
GREEN="#2F6B4F"
OUT="$ROOT/assets/branding/export"
mkdir -p "$OUT"

render() { rsvg-convert -w "$2" -h "$2" "$1" -o "$3"; }

# --- Legacy Android mipmaps (rounded, transparent corners) ---
LEGACY="$ROOT/android/app/src/main/res"
render icon_rounded.svg 48  "$LEGACY/mipmap-mdpi/ic_launcher.png"
render icon_rounded.svg 72  "$LEGACY/mipmap-hdpi/ic_launcher.png"
render icon_rounded.svg 96  "$LEGACY/mipmap-xhdpi/ic_launcher.png"
render icon_rounded.svg 144 "$LEGACY/mipmap-xxhdpi/ic_launcher.png"
render icon_rounded.svg 192 "$LEGACY/mipmap-xxxhdpi/ic_launcher.png"

# --- Adaptive icon foregrounds (108dp)x(dpi) ---
render icon_foreground.svg 108 "$LEGACY/mipmap-mdpi/ic_launcher_foreground.png"
render icon_foreground.svg 162 "$LEGACY/mipmap-hdpi/ic_launcher_foreground.png"
render icon_foreground.svg 216 "$LEGACY/mipmap-xhdpi/ic_launcher_foreground.png"
render icon_foreground.svg 324 "$LEGACY/mipmap-xxhdpi/ic_launcher_foreground.png"
render icon_foreground.svg 432 "$LEGACY/mipmap-xxxhdpi/ic_launcher_foreground.png"

# --- iOS AppIconSet: every size listed in Contents.json, from full-bleed square ---
python3 - "$ROOT/ios/Runner/Assets.xcassets/AppIcon.appiconset" <<'PYEOF'
import json, subprocess, sys, os
base = sys.argv[1]
with open(os.path.join(base, "Contents.json")) as f:
    data = json.load(f)
for img in data["images"]:
    fname = img.get("filename")
    if not fname:
        continue
    size, scale = img["size"], img["scale"]
    w, hh = (float(v) for v in size.split("x"))
    px = int(round(w * float(scale.rstrip("x"))))
    out = os.path.join(base, fname)
    subprocess.run(["rsvg-convert", "-w", str(px), "-h", str(px),
                    "icon.svg", "-o", out], check=True)
    subprocess.run(["magick", out, "-background", "white", "-alpha", "remove",
                    "-alpha", "off", out], check=True)
    print(f"{fname}: {px}px")
PYEOF

# --- Web ---
render icon_rounded.svg 16  "$ROOT/web/favicon.png"
render icon_rounded.svg 192 "$ROOT/web/icons/Icon-192.png"
render icon_rounded.svg 512 "$ROOT/web/icons/Icon-512.png"
render icon_maskable.svg 192 "$ROOT/web/icons/Icon-maskable-192.png"
render icon_maskable.svg 512 "$ROOT/web/icons/Icon-maskable-512.png"

# --- Website ---
cp icon_rounded.svg "$ROOT/website/assets/icon.svg"

# --- Marketing assets ---
render icon.svg 1024        "$OUT/niyyah_icon_1024.png"
magick "$OUT/niyyah_icon_1024.png" -background white -alpha remove -alpha off "$OUT/niyyah_icon_1024.png"
render icon_rounded.svg 512 "$OUT/niyyah_playstore_512.png"
rsvg-convert og.svg -o "$OUT/og_image.png"
rsvg-convert feature_graphic.svg -o "$OUT/feature_graphic_1024x500.png"

echo "Done."

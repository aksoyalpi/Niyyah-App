#!/usr/bin/env python3
"""Render minimalist 1080x1920 Play Store screenshots from the raw device captures."""
import pathlib
import subprocess
import sys

KIT = pathlib.Path(__file__).resolve().parent
OUT = KIT.parent / "screenshots_9x16"
TEMPLATE = (KIT / "template.html").read_text()

SLIDES = [
    {
        "out": "01_dashboard.png",
        "image": "../screenshots/01_dashboard.png",
        "page": "01 / 04",
        "kicker": "Dashboard",
        "title": "A daily pause,<br><em>at a glance.</em>",
        "sub": "Minutes read, verses shown, and a calm 7-day view.",
    },
    {
        "out": "02_overlay.png",
        "image": "../screenshots/02_overlay.png",
        "page": "02 / 04",
        "kicker": "The pause",
        "title": "Open a blocked app.<br><em>Read a verse instead.</em>",
        "sub": "A moment of intention before the feed.",
    },
    {
        "out": "03_block_apps.png",
        "image": "../screenshots/03_block_apps.png",
        "page": "03 / 04",
        "kicker": "Focus",
        "title": "Block the apps<br><em>that pull you in.</em>",
        "sub": "Choose exactly what to pause. Nothing else changes.",
    },
    {
        "out": "04_settings.png",
        "image": "../screenshots/04_settings.png",
        "page": "04 / 04",
        "kicker": "Your way",
        "title": "Quran, Hadith,<br><em>or a mix.</em>",
        "sub": "Arabic, English, or both — and a session length that fits.",
    },
]


def render(slide: dict) -> None:
    html = (
        TEMPLATE.replace("__PAGE__", slide["page"])
        .replace("__KICKER__", slide["kicker"])
        .replace("__TITLE__", slide["title"])
        .replace("__SUB__", slide["sub"])
        .replace("__IMAGE__", slide["image"])
    )
    tmp = KIT / f".render_{slide['out']}.html"
    tmp.write_text(html)
    out_file = OUT / slide["out"]
    cmd = [
        "chromium",
        "--headless=new",
        "--no-sandbox",
        "--disable-gpu",
        "--hide-scrollbars",
        "--force-device-scale-factor=1",
        "--window-size=1080,1920",
        "--virtual-time-budget=3000",
        f"--screenshot={out_file}",
        tmp.as_uri(),
    ]
    subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    tmp.unlink(missing_ok=True)
    info = subprocess.check_output(
        ["magick", "identify", "-format", "%wx%h %[colorspace] %[channels]", str(out_file)],
        text=True,
    )
    print(f"{slide['out']}: {info}")


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    for slide in SLIDES:
        render(slide)
    return 0


if __name__ == "__main__":
    sys.exit(main())

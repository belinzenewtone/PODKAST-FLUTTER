from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
CHARCOAL = (18, 17, 15, 255)
DISC = (27, 26, 23, 255)
VERMILION = (217, 72, 31, 255)
PAPER = (245, 242, 236, 255)


def draw_mark(size: int) -> Image.Image:
    scale = 4
    s = size * scale
    img = Image.new("RGBA", (s, s), CHARCOAL)
    draw = ImageDraw.Draw(img)
    cx = cy = s / 2
    draw.ellipse(
        (cx - s * 0.36, cy - s * 0.36, cx + s * 0.36, cy + s * 0.36),
        fill=DISC,
    )
    draw.polygon(
        [(s * 0.34, s * 0.32), (s * 0.34, s * 0.68), (s * 0.58, s * 0.50)],
        fill=VERMILION,
    )

    def arc(radius: float, start: float, end: float, color, width: int) -> None:
        box = (cx - radius, cy - radius, cx + radius, cy + radius)
        draw.arc(box, start=start, end=end, fill=color, width=width)

    stroke = max(2, int(s * 0.055))
    arc(s * 0.20, start=300, end=60, color=PAPER, width=stroke)
    arc(s * 0.30, start=292, end=68, color=VERMILION, width=stroke)
    return img.resize((size, size), Image.Resampling.LANCZOS)


def main() -> None:
    brand = ROOT / "assets" / "brand"
    brand.mkdir(parents=True, exist_ok=True)
    draw_mark(1024).save(brand / "app_icon.png")

    android = {
        "mipmap-mdpi": 48,
        "mipmap-hdpi": 72,
        "mipmap-xhdpi": 96,
        "mipmap-xxhdpi": 144,
        "mipmap-xxxhdpi": 192,
    }
    for folder, size in android.items():
        draw_mark(size).save(
            ROOT / "android" / "app" / "src" / "main" / "res" / folder / "ic_launcher.png"
        )

    mac = ROOT / "macos" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
    for size in (16, 32, 64, 128, 256, 512, 1024):
        draw_mark(size).save(mac / f"app_icon_{size}.png")

    ico_sizes = [16, 24, 32, 48, 64, 128, 256]
    ico_images = [draw_mark(size) for size in ico_sizes]
    ico_images[-1].save(
        ROOT / "windows" / "runner" / "resources" / "app_icon.ico",
        format="ICO",
        sizes=[(size, size) for size in ico_sizes],
        append_images=ico_images[:-1],
    )
    print("wrote icons")


if __name__ == "__main__":
    main()

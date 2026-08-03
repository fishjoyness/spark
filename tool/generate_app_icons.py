"""Generate Spark launcher icons from the supplied transparent flame artwork."""

from __future__ import annotations

import argparse
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter


ROOT = Path(__file__).resolve().parents[1]
RESAMPLE = Image.Resampling.LANCZOS


def vertical_gradient(size: int) -> Image.Image:
    return Image.new("RGBA", (size, size), (255, 255, 255, 255))


def fitted_flame(source: Image.Image, target_height: int) -> Image.Image:
    alpha_box = source.getchannel("A").getbbox()
    if alpha_box is None:
        raise ValueError("The source image has no visible pixels.")
    cropped = source.crop(alpha_box)
    scale = target_height / cropped.height
    target_width = max(1, round(cropped.width * scale))
    return cropped.resize((target_width, target_height), RESAMPLE)


def add_flame(
    canvas: Image.Image,
    flame: Image.Image,
    *,
    y: int,
    shadow_strength: int,
) -> None:
    x = (canvas.width - flame.width) // 2
    alpha = flame.getchannel("A")
    shadow_alpha = alpha.filter(
        ImageFilter.GaussianBlur(max(2, round(canvas.width * 0.018)))
    )
    shadow_alpha = shadow_alpha.point(
        lambda value: round(value * shadow_strength / 255)
    )
    shadow = Image.new("RGBA", flame.size, (22, 73, 108, 0))
    shadow.putalpha(shadow_alpha)
    canvas.alpha_composite(shadow, (x, y + round(canvas.height * 0.014)))
    canvas.alpha_composite(flame, (x, y))


def render_master(source: Image.Image, size: int) -> Image.Image:
    canvas = vertical_gradient(size)
    flame = fitted_flame(source, round(size * 0.54))
    add_flame(
        canvas,
        flame,
        y=round(size * 0.23),
        shadow_strength=12,
    )
    return canvas.convert("RGB")


def render_foreground(source: Image.Image, size: int) -> Image.Image:
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    flame = fitted_flame(source, round(size * 0.48))
    add_flame(
        canvas,
        flame,
        y=round(size * 0.26),
        shadow_strength=10,
    )
    return canvas


def rounded_android_icon(master: Image.Image, size: int) -> Image.Image:
    icon = master.resize((size, size), RESAMPLE).convert("RGBA")
    mask = Image.new("L", (size, size), 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        (0, 0, size - 1, size - 1),
        radius=round(size * 0.22),
        fill=255,
    )
    icon.putalpha(mask)
    return icon


def round_android_icon(master: Image.Image, size: int) -> Image.Image:
    icon = master.resize((size, size), RESAMPLE).convert("RGBA")
    mask = Image.new("L", (size, size), 0)
    ImageDraw.Draw(mask).ellipse((0, 0, size - 1, size - 1), fill=255)
    icon.putalpha(mask)
    return icon


def save_png(image: Image.Image, path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path, "PNG", optimize=True)


def generate(source_path: Path) -> None:
    source = Image.open(source_path).convert("RGBA")
    master = render_master(source, 1024)

    images_dir = ROOT / "assets" / "images"
    save_png(master, images_dir / "spark_app_icon.png")
    alpha_box = source.getchannel("A").getbbox()
    assert alpha_box is not None
    mark = source.crop(alpha_box)
    save_png(mark, images_dir / "spark_mark.png")

    android_res = ROOT / "android" / "app" / "src" / "main" / "res"
    legacy_sizes = {
        "mdpi": 48,
        "hdpi": 72,
        "xhdpi": 96,
        "xxhdpi": 144,
        "xxxhdpi": 192,
    }
    adaptive_sizes = {
        "mdpi": 108,
        "hdpi": 162,
        "xhdpi": 216,
        "xxhdpi": 324,
        "xxxhdpi": 432,
    }
    for density, size in legacy_sizes.items():
        folder = android_res / f"mipmap-{density}"
        save_png(
            rounded_android_icon(master, size),
            folder / "ic_launcher.png",
        )
        save_png(
            round_android_icon(master, size),
            folder / "ic_launcher_round.png",
        )
    for density, size in adaptive_sizes.items():
        save_png(
            render_foreground(source, size),
            android_res / f"drawable-{density}" / "ic_launcher_foreground.png",
        )

    ios_dir = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
    ios_sizes = {
        "Icon-App-20x20@1x.png": 20,
        "Icon-App-20x20@2x.png": 40,
        "Icon-App-20x20@3x.png": 60,
        "Icon-App-29x29@1x.png": 29,
        "Icon-App-29x29@2x.png": 58,
        "Icon-App-29x29@3x.png": 87,
        "Icon-App-40x40@1x.png": 40,
        "Icon-App-40x40@2x.png": 80,
        "Icon-App-40x40@3x.png": 120,
        "Icon-App-60x60@2x.png": 120,
        "Icon-App-60x60@3x.png": 180,
        "Icon-App-76x76@1x.png": 76,
        "Icon-App-76x76@2x.png": 152,
        "Icon-App-83.5x83.5@2x.png": 167,
        "Icon-App-1024x1024@1x.png": 1024,
    }
    for filename, size in ios_sizes.items():
        save_png(master.resize((size, size), RESAMPLE), ios_dir / filename)

    web_dir = ROOT / "web"
    save_png(master.resize((32, 32), RESAMPLE), web_dir / "favicon.png")
    for size in (192, 512):
        resized = master.resize((size, size), RESAMPLE)
        save_png(resized, web_dir / "icons" / f"Icon-{size}.png")
        save_png(resized, web_dir / "icons" / f"Icon-maskable-{size}.png")

    ico_path = ROOT / "windows" / "runner" / "resources" / "app_icon.ico"
    ico_path.parent.mkdir(parents=True, exist_ok=True)
    master.save(
        ico_path,
        format="ICO",
        sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)],
    )


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, required=True)
    args = parser.parse_args()
    generate(args.source.resolve())


if __name__ == "__main__":
    main()

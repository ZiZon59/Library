"""Validate opaque sRGB design tokens. Python 3.9+, standard library only."""
import argparse
import json
from pathlib import Path
import re
import sys

DEFAULT = Path(__file__).resolve().parents[1] / "references" / "palettes.json"
SURFACES = ("canvas", "surface", "hover", "selected")


def luminance(color):
    if not isinstance(color, str) or not re.fullmatch(r"#[A-Fa-f0-9]{6}", color):
        raise ValueError(f"Expected #RRGGBB, got {color!r}")
    rgb = (int(color[i:i + 2], 16) / 255 for i in (1, 3, 5))
    linear = (v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4 for v in rgb)
    return sum(v * w for v, w in zip(linear, (0.2126, 0.7152, 0.0722)))


def pairs():
    for bg in SURFACES:
        for fg in ("text", "muted", "success", "warning", "error", "accent"):
            yield fg, bg, 4.5
        yield "outline", bg, 3.0
        for fill in ("accent", "accent_hover", "accent_pressed"):
            yield fill, bg, 3.0
    for fill in ("accent", "accent_hover", "accent_pressed"):
        yield "on_accent", fill, 4.5


def check(name, tokens):
    if not isinstance(tokens, dict):
        raise ValueError(f"{name} needs a token object")
    y = {key: luminance(value) for key, value in tokens.items()}
    if "divider" not in y:
        raise ValueError(f"{name} needs a decorative divider color")
    failures = []
    total = 0
    for fg, bg, target in pairs():
        lo, hi = sorted((y[fg], y[bg]))
        ratio = (hi + 0.05) / (lo + 0.05)
        total += 1
        if ratio < target:
            failures.append(f"  {fg} / {bg} = {ratio:.3f}, needs {target}")
    print(f"{name}  {total - len(failures)}/{total}")
    for failure in failures:
        print(failure)
    return len(failures)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", nargs="?", type=Path, default=DEFAULT,
                        help="JSON with profile -> light/dark -> color roles")
    args = parser.parse_args()
    try:
        data = json.loads(args.file.read_text(encoding="utf-8-sig"))
        if not isinstance(data, dict) or not data:
            raise ValueError("Expected one or more profiles")
        if args.file == DEFAULT and set(data) != {"workspace", "launcher", "studio"}:
            raise ValueError("Default file must define all three profiles")
        failed = sum(check(f"{profile}/{mode}", themes[mode])
                     for profile, themes in data.items() for mode in ("light", "dark"))
    except (OSError, ValueError, TypeError, KeyError) as error:
        print(f"Invalid palette: {error}", file=sys.stderr)
        return 2
    return int(bool(failed))


if __name__ == "__main__":
    sys.exit(main())

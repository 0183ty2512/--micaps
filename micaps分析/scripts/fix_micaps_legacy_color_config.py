"""Convert legacy RGBA color strings to Int32 values accepted by MICAPS 2.5.0."""

from pathlib import Path
import re
import shutil


workspace = Path(__file__).resolve().parents[2]
config = workspace / "MICAPS4.0" / "config" / "toolbox" / "ToolBox.ini"
backup = config.with_suffix(config.suffix + ".bak")
level_config = config.with_name("levelconfig.ini")
level_backup = level_config.with_suffix(level_config.suffix + ".bak")

raw = config.read_bytes()
text = raw.decode("gbk")

# The legacy file stores colors as R,G,B,A.  MICAPS 2.5.0 passes these
# strings to System.Drawing.ColorConverter, which accepts a signed ARGB Int32.
rgba = re.compile(
    r"(?im)^(?P<prefix>\s*[^;#=\r\n]*color[^=\r\n]*=\s*)"
    r"(?P<r>\d{1,3}),(?P<g>\d{1,3}),(?P<b>\d{1,3}),(?P<a>\d{1,3})"
    r"(?P<suffix>\s*)$"
)


def convert(match: re.Match[str]) -> str:
    r, g, b, a = (int(match.group(name)) for name in ("r", "g", "b", "a"))
    if any(channel > 255 for channel in (r, g, b, a)):
        return match.group(0)
    value = (a << 24) | (r << 16) | (g << 8) | b
    if value >= 1 << 31:
        value -= 1 << 32
    return f"{match.group('prefix')}{value}{match.group('suffix')}"


# Normalize the one named value written by the first version of this script.
text = re.sub(r"(?im)^(\s*color\s*=\s*)Magenta(\s*)$", r"\g<1>-65281\g<2>", text)
fixed, count = rgba.subn(convert, text)

if not backup.exists():
    shutil.copy2(config, backup)
if fixed != raw.decode("gbk"):
    config.write_bytes(fixed.encode("gbk"))

print(f"Converted RGBA entries: {count}")
print(f"Config: {config}")
print(f"Original backup: {backup}")

# levelconfig.ini uses A,R,G,B (unlike ToolBox.ini, which uses R,G,B,A).
# Convert each pressure-level value directly to a signed ARGB Int32.
level_raw = level_config.read_bytes()
level_text = level_raw.decode("gbk")
argb = re.compile(
    r"(?m)^(?P<prefix>\s*[^;#=\r\n]+\s*=\s*)"
    r"(?P<a>\d{1,3}),(?P<r>\d{1,3}),(?P<g>\d{1,3}),(?P<b>\d{1,3})"
    r"(?P<suffix>\s*)$"
)


def convert_argb(match: re.Match[str]) -> str:
    a, r, g, b = (int(match.group(name)) for name in ("a", "r", "g", "b"))
    if any(channel > 255 for channel in (a, r, g, b)):
        return match.group(0)
    value = (a << 24) | (r << 16) | (g << 8) | b
    if value >= 1 << 31:
        value -= 1 << 32
    return f"{match.group('prefix')}{value}{match.group('suffix')}"


level_fixed, level_count = argb.subn(convert_argb, level_text)
if not level_backup.exists():
    shutil.copy2(level_config, level_backup)
if level_fixed != level_text:
    level_config.write_bytes(level_fixed.encode("gbk"))

print(f"Converted ARGB level entries: {level_count}")
print(f"Level config: {level_config}")
print(f"Level backup: {level_backup}")

# Station and environment drawing modules also use A,R,G,B for line.color.
# Their legacy comma form crashes the Diamond2 renderer in this MICAPS build.
line_color_configs = (
    workspace / "MICAPS4.0" / "config" / "AutoStation" / "AutoStation.ini",
    workspace / "MICAPS4.0" / "config" / "Surface" / "Surface.ini",
    workspace / "MICAPS4.0" / "config" / "High" / "High.ini",
    workspace / "MICAPS4.0" / "config" / "Discrete" / "Discrete.ini",
    workspace / "MICAPS4.0" / "config" / "environment" / "dataproperty.ini",
)
line_color = re.compile(
    r"(?im)^(?P<prefix>\s*line\.color\s*=\s*)"
    r"(?P<a>\d{1,3}),(?P<r>\d{1,3}),(?P<g>\d{1,3}),(?P<b>\d{1,3})"
    r"(?P<suffix>\s*)$"
)

for path in line_color_configs:
    original = path.read_bytes()
    decoded = original.decode("gbk")
    repaired, repaired_count = line_color.subn(convert_argb, decoded)
    path_backup = path.with_suffix(path.suffix + ".bak")
    if not path_backup.exists():
        shutil.copy2(path, path_backup)
    if repaired != decoded:
        path.write_bytes(repaired.encode("gbk"))
    print(f"Converted line.color entries: {repaired_count} ({path})")
    print(f"Original backup: {path_backup}")

"""Build MICAPS business menus that open this workspace's real data files."""

from pathlib import Path
import re
import shutil


workspace = Path(__file__).resolve().parents[2]
app_root = workspace / "MICAPS4.0"
analysis = workspace / "micaps分析"
menu_file = app_root / "config" / "menus.txt"
backup = menu_file.with_name("menus.txt.bak.before_data_links")
era5 = analysis / "processed_data" / "micaps_era5"
guidance = analysis / "指导报-202606（到6.29）" / "202606" / "SFER"


def menu_line(label: str, level: int, is_leaf: bool, path: Path | None = None) -> str:
    indent = "    " * level
    fields = f"{indent}{label}    {level}    {1 if is_leaf else 0}"
    return f"{fields}    {path.resolve()}" if path else fields


def bjt_label(path: Path) -> str:
    match = re.match(r"202606(?P<day>\d{2})_(?P<hour>\d{2})_BJT", path.name)
    if not match:
        return path.stem
    return f"06月{match.group('day')}日{match.group('hour')}时"


def utc_label(path: Path) -> str:
    match = re.match(r"2606(?P<day>\d{2})(?P<hour>\d{2})", path.name)
    if not match:
        return path.stem
    return f"06月{match.group('day')}日{match.group('hour')}Z"


def add_file_group(output: list[str], label: str, level: int, directory: Path) -> int:
    files = sorted(
        path for path in directory.glob("*")
        if path.is_file() and path.suffix.lower() in {".000", ".004", ".011"}
    )
    if not files:
        return 0
    output.append(menu_line(label, level, False))
    formatter = utc_label if files[0].suffix.lower() == ".000" else bjt_label
    for path in files:
        output.append(menu_line(formatter(path), level + 1, True, path))
    return len(files)


original = menu_file.read_bytes()
text = original.decode("gbk")
lines = text.splitlines()

if not backup.exists():
    shutil.copy2(menu_file, backup)

# Preserve the already-pruned local Basic Information menu block.
basic_start = next(i for i, line in enumerate(lines) if re.match(r"^基本信息\s+0\s+[01]\s*$", line))
basic_block = lines[basic_start:]

output = ["基本目录 模块安装目录"]
linked = 0

# Surface data.
output.append(menu_line("地面", 0, False))
output.append(menu_line("ERA5地面场", 1, False))
surface_products = (
    ("海平面气压", era5 / "single" / "mslp"),
    ("2米气温", era5 / "single" / "t2m"),
    ("整层可降水量", era5 / "single" / "tcwv"),
    ("1小时降水", era5 / "single" / "tp_1h"),
    ("10米风", era5 / "single" / "wind10m"),
)
for label, directory in surface_products:
    linked += add_file_group(output, label, 2, directory)
linked += add_file_group(output, "中央台地面气压EP0", 1, guidance / "EP0")

# Upper-air data.
output.append(menu_line("高空", 0, False))
output.append(menu_line("ERA5高空场", 1, False))
pressure_products = (
    ("高度", "height", ".004"),
    ("温度", "temperature", ".004"),
    ("相对湿度", "relative_humidity", ".004"),
    ("涡度", "vorticity", ".004"),
    ("风场", "wind", ".011"),
)
for level_hpa in (500, 700, 850):
    for label, folder, _extension in pressure_products:
        linked += add_file_group(
            output,
            f"{level_hpa}hPa{label}",
            2,
            era5 / "pressure" / folder / str(level_hpa),
        )

output.append(menu_line("中央台高度场EGH", 1, False))
for level_dir in sorted((guidance / "EGH").iterdir(), key=lambda path: int(path.name)):
    if level_dir.is_dir():
        linked += add_file_group(output, f"{level_dir.name}hPa", 2, level_dir)

output.append(menu_line("中央台温度场ET0", 1, False))
for level_dir in sorted((guidance / "ET0").iterdir(), key=lambda path: int(path.name)):
    if level_dir.is_dir():
        linked += add_file_group(output, f"{level_dir.name}hPa", 2, level_dir)

output.extend(basic_block)
menu_file.write_bytes(("\r\n".join(output) + "\r\n").encode("gbk"))

# Every generated leaf must reference an existing absolute file.
generated_paths = []
for line in output:
    match = re.search(r"\s+[123]\s+1\s+([A-Za-z]:[\\/].+)$", line)
    if match:
        generated_paths.append(Path(match.group(1)))
missing = [path for path in generated_paths if not path.is_file()]
if missing:
    raise RuntimeError(f"Generated menu contains missing files: {missing[:5]}")

print(f"Menu file: {menu_file}")
print(f"Backup: {backup}")
print(f"Generated lines: {len(output)}")
print(f"Linked analysis files: {linked}")
print(f"Validated absolute leaf paths: {len(generated_paths)}")

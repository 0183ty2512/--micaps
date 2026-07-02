"""Keep only the MICAPS business menus needed for this analysis workspace."""

from pathlib import Path
import re
import shutil


workspace = Path(__file__).resolve().parents[2]
menu_file = workspace / "MICAPS4.0" / "config" / "menus.txt"
backup = menu_file.with_name("menus.txt.bak.full")

keep = {"地面", "高空", "基本信息"}
top_level = re.compile(r"^(?P<name>.*?)\s+0\s+[01]\s*$")
unavailable_drive = re.compile(r"(?i)\b[gz]:[\\/]")

raw = menu_file.read_bytes()
text = raw.decode("gbk")
lines = text.splitlines()

if not backup.exists():
    shutil.copy2(menu_file, backup)

output: list[str] = []
current_kept = False
removed_drive_entries = 0

for index, line in enumerate(lines):
    if index == 0:
        output.append(line)
        continue

    match = top_level.match(line) if line and not line[0].isspace() else None
    if match:
        current_kept = match.group("name").strip() in keep

    if current_kept:
        if unavailable_drive.search(line):
            removed_drive_entries += 1
            continue
        output.append(line)

while output and not output[-1].strip():
    output.pop()

menu_file.write_bytes(("\r\n".join(output) + "\r\n").encode("gbk"))

kept_top = [
    match.group("name").strip()
    for line in output
    if line and not line[0].isspace() and (match := top_level.match(line))
]

if kept_top != ["地面", "高空", "基本信息"]:
    raise RuntimeError(f"Unexpected top-level menu result: {kept_top}")

print(f"Menu file: {menu_file}")
print(f"Backup: {backup}")
print(f"Lines: {len(lines)} -> {len(output)}")
print(f"Top-level menus: {', '.join(kept_top)}")
print(f"Removed unavailable G:/Z: entries: {removed_drive_entries}")

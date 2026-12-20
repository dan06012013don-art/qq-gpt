from pathlib import Path
import nbtlib

world = Path("Новый мир")
level_path = world / "level.dat"
if not level_path.exists():
    raise SystemExit(f"Missing world file: {level_path}")

level = nbtlib.load(level_path)
data = level["Data"]
packs = data["DataPacks"]
enabled = packs["Enabled"]
pack_id = "file/abandoned_mall"

if pack_id not in [str(x) for x in enabled]:
    enabled.append(nbtlib.String(pack_id))
packs["Enabled"] = enabled
level.save(level_path)
print(f"Enabled {pack_id} in {level_path}")

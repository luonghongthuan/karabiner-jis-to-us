#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
KB="$HOME/.config/karabiner"

if [ ! -d /Applications/Karabiner-Elements.app ]; then
  brew install --cask karabiner-elements
  echo "Open Karabiner-Elements once, grant Input Monitoring + Accessibility, then rerun this script."
  exit 0
fi

mkdir -p "$KB/assets/complex_modifications"
cp "$DIR/jis-to-us.json" "$KB/assets/complex_modifications/jis-to-us.json"
cp "$DIR/simple-modifications.json" "$KB/assets/simple-modifications-jis.json"

if [ -f "$KB/karabiner.json" ]; then
  cp "$KB/karabiner.json" "$KB/karabiner.json.bak-$(date +%Y%m%d%H%M%S)"
else
  echo '{"global":{},"profiles":[{"name":"Default profile","selected":true}]}' > "$KB/karabiner.json"
fi

/usr/bin/python3 - "$KB" <<'PY'
import json, sys
kb = sys.argv[1]
cfg_path = f"{kb}/karabiner.json"
cfg = json.load(open(cfg_path))
rules = json.load(open(f"{kb}/assets/complex_modifications/jis-to-us.json"))["rules"]
profile = next((p for p in cfg["profiles"] if p.get("selected")), cfg["profiles"][0])
profile.setdefault("complex_modifications", {})["rules"] = rules
profile.setdefault("virtual_hid_keyboard", {})["keyboard_type_v2"] = "ansi"
profile["simple_modifications"] = json.load(open(f"{kb}/assets/simple-modifications-jis.json"))
json.dump(cfg, open(cfg_path, "w"), indent=4, ensure_ascii=False)
print(f"Enabled {len(rules)} rules + {len(profile['simple_modifications'])} simple modifications in profile '{profile['name']}'")
PY

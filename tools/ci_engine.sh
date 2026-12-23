#!/usr/bin/env bash
set -euo pipefail
work="${RUNNER_TEMP:?}/hope-engine"
mkdir -p "$work"
cd "$work"
base=https://github.com/godotengine/godot-builds/releases/download/4.8-stable
curl --retry 3 -fsSLO "$base/SHA512-SUMS.txt"
fetch_release_asset() {
  local name="$1"
  curl --retry 3 -fsSLO "$base/$name"
  awk -v n="$name" '$2==n || $2=="*"n {print $1"  "n}' SHA512-SUMS.txt | sha512sum -c -
}
fetch_release_asset Godot_v4.8-stable_linux.x86_64.zip
unzip -oq Godot_v4.8-stable_linux.x86_64.zip
mv Godot_v4.8-stable_linux.x86_64 godot
chmod +x godot
./godot --version
echo "$work" >> "${GITHUB_PATH:?}"
if [[ "${1:-}" == windows ]]; then
  fetch_release_asset Godot_v4.8-stable_export_templates.tpz
  dir="$HOME/.local/share/godot/export_templates/4.8.stable"
  mkdir -p "$dir"
  unzip -oj Godot_v4.8-stable_export_templates.tpz templates/windows_release_x86_64.exe -d "$dir"
fi

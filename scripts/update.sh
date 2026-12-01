#!/usr/bin/env bash
# Install or update opencode plugins: dcp, codegraph, ponytail, rtk, asd-ste100.
set -euo pipefail

OPENCODE_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# --- dcp + ponytail + asd-ste100 (plugins managed by opencode) ---
for p in @tarquinen/opencode-dcp@latest @dietrichgebert/ponytail@latest github:caiiiycuk/opencode-asd-ste100#main; do
  opencode plugin add "$p"
  # SAFETY: The shared server may not have reloaded the config written by add yet.
  for attempt in 1 2 3 4 5; do
    if opencode plugin update "$p"; then
      break
    fi
    [ "$attempt" -lt 5 ] || exit 1
    sleep 1
  done
done

cat > "$OPENCODE_CONFIG/dcp.jsonc" <<'EOF'
{
  "$schema": "https://raw.githubusercontent.com/Opencode-DCP/opencode-dynamic-context-pruning/master/dcp.schema.json",
  "compress": {
    "minContextLimit": "50%",
    "maxContextLimit": "80%"
  }
}
EOF

# --- codegraph ---
# Same as rport/scripts: the upstream installer is also the upgrade path
# (versioned bundles under ~/.codegraph/versions, ~/.local/bin/codegraph repointed).
# Drop an npm-installed copy so it doesn't shadow the bundle on PATH.
npm uninstall -g @colbymchenry/codegraph >/dev/null 2>&1 || true
curl -fsSL https://raw.githubusercontent.com/colbymchenry/codegraph/main/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
"$HOME/.local/bin/codegraph" install --target=opencode --location=global --yes
"$HOME/.local/bin/codegraph" telemetry off

# --- rtk ---
# Official installer puts the binary in ~/.local/bin. Drop a cargo-installed copy so it doesn't shadow the new one.
cargo uninstall rtk >/dev/null 2>&1 || true
curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/refs/heads/master/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
rtk init -g --opencode --auto-patch

# --- skills: one symlink per skills/<id> into the global skills dir ---
mkdir -p "$OPENCODE_CONFIG/skills"
for d in "$REPO"/skills/*/; do
  [ -d "$d" ] || continue
  ln -sfn "${d%/}" "$OPENCODE_CONFIG/skills/$(basename "$d")"
done

# --- AGENTS.md: marker block, replaced on every run (same style as codegraph's block) ---
# Block body lives in $REPO/AGENTS.md so it can be edited without touching this script.
AGENTS="$OPENCODE_CONFIG/AGENTS.md"
touch "$AGENTS"
sed -i '/<!-- CAIIIYCUK_START -->/,/<!-- CAIIIYCUK_END -->/d' "$AGENTS"
{
  echo '<!-- CAIIIYCUK_START -->'
  cat "$REPO/AGENTS.md"
  echo '<!-- CAIIIYCUK_END -->'
} >> "$AGENTS"

echo "done: $(opencode plugin list 2>/dev/null || true)"
echo "codegraph $(codegraph --version), rtk $(rtk --version)"

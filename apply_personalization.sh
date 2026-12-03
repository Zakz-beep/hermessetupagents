#!/usr/bin/env bash
set -euo pipefail

# Safely apply Hermes Telegram personalization & context without creating any .env file
# and without overwriting existing model credentials in ~/.hermes/config.yaml.

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
BACKUP_DIR="$HERMES_HOME/backups/$(date +%Y%m%d_%H%M%S)"

mkdir -p "$HERMES_HOME/memories" "$BACKUP_DIR"

echo "==> 1. Backing up existing Hermes personalization (if present) to $BACKUP_DIR..."
for f in config.yaml SOUL.md memories/USER.md memories/MEMORY.md; do
  if [ -f "$HERMES_HOME/$f" ]; then
    mkdir -p "$BACKUP_DIR/$(dirname "$f")"
    cp "$HERMES_HOME/$f" "$BACKUP_DIR/$f"
  fi
done

echo "==> 2. Installing SOUL.md, memories/USER.md, and memories/MEMORY.md..."
cp "$REPO_DIR/SOUL.md" "$HERMES_HOME/SOUL.md"
cp "$REPO_DIR/memories/USER.md" "$HERMES_HOME/memories/USER.md"
cp "$REPO_DIR/memories/MEMORY.md" "$HERMES_HOME/memories/MEMORY.md"

echo "==> 3. Updating ~/.hermes/config.yaml (preserving existing model/credentials)..."
if [ ! -f "$HERMES_HOME/config.yaml" ]; then
  cp "$REPO_DIR/config.yaml" "$HERMES_HOME/config.yaml"
  echo "[OK] Installed fresh $HERMES_HOME/config.yaml"
else
  # Merge UX, memory, streaming, display, skills, and telegram toolsets while keeping existing model/keys
  python3 - "$HERMES_HOME/config.yaml" "$REPO_DIR/config.yaml" <<'PYEOF'
import sys, pathlib
try:
    import yaml
except ImportError:
    print("[WARN] PyYAML not installed in system python3; skipping config.yaml merge. Copy UX sections manually.")
    sys.exit(0)

dest_p = pathlib.Path(sys.argv[1])
src_p = pathlib.Path(sys.argv[2])

dest = yaml.safe_load(dest_p.read_text(encoding="utf-8")) or {}
src = yaml.safe_load(src_p.read_text(encoding="utf-8")) or {}

for key in ("memory", "session_reset", "group_sessions_per_user", "streaming", "display", "skills", "agent", "platform_toolsets", "compression", "prompt_caching"):
    if key in src:
        dest[key] = src[key]

dest_p.write_text(yaml.safe_dump(dest, sort_keys=False, allow_unicode=True), encoding="utf-8")
print(f"[OK] Merged Telegram UX & memory settings into {dest_p} (preserved existing model config)")
PYEOF
fi

echo "==> 4. Restarting Hermes gateway (if running)..."
if command -v hermes >/dev/null 2>&1; then
  hermes gateway restart || echo "[INFO] Gateway not running yet; start with: hermes gateway start"
fi

echo ""
echo "============================================================"
echo "Done! Your Hermes Telegram bot now has:"
echo "  - Anti-robot, bilingual, mobile-first SOUL.md"
echo "  - Pre-loaded USER.md & MEMORY.md (quant toolkit & prefs)"
echo "  - Real-time streaming + clean progress bubbles"
echo "  - Active memory learning (nudge_interval: 8)"
echo "  - Zero .env files created"
echo "============================================================"

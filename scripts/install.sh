#!/usr/bin/env bash
# Amni Ecosystem Plugin Installer & Updater for macOS / Linux
# Alhaq Studio (alhaq.uk) - Zero-Emoji Compliant

set -e

PLUGIN_DIR="${HOME}/.agents/plugins/amni-ecosystem"
REPO_URL="https://github.com/alhaq-studio/amni-agent-plugin.git"

echo "[INFO] Installing / Updating Amni Ecosystem Plugin for Alhaq Studio..."

if [ -d "${PLUGIN_DIR}/.git" ]; then
    echo "[INFO] Existing git repository found at ${PLUGIN_DIR}. Pulling latest updates..."
    git -C "${PLUGIN_DIR}" pull --ff-only
elif [ -d "${PLUGIN_DIR}" ]; then
    echo "[WARNING] Directory ${PLUGIN_DIR} exists but is not a git repository."
    BACKUP_DIR="${PLUGIN_DIR}.bak.$(date +%Y%m%d%H%M%S)"
    mv "${PLUGIN_DIR}" "${BACKUP_DIR}"
    echo "[INFO] Backed up to ${BACKUP_DIR}. Cloning fresh..."
    git clone "${REPO_URL}" "${PLUGIN_DIR}"
else
    echo "[INFO] Cloning ${REPO_URL} to ${PLUGIN_DIR}..."
    mkdir -p "$(dirname "${PLUGIN_DIR}")"
    git clone "${REPO_URL}" "${PLUGIN_DIR}"
fi

# Link Antigravity's active plugin directory (~/.gemini/config/plugins/amni-ecosystem)
# to the canonical clone (~/.agents/plugins/amni-ecosystem) via a symlink
GEMINI_ROOT="${HOME}/.gemini"
CONFIG_DIR="${GEMINI_ROOT}/config"
GEMINI_PLUGINS_DIR="${CONFIG_DIR}/plugins"
GEMINI_PLUGIN_LINK="${GEMINI_PLUGINS_DIR}/amni-ecosystem"

mkdir -p "${GEMINI_PLUGINS_DIR}"

if [ -L "${GEMINI_PLUGIN_LINK}" ]; then
    ln -sfn "${PLUGIN_DIR}" "${GEMINI_PLUGIN_LINK}"
    echo "[OK] Verified Antigravity plugin symlink: ${GEMINI_PLUGIN_LINK} -> ${PLUGIN_DIR}"
elif [ -e "${GEMINI_PLUGIN_LINK}" ]; then
    # Store backup OUTSIDE ~/.gemini/config/plugins/ so Antigravity does not load it as a duplicate plugin
    GEMINI_BACKUP="${GEMINI_ROOT}/amni-ecosystem.bak.$(date +%Y%m%d%H%M%S)"
    echo "[INFO] Backing up standalone Antigravity plugin copy to ${GEMINI_BACKUP}..."
    mv "${GEMINI_PLUGIN_LINK}" "${GEMINI_BACKUP}"
    ln -sfn "${PLUGIN_DIR}" "${GEMINI_PLUGIN_LINK}"
    echo "[OK] Linked Antigravity plugin directory: ${GEMINI_PLUGIN_LINK} -> ${PLUGIN_DIR}"
else
    ln -sfn "${PLUGIN_DIR}" "${GEMINI_PLUGIN_LINK}"
    echo "[OK] Linked Antigravity plugin directory: ${GEMINI_PLUGIN_LINK} -> ${PLUGIN_DIR}"
fi

# Ensure amni-ecosystem is enabled in ~/.gemini/config/config.json without clobbering existing settings
MAIN_CONFIG="${CONFIG_DIR}/config.json"
if [ -f "${MAIN_CONFIG}" ] && command -v python3 >/dev/null 2>&1; then
    python3 - "${MAIN_CONFIG}" <<'PYEOF'
import json, sys
path = sys.argv[1]
try:
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)
    plugins = data.setdefault("plugins", {})
    entry = plugins.get("amni-ecosystem")
    if not isinstance(entry, dict) or entry.get("enabled") is not True:
        plugins["amni-ecosystem"] = {"enabled": True}
        with open(path, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=2)
        print(f"[INFO] Enabled amni-ecosystem in {path}")
except Exception as e:
    print(f"[WARNING] Could not update {path}: {e}")
PYEOF
fi

# Keep ~/.gemini/config/plugins.json synchronized for legacy / CLI references
PLUGINS_CONFIG="${CONFIG_DIR}/plugins.json"
if [ ! -f "${PLUGINS_CONFIG}" ]; then
    cat <<EOF > "${PLUGINS_CONFIG}"
{
  "entries": [
    {
      "path": "${PLUGIN_DIR}"
    }
  ]
}
EOF
    echo "[INFO] Created ${PLUGINS_CONFIG} with plugin registration"
fi

echo "[OK] Amni Ecosystem Plugin successfully installed and synchronized."
echo "[INFO] Canonical Repo: ${PLUGIN_DIR}"
echo "[INFO] Antigravity Link: ${GEMINI_PLUGIN_LINK}"

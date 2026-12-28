#!/usr/bin/env bash
# Re-apply the Wallpaper Depth symlink fix to the installed (materialized)
# plugin copy.
#
# Why this exists: Noctalia materializes plugins from its git sources into
# <state>/noctalia/plugins/materialized. Re-enabling or updating the plugin
# re-exports those files, which restores the upstream depth_helper.py that
# breaks with symlinked wallpaper directories (e.g. ~/Pictures/Wallpapers ->
# dotfiles/media/Wallpapers), failing with "The depth helper returned an
# invalid result.".
#
# The patch keeps the ORIGINAL wallpaper path for the JSON result (so the
# plugin service's strict equality check matches what the shell reports),
# while resolving symlinks only for internal file access.
#
# Idempotent: safe to run any time, including after a plugin update.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH_FILE="$SCRIPT_DIR/../noctalia/patches/wallpaper_depth/depth_helper.py"
PLUGIN_BASE="${XDG_STATE_HOME:-$HOME/.local/state}/noctalia/plugins/materialized/official/wallpaper_depth"
TARGET="$PLUGIN_BASE/depth_helper.py"

if [[ ! -f "$PATCH_FILE" ]]; then
    echo "error: patch file not found: $PATCH_FILE" >&2
    exit 1
fi

if [[ ! -f "$TARGET" ]]; then
    echo "note: plugin not materialized yet at $TARGET (install the plugin first)." >&2
    exit 0
fi

if grep -q "reported_wallpaper" "$TARGET"; then
    echo "ok: wallpaper_depth is already patched ($TARGET)"
else
    cp -f "$PATCH_FILE" "$TARGET"
    chmod +x "$TARGET"
    echo "patched: $TARGET"
fi

if pgrep -x noctalia > /dev/null 2>&1; then
    # Force a fresh generate so any stuck error state is cleared and the mask
    # is re-validated with the patched helper.
    if noctalia msg plugin noctalia/wallpaper_depth:service all generate > /dev/null 2>&1; then
        echo "ok: triggered a fresh mask generation"
    else
        echo "warn: could not trigger regeneration (noctalia up but IPC failed)" >&2
    fi
else
    echo "note: noctalia is not running; the fix will be used on next start."
fi

exit 0
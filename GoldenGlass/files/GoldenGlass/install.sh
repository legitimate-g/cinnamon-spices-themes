#!/usr/bin/env bash
set -Eeuo pipefail

THEME_NAME="GoldenGlass"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
THEME_DIR="${HOME}/.themes/${THEME_NAME}"
GTK4_CONFIG_DIR="${HOME}/.config/gtk-4.0"
GTK4_SOURCE_DIR="${SCRIPT_DIR}/gtk-4.0"

fail() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

on_error() {
    local status=$?
    printf '\nInstallation failed (command exit status %s).\n' "$status" >&2
    printf 'The theme may have been partially copied; rerun the installer after fixing the reported issue.\n' >&2
    exit "$status"
}
trap on_error ERR

# Validate the repository layout before changing anything.
[[ -f "${SCRIPT_DIR}/index.theme" ]] || fail "index.theme was not found. Run this script from the GoldenGlass repository or extracted theme directory."
[[ -f "${SCRIPT_DIR}/cinnamon/cinnamon.css" ]] || fail "cinnamon/cinnamon.css is missing."
[[ -f "${SCRIPT_DIR}/gtk-3.0/gtk.css" ]] || fail "gtk-3.0/gtk.css is missing."
[[ -f "${GTK4_SOURCE_DIR}/gtk.css" ]] || fail "gtk-4.0/gtk.css is missing; GTK4 files cannot be installed."

THEME_COMPONENTS=(cinnamon gtk-2.0 gtk-3.0 gtk-4.0 metacity-1 xfwm4)
for component in "${THEME_COMPONENTS[@]}"; do
    [[ -d "${SCRIPT_DIR}/${component}" ]] || fail "Required theme directory '${component}/' is missing."
done

printf 'Installing %s...\n' "$THEME_NAME"

# Install the complete theme directory structure for Cinnamon, GTK2/3/4,
# and supported window-decoration themes.
mkdir -p -- "$THEME_DIR"
for component in "${THEME_COMPONENTS[@]}"; do
    cp -a -- "${SCRIPT_DIR}/${component}" "$THEME_DIR/"
done
cp -a -- "${SCRIPT_DIR}/index.theme" "$THEME_DIR/"
for file in metadata.json LICENSE; do
    if [[ -f "${SCRIPT_DIR}/${file}" ]]; then
        cp -a -- "${SCRIPT_DIR}/${file}" "$THEME_DIR/"
    fi
done

# GTK4/Libadwaita also reads user CSS from ~/.config/gtk-4.0.
# Copy the stylesheet and its relative assets into that directory.
mkdir -p -- "$GTK4_CONFIG_DIR"
if [[ -f "${GTK4_CONFIG_DIR}/gtk.css" ]] && ! cmp -s -- "${GTK4_SOURCE_DIR}/gtk.css" "${GTK4_CONFIG_DIR}/gtk.css"; then
    backup="${GTK4_CONFIG_DIR}/gtk.css.golden-glass-backup-$(date +%Y%m%d-%H%M%S)-$$"
    cp -a -- "${GTK4_CONFIG_DIR}/gtk.css" "$backup"
    printf 'Existing GTK4 stylesheet backed up to:\n  %s\n' "$backup"
fi
cp -a -- "${GTK4_SOURCE_DIR}/." "$GTK4_CONFIG_DIR/"

printf '\n%s installed successfully.\n' "$THEME_NAME"
printf 'Theme files: %s\n' "$THEME_DIR"
printf 'GTK4 overrides: %s\n' "$GTK4_CONFIG_DIR"
printf '\nNext: open System Settings > Themes and select %s under Desktop and Applications.\n' "$THEME_NAME"
printf 'For the intended appearance, optionally install Blur Cinnamon and Rounded Corners.\n'
printf 'If GTK4 applications were already open, close and reopen them to reload the stylesheet.\n'

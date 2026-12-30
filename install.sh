#!/usr/bin/env bash
# Assemble an SP Night flavour as an Omarchy theme.
#
#   ./install.sh [noite|garoa|jaragua]
#
# A file a theme ships replaces the one Omarchy would generate from colors.toml.
# So the apps that have an SP Night port get that port's own file, and every
# other app keeps following the palette. No mapping is repeated here.
#
# A port checked out next to this repository is used as it is on disk; otherwise
# the file comes from the port's main branch.
set -euo pipefail

flavor="${1:-garoa}"
case "$flavor" in
  noite | garoa | jaragua) ;;
  *) echo "usage: $0 [noite|garoa|jaragua]" >&2; exit 2 ;;
esac

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="$HOME/.config/omarchy/themes/sp-night-$flavor"

# Everything is gathered here first, so a failed download changes nothing.
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

# port <repo> <extension> <file name Omarchy uses>
port() {
  local file="sp_night_$flavor$2"
  if [[ -f $here/../$1/themes/$file ]]; then
    cp "$here/../$1/themes/$file" "$stage/$3"
    echo "  $3  (local checkout)"
  else
    curl -fsSL "https://raw.githubusercontent.com/sp-night/$1/main/themes/$file" -o "$stage/$3"
    echo "  $3  (github)"
  fi
}

cp "$here/themes/sp_night_$flavor.toml" "$stage/colors.toml"
port foot      .ini  foot.ini
port ghostty   ""    ghostty.conf
port alacritty .toml alacritty.toml
port kitty     .conf kitty.conf
port helix     .toml helix.toml
port btop      .theme btop.theme
port eza       .yml  eza.yml

mkdir -p "$dest/backgrounds"
cp "$stage"/* "$dest/"
if [[ -d $here/backgrounds/$flavor ]]; then
  cp "$here/backgrounds/$flavor"/* "$dest/backgrounds/"
fi

# Omarchy does not theme eza. This link makes it follow the current theme; under a
# theme with no eza.yml it dangles, and eza uses its defaults. A theme.yml that is
# already there is left alone.
eza_theme="$HOME/.config/eza/theme.yml"
if [[ ! -e $eza_theme && ! -L $eza_theme ]]; then
  mkdir -p "${eza_theme%/*}"
  ln -s "$HOME/.local/state/omarchy/current/theme/eza.yml" "$eza_theme"
fi

echo "installed in $dest"
echo "switch to it with: omarchy theme set sp-night-$flavor"

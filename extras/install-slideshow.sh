#!/bin/bash
# Installs the 10-second wallpaper slideshow for this theme.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
THEME="$(basename "$(dirname "$DIR")")"   # theme folder name, e.g. "theme" or "photos"
mkdir -p ~/.local/bin
install -m 755 "$DIR/photos-slideshow" ~/.local/bin/photos-slideshow
tmp=$(mktemp)
printf '#!/bin/bash\nsetsid -f "$HOME/.local/bin/photos-slideshow" 10 %q >/dev/null 2>&1\n' "$THEME" > "$tmp"
omarchy hook install post-boot "$tmp"
rm -f "$tmp"
setsid -f ~/.local/bin/photos-slideshow 10 "$THEME" >/dev/null 2>&1
echo "Slideshow installed for theme '$THEME' (changes every 10s while it is active)."

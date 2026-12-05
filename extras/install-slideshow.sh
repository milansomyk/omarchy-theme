#!/bin/bash
# Installs the 10-second wallpaper slideshow for the "photos" theme.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p ~/.local/bin
install -m 755 "$DIR/photos-slideshow" ~/.local/bin/photos-slideshow
tmp=$(mktemp)
printf '#!/bin/bash\nsetsid -f "$HOME/.local/bin/photos-slideshow" 10 >/dev/null 2>&1\n' > "$tmp"
omarchy hook install post-boot "$tmp"
rm -f "$tmp"
setsid -f ~/.local/bin/photos-slideshow 10 >/dev/null 2>&1
echo "Slideshow installed and running (changes every 10s while the photos theme is active)."

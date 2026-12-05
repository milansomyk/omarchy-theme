# Photos — Omarchy theme

A warm, dark Omarchy theme with photo wallpapers and a palette pulled from the photos.

![preview](preview.png)

## Install

```bash
omarchy theme install https://github.com/milansomyk/omarchy-theme
# installs as the theme "theme" (it is applied automatically)
```

## Optional: 10-second wallpaper slideshow

```bash
~/.config/omarchy/themes/theme/extras/install-slideshow.sh
```

Cycles to the next wallpaper every 10 seconds while this theme is active, and starts automatically at login.
Stop it with `pkill -f photos-slideshow`; remove `~/.config/omarchy/hooks/post-boot.d/start-photos-slideshow` to disable it.

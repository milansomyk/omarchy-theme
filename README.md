# Photos — Omarchy theme

A warm, dark Omarchy theme with photo wallpapers and a palette pulled from the photos.

![preview](preview.png)

## Install

```bash
omarchy theme install https://github.com/milansomyk/omarchy-theme
omarchy theme set photos
```

## Optional: 10-second wallpaper slideshow

```bash
~/.config/omarchy/themes/photos/extras/install-slideshow.sh
```

Cycles to the next wallpaper every 10 seconds while the `photos` theme is active, and starts automatically at login.
Stop it with `pkill -f photos-slideshow`; remove `~/.config/omarchy/hooks/post-boot.d/start-photos-slideshow` to disable it.

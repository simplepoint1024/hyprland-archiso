if [ -t 0 ] && [ "$(tty)" = "/dev/tty1" ] && [ -z "${HYPRLAND_ISO_WELCOME_SHOWN:-}" ]; then
  export HYPRLAND_ISO_WELCOME_SHOWN=1
  /usr/local/bin/hyprland-iso-welcome || true
fi

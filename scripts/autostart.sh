#!/bin/sh
# Autostart do rice com log: se algo nao subir, o erro fica em ~/rice.log
LOG="$HOME/rice.log"
echo "=== autostart $(date) ===" >> "$LOG"
echo "XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR" >> "$LOG"
echo "WAYLAND_DISPLAY=$WAYLAND_DISPLAY" >> "$LOG"

# Sessao dbus: no FreeBSD ela nao vem pronta como no Linux com systemd
if [ -z "$DBUS_SESSION_BUS_ADDRESS" ] && command -v dbus-launch >/dev/null 2>&1; then
  eval "$(dbus-launch --sh-syntax)"
  echo "dbus de sessao: $DBUS_SESSION_BUS_ADDRESS" >> "$LOG"
fi

for prog in hyprpaper waybar swaync hypridle; do
  if command -v "$prog" >/dev/null 2>&1; then
    "$prog" >> "$LOG" 2>&1 &
    echo "$prog iniciado (pid $!)" >> "$LOG"
  else
    echo "ERRO: $prog nao encontrado no PATH" >> "$LOG"
  fi
done

wl-paste --watch cliphist store >> "$LOG" 2>&1 &
ls -la "$HOME/Pictures/wallpapers/" >> "$LOG" 2>&1

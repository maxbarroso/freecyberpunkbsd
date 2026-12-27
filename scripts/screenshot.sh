#!/bin/sh
# Screenshot: regiao -> clipboard + arquivo + aviso (rascunho)
dir="$HOME/Pictures/screenshots"; mkdir -p "$dir"
file="$dir/$(date +%Y%m%d-%H%M%S).png"
grim -g "$(slurp -b 0a0a0f88 -c fcee0aff)" "$file" && wl-copy < "$file" \
  && notify-send "Screenshot" "Copiado e salvo em $file"

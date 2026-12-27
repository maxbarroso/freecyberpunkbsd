#!/bin/sh
# ============================================================
#  Cyberpunk Clean — instalador do rice para FreeBSD 15.x
#  ThinkPad E490 / Hyprland (Lua) — feito para o Max
#
#  Uso:
#    ./install.sh              instala pacotes + configs (pergunta antes)
#    ./install.sh --yes        sem perguntas
#    ./install.sh --dry-run    mostra o que faria, nao muda nada
#    ./install.sh --system     + boot ASCII, banner TTY, servicos
#    ./install.sh --autologin  + login automatico -> Hyprland -> hyprlock
#                              (SO com disco criptografado GELI!)
#    ./install.sh --configs-only   so copia as configs, sem pkg
#
#  Rode como seu usuario normal (nao root). Ele pede sudo/doas
#  so para pacotes e para a parte --system.
#  Backup de tudo que for substituido vai para
#  ~/.config-backup-cyberpunk-<data>/
# ============================================================
set -eu

DRY=0; YES=0; SYSTEM=0; AUTOLOGIN=0; CONFIGS_ONLY=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY=1 ;;
    --yes|-y) YES=1 ;;
    --system) SYSTEM=1 ;;
    --autologin) AUTOLOGIN=1; SYSTEM=1 ;;
    --configs-only) CONFIGS_ONLY=1 ;;
    -h|--help) sed -n '2,22p' "$0"; exit 0 ;;
    *) echo "Opcao desconhecida: $arg (use --help)"; exit 1 ;;
  esac
done

SRC=$(cd "$(dirname "$0")" && pwd)
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
STAMP=$(date +%Y%m%d-%H%M%S)
BACKUP="$HOME/.config-backup-cyberpunk-$STAMP"
YELLOW=$(printf '\033[1;33m'); CYAN=$(printf '\033[1;36m')
MAGENTA=$(printf '\033[1;35m'); RESET=$(printf '\033[0m')

say()  { printf '%s==>%s %s\n' "$YELLOW" "$RESET" "$*"; }
info() { printf '%s  ->%s %s\n' "$CYAN" "$RESET" "$*"; }
warn() { printf '%s  !!%s %s\n' "$MAGENTA" "$RESET" "$*"; }
run()  { if [ "$DRY" = 1 ]; then printf '  [dry-run] %s\n' "$*"; else "$@"; fi; }

# ---------- checagens ----------
[ "$(uname -s)" = "FreeBSD" ] || { echo "Este script e para FreeBSD."; exit 1; }
[ "$(id -u)" != 0 ] || { echo "Rode como usuario normal, nao root."; exit 1; }
say "FreeBSD $(freebsd-version) | usuario $USER | origem $SRC"
[ "$DRY" = 1 ] && warn "Modo dry-run: nada sera alterado."

if command -v doas >/dev/null 2>&1; then SUDO=doas
elif command -v sudo >/dev/null 2>&1; then SUDO=sudo
else SUDO=""; warn "Sem doas/sudo: pacotes e sistema precisarao de root manual."; fi

if [ "$YES" = 0 ] && [ "$DRY" = 0 ]; then
  printf 'Instalar o rice Cyberpunk Clean? [s/N] '
  read -r ans; case "$ans" in s|S|sim|SIM) ;; *) echo "Cancelado."; exit 0 ;; esac
fi
if [ "$AUTOLOGIN" = 1 ] && [ "$YES" = 0 ] && [ "$DRY" = 0 ]; then
  warn "Autologin deixa a sessao logada atras do hyprlock."
  printf 'O disco esta criptografado com GELI? [s/N] '
  read -r ans; case "$ans" in s|S|sim|SIM) ;; *) echo "Autologin cancelado por seguranca."; AUTOLOGIN=0 ;; esac
fi

# ---------- pacotes ----------
# Essenciais: se um faltar, o script avisa e segue (nomes conferidos
# nos ports em 2026-12-26; repositorios mudam).
PACKAGES="
drm-kmod seatd dbus
hyprland hyprpaper hyprlock hypridle
waybar wofi swaync mako
kitty fish starship
yazi kew mpv vlc neovim firefox swayimg
grim slurp wl-clipboard cliphist
tela-icon-theme papirus-icon-theme catppuccin-cursor-theme
orbitron nerd-fonts-jetbrainsmono noto-emoji
curl jq git fastfetch python3
"
# Opcionais: tenta, sem drama se nao existirem no repo.
OPTIONAL="swayosd pipewire wireplumber xdg-desktop-portal-hyprland brightnessctl pamixer playerctl thunar"

if [ "$CONFIGS_ONLY" = 0 ]; then
  # kitty e outros pacotes exigem suporte a Linux 64-bit no kernel
  say "Ligando suporte a Linux, seatd, dbus e driver Intel"
  run $SUDO sysrc linux_enable=YES seatd_enable=YES dbus_enable=YES
  run $SUDO service linux start || warn "service linux start falhou"
  run $SUDO sysrc kld_list+="i915kms"
  run $SUDO pw groupmod video -m "$USER" || true
  run $SUDO pw groupmod _seatd -m "$USER" || warn "grupo _seatd nao existe ainda"
  say "Instalando pacotes (pkg)"
  run $SUDO pkg update -f
  for p in $PACKAGES; do
    if pkg info -e "$p" >/dev/null 2>&1; then info "$p ja instalado"
    else run $SUDO pkg install -y "$p" || warn "falhou: $p (segue o jogo)"; fi
  done
  for p in $OPTIONAL; do
    pkg info -e "$p" >/dev/null 2>&1 || run $SUDO pkg install -y "$p" 2>/dev/null \
      || warn "opcional ausente no repo: $p"
  done
fi

# Rajdhani nao esta nos ports: baixa do Google Fonts (licenca aberta)
FONTDIR="$HOME/.local/share/fonts"
if [ ! -f "$FONTDIR/Rajdhani-Bold.ttf" ]; then
  say "Baixando Rajdhani (Google Fonts)"
  run mkdir -p "$FONTDIR"
  for w in Regular Medium SemiBold Bold; do
    run fetch -q -o "$FONTDIR/Rajdhani-$w.ttf" \
      "https://github.com/google/fonts/raw/main/ofl/rajdhani/Rajdhani-$w.ttf" \
      || warn "nao baixou Rajdhani-$w"
  done
  command -v fc-cache >/dev/null 2>&1 && run fc-cache -f "$FONTDIR"
fi

# ---------- configs ----------
say "Copiando configs (backup em $BACKUP)"
copy() { # copy origem destino
  [ -e "$1" ] || { warn "origem ausente: $1"; return; }
  if [ -e "$2" ] && [ "$DRY" = 0 ]; then
    mkdir -p "$BACKUP$(dirname "$2")"; cp -R "$2" "$BACKUP$2"
  fi
  run mkdir -p "$(dirname "$2")"
  run cp -R "$1" "$2"
  info "$2"
}
copy "$SRC/hypr/hyprland.conf"       "$CFG/hypr/hyprland.conf"
# Lua falhou no FreeBSD 15.2/Hyprland 0.56.2: remove para nao competir
run rm -f "$CFG/hypr/hyprland.lua"
copy "$SRC/hypr/hyprlock.conf"       "$CFG/hypr/hyprlock.conf"
copy "$SRC/hypr/hyprpaper.conf"      "$CFG/hypr/hyprpaper.conf"
copy "$SRC/hypr/hypridle.conf"       "$CFG/hypr/hypridle.conf"
copy "$SRC/waybar/config.jsonc"      "$CFG/waybar/config.jsonc"
copy "$SRC/waybar/style.css"         "$CFG/waybar/style.css"
copy "$SRC/kitty/kitty.conf"         "$CFG/kitty/kitty.conf"
copy "$SRC/fish/config.fish"         "$CFG/fish/config.fish"
copy "$SRC/starship.toml"            "$CFG/starship.toml"
copy "$SRC/yazi/theme.toml"          "$CFG/yazi/theme.toml"
copy "$SRC/mpv/mpv.conf"             "$CFG/mpv/mpv.conf"
copy "$SRC/nvim/colors/cyberpunk-clean.lua" "$CFG/nvim/colors/cyberpunk-clean.lua"
copy "$SRC/wofi/config"              "$CFG/wofi/config"
copy "$SRC/wofi/style.css"           "$CFG/wofi/style.css"
copy "$SRC/swaync/config.json"       "$CFG/swaync/config.json"
copy "$SRC/swaync/style.css"         "$CFG/swaync/style.css"
copy "$SRC/swayimg/init.lua"         "$CFG/swayimg/init.lua"
copy "$SRC/swayosd/style.css"        "$CFG/swayosd/style.css"
copy "$SRC/mako/config"              "$CFG/mako/config"
copy "$SRC/gtk-3.0/settings.ini"     "$CFG/gtk-3.0/settings.ini"
copy "$SRC/gtk-3.0/gtk.css"          "$CFG/gtk-3.0/gtk.css"
copy "$SRC/gtk-4.0/settings.ini"     "$CFG/gtk-4.0/settings.ini"
copy "$SRC/gtk-4.0/gtk.css"          "$CFG/gtk-4.0/gtk.css"
run mkdir -p "$HOME/Pictures/wallpapers"
if [ -f "$SRC/wallpaper/nightcity-clean-1920x1080.jpg" ]; then
  copy "$SRC/wallpaper/nightcity-clean-1920x1080.jpg" \
       "$HOME/Pictures/wallpapers/nightcity-clean-1920x1080.png"
else
  # wallpaper nao vai no git (binario): gera na maquina
  run python3 "$SRC/scripts/gerar-wallpaper.py" \
      "$HOME/Pictures/wallpapers/nightcity-clean-1920x1080.png" \
    || warn "nao gerou o wallpaper"
fi
copy "$SRC/scripts/screenshot.sh"    "$HOME/.local/bin/screenshot.sh"
copy "$SRC/scripts/autostart.sh"     "$HOME/.local/bin/autostart.sh"
copy "$SRC/scripts/lockscreen-widgets.sh" "$HOME/.local/bin/lockscreen-widgets.sh"
run chmod +x "$HOME/.local/bin/screenshot.sh" "$HOME/.local/bin/lockscreen-widgets.sh" "$HOME/.local/bin/autostart.sh"

# Firefox: userChrome vai no perfil (precisa do perfil ja criado)
FFPROFILE=$(ls -d "$HOME"/.mozilla/firefox/*.default* 2>/dev/null | head -1 || true)
if [ -n "$FFPROFILE" ]; then
  copy "$SRC/firefox/userChrome.css" "$FFPROFILE/chrome/userChrome.css"
  info "Firefox: ative toolkit.legacyUserProfileCustomizations.stylesheets em about:config"
else
  warn "Perfil do Firefox nao encontrado; abra o Firefox uma vez e rode --configs-only"
fi

# Neovim: ativa o colorscheme se ainda nao houver init.lua
if [ ! -f "$CFG/nvim/init.lua" ]; then
  run mkdir -p "$CFG/nvim"
  if [ "$DRY" = 0 ]; then
    printf 'vim.opt.termguicolors = true\nvim.cmd.colorscheme("cyberpunk-clean")\n' \
      > "$CFG/nvim/init.lua"
  fi
  info "$CFG/nvim/init.lua (novo)"
fi

# fish como shell padrao (opcional, pergunta)
if [ "$YES" = 0 ] && [ "$DRY" = 0 ] && command -v fish >/dev/null 2>&1; then
  printf 'Definir fish como shell padrao? [s/N] '
  read -r ans
  case "$ans" in s|S|sim|SIM) run chsh -s "$(command -v fish)" ;; esac
fi

# ---------- sistema (opcional) ----------
if [ "$SYSTEM" = 1 ]; then
  say "Parte do sistema (servicos, boot ASCII, banner)"
  run $SUDO sysrc seatd_enable=YES dbus_enable=YES
  run $SUDO sysrc kld_list+="i915kms"
  run $SUDO pw groupmod video -m "$USER"
  run $SUDO pw groupmod _seatd -m "$USER" || warn "grupo _seatd nao existe ainda"
  # boot ASCII com cores e espera curta (sem duplicar linhas)
  if [ "$DRY" = 0 ]; then
    $SUDO cp /boot/loader.conf "/boot/loader.conf.bak-$STAMP" 2>/dev/null || true
    for kv in 'loader_gfx="NO"' 'loader_logo="beastie"' \
              'loader_color="YES"' 'autoboot_delay="3"'; do
      key=${kv%%=*}
      grep -q "^$key=" /boot/loader.conf 2>/dev/null \
        || echo "$kv" | $SUDO tee -a /boot/loader.conf >/dev/null
    done
    $SUDO cp "$SRC/boot-login/issue" /etc/issue
    $SUDO cp /etc/gettytab "/etc/gettytab.bak-$STAMP"
    grep -q 'if=/etc/issue' /etc/gettytab \
      || warn "gettytab: adicione :if=/etc/issue: na entrada default (manual, por seguranca)"
  else
    info "[dry-run] loader.conf + /etc/issue + servicos"
  fi
fi

if [ "$AUTOLOGIN" = 1 ]; then
  say "Autologin ttyv0 -> Hyprland -> hyprlock"
  if [ "$DRY" = 0 ]; then
    $SUDO cp /etc/ttys "/etc/ttys.bak-$STAMP"
    $SUDO cp /etc/gettytab "/etc/gettytab.bak2-$STAMP"
    grep -q '^cyberpunk|' /etc/gettytab || printf \
      'cyberpunk|Autologin Cyberpunk:\\\n\t:al=%s:ht:np:sp#115200:\n' "$USER" \
      | $SUDO tee -a /etc/gettytab >/dev/null
    $SUDO sed -i '' "s|^ttyv0.*|ttyv0 \"/usr/libexec/getty cyberpunk\" xterm on secure|" /etc/ttys
    touch "$CFG/hypr/autolock"
    warn "Para desfazer: restaure /etc/ttys.bak-$STAMP e apague $CFG/hypr/autolock"
  else
    info "[dry-run] gettytab + ttys + autolock"
  fi
fi

say "Pronto."
cat <<EOF
Proximos passos:
  1. Reinicie (driver Intel + seatd sobem no boot).
  2. Faca login no TTY: o fish abre o Hyprland sozinho.
     Sem autologin, e so digitar: Hyprland
  3. Atalhos: SUPER+Enter terminal | SUPER+D launcher |
     SUPER+E arquivos | SUPER+B Firefox | SUPER+L bloquear
  Backup do que foi substituido: $BACKUP
EOF

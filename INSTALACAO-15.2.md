# Instalacao limpa FreeBSD 15.2 — ThinkPad E490 (rascunho)
Decisao do Max em 2026-12-26. Nada executado ainda.

## Antes
- [ ] Backup fora do notebook: arquivos, ~/.config, chaves SSH
- [ ] Baixar imagem memstick amd64 da 15.2 e conferir SHA256
- [ ] Gravar pendrive; conferir relogio na BIOS (errata pkgbase)

## Instalador
- [ ] ZFS + criptografia GELI (destrava autologin+hyprlock)
- [ ] Usuario criado, grupos wheel/video/_seatd depois
- [ ] Rede configurada; sincronizar hora (ntpd -gq se preciso)

## Base
- [ ] pkg update; driver Intel (drm-kmod/i915kms), seatd, dbus
- [ ] Snapshot ZFS "base-limpa"

## Desktop (fases, snapshot entre cada uma)
1. Fontes, icones Tela/Papirus, cursor Catppuccin, wallpaper
2. kitty + fish + Starship
3. Hyprland + Waybar + hyprpaper
4. Yazi, kew, mpv, Neovim, wofi, swaync, swayimg, Firefox
5. hyprlock + widgets, screenshot/clipboard/OSD, tema GTK
6. Boot ASCII, banner TTY, autologin -> Hyprland -> hyprlock

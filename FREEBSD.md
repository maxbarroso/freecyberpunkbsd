# Alvo principal: FreeBSD (confirmado pelo Max, 2026-12-26)

O Max usa mesmo o FreeBSD no notebook; Debian/Ubuntu e secundario.
O projeto passa a ser feito primeiro pro FreeBSD, e o Linux herda depois.

## O que ja existe nos ports (conferido em 2026-12-26)

- `x11-wm/hyprland` 0.57.2 (latest) / 0.56.2 (quarterly) — era Lua,
  entao o tema certo e o `hypr/cyberpunk-theme.lua`.
- Familia Hypr: `hyprpaper`, `hyprlock`, `hypridle`, `hyprlauncher`.
- Companheiros: `waybar`, `wofi` / `rofi-wayland`, `mako`, `grim`,
  `slurp`, `wl-clipboard`, `alacritty`, `foot`, `fastfetch`.

Rascunho de pacotes (NAO rodar sem confirmar o setup atual do Max):

    pkg install hyprland waybar hyprpaper hyprlock hypridle \
        wofi mako grim slurp wl-clipboard alacritty fastfetch

## Pre-requisitos / pontos de atencao no FreeBSD

- Maquina: **ThinkPad E490**, GPU **Intel UHD 620** (a RX 6600 e do
  desktop de trabalho do Max, nao do notebook). UHD 620 roda bem no
  FreeBSD via `i915kms` do drm-kmod e aguenta blur em 1920x1080, mas e
  GPU integrada modesta: usar blur leve (size 4, passes 2) no tema.
- Atencao a combinacao versao do FreeBSD x DRM x Mesa: precisa do pacote
  DRM compativel com o release. Confirmar `freebsd-version`.
- `seatd` habilitado e usuario nos grupos `video` e `_seatd`.
- `XDG_RUNTIME_DIR` precisa existir (700, do usuario) pra sessao subir.
- Compartilhamento de tela (PipeWire/portal) e menos maduro que no Linux.
- Hyprland no FreeBSD e funcional pro dia a dia, mas com mais atrito que
  no Linux; Sway e o compositor Wayland mais maduro la (sem blur, porem).

## Confirmar com o Max

- Versao do FreeBSD (`freebsd-version`)
- O que ele roda hoje la: Hyprland, outro Wayland ou X11 (i3 etc.)?
- Terminal e launcher atuais

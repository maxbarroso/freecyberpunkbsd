# freecyberpunkbsd

Rice **Cyberpunk 2077 limpo** para **FreeBSD + Hyprland**, nascido num
ThinkPad E490 (Intel UHD 620). Night City nos detalhes, sem poluição
visual: fundo quase preto, amarelo ácido `#FCEE0A`, ciano `#00F0FF`,
magenta `#FF003C`, cantos cortados, barra HUD e janelas translúcidas
com blur.

## Peças

| Função | Programa |
|---|---|
| Compositor / barra | Hyprland (config em Lua) + Waybar |
| Terminal / shell | kitty + fish + Starship |
| Arquivos | Yazi (Thunar de apoio) |
| Música / vídeo | kew / mpv (VLC de reserva) |
| Editor | Neovim com colorscheme próprio |
| Launcher / notificações | wofi / swaync (mako de plano B) |
| Bloqueio | hyprlock com BTC, XMR, clima pela localização e notícias |
| Navegador / imagem | Firefox tematizado / swayimg |
| Fontes | Rajdhani, Orbitron, JetBrains Mono Nerd Font |
| Ícones / cursor | Tela (+ Papirus de reserva) / Catppuccin amarelo |
| Boot / login | menu ASCII com cores, banner TTY, autologin -> hyprlock |

## Instalação (FreeBSD 15.x)

```sh
git clone https://github.com/maxbarroso/freecyberpunkbsd.git
cd freecyberpunkbsd
./install.sh --dry-run   # mostra o que faria, sem mudar nada
./install.sh             # pacotes + configs, com backup datado
./install.sh --system    # + serviços, driver Intel, boot ASCII, banner
./install.sh --autologin # + login direto no hyprlock (só com GELI!)
```

> Estado: em construção e ainda não testado numa instalação real.
> Rode o `--dry-run` primeiro. O wallpaper binário ainda não está no
> repositório (o instalador avisa e segue sem ele).

## Atalhos

`SUPER+Enter` terminal · `SUPER+D` launcher · `SUPER+E` arquivos ·
`SUPER+B` Firefox · `SUPER+L` bloquear · `Print` screenshot

## Documentação

As decisões de cada peça estão nos arquivos `*.md` deste repo e em
`docs/PROJETO.md`.

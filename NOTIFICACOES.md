# Notificacoes (2026-12-26)

Launcher fechado: wofi (Max ja usou).

## Recomendacao: mako

Nos ports do FreeBSD: x11/mako 1.11.0, sysutils/dunst 1.13.2,
x11/swaync 0.12.6 (sem mantenedor no momento), x11/fnott 1.9.0.

- **mako** (recomendado): leve, Wayland nativo, config simples
  em texto, agrupa por aplicativo, modo nao perturbe, barra de
  progresso. Notificacao discreta que nao rouba concentracao —
  combina com o "fundo limpo" que o Max pediu.
- **swaync**: alem dos avisos, tem painel lateral com historico
  e widgets (volume, brilho, nao perturbe), tema em CSS.
  Mais bonito como HUD, mas mais pesado (GTK) e o port esta
  sem mantenedor.
- **dunst**: o veterano, regras finas e scripts ao receber
  notificacao, funciona em X11 e Wayland; config mais longa.
- **fnott**: minimalista e controlado por teclado, do mesmo
  autor do foot; recursos enxutos.

Rascunho: `mako/config` nas cores do projeto, urgente em magenta.

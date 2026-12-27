# Launcher (2026-12-26)

## Recomendacao: wofi

Nos ports do FreeBSD: x11/wofi 1.5.3, x11/fuzzel 1.15.1,
x11/walker 2.17.2, x11/hyprlauncher 0.1.8.

- **wofi** (recomendado): tema em CSS, a mesma linguagem da
  Waybar do projeto — da pra simular canto cortado com gradiente
  e usar o blur da layer rule ja rascunhada. Simples e maduro.
  Ponto fraco: GTK, pode abrir com leve engasgo.
- **fuzzel**: o mais rapido e leve, config simples de cores e
  borda, mas pouco controle de design (sem canto cortado).
- **rofi**: o mais poderoso em modos e scripts (janelas, ssh,
  calculadora via plugins), tema .rasi capaz; mais bagagem
  da era X11.
- **walker**: o moderno, GTK4 + Rust, varios provedores
  (apps, calculo, arquivos, clipboard); mais pesado e jovem
  no FreeBSD.
- **hyprlauncher**: oficial do Hyprland, ainda cedo (0.1.8).

Rascunho: `wofi/style.css` nas cores do projeto.

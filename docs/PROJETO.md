# Projeto: Desktop Cyberpunk (Linux / FreeBSD)

Ideia do Max (2026-12-26): deixar o ambiente de trabalho do Linux com a
estética de Cyberpunk 2077. Max gosta de design e personalização, mas não
é designer e não conhece as ferramentas — o Muso entra como designer +
quem escreve os temas/configs; o Max aprova o visual e testa.

## Identidade visual (base)

- Fundo: `#0A0A0F` (preto azulado)
- Amarelo ácido (acento principal): `#FCEE0A`
- Ciano neon: `#00F0FF`
- Vermelho/magenta (alertas, detalhes): `#FF003C`
- Texto: `#E6E6E6` / texto apagado: `#8A8FA3`
- Formas: cantos cortados em ângulo, bordas finas brilhantes, HUD/glitch leve
- Fundo LIMPO (feedback do Max, 2026-12-26): nada de cidade neon poluída —
  fundo escuro quase vazio, grade bem sutil e brilho suave, pra não
  atrapalhar a concentração. Night City fica só nos detalhes.
- Janelas com transparência + blur (vidro fosco escuro), texto legível.
- Ambiente: **Hyprland** (decidido em 2026-12-26; Max usa qualquer tiling
  e concordou que Hyprland é o mais apropriado — blur/transparência nativos,
  bordas em gradiente, Waybar em CSS; existe nos ports do FreeBSD).
  Alvo principal: **FreeBSD** (é o que o Max usa mesmo; Debian/Ubuntu é
  secundário). Ports têm Hyprland 0.57.2, então vale a config em Lua.
  Stack, peças v0.1 e checklist FreeBSD em `hyprland/`.
- Conceitos: `conceito-desktop-cyberpunk.jpg` (v1, fundo poluído — rejeitado)
  e `conceito-desktop-cyberpunk-v2.jpg` (v2, fundo limpo + transparência)
- Fontes sugeridas (livres): Rajdhani ou Orbitron (títulos/UI),
  Share Tech Mono ou JetBrains Mono (terminal/código)

## Fases (da mais leve pra mais profunda)

1. **Base visual** — wallpaper exclusivo, paleta, fontes, cursor, ícones.
2. **Terminal + shell** — tema do terminal (kitty/alacritty/wezterm),
   prompt (starship), fastfetch personalizado. Funciona igual no FreeBSD.
3. **Barra e janelas** — depende do ambiente: Waybar (Hyprland/Sway),
   Polybar (i3/bspwm), tema do KDE Plasma ou GNOME. Bordas, transparência,
   blur, cantos cortados onde o ambiente permitir.
4. **Apps** — editor (VS Code/Neovim), navegador, gerenciador de arquivos,
   notificações, tela de bloqueio/login (SDDM/greetd) e boot (Plymouth/GRUB).
5. **Pacote instalável** — dotfiles organizados com script de instalação
   com backup automático e rollback (um comando pra aplicar, um pra voltar).

## O que falta saber pra começar de verdade

- Distro do Linux e ambiente atual (KDE, GNOME, Hyprland, i3...?)
- Terminal e editor que usa
- Resolução do notebook
- Nível de neon: fiel ao jogo (amarelo forte) ou versão mais sóbria pro dia a dia

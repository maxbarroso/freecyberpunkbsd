# Gerenciador de arquivos — comparacao (2026-12-26)

Criterios: combinar com o visual HUD/cyberpunk, leveza no ThinkPad E490
(UHD 620), rodar bem no FreeBSD + Hyprland, e dar pra tematizar nas
cores do projeto (amarelo acido/ciano sobre preto).

## Recomendacao: Yazi (principal) + Thunar (grafico de apoio)

### Yazi — o que mais combina com o projeto
- Gerenciador de terminal (TUI) em Rust, assincrono, muito rapido.
- Vive dentro do terminal transparente: herda o blur e o vidro fosco
  do tema, coisa que nenhum gerenciador grafico faz igual.
- Preview de imagem/video/PDF dentro do terminal, plugins em Lua,
  tema proprio em `theme.toml` (rascunho em `yazi/theme.toml`).
- Nos ports do FreeBSD: `sysutils/yazi` (26.9.1).
- Ponto fraco: arrastar-e-soltar e lixeira/midias removiveis nao sao
  o forte dele; navegacao e pelo teclado (estilo vim).

### Thunar — o grafico de apoio
- Grafico (GTK3, Xfce), leve, rapido, tema GTK aplicavel nas cores
  do projeto, acoes personalizadas no menu de contexto.
- Resolve o que o Yazi nao faz bem: arrastar arquivos, pendrive,
  lixeira, abrir com clique.
- Nos ports: `x11-fm/thunar` (4.20.11).

## Os outros, e por que nao sao a primeira escolha aqui

- **Dolphin (KDE/Qt):** o mais completo (split, preview, abas), mas
  puxa metade do KDE junto e pesa no E490; tematizar fora do Plasma
  da mais trabalho.
- **Nautilus (GNOME):** bonito e nativo Wayland, mas o libadwaita
  resiste a tema customizado — ia brigar com o visual cyberpunk.
- **Nemo (Cinnamon):** meio-termo grafico decente, mas sem vantagem
  clara sobre o Thunar aqui.
- **PCManFM-Qt (LXQt):** leve e honesto, visual mais datado.
- **ranger/lf (terminal):** ranger esta praticamente parado e o
  preview dele e da era X11; lf e bom e minimalista, mas o Yazi
  entrega mais (preview, plugins, velocidade).
- **COSMIC Files:** novo e promissor, mas jovem demais pra apostar agora.

## Decisao do Max (2026-12-26)

"ok me convenceu, vamos fazer com o yazi" — Yazi e o gerenciador do
projeto. Thunar segue como apoio grafico opcional.

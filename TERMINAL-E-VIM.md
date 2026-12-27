# Terminal e Vim (2026-12-26)

## Terminal — recomendacao: kitty

O terminal e a peca que segura Yazi, kew e Vim, entao o criterio
principal e: preview de imagem de verdade, transparencia com blur,
leveza no E490 e suporte solido no FreeBSD.

- **kitty** (recomendado): inventor do protocolo de imagem que o
  Yazi usa com melhor qualidade (unicode placeholders); capa do
  kew e previews do Yazi funcionam nativamente. Abas e splits
  proprios, ligaduras, transparencia, config em texto, suporte
  oficial a BSD. Ativo (0.49+ em 2026).
- **Ghostty**: o novato promissor, ja nos ports do FreeBSD
  (x11/ghostty 1.3.1), protocolo kitty completo e config simples.
  Pesa mais na RAM e e mais jovem; fica como alternativa.
- **foot** (x11/foot 1.29): o mais leve e rapido, Wayland nativo,
  preview via sixel (qualidade menor). Sem abas/splits proprios.
- **WezTerm**: config em Lua (combinaria com Hyprland/Yazi) e
  multiplexador embutido, mas sem release estavel desde fev/2024.
- **Alacritty**: rapido, mas nao mostra imagem nenhuma — mataria
  o preview do Yazi e a capa do kew. Fora.

Rascunho: `kitty/kitty.conf` nas cores do projeto, fundo
transparente pro blur do Hyprland mandar.

## Vim

Max usa Vim pra programar. Da pra tematizar forte:
- colorscheme proprio nas cores do projeto (fundo transparente,
  amarelo/ciano/magenta na sintaxe);
- statusline estilo HUD;
- cursor, numeros de linha e selecao nas cores do tema.
Se for Neovim, abre ainda mais: treesitter, lualine, telescope
com cara de HUD. Perguntar qual dos dois ele usa.

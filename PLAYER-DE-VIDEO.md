# Player de video — mpv x VLC (2026-12-26)

## Recomendacao pro projeto: mpv (principal) + VLC (reserva)

### mpv
- Nos ports do FreeBSD: `multimedia/mpv` 0.42.0, com Wayland, VAAPI,
  Vulkan e LuaJIT no pacote padrao.
- Sem interface pesada: e so o video, com controles que aparecem ao
  passar o mouse. Num tiling como o Hyprland, isso e perfeito —
  nada de janela Qt brigando com o tema.
- Tudo em arquivo de texto (`mpv.conf`, `input.conf`): entra nos
  dotfiles do projeto igual ao Yazi e ao kew.
- Scripts em Lua: uosc (interface moderna tematizavel nas cores do
  projeto), thumbfast (miniatura ao passar na barra de progresso),
  autoload, SponsorBlock.
- Qualidade de imagem superior: shaders, scaling avancado, debanding,
  tone mapping HDR controlado. Decodificacao por hardware via VAAPI
  na UHD 620 do E490.
- Abre instantaneo e usa pouca memoria.

### VLC
- Nos ports: `multimedia/vlc` 3.0.24.
- O canivete suico: toca qualquer formato, DVD/Blu-ray com menu,
  streaming, conversao, arquivo corrompido.
- Interface Qt datada e pouco tematizavel; no Wayland pode cair em
  XWayland. Visualmente, nao combina com o projeto.
- Papel dele aqui: reserva pra quando o mpv nao der conta
  (disco, formato esquisito, stream).

## Rascunho

`mpv/mpv.conf` com as cores do projeto no OSD e legendas, VAAPI
ligado e perfil de qualidade leve pra UHD 620.

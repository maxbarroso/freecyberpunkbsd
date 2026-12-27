# Player de musica — comparacao (2026-12-26)

Criterios: inovacao, visual que combine com o HUD cyberpunk, leveza
no E490 e estar nos ports do FreeBSD.

## Os mais inovadores

### kew — o mais diferente de usar
- Terminal, nos ports: `multimedia/kew` 4.4.6.
- Voce nao navega em pastas: digita parte do nome (`kew nirvana`) e
  ele monta a playlist. Busca parcial em artista/album/musica.
- Capa do album em cores no terminal, cores da interface tiradas da
  propria capa, visualizador de espectro, letras, gapless.
- Simples de instalar e de usar; menos "biblioteca" que os outros.

### MPD + rmpc — o mais bonito e configuravel
- MPD e um daemon: a musica toca em segundo plano e qualquer cliente
  controla (terminal, barra, celular). Nos ports: `audio/musicpd`.
- rmpc (Rust) e o cliente moderno: capa do album, letras sincronizadas,
  visualizador via cava, layout e cores totalmente configuraveis —
  perfeito pro HUD.
- Porem: rmpc so suporta Linux oficialmente e nao esta nos ports do
  FreeBSD; seria compilar via cargo e torcer. Risco de atrito.
- Alternativa nos ports: ncmpcpp, o cliente classico do MPD, tematizavel.

### cmus — o classico leve
- Terminal, nos ports (`audio/cmus` 2.13.1), rapido, teclas vim.
- Sem capa de album nem visualizador: funcional, pouco "uau".

## Graficos, se ele quiser mouse

- **Strawberry** (`audio/strawberry` 1.2.31): colecao/audiophile,
  playlists inteligentes, letras, scrobbler. Completo, visual serio.
- **Amberol** (`audio/amberol`): minimalista estilo GNOME, "toca
  musica e nada mais". Bonito, mas briga com tema customizado.
- **Audacious / DeaDBeeF**: leves e classicos, cara de Winamp/foobar.

## Recomendacao pro projeto

kew como player principal (inovador, visual, esta nos ports) e, se o
Max quiser biblioteca/controlar da barra, MPD + ncmpcpp tematizado.
rmpc fica como experimento futuro, sem promessa no FreeBSD.

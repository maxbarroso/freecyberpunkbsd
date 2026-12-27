#!/bin/sh
# Widgets da tela de bloqueio (rascunho) — uso: lockscreen-widgets.sh crypto|weather|news
# Requer: curl, jq. Cache em /tmp para nao martelar as APIs a cada refresh do hyprlock.

CACHE="/tmp/lockscreen-$1.cache"
MAX_AGE=300  # 5 minutos

fresh() {
    [ -f "$CACHE" ] || return 1
    age=$(( $(date +%s) - $(stat -f %m "$CACHE" 2>/dev/null || stat -c %Y "$CACHE") ))
    [ "$age" -lt "$MAX_AGE" ]
}

case "$1" in
crypto)
    if ! fresh; then
        curl -s --max-time 4 \
          "https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,monero&vs_currencies=usd&include_24hr_change=true" \
        | jq -r '"BTC $\(.bitcoin.usd) (\(.bitcoin.usd_24h_change|floor)%)   XMR $\(.monero.usd) (\(.monero.usd_24h_change|floor)%)"' \
        > "$CACHE.tmp" 2>/dev/null && mv "$CACHE.tmp" "$CACHE"
    fi
    cat "$CACHE" 2>/dev/null || echo "BTC --"
    ;;
weather)
    if ! fresh; then
        # Localizacao automatica pelo IP (wttr.in detecta a cidade);
        # se falhar, cai para Maceio, cidade atual do Max.
        curl -s --max-time 4 "https://wttr.in/?format=%l:+%C+%t" > "$CACHE.tmp" 2>/dev/null
        if [ ! -s "$CACHE.tmp" ] || grep -qi "unknown" "$CACHE.tmp"; then
            curl -s --max-time 4 "https://wttr.in/Maceio?format=%l:+%C+%t" > "$CACHE.tmp" 2>/dev/null
        fi
        [ -s "$CACHE.tmp" ] && mv "$CACHE.tmp" "$CACHE"
    fi
    cat "$CACHE" 2>/dev/null || echo "--"
    ;;
news)
    if ! fresh; then
        curl -s --max-time 4 "https://feeds.bbci.co.uk/portuguese/rss.xml" \
        | grep -o '<title>[^<]*</title>' | sed -n '3p' | sed 's/<[^>]*>//g' \
        > "$CACHE.tmp" 2>/dev/null && mv "$CACHE.tmp" "$CACHE"
    fi
    cat "$CACHE" 2>/dev/null || echo ""
    ;;
esac

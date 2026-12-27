#!/bin/sh
# Rode como root, uma unica vez, num FreeBSD recem-instalado:
#   su -
#   sh bootstrap-doas.sh max
set -eu
USER_NAME="${1:-max}"
if [ "$(id -u)" -ne 0 ]; then
  echo "Rode como root: su -" >&2; exit 1
fi
pkg install -y doas
pw groupmod wheel -m "$USER_NAME"
printf 'permit nopass %s\n' "$USER_NAME" > /usr/local/etc/doas.conf
chmod 600 /usr/local/etc/doas.conf
echo "Pronto. Teste como $USER_NAME: doas whoami"

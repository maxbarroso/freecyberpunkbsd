# FreeBSD nao tem systemd: XDG_RUNTIME_DIR precisa ser criado na mao
if not set -q XDG_RUNTIME_DIR
    set -gx XDG_RUNTIME_DIR /var/run/user/(id -u)
end
if not test -d $XDG_RUNTIME_DIR
    mkdir -p $XDG_RUNTIME_DIR
    chmod 700 $XDG_RUNTIME_DIR
end

if status is-interactive
    starship init fish | source
    set -g fish_greeting
    alias ll 'ls -lah'
    alias rice 'cd ~/.config/hypr'
end
# TTY principal: abre o Hyprland direto apos o login
if test (tty) = /dev/ttyv0; and not set -q WAYLAND_DISPLAY
    exec start-hyprland
end

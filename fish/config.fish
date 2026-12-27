if status is-interactive
    starship init fish | source
    set -g fish_greeting
    alias ll 'ls -lah'
    alias rice 'cd ~/.config/hypr'
end
# TTY principal: abre o Hyprland direto apos o login
if test (tty) = /dev/ttyv0; and not set -q WAYLAND_DISPLAY
    exec Hyprland
end

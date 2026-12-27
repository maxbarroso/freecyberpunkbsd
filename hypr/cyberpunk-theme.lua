-- Cyberpunk clean theme v0.1 — Hyprland >= 0.55 (config em Lua)
-- RASCUNHO: nao instalar sem confirmar distro/versao do Hyprland do Max.
-- Uso futuro: require("cyberpunk-theme") no hyprland.lua, ou colar o bloco.

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 12,
        border_size = 2,
        col = {
            -- amarelo acido -> ciano, o gradiente da borda ativa
            active_border = { colors = { "rgba(fcee0aff)", "rgba(00f0ffff)" }, angle = 45 },
            inactive_border = "rgba(2a2f3aaa)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 0, -- canto reto: o "corte" vem da barra/widgets, nao da janela
        active_opacity = 0.92,
        inactive_opacity = 0.82,
        fullscreen_opacity = 1.0,
        dim_inactive = true,
        dim_strength = 0.12,
        blur = {
            enabled = true,
            size = 4, -- leve, pensando na UHD 620 do ThinkPad E490
            passes = 2,
            vibrancy = 0.18,
            noise = 0.01,
            popups = true,
        },
        shadow = {
            enabled = true,
            range = 18,
            render_power = 3,
            color = 0x66000000,
        },
    },
})

-- Blur atras da barra HUD e do launcher (layers, nao janelas)
hl.layer_rule({ match = { namespace = "waybar" }, blur = true, ignore_alpha = 0.2 })
hl.layer_rule({ match = { namespace = "wofi" }, blur = true, ignore_alpha = 0.2 })
hl.layer_rule({ match = { namespace = "rofi" }, blur = true, ignore_alpha = 0.2 })

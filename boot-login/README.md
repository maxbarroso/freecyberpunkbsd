# Boot e login — decisoes do Max (2026-12-26)
- Boot: menu ASCII (loader_gfx=NO), cores ligadas, espera de 3s.
- Login: TTY enfeitado, banner /etc/issue via gettytab (if=),
  motd proprio via /etc/motd.template.
- Truque: autologin no ttyv0 (gettytab al=usuario, /etc/ttys),
  fish abre Hyprland e hyprlock trava na hora.
  SO com disco criptografado (GELI) — confirmar antes.
- ly fica como opcao futura, instalacao manual.

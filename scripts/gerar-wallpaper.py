#!/usr/bin/env python3
# Gera o wallpaper limpo Night City (1920x1080 PNG) sem dependencias.
import struct, sys, zlib

W, H = 1920, 1080
out = sys.argv[1] if len(sys.argv) > 1 else "nightcity-clean-1920x1080.png"

def px(x, y):
    # fundo preto-azulado com grade sutil e brilho nos cantos
    r, g, b = 10, 10, 15
    if x % 64 == 0 or y % 64 == 0:
        r, g, b = 18, 20, 30
    d1 = ((x / W) ** 2 + (y / H) ** 2) ** 0.5
    glow = max(0.0, 1.0 - d1 * 1.6)
    r += int(40 * glow); g += int(38 * glow); b += int(4 * glow)
    d2 = (((W - x) / W) ** 2 + ((H - y) / H) ** 2) ** 0.5
    glow2 = max(0.0, 1.0 - d2 * 1.6)
    g += int(30 * glow2); b += int(34 * glow2)
    # moldura HUD fina com cantos cortados
    m = 28
    on_frame = (m <= x < W - m and y in (m, H - m - 1)) or \
               (m <= y < H - m and x in (m, W - m - 1))
    cut = (x - m) + (y - m) < 42 or (W - m - x) + (y - m) < 42 or \
          (x - m) + (H - m - y) < 42 or (W - m - x) + (H - m - y) < 42
    if on_frame and not cut:
        return (252, 238, 10)
    return (min(r, 255), min(g, 255), min(b, 255))

raw = bytearray()
for y in range(H):
    raw.append(0)
    for x in range(W):
        raw += bytes(px(x, y))

def chunk(tag, data):
    c = struct.pack(">I", len(data)) + tag + data
    return c + struct.pack(">I", zlib.crc32(tag + data) & 0xffffffff)

png = b"\x89PNG\r\n\x1a\n"
png += chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0))
png += chunk(b"IDAT", zlib.compress(bytes(raw), 6))
png += chunk(b"IEND", b"")
open(out, "wb").write(png)
print("wallpaper gerado:", out)

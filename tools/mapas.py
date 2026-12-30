#!/usr/bin/env python3
"""Las rondas, dibujadas con lo que hay en el disco: el mapa (modulos 23 y 24, o NYAN.DAT), la hoja de casillas (modulo 21), los dibujos del gato y los
colores (0x6102 del juego).   mapas.py CARPETA      mapas.py coteja: contra la VRAM del emulador, punto por punto"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos as M  # noqa: E402
import rondas as R  # noqa: E402

HOJA = M.D[672 * 512:704 * 512]                                         # 256 x 128 puntos, cuatro bits por punto
J = M.bytes_de("juego")


def colores(a=0x6102):
    return [((J[a - 0x4000 + 2 * i] >> 4 & 7) * 255 // 7, (J[a - 0x3FFF + 2 * i] & 7) * 255 // 7, (J[a - 0x4000 + 2 * i] & 7) * 255 // 7) for i in range(16)]


def casilla(c):
    o = []
    for j in range(8):
        f = HOJA[(c >> 5) * 1024 + j * 128 + (c & 31) * 4:][:4]
        o.append([x for b in f for x in (b >> 4, b & 15)])
    return o


def ronda(n):
    """256 x 192 numeros de color: la fila de arriba y las 23 del mapa, como pinta_ronda (0x556D)"""
    b = R.RONDA[n]
    k = int(n.lstrip("U"))
    t = bytearray(J[0x6C5A - 0x4000:0x6C7A - 0x4000])
    t[23:25] = b"%02d" % k
    t[28:30] = b"%02d" % b.count(8)
    m = bytes(t) + bytes(0x16 if c & 128 else 0 if c in (0x1E, 0x1F, 0x3E, 0x3F) else c for c in b[:736])
    p = [[0] * 256 for _ in range(192)]
    for i, c in enumerate(m):
        q = casilla(c)
        for j in range(8):
            p[i // 32 * 8 + j][i % 32 * 8:i % 32 * 8 + 8] = q[j]
    return p, m


def con_gato(p, m, n):
    b = R.RONDA[n]
    i = b.find(0x1E)
    x, y = (i % 32 * 8, i // 32 * 8 + 8) if i >= 0 else (8, 16)
    d = J[0x6232 - 0x4000:]
    p = [f[:] for f in p]
    for j in range(16):
        for k in range(16):
            v = 0
            for s, c in ((0, 0x60B2), (1, 0x60C2)):
                q = d[32 * s + j + 16 * (k >> 3)] >> (7 - (k & 7)) & 1
                v |= q * (J[c - 0x4000 + j] & 15)
            if v:
                p[min(191, y + j + 1)][x + k] = v
    return p


def main(argv):
    from PIL import Image
    if argv[1] == "coteja":
        import partida as P
        p = P.Partida().portada()
        m, base, mal = p.m, p.m.guarda(), 0
        for n in [str(i + 1) for i in range(40)] + ["U10"]:
            m.repon(base)
            p.a_ronda(n)
            m.hasta(0x4172, tope=1500)
            v = m.puntos(0, 0, 256, 192)
            q, _ = ronda(n)
            d = sum(a != c for a, c in zip(v, (c for f in q for c in f)))
            mal += d
            if d:
                print("ronda", n, d, "puntos distintos")
        print("41 rondas dibujadas desde el disco contra la VRAM: %d puntos distintos de %d" % (mal, 41 * 256 * 192))
        return 1 if mal else 0
    pal = [c for q in colores() for c in q]
    for n in [str(i + 1) for i in range(40)] + ["U10"]:
        p, m = ronda(n)
        i = Image.new("P", (256, 192))
        i.putpalette(pal + [0] * (768 - len(pal)))
        i.putdata([c for f in con_gato(p, m, n) for c in f])
        i.resize((512, 384), 0).save(os.path.join(argv[1], "ronda_%s.png" % n), optimize=True)
    print("41 rondas")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

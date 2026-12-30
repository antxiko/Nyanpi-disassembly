#!/usr/bin/env python3
"""Las escenas de la web, jugadas en el emulador: escenas.py CARPETA nombre ... Lo que se escribe en la memoria se dice en la web, al lado de cada una."""
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402
import rondas as R  # noqa: E402

CV = (0, 10, 256, 202)                                                  # las 192 lineas de Nyanpi
TODO = (0, 0, 256, 212)
DEST = "."


class Graba:
    def __init__(self, m, caja=TODO, paso=4):
        self.m, self.f, self.caja, self.paso, self.antes = m, [], caja, paso, m.cuadro

    def mira(self):
        """apunta lo que se ve, con los cuadros que han pasado desde la ultima vez"""
        d, self.antes = self.m.cuadro - self.antes, self.m.cuadro
        if self.f:
            self.f[-1][1] += d
        i = self.m.foto().convert("RGB").crop(self.caja)
        if not self.f or self.f[-1][0].tobytes() != i.tobytes():
            self.f.append([i, 0])

    def corre(self, n, paso=None):
        paso = paso or self.paso
        for _ in range(0, n, paso):
            self.m.corre(paso)
            self.mira()
        return self

    def tecla(self, t, n=6, suelta=30, paso=None):
        self.m.tecla(*(t if isinstance(t, tuple) else (t,)))
        self.corre(n, paso)
        self.m.tecla()
        return self.corre(suelta, paso)

    def guarda(self, nom, fin=120, colores=64, rapido=1):
        L = [x for x in self.f]
        L[-1][1] += fin
        an, al = L[0][0].size
        st = max(1, len(L) // 20)
        k = L[::st][:22] + [L[-1]]
        w = Image.new("RGB", (an, al * len(k)))
        for j, (i, _) in enumerate(k):
            w.paste(i, (0, j * al))
        p = w.quantize(colores)
        q = [i.quantize(palette=p, dither=0) for i, _ in L]
        ac, t = 0, []
        for _, d in L:
            ac += d * 1000 / 59.92 / rapido
            t.append(max(20, int(round((ac - sum(t)) / 10) * 10)))
        r = os.path.join(DEST, nom + ".gif")
        q[0].save(r, save_all=True, append_images=q[1:], duration=t, loop=0, optimize=True)
        print(nom, len(q), "%.1f s" % (sum(t) / 1000), os.path.getsize(r) // 1024, "KB", flush=True)


def foto(m, nom, caja=TODO, fina=False):
    c = tuple(2 * x for x in caja) if fina else caja
    m.foto(fina=fina).convert("RGB").crop(c).quantize(64).save(os.path.join(DEST, nom + ".png"), optimize=True)
    print(nom, flush=True)


def nyan():
    p = P.Partida().portada()
    return p, p.m


# ------------------------------------------------------------ Nyanpi
def portada():
    p, m = nyan()
    foto(m, "portada", CV)
    p.aprieta("espacio", 4, 40)
    p.aprieta("espacio", 4, 120)
    foto(m, "elige_ronda", CV)
    p.aprieta("espacio", 4, 260)
    foto(m, "elige_gato", CV)


def soluciones(cuales=None):
    o = R.soluciones()
    p, m = nyan()
    base = m.guarda()
    for n in cuales or o:
        m.repon(base)
        p.a_ronda(n)
        m.hasta(P.DECIDE, tope=1500)
        g = Graba(m, CV)
        p.juega(o[n], cada=lambda q, i: g.mira())
        g.corre(120, 8)
        g.guarda("solucion_%s" % n, 60, 32)


def trozo(nom, n, s, ini, caja, fin=60, paso=2):
    """un pedazo de la solucion de una ronda, cuadro a cuadro: las jugadas de `ini` en adelante"""
    p, m = nyan()
    p.a_ronda(n)
    if ini:
        p.juega(s[:ini])
    else:
        m.hasta(P.DECIDE, tope=1500)
    g = Graba(m, caja, paso)
    m.cada = lambda _: g.mira() if m.cuadro % paso == 0 else None
    p.juega(s[ini:])
    m.cada = None
    g.corre(30, paso).guarda(nom, fin, 32)


def detalles():
    o = R.soluciones()
    trozo("torno", "10", o["10"][:29], 20, CV)
    trozo("salto", "1", o["1"][:32], 27, CV)
    trozo("ovillos", "3", o["3"][:16], 0, CV)
    p, m = nyan()                                                      # un torno que no puede girar: se pone una pared a mano en el mapa, donde va a dar el brazo
    p.a_ronda("10")
    p.juega(o["10"][:8])
    x, y = m.lee(0xD008), m.lee(0xD009)
    m.pon(0xD200 + 16 * 32 + 13, 0x16)
    antes = m.lee(0xD200, 768)
    p.juega("R")
    d = m.lee(0xD200, 768)
    print("atasco: casillas que cambian:", [i for i in range(768) if d[i] != antes[i]], "; el gato, de", (x, y), "a", (m.lee(0xD008), m.lee(0xD009)))


def sentado():
    p, m = nyan()
    p.a_ronda(1)
    m.hasta(P.DECIDE, tope=1500)
    g = Graba(m, (0, 162, 64, 202), 4)
    g.corre(460).guarda("sentado", 0, 32)


def gatos():
    """los ocho gatos, andando: se escribe cual en 0xD797 y se pasa por la rutina que carga sus dibujos (0x5D8C)"""
    p, m = nyan()
    base = m.guarda()
    todo = []
    for k in range(8):
        m.repon(base)
        p.a_ronda(1, k)
        m.hasta(P.DECIDE, tope=1500)
        q = []
        for t, n in (("derecha", 48), (None, 10), ("z", 40), (None, 30), ("izquierda", 48), (None, 24)):
            m.tecla(*([t] if t else []))
            for _ in range(0, n, 4):
                m.corre(4)
                q.append(m.foto().convert("RGB").crop((8, 158, 72, 198)))
        todo.append(q)
    f = []
    for j in range(min(map(len, todo))):
        w = Image.new("RGB", (264, 84))
        for k in range(8):
            w.paste(todo[k][j], (k % 4 * 66 + 1, k // 4 * 42 + 1))
        f.append(w)
    pal = f[0].quantize(48)
    f = [x.resize((528, 168), 0).quantize(palette=pal, dither=0) for x in f]
    f[0].save(os.path.join(DEST, "gatos.gif"), save_all=True, append_images=f[1:], duration=70, loop=0, optimize=True)
    print("gatos", len(f), flush=True)


def nombres():
    """pasada la ronda 40: se escribe la 41 y sale solo"""
    p, m = nyan()
    p.a_ronda(41)
    m.corre(30)
    g = Graba(m, CV, 6)
    g.corre(60 * 62).guarda("nombres", 200, 48)


def editor():
    p, m = nyan()
    p.aprieta("abajo", 4, 10)
    p.aprieta("espacio", 4, 300)
    m.corre(200)
    foto(m, "editor_menu", CV)
    p.aprieta("abajo", 4, 16)
    p.aprieta("x", 4, 200)
    g = Graba(m, CV, 4)
    for t, n in (("derecha", 30), ("abajo", 60), ("x", 6), (None, 20), ("z", 6), (None, 12), ("z", 6), (None, 12), ("derecha", 40), (None, 6), ("x", 6), (None, 30), ("z", 6), (None, 12), ("abajo", 30), (None, 6), ("x", 6), (None, 30), ("z", 6),
                 (None, 12), ("izquierda", 60), (None, 6), ("x", 6), (None, 60)):
        m.tecla(*([t] if t else []))
        g.corre(n)
    m.tecla()
    g.guarda("editor", 100, 32)


# ------------------------------------------------------------ el menu de la serie, DMSYS y los tres juegos
def menus():
    foto(P.serie(fm=False).m, "serie_menu", TODO)
    p, m = nyan()
    m.pon(0xFD9F, *m.lee(0x42E0, 5))                                    # a mano: se salta al menu de desarrollo de DMSYS (0x017C)
    m.z.sp, m.z.pc = 0xD000, 0x017C
    m.corre(400)
    foto(m, "dmsys_menu", TODO, True)


def presentacion():
    p = P.serie("OPEN")
    m = p.m
    m.hasta(0xDD0D, tope=4000)
    for _ in range(4000):                                              # los rotulos del principio se saltan: hasta que se copia el dibujo (linea 320)
        m.corre(4)
        if sum(c != 0 for c in m.puntos(90, 60, 80, 90)) > 3000:
            break
    g = Graba(m, TODO, 6)
    g.corre(60 * 26)
    g.guarda("forever_titulo", 120, 48)


def a_forever():
    p = P.serie("OPEN")
    m = p.m
    for _ in range(300):
        p.aprieta("espacio", 4, 20)
        if m.lee(0x9800, 3) == bytes((0xC3, 0x0B, 0x9A)) and m.lee(0x9803) == 0xC3:
            break
    m.corre(900)
    return p, m


def forever():
    p, m = a_forever()
    foto(m, "forever_elige")
    base = m.guarda()
    for k in range(6):
        m.repon(base)
        m.tecla("shift")                                               # SHIFT: los seis por su orden
        m.hasta(0x98E6, tope=3000)
        m.tecla()
        for i in range(6):
            m.pon(0xD6A2 + i, (k + i) % 6)                             # a mano: que empiece por el k
        m.hasta(0x9AB9, tope=600)
        m.corre(20)
        g = Graba(m, (0, 10, 256, 202), 3)
        for i in range(36):
            m.pon(0xD6A9, 5)
            m.tecla(*(["derecha", "arriba", "izquierda", "abajo"][i // 3 % 4], "espacio") if i % 2 else (["derecha", "arriba", "izquierda", "abajo"][i // 3 % 4],))
            g.corre(12)
        m.tecla()
        g.guarda("forever_%d" % (k + 1), 30, 48)


def forever_fin():
    p, m = a_forever()
    m.tecla("shift")
    m.hasta(0x98E6, tope=3000)
    m.tecla()
    m.hasta(0x9AB9, tope=600)
    base = m.guarda()
    m.pon(0xD6A9, 1)                                                   # a mano: la ultima vida
    m.pon(0xD6B2, 255)                                                 # y que le han dado
    m.hasta(0x9B95, tope=2000)
    m.corre(30)
    foto(m, "forever_game_over")
    m.repon(base)
    m.corre(120)
    m.tecla("ctrl", "s", "u", "m")                                      # el truco
    for i in range(6):
        m.hasta(0x9AFA, tope=4000)
        print("escenario acabado con CTRL+S+U+M:", i + 1, flush=True)
        m.corre(2)
        if i < 5:
            m.hasta(0x9AB9, tope=2000)
    m.tecla()
    m.corre(1000)
    g = Graba(m, TODO, 16)
    g.corre(60 * 105)
    g.guarda("forever_final", 300, 48, 2)


def a_submarino():
    p = P.serie("SM")
    m = p.m
    m.corre(1500)
    return p, m


def submarino():
    p, m = a_submarino()
    foto(m, "submarino_portada")
    p.aprieta("espacio", 6, 200)
    foto(m, "submarino_reglas")
    p.aprieta("espacio", 6, 10)
    m.hasta(0xA25A, tope=6000)
    base = m.guarda()
    g = Graba(m, (0, 10, 256, 202), 3)
    for t, n in (("espacio", 20), (None, 60), ("izquierda", 30), (("izquierda", "espacio"), 30), (None, 40), ("derecha", 40), (("derecha", "espacio"), 10), (None, 60), ("espacio", 6), (None, 60), ("izquierda", 40), ("espacio", 6), (None, 90)):
        m.tecla(*(t if isinstance(t, tuple) else (t,) if t else ()))
        g.corre(n)
    g.guarda("submarino_partida", 30, 48)
    m.repon(base)
    m.tecla()
    m.pon(0xD363, 1)                                                   # a mano: un punto de aire
    g = Graba(m, (0, 10, 256, 202), 3)
    g.corre(200).guarda("submarino_ahogado", 60, 48)
    for nom, n in (("submarino_capitan", 30), ("submarino_degradado", 3)):
        m.repon(base)
        m.ponw(0xD427, n)                                              # a mano: los hundidos
        m.pon(0xD351, 2)
        m.corre(2200)
        foto(m, nom)


def daruma():
    p = P.serie("DARUMA")
    m = p.m
    m.corre(1700)
    foto(m, "daruma_portada")
    p.aprieta("espacio", 8, 500)
    foto(m, "daruma_reglas")
    p.aprieta("espacio", 8, 500)
    foto(m, "daruma_turno")
    p.aprieta("espacio", 8, 10)
    m.corre(900)
    g = Graba(m, TODO, 6)
    for i in range(3):
        for t, n in (("derecha", 8), (None, 30), ("abajo", 8), (None, 30), ("espacio", 10), (None, 1100)):
            m.tecla(*([t] if t else []))
            g.corre(n)
    g.guarda("daruma_partida", 60, 32)


if __name__ == "__main__":
    DEST = sys.argv[1]
    for q in sys.argv[2:]:
        q, _, r = q.partition(":")
        globals()[q](*([r.split(",")] if r else []))

#!/usr/bin/env python3
"""Nyanpi, jugado en el emulador (tools/maquina.py): de la portada a la ronda que se quiera, y una solucion de src/soluciones.txt tecla a tecla.
Para empezar en una ronda sin haber pasado las de antes se escribe en la memoria: la ronda (0xD791 y 0xD792) y, con las del usuario, el bit 7 de 0xD795."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rondas as R  # noqa: E402
from maquina import Maquina  # noqa: E402

PARTE, RONDA, BCD, BANDERAS, GATO = 0xD790, 0xD791, 0xD792, 0xD795, 0xD797
DECIDE, SALTA, SUBE = 0x4723, 0x4347, 0x43B6                           # de pie y sin nada que hacer; agachado; ya en el aire
COGE, ACABADA = 0x47EA, 0x4698


class Partida:
    def __init__(self, **k):
        self.m = Maquina(**k)

    def aprieta(self, t, n=4, suelta=10):
        self.m.tecla(t)
        self.m.corre(n)
        self.m.tecla()
        self.m.corre(suelta)

    def portada(self):
        self.m.hasta(0x5A9E, tope=3000)
        self.m.corre(60)
        return self

    def a_ronda(self, n, gato=0):
        """el cartel de la ronda n ("U3": la 3 del usuario) y la partida: se escribe cual y se sigue por donde se acaba de elegir gato"""
        m, u = self.m, str(n)[0] == "U"
        k = int(str(n).lstrip("U"))
        if u:                                                          # las del usuario se traen con LOAD: aqui se escriben en la VRAM, donde las deja
            for i in range(20):
                b = R.RONDA["U%d" % (i + 1)]
                for j, c in enumerate(b):
                    m.vram[0x1C000 + i * 768 + j] = c
        m.pon(RONDA, k)
        m.pon(BCD, k // 10 << 4 | k % 10)
        m.pon(BANDERAS, 0x80 if u else 0)
        m.pon(GATO, gato)
        m.z.sp = 0xD000
        m.z.pc = 0x5D8C
        return self

    def juega(self, s, cada=None):
        """las jugadas de una solucion; dice donde se queda: 'acabada' o por cual va"""
        m = self.m
        m.hasta(DECIDE, ACABADA, tope=1500)
        for i, j in enumerate(s):
            lado = "izquierda" if j in "lL" else "derecha"
            if cada:
                cada(self, i)
            if j in "LR":
                m.tecla(lado)
                m.hasta(0x4773, tope=20)                               # ha empezado el paso
            else:
                m.tecla("z")
                m.hasta(SALTA, tope=20)
                m.tecla("z", lado)
                m.hasta(SUBE, tope=20)
            m.tecla()
            m.corre(1)
            if m.hasta(DECIDE, ACABADA, tope=400) == ACABADA:
                return "acabada" if i == len(s) - 1 else "acabada antes: %d" % i
        return "sin acabar"


JUEGO = {"SM": 10, "DARUMA": 11, "OPEN": 12}


def serie(cual=None, fm=True):
    """El menu de la serie Sum (modulo 43), que en este disco nadie carga: se pide a mano a DMSYS (0xC006) y se deja la memoria en la pagina 0, que es
    como lo espera. Con `cual`, se mueve la marca con las teclas hasta ese juego y se elige."""
    p = Partida(fm=fm)
    m = p.portada().m
    m.hasta(0x5ABA, tope=100)
    m.pon(0xFD9F, *m.lee(0x42E0, 5))                                   # el gancho que habia, como hace quita_interrupcion
    m.z.pc, m.z.a, m.z.sp = 0xC006, 23, 0xD000
    m.hasta(0x4000, tope=600)
    m.z.sp = 0xCFFE
    m.ponw(0xCFFE, 0x4000)
    m.z.pc = 0xC00C
    m.corre(400)
    if cual:
        for _ in range(60):
            if m.lee(0xC023) == JUEGO[cual]:
                break
            p.aprieta("abajo", 6, 16)
        p.aprieta("espacio", 6, 16)
    return p


def main(argv):
    o, mal = R.soluciones(), 0
    base = None
    p = Partida()
    p.portada()
    base = p.m.guarda()
    for n in argv[1:] or o:
        p.m.repon(base)
        p.a_ronda(n)
        try:
            r = p.juega(o[n])
        except RuntimeError as e:
            r = str(e)
        mal += r != "acabada"
        print("ronda %s: %d jugadas, %s" % (n, len(o[n]), r), flush=True)
    print("%d de %d rondas acabadas en el emulador" % (len(argv[1:] or o) - mal, len(argv[1:] or o)))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

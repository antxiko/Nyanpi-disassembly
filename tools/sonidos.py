#!/usr/bin/env python3
"""Las musicas y los efectos, tocados por el propio motor del juego en el emulador: se pone en la memoria el programa que los trae, se le pide cada sonido
por su numero y se apunta, cuadro a cuadro, lo que escribe en los chips. tools/fmsynth.c lo sintetiza. Sin FM-PAC suena el PSG solo; con el, los dos.

Uso: sonidos.py CARPETA psg|fm CONTEXTO [numero ...]      sonidos.py lista"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import partida as P  # noqa: E402
from maquina import CUADRO, GCC, Maquina  # noqa: E402

SALIDA = 44100
TOPE = int(os.environ.get("TOPE", 240))                              # segundos: lo que no haya dado la vuelta para entonces, se corta bajando
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = {False: (1.43, 0.90), True: (0.75, 0.90)}     # PSG solo; PSG y FM juntos
AQUI_CORRE = 0xBF00


class Motor:
    """DMSYS, con las musicas de Nyanpi: 0x6C7A del juego"""
    NOMBRE, FICHAS, LARGO, VOCES, CAMPOS, CADA = "nyanpi", 0x14B5, 0x28, 13, (0, 7, 8, 13, 14), 0x0121
    LISTA = [1, 2, 3, 4, 16, 17, 18, 19, 20, 21]

    def __init__(self, fm):
        self.m = m = Maquina(fm=fm)
        m.hasta(0x5A9E, tope=3000)                                      # la portada: todo esta puesto
        m.pon(0xFD9A, 0xC9)
        m.pon(0xFD9F, 0xC9)
        self.llama(0x0124)
        self.llama(0x012A, 0xC0 if fm else 0)                           # que chip hay...
        self.llama(0x012A, 3, hl=0x6C7A)                                # ... donde estan las tablas...
        self.llama(0x0130, 2)                                          # ... y a tocar

    def pide(self, n):
        self.llama(0x012D, n)

    def llama(self, dire, a=0, hl=0, tope=400):
        """ld a,A / ld hl,HL / call DIRE / di / jr $: con la memoria en la pagina 0, donde vive el motor"""
        m = self.m
        m.pon(AQUI_CORRE, 0xF3, 0x3E, a, 0x21, hl & 255, hl >> 8, 0xCD, dire & 255, dire >> 8, 0xF3, 0x18, 0xFE)
        m.z.sp = 0xBEF0
        m.vr[15] = 0                                                   # el estado 0, que es el que mira la interrupcion de la BIOS
        m.vr[0] &= 0xEF                                                # y sin la de linea
        m.z.pc = AQUI_CORRE
        m.z.iff = 0
        m.z.halt = 0
        m.hasta(AQUI_CORRE + 10, tope=tope)

    def cuadro(self):
        m = self.m
        m.pon(AQUI_CORRE + 32, 0xCD, self.CADA & 255, self.CADA >> 8, 0x18, 0xFE)
        m.z.pc = AQUI_CORRE + 32
        m.corre(1)

    def estado(self):
        f = self.m.lee(self.FICHAS, self.LARGO * self.VOCES)
        return bytes(f[self.LARGO * i + k] if f[self.LARGO * i] else 0 for i in range(self.VOCES) for k in self.CAMPOS)


def vuelta_de(e):
    """(cuadro en que todas las voces han dado una vuelta entera, cuanto dura la de cada una, en segundos). Se mira por donde va la partitura."""
    largos, fin = set(), 0
    for v in range(len(e[0]) // 5):
        x = [(t, q[5 * v + 1:5 * v + 3]) for t, q in enumerate(e) if q[5 * v] and (t == 0 or e[t - 1][5 * v + 1:5 * v + 3] != q[5 * v + 1:5 * v + 3])]
        if not e[-1][5 * v]:
            continue
        d = [w for _, w in x]
        n = len(d)
        if n == 1:                                                      # una voz que no se usa
            continue
        lejos = next((i for i, (t, _) in enumerate(x) if t > len(e) - 60 * 150), 0)
        p = next((p for p in range(1, n // 2) if n - 2 * p >= 0 and d[min(lejos, n - 2 * p) + p:] == d[min(lejos, n - 2 * p):n - p]), None)
        if p is None:
            return None
        i = n - 1 - p
        while i >= 0 and d[i] == d[i + p]:
            i -= 1
        fin = max(fin, x[i + 1 + p][0])
        largos.add(round((x[i + 1 + p][0] - x[i + 1][0]) / 59.92))
    return fin, sorted(largos)


class MotorSistema(Motor):
    """Las del propio DMSYS: la del menu de desarrollo"""
    LISTA = [1]

    def __init__(self, fm):
        super().__init__(fm)
        self.llama(0x012A, 1)


class MotorSum(Motor):
    """El de MUSICSUM.COM: seis musicas y 24 ruidos (del 1 al 24, aqui del 101 al 124)"""
    CUAL, LISTA = "OPEN", list(range(6)) + list(range(101, 125))
    VOZ = [(0x4B24 + 47 * i, 0) for i in range(9)] + [(0x4CCB, 0)]
    RUIDO = 0x4011

    def __init__(self, fm):
        p = P.serie(self.CUAL, fm)
        self.m = m = p.m
        self.espera(p)
        self.llama(0xDD03)
        m.pon(0xFD9F, 0xF7)                                            # el gancho, puesto: es lo que hace tocar una musica
        self.quieto()

    def espera(self, p):
        p.m.hasta(0xDD0D, tope=4000)                                    # la presentacion pide su musica: el motor ya esta puesto

    def quieto(self):
        self.m.pon(AQUI_CORRE + 32, 0xFB, 0x76, 0x18, 0xFD)              # ei / halt / jr: el gancho lleva la musica
        self.m.z.pc, self.m.z.iff, self.m.z.halt = AQUI_CORRE + 32, 1, 0

    def llama(self, dire, a=0, hl=0, tope=400):
        super().llama(dire, a, hl, tope)
        self.quieto()

    def pide(self, n):
        self.n = n
        self.llama(0xDD09 if n > 100 else 0xDD00, n - 100 if n > 100 else n)

    def cuadro(self):
        self.m.corre(1)

    def estado(self):
        if self.n > 100:
            return bytes([self.m.lee(self.RUIDO) != 0, 0, 0, 0, 0])
        o = b""
        for a, _ in self.VOZ:
            f = self.m.lee(a, 15)
            o += bytes([not f[13] & 1, f[0], f[1], 0, 0]) if not f[13] & 1 else bytes(5)
        return o


class MotorSub(MotorSum):
    """El de SUMUSIC1.COM: una musica y siete ruidos"""
    CUAL, LISTA = "SM", [0] + list(range(101, 108))

    def espera(self, p):
        m = p.m
        for _ in range(200):                                           # la portada y las instrucciones
            p.aprieta("espacio", 6, 60)
            try:
                m.hasta(0xDD0C, tope=30)
                break
            except RuntimeError:
                pass
        self.VOZ = [(0x55B8 + 47 * i, 0) for i in range(6)] + [(0x56D2 + 54 * i, 0) for i in range(3)] + [(0x5774, 0)]


MOTORES = {"nyanpi": Motor, "dmsys": MotorSistema, "forever": MotorSum, "submarino": MotorSub}


def toca(t, n, tope):
    m = t.m
    m.sonidos()
    ini = m.reloj
    t.pide(n)
    ev, e = m.sonidos(), []
    base = m.reloj - ini
    while len(e) < tope:
        t.cuadro()
        ev += m.sonidos()
        e.append(t.estado())
        if not any(e[-1][5 * i] for i in range(len(e[0]) // 5)) and len(e) > 8:
            break
    v = vuelta_de(e) if any(e[-1]) else None
    k = 2 + (v[0] if v else len(e))
    fin = k * CUADRO + base
    return [(c - ini, r, x) for c, r, x in ev if 0 <= c - ini <= fin], k + base // CUADRO, v


def sintetiza(ev, cuadros, fm):
    import numpy as np
    ent, sal = (os.path.join(RAIZ, "work", "fm_%s_%d.bin" % (q, os.getpid())) for q in ("ev", "sal"))
    with open(ent, "wb") as f:
        for c, r, v in ev:
            if r < 0x100 and r > 13:
                continue
            f.write(struct.pack("<IBBBB", c // 72, r >> 8, r & 0xFF, v, 0))
    gp, gf = GANANCIA[fm]
    subprocess.check_call([EXE, ent, sal, str(int(cuadros * CUADRO / 72))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    x = np.fromfile(sal, dtype=np.int16).astype(float)
    os.remove(ent), os.remove(sal)
    return x


def mp3(x, ruta, kb):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x)) if len(x) else 0
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(kb), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())
    return os.path.getsize(ruta), pico


def compila():
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))


def main(carpeta, fm, c, cuales):
    compila()
    os.makedirs(carpeta, exist_ok=True)
    t = MOTORES[c](fm)
    base = t.m.guarda()
    for n in cuales or t.LISTA:
        t.m.repon(base)
        ev, k, v = toca(t, n, 60 * TOPE)
        tonos = sum(1 for _, r, x in ev if 0x120 <= r < 0x129 and x & 16), sum(1 for _, r, x in ev if r in (8, 9, 10) and x & 31)
        nom = "%s_%02d_%s.mp3" % (c, n, "fm" if fm else "psg")
        if fm and not tonos[0] or not any(tonos):
            print("%s: sin notas de %s" % (nom, "FM" if fm else "nada"), flush=True)
            continue
        x = sintetiza(ev, k + 30, fm)
        if k > 60 * TOPE:
            x[-3 * SALIDA:] *= [1 - i / (3 * SALIDA) for i in range(3 * SALIDA)]
        b, pico = mp3(x, os.path.join(carpeta, nom), 64 if fm else 48)
        print("%s: %.1f s, %s, notas FM y PSG %s, pico %d, %d bytes" % (nom, k / 59.92, "vuelta de %s s" % "/".join(map(str, v[1])) if v else "se acaba" if k < 60 * TOPE else "cortado", tonos, pico, b), flush=True)


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2] == "fm", sys.argv[3], [int(x) for x in sys.argv[4:]])

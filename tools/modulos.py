#!/usr/bin/env python3
"""Los trozos de programa del disco, cada uno en la direccion en la que se ejecuta.

El disco lleva dos cosas a la vez. Nyanpi no usa ficheros: el sistema (DMSYS, sectores 1408 a 1435) pide modulos de 32 sectores. Los tres juegos de
la serie Sum son ficheros de MSX-DOS: programas en BASIC (src/*.bas) que cargan codigo maquina.

Uso:  modulos.py            traza y escribe work/<trozo>.{bin,blocks,trace.json}
      modulos.py org TROZO  donde se ejecuta; titulo TROZO, la cabecera del listado
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import z80trace as Z  # noqa: E402

DISCO = "nyanpi"
S = 512
_DM = 1408 * S - 0x100                                                  # DMSYS v2.51: el arranque lo pone en 0x0100


def _f(grupo):
    """Donde empieza, dentro del disco, un fichero del directorio: su primer grupo (cluster)."""
    return (14 + (grupo - 2) * 2) * S


# nombre: (donde empieza en el disco, bytes, ORG, entradas, que es)
MOD = {
    "arranque": (0, S, 0xC000, (0xC01E,), "el sector de arranque"),
    "juego": (640 * S, 32 * S, 0x4000, (0x4000,), "Nyanpi: el juego (modulo 20)"),
    "menu": (704 * S, 22 * S, 0x8000, (0x8000,), "Nyanpi: la portada, los menus y el editor (modulo 22)"),
    "serie": (1376 * S, 23 * S, 0x4000, (0x4000,), "el menu de los trece juegos de la serie Sum (modulo 43): en este disco nadie lo carga"),
    "dmsys": (_DM + 0x100, 0xFB1, 0x0100, tuple(range(0x100, 0x15A, 3)), "DMSYS v2.51, el sistema de Compile"),
    "residente": (_DM + 0x10B1, 0x27A, 0xC000, tuple(range(0xC000, 0xC00F, 3)), "el pedazo de DMSYS que se copia a 0xC000"),
    "psg": (_DM + 0x132B, 0x1B, 0x132B, (0x1336,), "el PSG, a cero"),
    "gancho": (_DM + 0x1346, 0x0D, 0xC700, (0xC700,), "el puente de la interrupcion"),
    "sonido": (_DM + 0x1353, 1436 * S - _DM - 0x1353, 0x1353, (), "el motor de sonido de DMSYS"),
    "forever": (_f(180) + 7, 3429 - 7, 0x9800, (0x9800, 0x9803, 0x9806), "SUMFE.BIN: Sum the Forever"),
    "submarino": (_f(184) + 7, 11589 - 7, 0xA000, (0xA000, 0xA003, 0xA006), "SUMMR.BIN: Summarine 707"),
    "sum_carga": (_f(89) + 7, 0x1388, 0xB000, (0xB000,), "MUSICSUM.COM: pone la musica de Sum the Forever"),
    "sum_puente": (_f(89) + 7 + 0x1388, 0xFB, 0xDD00, (0xDD00, 0xDD03, 0xDD06, 0xDD09), "MUSICSUM.COM: el puente hacia el motor de musica"),
    "sum_motor": (_f(89) + 7 + 0x1483, 9216 - 7 - 0x1483, 0x4000, (0x4000, 0x4003, 0x4006), "MUSICSUM.COM: el motor de musica"),
    "sub_carga": (_f(202) + 7, 0x42, 0xC000, (0xC000,), "SUMUSIC1.COM: pone la musica de Summarine 707"),
    "sub_puente": (_f(202) + 7 + 0x42, 0x4B, 0xDD00, (0xDD00, 0xDD03, 0xDD06, 0xDD09), "SUMUSIC1.COM: el puente hacia el motor de musica"),
    "sub_motor": (_f(202) + 7 + 0x8D, 6192 - 7 - 0x8D, 0x4000, (0x4000, 0x4003, 0x4006, 0x4009), "SUMUSIC1.COM: el motor de musica y las partituras"),
}
SISTEMA = ("arranque", "dmsys", "residente", "psg", "gancho", "sonido")
with open(os.path.join(RAIZ, DISCO + ".dsk"), "rb") as _fd:
    D = _fd.read()


def bytes_de(m):
    a, n = MOD[m][:2]
    return D[a:a + n]


def fichero(m, ext):
    p = os.path.join(RAIZ, "src", m + "." + ext)
    o = []
    if os.path.exists(p):
        with open(p, encoding="utf-8") as f:
            for ln in f:
                t = ln.partition("#")[0].split()
                if t:
                    o.append(t)
    return o


# Rutinas que llevan sus datos detras del `call`: se reconocen por como empiezan. (principio, bytes que se saltan)
DETRAS = [("F3 DD 22 30 C8 DD E1", 7)]
# Rutinas que saltan por una tabla de direcciones: la que se les da en HL
SENIALAN = ["21 ?? ?? DD 75 10", "21 ?? ?? DD 75 1C", "21 ?? ?? DD 75 1E", "21 ?? ?? DD 75 00"]             # el paso siguiente de cada tarea
TOMAN = ["21 ?? ?? 07 CD ?? ?? 5E 23 56 EB CD"]                          # tablas leidas a mano
SALTAN = ["87 5F 16 00 19 7E 23 66 6F E9", "07 CD ?? ?? C3 ?? ??", "CD ?? ?? E9"]                          # con A de indice; y con HL ya en su sitio


def busca(b, pat):
    p = [None if x == "??" else int(x, 16) for x in pat.split()]
    o = []
    for i in range(len(b) - len(p) + 1):
        if b[i] == (p[0] if p[0] is not None else b[i]) and all(y is None or b[i + k] == y for k, y in enumerate(p)):
            o.append(i)
    return o


def traza(m, extra=()):
    b, org = bytes_de(m), MOD[m][2]
    sal = {org + i: n for pat, n in DETRAS for i in busca(b, pat)}
    e = set(MOD[m][3]) | set(extra)
    if m == "sonido":                                              # las que se llaman desde la tabla de DMSYS
        q = bytes_de("dmsys")
        e |= {x for x in (q[i + 1] | q[i + 2] << 8 for i in range(0, 0x5A, 3)) if x >= org}
    for p in fichero(m, "entries"):
        if p[0] == "!tabla":
            x = int(p[1], 0) - org
            e |= {b[x + 2 * i] | b[x + 2 * i + 1] << 8 for i in range(int(p[2], 0))}
        else:
            e.add(int(p[0], 0))
    noc = [(int(p[0], 0), int(p[1], 0)) for p in fichero(m, "nocode")]
    salt = {org + i for pat in SALTAN for i in busca(b, pat)}
    tabla = {}
    son = set()                                                         # tablas a las que apunta otra tabla
    while True:
        t = Z.Tracer(b, org, nocode=noc, saltos=sal, ajenos=set())
        t.trace(sorted(x for x in e | {y for v in tabla.values() for y in v} if org <= x < org + len(b) and x not in son))
        t.tablas = tabla
        n, otra = {}, False
        S_ = sorted(t.starts)
        w = lambda a: b[a - org] | b[a - org + 1] << 8 if a - org + 1 < len(b) else 0  # noqa: B023,E731
        for i, a in enumerate(S_):
            if b[a - org] in (0xCD, 0xC3) and w(a + 1) in salt or b[a - org] == 0xE9 and a - 3 not in salt:
                for q in reversed(S_[max(0, i - 6):i]):
                    if b[q - org] == 0x21 and w(q + 1) in {y for v in tabla.values() for y in v} and w(q + 1) not in son:
                        son.add(w(q + 1))
                        n[-w(q + 1)] = []
                        break
                    if b[q - org] == 0x21 or b[q - org] == 0xDD and b[q - org + 1] == 0x21:
                        x = w(q + 1 + (b[q - org] == 0xDD))
                        if org <= x < org + len(b) - 4 and b[x - org] == 0xC3 and b[x - org + 3] == 0xC3:      # una fila de `jp`, no de direcciones
                            y = x
                            while b[y - org] == 0xC3 and org <= w(y + 1) < org + len(b):
                                if y not in e:
                                    otra = True
                                e.add(y)
                                y += 3
                            break
                        if org <= x < org + len(b) and x not in t.starts:
                            v, y, fin = [], x, org + len(b)
                            while y + 1 < fin and y not in t.starts:
                                d = w(y)
                                if not org <= d < org + len(b) or t.es_datos(d):
                                    break
                                if d > x:
                                    fin = min(fin, d)
                                v.append(d)
                                y += 2
                            if v:
                                n[x] = v
                        break
        for pat in SENIALAN:
            for i in busca(b, pat):
                if org + i in t.starts and org <= b[i + 1] | b[i + 2] << 8 < org + len(b):
                    n.setdefault(org + i, [b[i + 1] | b[i + 2] << 8])
        for pat in TOMAN:
            for i in busca(b, pat):
                x = b[i + 1] | b[i + 2] << 8
                if org + i in t.starts and org <= x < org + len(b):
                    v, y = [], x
                    while y - org + 1 < len(b) and y not in t.starts and org <= w(y) < org + len(b):
                        v.append(w(y))
                        y += 2
                    n.setdefault(x, v)
        for i in busca(b, "DD 21 ?? ?? 18"):                            # las cuatro direcciones de la brujula
            x = b[i + 2] | b[i + 3] << 8
            if org + i in t.starts and org <= x < org + len(b) - 8 and x not in t.starts:
                n.setdefault(x, [w(x + 2 * k) for k in range(4)])
        inm = {w(a + 1) for a in S_ if b[a - org] == 0x21}
        for v in list(tabla.values()) + list(n.values()):               # los enemigos que no salen en este piso apuntan a lo que viene detras: otra tabla
            for y in v if len(v) > 1 else ():
                if y in inm and y not in son and y not in e:
                    son.add(y)
                    n[-y] = []
        if set(n) <= set(tabla) and not otra:
            return t
        for x in n:
            tabla.setdefault(x, n[x])


def todo(cuales=None):
    return {m: traza(m) for m in (cuales or MOD)}


def main(argv):
    if argv[1:2] == ["org"]:
        print("%#x" % MOD[argv[2]][2])
        return
    if argv[1:2] == ["titulo"]:
        print("Nyanpi - %s (se ejecuta en %#x)" % (MOD[argv[2]][4], MOD[argv[2]][2]))
        return
    tot = 0
    for m, t in todo(argv[1:]).items():
        r = t.report()
        tot += r["code_bytes"]
        print("%-6s org %04X  codigo %5d (%4.1f %%)  instrucciones %5d  ciegos %s" % (m, MOD[m][2], r["code_bytes"], 100 * r["coverage"], r["instructions"], " ".join("%04X" % a for a, _ in t.blind)), "tablas", " ".join("%04X:%d" % (x, len(v)) for x, v in sorted(t.tablas.items()) if v))
        pre = os.path.join(RAIZ, "work", m)
        with open(pre + ".bin", "wb") as f:
            f.write(bytes_de(m))
        bl = t.blocks()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind], params=list(t.params), externos=[[a, b] for a, b in t.externos], blocks=[[k, a, b] for k, a, b in bl]), f, indent=1)
    print("en total", tot, "bytes de programa")


if __name__ == "__main__":
    main(sys.argv)

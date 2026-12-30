#!/usr/bin/env python3
"""Comprueba src/datos.txt: que hay en cada tramo del disco, sin dejar un byte ni pisarse.

Cada linea: sector+byte, bytes, tipo y que es. Los tipos que se pueden comprobar, se comprueban:
  programa  coincide con un trozo de tools/modulos.py
  basic     un programa entero, con su final (tools/basico.py)
  imagen    comprimida: se descomprime y acaba justo donde acaba el tramo
  rondas    20 rondas de 768 bytes
  cabecera  los cuatro bytes de COPY o los siete de BSAVE
  relleno   todos los bytes iguales
  igual     lo mismo que el sector 0"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basico as B  # noqa: E402
import modulos as M  # noqa: E402

S = 512


def descomprime(b, i=0):
    """(bytes, donde acaba). 0, fin; hasta 7F, tantos bytes tal cual; de 81 en adelante, el byte siguiente, repetido"""
    o = bytearray()
    while b[i]:
        c = b[i]
        if c & 128:
            o += b[i + 1:i + 2] * (c & 127)
            i += 2
        else:
            o += b[i + 1:i + 1 + c]
            i += 1 + c
    return bytes(o), i + 1


def lee():
    o = []
    with open(os.path.join(M.RAIZ, "src", "datos.txt"), encoding="utf-8") as f:
        for ln in f:
            q = re.match(r"([0-9A-F]{3})\+([0-9A-F]{3})\s+(\d+)\s+(\w+)\s+(.*)", ln)
            if q:
                o.append((int(q[1], 16) * S + int(q[2], 16), int(q[3]), q[4], q[5].rstrip()))
    return o


def main():
    fin, mal, n = 0, 0, {}
    prog = {a: (m, t) for m, (a, t, _, _, _) in M.MOD.items()}
    for a, t, tipo, que in lee():
        b = M.D[a:a + t]
        if a != fin:
            print("%06X, y se esperaba %06X" % (a, fin))
            mal += 1
        fin = a + t
        n[tipo] = n.get(tipo, 0) + 1
        ok = True
        if tipo == "programa":
            ok = prog.get(a) == (re.search(r"src/(\w+)\.asm", que)[1], t)
        elif tipo == "basic":
            ok = B.a_texto(b + bytes(4))[1] == t
        elif tipo == "imagen":
            ok = descomprime(b)[1] == t
        elif tipo == "rondas":
            ok = t == 20 * 768
        elif tipo == "cabecera":
            ok = t == 4 or t == 7 and b[0] == 0xFE
        elif tipo == "relleno":
            ok = len(set(b)) == 1
        elif tipo == "igual":
            ok = b == M.D[2:512]
        if not ok:
            print("%06X: no es lo que se dice: %s %s" % (a, tipo, que))
            mal += 1
    if fin != len(M.D):
        print("faltan %d bytes" % (len(M.D) - fin))
        mal += 1
    print("el disco: %d tramos (%s); %s" % (sum(n.values()), ", ".join("%s %d" % x for x in sorted(n.items())), "ni un byte sin explicar" if not mal else "%d fallos" % mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main())

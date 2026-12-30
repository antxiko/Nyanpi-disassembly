#!/usr/bin/env python3
"""Rehace el disco: los trozos de programa salen de los listados reensamblados (work/TROZO.out.bin), los programas en BASIC, de src/*.bas, y lo demas
(dibujos, rondas y restos: src/datos.txt), del disco original. Tiene que dar el mismo sha256."""
import hashlib
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basico as B  # noqa: E402
import modulos as M  # noqa: E402

SHA = "7f83d0b02cae0db03290dee6d6b79f355d26ba1a66a8d0465f3a642e944f5ed9"


def main():
    d = bytearray(M.D)
    mal = hashlib.sha256(d).hexdigest() != SHA
    if mal:
        print("%s.dsk no es la copia de la que sale este listado" % M.DISCO)
    n = 0
    for m, (a, t, _, _, _) in M.MOD.items():
        with open(os.path.join(M.RAIZ, "work", m + ".out.bin"), "rb") as f:
            b = f.read()
        assert len(b) == t, (m, len(b))
        d[a:a + t] = b
        n += t
    for q, (g, _) in B.PROG.items():
        b, a = B.a_bytes(B.fuente(q)), (14 + (g - 2) * 2) * 512
        d[a:a + len(b)] = b
        n += len(b)
    ig = hashlib.sha256(d).hexdigest() == SHA
    with open(os.path.join(M.RAIZ, "work", "rehecho.dsk"), "wb") as f:
        f.write(d)
    print("%s.dsk: %d bytes de los listados, el resto del original: %s" % (M.DISCO, n, "IGUAL" if ig else "DISTINTO"))
    return 1 if mal or not ig else 0


if __name__ == "__main__":
    sys.exit(main())

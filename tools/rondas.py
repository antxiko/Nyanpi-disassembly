#!/usr/bin/env python3
"""Las rondas del disco: las 40 del juego (modulos 23 y 24) y las 20 de NYAN.DAT. 24 filas de 32 casillas; la ultima no se usa.

    rondas.py            cuantas cosas tiene cada una
    rondas.py ver N      la ronda N, en letras (U1 a U20, las de NYAN.DAT)
    rondas.py resuelve [N ...]   busca como se pasa y lo apunta en src/soluciones.txt (tools/resuelve.cpp; pide g++)"""
import os
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos as M  # noqa: E402

S = 512
RONDA = {str(i + 1): M.D[(736 if i < 20 else 768) * S + i % 20 * 768:][:768] for i in range(40)}
RONDA.update({"U%d" % (i + 1): M.D[214 * S + i * 768:][:768] for i in range(20)})
LETRA = {0: " ", 1: "+", 2: "^", 3: "|", 4: "v", 5: "<", 6: "-", 7: ">", 8: "o", 9: "o", 10: "o", 11: "o", 12: "S", 13: "S", 14: "S", 15: "S",
         0x1E: "G", 0x1F: "G", 0x3E: "G", 0x3F: "G"}


def ver(n):
    b = RONDA[n]
    return "\n".join("".join(LETRA.get(c, "#") for c in b[i * 32:i * 32 + 32]) for i in range(23))


def soluciones():
    o = {}
    p = os.path.join(M.RAIZ, "src", "soluciones.txt")
    if os.path.exists(p):
        with open(p, encoding="utf-8") as f:
            for ln in f:
                q = ln.split()
                if q and q[0] in RONDA:
                    o[q[0]] = q[1]
    return o


def resuelve(cuales):
    gxx = os.environ.get("GXX") or shutil.which("g++") or "g++"
    exe = os.path.join(M.RAIZ, "work", "resuelve.exe")
    f = os.path.join(M.RAIZ, "tools", "resuelve.cpp")
    env = dict(os.environ, PATH=os.path.dirname(gxx) + os.pathsep + os.environ["PATH"])
    if not os.path.exists(exe) or os.path.getmtime(exe) < os.path.getmtime(f):
        subprocess.check_call([gxx, "-O2", "-static", "-o", exe, f], env=env)
    o = soluciones()
    for n in cuales:
        for tope, peso in ((12000000, 0), (25000000, -3000), (25000000, -20000), (25000000, -100000)):
            r = subprocess.run([exe, str(tope), str(peso)], input=" ".join(map(str, RONDA[n])).encode(), capture_output=True)
            print(n, "peso", peso, r.stdout.decode().strip()[:60], r.stderr.decode().strip(), flush=True)
            if r.returncode < 2:
                break
        if r.returncode == 0:
            o[n] = r.stdout.decode().strip()
    with open(os.path.join(M.RAIZ, "src", "soluciones.txt"), "w", encoding="utf-8", newline="\n") as g:
        g.write("# Como se pasa cada ronda, buscado con tools/resuelve.cpp y jugado en el emulador. L y R: un paso, empujar o coger; l y r: saltar hacia ese lado.\n")
        for n in RONDA:
            if n in o:
                g.write("%s %s\n" % (n, o[n]))


if __name__ == "__main__":
    if sys.argv[1:2] == ["ver"]:
        print(ver(sys.argv[2]))
    elif sys.argv[1:2] == ["resuelve"]:
        resuelve(sys.argv[2:] or [str(i + 1) for i in range(40)] + ["U10"])
    else:
        for n, b in RONDA.items():
            print(n, "ovillos %d, tornos %d, salida %s, gato %s" % (b.count(8), b.count(1), "si" if 12 in b else "no", "si" if 0x1E in b else "no"))

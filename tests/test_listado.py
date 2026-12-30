"""Lo que dicen los listados y los formatos, comprobado contra el disco. Sin numpy ni PIL ni emulador."""
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basico as B  # noqa: E402
import modulos as M  # noqa: E402
import plano as P  # noqa: E402
import rondas as R  # noqa: E402

ASM = {}
for _m in M.MOD:
    with open(os.path.join(RAIZ, "src", _m + ".asm"), encoding="utf-8") as _f:
        ASM[_m] = _f.read()


class LosListados(unittest.TestCase):
    def test_los_bytes_de_datos_son_los_del_disco(self):
        n = 0
        for m, t in ASM.items():
            b, org = M.bytes_de(m), M.MOD[m][2]
            for tipo, vals, a in re.findall(r"(?m)^\tdef([bw]) ([^;]+?)\s*; ([0-9a-f]{4})", t):
                x = b"".join(int(v[:-1], 16).to_bytes(1 if tipo == "b" else 2, "little") for v in vals.split(","))
                a = int(a, 16) - org
                self.assertEqual(x, b[a:a + len(x)], (m, hex(a + org)))
                n += 1
        self.assertGreater(n, 1000)

    def test_al_menos_el_40_por_ciento_en_cada_listado(self):
        for m, t in ASM.items():
            i = re.findall(r"(?m)^\t(?!def|org)([^;]+);([0-9a-f]{4})(.*)$", t)
            self.assertGreaterEqual(sum(";" in x[2] for x in i) / len(i), 0.40, m)

    def test_los_programas_en_basic_se_rehacen(self):
        for n in B.PROG:
            r = B.a_bytes(B.fuente(n))
            self.assertEqual(r, B.disco(n)[:len(r)], n)


class ElDisco(unittest.TestCase):
    def test_ni_un_byte_sin_explicar(self):
        self.assertEqual(P.main(), 0)

    def test_la_fecha_de_las_rondas_del_usuario(self):
        e = next(M.D[i:i + 32] for i in range(7 * 512, 14 * 512, 32) if M.D[i:i + 11] == b"NYAN    DAT")
        f = e[24] | e[25] << 8
        self.assertEqual((1980 + (f >> 9), f >> 5 & 15, f & 31), (1990, 10, 12))

    def test_el_manual_de_los_sectores_libres(self):
        t = M.D[244 * 512:262 * 512].decode("cp932", "replace")
        self.assertIn("ディスク１「にゃんぴ」", t)
        self.assertIn("サム・ザ・フォーエバー（ディスクステーション８号掲載）", t)


class LasRondas(unittest.TestCase):
    def test_las_del_usuario(self):
        igual = [next((int(k) for k in R.RONDA if k[0] != "U" and R.RONDA[k] == R.RONDA["U%d" % i]), None) for i in range(1, 11)]
        self.assertEqual(igual, [1, 3, 7, 19, 4, 31, 30, 20, 28, None])
        self.assertNotIn(0x1E, R.RONDA["U10"])
        self.assertNotIn(0x0C, R.RONDA["U10"])

    def test_las_tres_sin_cubo(self):
        self.assertEqual([n for n in R.RONDA if n[0] != "U" and 12 not in R.RONDA[n]], ["8", "20", "31"])

    def test_hay_solucion_de_las_40(self):
        o = R.soluciones()
        self.assertEqual(sorted(map(int, o)), list(range(1, 41)))
        self.assertTrue(all(re.fullmatch("[LRlr]+", s) for s in o.values()))


if __name__ == "__main__":
    unittest.main()

"""Lo que cuenta la web, ejecutado en nuestro emulador. Hacen falta gcc y las ROM de un MSX2 japones (tools/maquina.py)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import mapas as T  # noqa: E402
import partida as P  # noqa: E402
import rondas as R  # noqa: E402


class Nyanpi(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.p = P.Partida().portada()
        cls.base = cls.p.m.guarda()

    def setUp(self):
        self.p.m.repon(self.base)

    def test_las_40_soluciones(self):
        for n, s in R.soluciones().items():
            self.p.m.repon(self.base)
            self.p.a_ronda(n)
            self.assertEqual(self.p.juega(s), "acabada", n)

    def test_las_rondas_dibujadas_son_las_de_la_pantalla(self):
        self.assertEqual(T.main(["", "coteja"]), 0)

    def test_acabar_una_ronda_la_apunta_en_el_disco(self):
        m = self.p.m
        self.p.a_ronda("4")
        self.p.juega(R.soluciones()["4"])
        m.corre(900)
        self.assertEqual(m.imagen()[1439 * 512:1439 * 512 + 2], b"\5\5")

    def test_un_torno_sin_sitio_no_gira(self):
        m = self.p.m
        self.p.a_ronda("10")
        self.p.juega(R.soluciones()["10"][:8])
        m.pon(0xD200 + 16 * 32 + 13, 0x16)
        a = m.lee(0xD200, 768), m.lee(0xD008, 2)
        self.p.juega("R")
        self.assertEqual((m.lee(0xD200, 768), m.lee(0xD008, 2)), a)


class LosJuegosDeSum(unittest.TestCase):
    def test_ctrl_s_u_m_acaba_el_escenario(self):
        p = P.serie("OPEN")
        m = p.m
        for _ in range(300):
            p.aprieta("espacio", 4, 20)
            if m.lee(0x9800, 4) == bytes((0xC3, 0x0B, 0x9A, 0xC3)):
                break
        m.corre(900)
        m.tecla("shift")
        m.hasta(0x98E6, tope=3000)
        m.tecla()
        m.hasta(0x9AB9, tope=600)
        m.corre(120)
        self.assertEqual(m.lee(0xD6A8), 0)
        m.tecla("ctrl", "s", "u")
        m.corre(60)
        self.assertEqual(m.lee(0xD6A8), 0)
        m.tecla("ctrl", "s", "u", "m")
        m.hasta(0x9AFA, tope=2000)
        m.corre(2)
        self.assertEqual(m.lee(0xD6A8), 1)


if __name__ == "__main__":
    unittest.main()

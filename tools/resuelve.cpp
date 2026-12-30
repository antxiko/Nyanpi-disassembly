/* Busca como se pasa cada ronda de Nyanpi, con las reglas leidas en src/juego.asm. El mapa entra por la entrada estandar (24 filas de 32 numeros).
   Un estado: la casilla del gato, que ovillos quedan y como esta cada torno. Jugadas: L y R, un paso (o empujar, o coger lo que haya al lado);
   l y r, saltar hacia ese lado. Busqueda en anchura; si no cabe, por peso (ovillos que quedan) o, con el peso negativo, a lo ancho quedandose en
   cada paso con los que menos ovillos dejan. Lo que sale se juega despues en el emulador. */
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <queue>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
typedef uint8_t u8; typedef uint64_t u64;
struct Key { u64 a, b; bool operator==(const Key &k) const { return a == k.a && b == k.b; } };
struct H { size_t operator()(const Key &k) const { u64 h = k.a * 0x9E3779B97F4A7C15ull ^ (k.b + 0x632BE59BD9B4E019ull) * 0xC2B2AE3D27D4EB4Full; return h ^ h >> 29; } };
static u8 base[768]; static int nt, no, hay;                      /* tornos, ovillos y si hay salida */
static int tp[64], tb[64], op[40];                               /* donde esta cada eje, sus brazos (1 arriba, 2 derecha, 4 abajo, 8 izquierda) y cada ovillo */
struct Est { int x, y; uint32_t o; u8 g[36]; };                  /* g: cuartos de vuelta */
static u8 M[768]; static int gana;
static const int DX[4] = {0, 1, 0, -1}, DY[4] = {-1, 0, 1, 0}; static const u8 MED[4] = {3, 6, 3, 6}, PUN[4] = {2, 7, 4, 5};
static int brazos(const Est &e, int t) { int b = tb[t], g = e.g[t]; return ((b << g) | (b >> (4 - g))) & 15; }
static void pon_brazos(int t, int b, int quita) { for (int d = 0; d < 4; d++) if (b >> d & 1) { int p = tp[t], q = DX[d] + 32 * DY[d]; M[p + q] = quita ? 0 : MED[d]; M[p + 2 * q] = quita ? 0 : PUN[d]; } }
static void monta(const Est &e) {
    memcpy(M, base, 768);
    for (int i = 0; i < no; i++) if (e.o >> i & 1) { M[op[i]] = 8; M[op[i] + 1] = 9; M[op[i] + 32] = 10; M[op[i] + 33] = 11; }
    for (int t = 0; t < nt; t++) pon_brazos(t, brazos(e, t), 0);
}
static u8 c(int x, int y) { int p = y * 32 + x; return p >= 0 && p < 768 ? M[p] : 0x16; }
static int libre(int x, int y, int an, int al) { for (int j = 0; j < al; j++) for (int i = 0; i < an; i++) if (c(x + i, y + j)) return 0; return 1; }
static int lado(const Est &e, int d) { int x = d ? e.x + 2 : e.x - 1; u8 a = c(x, e.y); return a ? a : c(x, e.y + 1); }        /* 0x48B9 */
static int suelo(const Est &e) { return c(e.x, e.y + 2) || c(e.x + 1, e.y + 2); }
static int techo(const Est &e) { return c(e.x, e.y - 1) || c(e.x + 1, e.y - 1); }
static void empuja(Est &e, int d, int q) {                       /* 0x4991 */
    int px = d ? e.x + 2 : e.x - 1, py, der = d, queda = 0;
    if (q == 2) { if (c(px, e.y + 2) == 1) py = e.y + 2; else { py = e.y + 3; queda = 1; } }
    else if (q == 3) { if (c(px, e.y - 1) != 1) return; py = e.y - 1; der = !d; }
    else { py = e.y - 2; der = !d; queda = 1; }
    int t = 0; while (t < nt && tp[t] != py * 32 + px) t++;
    if (t == nt) return;
    int b = brazos(e, t), mal = 0; pon_brazos(t, b, 1);
    static const int CW[4][4] = {{1, -2, 2, 3}, {0, 1, 3, 2}, {-2, 0, 2, 3}, {-2, -2, 3, 2}}, CC[4][4] = {{-2, -2, 2, 3}, {0, -2, 3, 2}, {1, 0, 2, 3}, {-2, 1, 3, 2}};
    for (int k = 0; k < 4; k++) if (b >> k & 1) { const int *r = (der ? CW : CC)[k]; mal |= !libre(px + r[0], py + r[1], r[2], r[3]); }
    if (!mal) { e.g[t] = (e.g[t] + (der ? 1 : 3)) & 3; if (!queda) e.x += d ? 3 : -3; }
    pon_brazos(t, brazos(e, t), 0);
}
static int ultimo(Est &e, int d, int q) {                        /* lo que se hace al acabar un paso contra algo: 1, ronda acabada */
    if (q >= 2 && q <= 4) empuja(e, d, q);
    else if (q == 8 || q == 9) {
        int p = e.y * 32 + (d ? e.x + 2 : e.x - 2);
        for (int i = 0; i < no; i++) if (op[i] == p && e.o >> i & 1) { e.o &= ~(1u << i); M[p] = M[p + 1] = M[p + 32] = M[p + 33] = 0; if (!hay && !e.o) return 1; }
    } else if (q >= 12 && q <= 15 && !e.o) return 1;
    return 0;
}
static int cae(Est &e) { int n = 0; while (!suelo(e)) { e.y++; if (++n > 24 || e.x < 0 || e.x > 30) return 0; } return e.x >= 0 && e.x <= 30; }
static int juega(Est &e, char j) {                               /* 0: no se mueve nada; 1: jugada; 2: ganada */
    monta(e); Est a = e; int d = j == 'R' || j == 'r';
    if (j == 'L' || j == 'R') { int q = lado(e, d); if (!q) e.x += d ? 1 : -1; else if (ultimo(e, d, q)) return 2; }
    else {
        int topo = 0;
        for (int h = 0; h < 4; h++) { int q = lado(e, d); if (q) { topo = 1; if (techo(e)) break; } else if (topo) { e.x += d ? 1 : -1; break; } else if (techo(e)) break; if (h < 3) e.y--; }
        /* al entrar en el borde se queda apuntado lo que hubiera al lado: nada */
    }
    if (!cae(e)) return 0;
    return memcmp(&a, &e, sizeof e) != 0;
}
static Key llave(const Est &e) { Key k; k.a = (u64)e.x | (u64)e.y << 5 | (u64)e.o << 10; k.b = 0; for (int t = 0; t < nt; t++) { if (t < 32) k.b |= (u64)e.g[t] << 2 * t; else k.a |= (u64)e.g[t] << (42 + 2 * (t - 32)); } return k; }
static Est abre(const Key &k) { Est e; memset(&e, 0, sizeof e); e.x = k.a & 31; e.y = k.a >> 5 & 31; e.o = (uint32_t)(k.a >> 10); for (int t = 0; t < nt; t++) e.g[t] = t < 32 ? k.b >> 2 * t & 3 : k.a >> (42 + 2 * (t - 32)) & 3; return e; }
int main(int argc, char **argv) {
    size_t tope = argc > 1 ? atoll(argv[1]) : 20000000; int peso = argc > 2 ? atoi(argv[2]) : 0; Est e; memset(&e, 0, sizeof e); e.x = 1; e.y = 2;
    for (int i = 0; i < 768; i++) { int v; if (scanf("%d", &v) != 1) return 3; base[i] = v; }
    for (int i = 0; i < 768; i++) {
        int v = base[i] & 0x80 ? 1 + 0x15 : base[i];                /* con el bit 7, una pared */
        base[i] = v;
        if (v == 0x1E) { e.x = i & 31; e.y = i >> 5; } if (v == 0x1E || v == 0x1F || v == 0x3E || v == 0x3F) base[i] = 0;
        if (v == 0x0C) hay = 1;
    }
    for (int i = 0; i < 768; i++) if (base[i] == 1) { tp[nt] = i; for (int d = 0; d < 4; d++) if (base[i + 2 * (DX[d] + 32 * DY[d])] == PUN[d] && base[i + DX[d] + 32 * DY[d]] == MED[d]) tb[nt] |= 1 << d; nt++; }
    for (int t = 0; t < nt; t++) for (int d = 0; d < 4; d++) if (tb[t] >> d & 1) base[tp[t] + DX[d] + 32 * DY[d]] = base[tp[t] + 2 * (DX[d] + 32 * DY[d])] = 0;
    for (int i = 0; i < 768; i++) if (base[i] == 8) { op[no] = i; e.o |= 1u << no++; base[i] = base[i + 1] = base[i + 32] = base[i + 33] = 0; }
    monta(e); cae(e);
    vector<Key> v; vector<uint32_t> pad; vector<char> mov; vector<int> pro; unordered_map<Key, uint32_t, H> vis; vis.reserve(tope / 4);
    typedef pair<int, uint32_t> P; priority_queue<P, vector<P>, greater<P>> pq; size_t frente = 0;
    v.push_back(llave(e)); pad.push_back(0); mov.push_back(0); pro.push_back(0); vis[v[0]] = 0; if (peso) pq.push(P(0, 0));
    if (peso < 0) {                                              /* cada capa, recortada */
        vector<uint32_t> capa(1, 0); uint32_t az = 12345;
        while (!capa.empty() && v.size() < tope) {
            vector<pair<uint32_t, uint32_t>> sig;
            for (uint32_t n : capa) for (const char *j = "LRlr"; *j; j++) {
                Est s = abre(v[n]); int r = juega(s, *j); if (!r) continue;
                if (r == 2) { string o(1, *j); for (uint32_t k = n; k; k = pad[k]) o = mov[k] + o; printf("%s\n", o.c_str()); fprintf(stderr, "estados %zu, jugadas %zu, ovillos %d, tornos %d\n", v.size(), o.size(), no, nt); return 0; }
                Key k = llave(s); if (vis.count(k)) continue;
                vis[k] = (uint32_t)v.size(); v.push_back(k); pad.push_back(n); mov.push_back(*j); az = az * 1103515245u + 12345u;
                sig.push_back(make_pair((uint32_t)__builtin_popcount(s.o) << 24 | (az >> 8 & 0xFFFFFF), (uint32_t)v.size() - 1));
            }
            sort(sig.begin(), sig.end()); if (sig.size() > (size_t)-peso) sig.resize(-peso);
            capa.clear(); for (auto &q : sig) capa.push_back(q.second);
        }
        fprintf(stderr, "recortada: %zu estados, y nada\n", v.size()); return 2;
    }
    while (peso ? !pq.empty() : frente < v.size()) {
        uint32_t n; if (peso) { n = pq.top().second; pq.pop(); } else n = (uint32_t)frente++;
        for (const char *j = "LRlr"; *j; j++) {
            Est s = abre(v[n]); int r = juega(s, *j); if (!r) continue;
            if (r == 2) { string o(1, *j); for (uint32_t k = n; k; k = pad[k]) o = mov[k] + o; printf("%s\n", o.c_str()); fprintf(stderr, "estados %zu, jugadas %zu, ovillos %d, tornos %d\n", v.size(), o.size(), no, nt); return 0; }
            Key k = llave(s); if (vis.count(k)) continue;
            vis[k] = (uint32_t)v.size(); v.push_back(k); pad.push_back(n); mov.push_back(*j); pro.push_back(pro[n] + 1);
            if (peso) pq.push(P(pro[n] + 1 + peso * __builtin_popcount(s.o), (uint32_t)v.size() - 1));
        }
        if (v.size() > tope) { fprintf(stderr, "tope: %zu estados\n", v.size()); return 2; }
    }
    fprintf(stderr, "no hay solucion: %zu estados\n", v.size()); return 1;
}

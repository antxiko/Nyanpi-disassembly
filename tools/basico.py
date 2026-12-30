#!/usr/bin/env python3
"""Los cinco programas en BASIC del disco, de bytes a texto y de texto a bytes.

En el disco cada linea lleva donde empieza la siguiente (dos bytes, contando desde 0x8001), su numero (dos bytes), lo que dice y un 0. Las palabras
van en uno o dos bytes y los numeros ya convertidos. Los textos, con las letras japonesas del MSX. Lo que no se puede escribir va como {XX}.

    basico.py escribe     los saca del disco a src/*.bas
    basico.py comprueba   vuelve a montarlos desde src/*.bas: tienen que salir los bytes del disco"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos as M  # noqa: E402

PROG = {"OPEN": (98, 1832), "SUMFE": (100, 1922), "SM": (147, 2048), "DARUMA": (4, 5120), "END": (39, 1876)}       # primer grupo y bytes
QUE = {"OPEN": "la presentacion de Sum the Forever", "SUMFE": "Sum the Forever: elegir el orden de los escenarios",
       "SM": "Summarine 707", "DARUMA": "Last Darumadedon", "END": "el final de Sum the Forever"}
T = {0x81: "END", 0x82: "FOR", 0x83: "NEXT", 0x84: "DATA", 0x85: "INPUT", 0x86: "DIM", 0x87: "READ", 0x88: "LET", 0x89: "GOTO", 0x8A: "RUN", 0x8B: "IF",
     0x8C: "RESTORE", 0x8D: "GOSUB", 0x8E: "RETURN", 0x8F: "REM", 0x90: "STOP", 0x91: "PRINT", 0x92: "CLEAR", 0x93: "LIST", 0x94: "NEW", 0x95: "ON",
     0x96: "WAIT", 0x97: "DEF", 0x98: "POKE", 0x99: "CONT", 0x9A: "CSAVE", 0x9B: "CLOAD", 0x9C: "OUT", 0x9D: "LPRINT", 0x9E: "LLIST", 0x9F: "CLS",
     0xA0: "WIDTH", 0xA1: "ELSE", 0xA2: "TRON", 0xA3: "TROFF", 0xA4: "SWAP", 0xA5: "ERASE", 0xA6: "ERROR", 0xA7: "RESUME", 0xA8: "DELETE", 0xA9: "AUTO",
     0xAA: "RENUM", 0xAB: "DEFSTR", 0xAC: "DEFINT", 0xAD: "DEFSNG", 0xAE: "DEFDBL", 0xAF: "LINE", 0xB0: "OPEN", 0xB1: "FIELD", 0xB2: "GET", 0xB3: "PUT",
     0xB4: "CLOSE", 0xB5: "LOAD", 0xB6: "MERGE", 0xB7: "FILES", 0xB8: "LSET", 0xB9: "RSET", 0xBA: "SAVE", 0xBB: "LFILES", 0xBC: "CIRCLE", 0xBD: "COLOR",
     0xBE: "DRAW", 0xBF: "PAINT", 0xC0: "BEEP", 0xC1: "PLAY", 0xC2: "PSET", 0xC3: "PRESET", 0xC4: "SOUND", 0xC5: "SCREEN", 0xC6: "VPOKE", 0xC7: "SPRITE",
     0xC8: "VDP", 0xC9: "BASE", 0xCA: "CALL", 0xCB: "TIME", 0xCC: "KEY", 0xCD: "MAX", 0xCE: "MOTOR", 0xCF: "BLOAD", 0xD0: "BSAVE", 0xD1: "DSKO$",
     0xD2: "SET", 0xD3: "NAME", 0xD4: "KILL", 0xD5: "IPL", 0xD6: "COPY", 0xD7: "CMD", 0xD8: "LOCATE", 0xD9: "TO", 0xDA: "THEN", 0xDB: "TAB(",
     0xDC: "STEP", 0xDD: "USR", 0xDE: "FN", 0xDF: "SPC(", 0xE0: "NOT", 0xE1: "ERL", 0xE2: "ERR", 0xE3: "STRING$", 0xE4: "USING", 0xE5: "INSTR",
     0xE7: "VARPTR", 0xE8: "CSRLIN", 0xE9: "ATTR$", 0xEA: "DSKI$", 0xEB: "OFF", 0xEC: "INKEY$", 0xED: "POINT", 0xEE: ">", 0xEF: "=", 0xF0: "<",
     0xF1: "+", 0xF2: "-", 0xF3: "*", 0xF4: "/", 0xF5: "^", 0xF6: "AND", 0xF7: "OR", 0xF8: "XOR", 0xF9: "EQV", 0xFA: "IMP", 0xFB: "MOD", 0xFC: "\\"}
F2 = {0x81: "LEFT$", 0x82: "RIGHT$", 0x83: "MID$", 0x84: "SGN", 0x85: "INT", 0x86: "ABS", 0x87: "SQR", 0x88: "RND", 0x89: "SIN", 0x8A: "LOG",
      0x8B: "EXP", 0x8C: "COS", 0x8D: "TAN", 0x8E: "ATN", 0x8F: "FRE", 0x90: "INP", 0x91: "POS", 0x92: "LEN", 0x93: "STR$", 0x94: "VAL", 0x95: "ASC",
      0x96: "CHR$", 0x97: "PEEK", 0x98: "VPEEK", 0x99: "SPACE$", 0x9A: "OCT$", 0x9B: "HEX$", 0x9C: "LPOS", 0x9D: "BIN$", 0x9E: "CINT", 0x9F: "CSNG",
      0xA0: "CDBL", 0xA1: "FIX", 0xA2: "STICK", 0xA3: "STRIG", 0xA4: "PDL", 0xA5: "PAD", 0xA6: "DSKF", 0xA7: "FPOS", 0xA8: "CVI"}
PAL = sorted([(p, bytes([b])) for b, p in T.items()] + [(p, bytes([255, b])) for b, p in F2.items()], key=lambda q: -len(q[0]))
KANA = ("♠♥♣♦○●をぁぃぅぇぉゃゅょっ" "\0あいうえおかきくけこさしすせそ" "\0。「」、・ヲァィゥェォャュョッ" "ーアイウエオカキクケコサシスセソ"
        "タチツテトナニヌネノハヒフヘホマ" "ミムメモヤユヨラリルレロワン゛゜" "たちつてとなにぬねのはひふへほま" "みむめもやゆよらりるれろわん\0\0")
LETRA = {0x80 + i: c for i, c in enumerate(KANA) if c != "\0"}
BYTE = {c: b for b, c in LETRA.items()}
LINEA = {"GOTO", "GOSUB", "THEN", "ELSE", "RESTORE", "RUN", "RETURN", "RESUME"}


def disco(n):
    g, t = PROG[n]
    a = (14 + (g - 2) * 2) * 512
    return M.D[a:a + t]


def letra(c):
    return chr(c) if 32 <= c < 127 and c not in (123, 125) else LETRA.get(c) or "{%02X}" % c


def a_texto(b):
    """([(numero, texto)], donde acaba el programa)"""
    o, i = [], 1
    while b[i] | b[i + 1] << 8:
        sig, num, j, s, com, lit = (b[i] | b[i + 1] << 8) - 0x8000, b[i + 2] | b[i + 3] << 8, i + 4, "", False, False
        while b[j]:
            c = b[j]
            if com or lit:
                com = com and not (c == 34)
                s += letra(c)
                j += 1
            elif c == 34:
                com, s, j = True, s + '"', j + 1
            elif c == 0x0E:
                s, j = s + str(b[j + 1] | b[j + 2] << 8), j + 3
            elif c == 0x0C:
                s, j = s + "&H%X" % (b[j + 1] | b[j + 2] << 8), j + 3
            elif c == 0x0F:
                s, j = s + str(b[j + 1]), j + 2
            elif c == 0x1C:
                s, j = s + str(b[j + 1] | b[j + 2] << 8), j + 3
            elif 0x11 <= c <= 0x1A:
                s, j = s + str(c - 0x11), j + 1
            elif c == 255:
                s, j = s + F2[b[j + 1]], j + 2
            elif b[j:j + 2] == b":\xa1":
                s, j = s + "ELSE", j + 2
            elif b[j:j + 3] == b":\x8f\xe6":
                s, j, lit = s + "'", j + 3, True
            elif c in T:
                s, j, lit = s + T[c], j + 1, c in (0x8F, 0x84)
            else:
                s, j = s + letra(c), j + 1
        o.append((num, s))
        i = j + 1
        assert i == sig, (num, i, sig)
    return o, i + 2


def a_bytes(lineas):
    o = bytearray([255])
    for num, s in lineas:
        q, i, lin, cad = bytearray(), 0, False, False
        lit = False
        while i < len(s):
            c = s[i]
            if c == "{":
                q.append(int(s[i + 1:i + 3], 16))
                i += 4
            elif lit or cad:
                q.append(BYTE.get(c) or ord(c))
                cad = cad and c != '"'
                i += 1
            elif c == '"':
                q.append(34)
                cad, i = True, i + 1
            elif c == "'":
                q += b":\x8f\xe6"
                lit, i = True, i + 1
            elif s[i:i + 2] == "&H":
                m = re.match(r"&H([0-9A-F]+)", s[i:])
                q += b"\x0c" + int(m[1], 16).to_bytes(2, "little")
                i += len(m[0])
            elif c.isdigit():
                m = re.match(r"\d+", s[i:])[0]
                n = int(m)
                q += b"\x0e" + n.to_bytes(2, "little") if lin else bytes([0x11 + n]) if n < 10 else bytes([15, n]) if n < 256 else b"\x1c" + n.to_bytes(2, "little")
                i += len(m)
            else:
                p = next(((p, b) for p, b in PAL if s.startswith(p, i)), None)
                if p:
                    q += (b":" if p[0] == "ELSE" else b"") + p[1]
                    lin, lit, i = p[0] in LINEA, p[0] in ("REM", "DATA"), i + len(p[0])
                    continue
                m = re.match(r"[A-Z](?: *[0-9]+)?", s[i:])               # una variable: la cifra de detras, aunque haya un espacio, no es un numero
                m = m[0] if m else c
                q += bytes(BYTE.get(x) or ord(x) for x in m)
                lin = lin and c in " ,"
                i += len(m)
                continue
        o += (0x8000 + len(o) + 4 + len(q) + 1).to_bytes(2, "little") + num.to_bytes(2, "little") + q + b"\0"
    return bytes(o + b"\0\0")


def fuente(n):
    with open(os.path.join(M.RAIZ, "src", n.lower() + ".bas"), encoding="utf-8") as f:
        return [(int(x.partition(" ")[0]), x.rstrip("\n").partition(" ")[2]) for x in f if x[0].isdigit()]


def main(argv):
    mal = 0
    for n in PROG:
        b = disco(n)
        t, z = a_texto(b)
        if argv[1:] == ["escribe"]:
            with open(os.path.join(M.RAIZ, "src", n.lower() + ".bas"), "w", encoding="utf-8", newline="\n") as f:
                f.write("\n".join("%d %s" % x for x in t) + "\n")
        r = a_bytes(fuente(n))
        ig = r == b[:z]
        mal += not ig
        print("%s.BAS: %d lineas, %d bytes de %d: %s" % (n, len(t), z, len(b), "IGUAL" if ig else "DISTINTO en %d" % next((i for i in range(z) if r[i:i + 1] != b[i:i + 1]), -1)))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

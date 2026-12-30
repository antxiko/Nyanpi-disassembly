#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Nyanpi'
EDITOR = 'Compile'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/Nyanpi-disassembly'
SHA1 = 'eaaecb047c4d8ff8adc0e90a62d4e32ce815a24f'
TAM = 84670
CODIGO = 34455
DATOS = 50215
RUTINAS = 1944
INSTRUCCIONES = 17730
COMENTARIOS = 8207


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Nyanpi</em> es un juego de Compile para MSX. Todos los derechos sobre el juego siguen siendo de sus titulares. Este '
       'trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Nyanpi</em> is a Compile game for the MSX. All rights in the game remain with their holders. This is preservation, '
       'study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Nyanpi (MSX2) - desensamblado comentado',
        'claim': 'Un gato, unos ovillos amarillos y un cubo de basura: 40 rondas de pensar. Aqu&iacute; est&aacute;n <b>las 40, '
                 'con su soluci&oacute;n jugada paso a paso</b>, las reglas de los tornos le&iacute;das en el programa y el '
                 'editor de rondas. Y lo que se qued&oacute; en el disco sin querer: <b>un men&uacute; provisional</b>, <b>un '
                 'trozo del manual</b> y <b>una ronda a medio hacer</b>.',
        'ficha': ['<b>Compile</b>', '<b>1990</b>', '<b>Un disquete</b>', '<b>MSX2</b>', 'Volcado <b>eaaecb04...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer el disco</b> o de '
                 '<b>jugarlo</b> en un emulador nuestro.'},
 'en': {'titulo': 'Nyanpi (MSX2) - commented disassembly',
        'claim': 'A cat, some yellow balls of wool and a dustbin: 40 rounds to think through. Here are <b>all 40, with their '
                 'solutions played step by step</b>, the turnstile rules read from the program, and the round editor. And what '
                 'was left on the disk by accident: <b>a provisional menu</b>, <b>a piece of the manual</b> and <b>a half-made '
                 'round</b>.',
        'ficha': ['<b>Compile</b>', '<b>1990</b>', '<b>One disk</b>', '<b>MSX2</b>', 'Dump <b>eaaecb04...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the disk</b> '
                 'or <b>playing it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how it is played, the turnstile rules and the eight cats',
   'c&oacute;mo se juega, las reglas de los tornos y los ocho gatos'),
  ('THE-ROUNDS.html',
   'LAS-RONDAS.html',
   'The rounds',
   'Las rondas',
   'rounds 1 to 20, with their solutions',
   'de la 1 a la 20, con su soluci&oacute;n'),
  ('MORE-ROUNDS.html',
   'MAS-RONDAS.html',
   'More rounds',
   'M&aacute;s rondas',
   'rounds 21 to 40, with their solutions',
   'de la 21 a la 40, con su soluci&oacute;n'),
  ('THE-EDITOR.html',
   'EL-EDITOR.html',
   'The editor',
   'El editor',
   'how to make and save your own rounds',
   'c&oacute;mo se hacen y se guardan rondas propias')],
 [('THE-SUM-GAMES.html',
   'LOS-JUEGOS-DE-SUM.html',
   'The Sum games',
   'Los juegos de Sum',
   'the three other games on the disk',
   'los otros tres juegos del disco'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything written on screen, translated',
   'todo lo que se lee en pantalla, traducido'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   '12 pieces of music and 37 effects',
   '12 m&uacute;sicas y 37 efectos')],
 [('SECRETS.html',
   'SECRETOS.html',
   'Secrets',
   'Secretos',
   'a cheat, two hidden menus and what was left behind',
   'un truco, dos men&uacute;s escondidos y lo que se qued&oacute; dentro'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the disk, the dumps, the maps and the checks',
   'el disco, los volcados, los mapas y las comprobaciones')]]

VIEJAS = {}

LOGOTIPO = 'portada.png'

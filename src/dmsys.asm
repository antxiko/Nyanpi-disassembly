; ==========================================================================
; Nyanpi - DMSYS v2.51, el sistema de Compile (se ejecuta en 0x100)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ======================================================================
; CODIGO 0x0100..0x015a  (90 bytes)
; ======================================================================


dmsys_0100:
	jp enciende_sistema		;0100   ; enciende_sistema: Prepara la memoria y los chips, y al juego del modulo 4
L_0103:
	jp escribe		;0103   ; escribe: Un texto: letras de un byte, kanji de dos y ordenes por debajo de 0x20
L_0106:
	jp borra_pantalla		;0106   ; borra_pantalla: A oscuras, y de negro
L_0109:
	jp sube_pantalla		;0109   ; sube_pantalla: Ocho lineas arriba, y borra la de abajo
L_010C:
	jp linea_nueva		;010c   ; linea_nueva: Baja un renglon; si no hay sitio, corre la pantalla
L_010F:
	jp pinta_dibujo		;010f   ; pinta_dibujo: Un dibujo: ancho, alto y un color por punto
L_0112:
	jp pon_paleta		;0112   ; pon_paleta: Los que diga HL
L_0115:
	jp pon_bios		;0115   ; pon_bios: La BIOS, en la pagina 0
L_0118:
	jp mandos_a_numero		;0118   ; mandos_a_numero: Los mandos, en un numero del 1 al 9
L_011B:
	jp repite		;011b   ; repite: La direccion se repite cada cuatro cuadros
L_011E:
	jp paleta_sistema		;011e   ; paleta_sistema: Los dieciseis colores de fabrica
L_0121:
	jp 016e5h		;0121
L_0124:
	jp 025d6h		;0124
L_0127:
	jp 02622h		;0127
L_012A:
	jp 024cch		;012a
L_012D:
	jp 02612h		;012d
L_0130:
	jp 02679h		;0130
L_0133:
	jp apunta_gancho		;0133   ; apunta_gancho: Que salte al puente
L_0136:
	jp pon_modo		;0136   ; pon_modo: Una de las siete pantallas del sistema
L_0139:
	jp funde		;0139   ; funde: De una paleta a otra en dieciseis pasos
L_013C:
	jp pon_letras		;013c   ; pon_letras: Las letras del sistema, y sin efectos
L_013F:
	jp yjk_a_256		;013f   ; yjk_a_256: Un dibujo de YJK, para un MSX2 que no lo ensenia
L_0142:
	jp lee_marca_ds		;0142   ; lee_marca_ds: El primer sector tiene que decir "DS #": un disco de la coleccion
L_0145:
	jp letra_estrecha		;0145   ; letra_estrecha: Una letra de 8 x 8
api_reinicia:		; Volver a leer el sistema del disco
	jp llena_pantalla		;0148   ; llena_pantalla: La llena del color D
api_juego:		; Cargar un juego y arrancarlo
	jp al_basic		;014b   ; al_basic: Deja la pantalla y vuelve al BASIC
api_quita_gancho:		; Quitarla
	jp relee_sistema		;014e   ; relee_sistema: Vuelve a leer DMSYS del disco
api_sonido_para:		; Parar un sonido
	jp arranca_juego		;0151   ; arranca_juego: Carga el modulo que toca y salta a el
api_calla:		; Callar de momento
	jp quita_musica		;0154   ; a arranca_la_portada
api_sigue:		; Seguir
	jp 025ffh		;0157   ; a arranca_sin_borrar

; ----------------------------------------------------------------------
; DATOS version: "DMSYSv2.2": la version que dice aqui; en su menu de
;   desarrollo dice v2.51
;   0x015a..0x0163  (9 bytes)
DATA_version:
	defb 044h,04dh,053h,059h,053h,076h,032h,02eh,032h	; 015a  DMSYSv2.2

; ======================================================================
; CODIGO 0x0163..0x028a  (295 bytes)
; ======================================================================


enciende_sistema:		; Prepara la memoria y los chips, y al juego del modulo 4
	di			;0163
	ld sp,0d000h		;0164
	xor a			;0167
	ld (0c020h),a		;0168   ; 0xC020 si la BIOS esta puesta
	call pon_gancho		;016b   ; pon_gancho: Copia el puente a 0xC700 y pone la interrupcion
	call prepara		;016e   ; ¿que ordenador es?
	ld a,014h		;0171
	ld (0c023h),a		;0173   ; 0xC023 el modulo que esta puesto
	jp arranca_juego		;0176   ; arranca_juego: Carga el modulo que toca y salta a el
menu_directo:		; Al menu de desarrollo. Nadie salta aqui
	jp 02ee1h		;0179   ; menu_desarrollo
L_017C:
	ld sp,0d000h		;017c
	call apunta_gancho		;017f   ; apunta_gancho: Que salte al puente
	call prepara		;0182   ; prepara: Copia el residente a 0xC000, busca su ranura y pone la pantalla
	jp 02ee1h		;0185
prepara:		; Copia el residente a 0xC000, busca su ranura y pone la pantalla
	di			;0188
	ld hl,010b1h		;0189   ; El residente, tal como viene en el disco
	ld de,0c000h		;018c   ; 0x2BB bytes: el residente entero y sus variables a cero
	ld bc,00295h		;018f   ; 528 bytes
	ldir		;0192   ; desde aqui la parte alta ya vive en C000
	in a,(0a8h)		;0194   ; en que ranura esta la pagina 0 ahora mismo
	and 003h		;0196   ; La ranura de la pagina 0
	ld e,a			;0198   ; Como indice
	ld d,000h		;0199
	ld hl,0fcc1h		;019b   ; EXPTBL: que ranuras estan divididas
	add hl,de			;019e
	bit 7,(hl)		;019f   ; ¿ampliada?
	jr z,prepara_ranura		;01a1   ; prepara_ranura: Ya se sabe en que ranura esta la memoria
	inc hl			;01a3   ; Cada ranura guarda su valor
	inc hl			;01a4
	inc hl			;01a5
	inc hl			;01a6
	ld a,(hl)			;01a7   ; SLTTBL: el registro de subranuras guardado por la BIOS
	add a,a			;01a8   ; La secundaria, en su sitio
	add a,a			;01a9
	and 00ch		;01aa
	or e			;01ac   ; Primaria y secundaria juntas
	or 080h		;01ad   ; el bit 7 dice que lleva subranura
prepara_ranura:		; Ya se sabe en que ranura esta la memoria
	ld (0c018h),a		;01af   ; Se apunta en que ranura esta la memoria
	ld b,a			;01b2
	and 003h		;01b3   ; solo la ranura primaria
	ld c,a			;01b5
	ld a,(0fcc1h)		;01b6   ; La ranura de la BIOS
	and 003h		;01b9
	cp c			;01bb   ; la BIOS y nuestra RAM, en la misma primaria?
	ld a,000h		;01bc   ; 0, no es la misma
	jr nz,prepara_ranura_bios		;01be   ; prepara_ranura_bios: 1 si es la misma que la de la BIOS
	inc a			;01c0   ; 1, si que lo es
prepara_ranura_bios:		; 1 si es la misma que la de la BIOS
	ld (0c019h),a		;01c1   ; 0xC019 si es la misma ranura que la de la BIOS
	ld a,b			;01c4   ; la ranura de la RAM
	di			;01c5
	ld h,040h		;01c6   ; Pagina 1
	call 00024h		;01c8   ; BIOS ENASLT - Switches to specified slot and page definitively | BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: la misma memoria, en la pagina 1
	call 0c198h		;01cb   ; mira_puertos: Los puertos del VDP, que estan escritos en la BIOS
	xor a			;01ce
	call busca_chips		;01cf   ; busca_chips: MSX-AUDIO, MSX-MUSIC o nada
	ld (0c02dh),a		;01d2
	ld b,a			;01d5   ; se guarda tambien su contrario, con el bit 6 cambiado
	xor 040h		;01d6
	ld (0c02eh),a		;01d8
	ld a,b			;01db
	call 024cch		;01dc   ; prepara_chip: Bit 0 de A: apuntar las tablas de datos; con el bit 1, las que traiga HL
	ld a,001h		;01df
	call 024cch		;01e1   ; los sonidos del sistema
	di			;01e4
	ld a,(0c017h)		;01e5   ; El puerto del VDP
	ld c,a			;01e8
	inc c			;01e9   ; El de los registros
	xor a			;01ea   ; registro 0 del VDP...
	out (c),a		;01eb
	ld a,091h		;01ed   ; R#17: por que registro se empieza
	out (c),a		;01ef
	inc c			;01f1
	inc c			;01f2
	ld a,00ah		;01f3   ; ...R0 = 0Ah: SCREEN 7
	out (c),a		;01f5
	ld (0f3dfh),a		;01f7   ; R#0
	ld a,0a2h		;01fa   ; R1 = A2h: pantalla apagada pero con interrupcion
	out (c),a		;01fc
	ld (0f3e0h),a		;01fe   ; R#1
	ld a,01fh		;0201   ; R2 = 1Fh: la pagina visible es la 0
	out (c),a		;0203
	ld (0f3e1h),a		;0205   ; R#2: la pagina 0
	dec c			;0208
	dec c			;0209
	ld a,005h		;020a   ; R5 en adelante
	out (c),a		;020c
	ld a,091h		;020e   ; R#17: por que registro se empieza
	out (c),a		;0210
	inc c			;0212
	inc c			;0213
	ld a,0ffh		;0214   ; tabla de sprites
	out (c),a		;0216
	ld a,(0f3e5h)		;0218   ; R#6: los dibujos de los sprites
	out (c),a		;021b
	xor a			;021d   ; R#7: el borde, de color 0
	out (c),a		;021e
	ld (0f3e6h),a		;0220   ; 0xF3E6 copia de R#7
	ld a,(0ffe7h)		;0223   ; R#8
	or 002h		;0226   ; R8 con el bit 1: sin sprites
	out (c),a		;0228
	ld (0ffe7h),a		;022a   ; 0xFFE7 copia de R#8
	ld a,(0ffe8h)		;022d   ; R#9
	and 07fh		;0230   ; R9 sin el bit 7: 192 lineas
	out (c),a		;0232
	ld (0ffe8h),a		;0234   ; 0xFFE8 copia de R#9
	xor a			;0237   ; R10 a cero
	out (c),a		;0238   ; R#10: los colores, bits altos
	ld (0ffe9h),a		;023a   ; 0xFFE9 copia de R#10
prepara_r11:		; Y el ultimo registro
	xor a			;023d   ; R11 a cero
	out (c),a		;023e   ; R#11
	ld (0ffeah),a		;0240   ; Y su copia
	ei			;0243   ; Todo listo
	xor a			;0244
	call pon_modo		;0245   ; pon_modo: Una de las siete pantallas del sistema
	xor a			;0248
	ld (0c028h),a		;0249   ; 0xC028 lo deprisa que sale el texto
	ld (0c020h),a		;024c   ; 0xC020 si la BIOS esta puesta
	ld h,a			;024f
	ld l,a			;0250
	ld (0c00fh),hl		;0251   ; 0xC00F donde se escribe
	ld (0c013h),a		;0254
	ld a,03fh		;0257   ; velocidad del texto
	ld (0c012h),a		;0259
	ld a,0ffh		;025c   ; color del texto: todos los bits, el 15
	ld (0c011h),a		;025e   ; 0xC011 el color del texto
	call pon_letras		;0261   ; pon_letras: Las letras del sistema, y sin efectos
	call paleta_sistema		;0264   ; paleta_sistema: Los dieciseis colores de fabrica
	xor a			;0267
	ld c,0d8h		;0268   ; registro de direccion baja del chip de kanji
	out (c),a		;026a   ; los puertos 0xD8 y 0xD9 son los del kanji
	ld a,002h		;026c   ; y la alta: caracter 0x80
	inc c			;026e
	out (c),a		;026f
	ld hl,0028ah		;0271   ; los 8 bytes que devolveria
	ld b,008h		;0274
mira_chip_kanji:		; ¿Contesta la ROM de kanji?
	in a,(c)		;0276
	cp (hl)			;0278   ; uno distinto y no hay chip
	jr nz,mira_chip_kanji_no		;0279   ; mira_chip_kanji_no: No
	inc hl			;027b
	djnz mira_chip_kanji		;027c   ; mira_chip_kanji: ¿Contesta la ROM de kanji?
	ld a,001h		;027e   ; es la ROM de kanji
	jr mira_chip_kanji_pon		;0280   ; mira_chip_kanji_pon: Lo apunta
mira_chip_kanji_no:		; No
	xor a			;0282
mira_chip_kanji_pon:		; Lo apunta
	ld (0c014h),a		;0283   ; 0xC014 que chip de sonido hay
	ld (0c015h),a		;0286   ; 0xC015 si la letra de kanji es de verdad
	ret			;0289

; ----------------------------------------------------------------------
; DATOS kanji_prueba: Los ocho bytes que devuelve un chip de kanji de verdad
;   0x028a..0x0292  (8 bytes)
DATA_kanji_prueba:
	defb 000h,040h,020h,010h,008h,004h,002h,001h	; 028a  .@ .....

; ======================================================================
; CODIGO 0x0292..0x034e  (188 bytes)
; ======================================================================


pon_gancho:		; Copia el puente a 0xC700 y pone la interrupcion
	di			;0292
	ld hl,01346h		;0293   ; El puente, tal como viene en el disco
	ld de,0c700h		;0296
	ld bc,0000dh		;0299   ; Trece bytes
	ldir		;029c
	ld hl,0fd9fh		;029e   ; El gancho de cada cuadro
	ld bc,00005h		;02a1   ; y detras, el gancho viejo
	ldir		;02a4
	ld a,0c3h		;02a6   ; un `jp`
	ld (0fd9fh),a		;02a8   ; Pone un salto: 0xC3
apunta_gancho:		; Que salte al puente
	di			;02ab
	ld hl,0c700h		;02ac   ; El puente
	ld (0fda0h),hl		;02af   ; Ahi salta el gancho
	ret			;02b2
quita_gancho:		; Deja la que habia: se quita para leer el disco
	di			;02b3
	ld hl,0c70dh		;02b4   ; Al que habia antes
	ld (0fda0h),hl		;02b7   ; Ahi salta el gancho
	ret			;02ba
busca_chips:		; MSX-AUDIO, MSX-MUSIC o nada
	push af			;02bb
	call mira_audio		;02bc   ; mira_audio: Pregunta a la BIOS ampliada por el MSX-AUDIO
	jr c,busca_music_si		;02bf   ; no hay MSX-AUDIO
	pop af			;02c1
	or 0a0h		;02c2   ; con MSX-AUDIO
	ret			;02c4
busca_music_si:		; Mira el MSX-MUSIC
	call mira_music		;02c5   ; mira_music: Busca las letras "APRL" y "OPLL" en todas las ranuras
	jr c,busca_nada		;02c8   ; tampoco hay MSX-MUSIC
	pop af			;02ca
	or 080h		;02cb   ; con MSX-MUSIC
	ret			;02cd
busca_nada:		; Solo el PSG
	pop af			;02ce   ; Se recupera lo guardado
	sub a			;02cf   ; 0: solo el PSG
	ret			;02d0
mira_music:		; Busca las letras "APRL" y "OPLL" en todas las ranuras
	ld ix,0034eh		;02d1   ; las ocho letras, para el de dentro del ordenador
	ld hl,04018h		;02d5
	ld b,008h		;02d8   ; Ocho letras
	call mira_ranuras		;02da   ; mira_ranuras: Las cuatro, con sus subranuras
	scf			;02dd   ; Sin acarreo: encontrado
	ccf			;02de
	ei			;02df
	ret z			;02e0   ; es el
	ld ix,00352h		;02e1   ; solo las cuatro ultimas, para un cartucho
	ld hl,0401ch		;02e5   ; El que lleva el ordenador dentro
	ld b,004h		;02e8   ; Solo cuatro letras
	call mira_ranuras		;02ea   ; mira_ranuras: Las cuatro, con sus subranuras
	scf			;02ed   ; Con acarreo: el de dentro
	ei			;02ee
	ret nz			;02ef   ; tampoco
	ld hl,07ff6h		;02f0   ; enciende el FM
	ld e,001h		;02f3   ; Una sola vuelta
	call 00014h		;02f5   ; BIOS WRSLT - Writes a value to an address in another slot | BIOS WRSLT - Writes a value to an address in another slot
	or 0ffh		;02f8   ; Distinto de cero: no hay
	ei			;02fa
	ret			;02fb
mira_ranuras:		; Las cuatro, con sus subranuras
	ld de,0fcc1h		;02fc   ; las ranuras, si llevan otras dentro
	ld c,000h		;02ff   ; Desde la ranura 0
mira_ranura:		; Una
	ld a,(de)			;0301   ; lleva subranuras
	and a			;0302   ; ¿Dividida en cuatro?
	jp m,mira_subranuras		;0303   ; esta ampliada
	ld a,c			;0306   ; La ranura
	call compara_letras		;0307   ; compara_letras: B letras de HL con las de IX
	ret z			;030a   ; es ahi
	jr mira_otra		;030b   ; mira_otra: La siguiente
mira_subranuras:		; Sus cuatro subranuras
	ld a,c			;030d   ; la 0
	or 080h		;030e   ; la primera de dentro
	call compara_letras		;0310   ; compara_letras: B letras de HL con las de IX
	ret z			;0313   ; Encontrado en la subranura 0
	ld a,c			;0314   ; la 1
	or 084h		;0315   ; subranura 1
	call compara_letras		;0317   ; la segunda
	ret z			;031a   ; En la 1
	ld a,c			;031b   ; la 2
	or 088h		;031c   ; subranura 2
	call compara_letras		;031e   ; la tercera
	ret z			;0321   ; En la 2
	ld a,c			;0322   ; la 3
	or 08ch		;0323   ; subranura 3
	call compara_letras		;0325   ; la cuarta
	ret z			;0328   ; En la 3
mira_otra:		; La siguiente
	inc de			;0329
	inc c			;032a   ; La siguiente ranura
	ld a,c			;032b
	cp 004h		;032c   ; cuatro
	jr nz,mira_ranura		;032e   ; mira_ranura: Una
	and a			;0330   ; Ninguna: no hay
	ret			;0331
compara_letras:		; B letras de HL con las de IX
	push bc			;0332
	push de			;0333
	push hl			;0334
	push ix		;0335
compara_letra:		; Una
	ld c,a			;0337   ; La letra que se busca
	push bc			;0338   ; Se guarda, que leer otra ranura lo toca todo
	call 0000ch		;0339   ; BIOS RDSLT - Reads the value of an address in another slot | BIOS RDSLT - Reads the value of an address in another slot
	pop bc			;033c
	cp (ix+000h)		;033d   ; de donde, X
	jr nz,compara_fin		;0340   ; no es
	inc hl			;0342   ; La siguiente de alla
	inc ix		;0343   ; Y la siguiente de aqui
	ld a,c			;0345
	djnz compara_letra		;0346   ; las que sean
compara_fin:		; Cero si son iguales
	pop ix		;0348
	pop hl			;034a
	pop de			;034b
	pop bc			;034c
	ret			;034d   ; Z si eran las letras

; ----------------------------------------------------------------------
; DATOS letras_fm: "APRL" y "OPLL": asi se reconoce un MSX-MUSIC
;   0x034e..0x0356  (8 bytes)
DATA_letras_fm:
	defb 041h,050h,052h,04ch	; 034e
	defb 04fh,050h,04ch,04ch	; 0352

; ======================================================================
; CODIGO 0x0356..0x0584  (558 bytes)
; ======================================================================


mira_audio:		; Pregunta a la BIOS ampliada por el MSX-AUDIO
	ld a,(0fb20h)		;0356   ; si hay gancho de ampliaciones
	and 001h		;0359   ; ¿hay BIOS ampliada?
	scf			;035b
	ret z			;035c   ; sin BIOS ampliada, no
	ld hl,(0fd9ah)		;035d   ; gancho de la interrupcion
	ld a,(0fd9fh)		;0360   ; los ganchos, a `ret` mientras tanto
	ld h,a			;0363   ; `ret` en los dos sitios que tocan las interrupciones
	ld a,0c9h		;0364   ; la interrupcion, mientras, en nada
	ld (0fd9ah),a		;0366   ; gancho de la interrupcion
	ld (0fd9fh),a		;0369   ; Se quita el gancho mientras se pregunta
	push hl			;036c   ; sitio para lo que conteste
	push hl			;036d
	push hl			;036e
	ld hl,00000h		;036f   ; en que pagina esta la pila
	add hl,sp			;0372   ; la direccion de la pila
	push hl			;0373
	ld a,h			;0374   ; en que ventana cae
	rlca			;0375   ; los dos bits altos
	rlca			;0376
	and 003h		;0377
	ld d,a			;0379
	ld e,a			;037a   ; y en que ranura
	in a,(0a8h)		;037b
audio_primaria:		; Que ranura hay
	dec d			;037d   ; a su sitio
	jp m,audio_primaria_ya		;037e   ; audio_primaria_ya: Esa
	rrca			;0381   ; media vuelta por ranura
	rrca			;0382
	jr audio_primaria		;0383   ; audio_primaria: Que ranura hay
audio_primaria_ya:		; Esa
	and 003h		;0385   ; la ranura de la ventana
	ld c,a			;0387
	ld b,000h		;0388
	ld hl,0fcc1h		;038a   ; las ranuras, si llevan otras dentro
	add hl,bc			;038d
	ld a,(hl)			;038e
	and 080h		;038f   ; bit 7: lleva subranuras
	or c			;0391   ; bit 7: ampliada
	ld c,a			;0392
	inc hl			;0393   ; cuatro mas alla, cual hay
	inc hl			;0394
	inc hl			;0395
	inc hl			;0396
	ld a,(hl)			;0397   ; la copia del registro de subranuras
audio_secundaria:		; Y que subranura
	dec e			;0398   ; a su sitio
	jp m,audio_secundaria_ya		;0399   ; audio_secundaria_ya: Esa
	rrca			;039c
	rrca			;039d
	jr audio_secundaria		;039e   ; audio_secundaria: Y que subranura
audio_secundaria_ya:		; Esa
	rlca			;03a0
	rlca			;03a1
	and 00ch		;03a2   ; ya es la ranura entera
	or c			;03a4   ; Subranura y ranura, juntas
	ld b,a			;03a5
	pop hl			;03a6
	push hl			;03a7
	ld d,00ah		;03a8   ; aparato 10, funcion 0
	ld e,000h		;03aa   ; dispositivo MSX-AUDIO
	call 0ffcah		;03ac   ; EXTBIO
	pop de			;03af
	ex de,hl			;03b0   ; si ha dejado algo en la tabla, es que hay
	and a			;03b1
	sbc hl,de		;03b2   ; ¿ha escrito algo?
	pop hl			;03b4
	pop hl			;03b5
	pop hl			;03b6
	ld a,l			;03b7   ; los ganchos, como estaban
	ld (0fd9ah),a		;03b8   ; gancho de la interrupcion
	ld a,h			;03bb
	ld (0fd9fh),a		;03bc   ; El gancho, como estaba
	ccf			;03bf   ; con acarreo si no ha escrito nada
	ret			;03c0
borra_pantalla:		; A oscuras, y de negro
	ld d,000h		;03c1
llena_pantalla:		; La llena del color D
	call apaga		;03c3   ; apagada: el relleno va mas deprisa
	call espera_vdp		;03c6   ; espera_vdp: Hasta que acabe la copia
	di			;03c9
	ld a,(0c017h)		;03ca   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;03cd
	inc c			;03ce
	xor a			;03cf   ; sin desplazamiento vertical
	out (c),a		;03d0
	ld (0fff6h),a		;03d2
	ld a,097h		;03d5   ; registro 23
	out (c),a		;03d7
	ld a,024h		;03d9   ; registro 36, el X del destino...
	out (c),a		;03db
	ld a,091h		;03dd   ; ...y los siguientes seguidos, por el 17
	out (c),a		;03df
	inc c			;03e1
	inc c			;03e2
	xor a			;03e3
	out (c),a		;03e4   ; X = 0
	nop			;03e6
	out (c),a		;03e7
	nop			;03e9
	out (c),a		;03ea
	nop			;03ec
	out (c),a		;03ed
	nop			;03ef
	out (c),a		;03f0
	nop			;03f2
	out (c),a		;03f3
	nop			;03f5
	out (c),a		;03f6
	ld b,002h		;03f8   ; alto 0x200: las dos paginas
	out (c),b		;03fa
	nop			;03fc
	out (c),d		;03fd   ; el color pedido en D
	nop			;03ff
	out (c),a		;0400
	ld a,0c0h		;0402   ; HMMV: rellenar
	out (c),a		;0404
	call espera_vdp		;0406   ; no se enciende hasta que el VDP acabe
	jp enciende		;0409   ; enciende: Pantalla encendida
escribe:		; Un texto: letras de un byte, kanji de dos y ordenes por debajo de 0x20
	ld a,(0c014h)		;040c   ; 0xC014 que chip de sonido hay
	or a			;040f
	jp z,escribe_doble		;0410   ; escribe_doble: Sin ROM de kanji: letras de 16 puntos
	ld de,(0c00fh)		;0413   ; 0xC00F donde se escribe
escribe_otra:		; Donde cae la letra
	ld a,e			;0417   ; la columna, por cuatro
	add a,a			;0418
	add a,a			;0419
	ld b,a			;041a
	ld a,(0c01eh)		;041b
	bit 1,a		;041e   ; letras de 8 puntos?
	jr z,escribe_ancho		;0420   ; escribe_ancho: Segun la pantalla
	ld a,b			;0422
	sub e			;0423   ; por seis: media letra
	add a,a			;0424
	jr escribe_fila		;0425   ; escribe_fila: Y la fila
escribe_ancho:		; Segun la pantalla
	bit 2,a		;0427
	ld a,b			;0429
	jr z,escribe_fila		;042a   ; escribe_fila: Y la fila
	sub e			;042c   ; o por tres
escribe_fila:		; Y la fila
	ld e,a			;042d
	ld a,(0c028h)		;042e   ; 0xC028 lo deprisa que sale el texto
	ld b,a			;0431
	inc b			;0432   ; la fila por el alto de linea
	xor a			;0433
escribe_fila_suma:		; Tantas lineas por renglon
	add a,d			;0434   ; multiplicar sumando
	djnz escribe_fila_suma		;0435   ; escribe_fila_suma: Tantas lineas por renglon
	sub d			;0437
	ld d,a			;0438
	ld a,(0fff6h)		;0439   ; mas lo corrida que este la pantalla
	add a,d			;043c
	ld d,a			;043d
escribe_byte:		; Que letra toca
	ld a,(hl)			;043e
	inc hl			;043f
	or a			;0440   ; un cero: el final
	ret z			;0441
	cp 00dh		;0442   ; 0x0D: linea nueva
	jp z,escribe_linea_nueva		;0444   ; escribe_linea_nueva: 0x0D
	cp 010h		;0447
	jr c,escribe_mira		;0449   ; escribe_mira: ¿Un kanji?
	cp 020h		;044b   ; de 0x10 a 0x1F, el color
	jr nc,escribe_mira		;044d   ; escribe_mira: ¿Un kanji?
	sub 010h		;044f
	ld b,a			;0451
	add a,a			;0452
	add a,a			;0453
	add a,a			;0454
	add a,a			;0455
	add a,b			;0456
	ld (0c011h),a		;0457   ; 0xC011 el color del texto
	jr escribe_byte		;045a   ; escribe_byte: Que letra toca
escribe_mira:		; ¿Un kanji?
	cp 080h		;045c   ; 0x81 a 0x9F y 0xE0 en adelante
	jp c,escribe_letra		;045e   ; escribe_letra: Uno solo
	cp 0a0h		;0461
	jr c,escribe_kanji		;0463   ; escribe_kanji: Dos bytes
	cp 0e0h		;0465
	jp c,escribe_letra		;0467   ; escribe_letra: Uno solo
escribe_kanji:		; Dos bytes
	inc hl			;046a
	push hl			;046b
	dec hl			;046c
	ld l,(hl)			;046d
	ld h,a			;046e
	ex de,hl			;046f
	call kanji		;0470   ; kanji: Un kanji de la ROM: de su codigo, su direccion
	ld hl,(0c00fh)		;0473   ; 0xC00F donde se escribe
	inc l			;0476
	jr escribe_sigue		;0477   ; escribe_sigue: Mira si se sale por la derecha
escribe_letra:		; Uno solo
	push hl			;0479
	ex de,hl			;047a
	call letra_estrecha		;047b   ; letra_estrecha: Una letra de 8 x 8
	ld hl,(0c00fh)		;047e   ; 0xC00F donde se escribe
escribe_sigue:		; Mira si se sale por la derecha
	pop de			;0481
	inc l			;0482
	ld a,(0c012h)		;0483
	cp l			;0486
	jr nc,escribe_cursor		;0487   ; escribe_cursor: Apunta por donde va
	add a,002h		;0489
	cp l			;048b
	jr c,escribe_salta		;048c   ; escribe_salta: Renglon nuevo
	ld a,(de)			;048e
	cp 081h		;048f
	jr nz,escribe_salta		;0491   ; escribe_salta: Renglon nuevo
	inc de			;0493
	ld a,(de)			;0494
	dec de			;0495
	cp 041h		;0496
	jr c,escribe_salta		;0498   ; escribe_salta: Renglon nuevo
	cp 04ch		;049a
	jr c,escribe_cursor		;049c   ; escribe_cursor: Apunta por donde va
escribe_salta:		; Renglon nuevo
	ld a,(0c013h)		;049e
	ld l,a			;04a1
	inc h			;04a2
	call 0c048h		;04a3   ; residente_renglon: Y tras cada renglon
escribe_cursor:		; Apunta por donde va
	ld (0c00fh),hl		;04a6   ; 0xC00F donde se escribe
	ex de,hl			;04a9
	call 0c045h		;04aa   ; residente_letra: Se llama tras cada letra; aqui no hace nada
	ld a,001h		;04ad
	ld (00584h),a		;04af   ; 0x0584 Cuando el renglon lleva letras altas
	jp escribe_otra		;04b2   ; escribe_otra: Donde cae la letra
escribe_linea_nueva:		; 0x0D
	ex de,hl			;04b5
	ld hl,(0c00fh)		;04b6   ; 0xC00F donde se escribe
	ld a,(0c013h)		;04b9
	cp l			;04bc
	jr nz,escribe_linea_nueva_2		;04bd   ; escribe_linea_nueva_2: Al principio del renglon
	ld a,(00584h)		;04bf   ; 0x0584 Cuando el renglon lleva letras altas
	or a			;04c2
	jr nz,escribe_linea_nueva_3		;04c3   ; escribe_linea_nueva_3: Lo apunta
escribe_linea_nueva_2:		; Al principio del renglon
	ld a,(0c013h)		;04c5
	ld l,a			;04c8
	inc h			;04c9
escribe_linea_nueva_3:		; Lo apunta
	xor a			;04ca
	ld (00584h),a		;04cb   ; 0x0584 Cuando el renglon lleva letras altas
	call 0c048h		;04ce   ; residente_renglon: Y tras cada renglon
	ld (0c00fh),hl		;04d1   ; 0xC00F donde se escribe
	ex de,hl			;04d4
	ret			;04d5
escribe_doble:		; Sin ROM de kanji: letras de 16 puntos
	ex de,hl			;04d6
	ld de,(0c00fh)		;04d7   ; 0xC00F donde se escribe
escribe_doble_otra:		; Donde cae
	ld a,e			;04db
	add a,a			;04dc
	add a,a			;04dd
	ld e,a			;04de
	ld a,(0c028h)		;04df   ; 0xC028 lo deprisa que sale el texto
	ld b,a			;04e2
	inc b			;04e3
	xor a			;04e4
escribe_doble_fila:		; Tantas lineas por renglon
	add a,d			;04e5
	djnz escribe_doble_fila		;04e6   ; escribe_doble_fila: Tantas lineas por renglon
	sub d			;04e8
	ld d,a			;04e9
	ld a,(0fff6h)		;04ea
	add a,d			;04ed
	ld d,a			;04ee
escribe_doble_byte:		; Que letra toca
	ld a,(hl)			;04ef
	inc hl			;04f0
	or a			;04f1
	jp z,escribe_doble_fin		;04f2   ; escribe_doble_fin: Un cero: se acabo
	cp 00dh		;04f5
	jp z,escribe_doble_linea_nueva		;04f7   ; escribe_doble_linea_nueva: 0x0D
	cp 010h		;04fa
	jr c,escribe_doble_mira_2		;04fc   ; escribe_doble_mira: ¿Lleva dakuten?
	cp 020h		;04fe
	jr nc,escribe_doble_mira_2		;0500   ; escribe_doble_mira: ¿Lleva dakuten?
	sub 010h		;0502
	ld b,a			;0504
	add a,a			;0505
	add a,a			;0506
	add a,a			;0507
	add a,a			;0508
	add a,b			;0509
	ld (0c011h),a		;050a   ; 0xC011 el color del texto
	jr escribe_doble_byte		;050d   ; escribe_doble_byte: Que letra toca
escribe_doble_mira_2:		; Mira la que sigue
	ld b,a			;050f
	ld a,(hl)			;0510
	cp 0deh		;0511
	jr z,escribe_doble_dakuten		;0513   ; escribe_doble_dakuten: Los dos puntitos, encima
	cp 0dfh		;0515
	jr nz,escribe_doble_letra		;0517   ; escribe_doble_letra: Una letra
escribe_doble_dakuten:		; Los dos puntitos, encima
	inc hl			;0519   ; salta el dakuten, que ya esta visto
	push hl			;051a
	push de			;051b
	ex de,hl			;051c
	ld c,a			;051d
	ld a,0f8h		;051e   ; ocho lineas mas arriba
	add a,h			;0520
	ld h,a			;0521
	ld a,c			;0522
	push bc			;0523
	call letra_ancha		;0524   ; el dakuten, encima de la letra
	pop bc			;0527
	pop hl			;0528
	jr escribe_doble_pon		;0529   ; escribe_doble_pon: La pinta
escribe_doble_letra:		; Una letra
	push hl			;052b
	ex de,hl			;052c
escribe_doble_pon:		; La pinta
	ld a,b			;052d
	call letra_ancha		;052e   ; la letra
	ld hl,(0c00fh)		;0531   ; 0xC00F donde se escribe
	pop de			;0534
	inc l			;0535   ; dos columnas por letra
	inc l			;0536
	ld a,(0c012h)		;0537
	cp l			;053a   ; cabe otra en el renglon?
	jr nc,escribe_doble_cursor		;053b   ; escribe_doble_cursor: Apunta por donde va
	add a,002h		;053d   ; se deja pasar una letra mas...
	cp l			;053f
	jr c,escribe_doble_salta		;0540   ; escribe_doble_salta: Renglon nuevo
	ld a,(de)			;0542   ; ...si es un signo de puntuacion
	cp 0a1h		;0543
	jr c,escribe_doble_salta		;0545   ; escribe_doble_salta: Renglon nuevo
	cp 0a6h		;0547   ; los signos japoneses van de A1h a A5h
	jr c,escribe_doble_cursor		;0549   ; escribe_doble_cursor: Apunta por donde va
escribe_doble_salta:		; Renglon nuevo
	ld a,(0c013h)		;054b
	ld l,a			;054e
	inc h			;054f   ; otro renglon
	call 0c048h		;0550   ; residente_renglon: Y tras cada renglon
escribe_doble_cursor:		; Apunta por donde va
	ld (0c00fh),hl		;0553   ; 0xC00F donde se escribe
	ex de,hl			;0556
	call 0c045h		;0557   ; residente_letra: Se llama tras cada letra; aqui no hace nada
	ld a,001h		;055a
	ld (00584h),a		;055c   ; 0x0584 Cuando el renglon lleva letras altas
	jp escribe_doble_otra		;055f   ; escribe_doble_otra: Donde cae
escribe_doble_linea_nueva:		; 0x0D
	ex de,hl			;0562
	ld hl,(0c00fh)		;0563   ; 0xC00F donde se escribe
	ld a,(0c013h)		;0566
	cp l			;0569
	jr nz,escribe_doble_linea_nueva_2		;056a   ; escribe_doble_linea_nueva_2: Al principio del renglon
	ld a,(00584h)		;056c   ; 0x0584 Cuando el renglon lleva letras altas
	or a			;056f
	jr nz,escribe_doble_linea_nueva_3		;0570   ; escribe_doble_linea_nueva_3: Lo apunta
escribe_doble_linea_nueva_2:		; Al principio del renglon
	ld a,(0c013h)		;0572
	ld l,a			;0575
	inc h			;0576
escribe_doble_linea_nueva_3:		; Lo apunta
	xor a			;0577
	ld (00584h),a		;0578   ; 0x0584 Cuando el renglon lleva letras altas
	call 0c048h		;057b   ; residente_renglon: Y tras cada renglon
	ld (0c00fh),hl		;057e   ; 0xC00F donde se escribe
	ret			;0581
escribe_doble_fin:		; Un cero: se acabo
	ex de,hl			;0582
	ret			;0583

; ----------------------------------------------------------------------
; DATOS renglon_ancho: Cuando el renglon lleva letras altas
;   0x0584..0x0585  (1 bytes)
DATA_renglon_ancho:
	defb 000h	; 0584

; ======================================================================
; CODIGO 0x0585..0x0691  (268 bytes)
; ======================================================================


linea_nueva:		; Baja un renglon; si no hay sitio, corre la pantalla
	push hl			;0585
	ld hl,(0c00fh)		;0586   ; 0xC00F donde se escribe
	ld a,(0c013h)		;0589
	ld l,a			;058c
	inc h			;058d
	ld a,h			;058e
	cp 018h		;058f
	jr nc,linea_nueva_sube		;0591   ; linea_nueva_sube: No hay sitio
	ld (0c00fh),hl		;0593   ; 0xC00F donde se escribe
	pop hl			;0596
	ret			;0597
linea_nueva_sube:		; No hay sitio
	dec h			;0598
	ld (0c00fh),hl		;0599   ; 0xC00F donde se escribe
	pop hl			;059c
sube_pantalla:		; Ocho lineas arriba, y borra la de abajo
	di			;059d
	ld a,(0c017h)		;059e   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;05a1
	inc c			;05a2
	ld a,(0fff6h)		;05a3
	add a,008h		;05a6   ; una linea de texto mas abajo
	ld (0fff6h),a		;05a8
	out (c),a		;05ab
	ld a,097h		;05ad   ; R23: el desplazamiento vertical
	out (c),a		;05af
	call espera_vdp		;05b1   ; espera_vdp: Hasta que acabe la copia
	ld a,(0c017h)		;05b4   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;05b7
	inc c			;05b8
	ld a,024h		;05b9   ; registro 36 y siguientes
	out (c),a		;05bb
	ld a,091h		;05bd   ; R#17: por que registro se empieza
	out (c),a		;05bf
	inc c			;05c1
	inc c			;05c2
	xor a			;05c3
	out (c),a		;05c4   ; X = 0
	nop			;05c6
	out (c),a		;05c7
	ld a,(0fff6h)		;05c9
	add a,0b8h		;05cc   ; 184 lineas mas abajo: la linea que acaba de entrar
	out (c),a		;05ce
	xor a			;05d0
	out (c),a		;05d1
	nop			;05d3
	out (c),a		;05d4   ; de lado a lado
	nop			;05d6
	out (c),a		;05d7
	ld b,008h		;05d9   ; ocho lineas de alto
	out (c),b		;05db
	nop			;05dd
	out (c),a		;05de
	nop			;05e0
	out (c),a		;05e1   ; de color 0
	nop			;05e3
	out (c),a		;05e4
	ld a,0c0h		;05e6   ; HMMV
	out (c),a		;05e8
	ei			;05ea
	ret			;05eb
pinta_dibujo:		; Un dibujo: ancho, alto y un color por punto
	call espera_vdp		;05ec   ; espera_vdp: Hasta que acabe la copia
	di			;05ef
	ld a,(0c017h)		;05f0   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;05f3
	inc c			;05f4
	ld a,024h		;05f5   ; registro 36 y siguientes
	out (c),a		;05f7
	ld a,091h		;05f9   ; R#17: por que registro se empieza
	out (c),a		;05fb
	inc c			;05fd
	inc c			;05fe
	ld a,e			;05ff   ; la X por dos: el dibujo es de 256 puntos y la pantalla de 512
	add a,a			;0600
	out (c),a		;0601
	ld a,000h		;0603   ; el acarreo va a la mitad alta
	adc a,a			;0605
	out (c),a		;0606
	nop			;0608
	out (c),d		;0609   ; la Y
	xor a			;060b
	out (c),a		;060c
	ld a,(hl)			;060e   ; ancho del dibujo...
	ld e,a			;060f
	add a,a			;0610   ; ...tambien por dos
	out (c),a		;0611
	ld a,000h		;0613
	adc a,a			;0615
	out (c),a		;0616
	inc hl			;0618
	inc hl			;0619
	ld d,(hl)			;061a   ; alto del dibujo
	push de			;061b
	inc hl			;061c
	xor a			;061d
	out (c),d		;061e
	nop			;0620
	out (c),a		;0621
	inc hl			;0623
	ld a,(hl)			;0624   ; el primer byte ya lleva dos puntos
	ld e,a			;0625
	and 0f0h		;0626   ; el punto de la izquierda...
	ld d,a			;0628
	rrca			;0629
	rrca			;062a
	rrca			;062b
	rrca			;062c
	and 00fh		;062d   ; ...repetido en los dos nibbles: un punto se ve doble
	or d			;062f
	out (c),a		;0630
	xor a			;0632
	out (c),a		;0633
	ld a,0f0h		;0635   ; HMMC: a partir de aqui, byte a byte
	out (c),a		;0637
	ei			;0639
	exx			;063a
	pop bc			;063b
	ld e,c			;063c   ; B = ancho y C = alto, en los registros de repuesto
	ld c,b			;063d
	ld b,e			;063e
	exx			;063f
	ld a,(0c017h)		;0640   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;0643
	inc c			;0644
	ld a,0ach		;0645   ; registro 44, sin avanzar: todo lo que sigue es dibujo
	out (c),a		;0647
	ld a,091h		;0649   ; R#17: por que registro se empieza
	out (c),a		;064b
	inc c			;064d
	inc c			;064e
pinta_dibujo_064F:
	ld a,e			;064f
	and 00fh		;0650   ; el punto de la derecha
	ld d,a			;0652   ; por 17: el mismo color en los dos nibbles
	add a,a			;0653
	add a,a			;0654
	add a,a			;0655
	add a,a			;0656
	add a,d			;0657
	ld d,a			;0658
	out (c),d		;0659   ; sale doblado
	exx			;065b
	djnz pinta_dibujo_0661		;065c   ; quedan puntos en la fila?
	ld b,e			;065e   ; otra fila, con el mismo ancho
	dec c			;065f
	ret z			;0660   ; ultima fila: hecho
pinta_dibujo_0661:
	exx			;0661
	inc hl			;0662   ; el siguiente byte del dibujo
	ld a,(hl)			;0663
	ld e,a			;0664
	and 0f0h		;0665   ; el punto de la izquierda
	ld d,a			;0667
	rrca			;0668
	rrca			;0669
	rrca			;066a
	rrca			;066b
	and 00fh		;066c
	or d			;066e
	ld d,a			;066f   ; doblado igual que el otro
	out (c),d		;0670   ; al VDP
	exx			;0672
	djnz pinta_dibujo_0678		;0673   ; los bytes salen de dos en dos
	ld b,e			;0675   ; otra fila
	dec c			;0676
	ret z			;0677
pinta_dibujo_0678:
	exx			;0678
	jr pinta_dibujo_064F		;0679
paleta_sistema:		; Los dieciseis colores de fabrica
	ld hl,00691h		;067b   ; 0x0691 Los 16 colores del sistema, dos bytes cada uno: rojo y azul, y verde
pon_paleta:		; Los que diga HL
	di			;067e
	ld a,(0c017h)		;067f   ; el puerto del VDP, que no siempre es el 98h
	ld c,a			;0682
	inc c			;0683
	xor a			;0684   ; desde el color 0
	out (c),a		;0685
	ld a,090h		;0687   ; R16: que color se va a escribir
	out (c),a		;0689
	inc c			;068b   ; puerto de la paleta
	ld b,020h		;068c   ; 32 bytes: 16 colores
	otir		;068e
	ret			;0690

; ----------------------------------------------------------------------
; DATOS colores_sistema: Los 16 colores del sistema, dos bytes cada uno: rojo
;   y azul, y verde
;   0x0691..0x06b1  (32 bytes)
DATA_colores_sistema:
	defb 000h,000h	; 0691
	defb 000h,000h	; 0693
	defb 011h,006h	; 0695
	defb 033h,007h	; 0697
	defb 017h,001h	; 0699
	defb 027h,003h	; 069b
	defb 051h,001h	; 069d
	defb 027h,006h	; 069f
	defb 071h,001h	; 06a1
	defb 073h,003h	; 06a3
	defb 061h,006h	; 06a5
	defb 064h,006h	; 06a7
	defb 011h,004h	; 06a9
	defb 056h,002h	; 06ab
	defb 055h,005h	; 06ad
	defb 077h,007h	; 06af

; ======================================================================
; CODIGO 0x06b1..0x070a  (89 bytes)
; ======================================================================


pon_modo:		; Una de las siete pantallas del sistema
	cp 007h		;06b1   ; solo hay siete
	ret nc			;06b3
	ld (0c01fh),a		;06b4
	add a,a			;06b7
	add a,a			;06b8
	ld e,a			;06b9
	ld d,000h		;06ba
	ld hl,0070ah		;06bc   ; 0x070A Los siete tipos de letra: ancho, columnas y forma
	add hl,de			;06bf
	ld a,(hl)			;06c0
	ld (0c01eh),a		;06c1
	inc hl			;06c4
	ld d,a			;06c5
	ld a,(hl)			;06c6
	ld (0c029h),a		;06c7
	inc hl			;06ca
	ld a,(hl)			;06cb
	ld (0c028h),a		;06cc   ; 0xC028 lo deprisa que sale el texto
	inc hl			;06cf
	ld a,(hl)			;06d0
	ld (0c012h),a		;06d1
	xor a			;06d4
	ld (0c013h),a		;06d5
	ld a,(0c017h)		;06d8   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;06db
	inc c			;06dc
	di			;06dd
	xor a			;06de
	out (c),a		;06df
	ld a,091h		;06e1   ; R#17: por que registro se empieza
	out (c),a		;06e3
	inc c			;06e5
	inc c			;06e6
	ld hl,0f3dfh		;06e7   ; 0xF3DF copia de R#0
	ld a,(hl)			;06ea
	and 0f1h		;06eb
	bit 0,d		;06ed
	jr nz,pon_modo_8		;06ef   ; pon_modo_8: Las de 256 colores
	or 006h		;06f1   ; R0 = 06h: SCREEN 5
	jr pon_modo_pon		;06f3   ; pon_modo_pon: R#0, R#1 y R#2
pon_modo_8:		; Las de 256 colores
	or 00ah		;06f5   ; R0 = 0Ah: SCREEN 7
pon_modo_pon:		; R#0, R#1 y R#2
	ld (hl),a			;06f7
	out (c),a		;06f8   ; al VDP
	inc hl			;06fa
	ld a,(hl)			;06fb
	and 0e7h		;06fc   ; R1: sin los bits de texto ni de multicolor
	ld (hl),a			;06fe
	out (c),a		;06ff   ; al VDP
	inc hl			;0701
	ld a,01fh		;0702   ; R2: se ve la pagina 0
	ld (hl),a			;0704
	out (c),a		;0705
	jp borra_pantalla		;0707   ; borra_pantalla: A oscuras, y de negro

; ----------------------------------------------------------------------
; DATOS modos_datos: Los siete tipos de letra: ancho, columnas y forma
;   0x070a..0x0726  (28 bytes)
DATA_modos_datos:
	defb 009h,040h,009h,03fh	; 070a
	defb 019h,060h,00ch,03fh	; 070e
	defb 001h,080h,010h,03fh	; 0712
	defb 01bh,090h,00ch,026h	; 0716
	defb 000h,080h,010h,01fh	; 071a
	defb 01ch,048h,00ch,026h	; 071e
	defb 004h,060h,010h,026h	; 0722

; ======================================================================
; CODIGO 0x0726..0x07d2  (172 bytes)
; ======================================================================


funde:		; De una paleta a otra en dieciseis pasos
	xor a			;0726
	ld (007d2h),a		;0727   ; 0x07D2 Cuenta de errores, velocidad y pasos que quedan
	ld a,b			;072a
	ld (007d3h),a		;072b
	ld a,010h		;072e
	ld (007d4h),a		;0730
	push de			;0733
	ld de,007d5h		;0734   ; 0x07D5 El color que se ve
	call separa_colores		;0737   ; separa_colores: Rojo, azul y verde, cada uno en su byte
	pop hl			;073a
	ld de,00805h		;073b   ; 0x0805 Lo que se suma en cada paso
	call separa_colores		;073e   ; separa_colores: Rojo, azul y verde, cada uno en su byte
	ld hl,007d5h		;0741   ; 0x07D5 El color que se ve
	ld de,00805h		;0744   ; 0x0805 Lo que se suma en cada paso
	ld b,030h		;0747
funde_resta:		; La diferencia de cada color
	ld c,(hl)			;0749   ; color de ahora
	ld a,(de)			;074a   ; color de llegada
	sub c			;074b   ; la diferencia...
	rra			;074c   ; ...con su signo...
	sra a		;074d   ; ...partida por 16
	sra a		;074f
	sra a		;0751
	ld (de),a			;0753   ; cada paso sumara esto
	inc hl			;0754
	inc de			;0755
	djnz funde_resta		;0756   ; funde_resta: La diferencia de cada color
funde_espera:		; Lo despacio que se haya pedido
	call 0c04bh		;0758   ; residente_fundido: Y en cada paso de un fundido
	ld hl,007d2h		;075b   ; 0x07D2 Cuenta de errores, velocidad y pasos que quedan
	ld a,(hl)			;075e   ; cuenta de errores
	inc hl			;075f
	scf			;0760
	adc a,(hl)			;0761   ; la velocidad pedida, mas uno
	dec hl			;0762
	ld (hl),a			;0763
	jr c,funde_paso		;0764   ; al desbordar toca un paso
	ei			;0766
	halt			;0767
	jr funde_espera		;0768   ; funde_espera: Lo despacio que se haya pedido
funde_paso:		; Un paso
	ld hl,007d5h		;076a   ; 0x07D5 El color que se ve
	ld de,00805h		;076d   ; 0x0805 Lo que se suma en cada paso
	ld b,030h		;0770
funde_suma:		; Un color
	ld a,(de)			;0772   ; lo que suma cada componente
	add a,(hl)			;0773
	ld (hl),a			;0774   ; el color de este paso
	inc hl			;0775
	inc de			;0776
	djnz funde_suma		;0777   ; funde_suma: Un color
	ei			;0779
	halt			;077a
	di			;077b
	ld a,(0c017h)		;077c   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;077f
	inc c			;0780
	xor a			;0781   ; desde el color 0
	out (c),a		;0782
	ld a,090h		;0784   ; R#16: que color
	out (c),a		;0786
	inc c			;0788
	ld b,010h		;0789   ; dieciseis colores
	ld hl,007d5h		;078b   ; 0x07D5 El color que se ve
funde_pon:		; Al VDP
	ld a,(hl)			;078e   ; el rojo, en el nibble alto
	and 0f0h		;078f
	ld d,a			;0791
	inc hl			;0792
	ld a,(hl)			;0793   ; el azul...
	rrca			;0794
	rrca			;0795
	rrca			;0796
	rrca			;0797
	and 00fh		;0798   ; ...en el bajo
	or d			;079a
	out (c),a		;079b   ; primer byte del color
	inc hl			;079d
	ld a,(hl)			;079e   ; el verde
	rrca			;079f
	rrca			;07a0
	rrca			;07a1
	rrca			;07a2
	and 00fh		;07a3
	out (c),a		;07a5   ; segundo byte
	inc hl			;07a7
	djnz funde_pon		;07a8   ; funde_pon: Al VDP
	ei			;07aa
	ld hl,007d4h		;07ab
	dec (hl)			;07ae   ; quedan pasos, de 16?
	ret z			;07af
	jp funde_espera		;07b0   ; funde_espera: Lo despacio que se haya pedido
separa_colores:		; Rojo, azul y verde, cada uno en su byte
	ld b,010h		;07b3   ; dieciseis colores
separa_color:		; Uno
	ld a,(hl)			;07b5   ; rojo y azul van juntos en el primer byte
	ld c,a			;07b6
	and 0f0h		;07b7   ; el rojo se queda en el nibble alto: hay 4 bits de decimales
	ld (de),a			;07b9
	inc de			;07ba
	ld a,c			;07bb   ; y ahora el azul
	rrca			;07bc
	rrca			;07bd
	rrca			;07be
	rrca			;07bf
	and 0f0h		;07c0   ; al nibble alto tambien
	ld (de),a			;07c2
	inc de			;07c3
	inc hl			;07c4
	ld a,(hl)			;07c5   ; segundo byte: el verde
	rrca			;07c6
	rrca			;07c7
	rrca			;07c8
	rrca			;07c9
	and 0f0h		;07ca   ; al nibble alto
	ld (de),a			;07cc
	inc de			;07cd
	inc hl			;07ce
	djnz separa_color		;07cf   ; separa_color: Uno
	ret			;07d1

; ----------------------------------------------------------------------
; DATOS funde_cuentas: Cuenta de errores, velocidad y pasos que quedan
;   0x07d2..0x07d5  (3 bytes)
DATA_funde_cuentas:
	defb 000h	; 07d2
	defb 000h	; 07d3
	defb 000h	; 07d4

; ----------------------------------------------------------------------
; DATOS funde_color: El color que se ve: rojo, azul y verde de los 16, con
;   cuatro bits de decimales
;   0x07d5..0x0805  (48 bytes)
DATA_funde_color:
	defb 000h,000h,000h	; 07d5
	defb 000h,000h,000h	; 07d8
	defb 000h,000h,000h	; 07db
	defb 000h,000h,000h	; 07de
	defb 000h,000h,000h	; 07e1
	defb 000h,000h,000h	; 07e4
	defb 000h,000h,000h	; 07e7
	defb 000h,000h,000h	; 07ea
	defb 000h,000h,000h	; 07ed
	defb 000h,000h,000h	; 07f0
	defb 000h,000h,000h	; 07f3
	defb 000h,000h,000h	; 07f6
	defb 000h,000h,000h	; 07f9
	defb 000h,000h,000h	; 07fc
	defb 000h,000h,000h	; 07ff
	defb 000h,000h,000h	; 0802

; ----------------------------------------------------------------------
; DATOS funde_suma_datos: Lo que se suma en cada paso
;   0x0805..0x0835  (48 bytes)
DATA_funde_suma_datos:
	defb 000h,000h,000h	; 0805
	defb 000h,000h,000h	; 0808
	defb 000h,000h,000h	; 080b
	defb 000h,000h,000h	; 080e
	defb 000h,000h,000h	; 0811
	defb 000h,000h,000h	; 0814
	defb 000h,000h,000h	; 0817
	defb 000h,000h,000h	; 081a
	defb 000h,000h,000h	; 081d
	defb 000h,000h,000h	; 0820
	defb 000h,000h,000h	; 0823
	defb 000h,000h,000h	; 0826
	defb 000h,000h,000h	; 0829
	defb 000h,000h,000h	; 082c
	defb 000h,000h,000h	; 082f
	defb 000h,000h,000h	; 0832

; ======================================================================
; CODIGO 0x0835..0x088e  (89 bytes)
; ======================================================================


pon_letras:		; Las letras del sistema, y sin efectos
	ld hl,03050h		;0835
	ld (0c02ah),hl		;0838
	ld a,0c9h		;083b
	ld (0c045h),a		;083d
	ld (0c048h),a		;0840
	xor a			;0843
	ld (0c02ch),a		;0844
	ld (00584h),a		;0847   ; 0x0584 Cuando el renglon lleva letras altas
	ret			;084a
lee_marca_ds:		; El primer sector tiene que decir "DS #": un disco de la coleccion
	ld de,0c400h		;084b
	ld c,01ah		;084e   ; BDOS 1Ah
	call 0f37dh		;0850   ; el BDOS: el disco
	ld de,00000h		;0853   ; la primera lectura, en C400
	ld hl,00100h		;0856   ; BDOS 2Fh: leer un sector
	ld c,02fh		;0859   ; un sector: el 0
	call 0f37dh		;085b   ; el BDOS: el disco
	or a			;085e   ; fallo de disco?
	scf			;085f   ; con acarreo: no se ha leido
	ret nz			;0860
compara_marca:		; Las cuatro letras
	ld hl,0c403h		;0861   ; la etiqueta, tercer byte en adelante
	ld de,0088eh		;0864   ; lo que tiene que decir
	ld b,004h		;0867
compara_marca_0869:
	ld a,(de)			;0869
	cp (hl)			;086a   ; letra por letra
	jr nz,no_es_ds		;086b   ; no_es_ds: Otro disco
	inc hl			;086d
	inc de			;086e
	djnz compara_marca_0869		;086f
	ld a,(hl)			;0871   ; decenas del numero del disco
	sub 030h		;0872
	add a,a			;0874   ; por diez...
	ld b,a			;0875
	add a,a			;0876
	add a,a			;0877
	add a,b			;0878   ; ...a base de sumas
	inc hl			;0879
	add a,(hl)			;087a   ; mas las unidades
	sub 030h		;087b   ; menos el ASCII del cero
	ld c,a			;087d   ; C = que numero de la coleccion
	inc hl			;087e
	ld a,(hl)			;087f
	cp 02dh		;0880   ; detras, un guion
	jr nz,no_es_ds		;0882   ; no_es_ds: Otro disco
	inc hl			;0884
	ld a,(hl)			;0885   ; y cual de sus discos
	sub 030h		;0886
	ld b,a			;0888   ; B = disco
	ld a,c			;0889
	or a			;088a
	ret			;088b
no_es_ds:		; Otro disco
	xor a			;088c   ; A = 0: no es un disco de la coleccion
	ret			;088d

; ----------------------------------------------------------------------
; DATOS marca_ds: "DS #": lo que lleva la etiqueta de un disco de la coleccion
;   Disc Station
;   0x088e..0x0892  (4 bytes)
DATA_marca_ds:
	defb 044h,053h,020h,023h	; 088e

; ======================================================================
; CODIGO 0x0892..0x094a  (184 bytes)
; ======================================================================


espera_vdp:		; Hasta que acabe la copia
	call lee_estado		;0892   ; lee_estado: S#2
	and 001h		;0895
	jr nz,espera_vdp		;0897   ; espera_vdp: Hasta que acabe la copia
	ret			;0899
lee_estado:		; S#2
	di			;089a
	ld a,(0c017h)		;089b   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;089e
	inc c			;089f
	ld a,002h		;08a0
	out (c),a		;08a2
	ld a,08fh		;08a4   ; R#15: que estado se lee
	out (c),a		;08a6
	call espera_un_poco		;08a8   ; espera_un_poco: Solo pierde tiempo
	in a,(c)		;08ab
	call espera_un_poco		;08ad   ; espera_un_poco: Solo pierde tiempo
	ld b,000h		;08b0
	out (c),b		;08b2
	ld b,08fh		;08b4
	out (c),b		;08b6
	ei			;08b8
espera_un_poco:		; Solo pierde tiempo
	ret			;08b9
manda_dibujo:		; Lo pintado en la memoria, a la pantalla, punto a punto
	ld a,(0c01eh)		;08ba
	bit 1,a		;08bd
	jr z,manda_dibujo_08C8		;08bf
	call a_ocho_puntos		;08c1   ; letras de 6 puntos: hay que juntarlas
	ld b,018h		;08c4   ; 24 puntos de ancho
	jr manda_dibujo_08D2		;08c6
manda_dibujo_08C8:
	bit 2,a		;08c8
	jr nz,manda_dibujo_08D0		;08ca
	ld b,010h		;08cc   ; 16
	jr manda_dibujo_08D2		;08ce
manda_dibujo_08D0:
	ld b,00ch		;08d0   ; 12
manda_dibujo_08D2:
	ld a,(0c029h)		;08d2
	ld l,a			;08d5
	ld h,0ffh		;08d6   ; L bytes que mandar
manda_dibujo_08D8:
	push hl			;08d8
	push bc			;08d9
	call espera_vdp		;08da   ; espera_vdp: Hasta que acabe la copia
	pop bc			;08dd
	di			;08de
	ld a,(0c017h)		;08df   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;08e2
	inc c			;08e3
	ld a,024h		;08e4   ; registro 36 y siguientes
	out (c),a		;08e6
	ld a,091h		;08e8   ; R#17: por que registro se empieza
	out (c),a		;08ea
	inc c			;08ec
	inc c			;08ed
	ld l,e			;08ee   ; la X por dos
	ld h,000h		;08ef
	add hl,hl			;08f1
	out (c),l		;08f2   ; X
	out (c),h		;08f4
	out (c),d		;08f6   ; Y
	xor a			;08f8
	out (c),a		;08f9
	out (c),b		;08fb   ; ancho
	out (c),a		;08fd
	pop hl			;08ff
	push hl			;0900
	ld a,h			;0901   ; H = 0 si es una letra de 8 lineas
	or a			;0902
	jr nz,manda_dibujo_0909		;0903
	ld a,008h		;0905   ; 8 lineas
	jr manda_dibujo_091E		;0907
manda_dibujo_0909:
	ld a,(0c01eh)		;0909
	bit 3,a		;090c
	jr nz,manda_dibujo_0914		;090e
	ld a,010h		;0910   ; 16 lineas
	jr manda_dibujo_091E		;0912
manda_dibujo_0914:
	bit 4,a		;0914
	jr nz,manda_dibujo_091C		;0916
	ld a,008h		;0918   ; 8 lineas
	jr manda_dibujo_091E		;091a
manda_dibujo_091C:
	ld a,00ch		;091c   ; 12 lineas
manda_dibujo_091E:
	out (c),a		;091e   ; alto
	xor a			;0920
	out (c),a		;0921
	ld hl,01353h		;0923   ; el dibujo ya coloreado
	ld d,(hl)			;0926
	inc hl			;0927
	out (c),d		;0928   ; el primer byte va con la orden
	out (c),a		;092a
	ld a,0f0h		;092c   ; HMMC
	out (c),a		;092e
	ld a,(0c016h)		;0930   ; 0xC016 el puerto de leer del VDP
	ld c,a			;0933
	inc c			;0934
	ld a,0ach		;0935   ; registro 44, sin avanzar
	out (c),a		;0937
	ld a,091h		;0939   ; R#17: por que registro se empieza
	out (c),a		;093b
	inc c			;093d
	inc c			;093e
	pop de			;093f
	ld b,e			;0940
	dec b			;0941   ; ese primero ya fue
	ei			;0942
manda_dibujo_0943:
	ld a,(hl)			;0943
	out (c),a		;0944   ; el resto, uno a uno
	inc hl			;0946
	djnz manda_dibujo_0943		;0947
	ret			;0949

; ----------------------------------------------------------------------
; DATOS dos_puntos: Dos puntos de la letra, en un byte de pantalla
;   0x094a..0x094e  (4 bytes)
DATA_dos_puntos:
	defb 000h,00fh,0f0h,0ffh	; 094a

; ----------------------------------------------------------------------
; DATOS pon_bios_vuelta: La vuelta de poner la BIOS: repone la pila
;   0x094e..0x0957  (9 bytes)
DATA_pon_bios_vuelta:
	defb 0edh,07bh,021h,0c0h,0afh,032h,020h,0c0h,0c9h	; 094e  .{!..2 ..

; ======================================================================
; CODIGO 0x0957..0x0b79  (546 bytes)
; ======================================================================


pon_bios:		; La BIOS, en la pagina 0
	di			;0957   ; Sin interrupciones mientras se cambia
	ld a,001h		;0958   ; Se apunta que la BIOS esta puesta
	ld (0c020h),a		;095a   ; 0xC020 si la BIOS esta puesta
	ld a,(0fcc1h)		;095d   ; ¿La ranura de la BIOS esta dividida?
	ld b,a			;0960   ; EXPTBL de la ranura 0: donde esta la BIOS
	and 003h		;0961   ; su ranura primaria
	ld e,a			;0963
	ld d,000h		;0964
	ld hl,0fcc1h		;0966   ; La tabla de ranuras divididas
	add hl,de			;0969
	ld c,0a8h		;096a   ; El registro de ranuras, en el puerto 0xA8
	in a,(c)		;096c   ; que hay puesto ahora
	ld d,a			;096e
	and 003h		;096f   ; la primaria de la pagina 0
	cp e			;0971   ; ¿Ya estaba puesta?
	jr z,pon_bios_secundaria		;0972   ; pon_bios_secundaria: Solo cambia la subranura
	bit 7,(hl)		;0974   ; esta dividida la ranura de la BIOS?
	jr z,pon_bios_primaria		;0976   ; pon_bios_primaria: Y su ranura primaria
	inc hl			;0978
	inc hl			;0979
	inc hl			;097a
	inc hl			;097b
	rrc e		;097c   ; la primaria, a los bits de la pagina 3
	rrc e		;097e   ; La ranura, en los dos bits de la pagina 3
	ld a,d			;0980
	and 03fh		;0981   ; Se cambia solo la pagina 3
	or e			;0983
	ld e,a			;0984
	ld a,(hl)			;0985
	out (c),e		;0986   ; se pone un momento en la pagina 3
	and 0fch		;0988   ; subranura de la pagina 0...
	ld e,a			;098a
	ld a,b			;098b
	rrca			;098c   ; Los bits de la subranura
	rrca			;098d
	and 003h		;098e
	or e			;0990   ; ...la de la BIOS
	ld (0ffffh),a		;0991   ; La subranura, para la pagina 0
	out (c),d		;0994   ; y la pagina 3 vuelve a ser la RAM
	ld (hl),a			;0996   ; apuntado en SLTTBL
pon_bios_primaria:		; Y su ranura primaria
	ld a,b			;0997
	and 003h		;0998   ; Solo la pagina 0
	ld e,a			;099a
	ld a,d			;099b
	and 0fch		;099c   ; solo cambia la pagina 0
	or e			;099e   ; Se junta con lo de las otras paginas
	jp 0c17eh		;099f   ; lo hace el residente: esta pagina desaparece
pon_bios_secundaria:		; Solo cambia la subranura
	ld a,b			;09a2   ; la subranura de la BIOS
	rrca			;09a3
	rrca			;09a4
	and 003h		;09a5   ; La subranura
	ld b,a			;09a7
	inc hl			;09a8
	inc hl			;09a9
	inc hl			;09aa
	inc hl			;09ab
	ld e,(hl)			;09ac   ; SLTTBL: lo puesto ahora
	ld a,e			;09ad
	and 003h		;09ae   ; la de la pagina 0
	cp b			;09b0   ; ya esta: nada que hacer
	ret z			;09b1   ; No esta dividida: ya esta
	ld a,e			;09b2
	and 0fch		;09b3   ; solo la pagina 0
	or b			;09b5   ; Y se pone
	jp 0c181h		;09b6   ; tambien desde el residente
mandos_a_numero:		; Los mandos, en un numero del 1 al 9
	call 0c1a4h		;09b9   ; lee_mandos: El teclado y los dos mandos
	ld hl,0c024h		;09bc   ; 0xC024 las teclas y los botones, sin apretar a 1
	ld c,(hl)			;09bf
	ld a,004h		;09c0
	bit 0,c		;09c2   ; arriba
	jr nz,mandos_abajo		;09c4   ; mandos_abajo: Sigue
	inc a			;09c6
mandos_abajo:		; Sigue
	bit 1,c		;09c7   ; abajo
	jr nz,mandos_izquierda		;09c9   ; mandos_izquierda: Sigue
	dec a			;09cb
mandos_izquierda:		; Sigue
	bit 2,c		;09cc
	jr nz,mandos_derecha		;09ce   ; mandos_derecha: Sigue
	sub 003h		;09d0
mandos_derecha:		; Sigue
	bit 3,c		;09d2
	jr nz,mandos_pon		;09d4   ; mandos_pon: Lo apunta
	add a,003h		;09d6
mandos_pon:		; Lo apunta
	ld (0c025h),a		;09d8   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	ei			;09db
	ret			;09dc
repite:		; La direccion se repite cada cuatro cuadros
	ld a,(0c025h)		;09dd   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	ld hl,0c026h		;09e0
	cp (hl)			;09e3
	jp z,repite_espera		;09e4   ; repite_espera: Aun no toca
	ld (hl),a			;09e7
	ld a,010h		;09e8
	ld (0c027h),a		;09ea
	ret			;09ed
repite_espera:		; Aun no toca
	ld hl,0c027h		;09ee
	dec (hl)			;09f1
	jp z,repite_ya		;09f2   ; repite_ya: Toca
	ld a,004h		;09f5
	ld (0c025h),a		;09f7   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	ret			;09fa
repite_ya:		; Toca
	ld (hl),004h		;09fb
	ret			;09fd
apaga:		; Pantalla a oscuras
	ld a,(0f3e0h)		;09fe   ; 0xF3E0 copia de R#1
	and 0bfh		;0a01
	ld c,a			;0a03
	ld b,001h		;0a04
	jp pon_registro		;0a06   ; pon_registro: El registro B del VDP, y su copia
enciende:		; Pantalla encendida
	ld a,(0f3e0h)		;0a09   ; 0xF3E0 copia de R#1
	or 040h		;0a0c
	ld c,a			;0a0e
	ld b,001h		;0a0f
pon_registro:		; El registro B del VDP, y su copia
	ld a,(0c017h)		;0a11   ; 0xC017 el puerto de escribir en el VDP
	push hl			;0a14
	push de			;0a15
	ld d,c			;0a16
	ld c,a			;0a17
	inc c			;0a18
	out (c),d		;0a19
	ld a,b			;0a1b
	ld e,a			;0a1c
	or 080h		;0a1d
	out (c),a		;0a1f
	ld a,e			;0a21
	cp 008h		;0a22
	jr nc,pon_registro_alto		;0a24   ; pon_registro_alto: Del 8 en adelante la copia esta en otro sitio
	ld hl,0f3dfh		;0a26   ; 0xF3DF copia de R#0
	jr pon_registro_copia		;0a29   ; pon_registro_copia: La guarda
pon_registro_alto:		; Del 8 en adelante la copia esta en otro sitio
	ld hl,0ffdfh		;0a2b
pon_registro_copia:		; La guarda
	ld a,d			;0a2e   ; donde se guarda lo que hay en cada registro
	ld d,000h		;0a2f
	add hl,de			;0a31
	ld (hl),a			;0a32
	pop de			;0a33
	pop hl			;0a34
	ret			;0a35
a_ocho_puntos:		; Pasa lo pintado a ocho puntos por byte
	push de			;0a36   ; DE es la posicion y hace falta luego
	ld hl,01353h		;0a37
	exx			;0a3a
	ld b,00ch		;0a3b   ; doce filas
a_ocho_puntos_fila:		; Una fila
	exx			;0a3d
	ld bc,00c00h		;0a3e   ; doce bytes por fila; C = lo que sobra del anterior
a_ocho_puntos_byte:		; Un byte
	ld e,(hl)			;0a41   ; cuatro bits que vienen de la izquierda
	ld a,e			;0a42
	ld d,000h		;0a43
	rrca			;0a45   ; medio byte pasa al siguiente
	rr d		;0a46
	rrca			;0a48
	rr d		;0a49
	rrca			;0a4b
	rr d		;0a4c
	rrca			;0a4e
	rr d		;0a4f
	and 00fh		;0a51   ; lo que queda en este
	or e			;0a53   ; dos juntos: el punto se hace mas ancho
	or c			;0a54   ; con lo que sobro del de antes
	ld (hl),a			;0a55
	inc hl			;0a56
	ld c,d			;0a57   ; y lo que sobra de este
	djnz a_ocho_puntos_byte		;0a58   ; a_ocho_puntos_byte: Un byte
	exx			;0a5a
	djnz a_ocho_puntos_fila		;0a5b   ; a_ocho_puntos_fila: Una fila
	pop de			;0a5d
	ret			;0a5e
yjk_a_256:		; Un dibujo de YJK, para un MSX2 que no lo ensenia
	di			;0a5f
	ld a,(0c017h)		;0a60   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;0a63
	inc c			;0a64
	ld a,001h		;0a65   ; registro de estado 1...
	out (c),a		;0a67
	ld a,08fh		;0a69   ; R#15: que estado se lee
	out (c),a		;0a6b
	nop			;0a6d
	in a,(c)		;0a6e   ; ...que lleva el numero de chip
	nop			;0a70
	ld b,000h		;0a71
	out (c),b		;0a73   ; vuelve al registro de estado 0
	ld b,08fh		;0a75
	out (c),b		;0a77
	ei			;0a79
	and 03eh		;0a7a   ; los cinco bits del chip
	cp 004h		;0a7c   ; 2 = V9958, el del MSX2+
	ret z			;0a7e   ; ese ya ensena YJK: no se toca
	ld de,03500h		;0a7f
	ld hl,00000h		;0a82
	dec c			;0a85
yjk_cuatro:		; Cuatro puntos, que comparten color
	push de			;0a86
	push hl			;0a87
	call vram_lee		;0a88   ; vram_lee: Prepara el VDP para leer de HL
	dec c			;0a8b
	ld hl,00b79h		;0a8c   ; 0x0B79 Los cuatro bytes que se estan pasando
	ld b,004h		;0a8f   ; cuatro bytes: cuatro puntos con un solo color
	inir		;0a91
	pop hl			;0a93
	push hl			;0a94
	call vram_escribe		;0a95   ; se escribe encima de donde se leyo
	call yjk_color		;0a98   ; yjk_color: Saca J y K
	pop hl			;0a9b
	ld de,00004h		;0a9c   ; el grupo siguiente
	add hl,de			;0a9f
	pop de			;0aa0
	dec de			;0aa1   ; quedan?
	ld a,d			;0aa2
	or e			;0aa3
	jr nz,yjk_cuatro		;0aa4   ; yjk_cuatro: Cuatro puntos, que comparten color
	ret			;0aa6
yjk_color:		; Saca J y K
	ld hl,00b79h		;0aa7   ; 0x0B79 Los cuatro bytes que se estan pasando
	push hl			;0aaa
	ld a,(hl)			;0aab
	and 007h		;0aac   ; los tres bits de abajo de K
	ld b,a			;0aae
	inc hl			;0aaf
	ld a,(hl)			;0ab0
	rla			;0ab1   ; tres a la izquierda
	rla			;0ab2
	rla			;0ab3
	and 038h		;0ab4
	or b			;0ab6   ; K, de 6 bits
	bit 5,a		;0ab7   ; el bit 5 es el signo
	jr z,yjk_color_k		;0ab9   ; yjk_color_k: Con su signo
	or 0c0h		;0abb   ; negativo: se extiende a 8 bits
yjk_color_k:		; Con su signo
	ld c,a			;0abd   ; C = K
	inc hl			;0abe
	ld a,(hl)			;0abf
	and 007h		;0ac0   ; ahora J, del tercer byte...
	ld b,a			;0ac2
	inc hl			;0ac3
	ld a,(hl)			;0ac4
	rla			;0ac5
	rla			;0ac6
	rla			;0ac7
	and 038h		;0ac8   ; ...y del cuarto
	or b			;0aca   ; J, de 6 bits
	bit 5,a		;0acb   ; y su signo
	jr z,yjk_verde		;0acd   ; yjk_verde: Y de los dos, el azul
	or 0c0h		;0acf
yjk_verde:		; Y de los dos, el azul
	ld b,a			;0ad1   ; B = J
	ld e,c			;0ad2
	sra e		;0ad3   ; K partido por 4
	sra e		;0ad5
	ld a,b			;0ad7
	sra a		;0ad8   ; J partido por 2
	add a,e			;0ada
	neg		;0adb   ; el azul resta los dos
	ld e,a			;0add
	pop hl			;0ade
	exx			;0adf
	ld b,004h		;0ae0   ; los cuatro puntos del grupo
	ld a,(0c017h)		;0ae2   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;0ae5
yjk_punto:		; Un punto
	exx			;0ae6
	ld a,(hl)			;0ae7   ; el brillo de este punto...
	inc hl			;0ae8
	rrca			;0ae9
	rrca			;0aea
	rrca			;0aeb
	and 01fh		;0aec   ; ...en los cinco bits de arriba
	ld d,a			;0aee
	rrca			;0aef   ; un cuarto del brillo
	rrca			;0af0
	and 007h		;0af1
	add a,d			;0af3   ; azul = 5/4 del brillo...
	add a,e			;0af4   ; ...menos J/2 y K/4
	jp p,yjk_punto_0AFF		;0af5
	cp 020h		;0af8   ; negativo: sin signo siempre pasa de 32
	jr c,yjk_punto_0B05		;0afa
	xor a			;0afc   ; por debajo de cero: cero
	jr yjk_punto_0B05		;0afd
yjk_punto_0AFF:
	cp 020h		;0aff
	jr c,yjk_punto_0B05		;0b01
	ld a,01fh		;0b03   ; por encima de 31: 31
yjk_punto_0B05:
	rrca			;0b05
	rrca			;0b06
	rrca			;0b07
	and 003h		;0b08   ; del azul caben dos bits
	exx			;0b0a
	ld d,a			;0b0b
	exx			;0b0c
	ld a,d			;0b0d
	add a,b			;0b0e   ; rojo = brillo + J
	jp p,yjk_punto_0B19		;0b0f   ; positivo o negativo segun el rango
	cp 020h		;0b12
	jr c,yjk_punto_0B1F		;0b14
	xor a			;0b16   ; se queda en cero
	jr yjk_punto_0B1F		;0b17
yjk_punto_0B19:
	cp 020h		;0b19   ; cabe en cinco bits?
	jr c,yjk_punto_0B1F		;0b1b
	ld a,01fh		;0b1d   ; o en 31
yjk_punto_0B1F:
	and 01ch		;0b1f   ; tres bits de rojo, ya en su sitio
	exx			;0b21
	or d			;0b22   ; junto al azul
	ld d,a			;0b23
	exx			;0b24
	ld a,d			;0b25
	add a,c			;0b26   ; verde = brillo + K
	jp p,yjk_punto_0B31		;0b27
	cp 020h		;0b2a
	jr c,yjk_punto_0B37		;0b2c
	xor a			;0b2e   ; en cero
	jr yjk_punto_0B37		;0b2f
yjk_punto_0B31:
	cp 020h		;0b31
	jr c,yjk_punto_0B37		;0b33
	ld a,01fh		;0b35   ; o en 31
yjk_punto_0B37:
	add a,a			;0b37   ; al sitio del verde...
	add a,a			;0b38
	add a,a			;0b39
	and 0e0h		;0b3a   ; ...los tres bits de arriba
	exx			;0b3c
	or d			;0b3d
	out (c),a		;0b3e   ; el punto en SCREEN 8, donde estaba el YJK
	djnz yjk_punto		;0b40   ; yjk_punto: Un punto
	ret			;0b42
vram_escribe:		; Prepara el VDP para escribir en HL
	di			;0b43
	ld a,(0c017h)		;0b44   ; el puerto del VDP
	ld c,a			;0b47
	inc c			;0b48
	ld a,h			;0b49   ; los dos bits altos, a R#14
	rlca			;0b4a   ; los dos bits de arriba de la direccion...
	rlca			;0b4b
	and 003h		;0b4c
	out (c),a		;0b4e   ; ...van al registro 14
	ld a,08eh		;0b50   ; R#14: los bits altos de la direccion
	out (c),a		;0b52
	out (c),l		;0b54   ; direccion baja
	ld a,h			;0b56
	and 03fh		;0b57   ; la alta, seis bits...
	or 040h		;0b59   ; ...con el bit 6: escribir
	out (c),a		;0b5b
	ei			;0b5d
	ret			;0b5e
vram_lee:		; Prepara el VDP para leer de HL
	di			;0b5f
	ld a,(0c016h)		;0b60   ; el puerto de leer
	ld c,a			;0b63
	inc c			;0b64
	ld a,h			;0b65
	rlca			;0b66   ; los dos bits de arriba
	rlca			;0b67
	and 003h		;0b68
	out (c),a		;0b6a
	ld a,08eh		;0b6c   ; R#14: los bits altos de la direccion
	out (c),a		;0b6e
	out (c),l		;0b70   ; direccion baja
	ld a,h			;0b72
	and 03fh		;0b73   ; sin el bit 6: leer
	out (c),a		;0b75
	ei			;0b77
	ret			;0b78

; ----------------------------------------------------------------------
; DATOS yjk_grupo: Los cuatro bytes que se estan pasando
;   0x0b79..0x0b7d  (4 bytes)
DATA_yjk_grupo:
	defb 000h,000h,000h,000h	; 0b79

; ======================================================================
; CODIGO 0x0b7d..0x0dba  (573 bytes)
; ======================================================================


al_basic:		; Deja la pantalla y vuelve al BASIC
	call prepara_pantalla		;0b7d   ; prepara_pantalla: Letras, pantalla y colores del sistema
	di			;0b80
	call quita_musica		;0b81   ; quita_musica: Repone la interrupcion que habia
	ld hl,0f340h		;0b84
	ld (hl),h			;0b87
	ld a,0c3h		;0b88
	ld (00000h),a		;0b8a
	ld sp,0d000h		;0b8d
	ld hl,04000h		;0b90
	ld a,(0f348h)		;0b93
	call 00024h		;0b96   ; BIOS ENASLT - Switches to specified slot and page definitively | BIOS ENASLT - Switches to specified slot and page definitively
	jp 04022h		;0b99   ; enciende_sistema: Prepara la memoria y los chips, y al juego del modulo 4
quita_musica:		; Repone la interrupcion que habia
	ld hl,0c70dh		;0b9c
	ld de,0fd9fh		;0b9f   ; diez bytes: los dos ganchos
	ld bc,00005h		;0ba2
	ldir		;0ba5   ; Diez bytes: los dos ganchos
	ret			;0ba7
kanji:		; Un kanji de la ROM: de su codigo, su direccion
	push hl			;0ba8
	ld a,d			;0ba9
	cp 081h		;0baa   ; es codigo Shift-JIS o JIS?
	jr c,kanji_direccion		;0bac   ; kanji_direccion: Por donde pedirlo
	cp 0a0h		;0bae   ; primera mitad del juego de letras?
	jr nc,kanji_0BB8		;0bb0
	sub 071h		;0bb2   ; dos filas JIS por cada primer byte
	add a,a			;0bb4
	inc a			;0bb5
	jr kanji_0BBC		;0bb6
kanji_0BB8:
	sub 0b1h		;0bb8   ; segunda mitad: E0h en adelante
	add a,a			;0bba
	inc a			;0bbb
kanji_0BBC:
	ld d,a			;0bbc
	ld a,e			;0bbd
	cp 09fh		;0bbe   ; el segundo byte dice cual de las dos
	jr c,kanji_0BC8		;0bc0
	inc d			;0bc2   ; la fila par
	sub 07eh		;0bc3
	ld e,a			;0bc5
	jr kanji_direccion		;0bc6   ; kanji_direccion: Por donde pedirlo
kanji_0BC8:
	sub 01fh		;0bc8   ; la impar
	ld e,a			;0bca
	cp 061h		;0bcb   ; el 7Fh no se usa en Shift-JIS
	jr c,kanji_direccion		;0bcd   ; kanji_direccion: Por donde pedirlo
	dec e			;0bcf   ; se salta
kanji_direccion:		; Por donde pedirlo
	ld hl,0dfe0h		;0bd0   ; resta 2020h: fila y columna desde cero
	add hl,de			;0bd3
	ex de,hl			;0bd4
	ld a,d			;0bd5
	add a,a			;0bd6   ; fila por 3...
	add a,d			;0bd7
	ld l,a			;0bd8
	ld h,000h		;0bd9
	add hl,hl			;0bdb   ; ...por 32: 96 letras cada una
	add hl,hl			;0bdc
	add hl,hl			;0bdd
	add hl,hl			;0bde
	add hl,hl			;0bdf
	ld a,d			;0be0
	ld d,000h		;0be1
	add hl,de			;0be3   ; mas la columna
	cp 00fh		;0be4   ; de la 15 en adelante empiezan los kanji
	jr c,kanji_direccion_0BEC		;0be6
	ld de,0fe00h		;0be8   ; y en el chip hay un hueco menos: 0x200 atras
	add hl,de			;0beb
kanji_direccion_0BEC:
	ld a,l			;0bec
	rlca			;0bed   ; por 4: seis bits en cada puerto
	rl h		;0bee
	rlca			;0bf0
	rl h		;0bf1
	ex de,hl			;0bf3
	ld a,e			;0bf4
	out (0d8h),a		;0bf5   ; direccion baja
	ld a,d			;0bf7
	out (0d9h),a		;0bf8   ; y alta: el chip ya sabe que letra
	ld hl,01353h		;0bfa
	exx			;0bfd
	ld a,(0c011h)		;0bfe   ; 0xC011 el color del texto
	ld c,a			;0c01   ; el color
	ld b,002h		;0c02   ; dos mitades: arriba y abajo
	ld a,(0c01eh)		;0c04
	bit 1,a		;0c07
	jp nz,kanji_direccion_0D03		;0c09
	bit 2,a		;0c0c
	jp nz,kanji_direccion_0C82		;0c0e
	bit 3,a		;0c11
	jp z,kanji_direccion_0C29		;0c13
	bit 4,a		;0c16
	jp z,kanji_direccion_0C22		;0c18
	ld d,012h		;0c1b   ; D dice que filas se juntan con la siguiente
	ld a,006h		;0c1d   ; 6 filas por mitad: 16 lineas caben en 12
	jp kanji_direccion_0C2D		;0c1f
kanji_direccion_0C22:
	ld d,00fh		;0c22   ; cuatro parejas de filas
	ld a,004h		;0c24   ; 4 filas por mitad: 16 en 8
	jp kanji_direccion_0C2D		;0c26
kanji_direccion_0C29:
	ld d,000h		;0c29   ; sin juntar filas
	ld a,008h		;0c2b   ; 16 lineas
kanji_direccion_0C2D:
	ld (00dbah),a		;0c2d   ; 0x0DBA Filas de la letra y los dos saltos entre cuartos
	push de			;0c30
	ld e,a			;0c31   ; cuantas filas
	ld d,000h		;0c32
	ld l,e			;0c34
	ld h,d			;0c35
	dec hl			;0c36
	add hl,hl			;0c37   ; por 8 bytes de fila
	add hl,hl			;0c38
	add hl,hl			;0c39
	ld (00dbdh),hl		;0c3a   ; para volver arriba, a la mitad derecha
	xor a			;0c3d
	ld h,a			;0c3e
	ld l,a			;0c3f
	sbc hl,de		;0c40   ; y para saltar a la mitad de abajo
	add hl,hl			;0c42
	inc hl			;0c43
	add hl,hl			;0c44
	add hl,hl			;0c45
	ld (00dbbh),hl		;0c46
	pop de			;0c49
kanji_direccion_0C4A:
	exx			;0c4a
	ld e,002h		;0c4b   ; dos cuartos: izquierda y derecha
kanji_direccion_0C4D:
	exx			;0c4d
	ld e,d			;0c4e   ; que filas van juntas
	exx			;0c4f
	ld a,(00dbah)		;0c50   ; 0x0DBA Filas de la letra y los dos saltos entre cuartos
	ld d,a			;0c53
kanji_direccion_0C54:
	ld b,004h		;0c54   ; cuatro bytes: ocho puntos
	in a,(0d9h)		;0c56   ; una fila de la letra
	exx			;0c58
	rrc e		;0c59   ; esta se junta?
	exx			;0c5b
	jr nc,kanji_direccion_0C62		;0c5c
	ld c,a			;0c5e
	in a,(0d9h)		;0c5f   ; la siguiente encima
	or c			;0c61
kanji_direccion_0C62:
	call puntos_kanji		;0c62   ; a puntos de color
	ld bc,00004h		;0c65
	add hl,bc			;0c68   ; salta la otra mitad de la fila
	dec d			;0c69
	jp nz,kanji_direccion_0C54		;0c6a
	ld bc,(00dbbh)		;0c6d
	add hl,bc			;0c71   ; al cuarto de la derecha
	dec e			;0c72
	jp nz,kanji_direccion_0C4D		;0c73
	ld bc,(00dbdh)		;0c76
	add hl,bc			;0c7a   ; a la mitad de abajo
	exx			;0c7b
	djnz kanji_direccion_0C4A		;0c7c
	pop de			;0c7e
	jp manda_dibujo		;0c7f   ; y a la pantalla
kanji_direccion_0C82:
	bit 3,a		;0c82
	jp z,kanji_direccion_0C9A		;0c84
	bit 4,a		;0c87
	jp z,kanji_direccion_0C93		;0c89
	ld d,012h		;0c8c
	ld a,006h		;0c8e   ; 12 lineas
	jp kanji_direccion_0C9E		;0c90
kanji_direccion_0C93:
	ld d,00fh		;0c93
	ld a,004h		;0c95   ; 8 lineas
	jp kanji_direccion_0C9E		;0c97
kanji_direccion_0C9A:
	ld d,000h		;0c9a   ; ninguna fila junta con otra
	ld a,008h		;0c9c   ; las 16 lineas
kanji_direccion_0C9E:
	ld (00dbah),a		;0c9e   ; 0x0DBA Filas de la letra y los dos saltos entre cuartos
	push de			;0ca1
	ld e,a			;0ca2   ; cuantas filas por mitad
	ld d,000h		;0ca3
	ld l,e			;0ca5
	ld h,d			;0ca6
	dec hl			;0ca7
	add hl,hl			;0ca8   ; por 6 bytes de fila
	add hl,de			;0ca9
	dec hl			;0caa
	add hl,hl			;0cab
	ld (00dbdh),hl		;0cac
	xor a			;0caf
	ld h,a			;0cb0
	ld l,a			;0cb1
	sbc hl,de		;0cb2   ; en negativo, para volver atras
	add hl,hl			;0cb4
	or a			;0cb5
	sbc hl,de		;0cb6
	inc hl			;0cb8
	add hl,hl			;0cb9
	inc hl			;0cba
	ld (00dbbh),hl		;0cbb
	pop de			;0cbe
kanji_direccion_0CBF:
	exx			;0cbf
	ld e,002h		;0cc0   ; izquierda y derecha
kanji_direccion_0CC2:
	exx			;0cc2
	ld e,d			;0cc3
	exx			;0cc4
	ld a,(00dbah)		;0cc5   ; 0x0DBA Filas de la letra y los dos saltos entre cuartos
	ld d,a			;0cc8
kanji_direccion_0CC9:
	in a,(0d9h)		;0cc9   ; una fila de la letra
	exx			;0ccb
	rrc e		;0ccc   ; esta se junta?
	exx			;0cce
	jr nc,kanji_direccion_0CD5		;0ccf
	ld c,a			;0cd1
	in a,(0d9h)		;0cd2
	or c			;0cd4   ; con la siguiente encima
kanji_direccion_0CD5:
	exx			;0cd5
	push bc			;0cd6
	ld l,a			;0cd7
	ld h,000h		;0cd8
	ld bc,00fa1h		;0cda
	add hl,bc			;0cdd   ; tabla: 8 puntos en 6
	ld a,(hl)			;0cde
	pop bc			;0cdf
	exx			;0ce0
	ld b,003h		;0ce1   ; tres bytes: seis puntos
	call puntos_kanji		;0ce3   ; puntos_kanji: Un byte de la ROM, a puntos de color
	ld bc,00003h		;0ce6
	add hl,bc			;0ce9   ; salta la otra mitad de la fila
	dec d			;0cea
	jp nz,kanji_direccion_0CC9		;0ceb
	ld bc,(00dbbh)		;0cee
	add hl,bc			;0cf2   ; al cuarto de la derecha
	dec e			;0cf3
	jp nz,kanji_direccion_0CC2		;0cf4
	ld bc,(00dbdh)		;0cf7
	add hl,bc			;0cfb   ; a la mitad de abajo
	exx			;0cfc
	djnz kanji_direccion_0CBF		;0cfd
	pop de			;0cff
	jp manda_dibujo		;0d00   ; manda_dibujo: Lo pintado en la memoria, a la pantalla, punto a punto
kanji_direccion_0D03:
	bit 3,a		;0d03
	jp z,kanji_direccion_0D1B		;0d05
	bit 4,a		;0d08
	jp z,kanji_direccion_0D14		;0d0a
	ld d,012h		;0d0d
	ld a,006h		;0d0f   ; 12 lineas
	jp kanji_direccion_0D1F		;0d11
kanji_direccion_0D14:
	ld d,00fh		;0d14
	ld a,004h		;0d16   ; 8 lineas
	jp kanji_direccion_0D1F		;0d18
kanji_direccion_0D1B:
	ld d,000h		;0d1b
	ld a,008h		;0d1d   ; 16 lineas
kanji_direccion_0D1F:
	ld (00dbah),a		;0d1f   ; 0x0DBA Filas de la letra y los dos saltos entre cuartos
	dec a			;0d22   ; aqui las filas van de 12 bytes
	push de			;0d23
	ld e,a			;0d24   ; cuantas
	ld d,000h		;0d25
	ld l,e			;0d27
	ld h,d			;0d28
	add hl,hl			;0d29
	add hl,de			;0d2a   ; por 12
	add hl,hl			;0d2b
	add hl,hl			;0d2c
	ld (00dbdh),hl		;0d2d
	inc e			;0d30
	xor a			;0d31
	ld h,a			;0d32
	ld l,a			;0d33
	sbc hl,de		;0d34   ; en negativo
	add hl,hl			;0d36
	inc hl			;0d37
	ld e,l			;0d38
	ld d,h			;0d39
	add hl,hl			;0d3a
	add hl,de			;0d3b   ; por seis
	add hl,hl			;0d3c
	ld (00dbbh),hl		;0d3d
	pop de			;0d40
kanji_direccion_0D41:
	exx			;0d41
	ld e,002h		;0d42
kanji_direccion_0D44:
	exx			;0d44
	ld e,d			;0d45
	exx			;0d46
	ld a,(00dbah)		;0d47   ; 0x0DBA Filas de la letra y los dos saltos entre cuartos
	ld d,a			;0d4a
kanji_direccion_0D4B:
	in a,(0d9h)		;0d4b   ; una fila de la letra
	exx			;0d4d
	rrc e		;0d4e   ; esta se junta?
	exx			;0d50
	jr nc,kanji_direccion_0D57		;0d51
	ld c,a			;0d53
	in a,(0d9h)		;0d54
	or c			;0d56   ; con la siguiente encima
kanji_direccion_0D57:
	exx			;0d57
	push af			;0d58
	push bc			;0d59
	rrca			;0d5a   ; los cuatro puntos de la izquierda
	rrca			;0d5b
	rrca			;0d5c
	rrca			;0d5d
	and 00fh		;0d5e
	ld l,a			;0d60
	ld h,000h		;0d61
	ld bc,010a1h		;0d63
	add hl,bc			;0d66   ; cada cuatro, a seis
	ld a,(hl)			;0d67
	pop bc			;0d68
	exx			;0d69
	ld b,003h		;0d6a   ; tres bytes
	call puntos_kanji		;0d6c   ; puntos_kanji: Un byte de la ROM, a puntos de color
	exx			;0d6f
	pop af			;0d70
	push bc			;0d71
	and 00fh		;0d72   ; los cuatro de la derecha
	ld l,a			;0d74
	ld h,000h		;0d75
	ld bc,010a1h		;0d77
	add hl,bc			;0d7a
	ld a,(hl)			;0d7b
	pop bc			;0d7c
	exx			;0d7d
	ld b,003h		;0d7e
	call puntos_kanji		;0d80   ; puntos_kanji: Un byte de la ROM, a puntos de color
	ld bc,00006h		;0d83   ; salta la otra mitad de la fila
	add hl,bc			;0d86
	dec d			;0d87
	jp nz,kanji_direccion_0D4B		;0d88
	ld bc,(00dbbh)		;0d8b
	add hl,bc			;0d8f   ; al cuarto de la derecha
	dec e			;0d90
	jp nz,kanji_direccion_0D44		;0d91
	ld bc,(00dbdh)		;0d94
	add hl,bc			;0d98   ; a la mitad de abajo
	exx			;0d99
	djnz kanji_direccion_0D41		;0d9a
	pop de			;0d9c
	jp manda_dibujo		;0d9d   ; manda_dibujo: Lo pintado en la memoria, a la pantalla, punto a punto
puntos_kanji:		; Un byte de la ROM, a puntos de color
	exx			;0da0
	push bc			;0da1
	ld bc,00000h		;0da2
	rlca			;0da5   ; dos puntos de cada vez
	rl c		;0da6
	rlca			;0da8
	rl c		;0da9
	ld hl,0094ah		;0dab   ; 0x094A Dos puntos de la letra, en un byte de pantalla
	add hl,bc			;0dae   ; el byte que pinta esos dos
	pop bc			;0daf
	ex af,af'			;0db0
	ld a,(hl)			;0db1
	and c			;0db2   ; con el color
	exx			;0db3
	ld (hl),a			;0db4
	ex af,af'			;0db5
	inc hl			;0db6   ; al dibujo que se mandara
	djnz puntos_kanji		;0db7   ; puntos_kanji: Un byte de la ROM, a puntos de color
	ret			;0db9

; ----------------------------------------------------------------------
; DATOS kanji_saltos: Filas de la letra y los dos saltos entre cuartos
;   0x0dba..0x0dbf  (5 bytes)
DATA_kanji_saltos:
	defb 000h	; 0dba
	defw 00000h	; 0dbb
	defw 00000h	; 0dbd

; ======================================================================
; CODIGO 0x0dbf..0x0e3d  (126 bytes)
; ======================================================================


letra_estrecha:		; Una letra de 8 x 8
	push hl			;0dbf
	ld l,a			;0dc0
	ld h,000h		;0dc1
	add hl,hl			;0dc3   ; la letra por 8 bytes
	add hl,hl			;0dc4
	add hl,hl			;0dc5
	ld de,(0c02ah)		;0dc6
	add hl,de			;0dca
	ld de,01353h		;0dcb
	ld a,(0c011h)		;0dce   ; 0xC011 el color del texto
	ld c,a			;0dd1
	exx			;0dd2
	ld b,008h		;0dd3   ; ocho lineas
letra_estrecha_fila:		; Una fila
	exx			;0dd5
	ld a,(hl)			;0dd6
	inc hl			;0dd7
	ld b,004h		;0dd8   ; cuatro parejas de puntos
letra_estrecha_par:		; Dos puntos
	exx			;0dda
	ld de,00000h		;0ddb
	rlca			;0dde   ; los dos de la izquierda
	rl e		;0ddf
	rlca			;0de1
	rl e		;0de2
	ld hl,0094ah		;0de4   ; 0x094A Dos puntos de la letra, en un byte de pantalla
	add hl,de			;0de7
	ex af,af'			;0de8
	ld a,(hl)			;0de9   ; su byte
	exx			;0dea
	and c			;0deb   ; con el color del texto
	ld (de),a			;0dec
	ex af,af'			;0ded
	inc de			;0dee
	djnz letra_estrecha_par		;0def   ; letra_estrecha_par: Dos puntos
	exx			;0df1
	djnz letra_estrecha_fila		;0df2   ; letra_estrecha_fila: Una fila
	pop de			;0df4
	ld b,008h		;0df5   ; ocho puntos de ancho
	ld hl,00020h		;0df7   ; 32 bytes, y H = 0: 8 lineas
	ld a,(0c02ch)		;0dfa
	add a,d			;0dfd
	ld d,a			;0dfe
	jp manda_dibujo_08D8		;0dff
letra_ancha:		; Una letra, con cada punto de un byte
	push hl			;0e02
	ld l,a			;0e03
	ld h,000h		;0e04
	add hl,hl			;0e06   ; la letra por 8 bytes
	add hl,hl			;0e07
	add hl,hl			;0e08
	ld de,(0c02ah)		;0e09
	add hl,de			;0e0d
	ld de,01353h		;0e0e
	ld a,(0c011h)		;0e11   ; 0xC011 el color del texto
	ld c,a			;0e14
	exx			;0e15
	ld b,008h		;0e16   ; ocho lineas
letra_ancha_fila:		; Una fila
	exx			;0e18
	ld a,(hl)			;0e19
	inc hl			;0e1a
	ld b,008h		;0e1b   ; un byte por punto
letra_ancha_punto:		; Un punto
	exx			;0e1d
	ld de,00000h		;0e1e
	rlca			;0e21   ; el punto de la izquierda
	rl e		;0e22
	ld hl,00e3dh		;0e24   ; 0x0E3D Un punto en un byte entero: apagado y encendido
	add hl,de			;0e27
	ex af,af'			;0e28
	ld a,(hl)			;0e29   ; apagado o encendido: un byte entero
	exx			;0e2a
	and c			;0e2b   ; con el color del texto
	ld (de),a			;0e2c
	ex af,af'			;0e2d
	inc de			;0e2e
	djnz letra_ancha_punto		;0e2f   ; letra_ancha_punto: Un punto
	exx			;0e31
	djnz letra_ancha_fila		;0e32   ; letra_ancha_fila: Una fila
	pop de			;0e34
	ld b,010h		;0e35   ; dieciseis puntos de ancho
	ld hl,00040h		;0e37   ; 64 bytes, y H = 0: 8 lineas
	jp manda_dibujo_08D8		;0e3a

; ----------------------------------------------------------------------
; DATOS un_punto: Un punto en un byte entero: apagado y encendido
;   0x0e3d..0x0e3f  (2 bytes)
DATA_un_punto:
	defb 000h,0ffh	; 0e3d

; ======================================================================
; CODIGO 0x0e3f..0x0fa1  (354 bytes)
; ======================================================================


carga_y_mueve:		; El modulo A mas alla, y lo pasa a 0x4000
	ld b,a			;0e3f
	ld a,(0c023h)		;0e40   ; El modulo puesto
	add a,b			;0e43   ; Mas lo que pida A
	cp 02dh		;0e44   ; no hay modulos mas alla del 45
	jp nc,no_hay_modulo		;0e46   ; no_hay_modulo: Se salio del disco
	or a			;0e49   ; Cero no vale: es el arranque
	jp nz,carga_apunta		;0e4a   ; carga_apunta: Apunta por cual va
no_hay_modulo:		; Se salio del disco
	ld a,0ffh		;0e4d   ; 0xFF: no hay tal modulo
	ret			;0e4f
carga_apunta:		; Apunta por cual va
	ld (0c023h),a		;0e50   ; Se apunta como puesto
carga_apunta_0E53:
	call lee_modulo		;0e53   ; lee_modulo: El modulo A: 32 sectores en 0x8000
	or a			;0e56   ; ¿Ha fallado el disco?
	ret nz			;0e57
	ld hl,08000h		;0e58   ; se leyo en 8000...
	ld de,04000h		;0e5b   ; ...y se copia a 4000
	ld b,d			;0e5e   ; 16 KB
	ld c,e			;0e5f   ; 16 KB
	ldir		;0e60
	xor a			;0e62   ; A = 0: bien
	ret			;0e63
L_0E64:
	ld b,a			;0e64
	ld a,(0c023h)		;0e65   ; El modulo puesto
	push af			;0e68
	add a,b			;0e69   ; Mas lo que pida A
	cp 02dh		;0e6a   ; Hay 45: del 0 al 44
	jp nc,enciende_sistema		;0e6c   ; enciende_sistema: Prepara la memoria y los chips, y al juego del modulo 4
	or a			;0e6f   ; Cero no vale: es el arranque
	jp z,enciende_sistema		;0e70   ; enciende_sistema: Prepara la memoria y los chips, y al juego del modulo 4
	ld (0c023h),a		;0e73   ; Se apunta un momento
	call lee_modulo		;0e76   ; lee_modulo: El modulo A: 32 sectores en 0x8000
	ld b,a			;0e79
	pop af			;0e7a
	ld (0c023h),a		;0e7b   ; Y se deja el que estaba
	ld a,b			;0e7e
	ret			;0e7f
carga_en_8000_b:		; Lo mismo
	ld b,a			;0e80
	ld a,(0c023h)		;0e81   ; Lo mismo que la de arriba. Nadie la llama
	push af			;0e84
	add a,b			;0e85
	cp 02dh		;0e86   ; Hay 45: del 0 al 44
	jp nc,enciende_sistema		;0e88   ; enciende_sistema: Prepara la memoria y los chips, y al juego del modulo 4
	or a			;0e8b   ; Cero no vale
	jp z,enciende_sistema		;0e8c   ; enciende_sistema: Prepara la memoria y los chips, y al juego del modulo 4
	ld (0c023h),a		;0e8f   ; Se apunta un momento
	call lee_modulo		;0e92   ; lee_modulo: El modulo A: 32 sectores en 0x8000
	pop af			;0e95
	ld (0c023h),a		;0e96   ; Y se deja el que estaba
	cp a			;0e99   ; Todo bien
	ret			;0e9a
lee_modulo:		; El modulo A: 32 sectores en 0x8000
	add a,a			;0e9b   ; el modulo N empieza en el sector N x 32
	add a,a			;0e9c   ; Por 32: los sectores de un modulo
	ld l,a			;0e9d
	ld h,000h		;0e9e
	add hl,hl			;0ea0
	add hl,hl			;0ea1
	add hl,hl			;0ea2
	ld (0c021h),hl		;0ea3   ; Se apunta el primer sector
lee_directo:		; Leer 32 sectores en 0x8000. Nadie salta aqui
	call quita_gancho		;0ea6   ; quita la musica mientras lee
	ld c,01ah		;0ea9   ; BDOS 1Ah
	ld de,08000h		;0eab
	call 0f37dh		;0eae   ; Se le dice al disco
lee_modulo_otra:		; Si falla, otra vez
	ld de,(0c021h)		;0eb1   ; el sector
	ld hl,02000h		;0eb5   ; 32 sectores: 16 KB
	ld c,02fh		;0eb8   ; BDOS 2Fh
	call 0f37dh		;0eba   ; El BDOS lee sectores sueltos
	or a			;0ebd   ; ¿Error?
	jp nz,lee_modulo_otra		;0ebe   ; si falla, otra vez, para siempre
	ld c,00dh		;0ec1   ; BDOS 0Dh
	call 0f37dh		;0ec3   ; Si falla, se le vuelve a preparar y se intenta otra vez
	cp a			;0ec6
	ret			;0ec7
arranca_juego:		; Carga el modulo que toca y salta a el
	ld a,(0c023h)		;0ec8   ; 0xC023 el modulo que esta puesto
	call carga_apunta_0E53		;0ecb
	ld a,(04000h)		;0ece
	cp 041h		;0ed1   ; una "A"
	jp z,arranca_cartucho		;0ed3   ; arranca_cartucho: Empieza por "A": es un cartucho pasado a disco
	jr arranca_codigo		;0ed6   ; arranca_codigo: Es programa: salta a 0x4000
carga_dos:		; Cargar un juego de dos modulos: el jr de antes se lo salta
	ld a,(0c023h)		;0ed8   ; 0xC023 el modulo que esta puesto
	call carga_apunta_0E53		;0edb
	ld a,(0c023h)		;0ede   ; 0xC023 el modulo que esta puesto
	inc a			;0ee1
	call lee_modulo		;0ee2   ; lee_modulo: El modulo A: 32 sectores en 0x8000
arranca_codigo:		; Es programa: salta a 0x4000
	call prepara_pantalla		;0ee5   ; prepara_pantalla: Letras, pantalla y colores del sistema
	ld sp,0d000h		;0ee8
	ld hl,04000h		;0eeb
	push hl			;0eee
	jp pon_bios		;0eef   ; pon_bios: La BIOS, en la pagina 0
arranca_cartucho:		; Empieza por "A": es un cartucho pasado a disco
	xor a			;0ef2
	ld (04000h),a		;0ef3
	ld a,(04001h)		;0ef6
	sub 041h		;0ef9
	jr z,arranca_cartucho_2		;0efb   ; arranca_cartucho_2: Salta a donde diga su cabecera
	dec a			;0efd
	jr nz,arranca_codigo		;0efe   ; arranca_codigo: Es programa: salta a 0x4000
	ld a,(0c023h)		;0f00   ; 0xC023 el modulo que esta puesto
	inc a			;0f03
	call lee_modulo		;0f04   ; lee_modulo: El modulo A: 32 sectores en 0x8000
arranca_cartucho_2:		; Salta a donde diga su cabecera
	call prepara_pantalla		;0f07   ; prepara_pantalla: Letras, pantalla y colores del sistema
	di			;0f0a
	ld hl,0c70dh		;0f0b
	ld de,0fd9fh		;0f0e   ; 0xFD9F el gancho de cada cuadro
	ld bc,00005h		;0f11
	ldir		;0f14
	ld sp,0d000h		;0f16
	ld hl,(04002h)		;0f19
	push hl			;0f1c
	jp pon_bios		;0f1d   ; pon_bios: La BIOS, en la pagina 0
prepara_pantalla:		; Letras, pantalla y colores del sistema
	di			;0f20
	call pon_letras		;0f21   ; pon_letras: Las letras del sistema, y sin efectos
	ld a,003h		;0f24
	call pon_modo		;0f26   ; pon_modo: Una de las siete pantallas del sistema
	ld a,0ffh		;0f29
	ld (0c011h),a		;0f2b   ; 0xC011 el color del texto
	call paleta_sistema		;0f2e   ; paleta_sistema: Los dieciseis colores de fabrica
	call 0c124h		;0f31   ; guarda_los_del_principio: Los del principio
	ld a,(0c017h)		;0f34   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;0f37
	inc c			;0f38
	di			;0f39
	ld a,001h		;0f3a   ; R#0 y otros, a mano
	out (c),a		;0f3c
	ld a,08eh		;0f3e   ; R#14: los bits altos de la direccion
	out (c),a		;0f40
	ld a,000h		;0f42
	out (c),a		;0f44
	ld a,07eh		;0f46   ; Direcciones de los colores
	out (c),a		;0f48
	dec c			;0f4a
	ld a,0d8h		;0f4b
	out (c),a		;0f4d
	inc c			;0f4f
	xor a			;0f50
	out (c),a		;0f51
	ld a,08eh		;0f53   ; R#14: los bits altos de la direccion
	out (c),a		;0f55
	ld a,(0ffe7h)		;0f57   ; R#8
	and 0fdh		;0f5a   ; Con sprites
	out (c),a		;0f5c
	ld (0ffe7h),a		;0f5e   ; 0xFFE7 copia de R#8
	ld a,088h		;0f61   ; R#8, por su numero
	out (c),a		;0f63
	ret			;0f65
relee_sistema:		; Vuelve a leer DMSYS del disco
	di			;0f66
	ld hl,0c70dh		;0f67
	ld de,0fd9fh		;0f6a   ; 0xFD9F el gancho de cada cuadro
	ld bc,00005h		;0f6d
	ldir		;0f70
	ld de,08000h		;0f72
	ld c,01ah		;0f75   ; BDOS 1Ah
	call 0f37dh		;0f77   ; el BDOS: el disco
	ld de,00580h		;0f7a
	ld hl,01f00h		;0f7d
	ld c,02fh		;0f80   ; BDOS 2Fh
	call 0f37dh		;0f82   ; el BDOS: el disco
	ld hl,copia_sistema		;0f85
	ld de,0c000h		;0f88
	ld bc,0000eh		;0f8b
	ldir		;0f8e
	jp 0c000h		;0f90   ; residente_arranca: LA TABLA DEL RESIDENTE. Empezar de nuevo
copia_sistema:		; Se copia a 0xC000 y alli pone DMSYS en su sitio
	ld hl,08000h		;0f93   ; lo recien leido
	ld de,00100h		;0f96   ; donde vive el sistema
	ld bc,03e00h		;0f99
	ldir		;0f9c
	jp dmsys_0100		;0f9e   ; y arranca de nuevo

; ----------------------------------------------------------------------
; DATOS ocho_en_seis: Los ocho puntos de una fila, apretados en seis: los que
;   se juntan se suman
;   0x0fa1..0x10a1  (256 bytes)
DATA_ocho_en_seis:
	defb 000h,004h,008h,00ch,008h,00ch,008h,00ch,010h,014h,018h,01ch,018h,01ch,018h,01ch	; 0fa1  ................
	defb 020h,024h,028h,02ch,028h,02ch,028h,02ch,030h,034h,038h,03ch,038h,03ch,038h,03ch	; 0fb1   $(,(,(,048<8<8<
	defb 040h,044h,048h,04ch,048h,04ch,048h,04ch,050h,054h,058h,05ch,058h,05ch,058h,05ch	; 0fc1  @DHLHLHLPTX\X\X\
	defb 060h,064h,068h,06ch,068h,06ch,068h,06ch,070h,074h,078h,07ch,078h,07ch,078h,07ch	; 0fd1  `dhlhlhlptx|x|x|
	defb 040h,044h,048h,04ch,048h,04ch,048h,04ch,050h,054h,058h,05ch,058h,05ch,058h,05ch	; 0fe1  @DHLHLHLPTX\X\X\
	defb 060h,064h,068h,06ch,068h,06ch,068h,06ch,070h,074h,078h,07ch,078h,07ch,078h,07ch	; 0ff1  `dhlhlhlptx|x|x|
	defb 040h,044h,048h,04ch,048h,04ch,048h,04ch,050h,054h,058h,05ch,058h,05ch,058h,05ch	; 1001  @DHLHLHLPTX\X\X\
	defb 060h,064h,068h,06ch,068h,06ch,068h,06ch,070h,074h,078h,07ch,078h,07ch,078h,07ch	; 1011  `dhlhlhlptx|x|x|
	defb 080h,084h,088h,08ch,088h,08ch,088h,08ch,090h,094h,098h,09ch,098h,09ch,098h,09ch	; 1021  ................
	defb 0a0h,0a4h,0a8h,0ach,0a8h,0ach,0a8h,0ach,0b0h,0b4h,0b8h,0bch,0b8h,0bch,0b8h,0bch	; 1031  ................
	defb 0c0h,0c4h,0c8h,0cch,0c8h,0cch,0c8h,0cch,0d0h,0d4h,0d8h,0dch,0d8h,0dch,0d8h,0dch	; 1041  ................
	defb 0e0h,0e4h,0e8h,0ech,0e8h,0ech,0e8h,0ech,0f0h,0f4h,0f8h,0fch,0f8h,0fch,0f8h,0fch	; 1051  ................
	defb 0c0h,0c4h,0c8h,0cch,0c8h,0cch,0c8h,0cch,0d0h,0d4h,0d8h,0dch,0d8h,0dch,0d8h,0dch	; 1061  ................
	defb 0e0h,0e4h,0e8h,0ech,0e8h,0ech,0e8h,0ech,0f0h,0f4h,0f8h,0fch,0f8h,0fch,0f8h,0fch	; 1071  ................
	defb 0c0h,0c4h,0c8h,0cch,0c8h,0cch,0c8h,0cch,0d0h,0d4h,0d8h,0dch,0d8h,0dch,0d8h,0dch	; 1081  ................
	defb 0e0h,0e4h,0e8h,0ech,0e8h,0ech,0e8h,0ech,0f0h,0f4h,0f8h,0fch,0f8h,0fch,0f8h,0fch	; 1091  ................

; ----------------------------------------------------------------------
; DATOS cuatro_en_seis: Cuatro puntos estirados a seis
;   0x10a1..0x10b1  (16 bytes)
DATA_cuatro_en_seis:
	defb 000h,00ch,010h,01ch,060h,06ch,070h,07ch,080h,08ch,090h,09ch,0e0h,0ech,0f0h,0fch	; 10a1  ....`lp|........

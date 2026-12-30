; ==========================================================================
; Nyanpi - Nyanpi: la portada, los menus y el editor (modulo 22) (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8125  (293 bytes)
; ======================================================================


entrada_menu:		; El menu del editor
	jp menu_editor		;8000   ; menu_editor: EDITOR MENU
entrada_limpia:		; Poner a cero las rondas
	jp limpia_todo		;8003   ; limpia_todo: Las 20 rondas, vacias
entrada_lee:		; Leer NYAN.DAT
	jp lee_fichero		;8006   ; lee_fichero: Las 20 rondas del usuario, para jugarlas
entrada_portada:		; La portada
	jp pinta_portada		;8009   ; pinta_portada: Descomprime la portada en la pantalla
pinta_portada:		; Descomprime la portada en la pantalla
	ld hl,00000h		;800c
	call vram_escribe		;800f   ; al principio de la VRAM
	di			;8012
	ld hl,0908dh		;8013   ; la portada comprimida
	jp desempaqueta		;8016   ; desempaqueta: Datos comprimidos, a la VRAM: 0 acaba, con el bit 7 un byte repetido
editor:		; El editor de rondas
	call 0c00ch		;8019   ; DMSYS: la memoria en la pagina 0
	ld hl,0901ch		;801c   ; 0x901C los 16 colores del editor
	call 00112h		;801f   ; DMSYS: los 16 colores de golpe
	ld hl,08f1ch		;8022   ; los dibujos de la mano y de las herramientas
	ld de,07800h		;8025   ; los dibujos de los sprites, en 0x7800
	ld bc,00100h		;8028
	call a_la_vram		;802b   ; a_la_vram: BC bytes de HL a la VRAM
	ld hl,07604h		;802e   ; la linea de los sprites
	ld a,0d8h		;8031
	call vram_pon		;8033   ; vram_pon: Un byte en la VRAM
	call pinta_barra		;8036   ; pinta_barra: La fila de arriba: herramientas, PLAY y QUIT
	ld de,02000h		;8039   ; el numero de ronda, arriba
	ld a,(085f6h)		;803c   ; 0x85F6 la ronda del usuario que se toca
	inc a			;803f
	call pinta_numero		;8040   ; pinta_numero: Un numero de dos cifras
	ld hl,00000h		;8043
	ld (09082h),hl		;8046   ; 0x9082 donde esta el gato en el mapa
	ld (09084h),hl		;8049   ; 0x9084 donde esta la salida en el mapa
	ld hl,0b000h		;804c   ; 23 filas
	ld bc,002e0h		;804f   ; 736 casillas
editor_busca:		; Busca en el mapa el gato y la salida: solo puede haber una de cada
	ld a,(hl)			;8052
	cp 01eh		;8053   ; 1Eh: el gato
	jr nz,editor_busca_805C		;8055
	ld (09082h),hl		;8057   ; 0x9082 donde esta el gato en el mapa
	jr editor_busca_8063		;805a
editor_busca_805C:
	cp 00ch		;805c   ; 0Ch: la salida
	jr nz,editor_busca_8063		;805e
	ld (09084h),hl		;8060   ; 0x9084 donde esta la salida en el mapa
editor_busca_8063:
	inc hl			;8063
	dec bc			;8064
	ld a,b			;8065
	or c			;8066
	jr nz,editor_busca		;8067   ; editor_busca: Busca en el mapa el gato y la salida: solo puede haber una de cada
	call pinta_mapa		;8069   ; pinta_mapa: Las 23 filas
	call pinta_herramienta		;806c   ; pinta_herramienta: El recuadro de la herramienta elegida
	ld a,0c9h		;806f   ; que no haga nada en cada paso del fundido
	ld (0c04bh),a		;8071   ; 0xC04B el gancho de cada paso de un fundido
	ld de,0903ch		;8074   ; 0x903C los colores a los que se funde
	ld hl,0901ch		;8077   ; 0x901C los 16 colores del editor
	ld b,080h		;807a   ; la velocidad
	call 00139h		;807c   ; DMSYS: fundido de unos colores a otros
editor_bucle:		; Un cuadro del editor
	call cuadro		;807f   ; cuadro: Espera un cuadro y pinta la mano
	call parpadea		;8082   ; parpadea: Dos juegos de colores, por turnos
	call 00118h		;8085   ; DMSYS: leer el teclado y los mandos
	call 0011bh		;8088   ; DMSYS: que la direccion se repita
	ld a,(0907fh)		;808b   ; 0x907F que herramienta se lleva
	cp 003h		;808e   ; el torno
	jr nz,editor_bucle_8099		;8090
	ld a,(0c024h)		;8092   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 5,a		;8095   ; ¿la barra, Z o el boton 2?
	jr z,editor_bucle_809E		;8097
editor_bucle_8099:
	ld hl,08125h		;8099   ; con el boton 2 apretado, despacio: 8 puntos
	jr editor_bucle_80A1		;809c
editor_bucle_809E:
	ld hl,08137h		;809e   ; y si no, 16
editor_bucle_80A1:
	ld a,(0c025h)		;80a1   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	add a,a			;80a4
	ld e,a			;80a5
	ld d,000h		;80a6
	add hl,de			;80a8
	ld a,(0907fh)		;80a9   ; 0x907F que herramienta se lleva
	cp 002h		;80ac   ; ¿la herramienta es el torno?
	jr nz,mano_una		;80ae   ; mano_una: Con las demas, de una en una
mano_dos:		; Con las herramientas de dos casillas, la mano salta de dos en dos
	ld a,(0907dh)		;80b0   ; 0x907D la X de la mano
	add a,(hl)			;80b3
	cp 018h		;80b4   ; sin salirse por los lados
	jr c,mano_dos_80BF		;80b6
	cp 0e8h		;80b8
	jr nc,mano_dos_80BF		;80ba
	ld (0907dh),a		;80bc   ; 0x907D la X de la mano
mano_dos_80BF:
	ld a,(0907ch)		;80bf   ; 0x907C la Y de la mano
	inc hl			;80c2
	add a,(hl)			;80c3
	cp 0a8h		;80c4   ; ni por abajo
	jr nc,mano_boton		;80c6   ; mano_boton: ¿Aprieta?
	cp 008h		;80c8   ; de la barra de arriba al mapa
	jr nz,mano_dos_80CE		;80ca
	ld a,020h		;80cc
mano_dos_80CE:
	cp 018h		;80ce
	jr nz,mano_dos_80D3		;80d0
	xor a			;80d2   ; de la fila 1 a la barra
mano_dos_80D3:
	ld (0907ch),a		;80d3   ; 0x907C la Y de la mano
	jr mano_boton		;80d6   ; mano_boton: ¿Aprieta?
mano_una:		; Con las demas, de una en una
	ld a,(0907dh)		;80d8   ; 0x907D la X de la mano
	add a,(hl)			;80db
	or a			;80dc
	jr z,mano_una_80E9		;80dd
	ld bc,(09080h)		;80df   ; 0x9080 hasta que X llega la mano
	cp c			;80e3
	jr nc,mano_una_80E9		;80e4
	ld (0907dh),a		;80e6   ; 0x907D la X de la mano
mano_una_80E9:
	ld a,(0907ch)		;80e9   ; 0x907C la Y de la mano
	inc hl			;80ec
	add a,(hl)			;80ed
	ld bc,(09081h)		;80ee   ; 0x9081 hasta que Y llega la mano
	cp c			;80f2
	jr nc,mano_boton		;80f3   ; mano_boton: ¿Aprieta?
	ld b,a			;80f5
	ld (0907ch),a		;80f6   ; 0x907C la Y de la mano
mano_boton:		; ¿Aprieta?
	ld a,(0c024h)		;80f9   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 5,a		;80fc   ; ¿la barra, Z o el boton 2?
	jr z,mano_boton_8106		;80fe
	xor a			;8100
	ld (09089h),a		;8101   ; 0x9089 si el segundo boton ya se habia soltado
	jr mano_boton_8109		;8104
mano_boton_8106:
	call pulsa		;8106   ; una sola vez por cada vez que se aprieta
mano_boton_8109:
	call mira_boton1		;8109   ; mira_boton1: X, SHIFT o el primer boton: la herramienta siguiente
	jp editor_bucle		;810c   ; editor_bucle: Un cuadro del editor
cuadro:		; Espera un cuadro y pinta la mano
	ei			;810f   ; con interrupciones
	halt			;8110   ; hasta el cuadro siguiente
	call pinta_mano		;8111   ; pinta_mano: Los sprites de la mano
	call brilla		;8114   ; brilla: El color del dibujo de la mano, al azar
	ret			;8117
brilla:		; El color del dibujo de la mano, al azar
	ld a,r		;8118   ; R, que cambia solo
	and 00fh		;811a
	ld hl,07400h		;811c   ; los colores de los sprites, en 0x7400
	ld bc,00070h		;811f
	jp llena_vram		;8122   ; llena_vram: BC bytes iguales

; ----------------------------------------------------------------------
; DATOS pasos_lentos: Lo que se mueve la mano, de ocho en ocho: X e Y de las
;   nueve direcciones
;   0x8125..0x8137  (18 bytes)
DATA_pasos_lentos:
	defb 0f8h,008h	; 8125
	defb 0f8h,000h	; 8127
	defb 0f8h,0f8h	; 8129
	defb 000h,008h	; 812b
	defb 000h,000h	; 812d
	defb 000h,0f8h	; 812f
	defb 008h,008h	; 8131
	defb 008h,000h	; 8133
	defb 008h,0f8h	; 8135

; ----------------------------------------------------------------------
; DATOS pasos_rapidos: Y de 16 en 16
;   0x8137..0x8149  (18 bytes)
DATA_pasos_rapidos:
	defb 0f0h,010h	; 8137
	defb 0f0h,000h	; 8139
	defb 0f0h,0f0h	; 813b
	defb 000h,010h	; 813d
	defb 000h,000h	; 813f
	defb 000h,0f0h	; 8141
	defb 010h,010h	; 8143
	defb 010h,000h	; 8145
	defb 010h,0f0h	; 8147

; ======================================================================
; CODIGO 0x8149..0x8208  (191 bytes)
; ======================================================================


menu_editor:		; EDITOR MENU
	ld (0908ah),sp		;8149   ; la pila de ahora, para salir
	call guarda_en_vram		;814d   ; guarda_en_vram: La ronda que se esta haciendo, a su sitio en la VRAM
	ld hl,0901ch		;8150   ; 0x901C los 16 colores del editor
	call 00112h		;8153   ; DMSYS: los 16 colores de golpe
	ld hl,00000h		;8156
	ld de,000c0h		;8159   ; 256 x 192 puntos
	ld b,011h		;815c   ; de color 11h
	call rellena_bloque		;815e   ; rellena_bloque: Rellena un bloque de un color
	call pinta_menu		;8161   ; pinta_menu: Los ocho renglones
	call pinta_numero_ronda		;8164   ; pinta_numero_ronda: El numero de la ronda elegida
	call sitio_marca		;8167   ; sitio_marca: Donde va la marca
	ld a,01dh		;816a   ; 1Dh: la marca
	call pinta_casilla		;816c   ; pinta_casilla: La casilla A, en D la X y en E la Y
	ld hl,07600h		;816f
	ld a,0d8h		;8172
	call vram_pon		;8174   ; vram_pon: Un byte en la VRAM
	ld de,0903ch		;8177   ; 0x903C los colores a los que se funde
	ld hl,0901ch		;817a   ; 0x901C los 16 colores del editor
	ld b,080h		;817d
	call 00139h		;817f   ; DMSYS: fundido de unos colores a otros
menu_bucle:		; Espera a que se elija
	ei			;8182   ; con interrupciones
	halt			;8183   ; hasta el cuadro siguiente
	call 00118h		;8184   ; DMSYS: leer el teclado y los mandos
	call 0011bh		;8187   ; DMSYS: que la direccion se repita
	call op_ronda		;818a   ; op_ronda: ROUND SELECT: izquierda y derecha
	ld a,(0c025h)		;818d   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 003h		;8190   ; ¿abajo?
	jr nz,menu_bucle_8198		;8192
	ld b,001h		;8194
	jr menu_bucle_819E		;8196
menu_bucle_8198:
	cp 005h		;8198   ; ¿arriba?
	jr nz,menu_marca_81C8		;819a
	ld b,0ffh		;819c
menu_bucle_819E:
	ld a,(085f7h)		;819e   ; 0x85F7 en que renglon esta la marca
	ld c,a			;81a1
	add a,b			;81a2
	cp 0ffh		;81a3   ; da la vuelta
	jr nz,menu_bucle_81AA		;81a5
	xor a			;81a7
	jr menu_bucle_81B0		;81a8
menu_bucle_81AA:
	cp 008h		;81aa
	jr nz,menu_bucle_81B0		;81ac
	ld a,007h		;81ae
menu_bucle_81B0:
	cp c			;81b0
	jr z,menu_marca_81C8		;81b1
menu_marca:		; Mueve la marca de renglon
	push af			;81b3
	call sitio_marca		;81b4   ; sitio_marca: Donde va la marca
	ld a,020h		;81b7   ; borra la marca del renglon de antes
	call pinta_casilla		;81b9   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop af			;81bc
	ld (085f7h),a		;81bd   ; 0x85F7 en que renglon esta la marca
	call sitio_marca		;81c0   ; sitio_marca: Donde va la marca
	ld a,01dh		;81c3   ; y la pone en el nuevo
	call pinta_casilla		;81c5   ; pinta_casilla: La casilla A, en D la X y en E la Y
menu_marca_81C8:
	ld a,(0c024h)		;81c8   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;81cb   ; ¿X, SHIFT o el boton 1?
	call z,elige_opcion		;81cd   ; elige_opcion: Salta a la opcion elegida
	jr menu_bucle		;81d0   ; menu_bucle: Espera a que se elija
pinta_menu:		; Los ocho renglones
	ld hl,0858fh		;81d2   ; 0x858F Los ocho renglones
pinta_menu_81D5:
	ld e,(hl)			;81d5
	inc hl			;81d6
	ld d,(hl)			;81d7
	inc hl			;81d8
	ld a,d			;81d9
	or e			;81da
	ret z			;81db
	call pinta_letras		;81dc   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	jr pinta_menu_81D5		;81df
pinta_letras:		; Un texto: hasta el cero, en D la X y en E la Y
	ld a,(hl)			;81e1
	inc hl			;81e2
	or a			;81e3
	ret z			;81e4
	push hl			;81e5
	push de			;81e6
	call pinta_casilla		;81e7   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;81ea
	ld a,d			;81eb
	add a,008h		;81ec
	ld d,a			;81ee
	pop hl			;81ef
	jr pinta_letras		;81f0   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
sitio_marca:		; Donde va la marca
	ld a,(085f7h)		;81f2   ; 0x85F7 en que renglon esta la marca
	add a,a			;81f5
	add a,a			;81f6
	add a,a			;81f7
	add a,a			;81f8
	add a,028h		;81f9   ; 16 puntos por renglon
	ld e,a			;81fb
	ld d,028h		;81fc
sitio_marca_81FE:
	ret			;81fe
elige_opcion:		; Salta a la opcion elegida
	ld a,(085f7h)		;81ff   ; 0x85F7 en que renglon esta la marca
	ld hl,08208h		;8202   ; 0x8208 Las ocho opciones del menu
	jp salta_tabla		;8205   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS opciones: Las ocho opciones del menu
;   0x8208..0x8218  (16 bytes)
DATA_opciones:
	defw 081feh,08019h,08239h,082bbh,0821dh,08383h,08424h,08218h	; 8208

; ======================================================================
; CODIGO 0x8218..0x84cd  (693 bytes)
; ======================================================================


op_salir:		; EXIT: vuelve al juego con la pila de cuando entro
	ld sp,(0908ah)		;8218   ; 0x908A la pila al entrar en el editor
	ret			;821c
op_borrar:		; ROUND CLEAR: pide el si, y la deja vacia
	ld de,09868h		;821d   ; al lado de su renglon
	call pregunta_si		;8220   ; pregunta_si: "OK?": el boton, si; mover la marca, no
	ret c			;8223
	call ronda_vacia		;8224   ; las paredes de fuera y nada dentro
	call guarda_en_vram		;8227   ; guarda_en_vram: La ronda que se esta haciendo, a su sitio en la VRAM
	ld de,09868h		;822a
	call dice_hecho		;822d   ; "COMPLETED"
	ld de,09868h		;8230
	ld hl,08578h		;8233   ; 0x8578 Doce espacios: borra lo anterior
	jp pinta_letras		;8236   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
op_mover:		; ROUND MOVE: copia la ronda encima de otra
	ld de,09048h		;8239
	ld a,(085f6h)		;823c   ; 0x85F6 la ronda del usuario que se toca
	inc a			;823f
	call pinta_numero		;8240   ; pinta_numero: Un numero de dos cifras
	ld de,0a848h		;8243   ; "TO"
	ld hl,0858ch		;8246   ; "TO"
	call pinta_letras		;8249   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	ld a,(085f4h)		;824c   ; 0x85F4 la ronda a la que se copia
	inc a			;824f
	ld (085f5h),a		;8250   ; 0x85F5 si el boton ya se habia soltado
	ld de,0c048h		;8253
	call pinta_numero		;8256   ; pinta_numero: Un numero de dos cifras
op_mover_8259:
	ei			;8259   ; con interrupciones
	halt			;825a   ; hasta el cuadro siguiente
	call 00118h		;825b   ; DMSYS: leer el teclado y los mandos
	call 0011bh		;825e   ; DMSYS: que la direccion se repita
	ld a,(0c025h)		;8261   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 001h		;8264   ; izquierda: una menos
	jr z,op_mover_8277		;8266
	cp 007h		;8268   ; derecha: una mas
	jr nz,op_mover_828B		;826a
	ld a,(085f4h)		;826c   ; 0x85F4 la ronda a la que se copia
	inc a			;826f
	cp 014h		;8270   ; 20 rondas
	jr nz,op_mover_8281		;8272
	xor a			;8274
	jr op_mover_8281		;8275
op_mover_8277:
	ld a,(085f4h)		;8277   ; 0x85F4 la ronda a la que se copia
	dec a			;827a
	cp 0ffh		;827b
	jr nz,op_mover_8281		;827d
	ld a,013h		;827f
op_mover_8281:
	ld (085f4h),a		;8281   ; 0x85F4 la ronda a la que se copia
	inc a			;8284
	ld de,0c048h		;8285
	call pinta_numero		;8288   ; pinta_numero: Un numero de dos cifras
op_mover_828B:
	ld a,(0c024h)		;828b   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;828e   ; ¿X, SHIFT o el boton 1?
	jr z,op_mover_8298		;8290
	xor a			;8292
	ld (085f5h),a		;8293   ; 0x85F5 si el boton ya se habia soltado
	jr op_mover_8259		;8296
op_mover_8298:
	ld a,(085f5h)		;8298   ; que se suelte antes de volver a apretar
	or a			;829b
	jr nz,op_mover_8259		;829c
	ld de,0d848h		;829e   ; ¿seguro?
	call pregunta_si		;82a1   ; pregunta_si: "OK?": el boton, si; mover la marca, no
	jr c,op_mover_82B2		;82a4
	ld a,(085f4h)		;82a6   ; 0x85F4 la ronda a la que se copia
	call guarda_en_ronda		;82a9   ; la guarda en la otra
	ld de,09050h		;82ac
	call dice_hecho		;82af   ; dice_hecho: "COMPLETED", hasta que se mueva la marca
op_mover_82B2:
	ld de,09048h		;82b2
	ld hl,08578h		;82b5   ; 0x8578 Doce espacios: borra lo anterior
	jp pinta_letras		;82b8   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
op_cambiar:		; ROUND CHANGE: cambia una ronda por otra
	ld de,0a058h		;82bb
	ld a,(085f6h)		;82be   ; 0x85F6 la ronda del usuario que se toca
	inc a			;82c1
	call pinta_numero		;82c2   ; pinta_numero: Un numero de dos cifras
	ld a,(085f4h)		;82c5   ; 0x85F4 la ronda a la que se copia
	inc a			;82c8
	ld (085f5h),a		;82c9   ; 0x85F5 si el boton ya se habia soltado
	ld de,0b858h		;82cc
	call pinta_numero		;82cf   ; pinta_numero: Un numero de dos cifras
op_cambiar_82D2:
	ei			;82d2   ; con interrupciones
	halt			;82d3   ; hasta el cuadro siguiente
	call 00118h		;82d4   ; DMSYS: leer el teclado y los mandos
	call 0011bh		;82d7   ; DMSYS: que la direccion se repita
	ld a,(0c025h)		;82da   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 001h		;82dd   ; ¿izquierda?
	jr z,op_cambiar_82F0		;82df
	cp 007h		;82e1   ; ¿derecha?
	jr nz,op_cambiar_8304		;82e3
	ld a,(085f4h)		;82e5   ; 0x85F4 la ronda a la que se copia
	inc a			;82e8
	cp 014h		;82e9
	jr nz,op_cambiar_82FA		;82eb
	xor a			;82ed
	jr op_cambiar_82FA		;82ee
op_cambiar_82F0:
	ld a,(085f4h)		;82f0   ; 0x85F4 la ronda a la que se copia
	dec a			;82f3
	cp 0ffh		;82f4
	jr nz,op_cambiar_82FA		;82f6
	ld a,013h		;82f8
op_cambiar_82FA:
	ld (085f4h),a		;82fa   ; 0x85F4 la ronda a la que se copia
	inc a			;82fd
	ld de,0b858h		;82fe
	call pinta_numero		;8301   ; pinta_numero: Un numero de dos cifras
op_cambiar_8304:
	ld a,(0c024h)		;8304   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;8307   ; ¿X, SHIFT o el boton 1?
	jr z,op_cambiar_8311		;8309
	xor a			;830b
	ld (085f5h),a		;830c   ; 0x85F5 si el boton ya se habia soltado
	jr op_cambiar_82D2		;830f
op_cambiar_8311:
	ld a,(085f5h)		;8311   ; 0x85F5 si el boton ya se habia soltado
	or a			;8314
	jr nz,op_cambiar_82D2		;8315
	ld de,0d058h		;8317
	call pregunta_si		;831a   ; pregunta_si: "OK?": el boton, si; mover la marca, no
	jr c,op_cambiar_834D		;831d
	ld hl,0b000h		;831f   ; aparta esta
	ld de,0b300h		;8322   ; 0xB300 el sitio donde se aparta la ronda
	ld bc,00300h		;8325   ; 768 bytes
	ldir		;8328   ; la aparta
	ld a,(085f4h)		;832a   ; 0x85F4 la ronda a la que se copia
	call trae_ronda		;832d   ; trae la otra
	call guarda_en_vram		;8330   ; la guarda aqui
	ld hl,0b300h		;8333   ; 0xB300 el sitio donde se aparta la ronda
	ld de,0b000h		;8336   ; 0xB000 la ronda que se esta haciendo: 24 filas de 32 casillas
	ld bc,00300h		;8339
	ldir		;833c   ; la otra, aqui
	ld a,(085f4h)		;833e   ; 0x85F4 la ronda a la que se copia
	call guarda_en_ronda		;8341   ; y la apartada, alli
	call trae_de_vram		;8344   ; trae_de_vram: Trae la ronda elegida
	ld de,0a060h		;8347
	call dice_hecho		;834a   ; dice_hecho: "COMPLETED", hasta que se mueva la marca
op_cambiar_834D:
	ld de,0a058h		;834d
	ld hl,08578h		;8350   ; 0x8578 Doce espacios: borra lo anterior
	jp pinta_letras		;8353   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
op_ronda:		; ROUND SELECT: izquierda y derecha
	ld a,(085f7h)		;8356   ; 0x85F7 en que renglon esta la marca
	or a			;8359
	ret nz			;835a
	ld a,(0c025h)		;835b   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 001h		;835e   ; ¿izquierda?
	jr z,op_ronda_8370		;8360
	cp 007h		;8362   ; ¿derecha?
	ret nz			;8364
	ld a,(085f6h)		;8365   ; 0x85F6 la ronda del usuario que se toca
	inc a			;8368
	cp 014h		;8369
	jr nz,op_ronda_837A		;836b
	xor a			;836d
	jr op_ronda_837A		;836e
op_ronda_8370:
	ld a,(085f6h)		;8370   ; 0x85F6 la ronda del usuario que se toca
	dec a			;8373
	cp 0ffh		;8374
	jr nz,op_ronda_837A		;8376
	ld a,013h		;8378
op_ronda_837A:
	ld (085f6h),a		;837a   ; 0x85F6 la ronda del usuario que se toca
cambia_ronda:		; Trae la ronda elegida
	call trae_de_vram		;837d   ; trae_de_vram: Trae la ronda elegida
	jp pinta_numero_ronda		;8380   ; pinta_numero_ronda: El numero de la ronda elegida
op_leer:		; LOAD: trae las 20 rondas de NYAN.DAT
	ld de,06078h		;8383
	call pregunta_si		;8386   ; pregunta_si: "OK?": el boton, si; mover la marca, no
	ret c			;8389
	ld de,03878h		;838a   ; en su renglon
	ld hl,084cdh		;838d   ; "NOW LOADING"
	call pinta_letras		;8390   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	ld c,00dh		;8393   ; BDOS 0Dh: empezar con el disco
	call 0f37dh		;8395   ; el BDOS: el disco
	ld c,01bh		;8398
	ld e,000h		;839a
	call 0f37dh		;839c   ; el BDOS: el disco
	call lee_arranque		;839f   ; lee_arranque: Lee el sector 0
	jr nz,op_leer_mal		;83a2   ; ¿no hay disco?
	ld hl,085f8h		;83a4   ; el nombre
	ld de,08605h		;83a7   ; 0x8605 el FCB: la ficha del fichero
	ld bc,0000dh		;83aa
	ldir		;83ad   ; el nombre al FCB
	ld h,d			;83af
	ld l,e			;83b0
	inc de			;83b1
	ld (hl),000h		;83b2   ; y lo demas del FCB, a cero
	ld bc,00017h		;83b4
	ldir		;83b7   ; y ceros detras
	ld de,08605h		;83b9   ; 0x8605 el FCB: la ficha del fichero
	ld c,00fh		;83bc   ; BDOS 0Fh: abrir un fichero
	call 0f37dh		;83be   ; el BDOS: el disco
	or a			;83c1   ; 0: abierto
	jp nz,op_leer_mal		;83c2   ; op_leer_mal: Ha fallado
	ld b,005h		;83c5   ; cinco trozos de cuatro rondas
	ld hl,00000h		;83c7
op_leer_83CA:
	push bc			;83ca
	call lee_trozo		;83cb   ; lee_trozo: Lee cuatro rondas del fichero y las lleva a la VRAM
	pop bc			;83ce
	jp c,op_leer_mal		;83cf   ; op_leer_mal: Ha fallado
	ld de,00c00h		;83d2   ; 3072 bytes
	add hl,de			;83d5
	djnz op_leer_83CA		;83d6
	call trae_de_vram		;83d8   ; trae_de_vram: Trae la ronda elegida
	ld de,03878h		;83db
	ld hl,084d9h		;83de   ; "LOAD "
	call pinta_letras		;83e1   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	ld de,06078h		;83e4
	jp dice_hecho		;83e7   ; dice_hecho: "COMPLETED", hasta que se mueva la marca
lee_trozo:		; Lee cuatro rondas del fichero y las lleva a la VRAM
	push hl			;83ea
	ld de,0b400h		;83eb   ; 0xB400 el sitio por el que pasan las rondas
	ld c,01ah		;83ee   ; BDOS 1Ah: donde leer
	call 0f37dh		;83f0   ; el BDOS: el disco
	ld de,08605h		;83f3   ; 0x8605 el FCB: la ficha del fichero
	ld hl,00c00h		;83f6   ; lo que se lee de una vez
	ld (08613h),hl		;83f9   ; 0x8613 lo que mide cada registro: 3072 bytes
	ld hl,00001h		;83fc   ; un registro
	ld c,027h		;83ff   ; BDOS 27h: leer del fichero
	call 0f37dh		;8401   ; el BDOS: el disco
	or a			;8404
	jr z,lee_trozo_840A		;8405
	pop hl			;8407
	scf			;8408   ; con acarreo: ha fallado
	ret			;8409
lee_trozo_840A:
	pop hl			;840a
	push hl			;840b
	ld de,0b400h		;840c   ; 0xB400 el sitio por el que pasan las rondas
	ld bc,00c00h		;840f
	call guarda_trozo_vram		;8412   ; guarda_trozo_vram: BC bytes de DE a la VRAM del usuario
	pop hl			;8415
	or a			;8416
	ret			;8417
op_leer_mal:		; Ha fallado
	ld de,03878h		;8418
	ld hl,084d9h		;841b   ; "LOAD "
	call pinta_letras		;841e   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	jp dice_error		;8421   ; dice_error: "ERROR"
op_guardar:		; SAVE: escribe las 20 rondas en NYAN.DAT
	ld de,06088h		;8424
	call pregunta_si		;8427   ; pregunta_si: "OK?": el boton, si; mover la marca, no
	ret c			;842a
	ld de,03888h		;842b   ; en su renglon
	ld hl,084dfh		;842e   ; "NOW SAVING"
	call pinta_letras		;8431   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	ld c,00dh		;8434   ; BDOS 0Dh: empezar con el disco
	call 0f37dh		;8436   ; el BDOS: el disco
	ld c,01bh		;8439
	ld e,000h		;843b
	call 0f37dh		;843d   ; el BDOS: el disco
	call lee_arranque		;8440   ; lee_arranque: Lee el sector 0
	jp nz,op_guardar_mal		;8443   ; op_guardar_mal: Ha fallado
	call escribe_arranque		;8446   ; ¿esta protegido?
	jp nz,op_guardar_mal		;8449   ; op_guardar_mal: Ha fallado
	ld hl,085f8h		;844c   ; 0x85F8 el nombre del fichero: NYAN.DAT
	ld de,08605h		;844f   ; 0x8605 el FCB: la ficha del fichero
	ld bc,0000dh		;8452
	ldir		;8455   ; el nombre al FCB
	ld h,d			;8457
	ld l,e			;8458
	inc de			;8459
	ld (hl),000h		;845a
	ld bc,00017h		;845c
	ldir		;845f   ; y ceros detras
	ld de,08605h		;8461   ; 0x8605 el FCB: la ficha del fichero
	ld c,016h		;8464   ; BDOS 16h: crearlo
	call 0f37dh		;8466   ; el BDOS: el disco
	or a			;8469
	jp nz,op_guardar_mal		;846a   ; op_guardar_mal: Ha fallado
	ld b,005h		;846d   ; cinco trozos de cuatro rondas
	ld hl,00000h		;846f
op_guardar_8472:
	push bc			;8472
	call guarda_trozo		;8473   ; guarda_trozo: Trae cuatro rondas de la VRAM y las escribe
	pop bc			;8476
	jp c,op_guardar_mal		;8477   ; op_guardar_mal: Ha fallado
	ld de,00c00h		;847a
	add hl,de			;847d
	djnz op_guardar_8472		;847e
	ld c,010h		;8480   ; BDOS 10h: cerrarlo
	ld de,08605h		;8482   ; 0x8605 el FCB: la ficha del fichero
	call 0f37dh		;8485   ; el BDOS: el disco
	ld de,03888h		;8488
	ld hl,084eah		;848b   ; "SAVE "
	call pinta_letras		;848e   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	ld de,06088h		;8491
	jp dice_hecho		;8494   ; dice_hecho: "COMPLETED", hasta que se mueva la marca
guarda_trozo:		; Trae cuatro rondas de la VRAM y las escribe
	push hl			;8497
	ld de,0b400h		;8498   ; 0xB400 el sitio por el que pasan las rondas
	ld bc,00c00h		;849b
	call trae_trozo_vram		;849e   ; trae_trozo_vram: BC bytes de la VRAM del usuario a DE
	pop hl			;84a1
	push hl			;84a2
	ld de,0b400h		;84a3   ; 0xB400 el sitio por el que pasan las rondas
	ld c,01ah		;84a6   ; BDOS 1Ah: donde leer
	call 0f37dh		;84a8   ; el BDOS: el disco
	ld de,08605h		;84ab   ; 0x8605 el FCB: la ficha del fichero
	ld hl,00c00h		;84ae
	ld (08613h),hl		;84b1   ; 0x8613 lo que mide cada registro: 3072 bytes
	ld hl,00001h		;84b4
	ld c,026h		;84b7   ; BDOS 26h: escribir en el fichero
	call 0f37dh		;84b9   ; el BDOS: el disco
	pop hl			;84bc
	or a			;84bd   ; ¿ha fallado?
	ret z			;84be
	scf			;84bf
	ret			;84c0
op_guardar_mal:		; Ha fallado
	ld de,03888h		;84c1
	ld hl,084eah		;84c4   ; "SAVE "
	call pinta_letras		;84c7   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	jp dice_error		;84ca   ; dice_error: "ERROR"

; ----------------------------------------------------------------------
; DATOS t_cargando: "NOW LOADING"
;   0x84cd..0x84d9  (12 bytes)
DATA_t_cargando:
	defb 04eh,04fh,057h,020h,04ch,04fh,041h,044h,049h,04eh,047h,000h	; 84cd  NOW LOADING.

; ----------------------------------------------------------------------
; DATOS t_load: "LOAD "
;   0x84d9..0x84df  (6 bytes)
DATA_t_load:
	defb 04ch,04fh,041h,044h,020h,000h	; 84d9

; ----------------------------------------------------------------------
; DATOS t_guardando: "NOW SAVING"
;   0x84df..0x84ea  (11 bytes)
DATA_t_guardando:
	defb 04eh,04fh,057h,020h,053h,041h,056h,049h,04eh,047h,000h	; 84df  NOW SAVING.

; ----------------------------------------------------------------------
; DATOS t_save: "SAVE "
;   0x84ea..0x84f0  (6 bytes)
DATA_t_save:
	defb 053h,041h,056h,045h,020h,000h	; 84ea

; ======================================================================
; CODIGO 0x84f0..0x8569  (121 bytes)
; ======================================================================


dice_error:		; "ERROR"
	ld d,060h		;84f0
	push de			;84f2
	ld hl,08585h		;84f3   ; "ERROR"
	call pinta_letras		;84f6   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	jr dice_hecho_8502		;84f9
dice_hecho:		; "COMPLETED", hasta que se mueva la marca
	push de			;84fb
	ld hl,0856dh		;84fc   ; "COMPLETED."
	call pinta_letras		;84ff   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
dice_hecho_8502:
	ei			;8502   ; con interrupciones
	halt			;8503   ; hasta el cuadro siguiente
	call 00118h		;8504   ; DMSYS: leer el teclado y los mandos
	ld a,(0c025h)		;8507   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 004h		;850a   ; 4: nadie toca nada
	jr nz,pregunta_si_853E		;850c
	jr dice_hecho_8502		;850e
pregunta_si:		; "OK?": el boton, si; mover la marca, no
	push de			;8510
	xor a			;8511
	ld (085f5h),a		;8512   ; 0x85F5 si el boton ya se habia soltado
	ld hl,08569h		;8515   ; "OK?"
	call pinta_letras		;8518   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
pregunta_si_851B:
	ei			;851b   ; con interrupciones
	halt			;851c   ; hasta el cuadro siguiente
	call 00118h		;851d   ; DMSYS: leer el teclado y los mandos
	ld a,(0c025h)		;8520   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 004h		;8523   ; ¿quieto?
	jr nz,pregunta_si_853E		;8525
	ld a,(0c024h)		;8527   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;852a   ; tiene que soltarse antes
	jr z,pregunta_si_8535		;852c
	ld a,001h		;852e
	ld (085f5h),a		;8530   ; 0x85F5 si el boton ya se habia soltado
	jr pregunta_si_851B		;8533
pregunta_si_8535:
	ld a,(085f5h)		;8535   ; 0x85F5 si el boton ya se habia soltado
	or a			;8538
	jr z,pregunta_si_851B		;8539
	pop de			;853b
	or a			;853c
	ret			;853d
pregunta_si_853E:
	pop de			;853e
	ld hl,08578h		;853f   ; 0x8578 Doce espacios: borra lo anterior
	call pinta_letras		;8542   ; pinta_letras: Un texto: hasta el cero, en D la X y en E la Y
	scf			;8545   ; con acarreo: no
	ret			;8546
escribe_arranque:		; Escribe el sector 0, para saber si el disco esta protegido
	ld c,030h		;8547   ; escribe lo mismo que ha leido
	ld de,00000h		;8549
	ld hl,00100h		;854c
	call 0f37dh		;854f   ; el BDOS: el disco
	or a			;8552
	ret			;8553
lee_arranque:		; Lee el sector 0
	ld c,01ah		;8554   ; BDOS 1Ah: donde leer
	ld de,0ae00h		;8556   ; 0xAE00 un sitio donde leer
	call 0f37dh		;8559   ; el BDOS: el disco
	ld c,02fh		;855c   ; el sector 0: el arranque
	ld de,00000h		;855e
	ld hl,00100h		;8561
	call 0f37dh		;8564   ; el sector 0
	or a			;8567
	ret			;8568

; ----------------------------------------------------------------------
; DATOS t_ok: "OK?"
;   0x8569..0x856d  (4 bytes)
DATA_t_ok:
	defb 04fh,04bh,05bh,000h	; 8569

; ----------------------------------------------------------------------
; DATOS t_hecho: "COMPLETED."
;   0x856d..0x8578  (11 bytes)
DATA_t_hecho:
	defb 043h,04fh,04dh,050h,04ch,045h,054h,045h,044h,05ch,000h	; 856d  COMPLETED\.

; ----------------------------------------------------------------------
; DATOS t_hueco: Doce espacios: borra lo anterior
;   0x8578..0x8585  (13 bytes)
DATA_t_hueco:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 8578              .

; ----------------------------------------------------------------------
; DATOS t_error: "ERROR."
;   0x8585..0x858c  (7 bytes)
DATA_t_error:
	defb 045h,052h,052h,04fh,052h,05ch,000h	; 8585

; ----------------------------------------------------------------------
; DATOS t_to: "TO"
;   0x858c..0x858f  (3 bytes)
DATA_t_to:
	defb 054h,04fh,000h	; 858c

; ----------------------------------------------------------------------
; DATOS t_menu: Los ocho renglones: X, Y y el texto. EDITOR MENU, ROUND
;   SELECT, EDIT, ROUND MOVE, ROUND CHANGE, ROUND CLEAR, LOAD, SAVE y EXIT
;   0x858f..0x85f4  (101 bytes)
DATA_t_menu:
	defb 010h,050h,045h,044h,049h,054h,04fh,052h,020h,04dh,045h,04eh,055h,000h,028h,038h	; 858f  .PEDITOR MENU.(8
	defb 052h,04fh,055h,04eh,044h,020h,053h,045h,04ch,045h,043h,054h,000h,038h,038h,045h	; 859f  ROUND SELECT.88E
	defb 044h,049h,054h,000h,048h,038h,052h,04fh,055h,04eh,044h,020h,04dh,04fh,056h,045h	; 85af  DIT.H8ROUND MOVE
	defb 000h,058h,038h,052h,04fh,055h,04eh,044h,020h,043h,048h,041h,04eh,047h,045h,000h	; 85bf  .X8ROUND CHANGE.
	defb 068h,038h,052h,04fh,055h,04eh,044h,020h,043h,04ch,045h,041h,052h,000h,078h,038h	; 85cf  h8ROUND CLEAR.x8
	defb 04ch,04fh,041h,044h,000h,088h,038h,053h,041h,056h,045h,000h,098h,038h,045h,058h	; 85df  LOAD..8SAVE..8EX
	defb 049h,054h,000h,000h,000h	; 85ef

; ----------------------------------------------------------------------
; DATOS variables_menu: La ronda de destino, el boton, la ronda y el renglon
;   0x85f4..0x85f8  (4 bytes)
DATA_variables_menu:
	defb 000h	; 85f4
	defb 000h	; 85f5
	defb 000h	; 85f6
	defb 000h	; 85f7

; ----------------------------------------------------------------------
; DATOS fichero: El nombre, como lo pide el BDOS: "NYAN    DAT"
;   0x85f8..0x8605  (13 bytes)
DATA_fichero:
	defb 000h,04eh,059h,041h,04eh,020h,020h,020h,020h,044h,041h,054h,000h	; 85f8  .NYAN    DAT.

; ----------------------------------------------------------------------
; DATOS fcb: El FCB, a cero
;   0x8605..0x862d  (40 bytes)
DATA_fcb:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8605  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8615  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8625  ........

; ======================================================================
; CODIGO 0x862d..0x8768  (315 bytes)
; ======================================================================


lee_fichero:		; Las 20 rondas del usuario, para jugarlas
	ld c,00dh		;862d   ; BDOS 0Dh: empezar con el disco
	call 0f37dh		;862f   ; el BDOS: el disco
	call lee_arranque		;8632   ; lee_arranque: Lee el sector 0
	jr nz,lee_fichero_8677		;8635
	ld c,01bh		;8637
	ld e,000h		;8639
	call 0f37dh		;863b   ; el BDOS: el disco
	ld hl,085f8h		;863e   ; 0x85F8 el nombre del fichero: NYAN.DAT
	ld de,08605h		;8641   ; 0x8605 el FCB: la ficha del fichero
	ld bc,0000dh		;8644
	ldir		;8647   ; el nombre al FCB
	ld h,d			;8649
	ld l,e			;864a
	inc de			;864b
	ld (hl),000h		;864c
	ld bc,00017h		;864e
	ldir		;8651   ; y ceros detras
	ld de,08605h		;8653   ; 0x8605 el FCB: la ficha del fichero
	ld c,00fh		;8656   ; BDOS 0Fh: abrir un fichero
	call 0f37dh		;8658   ; el BDOS: el disco
	or a			;865b
	jp nz,lee_fichero_8677		;865c
	ld b,005h		;865f   ; cinco trozos de cuatro rondas
	ld hl,00000h		;8661
lee_fichero_8664:
	push bc			;8664
	call lee_trozo		;8665   ; lee_trozo: Lee cuatro rondas del fichero y las lleva a la VRAM
	pop bc			;8668
	jp c,lee_fichero_8677		;8669
	ld de,00c00h		;866c
	add hl,de			;866f
	djnz lee_fichero_8664		;8670
	call trae_de_vram		;8672   ; trae_de_vram: Trae la ronda elegida
	or a			;8675
	ret			;8676
lee_fichero_8677:
	scf			;8677
	ret			;8678
pulsa:		; Lo que hace el boton: arriba, elegir herramienta; abajo, ponerla
	ld a,(0907ch)		;8679   ; 0x907C la Y de la mano
	or a			;867c   ; la fila de arriba
	jp nz,pone		;867d   ; pone: Pone lo que lleva la mano, segun la herramienta
	ld a,(0907dh)		;8680   ; 0x907D la X de la mano
	rrca			;8683   ; columnas de 16 puntos
	rrca			;8684
	rrca			;8685
	rrca			;8686
	and 00fh		;8687
	cp 00ah		;8689   ; PLAY
	jr c,pulsa_86A9		;868b
	cp 00ch		;868d   ; de la 12 en adelante, QUIT
	jr nc,pulsa_869C		;868f
	ld sp,(0908ah)		;8691   ; la pila de antes
	ld hl,08019h		;8695   ; a donde volver despues de probar
	push hl			;8698
	jp 04003h		;8699   ; a probarla: el modulo 20 sigue en la memoria
pulsa_869C:
	cp 00dh		;869c   ; QUIT
	ret c			;869e
	cp 00fh		;869f
	ret nc			;86a1
	ld sp,(0908ah)		;86a2   ; 0x908A la pila al entrar en el editor
	jp menu_editor		;86a6   ; menu_editor: EDITOR MENU
pulsa_86A9:
	sub 004h		;86a9   ; las herramientas empiezan en la cuarta columna
	ret c			;86ab
	cp 002h		;86ac
	jr nz,coge		;86ae   ; coge: Coge la herramienta A
	ld a,(0907fh)		;86b0   ; ¿lo lleva ya?
	cp 002h		;86b3
	jr nz,pulsa_86D4		;86b5
	ld a,(09089h)		;86b7   ; si ya lleva el torno, cambia de forma
	or a			;86ba
	jr nz,coge		;86bb   ; coge: Coge la herramienta A
	ld a,(09086h)		;86bd   ; quince formas
	inc a			;86c0
	cp 00fh		;86c1
	jr nz,pulsa_86C6		;86c3
	xor a			;86c5
pulsa_86C6:
	ld (09086h),a		;86c6   ; 0x9086 cual de las quince formas de torno
	ld e,a			;86c9
	ld d,000h		;86ca
	ld hl,088b6h		;86cc   ; que brazos tiene cada una
	add hl,de			;86cf
	ld a,(hl)			;86d0
	ld (09087h),a		;86d1   ; 0x9087 los brazos del torno que se lleva: arriba, abajo, izquierda y derecha
pulsa_86D4:
	ld a,002h		;86d4
	ld (09089h),a		;86d6   ; 0x9089 si el segundo boton ya se habia soltado
coge:		; Coge la herramienta A
	ld (0907fh),a		;86d9   ; 0x907F que herramienta se lleva
	cp 003h		;86dc   ; el gato, el ovillo, la salida y el torno van de dos en dos
	jr nc,coge_una		;86de   ; coge_una: Las de una casilla: hasta donde llega la mano
	cp 002h		;86e0
	jr nz,coge_870C		;86e2
	ld a,(0907dh)		;86e4   ; 0x907D la X de la mano
	cp 018h		;86e7
	jr nc,coge_86ED		;86e9
	ld a,018h		;86eb   ; que no se quede fuera
coge_86ED:
	cp 0e8h		;86ed
	jr c,coge_86F3		;86ef
	ld a,0e0h		;86f1
coge_86F3:
	ld (0907dh),a		;86f3   ; 0x907D la X de la mano
	ld a,(0907ch)		;86f6   ; 0x907C la Y de la mano
	cp 008h		;86f9
	jr c,coge_870C		;86fb
	cp 020h		;86fd
	jr nc,coge_8703		;86ff
	ld a,020h		;8701
coge_8703:
	cp 0a8h		;8703
	jr c,coge_8709		;8705
	ld a,0a0h		;8707
coge_8709:
	ld (0907ch),a		;8709   ; 0x907C la Y de la mano
coge_870C:
	xor a			;870c
	ld (0907eh),a		;870d   ; 0x907E si la herramienta ocupa dos casillas de lado
	ld a,0f8h		;8710   ; hasta donde llega con una herramienta de dos
	ld (09080h),a		;8712   ; 0x9080 hasta que X llega la mano
	ld a,0b8h		;8715
	ld (09081h),a		;8717   ; 0x9081 hasta que Y llega la mano
	jr pinta_herramienta		;871a   ; pinta_herramienta: El recuadro de la herramienta elegida
coge_una:		; Las de una casilla: hasta donde llega la mano
	ld a,001h		;871c
	ld (0907eh),a		;871e   ; 0x907E si la herramienta ocupa dos casillas de lado
	ld a,(0907dh)		;8721   ; 0x907D la X de la mano
	cp 0f8h		;8724
	jr c,coge_una_872D		;8726
	ld a,0e8h		;8728   ; lo mismo con las de una
	ld (0907dh),a		;872a   ; 0x907D la X de la mano
coge_una_872D:
	ld a,(0907ch)		;872d   ; 0x907C la Y de la mano
	cp 0b0h		;8730
	jr c,coge_una_8739		;8732
	ld a,0a8h		;8734
	ld (0907ch),a		;8736   ; 0x907C la Y de la mano
coge_una_8739:
	ld a,0f0h		;8739   ; hasta donde llega con una de una
	ld (09080h),a		;873b   ; 0x9080 hasta que X llega la mano
	ld a,0b0h		;873e
	ld (09081h),a		;8740   ; 0x9081 hasta que Y llega la mano
pinta_herramienta:		; El recuadro de la herramienta elegida
	ld hl,07600h		;8743   ; el sprite 0: el recuadro
	call vram_escribe		;8746   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld a,0feh		;8749
	out (c),a		;874b
	ld a,(0907fh)		;874d   ; 16 puntos por herramienta
	add a,a			;8750
	add a,a			;8751
	add a,a			;8752
	add a,a			;8753
	add a,03fh		;8754   ; el sitio del recuadro
	out (c),a		;8756
	xor a			;8758
	out (c),a		;8759
	ret			;875b
pone:		; Pone lo que lleva la mano, segun la herramienta
	cp 008h		;875c
	ret z			;875e
	ld a,(0907fh)		;875f   ; 0x907F que herramienta se lleva
	ld hl,08768h		;8762   ; 0x8768 Las seis herramientas: borrar, pared, torno, ovillo, salida y gato
	jp salta_tabla		;8765   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS herramientas: Las seis herramientas: borrar, pared, torno, ovillo,
;   salida y gato
;   0x8768..0x8774  (12 bytes)
DATA_herramientas:
	defw 08b9ah,08c2ch,08e9dh,08df5h,08e0fh,08de6h	; 8768

; ======================================================================
; CODIGO 0x8774..0x88b6  (322 bytes)
; ======================================================================


salta_tabla:		; Salta a la direccion A de la tabla HL
	add a,a			;8774   ; dos bytes por direccion
	ld e,a			;8775
	ld d,000h		;8776
	add hl,de			;8778
	ld a,(hl)			;8779
	inc hl			;877a
	ld h,(hl)			;877b
	ld l,a			;877c
	jp (hl)			;877d
pinta_mano:		; Los sprites de la mano
	ld hl,07604h		;877e
	call vram_escribe		;8781   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld a,(0907fh)		;8784   ; 0x907F que herramienta se lleva
	cp 002h		;8787   ; el torno se pinta aparte
	jp nz,mano_arriba		;8789   ; mano_arriba: En la fila de arriba, solo la mano
	ld a,(0907ch)		;878c   ; 0x907C la Y de la mano
	or a			;878f   ; en la barra de arriba no se ve
	jr nz,pinta_mano_8794		;8790
	ld a,020h		;8792
pinta_mano_8794:
	dec a			;8794
	ld (09088h),a		;8795   ; 0x9088 la Y del torno que se lleva
	out (c),a		;8798
	ld a,(0907dh)		;879a   ; 0x907D la X de la mano
	out (c),a		;879d
	ld a,00ch		;879f
	out (c),a		;87a1
	nop			;87a3
	out (c),a		;87a4
	ld a,(0907ch)		;87a6   ; la mano
	or a			;87a9
	jr nz,pinta_mano_87B9		;87aa
	add a,003h		;87ac
	out (c),a		;87ae
	ld a,(0907dh)		;87b0   ; 0x907D la X de la mano
	add a,004h		;87b3
	out (c),a		;87b5
	jr pinta_mano_87C4		;87b7
pinta_mano_87B9:
	add a,007h		;87b9
	out (c),a		;87bb
	ld a,(0907dh)		;87bd   ; 0x907D la X de la mano
	add a,008h		;87c0
	out (c),a		;87c2
pinta_mano_87C4:
	ld a,008h		;87c4   ; el recuadro
	out (c),a		;87c6
	ld hl,0760ch		;87c8
	call vram_escribe		;87cb   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld a,(09087h)		;87ce   ; 0x9087 los brazos del torno que se lleva: arriba, abajo, izquierda y derecha
	ld b,a			;87d1
	ld a,0d0h		;87d2   ; 208: no se ve
	bit 0,b		;87d4   ; ¿brazo de arriba?
	jr z,pinta_mano_87DD		;87d6
	ld a,(09088h)		;87d8   ; 0x9088 la Y del torno que se lleva
	add a,0f0h		;87db
pinta_mano_87DD:
	out (c),a		;87dd
	ld a,(0907dh)		;87df   ; 0x907D la X de la mano
	out (c),a		;87e2
	ld a,010h		;87e4
	out (c),a		;87e6
	ld a,0d0h		;87e8
	out (c),a		;87ea
	bit 1,b		;87ec   ; ¿de abajo?
	jr z,pinta_mano_87F5		;87ee
	ld a,(09088h)		;87f0   ; 0x9088 la Y del torno que se lleva
	add a,008h		;87f3
pinta_mano_87F5:
	out (c),a		;87f5
	ld a,(0907dh)		;87f7   ; 0x907D la X de la mano
	out (c),a		;87fa
	ld a,014h		;87fc
	out (c),a		;87fe
	ld a,0d0h		;8800
	out (c),a		;8802
	bit 2,b		;8804   ; ¿de la izquierda?
	jr z,pinta_mano_880B		;8806
	ld a,(09088h)		;8808   ; 0x9088 la Y del torno que se lleva
pinta_mano_880B:
	out (c),a		;880b
	ld a,(0907dh)		;880d   ; 0x907D la X de la mano
	add a,0f0h		;8810
	out (c),a		;8812
	ld a,018h		;8814
	out (c),a		;8816
	ld a,0d0h		;8818
	out (c),a		;881a
	bit 3,b		;881c   ; ¿de la derecha?
	jr z,pinta_mano_8823		;881e
	ld a,(09088h)		;8820   ; 0x9088 la Y del torno que se lleva
pinta_mano_8823:
	out (c),a		;8823
	ld a,(0907dh)		;8825   ; 0x907D la X de la mano
	add a,008h		;8828
	out (c),a		;882a
	ld a,01ch		;882c
	out (c),a		;882e
	ld a,0d0h		;8830
	out (c),a		;8832
	ld a,0d8h		;8834   ; y se acaban los sprites
	out (c),a		;8836
	ret			;8838
mano_arriba:		; En la fila de arriba, solo la mano
	ld a,(0907ch)		;8839   ; 0x907C la Y de la mano
	cp 010h		;883c
	jr nc,mano_cuadro		;883e   ; mano_cuadro: Un recuadro: de dos casillas o de una
	add a,003h		;8840
	out (c),a		;8842
	ld a,(0907dh)		;8844   ; 0x907D la X de la mano
	add a,004h		;8847
	out (c),a		;8849
	ld a,008h		;884b
	out (c),a		;884d
	nop			;884f
	out (c),a		;8850
	ld a,0d8h		;8852
	out (c),a		;8854
	ret			;8856
mano_cuadro:		; Un recuadro: de dos casillas o de una
	ld a,(0907eh)		;8857   ; 0x907E si la herramienta ocupa dos casillas de lado
	or a			;885a
	jr z,mano_cuadro_8889		;885b
	ld a,(0907ch)		;885d   ; 0x907C la Y de la mano
	dec a			;8860
	out (c),a		;8861
	ld a,(0907dh)		;8863   ; 0x907D la X de la mano
	out (c),a		;8866
	ld a,004h		;8868
	out (c),a		;886a
	nop			;886c
	out (c),a		;886d
	ld a,(0907ch)		;886f   ; 0x907C la Y de la mano
	add a,00fh		;8872
	out (c),a		;8874
	ld a,(0907dh)		;8876   ; 0x907D la X de la mano
	add a,010h		;8879
	out (c),a		;887b
	ld a,008h		;887d
	out (c),a		;887f
	nop			;8881
	out (c),a		;8882
	ld a,0d8h		;8884
	out (c),a		;8886
	ret			;8888
mano_cuadro_8889:
	ld a,(0907ch)		;8889   ; 0x907C la Y de la mano
	add a,0feh		;888c
	out (c),a		;888e
	ld a,(0907dh)		;8890   ; 0x907D la X de la mano
	dec a			;8893
	out (c),a		;8894
	xor a			;8896
	out (c),a		;8897
	nop			;8899
	out (c),a		;889a
	ld a,(0907ch)		;889c   ; 0x907C la Y de la mano
	add a,008h		;889f
	out (c),a		;88a1
	ld a,(0907dh)		;88a3   ; 0x907D la X de la mano
	add a,009h		;88a6
	out (c),a		;88a8
	ld a,008h		;88aa
	out (c),a		;88ac
	nop			;88ae
	out (c),a		;88af
	ld a,0d8h		;88b1
	out (c),a		;88b3
	ret			;88b5

; ----------------------------------------------------------------------
; DATOS formas: Las quince formas de un torno, un bit por brazo
;   0x88b6..0x88c5  (15 bytes)
DATA_formas:
	defb 00fh,001h,008h,002h,004h,009h,00ah,006h,005h,003h,00ch,00bh,00eh,007h,00dh	; 88b6  ...............

; ======================================================================
; CODIGO 0x88c5..0x8ae3  (542 bytes)
; ======================================================================


mira_boton1:		; X, SHIFT o el primer boton: la herramienta siguiente
	ld a,(0c024h)		;88c5   ; 0xC024 las teclas y los botones, sin apretar a 1
	and 030h		;88c8
	cp 020h		;88ca   ; solo ese, sin el otro
	jr z,mira_boton1_88D3		;88cc
	xor a			;88ce
	ld (0908ch),a		;88cf   ; 0x908C si el primer boton ya se habia soltado
	ret			;88d2
mira_boton1_88D3:
	ld a,(0908ch)		;88d3   ; 0x908C si el primer boton ya se habia soltado
	or a			;88d6   ; si ya estaba apretado, nada
	ret nz			;88d7
	inc a			;88d8
	ld (0908ch),a		;88d9   ; 0x908C si el primer boton ya se habia soltado
	ld a,(0907fh)		;88dc   ; 0x907F que herramienta se lleva
	inc a			;88df
	cp 006h		;88e0   ; seis herramientas
	jr nz,mira_boton1_88E5		;88e2
	xor a			;88e4
mira_boton1_88E5:
	jp coge		;88e5   ; coge: Coge la herramienta A
casilla_de_la_mano:		; Donde cae la mano dentro del mapa
	ld a,(0907ch)		;88e8   ; 0x907C la Y de la mano
	sub 008h		;88eb   ; la barra no cuenta
	ld l,a			;88ed
	ld h,000h		;88ee
	add hl,hl			;88f0   ; por cuatro, y con lo de abajo, 32 por fila
	add hl,hl			;88f1
	ld a,(0907dh)		;88f2   ; 0x907D la X de la mano
	rrca			;88f5   ; la columna: la X entre ocho
	rrca			;88f6
	rrca			;88f7
	and 01fh		;88f8
	ld e,a			;88fa
	ld d,000h		;88fb
	add hl,de			;88fd
	ld de,0b000h		;88fe   ; donde empieza el mapa
	add hl,de			;8901
	ret			;8902
sitio_de_casilla:		; Y al reves: de la casilla, el sitio en la pantalla
	ld bc,05000h		;8903   ; vuelve a contar desde cero
	add hl,bc			;8906
	ld a,l			;8907
	and 01fh		;8908
	add a,a			;890a   ; por ocho puntos
	add a,a			;890b
	add a,a			;890c
	ld d,a			;890d   ; la columna, por ocho
	ld a,l			;890e
	rr h		;890f   ; la fila, de los bits altos
	rra			;8911
	rr h		;8912
	rra			;8914
	and 0f8h		;8915
	add a,008h		;8917   ; debajo de la barra
	ld e,a			;8919
	ret			;891a
espera_vdp:		; Espera a que el VDP acabe
	call lee_estado		;891b   ; lee_estado: El registro de estado 2
	and 001h		;891e   ; el bit 0: ocupado
	jr nz,espera_vdp		;8920   ; espera_vdp: Espera a que el VDP acabe
	ret			;8922
lee_estado:		; El registro de estado 2
	di			;8923   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;8924   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;8927
	inc c			;8928
	ld a,002h		;8929   ; R#15: que estado se lee
	out (c),a		;892b
	ld a,08fh		;892d   ; R#15: que estado se lee
	out (c),a		;892f
	ld a,(0c017h)		;8931   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;8934
	inc c			;8935
	in a,(c)		;8936
	ld b,000h		;8938
	out (c),b		;893a
	ld b,08fh		;893c
	out (c),b		;893e
	ei			;8940
	ret			;8941
copia_bloque:		; Copia un bloque de la VRAM a otra parte
	push bc			;8942
	call espera_vdp		;8943   ; espera_vdp: Espera a que el VDP acabe
	di			;8946   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;8947   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;894a
	inc c			;894b
	ld a,020h		;894c   ; desde el registro 32
	out (c),a		;894e
	ld a,091h		;8950   ; R#17: desde el registro 32
	out (c),a		;8952   ; R#17: a partir de que registro
	inc c			;8954
	inc c			;8955
	out (c),h		;8956   ; copiar desde X
	xor a			;8958
	out (c),a		;8959   ; X, lo alto
	xor a			;895b
	out (c),l		;895c   ; desde Y
	inc a			;895e
	out (c),a		;895f   ; de que pagina
	xor a			;8961
	out (c),d		;8962   ; a X
	xor a			;8964
	out (c),a		;8965   ; X, lo alto
	xor a			;8967
	out (c),e		;8968   ; a Y
	xor a			;896a
	out (c),a		;896b   ; a que pagina
	pop de			;896d
	out (c),d		;896e   ; el ancho
	xor a			;8970
	out (c),a		;8971   ; el ancho, lo alto
	xor a			;8973
	out (c),e		;8974   ; el alto
	xor a			;8976
	out (c),a		;8977   ; el alto, lo alto
	xor a			;8979
	out (c),a		;897a   ; el color
	out (c),a		;897c   ; en que sentido
	ld a,0d0h		;897e   ; D0h: copiar dentro de la VRAM, byte a byte
	out (c),a		;8980   ; D0h: copiar
	ei			;8982
	ret			;8983
rellena_bloque:		; Rellena un bloque de un color
	push bc			;8984
	call espera_vdp		;8985   ; espera_vdp: Espera a que el VDP acabe
	di			;8988   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;8989   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;898c
	inc c			;898d
	ld a,024h		;898e
	out (c),a		;8990
	ld a,091h		;8992   ; R#17: desde el registro 36
	out (c),a		;8994   ; R#17: a partir de que registro
	inc c			;8996
	inc c			;8997
	out (c),h		;8998   ; a X
	xor a			;899a
	out (c),a		;899b   ; X, lo alto
	xor a			;899d
	out (c),l		;899e   ; a Y
	xor a			;89a0
	out (c),a		;89a1   ; a que pagina
	xor a			;89a3
	out (c),d		;89a4   ; el ancho
	xor a			;89a6
	out (c),a		;89a7   ; el ancho, lo alto
	xor a			;89a9
	out (c),e		;89aa   ; el alto
	xor a			;89ac
	out (c),a		;89ad   ; el alto, lo alto
	pop de			;89af
	out (c),d		;89b0   ; el color
	xor a			;89b2
	out (c),a		;89b3   ; en que sentido
	ld a,0c0h		;89b5   ; C0h: rellenar
	out (c),a		;89b7   ; y la orden: el VDP empieza
	ei			;89b9
	jp espera_vdp		;89ba   ; espera_vdp: Espera a que el VDP acabe
vram_pon:		; Un byte en la VRAM
	ex af,af'			;89bd
	call vram_escribe		;89be   ; vram_escribe: La direccion de la VRAM donde se escribe
	ex af,af'			;89c1
	out (c),a		;89c2
	ret			;89c4
vram_escribe:		; La direccion de la VRAM donde se escribe
	di			;89c5   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;89c6   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;89c9
	inc c			;89ca
	ld a,h			;89cb
	rlca			;89cc
	rlca			;89cd
	and 003h		;89ce   ; la direccion, bits 14 y 15
	out (c),a		;89d0
	ld a,08eh		;89d2   ; R#14
	out (c),a		;89d4
	nop			;89d6
	out (c),l		;89d7
	ld a,h			;89d9
	and 03fh		;89da
	or 040h		;89dc   ; 0x40: para escribir
	out (c),a		;89de
	dec c			;89e0
	ret			;89e1
a_la_vram:		; BC bytes de HL a la VRAM
	push bc			;89e2
	ex de,hl			;89e3
	call vram_escribe		;89e4   ; vram_escribe: La direccion de la VRAM donde se escribe
	ex de,hl			;89e7
	pop de			;89e8
a_la_vram_89E9:
	outi		;89e9
	dec de			;89eb
	ld a,d			;89ec   ; ¿quedan?
	or e			;89ed
	jp nz,a_la_vram_89E9		;89ee
	ret			;89f1
llena_vram:		; BC bytes iguales
	ex af,af'			;89f2
	ld d,b			;89f3
	ld e,c			;89f4
	call vram_escribe		;89f5   ; vram_escribe: La direccion de la VRAM donde se escribe
	ex af,af'			;89f8
	ld b,a			;89f9
llena_vram_89FA:
	out (c),b		;89fa   ; siempre el mismo
	dec de			;89fc
	ld a,d			;89fd
	or e			;89fe
	jr nz,llena_vram_89FA		;89ff
	ret			;8a01
guarda_en_vram:		; La ronda que se esta haciendo, a su sitio en la VRAM
	ld a,(085f6h)		;8a02   ; 0x85F6 la ronda del usuario que se toca
guarda_en_ronda:		; Lo mismo, en la ronda A
	ld b,a			;8a05
	add a,a			;8a06   ; por tres: 768 bytes cada una
	add a,b			;8a07
	ld h,a			;8a08
	ld bc,00300h		;8a09
	ld de,0b000h		;8a0c   ; 0xB000 la ronda que se esta haciendo: 24 filas de 32 casillas
guarda_trozo_vram:		; BC bytes de DE a la VRAM del usuario
	push de			;8a0f
	ld d,b			;8a10
	ld e,c			;8a11
	di			;8a12   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;8a13   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;8a16
	inc c			;8a17
	ld a,007h		;8a18   ; las rondas del usuario, desde 0x1C000
	out (c),a		;8a1a
	ld a,08eh		;8a1c   ; R#14: los bits altos de la direccion
	out (c),a		;8a1e
	xor a			;8a20
	out (c),a		;8a21
	ld a,h			;8a23
	and 03fh		;8a24
	or 040h		;8a26   ; 0x40: para escribir
	out (c),a		;8a28
	dec c			;8a2a
	pop hl			;8a2b
guarda_trozo_vram_8A2C:
	outi		;8a2c   ; un byte
	dec de			;8a2e
	ld a,d			;8a2f
	or e			;8a30
	jp nz,guarda_trozo_vram_8A2C		;8a31
	ei			;8a34
	ret			;8a35
trae_de_vram:		; Trae la ronda elegida
	ld a,(085f6h)		;8a36   ; 0x85F6 la ronda del usuario que se toca
trae_ronda:		; Trae la ronda A
	ld b,a			;8a39
	add a,a			;8a3a
	add a,b			;8a3b
	ld h,a			;8a3c
	ld bc,00300h		;8a3d
	ld de,0b000h		;8a40   ; 0xB000 la ronda que se esta haciendo: 24 filas de 32 casillas
trae_trozo_vram:		; BC bytes de la VRAM del usuario a DE
	push de			;8a43
	ld d,b			;8a44
	ld e,c			;8a45
	di			;8a46   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;8a47   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;8a4a
	inc c			;8a4b
	ld a,007h		;8a4c
	out (c),a		;8a4e
	ld a,08eh		;8a50   ; R#14: los bits altos de la direccion
	out (c),a		;8a52
	xor a			;8a54
	out (c),a		;8a55
	ld a,h			;8a57   ; para leer
	and 03fh		;8a58
	out (c),a		;8a5a
	dec c			;8a5c
	pop hl			;8a5d
trae_trozo_vram_8A5E:
	ini		;8a5e   ; un byte
	dec de			;8a60
	ld a,d			;8a61
	or e			;8a62
	jp nz,trae_trozo_vram_8A5E		;8a63
	ei			;8a66
	ret			;8a67
pinta_casilla:		; La casilla A, en D la X y en E la Y
	ld c,a			;8a68
	rrca			;8a69
	rrca			;8a6a
	and 038h		;8a6b   ; 32 casillas por fila en la hoja
	ld l,a			;8a6d
	ld a,c			;8a6e
	and 01fh		;8a6f
	add a,a			;8a71
	add a,a			;8a72
	add a,a			;8a73
	ld h,a			;8a74
	ld bc,00808h		;8a75
	jp copia_bloque		;8a78   ; copia_bloque: Copia un bloque de la VRAM a otra parte
pinta_mapa:		; Las 23 filas
	ld hl,0b000h		;8a7b   ; 0xB000 la ronda que se esta haciendo: 24 filas de 32 casillas
	ld de,00008h		;8a7e
	ld b,017h		;8a81
pinta_mapa_8A83:
	push bc			;8a83
	ld b,020h		;8a84
pinta_mapa_8A86:
	push bc			;8a86
	push hl			;8a87
	push de			;8a88
	ld a,(hl)			;8a89   ; la casilla
	call pinta_casilla		;8a8a   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8a8d
	ld a,d			;8a8e   ; ocho puntos a la derecha
	add a,008h		;8a8f
	ld d,a			;8a91
	pop hl			;8a92
	inc hl			;8a93
	pop bc			;8a94
	djnz pinta_mapa_8A86		;8a95
	ld a,e			;8a97
	add a,008h		;8a98   ; y a la fila de abajo
	ld e,a			;8a9a
	pop bc			;8a9b
	djnz pinta_mapa_8A83		;8a9c
	ret			;8a9e
limpia_todo:		; Las 20 rondas, vacias
	ld a,008h		;8a9f
	ld (0907dh),a		;8aa1   ; 0x907D la X de la mano
	xor a			;8aa4
	ld (0907ch),a		;8aa5   ; 0x907C la Y de la mano
	ld a,0f8h		;8aa8
	ld (09080h),a		;8aaa   ; 0x9080 hasta que X llega la mano
	ld a,0b8h		;8aad
	ld (09081h),a		;8aaf   ; 0x9081 hasta que Y llega la mano
	call ronda_vacia		;8ab2   ; ronda_vacia: Una ronda vacia: las paredes de fuera
	ld b,014h		;8ab5   ; 20 veces
limpia_todo_8AB7:
	push bc			;8ab7
	ld a,014h		;8ab8
	sub b			;8aba
	ld (085f6h),a		;8abb   ; 0x85F6 la ronda del usuario que se toca
	call guarda_en_vram		;8abe   ; guarda_en_vram: La ronda que se esta haciendo, a su sitio en la VRAM
	pop bc			;8ac1
	djnz limpia_todo_8AB7		;8ac2
	xor a			;8ac4
	ld (085f6h),a		;8ac5   ; 0x85F6 la ronda del usuario que se toca
	ret			;8ac8
pinta_barra:		; La fila de arriba: herramientas, PLAY y QUIT
	ld de,00000h		;8ac9
	ld hl,08ae3h		;8acc   ; lo que lleva la barra
	ld b,020h		;8acf
pinta_barra_8AD1:
	push bc			;8ad1
	push hl			;8ad2
	push de			;8ad3
	ld a,(hl)			;8ad4   ; una casilla
	call pinta_casilla		;8ad5   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8ad8
	ld a,d			;8ad9   ; ocho puntos a la derecha
	add a,008h		;8ada
	ld d,a			;8adc
	pop hl			;8add
	inc hl			;8ade
	pop bc			;8adf
	djnz pinta_barra_8AD1		;8ae0
	ret			;8ae2

; ----------------------------------------------------------------------
; DATOS barra: La fila de arriba: las herramientas, PLAY y QUIT
;   0x8ae3..0x8b03  (32 bytes)
DATA_barra:
	defb 020h,052h,044h,020h,020h,020h,020h,020h,000h,020h,010h,020h,001h,020h,029h,020h,02ah,020h,01dh,020h,050h,04ch,041h,059h,020h,020h,051h,055h,049h,054h,020h,020h	; 8ae3   RD     . . . ) * . PLAY  QUIT  

; ======================================================================
; CODIGO 0x8b03..0x8b2c  (41 bytes)
; ======================================================================


parpadea:		; Dos juegos de colores, por turnos
	ld hl,08b2ch		;8b03   ; 0x8B2C La cuenta para cambiar de colores
	inc (hl)			;8b06
	ld a,(hl)			;8b07
	ld b,a			;8b08   ; cada 16 cuadros
	and 00fh		;8b09   ; cuando la cuenta es multiplo de 16
	ret nz			;8b0b
	ld a,b			;8b0c
	and 010h		;8b0d
	add a,a			;8b0f
	ld e,a			;8b10
	ld d,000h		;8b11
	ld hl,09040h		;8b13
	add hl,de			;8b16
	di			;8b17   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;8b18   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;8b1b
	inc c			;8b1c
	ld a,002h		;8b1d   ; desde el color 2
	out (c),a		;8b1f
	ld a,090h		;8b21   ; R#16: que color
	out (c),a		;8b23
	inc c			;8b25
	ld b,00ch		;8b26   ; seis colores
	otir		;8b28
	ei			;8b2a
	ret			;8b2b

; ----------------------------------------------------------------------
; DATOS cuenta_colores: La cuenta para cambiar de colores
;   0x8b2c..0x8b2d  (1 bytes)
DATA_cuenta_colores:
	defb 000h	; 8b2c

; ======================================================================
; CODIGO 0x8b2d..0x8ce2  (437 bytes)
; ======================================================================


pinta_numero_ronda:		; El numero de la ronda elegida
	ld de,0a028h		;8b2d
	ld a,(085f6h)		;8b30   ; 0x85F6 la ronda del usuario que se toca
	inc a			;8b33
	jp pinta_numero		;8b34   ; pinta_numero: Un numero de dos cifras
pinta_numero:		; Un numero de dos cifras
	ld b,000h		;8b37
pinta_numero_8B39:
	sub 00ah		;8b39   ; las decenas
	inc b			;8b3b
	jr nc,pinta_numero_8B39		;8b3c
	dec b			;8b3e
	add a,00ah		;8b3f
	push af			;8b41
	ld a,b			;8b42   ; "0"
	add a,030h		;8b43   ; a cifra
	push de			;8b45
	call pinta_casilla		;8b46   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8b49
	ld a,d			;8b4a
	add a,008h		;8b4b
	ld d,a			;8b4d
	pop af			;8b4e
	add a,030h		;8b4f   ; de numero a cifra
	jp pinta_casilla		;8b51   ; pinta_casilla: La casilla A, en D la X y en E la Y
ronda_vacia:		; Una ronda vacia: las paredes de fuera
	ld hl,0b000h		;8b54   ; 0xB000 la ronda que se esta haciendo: 24 filas de 32 casillas
	ld de,0b001h		;8b57   ; 0xB001 la segunda casilla
	ld bc,00020h		;8b5a
	ld (hl),017h		;8b5d   ; una fila de pared
	ldir		;8b5f
	ld (hl),016h		;8b61   ; el lado de la izquierda
	inc hl			;8b63
	inc de			;8b64
	ld (hl),000h		;8b65
	ld bc,0001eh		;8b67
	ldir		;8b6a
	ld (hl),016h		;8b6c
	ex de,hl			;8b6e
	inc de			;8b6f
	ld hl,0b020h		;8b70   ; 0xB020 la segunda fila
	ld bc,00280h		;8b73
	ldir		;8b76   ; las filas de en medio, iguales
	ld hl,0b2c0h		;8b78   ; 0xB2C0 la ultima fila
	ld de,0b2c1h		;8b7b
	ld (hl),017h		;8b7e
	ld bc,0001fh		;8b80
	ldir		;8b83   ; la ultima fila, de pared
	ld a,025h		;8b85   ; las cuatro esquinas
	ld (0b000h),a		;8b87   ; 0xB000 la ronda que se esta haciendo: 24 filas de 32 casillas
	ld a,026h		;8b8a
	ld (0b01fh),a		;8b8c   ; 0xB01F la esquina de arriba a la derecha
	ld a,027h		;8b8f
	ld (0b2c0h),a		;8b91   ; 0xB2C0 la ultima fila
	ld a,028h		;8b94
	ld (0b2dfh),a		;8b96   ; 0xB2DF la esquina de abajo a la derecha
	ret			;8b99
h_borra:		; Herramienta 0: borrar
	call casilla_de_la_mano		;8b9a   ; casilla_de_la_mano: Donde cae la mano dentro del mapa
borra_casilla:		; Borra lo que haya, entero: un torno no se queda a medias
	ld a,(hl)			;8b9d
	push af			;8b9e
	ld (hl),000h		;8b9f
	push hl			;8ba1
	call junta_paredes		;8ba2   ; junta_paredes: La casilla y sus cuatro vecinas, para que las paredes se junten
	pop hl			;8ba5
	pop af			;8ba6
borra_segun:		; Segun lo que sea
	or a			;8ba7
	jr z,borra_segun_8BCA		;8ba8
	cp 008h		;8baa   ; de la 1 a la 7: un torno
	jr nc,borra_segun_8BB6		;8bac
	dec a			;8bae   ; del torno: cual de las siete piezas
	push hl			;8baf
	ld hl,08cf2h		;8bb0   ; 0x8CF2 Como se borra cada pieza de un torno
	jp salta_tabla		;8bb3   ; salta_tabla: Salta a la direccion A de la tabla HL
borra_segun_8BB6:
	cp 010h		;8bb6   ; de la 8 a la 15: ovillo o salida
	jr c,borra_dos_8BD3		;8bb8
	cp 01eh		;8bba   ; de la 16 a la 29: pared
	jr c,borra_segun_8BCA		;8bbc
	cp 020h		;8bbe
	jr c,borra_dos		;8bc0   ; borra_dos: Lo que ocupa dos por dos casillas
	cp 03eh		;8bc2   ; y el gato
	jr c,borra_segun_8BCA		;8bc4
	cp 040h		;8bc6
	jr c,borra_dos_8BD3		;8bc8
borra_segun_8BCA:
	call sitio_de_casilla		;8bca   ; sitio_de_casilla: Y al reves: de la casilla, el sitio en la pantalla
	xor a			;8bcd
	jp pinta_casilla		;8bce   ; pinta_casilla: La casilla A, en D la X y en E la Y
borra_dos:		; Lo que ocupa dos por dos casillas
	add a,0feh		;8bd1
borra_dos_8BD3:
	cp 00ch		;8bd3   ; ¿el gato?
	jr c,borra_dos_8BEB		;8bd5
	cp 010h		;8bd7
	jr c,borra_dos_8BE4		;8bd9
	ld de,00000h		;8bdb   ; ya no hay gato
	ld (09082h),de		;8bde   ; 0x9082 donde esta el gato en el mapa
	jr borra_dos_8BEB		;8be2
borra_dos_8BE4:
	ld de,00000h		;8be4   ; ya no hay salida
	ld (09084h),de		;8be7   ; 0x9084 donde esta la salida en el mapa
borra_dos_8BEB:
	and 003h		;8beb
	bit 0,a		;8bed   ; a la esquina de arriba a la izquierda
	jr z,borra_dos_8BF2		;8bef
	dec hl			;8bf1
borra_dos_8BF2:
	bit 1,a		;8bf2
	jr z,borra_cuatro		;8bf4   ; borra_cuatro: Sus cuatro casillas
	ld bc,0ffe0h		;8bf6
	add hl,bc			;8bf9
borra_cuatro:		; Sus cuatro casillas
	push hl			;8bfa
	xor a			;8bfb
	ld (hl),a			;8bfc
	inc hl			;8bfd
	ld (hl),a			;8bfe
	ld bc,0001fh		;8bff
	add hl,bc			;8c02
	ld (hl),a			;8c03
	inc hl			;8c04
	ld (hl),a			;8c05
	pop hl			;8c06
	call sitio_de_casilla		;8c07   ; sitio_de_casilla: Y al reves: de la casilla, el sitio en la pantalla
	push de			;8c0a
	xor a			;8c0b
	call pinta_casilla		;8c0c   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8c0f
	push de			;8c10
	ld a,d			;8c11
	add a,008h		;8c12
	ld d,a			;8c14
	xor a			;8c15
	call pinta_casilla		;8c16   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8c19
	ld a,e			;8c1a
	add a,008h		;8c1b
	ld e,a			;8c1d
	push de			;8c1e
	xor a			;8c1f
	call pinta_casilla		;8c20   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8c23
	ld a,d			;8c24
	add a,008h		;8c25
	ld d,a			;8c27
	xor a			;8c28
	jp pinta_casilla		;8c29   ; pinta_casilla: La casilla A, en D la X y en E la Y
h_pared:		; Herramienta 1: una pared
	call casilla_de_la_mano		;8c2c   ; casilla_de_la_mano: Donde cae la mano dentro del mapa
	push hl			;8c2f
	ld a,(hl)			;8c30
	call borra_segun		;8c31   ; borra_segun: Segun lo que sea
	pop hl			;8c34
	ld (hl),010h		;8c35   ; una pared suelta
junta_paredes:		; La casilla y sus cuatro vecinas, para que las paredes se junten
	call junta_una		;8c37   ; junta_una: Que dibujo de pared le toca, segun las que tenga al lado
	ld de,0ffe0h		;8c3a
	add hl,de			;8c3d
	call junta_una		;8c3e   ; junta_una: Que dibujo de pared le toca, segun las que tenga al lado
	ld de,0001fh		;8c41
	add hl,de			;8c44
	call junta_una		;8c45   ; junta_una: Que dibujo de pared le toca, segun las que tenga al lado
	inc hl			;8c48
	inc hl			;8c49
	call junta_una		;8c4a   ; junta_una: Que dibujo de pared le toca, segun las que tenga al lado
	ld de,0001fh		;8c4d
	add hl,de			;8c50
junta_una:		; Que dibujo de pared le toca, segun las que tenga al lado
	ld a,(hl)			;8c51
	add a,0f0h		;8c52   ; ¿es una pared?
	cp 00dh		;8c54
	jr c,junta_una_8C5E		;8c56
	add a,0f0h		;8c58
	cp 009h		;8c5a
	ld a,(hl)			;8c5c
	ret nc			;8c5d
junta_una_8C5E:
	push hl			;8c5e
	pop iy		;8c5f
	ld c,000h		;8c61   ; ningun lado de momento
	ld a,(iy-020h)		;8c63   ; la de arriba
	add a,0f0h		;8c66
	cp 00dh		;8c68
	jr c,junta_una_8C72		;8c6a
	add a,0f0h		;8c6c
	cp 009h		;8c6e
	jr nc,junta_una_8C74		;8c70
junta_una_8C72:
	set 0,c		;8c72   ; arriba
junta_una_8C74:
	ld a,(iy+020h)		;8c74   ; la casilla de abajo
	add a,0f0h		;8c77
	cp 00dh		;8c79
	jr c,junta_una_8C83		;8c7b
	add a,0f0h		;8c7d
	cp 009h		;8c7f
	jr nc,junta_una_8C85		;8c81
junta_una_8C83:
	set 1,c		;8c83   ; abajo
junta_una_8C85:
	ld a,(iy-001h)		;8c85   ; la de la izquierda
	add a,0f0h		;8c88
	cp 00dh		;8c8a
	jr c,junta_una_8C94		;8c8c
	add a,0f0h		;8c8e
	cp 009h		;8c90
	jr nc,junta_una_8C96		;8c92
junta_una_8C94:
	set 2,c		;8c94   ; a la izquierda
junta_una_8C96:
	ld a,(iy+001h)		;8c96   ; la de la derecha
	add a,0f0h		;8c99
	cp 00dh		;8c9b
	jr c,junta_una_8CA5		;8c9d
	add a,0f0h		;8c9f
	cp 009h		;8ca1
	jr nc,junta_una_8CA7		;8ca3
junta_una_8CA5:
	set 3,c		;8ca5   ; a la derecha
junta_una_8CA7:
	ld a,l			;8ca7
	and 01fh		;8ca8   ; en la primera columna no hay nadie a la izquierda
	jr nz,junta_una_8CAE		;8caa
	res 2,c		;8cac
junta_una_8CAE:
	cp 01fh		;8cae   ; ni a la derecha en la ultima
	jr nz,junta_una_8CB4		;8cb0
	res 3,c		;8cb2
junta_una_8CB4:
	push hl			;8cb4
	ex de,hl			;8cb5
	ld hl,0b01fh		;8cb6   ; 0xB01F la esquina de arriba a la derecha
	or a			;8cb9
	sbc hl,de		;8cba
	jr c,junta_una_8CC0		;8cbc
	res 0,c		;8cbe
junta_una_8CC0:
	ld hl,0b2c0h		;8cc0   ; 0xB2C0 la ultima fila
	or a			;8cc3
	sbc hl,de		;8cc4
	jr nc,junta_una_8CCA		;8cc6
	res 1,c		;8cc8
junta_una_8CCA:
	ld b,000h		;8cca
	ld hl,08ce2h		;8ccc   ; el dibujo, por la suma de los cuatro
	add hl,bc			;8ccf
	ld a,(hl)			;8cd0
	ld (iy+000h),a		;8cd1   ; la casilla
	push iy		;8cd4
	pop hl			;8cd6
	call sitio_de_casilla		;8cd7   ; sitio_de_casilla: Y al reves: de la casilla, el sitio en la pantalla
	ld a,(iy+000h)		;8cda   ; la casilla
	call pinta_casilla		;8cdd   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop hl			;8ce0
	ret			;8ce1

; ----------------------------------------------------------------------
; DATOS paredes: Que dibujo de pared toca, segun por que lados siga
;   0x8ce2..0x8cf2  (16 bytes)
DATA_paredes:
	defb 010h,022h,021h,016h,024h,01bh,019h,013h,023h,01ah,018h,014h,017h,011h,012h,015h	; 8ce2  ."!.$...#.......

; ----------------------------------------------------------------------
; DATOS borradores: Como se borra cada pieza de un torno
;   0x8cf2..0x8d00  (14 bytes)
DATA_borradores:
	defw 08d0ch,08d5dh,08d99h,08d6fh,08d81h,08dabh,08d8dh	; 8cf2

; ======================================================================
; CODIGO 0x8d00..0x8dd6  (214 bytes)
; ======================================================================


vacia_casilla:		; Vacia una casilla
	push hl			;8d00
	ld (hl),000h		;8d01
	call sitio_de_casilla		;8d03   ; sitio_de_casilla: Y al reves: de la casilla, el sitio en la pantalla
	xor a			;8d06
	call pinta_casilla		;8d07   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop hl			;8d0a
	ret			;8d0b
borra_eje:		; Un eje: con sus brazos
	pop hl			;8d0c
	push hl			;8d0d
	pop iy		;8d0e
	ld a,(iy-040h)		;8d10   ; dos mas arriba
	cp 002h		;8d13   ; ¿la punta del brazo de arriba?
	jr nz,borra_eje_8D27		;8d15
	push hl			;8d17
	ld de,0ffe0h		;8d18
	add hl,de			;8d1b
	call vacia_casilla		;8d1c   ; vacia_casilla: Vacia una casilla
	ld de,0ffe0h		;8d1f
	add hl,de			;8d22
	call vacia_casilla		;8d23   ; vacia_casilla: Vacia una casilla
	pop hl			;8d26
borra_eje_8D27:
	ld a,(iy+040h)		;8d27   ; dos mas abajo
	cp 004h		;8d2a   ; ¿la del de abajo?
	jr nz,borra_eje_8D3E		;8d2c
	push hl			;8d2e
	ld de,00020h		;8d2f
	add hl,de			;8d32
	call vacia_casilla		;8d33   ; vacia_casilla: Vacia una casilla
	ld de,00020h		;8d36
	add hl,de			;8d39
	call vacia_casilla		;8d3a   ; vacia_casilla: Vacia una casilla
	pop hl			;8d3d
borra_eje_8D3E:
	ld a,(iy-002h)		;8d3e   ; dos a la izquierda
	cp 005h		;8d41   ; ¿la del de la izquierda?
	jr nz,borra_eje_8D4F		;8d43
	dec hl			;8d45
	dec hl			;8d46
	call vacia_casilla		;8d47   ; vacia_casilla: Vacia una casilla
	inc hl			;8d4a
	call vacia_casilla		;8d4b   ; vacia_casilla: Vacia una casilla
	inc hl			;8d4e
borra_eje_8D4F:
	ld a,(iy+002h)		;8d4f   ; dos a la derecha
	cp 007h		;8d52   ; ¿la del de la derecha?
	ret nz			;8d54
	inc hl			;8d55
	call vacia_casilla		;8d56   ; vacia_casilla: Vacia una casilla
	inc hl			;8d59
	jp vacia_casilla		;8d5a   ; vacia_casilla: Vacia una casilla
borra_arriba:		; El brazo de arriba
	pop hl			;8d5d
borra_arriba_8D5E:
	call vacia_casilla		;8d5e   ; vacia_casilla: Vacia una casilla
	ld de,00020h		;8d61
	add hl,de			;8d64
	call vacia_casilla		;8d65   ; vacia_casilla: Vacia una casilla
	ld de,00020h		;8d68
	add hl,de			;8d6b
	jp borra_eje_solo		;8d6c   ; borra_eje_solo: Si al eje no le quedan brazos, tambien se borra
borra_abajo:		; El de abajo
	pop hl			;8d6f
borra_abajo_8D70:
	call vacia_casilla		;8d70   ; vacia_casilla: Vacia una casilla
	ld de,0ffe0h		;8d73
	add hl,de			;8d76
	call vacia_casilla		;8d77   ; vacia_casilla: Vacia una casilla
	ld de,0ffe0h		;8d7a
	add hl,de			;8d7d
	jp borra_eje_solo		;8d7e   ; borra_eje_solo: Si al eje no le quedan brazos, tambien se borra
borra_izquierda:		; El de la izquierda
	pop hl			;8d81
borra_izquierda_8D82:
	call vacia_casilla		;8d82   ; vacia_casilla: Vacia una casilla
	inc hl			;8d85
	call vacia_casilla		;8d86   ; vacia_casilla: Vacia una casilla
	inc hl			;8d89
	jp borra_eje_solo		;8d8a   ; borra_eje_solo: Si al eje no le quedan brazos, tambien se borra
borra_derecha:		; El de la derecha
	pop hl			;8d8d
borra_derecha_8D8E:
	call vacia_casilla		;8d8e   ; vacia_casilla: Vacia una casilla
	dec hl			;8d91
	call vacia_casilla		;8d92   ; vacia_casilla: Vacia una casilla
	dec hl			;8d95
	jp borra_eje_solo		;8d96   ; borra_eje_solo: Si al eje no le quedan brazos, tambien se borra
borra_medio_alto:		; El medio de un brazo de pie: ¿arriba o abajo?
	pop hl			;8d99
	ld de,0ffe0h		;8d9a
	add hl,de			;8d9d
	ld a,(hl)			;8d9e
	cp 002h		;8d9f   ; ¿era el de arriba?
	jp z,borra_arriba_8D5E		;8da1
	ld de,00040h		;8da4
	add hl,de			;8da7
	jp borra_abajo_8D70		;8da8
borra_medio_ancho:		; El medio de un brazo tumbado
	pop hl			;8dab
	dec hl			;8dac   ; la de la izquierda
	ld a,(hl)			;8dad
	cp 005h		;8dae   ; ¿era ese brazo?
	jp z,borra_izquierda_8D82		;8db0
	inc hl			;8db3
	inc hl			;8db4
	jp borra_derecha_8D8E		;8db5
borra_eje_solo:		; Si al eje no le quedan brazos, tambien se borra
	push hl			;8db8
	pop iy		;8db9
	ld a,(iy-020h)		;8dbb   ; la de arriba
	cp 003h		;8dbe   ; 3: el medio de un brazo de pie
	ret z			;8dc0
	ld a,(iy+020h)		;8dc1   ; la casilla de abajo
	cp 003h		;8dc4
	ret z			;8dc6
	ld a,(iy-001h)		;8dc7   ; la de la izquierda
	cp 006h		;8dca   ; 6: el de uno tumbado
	ret z			;8dcc
	ld a,(iy+001h)		;8dcd   ; la de la derecha
	cp 006h		;8dd0
	ret z			;8dd2
	jp vacia_casilla		;8dd3   ; vacia_casilla: Vacia una casilla

; ----------------------------------------------------------------------
; DATOS d_gato: Las cuatro casillas del gato
;   0x8dd6..0x8dda  (4 bytes)
DATA_d_gato:
	defb 01eh,01fh,03eh,03fh	; 8dd6

; ----------------------------------------------------------------------
; DATOS d_ovillo: Las del ovillo
;   0x8dda..0x8dde  (4 bytes)
DATA_d_ovillo:
	defb 008h,009h,00ah,00bh	; 8dda

; ----------------------------------------------------------------------
; DATOS d_salida: Las de la salida
;   0x8dde..0x8de2  (4 bytes)
DATA_d_salida:
	defb 00ch,00dh,00eh,00fh	; 8dde

; ----------------------------------------------------------------------
; DATOS d_nada: Cuatro ceros, sin usar
;   0x8de2..0x8de6  (4 bytes)
DATA_d_nada:
	defb 000h,000h,000h,000h	; 8de2

; ======================================================================
; CODIGO 0x8de6..0x8f1c  (310 bytes)
; ======================================================================


h_gato:		; Herramienta 5: donde empieza el gato
	ld hl,(09082h)		;8de6   ; 0x9082 donde esta el gato en el mapa
	call quita_el_de_antes		;8de9   ; quita_el_de_antes: Solo puede haber uno: borra el que habia
	ld (09082h),hl		;8dec   ; 0x9082 donde esta el gato en el mapa
	ld hl,08dd6h		;8def   ; 0x8DD6 Las cuatro casillas del gato
	jp pone_dos		;8df2   ; pone_dos: Pone algo de dos por dos casillas
h_ovillo:		; Herramienta 3: un ovillo
	ld hl,08ddah		;8df5   ; 0x8DDA Las del ovillo
	jp pone_dos		;8df8   ; pone_dos: Pone algo de dos por dos casillas
quita_el_de_antes:		; Solo puede haber uno: borra el que habia
	ld a,h			;8dfb
	or l			;8dfc
	jp z,casilla_de_la_mano		;8dfd   ; casilla_de_la_mano: Donde cae la mano dentro del mapa
	push hl			;8e00
	call casilla_de_la_mano		;8e01   ; casilla_de_la_mano: Donde cae la mano dentro del mapa
	pop de			;8e04
	push hl			;8e05
	or a			;8e06
	sbc hl,de		;8e07
	ex de,hl			;8e09
	call nz,borra_cuatro		;8e0a   ; borra el de antes
	pop hl			;8e0d
	ret			;8e0e
h_salida:		; Herramienta 4: la salida
	ld hl,(09084h)		;8e0f   ; 0x9084 donde esta la salida en el mapa
	call quita_el_de_antes		;8e12   ; quita_el_de_antes: Solo puede haber uno: borra el que habia
	ld (09084h),hl		;8e15   ; 0x9084 donde esta la salida en el mapa
	ld hl,08ddeh		;8e18   ; 0x8DDE Las de la salida
pone_dos:		; Pone algo de dos por dos casillas
	push hl			;8e1b
	ld a,(hl)			;8e1c
	push af			;8e1d
	call casilla_de_la_mano		;8e1e   ; casilla_de_la_mano: Donde cae la mano dentro del mapa
	pop af			;8e21
	push hl			;8e22
	cp (hl)			;8e23   ; ¿ya esta ahi?
	jr z,pone_dos_8E3E		;8e24
	push hl			;8e26   ; borra las cuatro casillas de debajo
	call borra_casilla		;8e27   ; borra_casilla: Borra lo que haya, entero: un torno no se queda a medias
	pop hl			;8e2a
	inc hl			;8e2b
	push hl			;8e2c
	call borra_casilla		;8e2d   ; borra_casilla: Borra lo que haya, entero: un torno no se queda a medias
	pop hl			;8e30
	ld de,0001fh		;8e31   ; la fila de abajo
	add hl,de			;8e34
	push hl			;8e35
	call borra_casilla		;8e36   ; borra_casilla: Borra lo que haya, entero: un torno no se queda a medias
	pop hl			;8e39
	inc hl			;8e3a
	call borra_casilla		;8e3b   ; borra_casilla: Borra lo que haya, entero: un torno no se queda a medias
pone_dos_8E3E:
	pop de			;8e3e
	pop hl			;8e3f
	push hl			;8e40
	ldi		;8e41
	ldi		;8e43
	ex de,hl			;8e45
	ld bc,0001eh		;8e46
	add hl,bc			;8e49
	ex de,hl			;8e4a
	ldi		;8e4b
	ldi		;8e4d
	pop hl			;8e4f
	ld a,(0907ch)		;8e50   ; 0x907C la Y de la mano
	ld e,a			;8e53
	ld a,(0907dh)		;8e54   ; 0x907D la X de la mano
	ld d,a			;8e57
	ld a,(hl)			;8e58   ; la casilla de arriba a la izquierda, en la pantalla
	inc hl			;8e59
	push hl			;8e5a
	push de			;8e5b
	call pinta_casilla		;8e5c   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8e5f
	pop hl			;8e60
	ld b,(hl)			;8e61
	inc hl			;8e62
	push hl			;8e63
	push de			;8e64
	ld a,d			;8e65
	add a,008h		;8e66
	ld d,a			;8e68
	ld a,b			;8e69
	call pinta_casilla		;8e6a   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8e6d
	ld a,e			;8e6e
	add a,008h		;8e6f
	ld e,a			;8e71
	pop hl			;8e72
	ld a,(hl)			;8e73   ; y las dos de abajo
	inc hl			;8e74
	push hl			;8e75
	push de			;8e76
	call pinta_casilla		;8e77   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop de			;8e7a
	pop hl			;8e7b
	ld a,d			;8e7c
	add a,008h		;8e7d
	ld d,a			;8e7f
	ld a,(hl)			;8e80
	jp pinta_casilla		;8e81   ; pinta_casilla: La casilla A, en D la X y en E la Y
pone_casilla:		; Una casilla, quitando lo que hubiera
	ex af,af'			;8e84
	push hl			;8e85
	ld a,(hl)			;8e86
	call borra_segun		;8e87   ; borra_segun: Segun lo que sea
	pop hl			;8e8a
	push hl			;8e8b
	ex af,af'			;8e8c
	ld (hl),a			;8e8d
	ex af,af'			;8e8e
	call junta_paredes		;8e8f   ; junta_paredes: La casilla y sus cuatro vecinas, para que las paredes se junten
	pop hl			;8e92
	push hl			;8e93
	call sitio_de_casilla		;8e94   ; sitio_de_casilla: Y al reves: de la casilla, el sitio en la pantalla
	ex af,af'			;8e97
	call pinta_casilla		;8e98   ; pinta_casilla: La casilla A, en D la X y en E la Y
	pop hl			;8e9b
	ret			;8e9c
h_torno:		; Herramienta 2: un torno, con los brazos que lleve la mano
	call casilla_de_la_mano		;8e9d   ; casilla_de_la_mano: Donde cae la mano dentro del mapa
	ld a,001h		;8ea0   ; el eje
	call pone_casilla		;8ea2   ; pone_casilla: Una casilla, quitando lo que hubiera
	ld a,(09087h)		;8ea5   ; 0x9087 los brazos del torno que se lleva: arriba, abajo, izquierda y derecha
	bit 0,a		;8ea8   ; ¿arriba?
	jr z,h_torno_8EC0		;8eaa
	push hl			;8eac
	ld de,0ffc0h		;8ead
	add hl,de			;8eb0
	ld a,002h		;8eb1   ; la punta
	call pone_casilla		;8eb3   ; pone_casilla: Una casilla, quitando lo que hubiera
	ld de,00020h		;8eb6
	add hl,de			;8eb9
	ld a,003h		;8eba   ; y el medio
	call pone_casilla		;8ebc   ; pone_casilla: Una casilla, quitando lo que hubiera
	pop hl			;8ebf
h_torno_8EC0:
	ld a,(09087h)		;8ec0   ; 0x9087 los brazos del torno que se lleva: arriba, abajo, izquierda y derecha
	bit 1,a		;8ec3   ; ¿abajo?
	jr z,h_torno_8EDB		;8ec5
	push hl			;8ec7
	ld de,00040h		;8ec8
	add hl,de			;8ecb
	ld a,004h		;8ecc
	call pone_casilla		;8ece   ; pone_casilla: Una casilla, quitando lo que hubiera
	ld de,0ffe0h		;8ed1
	add hl,de			;8ed4
	ld a,003h		;8ed5
	call pone_casilla		;8ed7   ; pone_casilla: Una casilla, quitando lo que hubiera
	pop hl			;8eda
h_torno_8EDB:
	ld a,(09087h)		;8edb   ; 0x9087 los brazos del torno que se lleva: arriba, abajo, izquierda y derecha
	bit 2,a		;8ede   ; ¿a la izquierda?
	jr z,h_torno_8EF0		;8ee0
	dec hl			;8ee2
	dec hl			;8ee3
	ld a,005h		;8ee4
	call pone_casilla		;8ee6   ; pone_casilla: Una casilla, quitando lo que hubiera
	inc hl			;8ee9
	ld a,006h		;8eea
	call pone_casilla		;8eec   ; pone_casilla: Una casilla, quitando lo que hubiera
	inc hl			;8eef
h_torno_8EF0:
	ld a,(09087h)		;8ef0   ; 0x9087 los brazos del torno que se lleva: arriba, abajo, izquierda y derecha
	bit 3,a		;8ef3   ; ¿a la derecha?
	jr z,h_torno_8F03		;8ef5
	inc hl			;8ef7
	ld a,006h		;8ef8
	call pone_casilla		;8efa   ; pone_casilla: Una casilla, quitando lo que hubiera
	inc hl			;8efd
	ld a,007h		;8efe
	call pone_casilla		;8f00   ; pone_casilla: Una casilla, quitando lo que hubiera
h_torno_8F03:
	ret			;8f03
desempaqueta:		; Datos comprimidos, a la VRAM: 0 acaba, con el bit 7 un byte repetido
	ld a,(hl)			;8f04
	inc hl			;8f05
	or a			;8f06
	ret z			;8f07   ; 0: se acabo
	bit 7,a		;8f08
	jr nz,desempaqueta_8F11		;8f0a
	ld b,a			;8f0c
	otir		;8f0d   ; tantos bytes tal cual
	jr desempaqueta		;8f0f   ; desempaqueta: Datos comprimidos, a la VRAM: 0 acaba, con el bit 7 un byte repetido
desempaqueta_8F11:
	and 07fh		;8f11
	ld b,a			;8f13   ; cuantas veces
	ld a,(hl)			;8f14
	inc hl			;8f15
desempaqueta_8F16:
	out (c),a		;8f16
	djnz desempaqueta_8F16		;8f18
	jr desempaqueta		;8f1a   ; desempaqueta: Datos comprimidos, a la VRAM: 0 acaba, con el bit 7 un byte repetido

; ----------------------------------------------------------------------
; DATOS dibujos_mano: Ocho dibujos de sprite: recuadros, mano y brazos
;   0x8f1c..0x901c  (256 bytes)
DATA_dibujos_mano:
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h,080h,0ffh,000h,000h,000h,000h,000h,000h	; 8f1c  ................
	defb 0c0h,040h,040h,040h,040h,040h,040h,040h,040h,0c0h,000h,000h,000h,000h,000h,000h	; 8f2c  .@@@@@@@@.......
	defb 0ffh,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0ffh	; 8f3c  ................
	defb 0ffh,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0ffh	; 8f4c  ................
	defb 0f0h,0c0h,0a0h,090h,088h,004h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f6c  ................
	defb 03ch,042h,081h,081h,081h,081h,042h,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; 8f7c  <B....B<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f8c  ................
	defb 000h,018h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h	; 8f9c  ..$$$$$$$$$$$$$$
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fac  ................
	defb 024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,024h,018h,000h	; 8fbc  $$$$$$$$$$$$$$..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fcc  ................
	defb 000h,000h,03fh,040h,040h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fdc  ..?@@?..........
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fec  ................
	defb 000h,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ffc  ................
	defb 000h,000h,0fch,002h,002h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 900c  ................

; ----------------------------------------------------------------------
; DATOS colores_negro: Todo negro
;   0x901c..0x903c  (32 bytes)
DATA_colores_negro:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 901c
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 902c

; ----------------------------------------------------------------------
; DATOS colores_editor: Los 16 colores del editor
;   0x903c..0x905c  (32 bytes)
DATA_colores_editor:
	defw 00770h,00000h,00000h,00206h,00770h,00000h,00770h,00206h	; 903c
	defw 00274h,00474h,00570h,00775h,00206h,00333h,00555h,00777h	; 904c

; ----------------------------------------------------------------------
; DATOS colores_editor_2: Los mismos con los ovillos y la salida cambiados
;   0x905c..0x907c  (32 bytes)
DATA_colores_editor_2:
	defw 00770h,00000h,00206h,00000h,00000h,00770h,00206h,00770h	; 905c
	defw 00274h,00474h,00570h,00775h,00206h,00333h,00555h,00777h	; 906c

; ----------------------------------------------------------------------
; DATOS variables_mano: Las variables del editor
;   0x907c..0x908d  (17 bytes)
DATA_variables_mano:
	defb 000h	; 907c
	defb 000h	; 907d
	defb 000h	; 907e
	defb 000h	; 907f
	defb 000h	; 9080
	defb 000h	; 9081
	defb 000h	; 9082
	defb 000h	; 9083
	defb 000h	; 9084
	defb 000h	; 9085
	defb 00eh	; 9086
	defb 00fh	; 9087
	defb 000h	; 9088
	defb 000h	; 9089
	defb 000h	; 908a
	defb 000h	; 908b
	defb 000h	; 908c

; ----------------------------------------------------------------------
; DATOS portada_dibujo: La portada, comprimida: 256 x 192 puntos de SCREEN 5
;   0x908d..0xab36  (6825 bytes)
DATA_portada_dibujo:
	defb 0ffh,0cch,0ffh,0cch,09ch,0cch,001h,0cah,0ffh,0cch,001h,0cah,0ffh,0cch,001h,0cah,0ceh,0cch,083h,0ffh,002h,000h,00ch,0ach,0cch,002h,0aah,0ach,0cah,0cch,003h,0cfh	; 908d  ................................
	defb 0ffh,0ffh,083h,000h,082h,0ffh,001h,0f0h,0abh,0cch,002h,0aah,0ach,0c9h,0cch,002h,0cfh,0f0h,087h,000h,002h,00fh,0f0h,0aah,0cch,082h,0aah,0c8h,0cch,002h,0cfh,0f0h	; 90ad  ................................
	defb 089h,000h,002h,00fh,0f0h,0a8h,0cch,003h,0cah,0aah,0aah,0c7h,0cch,002h,0cfh,0f0h,08bh,000h,002h,00fh,000h,0a7h,0cch,003h,0cah,0aah,0aah,0c7h,0cch,001h,0f0h,08dh	; 90cd  ................................
	defb 000h,002h,0f0h,00ch,0a3h,0cch,001h,0cah,088h,0aah,001h,0ach,0b2h,0cch,001h,0cah,08fh,0cch,001h,0cfh,08eh,000h,002h,00fh,000h,0a4h,0cch,088h,0aah,0b3h,0cch,001h	; 90ed  ................................
	defb 0cah,08fh,0cch,001h,0f0h,08fh,000h,001h,0f0h,0a4h,0cch,001h,0cah,086h,0aah,001h,0ach,0b3h,0cch,001h,0cah,08eh,0cch,001h,0cfh,090h,000h,001h,00fh,0a5h,0cch,086h	; 910d  ................................
	defb 0aah,0b4h,0cch,002h,0aah,0ach,08dh,0cch,001h,0cfh,086h,000h,001h,009h,083h,099h,001h,090h,086h,000h,001h,0fch,0a4h,0cch,001h,0cah,084h,0aah,001h,0ach,0b4h,0cch	; 912d  ................................
	defb 002h,0aah,0ach,08dh,0cch,001h,0f0h,085h,000h,087h,099h,085h,000h,001h,00fh,0a5h,0cch,084h,0aah,0b5h,0cch,082h,0aah,08dh,0cch,001h,0f0h,084h,000h,089h,099h,085h	; 914d  ................................
	defb 000h,001h,0fch,0a3h,0cch,001h,0cah,084h,0aah,0b4h,0cch,003h,0cah,0aah,0aah,08ch,0cch,001h,0cfh,084h,000h,001h,009h,089h,099h,001h,090h,084h,000h,001h,0fch,0a3h	; 916d  ................................
	defb 0cch,001h,0cah,084h,0aah,001h,0ach,0b3h,0cch,003h,0cah,0aah,0aah,08ch,0cch,001h,00fh,084h,000h,08bh,099h,084h,000h,001h,00fh,08dh,0cch,001h,0cah,095h,0cch,006h	; 918d  ................................
	defb 0cah,0aah,0ach,0aah,0aah,0ach,094h,0cch,001h,0cah,09bh,0cch,001h,0cah,088h,0aah,001h,0ach,088h,0cch,001h,0f0h,083h,000h,001h,009h,08bh,099h,001h,090h,083h,000h	; 91ad  ................................
	defb 001h,00fh,08dh,0cch,001h,0cah,095h,0cch,082h,0aah,004h,0cch,0cah,0aah,0ach,094h,0cch,001h,0cah,09ch,0cch,088h,0aah,089h,0cch,001h,0f0h,083h,000h,08dh,099h,084h	; 91cd  ................................
	defb 000h,001h,0fch,08ch,0cch,001h,0cah,095h,0cch,006h,0aah,0ach,0cch,0cch,0aah,0aah,094h,0cch,001h,0cah,09ch,0cch,001h,0cah,086h,0aah,001h,0ach,089h,0cch,001h,0f0h	; 91ed  ................................
	defb 083h,000h,08dh,099h,001h,090h,083h,000h,001h,0fch,08ch,0cch,002h,0aah,0ach,094h,0cch,001h,0aah,083h,0cch,002h,0cah,0aah,094h,0cch,002h,0aah,0ach,09ch,0cch,086h	; 920d  ................................
	defb 0aah,089h,0cch,001h,0cfh,083h,000h,001h,009h,08dh,099h,001h,090h,083h,000h,001h,00fh,08ch,0cch,002h,0aah,0ach,093h,0cch,002h,0cah,0ach,084h,0cch,001h,0aah,094h	; 922d  ................................
	defb 0cch,002h,0aah,0ach,09ch,0cch,001h,0cah,084h,0aah,001h,0ach,089h,0cch,001h,0cfh,083h,000h,001h,009h,08eh,099h,083h,000h,001h,00fh,08ch,0cch,082h,0aah,099h,0cch	; 924d  ................................
	defb 001h,0cah,094h,0cch,082h,0aah,09dh,0cch,084h,0aah,08ah,0cch,001h,0cfh,083h,000h,001h,009h,085h,099h,003h,090h,000h,000h,086h,099h,083h,000h,001h,00fh,08bh,0cch	; 926d  ................................
	defb 003h,0cah,0aah,0aah,0adh,0cch,003h,0cah,0aah,0aah,09ch,0cch,001h,0cah,084h,0aah,08ah,0cch,001h,0cfh,083h,000h,085h,099h,001h,090h,084h,000h,085h,099h,001h,090h	; 928d  ................................
	defb 083h,000h,001h,0fch,08ah,0cch,003h,0cah,0aah,0aah,0adh,0cch,003h,0cah,0aah,0aah,09ch,0cch,001h,0cah,084h,0aah,001h,0ach,089h,0cch,001h,0cfh,083h,000h,085h,099h	; 92ad  ................................
	defb 001h,090h,084h,000h,085h,099h,001h,090h,083h,000h,001h,0fch,089h,0cch,087h,0aah,001h,0ach,0a6h,0cch,001h,0cah,088h,0aah,001h,0ach,098h,0cch,006h,0cah,0aah,0ach	; 92cd  ................................
	defb 0aah,0aah,0ach,089h,0cch,001h,0cfh,083h,000h,085h,099h,085h,000h,001h,009h,084h,099h,001h,090h,083h,000h,001h,0f0h,089h,0cch,087h,0aah,0a8h,0cch,088h,0aah,099h	; 92ed  ................................
	defb 0cch,082h,0aah,004h,0cch,0cah,0aah,0ach,089h,0cch,001h,0cfh,083h,000h,085h,099h,085h,000h,001h,009h,085h,099h,083h,000h,001h,00fh,089h,0cch,086h,0aah,001h,0ach	; 930d  ................................
	defb 0a8h,0cch,001h,0cah,086h,0aah,001h,0ach,099h,0cch,006h,0aah,0ach,0cch,0cch,0aah,0aah,089h,0cch,001h,0cfh,083h,000h,085h,099h,085h,000h,001h,009h,085h,099h,083h	; 932d  ................................
	defb 000h,001h,00fh,089h,0cch,086h,0aah,0aah,0cch,086h,0aah,09ah,0cch,001h,0aah,083h,0cch,002h,0cah,0aah,08ah,0cch,004h,0f0h,000h,000h,009h,084h,099h,085h,000h,001h	; 934d  ................................
	defb 009h,085h,099h,083h,000h,001h,00fh,089h,0cch,001h,0cah,084h,0aah,001h,0ach,0aah,0cch,001h,0cah,084h,0aah,001h,0ach,099h,0cch,002h,0cah,0ach,084h,0cch,001h,0aah	; 936d  ................................
	defb 08ah,0cch,004h,0f0h,000h,000h,009h,084h,099h,085h,000h,001h,009h,085h,099h,083h,000h,001h,00fh,08ah,0cch,084h,0aah,0ach,0cch,084h,0aah,0a0h,0cch,001h,0cah,08ah	; 938d  ................................
	defb 0cch,004h,0f0h,000h,000h,009h,084h,099h,001h,090h,084h,000h,086h,099h,083h,000h,001h,00fh,089h,0cch,001h,05ah,084h,0aah,0abh,055h,001h,05ah,084h,0aah,08eh,055h	; 93ad  .....................Z...U.Z...U
	defb 003h,05fh,0ffh,0ffh,09ah,055h,004h,0fch,0cch,0cch,0c9h,084h,099h,001h,09ch,084h,0cch,085h,099h,001h,09ch,083h,0cch,001h,0cfh,089h,055h,001h,05ah,084h,0aah,001h	; 93cd  ._...U....................U.Z...
	defb 0a5h,0aah,055h,001h,05ah,084h,0aah,001h,0a5h,08bh,055h,006h,05fh,0ffh,0fch,0cch,0cch,0ffh,099h,055h,001h,05fh,083h,0cch,085h,099h,003h,09ch,0cch,0cch,086h,099h	; 93ed  ..U.Z.....U._......U._..........
	defb 001h,09ch,083h,0cch,001h,0f5h,089h,055h,006h,05ah,0aah,0a5h,0aah,0aah,0a5h,0aah,055h,006h,05ah,0aah,0a5h,0aah,0aah,0a5h,08ah,055h,002h,05fh,0fch,085h,0cch,001h	; 940d  .......U.Z......U.Z......U._....
	defb 0ffh,098h,055h,001h,05fh,083h,0cch,08eh,099h,001h,09ch,083h,0cch,001h,0f5h,089h,055h,082h,0aah,004h,055h,05ah,0aah,0a5h,0aah,055h,082h,0aah,004h,055h,05ah,0aah	; 942d  ..U._...........U...UZ...U...UZ.
	defb 0a5h,089h,055h,002h,05fh,0fch,087h,0cch,001h,0f5h,097h,055h,001h,05fh,083h,0cch,08eh,099h,084h,0cch,001h,0f5h,089h,055h,006h,0aah,0a5h,055h,055h,0aah,0aah,08ah	; 944d  ..U._......U._.........U...UU...
	defb 055h,003h,05fh,0ffh,0f5h,09dh,055h,006h,0aah,0a5h,055h,055h,0aah,0aah,089h,055h,001h,0fch,088h,0cch,001h,0cfh,097h,055h,001h,05fh,083h,0cch,001h,0c9h,08dh,099h	; 946d  U._...U...UU...U.......U._......
	defb 083h,0cch,001h,0cfh,08ah,055h,001h,0aah,083h,055h,002h,05ah,0aah,089h,055h,005h,0ffh,0fch,0cch,0cfh,0f5h,09ch,055h,001h,0aah,083h,055h,002h,05ah,0aah,088h,055h	; 948d  .....U...U.Z..U.......U...U.Z..U
	defb 001h,05fh,08ah,0cch,001h,0f5h,090h,055h,001h,05fh,085h,0ffh,005h,055h,0fch,0cch,0cch,0c9h,08ch,099h,001h,09ch,083h,0cch,001h,0cfh,08ah,055h,001h,0a5h,084h,055h	; 94ad  ._.....U._...U.............U...U
	defb 001h,0aah,088h,055h,001h,0ffh,084h,0cch,001h,0cfh,09bh,055h,002h,05ah,0a5h,084h,055h,001h,0aah,088h,055h,001h,0fch,08ah,0cch,001h,0cfh,08fh,055h,002h,0ffh,0fch	; 94cd  ...U.......U.Z..U...U.......U...
	defb 085h,0cch,002h,0ffh,0fch,083h,0cch,08ch,099h,001h,09ch,083h,0cch,001h,0cfh,08fh,055h,001h,05ah,087h,055h,001h,05fh,086h,0cch,001h,0f5h,086h,055h,085h,0ffh,001h	; 94ed  ................U.Z.U._.....U...
	defb 0f5h,094h,055h,001h,05ah,087h,055h,001h,05fh,084h,0cch,004h,0bbh,0b9h,099h,09ch,083h,0cch,001h,0cfh,08eh,055h,001h,0ffh,088h,0cch,001h,0cfh,083h,0cch,001h,0c9h	; 950d  ..U.Z.U._............U..........
	defb 08bh,099h,084h,0cch,001h,0f5h,097h,055h,001h,0fch,086h,0cch,001h,0cfh,084h,055h,082h,0ffh,085h,0cch,002h,0cfh,0ffh,09bh,055h,001h,0fch,083h,0cch,006h,099h,09bh	; 952d  .......U.......U........U.......
	defb 0bbh,099h,099h,09ch,083h,0cch,001h,0f5h,08ch,055h,001h,0ffh,08eh,0cch,08bh,099h,084h,0cch,001h,0f5h,096h,055h,001h,05fh,088h,0cch,004h,0f5h,055h,055h,0ffh,089h	; 954d  .........U...........U._....UU..
	defb 0cch,001h,0ffh,09ah,055h,007h,0fch,0cch,0cch,0cbh,099h,099h,0bbh,083h,099h,083h,0cch,001h,0f5h,08bh,055h,001h,0ffh,08fh,0cch,001h,0c9h,089h,099h,001h,09ch,083h	; 956d  ....U...............U...........
	defb 0cch,001h,0cfh,097h,055h,001h,0fch,088h,0cch,003h,0f5h,055h,0ffh,08bh,0cch,001h,0ffh,098h,055h,001h,05fh,083h,0cch,007h,0bbh,0b9h,099h,09bh,0b9h,099h,099h,083h	; 958d  ....U......U......U._...........
	defb 0cch,001h,0f5h,08ah,055h,001h,0ffh,091h,0cch,088h,099h,001h,09ch,084h,0cch,001h,0f5h,096h,055h,001h,05fh,089h,0cch,002h,0cfh,05fh,08dh,0cch,001h,0f5h,097h,055h	; 95ad  ....U.............U._...._.....U
	defb 00fh,0fch,0cch,0cch,0c9h,09bh,0bbh,099h,09bh,0bbh,099h,099h,09ch,0cch,0cch,0f5h,088h,055h,082h,0ffh,093h,0cch,086h,099h,001h,09ch,084h,0cch,001h,0cfh,097h,055h	; 95cd  .................U.............U
	defb 001h,05fh,084h,0cch,082h,099h,005h,09ch,0cch,0cch,0cfh,0fch,08dh,0cch,001h,0cfh,096h,055h,001h,05fh,083h,0cch,082h,099h,00ah,0bbh,0b9h,099h,0bbh,099h,099h,09ch	; 95ed  ._...............U._............
	defb 0cch,0cch,0f5h,087h,055h,001h,0ffh,096h,0cch,001h,0c9h,083h,099h,086h,0cch,001h,0f5h,097h,055h,001h,0fch,083h,0cch,001h,0c9h,083h,099h,003h,09ch,0cch,0cfh,08fh	; 960d  ....U.............U.............
	defb 0cch,001h,0f5h,095h,055h,001h,0fch,083h,0cch,00ch,0b9h,099h,09bh,0bbh,099h,0bbh,0b9h,099h,09ch,0cch,0cch,0f5h,086h,055h,001h,0ffh,089h,0cch,084h,099h,001h,09ch	; 962d  ....U..................U........
	defb 092h,0cch,001h,0cfh,098h,055h,001h,0fch,083h,0cch,084h,099h,001h,09ch,091h,0cch,001h,0cfh,095h,055h,010h,0fch,0cch,0cch,0cbh,0bbh,099h,099h,0bbh,099h,09bh,0b9h	; 964d  .....U.............U............
	defb 099h,09ch,0cch,0cch,0f5h,085h,055h,001h,05fh,089h,0cch,001h,0c9h,085h,099h,001h,09ch,084h,0cch,083h,099h,001h,09ch,08ah,0cch,001h,0ffh,096h,055h,001h,05fh,083h	; 966d  ......U._...................U._.
	defb 0cch,001h,0c9h,085h,099h,087h,0cch,084h,099h,001h,09ch,085h,0cch,001h,0cfh,084h,055h,083h,0ffh,08dh,055h,001h,05fh,083h,0cch,00dh,099h,0bbh,0b9h,099h,0bbh,0b9h	; 968d  ................U...U._.........
	defb 09bh,0bbh,099h,09ch,0cch,0cch,0f5h,085h,055h,001h,0fch,088h,0cch,001h,0c9h,087h,099h,083h,0cch,001h,0c9h,085h,099h,001h,09ch,089h,0cch,001h,0f5h,095h,055h,001h	; 96ad  ........U.....................U.
	defb 05fh,083h,0cch,086h,099h,085h,0cch,001h,0c9h,087h,099h,085h,0cch,004h,0f5h,055h,055h,0ffh,083h,0cch,001h,0ffh,08ch,055h,00dh,0fch,0cch,0cch,0c9h,099h,09bh,0bbh	; 96cd  _..............UU......U........
	defb 099h,09bh,0b9h,099h,0bbh,099h,083h,0cch,001h,0f5h,084h,055h,001h,05fh,088h,0cch,001h,0c9h,088h,099h,083h,0cch,087h,099h,001h,09ch,088h,0cch,001h,0cfh,095h,055h	; 96ed  ...........U._.................U
	defb 001h,0fch,083h,0cch,086h,099h,084h,0cch,001h,0c9h,089h,099h,084h,0cch,003h,0f5h,055h,05fh,085h,0cch,001h,0f5h,083h,055h,085h,0ffh,003h,0f5h,055h,05fh,083h,0cch	; 970d  ................U_.....U....U_..
	defb 00ah,0cbh,099h,099h,0bbh,099h,09bh,0bbh,099h,0bbh,0b9h,083h,0cch,001h,0f5h,084h,055h,001h,0fch,087h,0cch,001h,0c9h,089h,099h,083h,0cch,089h,099h,001h,09ch,087h	; 972d  ................U...............
	defb 0cch,001h,0f5h,094h,055h,004h,0fch,0cch,0cch,0c9h,086h,099h,083h,0cch,001h,0c9h,08ah,099h,001h,09ch,083h,0cch,003h,0cfh,055h,0fch,085h,0cch,004h,0cfh,055h,055h	; 974d  ....U...................U.....UU
	defb 0ffh,085h,0cch,003h,0cfh,0f5h,05fh,083h,0cch,00ah,0bbh,099h,099h,0bbh,0b9h,099h,0bbh,099h,0bbh,0bch,083h,0cch,001h,0f5h,083h,055h,001h,05fh,088h,0cch,08ah,099h	; 976d  ......_..................U._....
	defb 083h,0cch,08bh,099h,086h,0cch,001h,0f5h,088h,055h,001h,05ah,08bh,055h,004h,0fch,0cch,0cch,0c9h,086h,099h,083h,0cch,08ch,099h,083h,0cch,002h,0cfh,05fh,086h,0cch	; 978d  .........U.Z.U..............._..
	defb 003h,0cfh,055h,05fh,087h,0cch,002h,0cfh,0fch,083h,0cch,009h,0bbh,0b9h,099h,09bh,0bbh,099h,09bh,0b9h,09bh,083h,0cch,001h,0cfh,084h,055h,001h,0fch,086h,0cch,001h	; 97ad  ..U_......................U.....
	defb 0c9h,08bh,099h,083h,0cch,08ch,099h,001h,09ch,084h,0cch,001h,0cfh,088h,055h,001h,05ah,08ah,055h,001h,05fh,083h,0cch,087h,099h,082h,0cch,001h,0c9h,08ch,099h,005h	; 97cd  ..............U.Z.U._...........
	defb 09ch,0cch,0cch,0cfh,05fh,087h,0cch,002h,0f5h,0fch,088h,0cch,00dh,0fch,0cch,0cch,0c9h,09bh,0bbh,099h,099h,0bbh,099h,09bh,0b9h,09ch,083h,0cch,001h,0cfh,084h,055h	; 97ed  ...._..........................U
	defb 001h,0fch,084h,0cch,001h,0c9h,08dh,099h,083h,0cch,08eh,099h,083h,0cch,001h,0cfh,088h,055h,001h,05ah,08ah,055h,001h,05fh,083h,0cch,087h,099h,082h,0cch,08dh,099h	; 980d  .................U.Z.U._........
	defb 001h,09ch,083h,0cch,001h,0fch,087h,0cch,001h,0cfh,08ch,0cch,009h,0c9h,099h,0bbh,0b9h,099h,09bh,0b9h,09bh,0bbh,084h,0cch,001h,0f5h,083h,055h,001h,05fh,084h,0cch	; 982d  ...........................U._..
	defb 001h,0c9h,08eh,099h,083h,0cch,08eh,099h,004h,09ch,0cch,0cch,0cfh,088h,055h,002h,0aah,0a5h,089h,055h,004h,05fh,0cch,0cch,0c9h,086h,099h,003h,09ch,0cch,0c9h,08eh	; 984d  ..............U....U._..........
	defb 099h,083h,0cch,001h,0fch,087h,0cch,001h,0cfh,08ch,0cch,082h,099h,007h,09bh,0bbh,099h,09bh,0b9h,099h,0bch,083h,0cch,001h,0cfh,084h,055h,001h,05fh,084h,0cch,001h	; 986d  ..........................U._...
	defb 0c9h,08dh,099h,001h,09ch,083h,0cch,001h,0c9h,08dh,099h,001h,09ch,083h,0cch,001h,0f5h,087h,055h,002h,0aah,0a5h,089h,055h,004h,0fch,0cch,0cch,0c9h,086h,099h,002h	; 988d  ..................U....U........
	defb 09ch,0cch,08fh,099h,083h,0cch,001h,0fch,083h,0cch,002h,0c9h,099h,087h,0cch,082h,099h,086h,0cch,008h,0b9h,099h,099h,0bbh,0b9h,099h,0bbh,099h,084h,0cch,001h,0f5h	; 98ad  ................................
	defb 084h,055h,001h,0fch,084h,0cch,08eh,099h,001h,09ch,083h,0cch,001h,0c9h,08eh,099h,083h,0cch,001h,0f5h,087h,055h,082h,0aah,089h,055h,003h,0fch,0cch,0cch,087h,099h	; 98cd  .U...................U...U......
	defb 082h,0cch,08fh,099h,001h,09ch,086h,0cch,082h,099h,001h,09ch,085h,0cch,084h,099h,085h,0cch,008h,0bbh,0b9h,099h,09bh,0bbh,099h,0bbh,0bch,083h,0cch,001h,0cfh,085h	; 98ed  ................................
	defb 055h,001h,0fch,084h,0cch,08eh,099h,085h,0cch,08eh,099h,083h,0cch,001h,0f5h,086h,055h,003h,05ah,0aah,0aah,089h,055h,003h,0fch,0cch,0cch,087h,099h,002h,0cch,0c9h	; 990d  U...............U.Z...U.........
	defb 08fh,099h,001h,09ch,085h,0cch,084h,099h,084h,0cch,001h,0c9h,084h,099h,001h,09ch,083h,0cch,008h,0cbh,0bbh,0bbh,099h,099h,0bbh,0b9h,09bh,084h,0cch,001h,0f5h,085h	; 992d  ................................
	defb 055h,001h,0fch,083h,0cch,001h,0c9h,08dh,099h,001h,09ch,085h,0cch,001h,0c9h,08dh,099h,083h,0cch,001h,0f5h,086h,055h,003h,05ah,0aah,0aah,088h,055h,001h,05fh,083h	; 994d  U.....................U.Z...U._.
	defb 0cch,086h,099h,003h,09ch,0cch,0c9h,08fh,099h,001h,09ch,084h,0cch,001h,0c9h,084h,099h,084h,0cch,001h,0c9h,084h,099h,001h,09ch,083h,0cch,008h,0c9h,09bh,0bbh,0b9h	; 996d  ................................
	defb 099h,09bh,0bbh,09ch,083h,0cch,001h,0cfh,086h,055h,001h,0fch,083h,0cch,001h,0c9h,08dh,099h,087h,0cch,08dh,099h,083h,0cch,001h,0f5h,083h,055h,001h,05ah,085h,0aah	; 998d  .........U.................U.Z..
	defb 088h,055h,001h,05fh,083h,0cch,086h,099h,003h,09ch,0cch,0c9h,08fh,099h,001h,09ch,084h,0cch,001h,0c9h,084h,099h,001h,09ch,083h,0cch,086h,099h,083h,0cch,008h,0c9h	; 99ad  .U._............................
	defb 099h,09bh,0bbh,0b9h,099h,0bbh,0bch,083h,0cch,001h,0f5h,086h,055h,001h,0fch,083h,0cch,001h,0c9h,08dh,099h,087h,0cch,08dh,099h,083h,0cch,001h,0f5h,084h,055h,085h	; 99cd  ............U.................U.
	defb 0aah,088h,055h,001h,05fh,083h,0cch,086h,099h,082h,0cch,001h,0c9h,08fh,099h,085h,0cch,001h,0c9h,084h,099h,001h,09ch,083h,0cch,086h,099h,083h,0cch,007h,0c9h,099h	; 99ed  ..U._...........................
	defb 099h,0bbh,0bbh,099h,09bh,083h,0cch,001h,0cfh,087h,055h,001h,0fch,083h,0cch,001h,0c9h,08ch,099h,001h,09ch,087h,0cch,001h,0c9h,08ch,099h,083h,0cch,001h,0f5h,084h	; 9a0d  ..........U.....................
	defb 055h,001h,05ah,084h,0aah,088h,055h,004h,05fh,0cch,0cch,0c9h,086h,099h,083h,0cch,087h,099h,084h,0cch,083h,099h,001h,09ch,085h,0cch,001h,0c9h,084h,099h,001h,09ch	; 9a2d  U.Z...U._.......................
	defb 083h,0cch,086h,099h,083h,0cch,001h,0c9h,083h,099h,003h,0bbh,0b9h,09ch,083h,0cch,001h,0f5h,087h,055h,001h,0fch,083h,0cch,001h,0c9h,08ch,099h,001h,09ch,087h,0cch	; 9a4d  ...................U............
	defb 001h,0c9h,08bh,099h,001h,09ch,083h,0cch,001h,0f5h,085h,055h,084h,0aah,088h,055h,004h,05fh,0cch,0cch,0c9h,086h,099h,083h,0cch,086h,099h,08fh,0cch,085h,099h,002h	; 9a6d  ...........U...U._..............
	defb 0cch,0c9h,087h,099h,083h,0cch,001h,0bbh,083h,099h,006h,09bh,0bbh,0bch,0cch,0cch,0cfh,088h,055h,001h,0fch,084h,0cch,08ch,099h,001h,09ch,087h,0cch,001h,0c9h,08bh	; 9a8d  ..................U.............
	defb 099h,083h,0cch,001h,0cfh,086h,055h,001h,05ah,083h,0aah,088h,055h,004h,05fh,0cch,0cch,0c9h,085h,099h,001h,09ch,083h,0cch,001h,0c9h,084h,099h,001h,09ch,08fh,0cch	; 9aad  ......U.Z...U._.................
	defb 085h,099h,001h,0c9h,087h,099h,001h,09ch,083h,0cch,082h,0bbh,083h,099h,001h,0bbh,083h,0cch,001h,0cfh,088h,055h,001h,05fh,084h,0cch,08ch,099h,089h,0cch,085h,099h	; 9acd  .....................U._........
	defb 002h,09ch,0c9h,083h,099h,001h,09ch,083h,0cch,001h,0cfh,087h,055h,083h,0aah,088h,044h,004h,0f5h,055h,055h,059h,085h,099h,001h,095h,084h,055h,083h,099h,091h,055h	; 9aed  ............U...D..UUY.....U...U
	defb 08dh,099h,001h,095h,083h,055h,083h,0bbh,083h,099h,083h,055h,001h,0f4h,087h,044h,003h,04fh,0ffh,0f5h,083h,055h,001h,059h,08bh,099h,084h,055h,001h,0f5h,084h,055h	; 9b0d  .....U.....U...D.O...U.Y...U...U
	defb 086h,099h,004h,055h,059h,099h,095h,084h,055h,001h,0f4h,086h,044h,001h,04ah,083h,0aah,088h,044h,004h,0f5h,055h,055h,059h,085h,099h,001h,095h,098h,055h,08dh,099h	; 9b2d  ...UY...U...D.J...D..UUY.....U..
	defb 084h,055h,001h,099h,083h,0bbh,082h,099h,083h,055h,001h,0f4h,086h,044h,002h,04fh,0f5h,085h,055h,001h,059h,085h,099h,001h,059h,085h,099h,084h,055h,001h,0f5h,084h	; 9b4d  .U.......U...D.O..U.Y...Y...U...
	defb 055h,086h,099h,088h,055h,001h,0f4h,086h,044h,001h,04ah,083h,0aah,088h,044h,003h,0f5h,055h,055h,086h,099h,001h,095h,093h,055h,001h,0ffh,084h,055h,001h,059h,08ch	; 9b6d  U...U...D.J...D..UU.....U...U.Y.
	defb 099h,001h,095h,083h,055h,082h,099h,083h,0bbh,001h,095h,083h,055h,001h,0f4h,086h,044h,001h,0f5h,087h,055h,085h,099h,001h,059h,085h,099h,083h,055h,002h,05fh,04fh	; 9b8d  ....U.......U...D...U...Y...U._O
	defb 084h,055h,086h,099h,001h,095h,086h,055h,001h,05fh,087h,044h,004h,04ah,0aah,0a4h,0aah,088h,044h,003h,0f5h,055h,055h,086h,099h,08dh,055h,001h,0ffh,085h,055h,003h	; 9bad  .U.....U._.D.J....D..UU...U...U.
	defb 0ffh,044h,0f5h,083h,055h,001h,059h,08dh,099h,082h,055h,001h,059h,083h,099h,082h,0bbh,00bh,0b5h,055h,055h,05fh,044h,04fh,0ffh,0ffh,044h,044h,04fh,089h,055h,082h	; 9bcd  .D..U.Y...U.Y......UU_DO..DDO.U.
	defb 099h,003h,095h,055h,059h,084h,099h,001h,095h,083h,055h,002h,05fh,04fh,084h,055h,086h,099h,001h,095h,086h,055h,001h,0f4h,087h,044h,082h,0aah,002h,044h,04ah,088h	; 9bed  ...UY.....U._O.U.....U...D...DJ.
	defb 044h,003h,0f5h,055h,055h,086h,099h,08bh,055h,00bh,05fh,0ffh,044h,0ffh,0f5h,055h,055h,0ffh,044h,044h,04fh,084h,055h,08dh,099h,003h,095h,055h,059h,084h,099h,00ch	; 9c0d  D..UU...U._.D..UU.DDO.U....UY...
	defb 09bh,0b5h,055h,055h,05fh,04fh,0f5h,055h,055h,0ffh,044h,0f5h,08dh,055h,085h,099h,001h,095h,083h,055h,002h,05fh,04fh,084h,055h,086h,099h,001h,095h,085h,055h,001h	; 9c2d  ..UU_O.UU.D..U.....U._O.U.....U.
	defb 05fh,088h,044h,002h,0aah,0a4h,08ah,044h,003h,0f5h,055h,055h,086h,099h,08ah,055h,002h,05fh,0f4h,083h,044h,003h,04fh,0ffh,0ffh,084h,044h,001h,0f5h,083h,055h,08dh	; 9c4d  _.D....D..UU...U._..D.O...D...U.
	defb 099h,003h,095h,055h,059h,085h,099h,005h,095h,055h,055h,05fh,0f5h,084h,055h,002h,0f4h,0f5h,08dh,055h,085h,099h,001h,095h,083h,055h,002h,05fh,04fh,084h,055h,086h	; 9c6d  ...UY....UU_..U....U.....U._O.U.
	defb 099h,001h,095h,085h,055h,001h,0f4h,088h,044h,001h,0aah,08bh,044h,003h,0f5h,055h,055h,086h,099h,089h,055h,002h,05fh,0f4h,08bh,044h,004h,0f5h,055h,055h,059h,08eh	; 9c8d  ....U...D...D..UU...U._..D..UUY.
	defb 099h,002h,055h,059h,085h,099h,083h,055h,001h,05fh,085h,055h,001h,05fh,08eh,055h,085h,099h,001h,095h,083h,055h,002h,05fh,04fh,084h,055h,086h,099h,001h,095h,084h	; 9cad  ..UY...U._.U._.U.....U._O.U.....
	defb 055h,001h,0ffh,088h,044h,002h,04ah,0a4h,08bh,044h,003h,0f5h,055h,055h,086h,099h,089h,055h,001h,0f4h,086h,044h,082h,0ffh,004h,0f4h,044h,044h,04fh,083h,055h,087h	; 9ccd  U...D.J..D..UU...U...D....DDO.U.
	defb 099h,003h,095h,055h,059h,085h,099h,002h,055h,059h,085h,099h,089h,055h,001h,05fh,08dh,055h,001h,059h,085h,099h,001h,095h,083h,055h,002h,05fh,04fh,084h,055h,086h	; 9ced  ...UY...UY...U._.U.Y.....U._O.U.
	defb 099h,005h,095h,055h,055h,05fh,0ffh,096h,044h,003h,0f5h,055h,055h,086h,099h,089h,055h,001h,0f4h,084h,044h,00bh,04fh,0ffh,055h,055h,05fh,0ffh,044h,0f5h,055h,055h	; 9d0d  ...UU_..D..UU...U...D.O.UU_.D.UU
	defb 059h,086h,099h,001h,095h,083h,055h,001h,059h,084h,099h,002h,055h,059h,085h,099h,08dh,055h,082h,099h,083h,055h,002h,05fh,0ffh,083h,055h,001h,059h,085h,099h,001h	; 9d2d  Y.....U.Y...UY...U...U._..U.Y...
	defb 095h,083h,055h,002h,05fh,04fh,084h,055h,086h,099h,004h,095h,055h,055h,0f4h,097h,044h,003h,0f5h,055h,055h,086h,099h,089h,055h,001h,05fh,083h,044h,002h,04fh,0f5h	; 9d4d  ..U._O.U....UU..D..UU...U._.D.O.
	defb 085h,055h,001h,0ffh,083h,055h,001h,059h,086h,099h,001h,095h,084h,055h,084h,099h,002h,055h,059h,085h,099h,08ch,055h,004h,059h,099h,099h,095h,083h,055h,005h,0f4h	; 9d6d  .U...U.Y.....U...UY...U.Y....U..
	defb 0f5h,055h,055h,059h,085h,099h,001h,095h,084h,055h,001h,0f5h,084h,055h,086h,099h,004h,095h,055h,055h,0f4h,097h,044h,003h,0f5h,055h,055h,086h,099h,083h,055h,003h	; 9d8d  .UUY.....U...U....UU..D..UU...U.
	defb 059h,099h,099h,084h,055h,004h,0ffh,044h,044h,0f5h,08ah,055h,087h,099h,001h,095h,084h,055h,084h,099h,002h,055h,059h,085h,099h,08ch,055h,084h,099h,083h,055h,001h	; 9dad  Y...U..DD..U.....U...UY...U...U.
	defb 0ffh,083h,055h,001h,059h,086h,099h,089h,055h,086h,099h,004h,095h,055h,055h,0f4h,097h,044h,003h,0f5h,055h,055h,086h,099h,082h,055h,001h,059h,083h,099h,001h,095h	; 9dcd  ..U.Y...U....UU..D..UU...U.Y....
	defb 084h,055h,082h,0ffh,08bh,055h,088h,099h,083h,055h,085h,099h,002h,055h,059h,085h,099h,085h,055h,082h,099h,001h,095h,084h,055h,084h,099h,004h,095h,055h,055h,05fh	; 9ded  .U...U...U...UY...U.....U....UU_
	defb 083h,055h,001h,059h,086h,099h,088h,055h,001h,059h,086h,099h,083h,055h,001h,0f4h,097h,044h,003h,0f5h,055h,055h,086h,099h,082h,055h,085h,099h,091h,055h,088h,099h	; 9e0d  .U.Y...U.Y...U...D..UU...U...U..
	defb 082h,055h,001h,059h,085h,099h,002h,055h,059h,085h,099h,001h,095h,083h,055h,001h,059h,083h,099h,084h,055h,084h,099h,004h,095h,055h,055h,05fh,083h,055h,001h,059h	; 9e2d  .U.Y...UY.....U.Y...U....UU_.U.Y
	defb 086h,099h,001h,095h,087h,055h,001h,059h,086h,099h,083h,055h,001h,0f4h,097h,044h,003h,0f5h,055h,055h,086h,099h,002h,095h,055h,085h,099h,001h,095h,090h,055h,088h	; 9e4d  .....U.Y...U...D..UU....U.....U.
	defb 099h,082h,055h,001h,059h,085h,099h,002h,055h,059h,085h,099h,001h,095h,083h,055h,001h,059h,083h,099h,001h,095h,083h,055h,084h,099h,001h,095h,086h,055h,001h,059h	; 9e6d  ..U.Y...UY.....U.Y.....U.....U.Y
	defb 087h,099h,087h,055h,001h,059h,086h,099h,083h,055h,001h,0f4h,097h,044h,003h,0f5h,055h,055h,086h,099h,002h,095h,059h,085h,099h,001h,095h,090h,055h,004h,059h,099h	; 9e8d  ...U.Y...U...D..UU....Y.....U.Y.
	defb 099h,059h,084h,099h,003h,095h,055h,059h,084h,099h,003h,095h,055h,059h,085h,099h,001h,095h,083h,055h,084h,099h,004h,095h,055h,055h,059h,085h,099h,086h,055h,001h	; 9ead  .Y....UY....UY.....U....UUY...U.
	defb 059h,087h,099h,001h,095h,086h,055h,087h,099h,083h,055h,001h,0f4h,097h,044h,004h,0f5h,055h,055h,059h,085h,099h,002h,095h,059h,086h,099h,088h,055h,082h,099h,087h	; 9ecd  Y.....U...U...D..UUY....Y...U...
	defb 055h,003h,099h,095h,059h,084h,099h,003h,095h,055h,059h,084h,099h,082h,055h,001h,059h,086h,099h,083h,055h,084h,099h,004h,095h,055h,055h,059h,085h,099h,086h,055h	; 9eed  U...Y....UY...U.Y...U....UUY...U
	defb 001h,059h,087h,099h,001h,095h,086h,055h,087h,099h,083h,055h,001h,0f4h,097h,044h,004h,04fh,055h,055h,059h,085h,099h,002h,095h,059h,087h,099h,086h,055h,084h,099h	; 9f0d  .Y.....U...U...D.OUUY....Y...U..
	defb 088h,055h,001h,059h,085h,099h,082h,055h,083h,099h,004h,095h,055h,055h,059h,086h,099h,003h,095h,055h,059h,084h,099h,004h,095h,055h,055h,059h,085h,099h,083h,055h	; 9f2d  .U.Y...U....UUY....UY....UUY...U
	defb 001h,0f5h,083h,055h,088h,099h,085h,055h,001h,059h,086h,099h,001h,095h,083h,055h,001h,0f4h,097h,044h,004h,04fh,055h,055h,059h,086h,099h,001h,059h,088h,099h,084h	; 9f4d  ...U...U.Y.....U...D.OUUY...Y...
	defb 055h,001h,059h,085h,099h,087h,055h,001h,059h,085h,099h,082h,055h,003h,059h,099h,095h,083h,055h,001h,059h,087h,099h,001h,055h,085h,099h,004h,095h,055h,055h,059h	; 9f6d  U.Y...U.Y...U.Y...U.Y...U....UUY
	defb 085h,099h,083h,055h,001h,0f5h,083h,055h,089h,099h,084h,055h,087h,099h,004h,095h,055h,055h,05fh,098h,044h,004h,04fh,055h,055h,059h,086h,099h,001h,059h,08ah,099h	; 9f8d  ...U...U...U....UU_.D.OUUY...Y..
	defb 002h,095h,059h,086h,099h,001h,095h,087h,055h,085h,099h,088h,055h,001h,059h,08eh,099h,082h,055h,001h,059h,085h,099h,083h,055h,001h,0ffh,083h,055h,08ah,099h,082h	; 9fad  ..Y.....U...U.Y...U.Y...U...U...
	defb 055h,088h,099h,004h,095h,055h,055h,05fh,098h,044h,004h,04fh,055h,055h,059h,086h,099h,001h,095h,092h,099h,001h,095h,087h,055h,085h,099h,001h,095h,087h,055h,001h	; 9fcd  U....UU_.D.OUUY.........U.....U.
	defb 059h,08eh,099h,082h,055h,086h,099h,083h,055h,001h,0ffh,083h,055h,001h,059h,093h,099h,004h,095h,055h,055h,05fh,098h,044h,001h,04fh,083h,055h,086h,099h,002h,095h	; 9fed  Y...U...U...U.Y....UU_.D.O.U....
	defb 059h,092h,099h,087h,055h,085h,099h,001h,095h,088h,055h,096h,099h,083h,055h,005h,0f4h,0f5h,055h,055h,059h,093h,099h,083h,055h,001h,05fh,099h,044h,003h,0f5h,055h	; a00d  Y...U.....U...U...UUY...U._.D..U
	defb 055h,087h,099h,001h,059h,092h,099h,083h,055h,001h,0ffh,083h,055h,001h,059h,084h,099h,001h,095h,088h,055h,096h,099h,083h,055h,002h,0f4h,0f5h,083h,055h,093h,099h	; a02d  U...Y...U...U.Y.....U...U....U..
	defb 083h,055h,001h,0f4h,099h,044h,003h,0f5h,055h,055h,087h,099h,001h,055h,092h,099h,083h,055h,001h,0ffh,083h,055h,001h,059h,084h,099h,001h,095h,085h,055h,003h,0f5h	; a04d  .U...D..UU...U...U...U.Y.....U..
	defb 055h,055h,096h,099h,083h,055h,002h,0f4h,04fh,083h,055h,001h,059h,091h,099h,001h,095h,083h,055h,001h,0f4h,099h,044h,003h,0f5h,055h,055h,087h,099h,002h,095h,059h	; a06d  UU...U..O.U.Y.....U...D..UU....Y
	defb 091h,099h,083h,055h,005h,0f4h,0f5h,055h,055h,059h,085h,099h,084h,055h,004h,05fh,0f5h,055h,055h,096h,099h,083h,055h,006h,0f4h,044h,0f5h,055h,055h,059h,091h,099h	; a08d  ...U...UUY...U._.UU...U..D.UUY..
	defb 001h,095h,083h,055h,001h,0f4h,099h,044h,004h,0f5h,055h,055h,059h,086h,099h,002h,095h,055h,090h,099h,006h,095h,055h,055h,05fh,044h,0f5h,083h,055h,085h,099h,083h	; a0ad  ...U...D..UUY....U....UU_D..U...
	defb 055h,005h,0ffh,0f4h,0f5h,055h,055h,096h,099h,083h,055h,003h,0f4h,044h,0f5h,083h,055h,091h,099h,004h,055h,05fh,0ffh,05fh,09ah,044h,004h,04fh,055h,055h,059h,086h	; a0cd  U....UU...U..D..U...U_._.D.OUUY.
	defb 099h,003h,095h,055h,059h,08fh,099h,006h,095h,055h,055h,05fh,044h,0f5h,083h,055h,085h,099h,083h,055h,006h,0f4h,044h,0f5h,055h,055h,059h,094h,099h,007h,095h,055h	; a0ed  ...UY....UU_D..U...U..D.UUY....U
	defb 055h,05fh,044h,044h,04fh,084h,055h,08fh,099h,001h,095h,083h,055h,002h,0ffh,0f4h,099h,044h,001h,04fh,083h,055h,087h,099h,082h,055h,08fh,099h,083h,055h,003h,0f4h	; a10d  U_DDO.U.....U....D.O.U...U...U..
	defb 044h,04fh,083h,055h,001h,059h,084h,099h,083h,055h,003h,0f4h,044h,0f5h,083h,055h,094h,099h,004h,095h,055h,055h,05fh,083h,044h,001h,0f5h,083h,055h,08fh,099h,084h	; a12d  DO.U.Y...U..D..U....UU_.D...U...
	defb 055h,003h,0f4h,04fh,0f4h,098h,044h,001h,04fh,083h,055h,087h,099h,083h,055h,08dh,099h,001h,095h,083h,055h,003h,0f4h,044h,04fh,083h,055h,001h,059h,084h,099h,083h	; a14d  U..O..D.O.U...U.....U..DO.U.Y...
	defb 055h,003h,0f4h,044h,04fh,083h,055h,094h,099h,083h,055h,001h,05fh,083h,044h,001h,0f5h,083h,055h,001h,059h,08dh,099h,001h,095h,083h,055h,005h,05fh,044h,044h,04fh	; a16d  U..DO.U...U._.D...U.Y.....U._DDO
	defb 0f4h,098h,044h,004h,0f5h,055h,055h,059h,086h,099h,083h,055h,001h,059h,08ch,099h,083h,055h,001h,05fh,083h,044h,001h,0f5h,083h,055h,083h,099h,001h,095h,083h,055h	; a18d  ..D..UUY...U.Y...U._.D...U.....U
	defb 003h,0f4h,044h,04fh,083h,055h,001h,059h,092h,099h,001h,095h,083h,055h,001h,0f4h,083h,044h,001h,04fh,084h,055h,001h,059h,08ch,099h,084h,055h,001h,05fh,083h,044h	; a1ad  ..DO.U.Y.....U...D.O.U.Y...U._.D
	defb 001h,04fh,098h,044h,001h,0f5h,083h,055h,086h,099h,084h,055h,08bh,099h,001h,095h,083h,055h,001h,05fh,083h,044h,001h,0f5h,083h,055h,003h,059h,099h,099h,083h,055h	; a1cd  .O.D...U...U.....U._.D...U.Y...U
	defb 001h,05fh,083h,044h,001h,0f5h,084h,055h,087h,099h,001h,055h,089h,099h,001h,095h,083h,055h,001h,0f4h,084h,044h,001h,0f5h,084h,055h,001h,059h,08ah,099h,085h,055h	; a1ed  ._.D...U...U.....U...D...U.Y...U
	defb 001h,0f4h,084h,044h,001h,0ffh,097h,044h,001h,04fh,083h,055h,086h,099h,085h,055h,089h,099h,001h,095h,084h,055h,001h,0f4h,083h,044h,001h,04fh,089h,055h,001h,05fh	; a20d  ...D...D.O.U...U.....U...D.O.U._
	defb 083h,044h,001h,0f5h,085h,055h,001h,059h,084h,099h,082h,055h,001h,059h,087h,099h,001h,095h,083h,055h,001h,05fh,085h,044h,001h,04fh,086h,055h,088h,099h,084h,055h	; a22d  .D...U.Y...U.Y.....U._.D.O.U...U
	defb 002h,05fh,0ffh,086h,044h,001h,0f4h,096h,044h,001h,04fh,083h,055h,001h,059h,085h,099h,086h,055h,001h,059h,086h,099h,001h,095h,084h,055h,001h,05fh,085h,044h,001h	; a24d  ._..D...D.O.U.Y...U.Y.....U._.D.
	defb 0f5h,088h,055h,001h,05fh,083h,044h,001h,04fh,08eh,055h,001h,059h,084h,099h,085h,055h,001h,05fh,086h,044h,001h,0f5h,087h,055h,084h,099h,001h,095h,086h,055h,082h	; a26d  ..U._.D.O.U.Y...U._.D...U.....U.
	defb 0f4h,085h,044h,002h,04fh,0f4h,08bh,044h,08bh,033h,001h,0f4h,083h,044h,084h,099h,001h,094h,092h,044h,001h,0f3h,085h,033h,001h,03fh,088h,044h,001h,0f3h,084h,033h	; a28d  ..D.O..D.3...D.....D...3.?.D...3
	defb 001h,0f4h,097h,044h,001h,0f3h,086h,033h,001h,03fh,091h,044h,004h,04fh,033h,03fh,0f3h,085h,033h,001h,03fh,096h,033h,001h,03fh,083h,044h,001h,049h,083h,099h,001h	; a2ad  ...D...3.?.D.O3?..3.?.3.?.D.I...
	defb 094h,091h,044h,001h,04fh,087h,033h,001h,0f4h,087h,044h,001h,0f3h,084h,033h,001h,03fh,096h,044h,001h,04fh,088h,033h,001h,0f4h,090h,044h,004h,0f3h,033h,033h,03fh	; a2cd  ..D.O.3...D...3.?.D.O.3...D..33?
	defb 086h,033h,001h,0f3h,096h,033h,001h,0f4h,083h,044h,003h,049h,099h,094h,083h,044h,001h,0f4h,08dh,044h,002h,04fh,0f3h,087h,033h,001h,03fh,086h,044h,001h,04fh,086h	; a2ed  .3...3...D.I...D...D.O..3.?.D.O.
	defb 033h,001h,0f4h,095h,044h,001h,0f3h,088h,033h,002h,03fh,0f4h,08eh,044h,001h,04fh,084h,033h,001h,0f3h,085h,033h,001h,03fh,096h,033h,001h,0f4h,089h,044h,001h,0ffh	; a30d  3...D...3.?..D.O.3...3.?.3...D..
	defb 08dh,044h,001h,0f3h,089h,033h,001h,0ffh,085h,044h,001h,0f3h,086h,033h,001h,03fh,094h,044h,001h,04fh,08ah,033h,002h,03fh,0f4h,08dh,044h,001h,0f3h,084h,033h,001h	; a32d  .D...3...D...3.?.D.O.3.?..D...3.
	defb 03fh,086h,033h,001h,0f3h,095h,033h,001h,03fh,089h,044h,003h,0f3h,0ffh,0f4h,08ah,044h,001h,0ffh,08bh,033h,082h,0ffh,082h,044h,001h,0ffh,088h,033h,001h,0ffh,087h	; a34d  ?.3...3.?.D.....D...3...D...3...
	defb 044h,082h,0ffh,001h,0f4h,088h,044h,002h,04fh,0f3h,08bh,033h,002h,03fh,0f4h,08bh,044h,001h,0ffh,086h,033h,001h,0f3h,085h,033h,001h,0f3h,096h,033h,001h,0f4h,087h	; a36d  D.....D.O..3.?..D...3...3...3...
	defb 044h,006h,04fh,033h,033h,03fh,0ffh,0ffh,086h,044h,002h,04fh,0ffh,08eh,033h,082h,0ffh,08ah,033h,082h,0ffh,082h,044h,007h,04fh,0ffh,0ffh,033h,033h,03fh,0f4h,087h	; a38d  D.O33?...D.O..3...3...D.O..33?..
	defb 044h,001h,0f3h,08dh,033h,002h,03fh,0f4h,088h,044h,002h,04fh,0ffh,087h,033h,001h,03fh,085h,033h,001h,03fh,096h,033h,001h,03fh,087h,044h,001h,04fh,085h,033h,086h	; a3ad  D...3.?..D.O..3.?.3.?.3.?.D.O.3.
	defb 0ffh,001h,0f3h,09dh,033h,082h,0ffh,001h,0f3h,085h,033h,002h,03fh,0ffh,084h,044h,002h,04fh,0ffh,08fh,033h,002h,03fh,0ffh,086h,044h,002h,0ffh,0f3h,089h,033h,001h	; a3cd  ....3.....3.?..D.O..3.?..D....3.
	defb 0f3h,084h,033h,001h,03fh,097h,033h,001h,0ffh,086h,044h,001h,0f3h,0b3h,033h,084h,0ffh,001h,0f3h,092h,033h,086h,0ffh,08bh,033h,001h,0f3h,09dh,033h,002h,0ffh,0f4h	; a3ed  ..3.?.3...D...3.....3...3...3...
	defb 083h,044h,001h,0ffh,0dch,033h,001h,03fh,09eh,033h,001h,03fh,083h,0ffh,0deh,033h,001h,0f3h,093h,033h,001h,03ah,0ebh,033h,001h,0f3h,093h,033h,001h,03ah,0ebh,033h	; a40d  .D...3.?.3.?...3...3.:.3...3.:.3
	defb 001h,03fh,093h,033h,001h,03ah,0a0h,033h,001h,03ah,0cbh,033h,001h,0f3h,092h,033h,002h,0aah,0a3h,09fh,033h,001h,03ah,0deh,033h,002h,0aah,0a3h,09fh,033h,001h,03ah	; a42d  .?.3.:.3.:.3...3....3.:.3....3.:
	defb 0deh,033h,082h,0aah,09fh,033h,002h,0aah,0a3h,0dch,033h,003h,03ah,0aah,0aah,09fh,033h,002h,0aah,0a3h,0dch,033h,003h,03ah,0aah,0aah,09fh,033h,082h,0aah,0d9h,033h	; a44d  .3...3....3.:...3....3.:...3...3
	defb 001h,03ah,088h,0aah,001h,0a3h,09ah,033h,003h,03ah,0aah,0aah,0cdh,033h,001h,03ah,08ch,033h,088h,0aah,09bh,033h,003h,03ah,0aah,0aah,0cdh,033h,001h,03ah,08ch,033h	; a46d  .:.....3.:...3.:.3...3.:...3.:.3
	defb 001h,03ah,086h,0aah,001h,0a3h,098h,033h,001h,03ah,088h,0aah,001h,0a3h,0c9h,033h,001h,03ah,08dh,033h,086h,0aah,09ah,033h,088h,0aah,0cah,033h,002h,0aah,0a3h,08ch	; a48d  .:.....3.:.....3.:.3...3...3....
	defb 033h,001h,03ah,084h,0aah,001h,0a3h,09ah,033h,001h,03ah,086h,0aah,001h,0a3h,0cah,033h,002h,0aah,0a3h,08dh,033h,084h,0aah,09ch,033h,086h,0aah,0cbh,033h,082h,0aah	; a4ad  3.:.....3.:.....3....3...3...3..
	defb 08ch,033h,001h,03ah,084h,0aah,09ch,033h,001h,03ah,084h,0aah,001h,0a3h,0cah,033h,003h,03ah,0aah,0aah,08ch,033h,001h,03ah,084h,0aah,001h,0a3h,09ch,033h,084h,0aah	; a4cd  .3.:...3.:.....3.:...3.:.....3..
	defb 0cbh,033h,003h,03ah,0aah,0aah,08ch,033h,006h,03ah,0aah,0a3h,0aah,0aah,0a3h,09bh,033h,001h,03ah,084h,0aah,0c8h,033h,001h,03ah,088h,0aah,001h,0a3h,088h,033h,082h	; a4ed  .3.:...3.:......3.:...3.:.....3.
	defb 0aah,004h,033h,03ah,0aah,0a3h,09bh,033h,001h,03ah,084h,0aah,001h,0a3h,0c8h,033h,088h,0aah,089h,033h,006h,0aah,0a3h,033h,033h,0aah,0aah,09bh,033h,006h,03ah,0aah	; a50d  ..3:...3.:.....3...3...33...3.:.
	defb 0a3h,0aah,0aah,0a3h,0c8h,033h,001h,03ah,086h,0aah,001h,0a3h,089h,033h,001h,0aah,083h,033h,002h,03ah,0aah,09bh,033h,082h,0aah,004h,033h,03ah,0aah,0a3h,0c9h,033h	; a52d  .....3.:.....3...3.:..3...3:...3
	defb 086h,0aah,089h,033h,002h,03ah,0a3h,084h,033h,001h,0aah,09bh,033h,006h,0aah,0a3h,033h,033h,0aah,0aah,0c9h,033h,001h,03ah,084h,0aah,001h,0a3h,08fh,033h,001h,03ah	; a54d  ...3.:..3...3...33...3.:.....3.:
	defb 09bh,033h,001h,0aah,083h,033h,002h,03ah,0aah,0cah,033h,084h,0aah,087h,033h,0a4h,022h,002h,02ah,0a2h,084h,022h,001h,0aah,0c9h,022h,001h,02ah,084h,0aah,0b1h,022h	; a56d  .3...3.:..3...3.".*.."...".*..."
	defb 001h,02ah,0c9h,022h,001h,02ah,084h,0aah,001h,0a2h,0fah,022h,006h,02ah,0aah,0a2h,0aah,0aah,0a2h,0fah,022h,082h,0aah,004h,022h,02ah,0aah,0a2h,0fah,022h,006h,0aah	; a58d  .*.".*.....".*......"..."*..."..
	defb 0a2h,022h,022h,0aah,0aah,0fah,022h,001h,0aah,083h,022h,002h,02ah,0aah,0f9h,022h,002h,02ah,0a2h,084h,022h,001h,0aah,0ffh,022h,001h,02ah,0aah,022h,090h,000h,0a3h	; a5ad  .""..."...".*..".*.."...".*."...
	defb 022h,002h,020h,002h,08fh,022h,090h,000h,0ach,022h,090h,000h,0a3h,022h,082h,000h,08fh,022h,090h,000h,0ach,022h,090h,000h,0a2h,022h,004h,020h,000h,000h,002h,08eh	; a5cd  ". .."..."..."..."..."...". ....
	defb 022h,090h,000h,0ach,022h,090h,000h,0a2h,022h,084h,000h,08eh,022h,090h,000h,0ach,022h,082h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h	; a5ed  "..."..."..."..."...............
	defb 000h,0a1h,022h,001h,020h,084h,000h,001h,002h,08dh,022h,086h,000h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,0ach,022h,082h,000h,083h,0aah,001h,0a0h,083h	; a60d  ..". .....".............".......
	defb 0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,0a1h,022h,086h,000h,08dh,022h,086h,000h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,0ach,022h,082h,000h,083h	; a62d  .........."..."............."...
	defb 0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,0a0h,022h,001h,020h,086h,000h,001h,002h,08ch,022h,086h,000h,083h,0aah,001h,0a0h,083h,0aah,003h	; a64d  ..............". .....".........
	defb 0a0h,000h,000h,0ach,022h,082h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,0a0h,022h,088h,000h,08ch,022h,086h,000h,083h,0aah,001h	; a66d  ...."................."...".....
	defb 0a0h,083h,0aah,003h,0a0h,000h,000h,088h,022h,08ch,000h,08fh,022h,002h,020h,002h,087h,022h,082h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h	; a68d  ........"...". .."..............
	defb 000h,000h,09fh,022h,001h,020h,088h,000h,001h,002h,08bh,022h,086h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,096h,000h,08fh,022h,082h,000h,087h,022h,082h,000h	; a6ad  ...". ....."............."..."..
	defb 083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,09fh,022h,08ah,000h,08bh,022h,086h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,096h,000h	; a6cd  ..............."..."............
	defb 08eh,022h,004h,020h,000h,000h,002h,086h,022h,082h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,09eh,022h,001h,020h,08ah,000h,001h	; a6ed  .". ....".................". ...
	defb 002h,08ah,022h,086h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,096h,000h,08eh,022h,084h,000h,086h,022h,090h,000h,09eh,022h,08ch,000h,08ah,022h,098h,000h,002h	; a70d  .."............."..."..."..."...
	defb 0aah,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,08dh,022h,001h,020h,084h,000h,001h,002h,085h,022h,090h,000h,09dh,022h,001h,020h,08ch,000h,001h,002h	; a72d  .............". ....."...". ....
	defb 089h,022h,098h,000h,002h,0aah,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,08dh,022h,086h,000h,085h,022h,090h,000h,09dh,022h,08eh,000h,089h,022h,098h	; a74d  ."................"..."..."...".
	defb 000h,002h,0aah,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,08ch,022h,001h,020h,086h,000h,001h,002h,084h,022h,090h,000h,09ch,022h,001h,020h,08eh,000h	; a76d  ...............". ....."...". ..
	defb 001h,002h,088h,022h,098h,000h,002h,0aah,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,000h,000h,08ch,022h,088h,000h,084h,022h,090h,000h,09ch,022h,090h,000h,088h	; a78d  ..."................"..."..."...
	defb 022h,098h,000h,002h,0aah,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,086h,000h,087h,022h,001h,020h,088h,000h,001h,002h,083h,022h,082h,000h,083h,0aah,001h,0a0h	; a7ad  "................". ....."......
	defb 083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,08eh,000h,084h,022h,090h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,092h,000h,083h,0aah,001h,0a0h,083h,0aah,001h	; a7cd  ..........."....................
	defb 0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,086h,000h,087h,022h,08ah,000h,083h,022h,082h,000h,083h	; a7ed  ........................"..."...
	defb 0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,08eh,000h,084h,022h,090h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,092h,000h,083h,0aah,001h,0a0h	; a80d  ..............".................
	defb 083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,086h,000h,086h,022h,001h,020h,08ah,000h	; a82d  ...........................". ..
	defb 005h,002h,022h,022h,000h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,08eh,000h,084h,022h,090h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah	; a84d  ..""................."..........
	defb 0a0h,092h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,0aah,0aah,090h,000h,086h,022h,08ch,000h,082h,022h,082h,000h,083h	; a86d  ........................"..."...
	defb 0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,08eh,000h,084h,022h,090h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,092h,000h,083h,0aah,001h,0a0h	; a88d  ..............".................
	defb 083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,0aah,0aah,090h,000h,085h,022h,001h,020h,08ch,000h,004h,002h,022h,000h,000h,083h,0aah,001h,0a0h,083h	; a8ad  .................". ....".......
	defb 0aah,001h,0a0h,083h,0aah,001h,0a0h,08eh,000h,084h,022h,090h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,092h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h	; a8cd  ..........".....................
	defb 083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,0aah,0aah,090h,000h,085h,022h,08eh,000h,003h,022h,000h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h	; a8ed  ............."..."..............
	defb 08eh,000h,084h,022h,090h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,092h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h	; a90d  ..."............................
	defb 0a0h,0aah,0aah,090h,000h,084h,022h,001h,020h,08eh,000h,003h,002h,000h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,08eh,000h,084h,022h,090h	; a92d  ......". .....................".
	defb 000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,092h,000h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,001h,0a0h,083h,0aah,003h,0a0h,0aah,0aah,090h,000h	; a94d  ................................
	defb 084h,022h,0ach,000h,084h,022h,090h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,0b4h,000h,086h,022h,082h,000h,00ch,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h	; a96d  ."...".............."...........
	defb 000h,000h,022h,022h,09ch,000h,084h,022h,0cch,000h,086h,022h,082h,000h,00ch,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,000h,000h,022h,022h,09ch,000h,084h,022h,0cch	; a98d  ..""..."...".............""...".
	defb 000h,086h,022h,082h,000h,00ch,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,000h,000h,022h,022h,09ch,000h,084h,022h,0cch,000h,086h,022h,082h,000h,00ch,00ah,0aah,0aah	; a9ad  ..".............""..."..."......
	defb 0a0h,00ah,0aah,0aah,0a0h,000h,000h,022h,022h,09ch,000h,084h,022h,0d4h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,0a0h,000h,084h,022h,0d4h,000h,008h,00ah	; a9cd  .......""...".............."....
	defb 0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,0a0h,000h,084h,022h,0d4h,000h,008h,00ah,0aah,0aah,0a0h,00ah,0aah,0aah,0a0h,0a0h,000h,084h,022h,0d4h,000h,008h,00ah,0aah,0aah	; a9ed  ..........".............."......
	defb 0a0h,00ah,0aah,0aah,0a0h,0a0h,000h,084h,022h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,000h,001h,00eh,083h,0eeh,001h	; aa0d  ........".......................
	defb 000h,084h,0eeh,007h,000h,00eh,0eeh,000h,00eh,0eeh,000h,083h,0eeh,004h,0e0h,00eh,0e0h,0eeh,084h,000h,084h,0eeh,001h,0e0h,0e0h,000h,084h,0eeh,001h,00eh,084h,0eeh	; aa2d  ................................
	defb 007h,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,084h,0eeh,003h,00eh,0e0h,0eeh,083h,000h,001h,00eh,084h,0eeh,001h,0e0h,0e0h,000h,001h,0eeh,083h,000h,013h,00eh,0e0h,000h	; aa4d  ................................
	defb 000h,00eh,0e0h,0eeh,00eh,0e0h,0eeh,00eh,0e0h,0eeh,000h,000h,0eeh,00eh,0e0h,0eeh,083h,000h,002h,00eh,0e0h,0e4h,000h,001h,0eeh,083h,000h,013h,00eh,0e0h,000h,000h	; aa6d  ................................
	defb 00eh,0e0h,0eeh,00eh,0e0h,0eeh,00eh,0e0h,0eeh,000h,000h,0eeh,00eh,0e0h,0eeh,083h,000h,001h,00eh,084h,0eeh,001h,0e0h,0e0h,000h,001h,0eeh,083h,000h,013h,00eh,0e0h	; aa8d  ................................
	defb 000h,000h,00eh,0e0h,0eeh,00eh,0e0h,0eeh,00eh,0e0h,0eeh,000h,000h,0eeh,00eh,0e0h,0eeh,083h,000h,001h,00eh,084h,0eeh,001h,0e0h,0e0h,000h,001h,0eeh,083h,000h,00ch	; aaad  ................................
	defb 00eh,0e0h,000h,000h,00eh,0e0h,0eeh,00eh,0e0h,0eeh,00eh,0e0h,084h,0eeh,003h,00eh,0e0h,0eeh,083h,000h,002h,00eh,0e0h,0e4h,000h,084h,0eeh,001h,00eh,084h,0eeh,007h	; aacd  ................................
	defb 0e0h,0eeh,00eh,0eeh,0eeh,00eh,0e0h,083h,0eeh,003h,0e0h,00eh,0e0h,084h,0eeh,001h,00eh,084h,0eeh,001h,0e0h,0e0h,000h,001h,00eh,083h,0eeh,001h,000h,084h,0eeh,008h	; aaed  ................................
	defb 000h,0eeh,000h,0eeh,0e0h,00eh,0e0h,0eeh,083h,000h,003h,00eh,0e0h,00eh,083h,0eeh,001h,000h,084h,0eeh,001h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ab0d  ................................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0b8h,000h,000h	; ab2d  .........

; ----------------------------------------------------------------------
; DATOS ceros_menu: Ceros hasta el final
;   0xab36..0xac00  (202 bytes)
DATA_ceros_menu:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab46  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab56  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab66  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab76  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab86  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab96  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aba6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abb6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abc6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abd6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abe6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; abf6  ..........

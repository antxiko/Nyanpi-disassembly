; ==========================================================================
; Nyanpi - el pedazo de DMSYS que se copia a 0xC000 (se ejecuta en 0xc000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc00f  (15 bytes)
; ======================================================================


L_C000:
	jp arranca		;c000   ; arranca: Deja los ganchos y enciende el sistema
L_C003:
	jp apaga		;c003   ; apaga: Y vuelve al sistema
L_C006:
	jp otro_modulo		;c006   ; otro_modulo: Carga el modulo A mas alla
L_C009:
	jp lee_modulo		;c009   ; lee_modulo: Lo lee en 0x8000
residente_memoria:		; La memoria, en la pagina 0: DMSYS a la vista
	jp pon_memoria		;c00c   ; pon_memoria: La memoria en la pagina 0

; ----------------------------------------------------------------------
; DATOS variables: Las variables del sistema: cursor, color, puertos, modulo,
;   mandos
;   0xc00f..0xc03f  (48 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c00f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c01f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c02f  ................

; ======================================================================
; CODIGO 0xc03f..0xc046  (7 bytes)
; ======================================================================


residente_psg:		; Preparar el PSG
	jp 0c285h		;c03f
residente_llama:		; Llamar a otra ranura
	jp llama_ranura		;c042   ; llama_ranura: Como CALSLT, pero sin pasar por la BIOS si es la misma ranura
residente_letra:		; Se llama tras cada letra; aqui no hace nada
	ret			;c045

; ----------------------------------------------------------------------
; DATOS gancho_1: Sitio para que un juego ponga aqui un jp
;   0xc046..0xc048  (2 bytes)
DATA_gancho_1:
	defb 0c9h,0c9h	; c046

; ======================================================================
; CODIGO 0xc048..0xc049  (1 bytes)
; ======================================================================


residente_renglon:		; Y tras cada renglon
	ret			;c048

; ----------------------------------------------------------------------
; DATOS gancho_2: Otro
;   0xc049..0xc04b  (2 bytes)
DATA_gancho_2:
	defb 0c9h,0c9h	; c049

; ======================================================================
; CODIGO 0xc04b..0xc04c  (1 bytes)
; ======================================================================


residente_fundido:		; Y en cada paso de un fundido
	ret			;c04b

; ----------------------------------------------------------------------
; DATOS gancho_3: Y otro
;   0xc04c..0xc04e  (2 bytes)
DATA_gancho_3:
	defb 0c9h,0c9h	; c04c

; ======================================================================
; CODIGO 0xc04e..0xc051  (3 bytes)
; ======================================================================


residente_salta:		; Saltar a otro modulo
	jp salta_modulo		;c04e   ; salta_modulo: Lo mismo, con la cuenta absoluta

; ----------------------------------------------------------------------
; DATOS sitio_libre: Ceros: el sitio de la pila mientras se cambia de memoria
;   0xc051..0xc102  (177 bytes)
DATA_sitio_libre:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c051  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c061  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c071  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c081  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c091  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0b1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0c1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0e1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c0f1  ................
	defb 000h	; c101

; ----------------------------------------------------------------------
; DATOS sitio_libre_fin: Un 0xFF suelto
;   0xc102..0xc103  (1 bytes)
DATA_sitio_libre_fin:
	defb 0ffh	; c102

; ======================================================================
; CODIGO 0xc103..0xc17e  (123 bytes)
; ======================================================================


arranca:		; Deja los ganchos y enciende el sistema
	call residente_memoria		;c103   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
	call pon_ganchos_viejos		;c106   ; pon_ganchos_viejos: Los que habia al principio
	jp 00163h		;c109   ; enciende_sistema: Prepara la memoria y los chips, y al juego del modulo 4
guarda_ganchos:		; Los dos de la interrupcion, a un lado
	ld hl,0fd9ah		;c10c   ; 0xFD9A el gancho de la interrupcion
	ld de,0c6f0h		;c10f   ; diez bytes: los dos ganchos
	ld bc,0000ah		;c112
	ldir		;c115   ; Diez bytes: los dos ganchos
pon_ganchos_viejos:		; Los que habia al principio
	di			;c117
	ld hl,0c6e0h		;c118
	ld de,0fd9ah		;c11b   ; el primer nombre
	ld bc,0000ah		;c11e   ; Diez bytes: los dos ganchos
	ldir		;c121   ; diez bytes a cero
	ret			;c123
guarda_los_del_principio:		; Los del principio
	ld hl,0fd9ah		;c124   ; 0xFD9A el gancho de la interrupcion
	ld de,0c6e0h		;c127   ; el segundo nombre
	ld bc,0000ah		;c12a   ; Diez bytes: los dos ganchos
	ldir		;c12d   ; once bytes
	ret			;c12f
repon_ganchos:		; Los que se apartaron
	ld hl,0c6f0h		;c130   ; Los del juego
	ld de,0fd9ah		;c133   ; 0xFD9A el gancho de la interrupcion
	ld bc,0000ah		;c136
	ldir		;c139   ; A su sitio
	ret			;c13b
apaga:		; Y vuelve al sistema
	call residente_memoria		;c13c   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
	call pon_ganchos_viejos		;c13f   ; pon_ganchos_viejos: Los que habia al principio
	jp 0017ch		;c142   ; BIOS GETCPU - Returns current CPU mode
otro_modulo:		; Carga el modulo A mas alla
	push af			;c145
	call residente_memoria		;c146   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
	call guarda_ganchos		;c149   ; guarda_ganchos: Los dos de la interrupcion, a un lado
	pop af			;c14c
	call 00e3fh		;c14d
	push af			;c150
	call 00957h		;c151   ; pon_bios: La BIOS, en la pagina 0
	call repon_ganchos		;c154   ; repon_ganchos: Los que se apartaron
	pop af			;c157
	or a			;c158
	jp z,04000h		;c159
	ret			;c15c
lee_modulo:		; Lo lee en 0x8000
	push af			;c15d
	call residente_memoria		;c15e   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
	call guarda_ganchos		;c161   ; guarda_ganchos: Los dos de la interrupcion, a un lado
	pop af			;c164
	call 00e64h		;c165
lee_modulo_fin:		; La BIOS y los ganchos, en su sitio
	push af			;c168
	call 00957h		;c169   ; pon_bios: La BIOS, en la pagina 0
	call repon_ganchos		;c16c   ; repon_ganchos: Los que se apartaron
	pop af			;c16f
	ret			;c170
salta_modulo:		; Lo mismo, con la cuenta absoluta
	push af			;c171
	call residente_memoria		;c172   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
	call guarda_ganchos		;c175   ; guarda_ganchos: Los dos de la interrupcion, a un lado
	pop af			;c178
	call 00e80h		;c179   ; carga_en_8000_b: Lo mismo
	jr lee_modulo_fin		;c17c   ; lee_modulo_fin: La BIOS y los ganchos, en su sitio

; ----------------------------------------------------------------------
; DATOS residente_vuelve: La vuelta de cambiar de ranura
;   0xc17e..0xc186  (8 bytes)
DATA_residente_vuelve:
	defb 0edh,079h,0c9h,077h,032h,0ffh,0ffh,0c9h	; c17e  .y.w2...

; ======================================================================
; CODIGO 0xc186..0xc27a  (244 bytes)
; ======================================================================


pon_memoria:		; La memoria en la pagina 0
	di			;c186   ; vuelve por aqui
	ld (0c021h),sp		;c187   ; La pila de ahora
	ld a,(0c018h)		;c18b   ; La ranura de la memoria
	push af			;c18e
	pop iy		;c18f   ; a la vuelta, en DMSYS
	ld ix,0094eh		;c191   ; A donde se volvera, dentro del sistema
	jp residente_llama		;c195   ; residente_llama: Llamar a otra ranura
mira_puertos:		; Los puertos del VDP, que estan escritos en la BIOS
	call 00957h		;c198   ; pon_bios: La BIOS, en la pagina 0
	ld hl,(00006h)		;c19b   ; 0x0006 el puerto de leer del VDP, escrito en la BIOS
	ld (0c016h),hl		;c19e   ; Se apuntan
	jp residente_memoria		;c1a1   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
L_C1A4:
	call 00957h		;c1a4   ; pon_bios: La BIOS, en la pagina 0
	di			;c1a7
	ld a,00fh		;c1a8
	ld e,08fh		;c1aa   ; el puerto 1
	call 00093h		;c1ac   ; BIOS WRTPSG - Writes data to PSG-register | BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;c1af
	call 00096h		;c1b1   ; BIOS RDPSG - Reads value from PSG-register | BIOS RDPSG - Reads value from PSG-register
	ld hl,0c024h		;c1b4   ; 0xC024 las teclas y los botones, sin apretar a 1
	ld (hl),a			;c1b7
	ld a,00fh		;c1b8   ; el puerto 2
	ld e,0cfh		;c1ba
	call 00093h		;c1bc   ; BIOS WRTPSG - Writes data to PSG-register | BIOS WRTPSG - Writes data to PSG-register
	ld a,00eh		;c1bf
	call 00096h		;c1c1   ; BIOS RDPSG - Reads value from PSG-register | BIOS RDPSG - Reads value from PSG-register
	and (hl)			;c1c4   ; la fila de SHIFT, CTRL y GRAPH
	ld (hl),a			;c1c5
	ld a,006h		;c1c6
	call 00141h		;c1c8   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;c1cb   ; SHIFT es el boton
	jr nz,lee_mandos_graph		;c1cd   ; lee_mandos_graph: Sigue
	res 4,(hl)		;c1cf
lee_mandos_graph:		; Sigue
	ld a,005h		;c1d1   ; la fila de la Z
	call 00141h		;c1d3   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;c1d6
	jr nz,lee_mandos_x		;c1d8   ; lee_mandos_x: Sigue
	res 4,(hl)		;c1da
lee_mandos_x:		; Sigue
	bit 7,a		;c1dc
	jr nz,lee_mandos_barra		;c1de   ; lee_mandos_barra: La barra vale por los dos botones
	res 5,(hl)		;c1e0
lee_mandos_barra:		; La barra vale por los dos botones
	ld a,008h		;c1e2   ; la fila de los cursores
	call 00141h		;c1e4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 0,a		;c1e7
	jr nz,lee_mandos_cursores		;c1e9   ; lee_mandos_cursores: Los cursores
	res 4,(hl)		;c1eb
	res 5,(hl)		;c1ed
lee_mandos_cursores:		; Los cursores
	bit 5,a		;c1ef
	jr nz,lee_mandos_abajo		;c1f1   ; lee_mandos_abajo: Sigue
	res 0,(hl)		;c1f3
lee_mandos_abajo:		; Sigue
	bit 6,a		;c1f5
	jr nz,lee_mandos_izquierda		;c1f7   ; lee_mandos_izquierda: Sigue
	res 1,(hl)		;c1f9
lee_mandos_izquierda:		; Sigue
	bit 4,a		;c1fb
	jr nz,lee_mandos_izquierda_C201		;c1fd   ; lee_mandos_derecha: Sigue
	res 2,(hl)		;c1ff
lee_mandos_izquierda_C201:
	bit 7,a		;c201
	jp nz,residente_memoria		;c203   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
	res 3,(hl)		;c206
	jp residente_memoria		;c208   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
lee_directo:		; Leer 32 sectores en 0x8000. Nadie salta aqui
	call 00957h		;c20b   ; la BIOS, para poder leer
	ld c,01ah		;c20e   ; BDOS 1Ah
	ld de,08000h		;c210
	call 0f37dh		;c213   ; Se le dice al disco
lee_modulo_otra:		; Si falla, otra vez
	ld de,(0c021h)		;c216   ; el sector
	ld hl,02000h		;c21a   ; 32 sectores: 16 KB
	ld c,02fh		;c21d   ; BDOS 2Fh
	call 0f37dh		;c21f   ; Se lee el sector
	ld c,00dh		;c222   ; BDOS 0Dh
	call 0f37dh		;c224   ; Y se vuelve a preparar el disco
	jp residente_memoria		;c227   ; residente_memoria: La memoria, en la pagina 0: DMSYS a la vista
llama_ranura:		; Como CALSLT, pero sin pasar por la BIOS si es la misma ranura
	push af			;c22a   ; ¿es la misma ranura?
	ld a,(0c019h)		;c22b   ; ¿La misma ranura?
	or a			;c22e
	jr nz,llama_ranura_misma		;c22f   ; llama_ranura_misma: Cambia la subranura a mano
	pop af			;c231   ; CALSLT
	jp 0001ch		;c232   ; BIOS CALSLT - Executes inter-slot call | BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
llama_ranura_misma:		; Cambia la subranura a mano
	push iy		;c235
	pop af			;c237
	push bc			;c238
	push de			;c239
	push hl			;c23a   ; Se guarda todo
	ld d,a			;c23b   ; la ranura pedida
	and 003h		;c23c   ; su primaria
	ld c,a			;c23e   ; SLTTBL
	ld b,000h		;c23f   ; La ranura, como indice
	ld hl,0fcc5h		;c241   ; SLTTBL: que subranuras tiene
	add hl,bc			;c244
	ld (0c01ah),hl		;c245   ; Se apunta para deshacerlo luego
	ld a,(hl)			;c248   ; se guarda para dejarla igual
	ld (0c01ch),a		;c249   ; Y el valor que tenia
	and 0fch		;c24c   ; cambia solo la pagina 0
	ld e,a			;c24e
	ld a,d			;c24f
	rrca			;c250   ; la subranura pedida
	rrca			;c251
	and 003h		;c252
	or e			;c254
	ld (hl),a			;c255   ; apuntado
	ld (0ffffh),a		;c256   ; La subranura nueva
	pop hl			;c259
	pop de			;c25a
	pop bc			;c25b
	pop af			;c25c
	ld iy,(0c01ah)		;c25d   ; a la pila: donde estaba apuntado...
	push iy		;c261   ; En la pila, lo que hara falta al volver
	ld iy,(0c01ch)		;c263   ; ...y lo que habia
	push iy		;c267
	ld iy,deshace_subranura		;c269
	push iy		;c26d
	push ix		;c26f   ; la rutina de la BIOS
	ret			;c271   ; y se salta a ella con un ret
deshace_subranura:		; Deja la subranura como estaba
	pop de			;c272   ; la subranura que habia
	pop hl			;c273   ; donde esta apuntada
	ld a,e			;c274
	ld (hl),a			;c275   ; apuntada
	ld (0ffffh),a		;c276   ; y puesta
	ret			;c279

; ==========================================================================
; Nyanpi - MUSICSUM.COM: el puente hacia el motor de musica (se ejecuta en 0xdd00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dd00


; ======================================================================
; CODIGO 0xdd00..0xdd0c  (12 bytes)
; ======================================================================


toca_e:		; Tocar la musica A
	jp toca		;dd00   ; toca: Trae la partitura de la VRAM y la empieza
calla_e:		; Callar
	jp calla		;dd03   ; calla: Callar
apaga_e:		; Que se vaya apagando
	jp apaga		;dd06   ; apaga: Se lo dice al motor
ruido_e:		; El ruido A
	jp ruido		;dd09   ; ruido: Se lo pide al motor

; ----------------------------------------------------------------------
; DATOS hay_fm: Si hay FM
;   0xdd0c..0xdd0d  (1 bytes)
DATA_hay_fm:
	defb 000h	; dd0c

; ======================================================================
; CODIGO 0xdd0d..0xdd72  (101 bytes)
; ======================================================================


toca:		; Trae la partitura de la VRAM y la empieza
	cp 006h		;dd0d   ; seis musicas
	ret nc			;dd0f
	ex af,af'			;dd10
	ld a,(0dd0ch)		;dd11   ; sin FM no hay musica
	or a			;dd14
	ret z			;dd15
	ex af,af'			;dd16
	push af			;dd17
	ld a,(0f342h)		;dd18   ; 0xF342 en que ranura esta la memoria de la pagina 1
	ld h,040h		;dd1b
	call 00024h		;dd1d   ; BIOS ENASLT - Switches to specified slot and page definitively | la memoria, en la pagina 1
	pop af			;dd20
	add a,a			;dd21   ; dos bytes por musica
	ld c,a			;dd22
	ld b,000h		;dd23
	ld ix,0dd72h		;dd25   ; 0xDD72 Lo que ocupa cada partitura
	add ix,bc		;dd29
	ld l,(ix+00ch)		;dd2b   ; donde esta en la VRAM
	ld h,(ix+00dh)		;dd2e   ; las partituras empiezan en 0xC000 de la VRAM
	ld bc,0c000h		;dd31
	add hl,bc			;dd34
	call vram_lee		;dd35   ; vram_lee: Para leer
	ld hl,04f48h		;dd38   ; 0x4F48 el sitio de la partitura
	ld e,(ix+000h)		;dd3b   ; lo que ocupa los primeros 256
	ld d,(ix+001h)		;dd3e   ; cuantos trozos de 256 bytes
	ld a,e			;dd41
	or a			;dd42
	ld b,000h		;dd43
	jr z,toca_trozos		;dd45   ; toca_trozos: Los trozos de 256 bytes
	ld b,a			;dd47
	inir		;dd48
toca_trozos:		; Los trozos de 256 bytes
	ld a,d			;dd4a
	or a			;dd4b
	jr z,toca_ya		;dd4c   ; toca_ya: Ya esta: a tocar
toca_trozo:		; Uno
	inir		;dd4e
	dec d			;dd50
	jp nz,toca_trozo		;dd51   ; toca_trozo: Uno
toca_ya:		; Ya esta: a tocar
	ld a,(0fcc1h)		;dd54   ; 0xFCC1 EXPTBL: que ranuras estan divididas
	ld h,040h		;dd57
	call 00024h		;dd59   ; BIOS ENASLT - Switches to specified slot and page definitively | la BIOS, otra vez
	di			;dd5c
	ld a,0f7h		;dd5d   ; F7h: el gancho vuelve a llamar al motor
	ld (0fd9fh),a		;dd5f   ; 0xFD9F el gancho de cada cuadro
	ld hl,04f48h		;dd62   ; 0x4F48 el sitio de la partitura
	ld iy,(0f341h)		;dd65   ; 0xF341 en que ranura esta la memoria de la pagina 0
	ld ix,04092h		;dd69   ; el motor: tocar
	call 0001ch		;dd6d   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llamar a otra ranura
	ei			;dd70
	ret			;dd71

; ----------------------------------------------------------------------
; DATOS largos: Lo que ocupa cada partitura
;   0xdd72..0xdd7e  (12 bytes)
DATA_largos:
	defw 002b5h,0049bh,00217h,001e9h,00377h,0039ah	; dd72

; ----------------------------------------------------------------------
; DATOS sitios: Y donde empieza
;   0xdd7e..0xdd8a  (12 bytes)
DATA_sitios:
	defw 00000h,002b5h,00750h,00967h,00b50h,00ec7h	; dd7e

; ======================================================================
; CODIGO 0xdd8a..0xddfb  (113 bytes)
; ======================================================================


vram_escribe:		; La direccion de la VRAM donde se escribe
	push af			;dd8a
	ld a,(00007h)		;dd8b   ; 0x0007 el puerto de escribir en el VDP, escrito en la BIOS
	ld c,a			;dd8e
	inc c			;dd8f
	ld a,h			;dd90
	rlca			;dd91
	rlca			;dd92
	and 003h		;dd93   ; los 64 KB de arriba
	or 004h		;dd95   ; bit 16: la mitad de arriba
	di			;dd97
	out (c),a		;dd98   ; R#14
	ld a,08eh		;dd9a   ; R#14: los bits altos de la direccion
	out (c),a		;dd9c
	ld a,h			;dd9e
	and 03fh		;dd9f
	out (c),l		;dda1
	or 040h		;dda3
	out (c),a		;dda5
	dec c			;dda7
	ei			;dda8
	pop af			;dda9
	ret			;ddaa
vram_lee:		; Para leer
	push af			;ddab
	ld a,(00007h)		;ddac   ; 0x0007 el puerto de escribir en el VDP, escrito en la BIOS
	ld c,a			;ddaf
	inc c			;ddb0
	ld a,h			;ddb1
	rlca			;ddb2
	rlca			;ddb3
	and 003h		;ddb4   ; los 64 KB de arriba
	or 004h		;ddb6
	di			;ddb8
	out (c),a		;ddb9   ; R#14
	ld a,08eh		;ddbb   ; R#14: los bits altos de la direccion
	out (c),a		;ddbd
	ld a,h			;ddbf
	out (c),l		;ddc0
	and 03fh		;ddc2
	out (c),a		;ddc4
	ld a,(00006h)		;ddc6   ; 0x0006 el puerto de leer del VDP, escrito en la BIOS
	ld c,a			;ddc9
	pop af			;ddca
	ei			;ddcb
	ret			;ddcc
lee_vram:		; Lee un byte de la VRAM. Nadie la llama
	push bc			;ddcd
	call vram_lee		;ddce   ; vram_lee: Para leer
	in a,(c)		;ddd1
	pop bc			;ddd3
	ret			;ddd4
calla:		; Callar
	ld iy,(0f341h)		;ddd5   ; 0xF341 en que ranura esta la memoria de la pagina 0
	ld ix,04183h		;ddd9   ; el motor: callar
	call 0001ch		;dddd   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llamar a otra ranura
	ei			;dde0
	ret			;dde1
apaga:		; Se lo dice al motor
	ld hl,04009h		;dde2   ; 0x4009 si la musica se apaga, dentro del motor
	ld e,004h		;dde5   ; cada cuatro cuadros
	ld a,(0f342h)		;dde7   ; 0xF342 en que ranura esta la memoria de la pagina 1
	call 00014h		;ddea   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribir en otra ranura
	ei			;dded
	ret			;ddee
ruido:		; Se lo pide al motor
	ld hl,0400eh		;ddef   ; 0x400E el ruido que se pide, dentro del motor
	ld e,a			;ddf2
	ld a,(0f342h)		;ddf3   ; 0xF342 en que ranura esta la memoria de la pagina 1
	call 00014h		;ddf6   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribir en otra ranura
	ei			;ddf9
	ret			;ddfa

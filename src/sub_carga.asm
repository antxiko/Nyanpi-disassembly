; ==========================================================================
; Nyanpi - SUMUSIC1.COM: pone la musica de Summarine 707 (se ejecuta en 0xc000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc03d  (61 bytes)
; ======================================================================


pon_musica:		; Copia el motor a la pagina 1 y el puente a 0xDD00
	ld a,(0f342h)		;c000   ; 0xF342 en que ranura esta la memoria de la pagina 1
	ld h,040h		;c003   ; la memoria, en la pagina 1
	call 00024h		;c005   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: poner una ranura
	ld hl,0c08dh		;c008   ; 0xC08D el motor, para copiar a 0x4000
	ld de,04000h		;c00b
	ld bc,0179ch		;c00e   ; 6044 bytes
	ldir		;c011
	di			;c013
	call 04027h		;c014   ; busca el FM
	ld a,(0f342h)		;c017   ; 0xF342 en que ranura esta la memoria de la pagina 1
	ld (0c03eh),a		;c01a   ; 0xC03E la ranura del motor, dentro del gancho
	ld hl,0c03dh		;c01d   ; 0xC03D el gancho de cada cuadro, para copiar
	ld de,0fd9fh		;c020   ; 0xFD9F el gancho de cada cuadro
	ld bc,00005h		;c023
	ldir		;c026
	ld hl,0c042h		;c028   ; 0xC042 el puente, para copiar a 0xDD00
	ld de,0dd00h		;c02b   ; 0xDD00 el sitio del puente
	ld bc,0004bh		;c02e
	ldir		;c031
	ld a,(0fcc1h)		;c033   ; 0xFCC1 EXPTBL: que ranuras estan divididas
	ld h,040h		;c036   ; y la BIOS, otra vez en la pagina 1
	call 00024h		;c038   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: poner una ranura
	ei			;c03b
	ret			;c03c

; ----------------------------------------------------------------------
; DATOS gancho_nuevo: Lo que se pone en el gancho de cada cuadro
;   0xc03d..0xc042  (5 bytes)
DATA_gancho_nuevo:
	defb 0c9h,000h,000h,040h,0c9h	; c03d

; ==========================================================================
; Nyanpi - SUMUSIC1.COM: el puente hacia el motor de musica (se ejecuta en 0xdd00)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dd00


; ======================================================================
; CODIGO 0xdd00..0xdd4b  (75 bytes)
; ======================================================================


toca_e:		; Tocar la musica
	jp toca		;dd00   ; toca: Pone el gancho y empieza
calla_e:		; Callar
	jp calla		;dd03   ; calla: Calla y quita el gancho
apaga_e:		; Que se vaya apagando
	jp apaga		;dd06   ; apaga: Se lo dice al motor
ruido_e:		; El ruido A
	jp ruido		;dd09   ; ruido: Se lo pide al motor
toca:		; Pone el gancho y empieza
	di			;dd0c
	ld a,0f7h		;dd0d   ; F7h: el gancho llama al motor
	ld (0fd9fh),a		;dd0f   ; 0xFD9F el gancho de cada cuadro
	ld iy,(0f341h)		;dd12   ; 0xF341 en que ranura esta la memoria de la pagina 0
	ld ix,0412bh		;dd16   ; el motor: tocar
	call 0001ch		;dd1a   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llamar a otra ranura
	ei			;dd1d
	ret			;dd1e
calla:		; Calla y quita el gancho
	ld iy,(0f341h)		;dd1f   ; 0xF341 en que ranura esta la memoria de la pagina 0
	ld ix,04245h		;dd23   ; el motor: callar
	call 0001ch		;dd27   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llamar a otra ranura
	di			;dd2a
	ld a,0c9h		;dd2b   ; un `ret`
	ld (0fd9fh),a		;dd2d   ; 0xFD9F el gancho de cada cuadro
	ei			;dd30
	ret			;dd31
apaga:		; Se lo dice al motor
	ld hl,0400fh		;dd32   ; 0x400F si la musica se apaga, dentro del motor
	ld e,004h		;dd35   ; cada cuatro cuadros
	ld a,(0f342h)		;dd37   ; 0xF342 en que ranura esta la memoria de la pagina 1
	call 00014h		;dd3a   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribir en otra ranura
	ei			;dd3d
	ret			;dd3e
ruido:		; Se lo pide al motor
	ld hl,0400ch		;dd3f   ; 0x400C el ruido que se pide, dentro del motor
	ld e,a			;dd42
	ld a,(0f342h)		;dd43   ; 0xF342 en que ranura esta la memoria de la pagina 1
	call 00014h		;dd46   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribir en otra ranura
	ei			;dd49
	ret			;dd4a

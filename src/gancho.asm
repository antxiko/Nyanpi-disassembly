; ==========================================================================
; Nyanpi - el puente de la interrupcion (se ejecuta en 0xc700)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c700


; ======================================================================
; CODIGO 0xc700..0xc70d  (13 bytes)
; ======================================================================


gancho:		; El puente: de la BIOS a la musica
	ld a,(0c018h)		;c700   ; en que ranura esta DMSYS
	push af			;c703
	pop iy		;c704
	ld ix,016e5h		;c706   ; un cuadro de musica
	call 0c042h		;c70a   ; por la llamada entre ranuras del residente

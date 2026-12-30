; ==========================================================================
; Nyanpi - el PSG, a cero (se ejecuta en 0x132b)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0132b


; ----------------------------------------------------------------------
; DATOS psg_ceros: Los once registros del PSG, a cero
;   0x132b..0x1336  (11 bytes)
DATA_psg_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 132b  ...........

; ======================================================================
; CODIGO 0x1336..0x1346  (16 bytes)
; ======================================================================


psg_a_cero:		; Los once primeros registros del PSG, a cero
	ld hl,0132bh		;1336   ; la lista de abajo
	sub a			;1339
psg_registro:		; Uno
	ld e,(hl)			;133a
	call 00093h		;133b   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;133e
	inc a			;133f
	cp 00bh		;1340   ; once registros
	jp nz,psg_registro		;1342   ; psg_registro: Uno
	ret			;1345

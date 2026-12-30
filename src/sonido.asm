; ==========================================================================
; Nyanpi - el motor de sonido de DMSYS (se ejecuta en 0x1353)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01353


; ----------------------------------------------------------------------
; DATOS variables_musica: Las variables del motor de sonido, a cero en el
;   disco
;   0x1353..0x16e5  (914 bytes)
DATA_variables_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1353  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1363  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1373  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1383  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1393  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 13f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1403  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1413  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1423  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1433  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1443  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1453  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1463  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1473  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1483  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1493  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 14f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1503  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1513  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1523  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1533  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1543  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1553  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1563  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1573  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1583  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1593  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 15f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1603  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1613  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1623  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1633  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1643  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1653  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1663  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1673  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1683  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1693  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16d3  ................
	defb 000h,000h	; 16e3

; ======================================================================
; CODIGO 0x16e5..0x1b49  (1124 bytes)
; ======================================================================


L_16E5:
	ld hl,01457h		;16e5
	bit 2,(hl)		;16e8   ; ya esta dentro
	ret nz			;16ea   ; ya dentro: vuelve
	call espera_corta_1B4E		;16eb   ; corta los sonidos que se pidieron parar
	call calla_chips		;16ee   ; a los chips lo del cuadro anterior
	set 2,(hl)		;16f1   ; ya dentro
	bit 0,(hl)		;16f3   ; bit 0: todas las voces como repetidas, siguen por donde iban
	jp z,cuadro_voces		;16f5   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
	res 0,(hl)		;16f8   ; ya no: piden pausa
	push hl			;16fa
	sub a			;16fb   ; el sonido 0
	call pon_sonido		;16fc   ; pon_sonido: Reparte las voces del sonido A
	ld hl,014c1h		;16ff
	ld de,00028h		;1702   ; 0x28 bytes por ficha
	ld b,00eh		;1705
sonido_1707:
	set 1,(hl)		;1707   ; que no suelten la nota
	add hl,de			;1709   ; a la ficha siguiente
	djnz sonido_1707		;170a   ; todos
	pop hl			;170c   ; el estado
	jr cuadro_voces		;170d   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
cuadro_sola:		; Solo la voz 12
	ld b,001h		;170f   ; una sola
	ld ix,016bdh		;1711   ; la voz de los efectos
	jr voz		;1715   ; voz: Una voz, si esta en marcha
cuadro_voces:		; En pausa, o si suena la voz 12, solo ella
	bit 1,(hl)		;1717   ; en pausa, solo la de los efectos
	jr nz,cuadro_sola		;1719   ; cuadro_sola: Solo la voz 12
	ld a,(016bdh)		;171b   ; la voz de los efectos
	and a			;171e   ; y si hay un efecto que manda, tambien
	jr nz,cuadro_sola		;171f   ; cuadro_sola: Solo la voz 12
	ld b,00dh		;1721
	ld ix,014b5h		;1723   ; las ocho voces
voz:		; Una voz, si esta en marcha
	ld a,(ix+000h)		;1727   ; a que da: 0 tono, 1 ruido, 7 en uso
	and a			;172a   ; parado?
	jp z,voz_baja_17D5		;172b   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
	ld d,a			;172e   ; D' = estado
	ld e,(ix+00bh)		;172f   ; avisos de la voz
	ld c,(ix+00ch)		;1732   ; mas avisos
	exx			;1735   ; el otro juego de registros: D que suena, E y C marcas
	ld a,(ix+005h)		;1736   ; lo deprisa que va
	and a			;1739   ; velocidad 0: una cuenta por cuadro
	jr z,voz_1744		;173a   ; voz_avanza: Un tiempo mas de la nota
	add a,(ix+00fh)		;173c   ; cuenta del tiempo
	ld (ix+00fh),a		;173f   ; la cuenta se pasa de 255: avanza la nota
	jr nc,voz_volumen		;1742   ; voz_volumen: Con envolvente o el volumen tal cual
voz_1744:
	ld b,(ix+00dh)		;1744   ; cuadros que lleva la nota
	exx			;1747   ; al otro juego de registros: los avisos
	bit 2,e		;1748
	exx			;174a
	jr z,voz_tiempo		;174b   ; voz_tiempo: Al acabar la nota, la orden siguiente
	ld a,(ix+015h)		;174d   ; cuando se corta
	and a			;1750   ; no se corta
	jr z,voz_tiempo		;1751   ; voz_tiempo: Al acabar la nota, la orden siguiente
	cp b			;1753
	jr z,voz_suelta		;1754   ; justo
	jr nc,voz_tiempo		;1756   ; aun no
voz_suelta:		; Suelta la nota
	exx			;1758   ; cambia de registros
	res 2,e		;1759   ; ya no: nota soltada
	ld (ix+00bh),e		;175b   ; avisos de la voz
	exx			;175e   ; cambia de registros
voz_tiempo:		; Al acabar la nota, la orden siguiente
	inc b			;175f   ; un cuadro mas
	ld (ix+00dh),b		;1760   ; cuadros que lleva la nota
	ld a,b			;1763
	cp (ix+00eh)		;1764   ; cuadros de la nota
	call z,lee		;1767   ; lee: La orden siguiente
voz_volumen:		; Con envolvente o el volumen tal cual
	ld a,(ix+002h)		;176a   ; envolvente
	add a,a			;176d   ; x2
	jr z,voz_volumen_1777		;176e
	bit 4,(ix+001h)		;1770   ; la del PSG?
	jp z,voz_envolvente		;1774   ; voz_envolvente: Con envolvente
voz_volumen_1777:
	ld a,(ix+001h)		;1777   ; volumen
	ld (014b4h),a		;177a   ; volumen de ahora
	jp voz_envolvente_1783		;177d   ; a lo_que_cambia_en_ella
voz_envolvente:		; Con envolvente
	call envolvente		;1780   ; envolvente: El volumen de este cuadro
voz_envolvente_1783:
	exx			;1783   ; al otro juego de registros: los avisos
	bit 0,c		;1784   ; bit 0: desliza
	exx			;1786
	call nz,portamento		;1787   ; portamento: Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
	ld a,(ix+003h)		;178a   ; temblor
	and 03fh		;178d   ; el numero de temblor, sin los dos bits altos
	add a,a			;178f   ; x2
	call nz,vibrato		;1790   ; vibrato: Lo que se suma al periodo este cuadro
	exx			;1793   ; al otro juego de registros: los avisos
	bit 1,d		;1794   ; ¿suena ruido?
	exx			;1796
	call nz,ruido_cambia		;1797   ; ruido_cambia: El ruido cambia por cuadro
	exx			;179a   ; al otro juego de registros: los avisos
	bit 7,e		;179b   ; ¿desliza?
	exx			;179d
	call nz,desliza		;179e   ; desliza: Pasa de una nota a otra: de semitono en semitono, o por fracciones
	call voz_chip		;17a1   ; y a su chip
	exx			;17a4   ; cambia de registros
	bit 5,e		;17a5   ; ¿va bajando el volumen?
	jp z,voz_baja_17D2		;17a7   ; ¿va bajando el volumen?
	ld a,(ix+018h)		;17aa   ; lo deprisa que cambia el volumen
	add a,(ix+019h)		;17ad   ; cuenta del volumen
	ld (ix+019h),a		;17b0   ; cuando se pasa de 255, un punto menos
	jr nc,voz_baja_17D2		;17b3   ; voz_guarda: Guarda sus marcas
	ld a,(ix+001h)		;17b5   ; volumen
	cp (ix+01ah)		;17b8   ; hasta que volumen
	jp nz,voz_baja		;17bb   ; aun no ha llegado
	set 1,e		;17be   ; ha llegado al volumen
	jp voz_baja_17D2		;17c0   ; a a_la_siguiente
voz_baja:		; Un punto menos
	res 1,e		;17c3   ; ya no: ha llegado al volumen
	ld a,(ix+001h)		;17c5   ; volumen
	dec a			;17c8
	bit 4,e		;17c9   ; bit 4: baja
	jr nz,voz_baja_17CF		;17cb
	add a,002h		;17cd   ; sube
voz_baja_17CF:
	ld (ix+001h),a		;17cf   ; volumen
voz_baja_17D2:
	ld (ix+00bh),e		;17d2   ; avisos de la voz
voz_baja_17D5:
	ld a,(01457h)		;17d5
	and 03fh		;17d8
	ld (01457h),a		;17da
	ld de,00028h		;17dd   ; 0x28
	add ix,de		;17e0   ; el canal siguiente
	dec b			;17e2
	jp nz,voz		;17e3   ; las siete
	call espera_corta_1B4E		;17e6   ; los que se pidieron parar mientras
	ld hl,01457h		;17e9
	bit 5,(hl)		;17ec   ; bit 5: fundido?
	jr z,voz_baja_1817		;17ee
	ld de,(01469h)		;17f0   ; cuenta del general
	ld a,(01468h)		;17f4   ; lo deprisa que baja el general
	add a,e			;17f7   ; + el acumulador
	ld (01469h),a		;17f8   ; cuenta del general
	jr nc,voz_baja_1817		;17fb   ; sin acarreo: aun no
	ld a,(0146bh)		;17fd   ; volumen general
	cp d			;1800   ; ya ha llegado
	jr z,voz_baja_1817		;1801   ; ya esta donde tenia que estar
	bit 4,(hl)		;1803   ; bit 4: hacia arriba
	jr nz,voz_baja_1813		;1805   ; hacia arriba o hacia abajo
	inc a			;1807
	ld (0146bh),a		;1808   ; volumen general
	cp d			;180b
	jr nz,voz_baja_1817		;180c
	call funde_quita		;180e   ; ha llegado: deja de fundir
	jr voz_baja_1817		;1811
voz_baja_1813:
	dec a			;1813   ; hacia abajo
	ld (0146bh),a		;1814   ; volumen general
voz_baja_1817:
	ld hl,01457h		;1817
	res 2,(hl)		;181a   ; ya se puede volver a entrar
a_los_chips:		; Manda solo lo que ha cambiado
	ld a,(014b2h)		;181c   ; que chip hay
	and a			;181f   ; sin FM, solo el PSG
	jp p,psg		;1820   ; solo hay PSG
	ld bc,02971h		;1823   ; los instrumentos
	bit 5,a		;1826   ; ¿MSX-AUDIO o MSX-MUSIC?
	jp z,music		;1828   ; music: El instrumento propio, si ha cambiado
	push bc			;182b   ; MSX-AUDIO, por los puertos 0xC0 y 0xC1
	ld d,000h		;182c   ; D = canal
	ld e,000h		;182e   ; E = el primer operador del canal
	ld ix,0146ch		;1830   ; tono de cada voz de FM, byte bajo
	exx			;1834   ; cambia de registros
	ld de,0149bh		;1835   ; lo ultimo que se mando
	ld hl,014a4h		;1838   ; lo ultimo que se mando
	ld b,006h		;183b   ; seis canales y tambores, o nueve
	bit 6,a		;183d   ; sin tambores
	jr z,a_los_chips_1843		;183f
	ld b,009h		;1841   ; nueve
a_los_chips_1843:
	exx			;1843   ; cambia de registros
audio_canal:		; Un canal del MSX-AUDIO
	ld a,(ix+01bh)		;1844   ; cuanto sube el tono
	ld l,a			;1847   ; ocho bytes por instrumento
	ld h,000h		;1848
	add hl,hl			;184a   ; x2
	add hl,hl			;184b   ; x4
	add hl,hl			;184c   ; 8 bytes por instrumento
	cp 010h		;184d
	jp nc,audio_canal_1858		;184f
	ld bc,02971h		;1852
	jp audio_canal_185A		;1855
audio_canal_1858:
	pop bc			;1858   ; la apilada
	push bc			;1859
audio_canal_185A:
	add hl,bc			;185a   ; + el instrumento x 8
	push hl			;185b
	pop iy		;185c   ; IY = sus 8 bytes
	cp (ix+024h)		;185e   ; ¿es el que ya tiene?
	jp z,audio_volumen		;1861   ; ya lo tiene puesto
	ld (ix+024h),a		;1864   ; instrumento ya puesto
	ld a,e			;1867   ; 0x20 + operador: modulador
	or 020h		;1868   ; registros 0x20: multiplicador
	out (0c0h),a		;186a   ; registro del MSX-AUDIO
	ld a,(iy+000h)		;186c   ; a que da: 0 tono, 1 ruido, 7 en uso
	out (0c1h),a		;186f   ; su valor
	call espera_fm		;1871   ; una espera
	ld a,e			;1874   ; 0x23 + operador: portador
	or 020h		;1875
	add a,003h		;1877   ; el segundo, tres mas alla
	out (0c0h),a		;1879   ; registro del MSX-AUDIO
	ld a,(iy+001h)		;187b   ; volumen
	out (0c1h),a		;187e   ; su valor
	call espera_corta		;1880   ; el chip necesita un respiro
	bit 5,(iy+003h)		;1883   ; temblor
	jp nz,audio_canal_1899		;1887
	ld a,e			;188a   ; registros 0x40: nivel
	or 040h		;188b   ; registro 40: volumen
	out (0c0h),a		;188d   ; registro del MSX-AUDIO
	ld a,(iy+002h)		;188f   ; envolvente
	out (0c1h),a		;1892   ; su valor
	call espera_fm		;1894   ; espera_fm: push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	add a,000h		;1897   ; (relleno)
audio_canal_1899:
	ld a,e			;1899   ; 0x60 + operador: ataque y caida del modulador
	or 060h		;189a   ; registros 0x60: ataque y caida
	out (0c0h),a		;189c   ; registro del MSX-AUDIO
	ld a,(iy+004h)		;189e   ; transporte
	out (0c1h),a		;18a1   ; su valor
	call espera_fm		;18a3   ; espera_fm: push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	ld a,e			;18a6
	or 060h		;18a7   ; el segundo
	add a,003h		;18a9
	out (0c0h),a		;18ab   ; registro del MSX-AUDIO
	ld a,(iy+005h)		;18ad   ; lo deprisa que va
	out (0c1h),a		;18b0   ; su valor
	call espera_fm		;18b2   ; espera_fm: push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	ld a,e			;18b5   ; 0x80 + operador: sostenido y relajacion del modulador
	or 080h		;18b6   ; registros 0x80: sostenido
	add a,000h		;18b8
	out (0c0h),a		;18ba   ; registro del MSX-AUDIO
	ld a,(iy+006h)		;18bc   ; lo que desafina
	out (0c1h),a		;18bf   ; su valor
	bit 5,(ix+009h)		;18c1   ; si la nota se sostiene, caida lenta
	ld a,(iy+007h)		;18c5   ; la partitura, byte bajo
	jp z,audio_rel		;18c8   ; audio_rel: La caida de la portadora
	and 0f0h		;18cb   ; bit 5: se queda sonando
	or 005h		;18cd
audio_rel:		; La caida de la portadora
	ld b,a			;18cf
	ld a,e			;18d0   ; el segundo
	or 080h		;18d1
	add a,003h		;18d3
	out (0c0h),a		;18d5   ; registro del MSX-AUDIO
	ld a,b			;18d7
	out (0c1h),a		;18d8   ; su valor
	ld a,(iy+003h)		;18da   ; temblor
	add a,a			;18dd   ; x2
	bit 6,a		;18de   ; bit 6: la conexion
	jr z,audio_rel_18E4		;18e0
	or 001h		;18e2   ; ... al bit 0
audio_rel_18E4:
	and 00fh		;18e4   ; y como se juntan los operadores
	ld b,a			;18e6
	ld a,d			;18e7   ; 0xC0 + canal
	or 0c0h		;18e8   ; registro 0xC0: realimentacion
	out (0c0h),a		;18ea   ; registro del MSX-AUDIO
	ld a,b			;18ec
	out (0c1h),a		;18ed   ; su valor
	nop			;18ef   ; tiempo
	and 000h		;18f0
audio_volumen:		; El volumen, en el nivel de la portadora
	ld a,(ix+009h)		;18f2   ; instrumento de FM
	and a			;18f5
	jr nz,audio_nivel		;18f6   ; es un silencio
	exx			;18f8   ; cambia de registros
	cp (hl)			;18f9   ; ya estaba callado?
	jp z,audio_otro		;18fa   ; ya lo era
	exx			;18fd   ; cambia de registros
	ld (ix+012h),00fh		;18fe   ; la duracion de antes
audio_nivel:		; De 4 bits a los 6 del chip
	ld a,e			;1902   ; 0x43 + operador: el nivel del portador
	or 040h		;1903   ; registro 40, del segundo
	add a,003h		;1905
	out (0c0h),a		;1907   ; registro del MSX-AUDIO
	ld a,(ix+012h)		;1909   ; la duracion de antes
	add a,a			;190c   ; x2
	add a,a			;190d   ; x4
	cp 03ch		;190e   ; el maximo
	jr nz,audio_suma		;1910   ; audio_suma: Con la escala del instrumento
	add a,003h		;1912   ; del todo callado
audio_suma:		; Con la escala del instrumento
	ld c,a			;1914
	ld a,(iy+003h)		;1915   ; temblor
	and 0c0h		;1918   ; lo que es del instrumento
	or c			;191a   ; + el nivel
	out (0c1h),a		;191b   ; su valor
	bit 5,(iy+003h)		;191d   ; en paralelo, tambien el otro operador
	jp z,audio_tono		;1921   ; el primero solo si suenan los dos
	ld a,(iy+002h)		;1924   ; envolvente
	and 0c0h		;1927   ; su escala
	or c			;1929   ; + el nivel
	ld c,a			;192a
	ld a,e			;192b   ; registro 40, del primero
	or 040h		;192c
	out (0c0h),a		;192e   ; registro del MSX-AUDIO
	ld a,c			;1930
	out (0c1h),a		;1931   ; su valor
	push hl			;1933   ; para dar tiempo
	pop hl			;1934
	bit 0,a		;1935   ; tiempo
audio_tono:		; El tono
	ld a,(ix+000h)		;1937   ; a que da: 0 tono, 1 ruido, 7 en uso
	ld b,(ix+009h)		;193a   ; instrumento de FM
	add a,a			;193d   ; x2
	rl b		;193e   ; la octava, corrida
	jp nc,audio_tecla		;1940   ; sin el...
	ld c,a			;1943   ; C = los 8 bits bajos
	exx			;1944   ; cambia de registros
	ex de,hl			;1945   ; DE' = la copia
	cp (hl)			;1946   ; la misma?
	ld (hl),a			;1947   ; la nueva
	ex de,hl			;1948
	exx			;1949   ; cambia de registros
	jp z,audio_tecla		;194a   ; ya estaba
	ld a,d			;194d   ; 0xA0 + canal
	or 0a0h		;194e   ; registros 0xA0: tono, bajo
	out (0c0h),a		;1950   ; registro del MSX-AUDIO
	ld a,c			;1952
	out (0c1h),a		;1953   ; su valor
	bit 0,a		;1955   ; tiempo
	bit 0,a		;1957   ; tiempo
	and 000h		;1959
audio_tecla:		; Registros 0xB0: tono alto y tecla
	ld a,b			;195b   ; el 0xB0
	exx			;195c   ; cambia de registros
	cp (hl)			;195d   ; el mismo de antes?
	jp z,audio_otro		;195e   ; ya estaba
	exx			;1961   ; cambia de registros
	ld a,d			;1962   ; 0xB0 + canal
	or 0b0h		;1963   ; registro B0: tono, octava y si suena
	out (0c0h),a		;1965   ; registro del MSX-AUDIO
	ld a,b			;1967
	bit 7,a		;1968   ; bit 7: soltar y golpear otra vez?
	jp z,audio_sigue		;196a   ; audio_sigue: Sin volver a pulsar
	and 0dfh		;196d   ; primero suelta la tecla
	out (0c1h),a		;196f   ; su valor
	and 040h		;1971   ; bit 6: sostenido
	ld a,(iy+007h)		;1973   ; la partitura, byte bajo
	jr z,audio_pulsa		;1976   ; no hay que mantenerla
	and 0f0h		;1978
	or 005h		;197a
audio_pulsa:		; Y la vuelve a pulsar
	ld c,a			;197c
	ld a,b			;197d   ; el tono y la octava
	and 03fh		;197e   ; sin los bits 6-7
	exx			;1980   ; cambia de registros
	ld (hl),a			;1981   ; a la copia
	out (0c1h),a		;1982   ; su valor
	exx			;1984   ; cambia de registros
	ld a,e			;1985   ; 0x83 + operador
	or 080h		;1986   ; registro 80, del segundo
	add a,003h		;1988
	call espera_corta		;198a   ; espera_corta: Solo la llamada y el `ret`
	bit 0,a		;198d   ; tiempo
	and 0ffh		;198f   ; no hace nada: pierde tiempo
	out (0c0h),a		;1991   ; registro del MSX-AUDIO
	ld a,c			;1993   ; la relajacion
	out (0c1h),a		;1994   ; su valor
	nop			;1996   ; tiempo
	exx			;1997   ; cambia de registros
	jp audio_otro		;1998   ; audio_otro: El canal siguiente
audio_sigue:		; Sin volver a pulsar
	out (0c1h),a		;199b   ; su valor
	and 03fh		;199d   ; sin el aviso de nota
	exx			;199f   ; cambia de registros
	ld (hl),a			;19a0   ; a la copia
audio_otro:		; El canal siguiente
	inc de			;19a1   ; las copias...
	inc hl			;19a2
	inc ix		;19a3   ; ... y los registros del canal siguiente
	dec b			;19a5
	jp z,audio_tambores		;19a6   ; no quedan
	exx			;19a9   ; cambia de registros
	inc d			;19aa   ; el canal siguiente
	inc e			;19ab   ; y su operador: 0, 1, 2...
	ld a,e			;19ac
	cp 003h		;19ad   ; los operadores van de tres en tres, con huecos
	jp nz,audio_hueco		;19af   ; audio_hueco: El hueco
	ld e,008h		;19b2   ; la segunda tanda
	jp audio_canal		;19b4   ; audio_canal: Un canal del MSX-AUDIO
audio_hueco:		; El hueco
	jp c,audio_canal		;19b7   ; audio_canal: Un canal del MSX-AUDIO
	cp 00bh		;19ba   ; tras el 10...
	jp nz,audio_canal		;19bc   ; audio_canal: Un canal del MSX-AUDIO
	ld e,010h		;19bf   ; y la tercera
	jp audio_canal		;19c1   ; audio_canal: Un canal del MSX-AUDIO
audio_tambores:		; Suelta los tambores que vuelven a sonar y los pulsa
	pop bc			;19c4   ; registro 0xBD: los tambores
	ld a,0bdh		;19c5   ; registro BD: el ritmo
	out (0c0h),a		;19c7   ; registro del MSX-AUDIO
	ld a,(0149ah)		;19c9   ; los tambores de antes
	ld c,a			;19cc
	or 0c0h		;19cd
	out (0c1h),a		;19cf   ; su valor
	ld a,(01499h)		;19d1   ; los tambores que suenan
	cp c			;19d4   ; distinta?
	jp z,audio_vol_tambores		;19d5   ; los mismos tambores
	or 0c0h		;19d8
	call espera_corta		;19da   ; espera_corta: Solo la llamada y el `ret`
	nop			;19dd   ; tiempo
	out (0c1h),a		;19de   ; su valor
	and 03fh		;19e0
audio_vol_tambores:		; Sus volumenes
	and a			;19e2   ; hay percusion?
	jp z,psg		;19e3   ; psg: Los once primeros registros del PSG, siempre
	ld bc,00350h		;19e6
	ld de,01484h		;19e9   ; volumen de los tambores
	ld hl,014adh		;19ec   ; volumen de los tambores, ya puesto
audio_tambor:		; Un nivel
	ld a,(de)			;19ef   ; ha cambiado
	cp (hl)			;19f0   ; el mismo?
	jr z,audio_tambor2		;19f1   ; ya estaba
	ld a,c			;19f3   ; el volumen de ese tambor
	add a,003h		;19f4
	out (0c0h),a		;19f6   ; registro del MSX-AUDIO
	ld a,(de)			;19f8   ; los 4 bits bajos...
	add a,a			;19f9   ; x2
	add a,a			;19fa   ; x4
	and 03ch		;19fb
	cp 03ch		;19fd   ; el maximo
	jr nz,audio_nivel1		;19ff   ; audio_nivel1: El del bajo
	add a,003h		;1a01
audio_nivel1:		; El del bajo
	out (0c1h),a		;1a03   ; su valor
	ld a,c			;1a05   ; el primero (0x50)?
	cp 050h		;1a06   ; el bombo lleva el suyo abajo
	ld a,(de)			;1a08   ; segun cual sea
	jp nz,audio_nivel2		;1a09   ; audio_nivel2: Los otros, en la mitad alta
	add a,a			;1a0c   ; x2
	add a,a			;1a0d   ; x4
	jp audio_nivel3		;1a0e   ; audio_nivel3: A 6 bits
audio_nivel2:		; Los otros, en la mitad alta
	rrca			;1a11   ; y los demas, arriba
	rrca			;1a12
audio_nivel3:		; A 6 bits
	and 03ch		;1a13
	cp 03ch		;1a15   ; el maximo
	jr nz,audio_manda		;1a17   ; audio_manda: Al chip
	add a,003h		;1a19   ; el silencio
audio_manda:		; Al chip
	ex af,af'			;1a1b
	ld a,c			;1a1c   ; 0x50 + n
	out (0c0h),a		;1a1d   ; registro del MSX-AUDIO
	ex af,af'			;1a1f   ; su valor
	out (0c1h),a		;1a20   ; su valor
	ld a,(de)			;1a22   ; se apunta
	ld (hl),a			;1a23   ; apuntado
audio_tambor2:		; El siguiente
	inc c			;1a24   ; el siguiente
	inc de			;1a25
	inc hl			;1a26
	djnz audio_tambor		;1a27   ; audio_tambor: Un nivel
	jp psg		;1a29   ; y ahora el PSG
music:		; El instrumento propio, si ha cambiado
	ld hl,014b0h		;1a2c   ; instrumento propio
	bit 7,(hl)		;1a2f   ; por cambiar?
	jr z,music_canales		;1a31   ; no ha cambiado
	res 7,(hl)		;1a33   ; ya atendido
	ld a,(hl)			;1a35   ; su numero
	ld l,a			;1a36
	ld h,000h		;1a37   ; ocho bytes por instrumento
	add hl,hl			;1a39   ; x2
	add hl,hl			;1a3a   ; x4
	add hl,hl			;1a3b   ; x8
	add hl,bc			;1a3c   ; + la tabla
	ld bc,00800h		;1a3d   ; registros 0 a 7
music_byte:		; Un byte
	ld a,c			;1a40   ; el registro
	out (07ch),a		;1a41   ; registro del MSX-MUSIC
	ld a,(hl)			;1a43   ; el valor
	out (07dh),a		;1a44   ; su valor
	inc c			;1a46   ; el siguiente
	inc hl			;1a47   ; el siguiente
	push hl			;1a48   ; para dar tiempo
	pop hl			;1a49
	bit 0,a		;1a4a   ; tiempo
	bit 0,a		;1a4c   ; tiempo
	djnz music_byte		;1a4e   ; music_byte: Un byte
music_canales:		; Seis canales o nueve
	ld hl,0146ch		;1a50   ; tono de cada voz de FM, byte bajo
	ld de,01475h		;1a53   ; tono de cada voz de FM, byte alto
	ld bc,0147eh		;1a56   ; volumen e instrumento de cada voz
	exx			;1a59   ; cambia de registros
	ld de,0149bh		;1a5a   ; lo ultimo que se mando
	ld hl,014a4h		;1a5d   ; lo ultimo que se mando
	ld c,000h		;1a60   ; C' = canal
	ld b,006h		;1a62   ; 6 canales
	bit 6,a		;1a64   ; 9 sin percusion?
	jr z,music_canal		;1a66   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	ld b,009h		;1a68
music_canal:		; Un canal: registro 0x30, instrumento y volumen
	ld a,c			;1a6a   ; 0x30 + canal
	or 030h		;1a6b   ; registro 30: volumen e instrumento
	exx			;1a6d   ; cambia de registros
	out (07ch),a		;1a6e   ; registro del MSX-MUSIC
	ld a,(de)			;1a70   ; el 0x2x
	and a			;1a71
	jr nz,music_nota		;1a72   ; suena
	ld a,01fh		;1a74   ; sin nota: volumen a cero
	out (07dh),a		;1a76   ; su valor
	ld a,(de)			;1a78
	inc bc			;1a79   ; los siguientes
	inc de			;1a7a
	inc hl			;1a7b
	exx			;1a7c   ; cambia de registros
	cp (hl)			;1a7d   ; ya estaba asi?
	jr z,music_otro		;1a7e   ; ya lo estaba
	ld (hl),a			;1a80   ; a la copia
	ld a,c			;1a81   ; 0x20 + canal
	or 020h		;1a82   ; registros 0x20: suelta la tecla
	out (07ch),a		;1a84   ; registro del MSX-MUSIC
	ld a,(hl)			;1a86
	out (07dh),a		;1a87   ; su valor
	nop			;1a89   ; tiempo
	nop			;1a8a   ; tiempo
	jp music_otro		;1a8b   ; music_otro: El canal siguiente
music_salta:		; No ha cambiado el tono alto
	inc de			;1a8e   ; no ha cambiado nada
	inc hl			;1a8f
	exx			;1a90   ; cambia de registros
music_otro:		; El canal siguiente
	inc de			;1a91   ; la siguiente
	inc hl			;1a92
	inc c			;1a93   ; el canal siguiente
	djnz music_canal		;1a94   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	jp music_tambores		;1a96   ; music_tambores: Registro 0x0E: los tambores
music_nota:		; Con nota: instrumento, volumen y tono
	ld a,(bc)			;1a99   ; instrumento y volumen
	out (07dh),a		;1a9a   ; su valor
	inc bc			;1a9c
	ld a,(de)			;1a9d   ; el 0x2x
	exx			;1a9e   ; cambia de registros
	cp (hl)			;1a9f   ; el mismo?
	jp z,music_tono		;1aa0   ; el tono es el mismo
	bit 6,a		;1aa3   ; bit 6: hay que volver a pulsar
	ex af,af'			;1aa5
	ld a,c			;1aa6   ; 0x20 + canal
	set 5,a		;1aa7   ; registros 0x20 a 0x25
	exx			;1aa9   ; cambia de registros
	out (07ch),a		;1aaa   ; registro del MSX-MUSIC
	ex af,af'			;1aac
	jr z,music_pulsa		;1aad   ; sigue la de antes
	and 0efh		;1aaf   ; la suelta
	out (07dh),a		;1ab1   ; su valor
	or 010h		;1ab3   ; y la vuelve a tocar
	call espera_fm		;1ab5   ; espera_fm: push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	and 0ffh		;1ab8   ; no hace nada: pierde tiempo
	nop			;1aba   ; tiempo
music_pulsa:		; Registro 0x20
	out (07dh),a		;1abb   ; su valor
	and 09fh		;1abd   ; sin los avisos
	exx			;1abf   ; cambia de registros
	ld (hl),a			;1ac0   ; ... a la copia
music_tono:		; Registro 0x10: tono, bajo
	ld a,(de)			;1ac1   ; la copia del 0x1x
	exx			;1ac2   ; cambia de registros
	cp (hl)			;1ac3   ; la misma?
	jp z,music_salta		;1ac4   ; el mismo
	exx			;1ac7   ; cambia de registros
	ld a,c			;1ac8   ; 0x10 + canal
	or 010h		;1ac9   ; registro 10: el tono, byte bajo
	exx			;1acb   ; cambia de registros
	out (07ch),a		;1acc   ; registro del MSX-MUSIC
	ld a,(hl)			;1ace   ; la frecuencia
	out (07dh),a		;1acf   ; su valor
	inc de			;1ad1
	inc hl			;1ad2
	exx			;1ad3   ; cambia de registros
	ld (de),a			;1ad4   ; a la copia
	inc de			;1ad5
	inc hl			;1ad6
	inc c			;1ad7   ; el canal siguiente
	dec b			;1ad8
	jp nz,music_canal		;1ad9   ; las que queden
music_tambores:		; Registro 0x0E: los tambores
	ld a,00eh		;1adc   ; registro 0E: el ritmo
	out (07ch),a		;1ade   ; registro del MSX-MUSIC
	ld a,(0149ah)		;1ae0   ; los tambores de antes
	out (07dh),a		;1ae3   ; su valor
	ld c,a			;1ae5
	ld a,(01499h)		;1ae6   ; los tambores que suenan
	cp c			;1ae9   ; distinta?
	jp z,music_vol_tambores		;1aea   ; los mismos tambores
	push hl			;1aed   ; para dar tiempo
	pop hl			;1aee
	and 0ffh		;1aef   ; no hace nada: pierde tiempo
	and 0ffh		;1af1   ; no hace nada: pierde tiempo
	out (07dh),a		;1af3   ; su valor
music_vol_tambores:		; Sus volumenes
	and a			;1af5   ; hay percusion?
	jr z,psg		;1af6   ; psg: Los once primeros registros del PSG, siempre
	ld bc,00336h		;1af8   ; 3 registros desde 0x36: los volumenes de la percusion
	ld de,01484h		;1afb   ; volumen de los tambores
	ld hl,014adh		;1afe   ; volumen de los tambores, ya puesto
music_tambor:		; Registros 0x36 a 0x38
	ld a,(de)			;1b01   ; ha cambiado
	cp (hl)			;1b02   ; el mismo?
	jr z,music_tambor2		;1b03   ; ya estaba
	ex af,af'			;1b05
	ld a,c			;1b06   ; 0x36 + n
	out (07ch),a		;1b07   ; registro del MSX-MUSIC
	ex af,af'			;1b09
	out (07dh),a		;1b0a   ; su valor
	ld (hl),a			;1b0c   ; apuntado
music_tambor2:		; El siguiente
	inc c			;1b0d   ; el tambor siguiente
	inc de			;1b0e
	inc hl			;1b0f
	djnz music_tambor		;1b10   ; music_tambor: Registros 0x36 a 0x38
psg:		; Los once primeros registros del PSG, siempre
	ld hl,01458h		;1b12   ; los registros del PSG
	sub a			;1b15   ; A = 0: el registro 0
psg_1B16:
	di			;1b16   ; de uno en uno, sin que se cuele nadie
	out (0a0h),a		;1b17   ; cual
	push af			;1b19
	ld a,(hl)			;1b1a
	out (0a1h),a		;1b1b   ; y que
	ei			;1b1d   ; con interrupciones
	pop af			;1b1e   ; el que sigue
	inc hl			;1b1f   ; el siguiente
	inc a			;1b20
	cp 00bh		;1b21   ; once registros
	jp nz,psg_1B16		;1b23
	ld a,(hl)			;1b26   ; la forma de la envolvente propia del PSG
	and a			;1b27
	ret z			;1b28   ; no se usa
	res 7,a		;1b29   ; el bit 7 dice si ya estaba puesta
	ld (01466h),a		;1b2b   ; la ultima envolvente
	jp m,envolvente_del_psg		;1b2e   ; escribir R#13 la hace empezar de nuevo: solo si toca
	ld a,00dh		;1b31   ; el registro 13: la forma (la reinicia)
	out (0a0h),a		;1b33
	ld a,(hl)			;1b35
	out (0a1h),a		;1b36   ; y con que valor
envolvente_del_psg:		; Lo que dura
	inc hl			;1b38
	ld a,00bh		;1b39   ; el registro 11: el periodo
	out (0a0h),a		;1b3b
	ld a,(hl)			;1b3d
	out (0a1h),a		;1b3e   ; y con que valor
	inc hl			;1b40
	ld a,00ch		;1b41   ; el registro 12
	out (0a0h),a		;1b43
	ld a,(hl)			;1b45
	out (0a1h),a		;1b46   ; y con que valor
	ret			;1b48

; ----------------------------------------------------------------------
; DATOS espera_larga: `push hl` y `pop hl`: una espera algo mas larga, a la
;   que nadie salta
;   0x1b49..0x1b4b  (2 bytes)
DATA_espera_larga:
	defb 0e5h,0e1h	; 1b49

; ======================================================================
; CODIGO 0x1b4b..0x1bfd  (178 bytes)
; ======================================================================


espera_fm:		; push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	push hl			;1b4b   ; el tiempo...
	pop hl			;1b4c   ; ... para el chip FM
espera_corta:		; Solo la llamada y el `ret`
	ret			;1b4d
espera_corta_1B4E:
	ld a,(01455h)		;1b4e   ; sonido que pide una partitura
	and a			;1b51
	call nz,pide		;1b52   ; (funcion 3) el sonido A con las interrupciones cerradas
	ld a,(01456h)		;1b55   ; otro sonido que pide una partitura
	and a			;1b58
	call nz,pide		;1b59   ; (funcion 3) el sonido A con las interrupciones cerradas
	sub a			;1b5c
	ld (01455h),a		;1b5d   ; sonido que pide una partitura
	ld (01456h),a		;1b60   ; otro sonido que pide una partitura
	ret			;1b63
desliza:		; Pasa de una nota a otra: de semitono en semitono, o por fracciones
	ld a,(ix+020h)		;1b64   ; paso del deslizamiento
	cp 040h		;1b67   ; mas de 40: por semitonos
	jp c,desliza_fraccion		;1b69   ; desliza_fraccion: Suma o resta una parte del periodo
	and 03fh		;1b6c   ; 0x40 en adelante: semitonos por cuadro
	ld c,a			;1b6e   ; en C
	ld a,(01457h)		;1b6f
	bit 7,a		;1b72   ; nota nueva: de ella parte
	jr z,desliza_semitonos		;1b74   ; desliza_semitonos: La siguiente nota
	ld a,(ix+013h)		;1b76   ; la nota
	and a			;1b79
	jr z,desliza_parte		;1b7a   ; desliza_parte: La nota de partida
	add a,(ix+004h)		;1b7c   ; transporte
desliza_parte:		; La nota de partida
	ld (ix+01bh),a		;1b7f   ; cuanto sube el tono
	ret			;1b82
desliza_semitonos:		; La siguiente nota
	ld a,(ix+01bh)		;1b83   ; cuanto sube el tono
	and a			;1b86
	ret z			;1b87   ; no hay nota
	exx			;1b88   ; al otro juego de registros: los avisos
	bit 6,e		;1b89   ; ¿desliza hacia arriba?
	exx			;1b8b
	jr nz,desliza_arriba		;1b8c   ; hacia arriba o hacia abajo
	sub c			;1b8e
	jr desliza_mira		;1b8f   ; desliza_mira: ¿Se sale de la tabla?
desliza_arriba:		; Hacia arriba
	add a,c			;1b91   ; hacia arriba
desliza_mira:		; ¿Se sale de la tabla?
	jr z,desliza_calla		;1b92   ; desliza_calla: Callada
	ld b,(ix+009h)		;1b94   ; instrumento de FM
	rlc b		;1b97   ; lleva FM
	jr z,desliza_psg		;1b99   ; desliza_psg: PSG: 120
	ld hl,02797h		;1b9b   ; 0x2797 Numero F y octava de las 96 notas del FM
	cp 061h		;1b9e   ; cuantas notas hay
	jr desliza_tono		;1ba0   ; desliza_tono: Su periodo
desliza_psg:		; PSG: 120
	ld hl,02857h		;1ba2   ; las notas del PSG
	cp 079h		;1ba5
desliza_tono:		; Su periodo
	jr nc,desliza_fin		;1ba7   ; se ha salido
	ld (ix+01bh),a		;1ba9   ; cuanto sube el tono
	add a,a			;1bac   ; x2
	ld e,a			;1bad
	ld d,000h		;1bae
	add hl,de			;1bb0
	ld e,(hl)			;1bb1
	inc hl			;1bb2
	ld d,(hl)			;1bb3
	ld (ix+016h),e		;1bb4   ; periodo, byte bajo
	ld (ix+017h),d		;1bb7   ; periodo, byte alto
	ret			;1bba
desliza_fin:		; Fuera de la tabla
	sub a			;1bbb   ; callada
desliza_calla:		; Callada
	ld (ix+01bh),a		;1bbc   ; cuanto sube el tono
	ld (ix+016h),a		;1bbf   ; periodo, byte bajo
	ld (ix+017h),a		;1bc2   ; periodo, byte alto
	ret			;1bc5
desliza_fraccion:		; Suma o resta una parte del periodo
	ld l,(ix+016h)		;1bc6   ; periodo, byte bajo
	ld h,(ix+017h)		;1bc9   ; periodo, byte alto
	ld b,h			;1bcc
	ld c,l			;1bcd
desliza_divide:		; Dividido por dos tantas veces
	srl b		;1bce   ; el tono, entre dos tantas veces
	rr c		;1bd0
	dec a			;1bd2   ; tantas veces
	jp nz,desliza_divide		;1bd3   ; desliza_divide: Dividido por dos tantas veces
	exx			;1bd6   ; al otro juego de registros: los avisos
	bit 6,e		;1bd7   ; ¿desliza hacia arriba?
	exx			;1bd9
	jr nz,desliza_resta		;1bda   ; desliza_resta: Mas agudo en el PSG
	add hl,bc			;1bdc   ; hacia arriba
	ld a,h			;1bdd
	cp 010h		;1bde   ; doce bits
	jr c,desliza_guarda		;1be0   ; desliza_guarda: Lo apunta
	jp desliza_tope		;1be2   ; desliza_tope: Sin pasar de cero
desliza_resta:		; Mas agudo en el PSG
	and a			;1be5   ; sin acarreo
	sbc hl,bc		;1be6   ; menos
	jr nc,desliza_guarda		;1be8   ; desliza_guarda: Lo apunta
desliza_tope:		; Sin pasar de cero
	ld hl,00000h		;1bea   ; se ha pasado: callada
desliza_guarda:		; Lo apunta
	ld (ix+016h),l		;1bed   ; periodo, byte bajo
	ld (ix+017h),h		;1bf0   ; periodo, byte alto
	ret			;1bf3
lee:		; La orden siguiente
	ld e,(ix+007h)		;1bf4   ; la partitura, byte bajo
	ld d,(ix+008h)		;1bf7   ; la partitura, byte alto
	jp lee_byte		;1bfa   ; lee_byte: Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota

; ----------------------------------------------------------------------
; DATOS lee_vuelta: Un `inc de`: a el vuelven las ordenes, porque es la
;   direccion que se deja en la pila
;   0x1bfd..0x1bfe  (1 bytes)
DATA_lee_vuelta:
	defb 013h	; 1bfd

; ======================================================================
; CODIGO 0x1bfe..0x1c1b  (29 bytes)
; ======================================================================


lee_byte:		; Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota
	ld a,(de)			;1bfe   ; el byte
	and a			;1bff
	jp p,nota		;1c00   ; de 00 a 7F, una nota
	cp 0c0h		;1c03
	jp nc,repite_nota_1EF5		;1c05   ; de C0 en adelante, instrumento o silencio
	inc de			;1c08   ; el parametro
	ld hl,01bfdh		;1c09   ; al acabar la orden, sigue leyendo
	push hl			;1c0c
	ld hl,01c1bh		;1c0d   ; las treinta y nueve ordenes
	ld b,000h		;1c10
	add a,a			;1c12   ; x2
	ld c,a			;1c13
	add hl,bc			;1c14
	ld a,(hl)			;1c15   ; la rutina
	inc hl			;1c16
	ld h,(hl)			;1c17
	ld l,a			;1c18
	ld a,(de)			;1c19   ; el parametro
	jp (hl)			;1c1a   ; a ella, con su dato en A

; ----------------------------------------------------------------------
; DATOS ordenes: Las 47 ordenes de las partituras, de la 0x80 a la 0xAE, y dos
;   huecos que apuntan a la tabla de duraciones
;   0x1c1b..0x1c75  (90 bytes)
DATA_ordenes:
	defw 01c75h,01c7ch,01c99h,01ca3h,01cabh,01d9dh,01c93h,01d02h	; 1c1b
	defw 01ca7h,01cbfh,01cech,02612h,01c7ah,01ccfh,01cd8h,01cdch	; 1c2b
	defw 01ce8h,01d1dh,01e55h,01d36h,01d5bh,01d77h,01da7h,01e38h	; 1c3b
	defw 01dc9h,01dabh,01db5h,01dc2h,01d23h,01dcdh,01d80h,01dd1h	; 1c4b
	defw 01e3fh,01d89h,01d93h,01e99h,01ea4h,01ea8h,01eb3h,01ebch	; 1c5b
	defw 01ec4h,01eceh,01d06h,02a59h,02a59h	; 1c6b

; ======================================================================
; CODIGO 0x1c75..0x23d0  (1883 bytes)
; ======================================================================


o_salta:		; 0x80: sigue en otra direccion
	ld l,a			;1c75   ; la direccion viene en la partitura
	inc de			;1c76   ; al parametro
	ld a,(de)			;1c77
	ld h,a			;1c78   ; la direccion nueva
	ex de,hl			;1c79   ; y sigue alli
o_nada:		; 0x8C: no hace nada mas que saltarse a si misma
	dec de			;1c7a   ; una de menos: el que vuelve suma una
	ret			;1c7b
o_repite:		; 0x81: repite; 0x11, con la cuenta de fuera, y lo demas con la de dentro
	inc de			;1c7c
	cp 011h		;1c7d   ; cual de las dos cuentas
	jr z,o_repite2		;1c7f   ; hay dos cuentas de repeticion, una dentro de otra
	dec (ix+010h)		;1c81   ; una vuelta menos
	ld a,(de)			;1c84   ; falta alguna vuelta
	jp nz,o_salta		;1c85   ; aun quedan
	inc de			;1c88
	ret			;1c89   ; o sigue adelante
o_repite2:		; La cuenta de fuera
	dec (ix+011h)		;1c8a   ; vueltas que quedan, las de fuera
	ld a,(de)			;1c8d
	jp nz,o_salta		;1c8e   ; aun quedan
	inc de			;1c91
	ret			;1c92   ; o sigue adelante
o_acaba_y:		; 0x86: acaba y deja su numero en 7D00
	ld a,(ix+014h)		;1c93   ; que sonido es
	ld (01453h),a		;1c96   ; que sonido suena
o_acaba:		; 0x82: la voz se para
	ld (ix+000h),000h		;1c99   ; a que da: 0 tono, 1 ruido, 7 en uso
	pop hl			;1c9d   ; no vuelve al que leia
	pop hl			;1c9e   ; y la de la voz
	exx			;1c9f   ; cambia de registros
	jp voz_baja_17D5		;1ca0   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
o_vibrato:		; 0x83: vibrato
	ld (ix+003h),a		;1ca3   ; temblor
	ret			;1ca6
o_envolvente:		; 0x88: envolvente
	ld (ix+002h),a		;1ca7   ; envolvente
	ret			;1caa
o_portamento:		; 0x84: la nota no salta al tono, se acerca de A en A
	and a			;1cab
	jr z,o_portamento_no		;1cac   ; o_portamento_no: Con 0, ya no
	ld (ix+020h),a		;1cae   ; el paso
	set 0,(ix+00ch)		;1cb1   ; mas avisos
	ld (ix+013h),000h		;1cb5   ; la nota
	ret			;1cb9
o_portamento_no:		; Con 0, ya no
	res 0,(ix+00ch)		;1cba   ; mas avisos
	ret			;1cbe
o_transporta:		; 0x89: sube o baja tantos semitonos
	cp 080h		;1cbf
	jr z,o_sin_transporte		;1cc1   ; o_sin_transporte: 0x80: ninguno
	add a,(ix+004h)		;1cc3   ; transporte
	ld (ix+004h),a		;1cc6   ; transporte
	ret			;1cc9
o_sin_transporte:		; 0x80: ninguno
	ld (ix+004h),000h		;1cca   ; transporte
	ret			;1cce
o_escribe:		; 0x8D: un valor en cualquier byte de la ficha
	ld c,a			;1ccf   ; escribe en cualquier byte de la ficha
	push ix		;1cd0   ; la ficha de la voz
	pop hl			;1cd2
	add hl,bc			;1cd3   ; el que diga
	inc de			;1cd4   ; al parametro
	ld a,(de)			;1cd5
	ld (hl),a			;1cd6   ; con su valor
	ret			;1cd7
o_ruido_paso:		; 0x8E: cuanto cambia el ruido por cuadro
	ld (ix+01ch),a		;1cd8   ; meta del tono, byte bajo
	ret			;1cdb
o_ruido:		; 0x8F: suma al periodo del ruido; con 0, a cero
	and a			;1cdc
	jr z,o_ruido_pon		;1cdd   ; 0 lo deja a cero
	add a,(ix+01dh)		;1cdf   ; meta del tono, byte alto, o el ruido
	and 01fh		;1ce2   ; treinta y dos ruidos
o_ruido_pon:		; De 0 a 31
	ld (ix+01dh),a		;1ce4   ; meta del tono, byte alto, o el ruido
	ret			;1ce7
o_que_suena:		; 0x90: tono, ruido y como
	ld (ix+000h),a		;1ce8   ; a que da: 0 tono, 1 ruido, 7 en uso
	ret			;1ceb
o_volumen:		; 0x8A: sube o baja el volumen
	ld c,(ix+001h)		;1cec   ; volumen
	and a			;1cef   ; hacia abajo?
	jp p,o_volumen_mas		;1cf0   ; hacia arriba
	add a,c			;1cf3   ; + n (negativo)
	jr c,o_volumen_pon		;1cf4   ; no baja de cero
	ld (ix+001h),000h		;1cf6   ; volumen
	ret			;1cfa
o_volumen_mas:		; Hasta 15
	add a,c			;1cfb
	cp 010h		;1cfc   ; quince es lo mas
	jr c,o_volumen_pon		;1cfe   ; quince como mucho
	ld a,00fh		;1d00
o_volumen_pon:		; 0x87: el volumen tal cual
	ld (ix+001h),a		;1d02   ; volumen
	ret			;1d05
L_1D06:
	ld b,a			;1d06   ; un sonido pedido por la musica
	ld a,(01455h)		;1d07   ; sonido que pide una partitura
	and a			;1d0a   ; libre?
	jr nz,segundo_pedido		;1d0b   ; segundo_pedido: Si ya hay un sonido pedido, este va al otro hueco
	ld a,b			;1d0d
	ld (01455h),a		;1d0e   ; sonido que pide una partitura
	ret			;1d11
segundo_pedido:		; Si ya hay un sonido pedido, este va al otro hueco
	ld a,(01456h)		;1d12   ; otro sonido que pide una partitura
	and a			;1d15   ; libre?
	jr nz,segundo_pedido_1D1C		;1d16
	ld a,b			;1d18
	ld (01456h),a		;1d19   ; otro sonido que pide una partitura
segundo_pedido_1D1C:
	ret			;1d1c
o_avisa:		; 0x91: pone bits en 7D00
	ld hl,01453h		;1d1d   ; que sonido suena
	or (hl)			;1d20
	ld (hl),a			;1d21   ; lo mira el programa de la partida
	ret			;1d22
o_transporta_tabla:		; 0x9C: transporta segun las vueltas que queden
	sub (ix+010h)		;1d23   ; por que vuelta va
	ld c,a			;1d26
	inc de			;1d27   ; al parametro
	ld a,(de)			;1d28
	ld l,a			;1d29
	inc de			;1d2a   ; al parametro
	ld a,(de)			;1d2b
	ld h,a			;1d2c
	add hl,bc			;1d2d   ; una lista de transportes
	ld a,(hl)			;1d2e
	add a,(ix+004h)		;1d2f   ; transporte
	ld (ix+004h),a		;1d32   ; transporte
	ret			;1d35
o_baja_volumen:		; 0x93: va bajando el volumen hasta un valor
	ld c,(ix+00bh)		;1d36   ; avisos de la voz
	res 1,c		;1d39   ; ya no: repetida, no suena
	res 4,c		;1d3b   ; bit 7 del dato: en vez de bajar, sube
	and a			;1d3d   ; bit 7?
	jp p,o_baja_volumen_1D43		;1d3e   ; hacia arriba
	set 4,c		;1d41   ; hacia abajo
o_baja_volumen_1D43:
	and 00fh		;1d43   ; hasta donde
	ld (ix+01ah),a		;1d45   ; hasta que volumen
	inc de			;1d48   ; al parametro
	ld a,(de)			;1d49
	ld (ix+018h),a		;1d4a   ; lo deprisa que cambia el volumen
	ld (ix+019h),b		;1d4d   ; cuenta del volumen
	set 5,c		;1d50   ; en marcha
	and a			;1d52   ; velocidad 0?
	jr nz,o_baja_marca		;1d53   ; lo deprisa que va; cero, parado
	res 5,c		;1d55
o_baja_marca:		; Con paso 0, ya no
	ld (ix+00bh),c		;1d57   ; avisos de la voz
	ret			;1d5a
o_desliza:		; 0x94: desliza el tono
	ld b,(ix+00bh)		;1d5b   ; avisos de la voz
	res 6,b		;1d5e   ; hacia arriba
	and a			;1d60   ; bit 7?
	jp p,o_desliza_paso		;1d61   ; o_desliza_paso: El paso; con 0, no desliza
	set 6,b		;1d64   ; hacia abajo
o_desliza_paso:		; El paso; con 0, no desliza
	set 7,b		;1d66   ; en marcha
	and 07fh		;1d68   ; la velocidad
	jr z,o_desliza_no		;1d6a   ; o_desliza_no: Ya no
	ld (ix+020h),a		;1d6c   ; paso del deslizamiento
o_desliza_guarda:		; Lo apunta
	ld (ix+00bh),b		;1d6f   ; avisos de la voz
	ret			;1d72
o_desliza_no:		; Ya no
	res 7,b		;1d73   ; parado
	jr o_desliza_guarda		;1d75   ; o_desliza_guarda: Lo apunta
o_si_baja:		; 0x95: salta mientras el volumen no haya llegado
	bit 1,(ix+00bh)		;1d77   ; avisos de la voz
	jp z,o_salta		;1d7b   ; aun no
	inc de			;1d7e
	ret			;1d7f
o_si_nuevo:		; 0x9E: salta si el sonido no se habia pedido ya
	bit 2,(ix+00ch)		;1d80   ; mas avisos
	jp nz,o_salta		;1d84   ; ya sonaba
	inc de			;1d87   ; si no, adelante
	ret			;1d88
o_si_fm:		; 0xA1: salta si hay FM
	ld a,(014b2h)		;1d89   ; que chip hay
	and a			;1d8c
	ld a,(de)			;1d8d
	jp m,o_salta		;1d8e   ; hay FM
	inc de			;1d91   ; se salta la direccion
	ret			;1d92
o_si_psg:		; 0xA2: salta si no hay FM
	ld a,(014b2h)		;1d93   ; que chip hay
	and a			;1d96
	ld a,(de)			;1d97
	jp p,o_salta		;1d98   ; no hay FM
	inc de			;1d9b   ; se salta la direccion
	ret			;1d9c
o_si_audio:		; 0x85: salta si no es MSX-AUDIO
	ld a,(014b2h)		;1d9d   ; que chip hay
	bit 5,a		;1da0   ; MSX-AUDIO
	jp nz,o_salta		;1da2   ; hay MSX-AUDIO
	inc de			;1da5
	ret			;1da6
o_velocidad:		; 0x96: la velocidad
	ld (ix+005h),a		;1da7   ; lo deprisa que va
	ret			;1daa
o_ligada:		; 0x99: une o separa las notas
	ld a,(ix+000h)		;1dab   ; a que da: 0 tono, 1 ruido, 7 en uso
	xor 010h		;1dae   ; el bit 4, al reves
	ld (ix+000h),a		;1db0   ; a que da: 0 tono, 1 ruido, 7 en uso
	dec de			;1db3   ; sin parametro
	ret			;1db4
o_llama:		; 0x9A: va a otra direccion y apunta por donde seguir
	ld c,a			;1db5   ; el byte bajo
	inc de			;1db6   ; a donde
	ld a,(de)			;1db7   ; el alto
	ld (ix+026h),e		;1db8   ; donde volver
	ld (ix+027h),d		;1dbb   ; +0x27 por donde seguir, byte alto
	ld e,c			;1dbe
	ld d,a			;1dbf
	dec de			;1dc0   ; uno antes
	ret			;1dc1
o_vuelve:		; 0x9B: vuelve
	ld e,(ix+026h)		;1dc2   ; +0x26 por donde seguir, byte bajo
	ld d,(ix+027h)		;1dc5   ; +0x27 por donde seguir, byte alto
	ret			;1dc8
o_canal:		; 0x98, 0x9A y 0x9B: el canal del chip
	ld (ix+006h),a		;1dc9   ; lo que desafina
	ret			;1dcc
o_corte:		; 0x9D: cuando se corta la nota
	ld (ix+015h),a		;1dcd   ; cuando se corta
	ret			;1dd0
o_funde:		; 0x9F: fundido de varias voces a la vez
	ld hl,01457h		;1dd1
	cp 0ffh		;1dd4   ; 0xFF lo quita
	jr nz,o_funde_pon		;1dd6   ; o_funde_pon: Volumen de llegada, sentido y rapidez
funde_quita:		; Todas las voces a su volumen, sin fundido
	res 5,(hl)		;1dd8   ; ya no: hay fundido
	ld a,00fh		;1dda   ; el volumen general, al maximo
	ld (0146bh),a		;1ddc   ; volumen general
	ld bc,00028h		;1ddf
	ld hl,014c0h		;1de2
	ld a,00dh		;1de5
funde_quita_1DE7:
	res 3,(hl)		;1de7   ; ya no les afecta
	add hl,bc			;1de9
	dec a			;1dea
	jr nz,funde_quita_1DE7		;1deb
	ret			;1ded
o_funde_pon:		; Volumen de llegada, sentido y rapidez
	ld c,a			;1dee
	inc de			;1def   ; al parametro
	ld a,(de)			;1df0
	ld b,a			;1df1
	and 00fh		;1df2   ; hasta donde
	ld (0146ah),a		;1df4   ; hasta que volumen general
	res 4,(hl)		;1df7
	set 5,(hl)		;1df9   ; en marcha
	bit 7,b		;1dfb   ; bit 7: hacia abajo
	jr z,o_funde_pon_1E01		;1dfd
	set 4,(hl)		;1dff
o_funde_pon_1E01:
	sub a			;1e01
	ld (01469h),a		;1e02   ; cuenta del general
	inc de			;1e05   ; al parametro
	ld a,(de)			;1e06
	ld (01468h),a		;1e07   ; lo deprisa que baja el general
	inc de			;1e0a   ; al parametro
	ld a,(de)			;1e0b
	and a			;1e0c
	jp m,o_funde_pon_1E13		;1e0d   ; sin tocar el de ahora
	ld (0146bh),a		;1e10   ; y desde que volumen, si no es negativo
o_funde_pon_1E13:
	push de			;1e13
	ld a,c			;1e14
	and 00fh		;1e15   ; cuantas voces (mitad baja) y desde cual (mitad alta)
	ld b,a			;1e17
	ld a,c			;1e18
	rrca			;1e19   ; y desde cual
	rrca			;1e1a
	rrca			;1e1b
	and 01eh		;1e1c   ; el alto: desde cual
	ld e,a			;1e1e   ; DE = A
	ld d,000h		;1e1f
	ld hl,0277dh		;1e21   ; donde esta la ficha de cada una
	add hl,de			;1e24
	ld e,(hl)			;1e25   ; DE = la palabra de (HL)
	inc hl			;1e26
	ld d,(hl)			;1e27
	ld hl,0000bh		;1e28   ; en sus avisos
	add hl,de			;1e2b
	ld de,00028h		;1e2c   ; 0x28 bytes por ficha
o_funde_pon_1E2F:
	set 3,(hl)		;1e2f   ; cada una, marcada
	add hl,de			;1e31   ; el siguiente
	dec b			;1e32
	jp p,o_funde_pon_1E2F		;1e33   ; todos
	pop de			;1e36
	ret			;1e37
o_desafina:		; 0x97: desafina
	add a,(ix+021h)		;1e38   ; desafina
	ld (ix+021h),a		;1e3b   ; desafina
	ret			;1e3e
o_doble:		; 0xA0: la voz suena tambien en otro canal, con su volumen e instrumento
	and a			;1e3f
	jr nz,o_doble_pon		;1e40   ; la quita
	res 0,(ix+00bh)		;1e42   ; avisos de la voz
	ret			;1e46
o_doble_pon:		; Donde estan sus cuatro bytes
	set 0,(ix+00bh)		;1e47   ; la otra voz, la que dobla a esta
	ld (ix+022h),e		;1e4b   ; la voz doblada, byte bajo
	ld (ix+023h),d		;1e4e   ; la voz doblada, byte alto
	inc de			;1e51   ; saltados
	inc de			;1e52
	inc de			;1e53
	ret			;1e54
o_modo_tambores:		; 0x92: con MSX-MUSIC, pasa de tambores a nueve canales, o vuelve con 6
	ld hl,014b2h		;1e55   ; que chip hay
	bit 7,(hl)		;1e58   ; hay FM
	ret p			;1e5a   ; sin FM no hay nada que hacer
	cp 006h		;1e5b
	jr z,o_modo_seis		;1e5d   ; o_modo_seis: De vuelta a seis canales y tambores
	bit 6,(hl)		;1e5f   ; sin tambores
	ret nz			;1e61   ; ya esta quitado
	set 6,(hl)		;1e62   ; sin tambores
	ld c,016h		;1e64   ; las tres ultimas, para notas
	ld a,0ffh		;1e66
	ld (0148dh),a		;1e68   ; los tres instrumentos de esos canales, por mandar
	ld (0148eh),a		;1e6b
	ld (0148fh),a		;1e6e
	bit 5,(hl)		;1e71   ; MSX-AUDIO
	jr z,o_modo_tambores_1E77		;1e73
	ld c,0a6h		;1e75
o_modo_tambores_1E77:
	push de			;1e77   ; las tres voces de ritmo
	ld de,014a1h		;1e78
	ld hl,014aah		;1e7b
	ld b,003h		;1e7e   ; tres voces
	call prepara_vol_258E		;1e80   ; sus tres teclas sueltas
	pop de			;1e83
	sub a			;1e84
	ld (01499h),a		;1e85   ; los tambores que suenan
	ret			;1e88
o_modo_seis:		; De vuelta a seis canales y tambores
	bit 6,(hl)		;1e89   ; con percusion ya?
	ret z			;1e8b   ; ya estaba puesto
	res 6,(hl)		;1e8c   ; con percusion
	push de			;1e8e
	call prepara_2516		;1e8f   ; otra vez los tonos de los tambores
	pop de			;1e92
	ld a,020h		;1e93   ; que suene
	ld (01499h),a		;1e95   ; los tambores que suenan
	ret			;1e98
o_instrumento:		; 0xA3: el instrumento de FM
	ld hl,014b2h		;1e99   ; que chip hay
	bit 7,(hl)		;1e9c   ; hay FM
	jr z,o_instrumento_fin		;1e9e   ; o_instrumento_fin: Sin FM no se toca
	ld (ix+009h),a		;1ea0   ; instrumento de FM
o_instrumento_fin:		; Sin FM no se toca
	ret			;1ea3
o_tambor:		; 0xA4: el tambor
	ld (ix+00ah),a		;1ea4   ; octava o tambor
	ret			;1ea7
o_solo_fm:		; 0xA5: con FM, se salta la orden siguiente
	ld a,(014b2h)		;1ea8   ; que chip hay
	and a			;1eab
	jp p,o_no_salta		;1eac   ; no hay FM
o_salta_una:		; Un byte mas
	inc de			;1eaf   ; dos
	ret			;1eb0
o_no_salta:		; Ninguno
	dec de			;1eb1   ; uno
	ret			;1eb2
o_solo_psg:		; 0xA6: sin FM, se salta la siguiente
	ld a,(014b2h)		;1eb3   ; que chip hay
	and a			;1eb6
	jp p,o_salta_una		;1eb7   ; o_salta_una: Un byte mas
	jr o_no_salta		;1eba   ; o_no_salta: Ninguno
o_si_canal:		; 0xA7: salta si la voz esta en ese canal
	cp (ix+006h)		;1ebc   ; salta segun la nota que toque
	jr z,o_si_canal_1EC3		;1ebf   ; si es su voz
	inc de			;1ec1
	inc de			;1ec2
o_si_canal_1EC3:
	ret			;1ec3
orden_salta_canal:		; 0xA8 n nn nn: salta si va por el canal n del chip
	inc de			;1ec4   ; si no, mira otra
	cp (ix+006h)		;1ec5   ; +0x06 su voz
	ld a,(de)			;1ec8
	jp z,o_salta		;1ec9   ; o_salta: 0x80: sigue en otra direccion
	inc de			;1ecc
	ret			;1ecd
o_forma:		; 0xA9: usa la envolvente propia del PSG: forma y rapidez
	and a			;1ece
	jp z,o_forma_no		;1ecf   ; con 0, la quita
	ld (ix+002h),a		;1ed2   ; envolvente
	set 4,(ix+001h)		;1ed5   ; volumen 16: el que manda es el PSG
	inc de			;1ed9
	ld a,(de)			;1eda   ; donde estan sus volumenes
	ld (ix+024h),a		;1edb   ; instrumento ya puesto
	inc de			;1ede
	ld a,(de)			;1edf
	ld (ix+025h),a		;1ee0   ; vuelta que lleva la repeticion
	ret			;1ee3
o_forma_no:		; Vuelve a la envolvente del programa
	res 4,(ix+001h)		;1ee4   ; envolvente de la tabla
	inc de			;1ee8
	ld a,(de)			;1ee9   ; la de la tabla
	ld (ix+002h),a		;1eea   ; envolvente
	inc de			;1eed
	ret			;1eee
repite_nota:		; 0xDE-0xFF: la misma nota otra vez; el byte es ya su duracion
	ld a,(ix+013h)		;1eef   ; la nota de antes
	jp nota_pon		;1ef2   ; sin avanzar: el byte es la duracion
repite_nota_1EF5:
	cp 0deh		;1ef5   ; 0xDE en adelante...
	jp nc,repite_nota		;1ef7   ; ... repetir
	sub 0c0h		;1efa   ; cuatro bytes cada uno
	jr c,repite_nota		;1efc   ; (no pasa)
	add a,a			;1efe
	add a,a			;1eff   ; x2
	add a,a			;1f00   ; x4
	ld c,a			;1f01
	ld b,000h		;1f02   ; empieza a contar
	ld a,(ix+009h)		;1f04   ; instrumento de FM
	and a			;1f07
	jr z,tambor_psg		;1f08   ; en el PSG, otros
	ld hl,02a31h		;1f0a   ; con FM
	jp tambor_psg_1F13		;1f0d
tambor_psg:		; En el PSG: envolvente, deslizado y ruido
	ld hl,02a09h		;1f10   ; los del PSG
tambor_psg_1F13:
	add hl,bc			;1f13   ; la nota
	ld a,(hl)			;1f14   ; el instrumento de FM
	ld (ix+009h),a		;1f15   ; instrumento de FM
	inc hl			;1f18   ; byte 1
	ld a,(hl)			;1f19   ; la envolvente
	ld (ix+002h),a		;1f1a   ; envolvente
	inc hl			;1f1d   ; byte 2
	ld a,(hl)			;1f1e   ; lo que cambia el tono
	ld c,a			;1f1f   ; nibble y tres bits
	inc hl			;1f20   ; byte 3
	ld a,(hl)			;1f21
	ld b,a			;1f22
	and 01fh		;1f23   ; cinco bits: el ruido o la octava
	ld (ix+01dh),a		;1f25   ; meta del tono, byte alto, o el ruido
	ld (ix+00ah),a		;1f28   ; octava o tambor
	ld a,b			;1f2b   ; tono, ruido o los dos
	and 060h		;1f2c   ; y dos: a que da
	rlca			;1f2e   ; ... a los bits 0-1
	rlca			;1f2f
	rlca			;1f30
	ld b,a			;1f31
	ld a,(ix+000h)		;1f32   ; a que da: 0 tono, 1 ruido, 7 en uso
	and 0fch		;1f35   ; sin tono ni ruido
	or b			;1f37   ; + los suyos
	ld (ix+000h),a		;1f38   ; a que da: 0 tono, 1 ruido, 7 en uso
	bit 7,(hl)		;1f3b   ; ¿desliza?
	jr nz,tambor_psg_1F46		;1f3d
	res 7,(ix+00bh)		;1f3f   ; avisos de la voz
	jp tambor_vibra		;1f43   ; tambor_vibra: Su vibrato
tambor_psg_1F46:
	ld a,c			;1f46   ; con esa rapidez
	call o_desliza		;1f47   ; o_desliza: 0x94: desliza el tono
	ld c,000h		;1f4a   ; sin vibrato
tambor_vibra:		; Su vibrato
	ld (ix+003h),c		;1f4c   ; temblor
	inc hl			;1f4f   ; byte 4
	ld a,(hl)			;1f50   ; su nota
nota:		; Una nota: su periodo y lo que dura
	inc de			;1f51   ; el byte siguiente: la duracion
nota_pon:		; La apunta
	ex af,af'			;1f52   ; la nota, aparte
	ld a,(ix+013h)		;1f53   ; la nota
	and a			;1f56   ; silencio?
	ex af,af'			;1f57   ; la nueva otra vez (y en la otra, si la de antes era silencio)
	ld (ix+013h),a		;1f58   ; la nota
	call periodo		;1f5b   ; el tono que le toca
	ld a,(ix+013h)		;1f5e   ; la nota
	and a			;1f61   ; silencio?
	jr z,nota_pon_1F79		;1f62   ; no habia ninguna sonando
	bit 0,(ix+00ch)		;1f64   ; mas avisos
	jr z,nota_pon_1F79		;1f68   ; va de golpe
	ld (ix+01dh),b		;1f6a   ; meta del tono, byte alto, o el ruido
	ld (ix+01ch),c		;1f6d   ; meta del tono, byte bajo
	ex af,af'			;1f70   ; la de antes era silencio?
	jp z,nota_pon_1F78		;1f71
	ex af,af'			;1f74
	jp nota_pon_1F7F		;1f75   ; se queda como meta
nota_pon_1F78:
	ex af,af'			;1f78
nota_pon_1F79:
	ld (ix+017h),b		;1f79   ; periodo, byte alto
	ld (ix+016h),c		;1f7c   ; periodo, byte bajo
nota_pon_1F7F:
	ld hl,02a58h		;1f7f
	ld a,(de)			;1f82   ; el byte siguiente
	sub 0efh		;1f83   ; 0xEF?
	jp c,nota_pon_1FA3		;1f85
	jp nz,nota_pon_1F90		;1f88
	inc de			;1f8b   ; al parametro
	ld a,(de)			;1f8c   ; ... lo que diga el byte siguiente
	jp nota_pon_1F95		;1f8d
nota_pon_1F90:
	ld c,a			;1f90   ; 0xF0-0xFF: la de la tabla
	ld b,000h		;1f91
	add hl,bc			;1f93
	ld a,(hl)			;1f94
nota_pon_1F95:
	inc de			;1f95
	ld (ix+015h),a		;1f96   ; cuando se corta
	ex de,hl			;1f99
	add a,(hl)			;1f9a   ; + el byte siguiente: lo que calla
	ex de,hl			;1f9b
	ld (ix+00eh),a		;1f9c   ; cuadros de la nota
	inc de			;1f9f   ; ya no hay mas de esta nota
	jp nota_dura_1FBB		;1fa0   ; empieza la nota
nota_pon_1FA3:
	sub 0efh		;1fa3   ; - 0xDE
	jr z,nota_pon_1FAD		;1fa5   ; uno solo: la duracion viene detras
	jp nc,nota_pon_1FB2		;1fa7   ; 0xDF-0xEE: la de la tabla
	jp nota_dura_1FBB		;1faa
nota_pon_1FAD:
	inc de			;1fad   ; al parametro
	ld a,(de)			;1fae
	jp nota_dura		;1faf   ; nota_dura: La lee
nota_pon_1FB2:
	ld c,a			;1fb2
	ld b,000h		;1fb3
	add hl,bc			;1fb5
	ld a,(hl)			;1fb6
nota_dura:		; La lee
	inc de			;1fb7
	ld (ix+00eh),a		;1fb8   ; cuadros de la nota
nota_dura_1FBB:
	ld hl,01457h		;1fbb
	sub a			;1fbe
	ld (ix+00dh),a		;1fbf   ; cuadros que lleva la nota
	ld (ix+01fh),a		;1fc2   ; por donde va el temblor
	ex af,af'			;1fc5   ; la de antes era silencio?
	jr z,nota_nueva		;1fc6   ; nota_nueva: Desde el principio
	bit 4,(ix+000h)		;1fc8   ; a que da: 0 tono, 1 ruido, 7 en uso
	jr nz,nota_guarda		;1fcc   ; nota_guarda: Por donde sigue la partitura
nota_nueva:		; Desde el principio
	ld (ix+01eh),000h		;1fce   ; por donde va la envolvente
	set 2,(ix+00bh)		;1fd2   ; avisos de la voz
	set 6,(hl)		;1fd6   ; bit 6: golpe en este cuadro
nota_guarda:		; Por donde sigue la partitura
	res 1,(ix+00ch)		;1fd8   ; mas avisos
	set 7,(hl)		;1fdc   ; bit 7: nota nueva en este cuadro
	ld (ix+008h),d		;1fde   ; la partitura, byte alto
	ld (ix+007h),e		;1fe1   ; la partitura, byte bajo
	exx			;1fe4   ; cambia de registros
	ld d,(ix+000h)		;1fe5   ; a que da: 0 tono, 1 ruido, 7 en uso
	ld e,(ix+00bh)		;1fe8   ; avisos de la voz
	ld c,(ix+00ch)		;1feb   ; mas avisos
	exx			;1fee   ; cambia de registros
	ret			;1fef
periodo:		; El periodo de la nota A, con su transporte y su desafinado
	ld bc,00000h		;1ff0
	and a			;1ff3
	ret z			;1ff4   ; sin nota, silencio
	bit 3,(ix+000h)		;1ff5   ; bit 3: la nota es el periodo del ruido
	jr nz,periodo_ruido		;1ff9   ; es un ruido
	add a,(ix+004h)		;1ffb   ; transporte
	add a,a			;1ffe   ; x2
	ld c,a			;1fff
	ld a,(ix+009h)		;2000   ; instrumento de FM
	and a			;2003
	jr z,periodo_psg		;2004   ; las del PSG
	ld hl,02797h		;2006   ; 0x2797 Numero F y octava de las 96 notas del FM
	jp periodo_lee		;2009   ; periodo_lee: De la tabla
periodo_psg:		; PSG
	ld hl,02857h		;200c   ; las del PSG
periodo_lee:		; De la tabla
	add hl,bc			;200f   ; la nota
	ld c,(hl)			;2010
	inc hl			;2011
	ld b,(hl)			;2012
	ld a,(ix+021h)		;2013   ; desafina
	and a			;2016
	ret z			;2017   ; afinada
	ld h,000h		;2018   ; un poco mas arriba o mas abajo
	jp p,periodo_desafina		;201a   ; periodo_desafina: El desafinado, con signo
	dec h			;201d
periodo_desafina:		; El desafinado, con signo
	ld l,a			;201e
	add hl,bc			;201f   ; + la frecuencia
	ld c,l			;2020   ; con eso
	ld b,h			;2021
	ret			;2022
periodo_ruido:		; La nota, al ruido
	ld c,a			;2023   ; C = la nota
	add a,(ix+004h)		;2024   ; transporte
	dec a			;2027   ; la nota es el periodo del ruido
	ld (ix+01dh),a		;2028   ; meta del tono, byte alto, o el ruido
	ret			;202b
envolvente:		; El volumen de este cuadro
	ld hl,02aa9h		;202c   ; la tabla de envolventes
	ld c,a			;202f
	ld b,000h		;2030
	add hl,bc			;2032
	ld e,(hl)			;2033   ; la envolvente
	inc hl			;2034
	ld d,(hl)			;2035
	ex de,hl			;2036   ; por donde va
	ld c,(ix+01eh)		;2037   ; por donde va la envolvente
	add hl,bc			;203a   ; el punto que toca
	ld a,(hl)			;203b
	and a			;203c
	jp p,env_paso		;203d   ; es un volumen
	cp 080h		;2040
	jr nz,env_orden		;2042   ; env_orden: 0x81 a 0x84: ordenes
	dec hl			;2044   ; se queda...
	ld a,(hl)			;2045   ; ... en el de antes, sin avanzar
	jp env_suma		;2046   ; env_suma: Mas el volumen de la voz, sin pasar de cero
env_orden:		; 0x81 a 0x84: ordenes
	call orden_curva		;2049   ; 81 a 84: ordenes
env_paso:		; Un paso mas
	inc c			;204c   ; el paso siguiente
	ld (ix+01eh),c		;204d   ; por donde va la envolvente
env_suma:		; Mas el volumen de la voz, sin pasar de cero
	add a,(ix+001h)		;2050   ; volumen
	sub 00fh		;2053   ; quince es el maximo
	jp nc,env_guarda		;2055   ; env_guarda: El volumen de la voz
	sub a			;2058   ; menos de 0: 0
env_guarda:		; El volumen de la voz
	ld (014b4h),a		;2059   ; volumen de ahora
	ret			;205c
orden_curva:		; Ordenes de las envolventes y los vibratos
	cp 081h		;205d   ; 0x81?
	jp nz,curva_vuelve		;205f   ; curva_vuelve: 0x82: al principio
curva_salta:		; 0x81: al punto que diga el byte siguiente
	inc hl			;2062   ; a donde
	ld a,c			;2063   ; el paso
	ld c,(hl)			;2064
	sbc hl,bc		;2065   ; tantos
	sub c			;2067   ; el paso nuevo
	ld c,a			;2068
	dec hl			;2069
	ld a,(hl)			;206a
	ret			;206b
curva_vuelve:		; 0x82: al principio
	cp 082h		;206c   ; 82
	jp nz,curva_espera		;206e   ; curva_espera: 0x83: se queda hasta que se suelte la nota
	sbc hl,bc		;2071   ; al principio
	ld a,(hl)			;2073   ; el primero
	ld c,000h		;2074   ; paso 0
	ret			;2076
curva_espera:		; 0x83: se queda hasta que se suelte la nota
	cp 083h		;2077   ; 0x83?
	jp nz,curva_repite		;2079   ; curva_repite: 0x84: salta mientras no se suelte
	exx			;207c   ; al otro juego de registros: los avisos
	bit 2,e		;207d   ; ¿nota soltada?
	exx			;207f
	jr z,curva_suelta		;2080   ; ya la ha soltado
	dec hl			;2082   ; el ultimo que hubo
	ld a,(hl)			;2083
	dec c			;2084
	ret			;2085
curva_suelta:		; Ya soltada: sigue
	inc c			;2086   ; y pasa al siguiente
	inc hl			;2087
	ld a,(hl)			;2088
	ret			;2089
curva_repite:		; 0x84: salta mientras no se suelte
	exx			;208a   ; al otro juego de registros: los avisos
	bit 2,e		;208b   ; ¿nota soltada?
	exx			;208d
	jr nz,curva_salta		;208e   ; curva_salta: 0x81: al punto que diga el byte siguiente
	inc c			;2090   ; y si no, adelante
	inc c			;2091
	inc hl			;2092
	inc hl			;2093
	ld a,(hl)			;2094
	ret			;2095
vibrato:		; Lo que se suma al periodo este cuadro
	ld hl,02a6bh		;2096   ; la tabla de temblores
	ld c,a			;2099
	ld b,000h		;209a
	add hl,bc			;209c
	ld e,(hl)			;209d   ; el vibrato
	inc hl			;209e
	ld d,(hl)			;209f
	ex de,hl			;20a0   ; por donde va
	ld c,(ix+01fh)		;20a1   ; por donde va el temblor
	add hl,bc			;20a4
	ld a,(hl)			;20a5
	and a			;20a6
	jp p,vib_paso		;20a7   ; es un numero
	cp 085h		;20aa   ; 0x81-0x84?
	jp nc,vib_paso		;20ac   ; tambien
	call orden_curva		;20af   ; orden_curva: Ordenes de las envolventes y los vibratos
vib_paso:		; Un paso mas
	inc c			;20b2   ; el paso siguiente
	ld (ix+01fh),c		;20b3   ; por donde va el temblor
	ld e,(ix+003h)		;20b6   ; temblor
	bit 7,e		;20b9   ; ¿desliza?
	jp z,vib_suma		;20bb   ; bit 7: al reves
	cpl			;20be
	inc a			;20bf
vib_suma:		; Se resta del periodo
	and a			;20c0
	ret z			;20c1   ; no cambia
	ld b,000h		;20c2   ; BC = con signo
	ld c,a			;20c4
	jp p,vib_pon		;20c5   ; con signo
	dec b			;20c8   ; con signo
vib_pon:		; Lo apunta
	ld l,(ix+016h)		;20c9   ; periodo, byte bajo
	ld h,(ix+017h)		;20cc   ; periodo, byte alto
	ld a,h			;20cf
	or l			;20d0
	ret z			;20d1   ; no suena
	ld a,h			;20d2
	sbc hl,bc		;20d3   ; - el desplazamiento
	bit 6,e		;20d5   ; sin cambiar el byte alto?
	jp z,vib_pon_20EB		;20d7   ; en el FM el byte alto lleva la octava
	cp h			;20da   ; cambio?
	jr z,vib_pon_20EB		;20db   ; no ha saltado
	bit 7,b		;20dd   ; se paso hacia abajo?
	jr z,vib_pon_20E6		;20df
	ld (ix+016h),0ffh		;20e1   ; el que sale, al tope
	ret			;20e5   ; no se sale de la octava
vib_pon_20E6:
	ld (ix+016h),000h		;20e6   ; periodo, byte bajo
	ret			;20ea
vib_pon_20EB:
	ld (ix+016h),l		;20eb   ; periodo, byte bajo
	ld (ix+017h),h		;20ee   ; periodo, byte alto
	ret			;20f1
portamento:		; Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
	ld h,(ix+017h)		;20f2   ; periodo, byte alto
	ld l,(ix+016h)		;20f5   ; periodo, byte bajo
	ld a,l			;20f8   ; ¿HL = 0?
	or h			;20f9
	ret z			;20fa   ; no suena
	ld b,(ix+01dh)		;20fb   ; meta del tono, byte alto, o el ruido
	ld c,(ix+01ch)		;20fe   ; meta del tono, byte bajo
	ld a,(ix+009h)		;2101   ; instrumento de FM
	and a			;2104
	jp nz,portamento_fm		;2105   ; en FM se compara la octava aparte
	push hl			;2108
	sbc hl,bc		;2109
	pop hl			;210b
	ret z			;210c   ; ya esta
	jr c,portamento_mas		;210d   ; esta por debajo
	ld a,l			;210f
	sub (ix+020h)		;2110   ; paso del deslizamiento
	ld l,a			;2113
	jr nc,portamento_menos		;2114   ; portamento_menos: Sin pasarse
	dec h			;2116
	jp portamento_menos		;2117   ; portamento_menos: Sin pasarse
portamento_mas:		; PSG, hacia arriba
	ld a,l			;211a   ; sube el periodo poco a poco
	add a,(ix+020h)		;211b   ; paso del deslizamiento
	ld l,a			;211e
	jr nc,portamento_mas_2122		;211f   ; sube
	inc h			;2121
portamento_mas_2122:
	push hl			;2122   ; se paso?
	and a			;2123
	sbc hl,bc		;2124   ; se ha pasado
	pop hl			;2126
	jr z,portamento_guarda		;2127   ; ha llegado
	jr c,portamento_guarda		;2129   ; portamento_guarda: Lo apunta
portamento_llega:		; Ya: justo en la nota
	ld (ix+017h),b		;212b   ; periodo, byte alto
	ld (ix+016h),c		;212e   ; periodo, byte bajo
	ret			;2131
portamento_menos:		; Sin pasarse
	push hl			;2132   ; se paso?
	and a			;2133
	sbc hl,bc		;2134
	pop hl			;2136
	jr c,portamento_llega		;2137   ; se ha pasado
portamento_guarda:		; Lo apunta
	ld (ix+017h),h		;2139   ; periodo, byte alto
	ld (ix+016h),l		;213c   ; periodo, byte bajo
portamento_guarda_213F:
	ret			;213f
portamento_fm:		; FM: con la misma octava se compara el numero F
	ld a,h			;2140
	cp b			;2141
	jr nz,portamento_octava		;2142   ; otra octava
	ld a,l			;2144   ; el byte bajo
	cp c			;2145   ; el mismo?
	jr z,portamento_guarda_213F		;2146   ; ya ha llegado
	jr c,portamento_fm_2156		;2148   ; esta por debajo
	sub (ix+020h)		;214a   ; paso del deslizamiento
	jr c,portamento_fm_2152		;214d
portamento_fm_214F:
	cp c			;214f
	jr nc,portamento_fm_215E		;2150   ; aun no
portamento_fm_2152:
	ld (ix+016h),c		;2152   ; periodo, byte bajo
	ret			;2155
portamento_fm_2156:
	add a,(ix+020h)		;2156   ; paso del deslizamiento
	jr c,portamento_fm_2152		;2159
portamento_fm_215B:
	cp c			;215b
	jr nc,portamento_fm_2152		;215c   ; aun no
portamento_fm_215E:
	ld (ix+016h),a		;215e   ; periodo, byte bajo
	ret			;2161
portamento_octava:		; De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;2162
	jr c,portamento_octava_217C		;2163   ; hacia arriba
	sub (ix+020h)		;2165   ; paso del deslizamiento
	jr z,portamento_octava_216C		;2168
	jr nc,portamento_fm_215E		;216a   ; sin salir del byte
portamento_octava_216C:
	sub 001h		;216c   ; una octava menos
	ld l,a			;216e
	dec h			;216f   ; una octava menos
	dec h			;2170   ; ... (H - 2)
	ld (ix+017h),h		;2171   ; periodo, byte alto
	ld a,h			;2174
	cp b			;2175
	jr nz,portamento_octava_218D		;2176   ; todavia no es la suya
	ld a,l			;2178
	jp portamento_fm_214F		;2179   ; fm baja
portamento_octava_217C:
	add a,(ix+020h)		;217c   ; paso del deslizamiento
	jr nc,portamento_fm_215E		;217f   ; no se sale de la octava
	inc a			;2181   ; una octava mas
	ld l,a			;2182
	inc h			;2183   ; una octava mas
	inc h			;2184   ; ... (H + 2)
	ld (ix+017h),h		;2185   ; periodo, byte alto
	ld a,h			;2188   ; el del destino?
	cp b			;2189
	ld a,l			;218a
	jr z,portamento_fm_215B		;218b   ; ya es la suya
portamento_octava_218D:
	ld (ix+016h),l		;218d   ; periodo, byte bajo
	ret			;2190
ruido_cambia:		; El ruido cambia por cuadro
	ld a,(ix+01ch)		;2191   ; meta del tono, byte bajo
	and a			;2194
	ret z			;2195
	jp m,ruido_tono		;2196   ; ruido_tono: Negativo: sale del propio tono
	add a,(ix+01dh)		;2199   ; meta del tono, byte alto, o el ruido
	ld (ix+01dh),a		;219c   ; meta del tono, byte alto, o el ruido
	ret			;219f
ruido_tono:		; Negativo: sale del propio tono
	ld a,(ix+016h)		;21a0   ; periodo, byte bajo
	rrca			;21a3
	rrca			;21a4
	and 01fh		;21a5   ; el tono hace de ruido
	ld (ix+01dh),a		;21a7   ; meta del tono, byte alto, o el ruido
	ret			;21aa
calla_chips:		; Mezclador cerrado y volumenes a cero
	ld a,0b8h		;21ab   ; todo cerrado
	ld (0145fh),a		;21ad   ; el mezclador del PSG
	sub a			;21b0   ; los tres volumenes
	ld (01460h),a		;21b1   ; los tres volumenes
	ld (01461h),a		;21b4   ; volumen del canal B
	ld (01462h),a		;21b7   ; volumen del canal C
	ld (01463h),a		;21ba   ; forma de la envolvente
	ld a,(014b2h)		;21bd   ; que chip hay
	and a			;21c0
	ret p			;21c1   ; sin FM, ya esta
	and 040h		;21c2   ; con percusion?
	xor 040h		;21c4   ; el ritmo, encendido si lo hay
	srl a		;21c6   ; 0x20 (el modo percusion) o 0
	ld (01499h),a		;21c8   ; los tambores que suenan
	ld (0149ah),a		;21cb   ; los tambores de antes
	sub a			;21ce   ; los nueve canales de FM
	ld (01475h),a		;21cf
	ld (01476h),a		;21d2
	ld (01477h),a		;21d5
	ld (01478h),a		;21d8
	ld (01479h),a		;21db
	ld (0147ah),a		;21de
	ld (0147bh),a		;21e1
	ld (0147ch),a		;21e4
	ld (0147dh),a		;21e7
	dec a			;21ea
	ld (01484h),a		;21eb   ; volumen de los tambores
	ld (01485h),a		;21ee   ; los cinco tambores, callados
	ld (01486h),a		;21f1
	ret			;21f4
voz_chip:		; El tono y el volumen de la voz, al canal que le toca
	exx			;21f5   ; al otro juego de registros: los avisos
	ld a,d			;21f6   ; el estado
	exx			;21f7
	ld b,a			;21f8   ; en B
	bit 5,a		;21f9   ; bit 5: calla los demas
	call nz,calla_chips		;21fb   ; calla_chips: Mezclador cerrado y volumenes a cero
	exx			;21fe   ; cambia de registros
	ld a,e			;21ff   ; las banderas
	bit 1,c		;2200   ; ¿repetida, no suena?
	exx			;2202   ; cambia de registros
	ret nz			;2203   ; bit 1: callada
	bit 3,a		;2204   ; ¿esta en el fundido?
	jr z,voz_chip_2227		;2206   ; bit 3: le afecta el volumen general
	ld de,(0146bh)		;2208   ; volumen general
	ld a,(014b4h)		;220c   ; volumen de ahora
	cp 010h		;220f   ; volumen 16: el que manda es el PSG
	jr c,voz_chip_221E		;2211
	ld a,(0146bh)		;2213   ; volumen general
	cp 00fh		;2216   ; al maximo?
	jp c,voz_chip_2227		;2218
	jp voz_chip_2223		;221b
voz_chip_221E:
	add a,e			;221e   ; su volumen, menos lo que haya bajado el fundido
	sub 00fh		;221f   ; quince es el maximo
	jr nc,voz_chip_2224		;2221
voz_chip_2223:
	sub a			;2223
voz_chip_2224:
	ld (014b4h),a		;2224   ; volumen de ahora
voz_chip_2227:
	ld e,(ix+016h)		;2227   ; periodo, byte bajo
	ld d,(ix+017h)		;222a   ; periodo, byte alto
	ld c,(ix+006h)		;222d   ; lo que desafina
	exx			;2230   ; al otro juego de registros: los avisos
	bit 0,e		;2231   ; ¿suena tambien en otro canal?
	exx			;2233
	jp z,canal		;2234   ; bit 0: va doblada
	ld a,(ix+013h)		;2237   ; la nota
	and a			;223a
	ret z			;223b   ; callada
	push bc			;223c
	ld h,(ix+009h)		;223d   ; instrumento de FM
	ld a,(014b4h)		;2240   ; volumen de ahora
	ld l,a			;2243
	push hl			;2244   ; se guardan los de verdad
	ld l,(ix+022h)		;2245   ; la voz doblada, byte bajo
	ld h,(ix+023h)		;2248   ; la voz doblada, byte alto
	push hl			;224b
	ld a,(hl)			;224c   ; el volumen de la primera
	and a			;224d   ; volumen propio o el de la voz
	jp p,doble_primera		;224e   ; el doble lleva el mismo volumen
	exx			;2251   ; al otro juego de registros: los avisos
	bit 3,e		;2252   ; y la segunda voz, igual
	exx			;2254
	ld a,(ix+001h)		;2255   ; volumen
	jp z,voz_chip_2265		;2258   ; no le afecta
	ld hl,(0146bh)		;225b   ; volumen general
	add a,l			;225e
	sub 00fh		;225f   ; quince es el maximo
	jp nc,voz_chip_2265		;2261   ; volumen de la doble
	sub a			;2264
voz_chip_2265:
	ld (014b4h),a		;2265   ; volumen de ahora
doble_primera:		; La primera
	push de			;2268
	call canal		;2269   ; la primera
	pop de			;226c
	pop hl			;226d   ; los de la primera
	pop bc			;226e
	ld a,(hl)			;226f
	add a,c			;2270   ; el volumen de la segunda voz
	and 07fh		;2271
	sub 00fh		;2273   ; quince es el maximo
	jr nc,doble_segunda		;2275   ; su volumen
	sub a			;2277
doble_segunda:		; El segundo canal, con su instrumento, octava y desafinado
	ld (014b4h),a		;2278   ; volumen de ahora
	inc hl			;227b
	ld a,(hl)			;227c   ; con que instrumento
	ld (ix+009h),a		;227d   ; instrumento de FM
	inc hl			;2280
	ld c,(hl)			;2281   ; cuanto desafina
	inc hl			;2282
	and a			;2283
	ld a,(hl)			;2284
	jp nz,doble_fm		;2285   ; en el PSG, la octava divide
	and 0f0h		;2288
	jr z,doble_desafina		;228a   ; la misma octava
	jp m,doble_aguda		;228c   ; doble_aguda: Una octava mas grave
doble_grave:		; Una octava mas aguda
	srl d		;228f   ; una octava mas arriba, en el PSG es la mitad
	rr e		;2291
	sub 010h		;2293
	jr nz,doble_grave		;2295   ; doble_grave: Una octava mas aguda
	jp doble_desafina		;2297   ; doble_desafina: El desafinado, con signo
doble_aguda:		; Una octava mas grave
	sla e		;229a   ; y hacia abajo, el doble
	rl d		;229c
	add a,010h		;229e
	jr nz,doble_aguda		;22a0   ; doble_aguda: Una octava mas grave
	jp doble_desafina		;22a2   ; doble_desafina: El desafinado, con signo
doble_fm:		; En FM se suma a la octava
	and 0f0h		;22a5
	rrca			;22a7   ; de 16 en 16
	rrca			;22a8
	rrca			;22a9
	add a,d			;22aa   ; en el FM, la octava va en sus bits
	and 00fh		;22ab   ; la octava
	ld d,a			;22ad
doble_desafina:		; El desafinado, con signo
	ld a,b			;22ae   ; lo que desafina, con signo
	ld b,000h		;22af
	bit 7,c		;22b1   ; con signo
	jr z,doble_toca		;22b3   ; doble_toca: La segunda
	dec b			;22b5
doble_toca:		; La segunda
	ex de,hl			;22b6
	add hl,bc			;22b7
	ex de,hl			;22b8
	pop bc			;22b9
	push af			;22ba   ; el instrumento de la segunda
	ld a,(hl)			;22bb   ; que instrumento lleva
	and 00fh		;22bc   ; a que voz
	ld c,a			;22be
	call canal		;22bf   ; y la segunda
	pop af			;22c2
	ld (ix+009h),a		;22c3   ; instrumento de FM
	ret			;22c6
canal:		; Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+009h)		;22c7   ; instrumento de FM
	and a			;22ca
	jp z,canal_psg		;22cb   ; sin instrumento, al PSG
	bit 0,b		;22ce   ; con tono?
	jp z,tambores		;22d0   ; bit 0: lleva tono
	ld hl,0146ch		;22d3   ; tono de cada voz de FM, byte bajo
	ld b,000h		;22d6
	add hl,bc			;22d8   ; + el canal
	ld c,009h		;22d9   ; de 9 en 9
	ld a,d			;22db   ; sin periodo: apagado
	or e			;22dc
	jr nz,canal_fm		;22dd   ; suena
	add hl,bc			;22df
	ld (hl),000h		;22e0   ; callada
	add hl,bc			;22e2
	ld (hl),01fh		;22e3   ; al minimo
	jp tambores		;22e5   ; tambores: El tambor de la voz, si suena ruido
canal_fm:		; Tono, tecla, instrumento y volumen
	ld (hl),e			;22e8
	add hl,bc			;22e9   ; el byte bajo
	ld a,(ix+00ah)		;22ea   ; octava o tambor
	and 020h		;22ed   ; sostenida
	or d			;22ef   ; + bloque
	or 080h		;22f0
	exx			;22f2
	bit 2,e		;22f3
	exx			;22f5
	jr z,canal_fm_22FA		;22f6
	set 4,a		;22f8
canal_fm_22FA:
	ld (hl),a			;22fa
	ld a,(01457h)		;22fb
	bit 7,a		;22fe   ; nota nueva
	jr z,canal_instrumento		;2300   ; canal_instrumento: El instrumento
	bit 6,a		;2302   ; nota nueva: hay que volver a pulsar
	jr z,canal_instrumento		;2304   ; canal_instrumento: El instrumento
	set 6,(hl)		;2306   ; que la vuelva a tocar
canal_instrumento:		; El instrumento
	add hl,bc			;2308
	ld a,(014b2h)		;2309   ; que chip hay
	bit 5,a		;230c   ; MSX-AUDIO
	jp z,canal_music		;230e   ; en MSX-AUDIO, su numero
	push hl			;2311
	add hl,bc			;2312
	ld a,(ix+009h)		;2313   ; instrumento de FM
	ld (hl),a			;2316   ; en el MSX-AUDIO va aparte
	pop hl			;2317
	ld c,b			;2318   ; C = 0
	jp canal_volumen		;2319   ; canal_volumen: El volumen va al reves
canal_music:		; En MSX-MUSIC, los 15 de la ROM del chip o el propio
	ld a,(ix+009h)		;231c   ; instrumento de FM
	ld b,a			;231f
	cp 010h		;2320   ; quince vienen hechos
	jr c,canal_propio		;2322   ; del 0 al 15
	sub a			;2324   ; los demas, por el propio
canal_propio:		; De 16 en adelante, el propio
	rlca			;2325   ; a los bits 4-7
	rlca			;2326
	rlca			;2327
	rlca			;2328
	ld c,a			;2329
	jr nz,canal_volumen		;232a   ; viene hecho
	ld a,(014b0h)		;232c   ; instrumento propio
	cp b			;232f   ; ¿es otro?
	jr z,canal_volumen		;2330   ; ya esta puesto
	ld a,b			;2332
	set 7,a		;2333   ; hay que mandarlo
	ld (014b0h),a		;2335   ; instrumento propio
canal_volumen:		; El volumen va al reves
	ld a,(014b4h)		;2338   ; volumen de ahora
	xor 00fh		;233b   ; en el FM, quince es callado
	or c			;233d   ; + el instrumento
	ld (hl),a			;233e
tambores:		; El tambor de la voz, si suena ruido
	exx			;233f   ; al otro juego de registros: los avisos
	bit 1,d		;2340   ; ¿suena ruido?
	exx			;2342
	ret z			;2343
	ld a,(ix+00ah)		;2344   ; octava o tambor
	and 007h		;2347   ; el golpe
	cp 005h		;2349   ; cinco tambores; de 5 en adelante, el ruido del PSG
	ld b,000h		;234b   ; bombo y caja llevan ademas el PSG
	jr c,tambor_fm		;234d   ; tambor_fm: Uno de los cinco
	sub 005h		;234f   ; el canal del PSG
	ld c,a			;2351
	ld a,e			;2352   ; ¿DE = 0?
	or d			;2353
	jr nz,tambor_ruido_psg		;2354   ; suena
	ld (014b4h),a		;2356   ; volumen de ahora
	jp psg_sin_ruido		;2359   ; psg_sin_ruido: Cierra el ruido de su canal
tambor_ruido_psg:		; Al ruido del PSG
	ld de,00000h		;235c   ; solo ruido
	jp psg_con_ruido		;235f   ; psg_con_ruido: Abre el ruido
tambor_fm:		; Uno de los cinco
	ld c,a			;2362   ; el golpe
	ld hl,023d0h		;2363   ; su bit
	add hl,bc			;2366
	ld a,e			;2367   ; ¿DE = 0?
	or d			;2368
	jr nz,tambor_pulsa		;2369   ; suena
	call tambor_quita		;236b   ; tambor_quita: Lo suelta
	ld e,00fh		;236e   ; callado
	jp tambor_donde		;2370   ; tambor_donde: El registro y la mitad que le toca
tambor_quita:		; Lo suelta
	ld a,(hl)			;2373   ; el bit de ese tambor, a cero
	xor 0ffh		;2374   ; todos menos ese
	ld b,a			;2376
	ld a,(01499h)		;2377   ; los tambores que suenan
	and b			;237a
	ld (01499h),a		;237b   ; los tambores que suenan
	ld (0149ah),a		;237e   ; los tambores de antes
	ret			;2381
tambor_pulsa:		; Suena
	exx			;2382   ; al otro juego de registros: los avisos
	bit 2,e		;2383   ; ¿nota soltada?
	exx			;2385
	jr nz,tambor_nuevo		;2386   ; bit 2: la nota sigue
	call tambor_quita		;2388   ; ya la ha soltado
	jp tambor_volumen		;238b   ; tambor_volumen: Su volumen, al reves
tambor_nuevo:		; Y si es nota nueva, se vuelve a pulsar
	ld a,(01499h)		;238e   ; los tambores que suenan
	or (hl)			;2391   ; pone su bit
	ld (01499h),a		;2392   ; los tambores que suenan
	ld a,(01457h)		;2395
	bit 7,a		;2398   ; nota nueva
	jr nz,tambor_volumen		;239a   ; tambor_volumen: Su volumen, al reves
	ld a,(0149ah)		;239c   ; los tambores de antes
	or (hl)			;239f   ; en el registro 0E
	ld (0149ah),a		;23a0   ; los tambores de antes
tambor_volumen:		; Su volumen, al reves
	ld a,(014b4h)		;23a3   ; volumen de ahora
	xor 00fh		;23a6   ; quince es callado
	ld e,a			;23a8
tambor_donde:		; El registro y la mitad que le toca
	ld hl,01484h		;23a9   ; volumen de los tambores
	ld a,c			;23ac   ; el golpe
	cp 003h		;23ad   ; dos por registro
	jr c,tambor_donde2		;23af   ; tambor_donde2: Los otros
	inc hl			;23b1
tambor_donde2:		; Los otros
	cp 001h		;23b2   ; bombo; caja y charles; platillo y timbal
	jr c,tambor_mitad		;23b4   ; tambor_mitad: Mitad alta o baja
	inc hl			;23b6
	inc a			;23b7
tambor_mitad:		; Mitad alta o baja
	and 001h		;23b8
	jr nz,tambor_alta		;23ba   ; la mitad de arriba o la de abajo
	ld a,(hl)			;23bc   ; la mitad de abajo
	and 0f0h		;23bd   ; la de abajo
	or e			;23bf   ; + el volumen
	ld (hl),a			;23c0
	ret			;23c1
tambor_alta:		; La mitad alta
	ld a,(hl)			;23c2
	and 00fh		;23c3   ; la mitad baja se queda
	rlc e		;23c5   ; a la mitad alta
	rlc e		;23c7
	rlc e		;23c9
	rlc e		;23cb
	or e			;23cd   ; la mitad de arriba
	ld (hl),a			;23ce   ; las dos mitades
	ret			;23cf

; ----------------------------------------------------------------------
; DATOS tambores_bits: El bit de cada tambor en el registro 0x0E
;   0x23d0..0x23d5  (5 bytes)
DATA_tambores_bits:
	defb 010h,008h,001h,002h,004h	; 23d0

; ======================================================================
; CODIGO 0x23d5..0x249e  (201 bytes)
; ======================================================================


canal_psg:		; Un canal del PSG
	ld a,e			;23d5   ; ¿DE = 0?
	or d			;23d6
	jr nz,canal_psg_23E4		;23d7   ; suena
	exx			;23d9   ; al otro juego de registros: los avisos
	bit 2,d		;23da   ; ¿sin tocar el volumen?
	exx			;23dc
	ret nz			;23dd   ; la voz la usa otro
	ld (014b4h),a		;23de   ; volumen de ahora
	jp forma_mira		;23e1   ; forma_mira: ¿Suena con la envolvente propia del PSG?
canal_psg_23E4:
	ld a,(014b4h)		;23e4   ; volumen de ahora
	and a			;23e7
	jr nz,forma_mira		;23e8   ; suena
	exx			;23ea   ; al otro juego de registros: los avisos
	bit 2,d		;23eb   ; ¿sin tocar el volumen?
	exx			;23ed
	ret nz			;23ee   ; la voz la usa otro
forma_mira:		; ¿Suena con la envolvente propia del PSG?
	bit 4,a		;23ef   ; con la envolvente del PSG?
	jp z,psg_tono		;23f1   ; con tono
	bit 2,(ix+00bh)		;23f4   ; la nota suena?
	jr z,forma_espera		;23f8   ; forma_espera: No le toca todavia
	ld a,(01466h)		;23fa   ; la forma que hay puesta
	xor (ix+002h)		;23fd   ; la suya?
	and 07fh		;2400
	jr nz,forma_otra		;2402   ; forma_otra: Es otra forma
	ld a,(01467h)		;2404   ; que sonido la puso
	cp (ix+014h)		;2407   ; de quien es
	ld a,(ix+002h)		;240a   ; la suya
	jr nz,forma_nueva		;240d   ; forma_nueva: Es otro sonido
	bit 7,a		;240f   ; si es la misma y ya la puso, no se repite
	jp nz,forma_pon		;2411   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,01457h		;2414
	bit 7,(hl)		;2417
	jp nz,forma_pon		;2419   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	jp psg_tono		;241c   ; psg_tono: Con tono
forma_otra:		; Es otra forma
	ld a,(ix+002h)		;241f   ; la suya
forma_nueva:		; Es otro sonido
	bit 7,a		;2422   ; bit 7: la toma siempre
	res 7,a		;2424
	jp nz,forma_pon		;2426   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,01457h		;2429
	bit 7,(hl)		;242c
	jp nz,forma_pon		;242e   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
forma_espera:		; No le toca todavia
	set 1,(ix+00ch)		;2431   ; +0x0C mas avisos
	ret			;2435
forma_pon:		; La forma y su rapidez, a la espera de ir al PSG
	ld (01463h),a		;2436   ; forma de la envolvente
	ld a,(ix+024h)		;2439   ; el periodo
	ld (01464h),a		;243c   ; lo deprisa que va la envolvente
	ld a,(ix+025h)		;243f   ; +0x25 periodo de la envolvente propia, byte alto
	ld (01465h),a		;2442   ; su byte alto
	ld a,(ix+014h)		;2445   ; de que sonido
	ld (01467h),a		;2448   ; que sonido la puso
psg_tono:		; Con tono
	bit 0,b		;244b   ; con tono?
	jr nz,psg_ruido		;244d   ; bit 0: con tono
	ld de,00000h		;244f
psg_ruido:		; Con ruido
	bit 1,b		;2452   ; bit 1: con ruido
	ld b,000h		;2454   ; lleva ruido
	jr nz,psg_con_ruido		;2456   ; psg_con_ruido: Abre el ruido
psg_sin_ruido:		; Cierra el ruido de su canal
	ld hl,024a1h		;2458   ; los bits de ruido, cerrados
	add hl,bc			;245b   ; + el canal
	ld a,(0145fh)		;245c   ; el mezclador del PSG
	or (hl)			;245f
	jp psg_pon		;2460   ; psg_pon: Mezclador, volumen y periodo del canal
psg_con_ruido:		; Abre el ruido
	ld a,(ix+01dh)		;2463   ; meta del tono, byte alto, o el ruido
	ld (0145eh),a		;2466   ; el ruido del PSG
	ld hl,0249eh		;2469   ; mezclador mascaras
	add hl,bc			;246c   ; + el canal
	ld a,(0145fh)		;246d   ; el mezclador del PSG
	and (hl)			;2470
psg_pon:		; Mezclador, volumen y periodo del canal
	push af			;2471   ; R#7, aparte
	ld hl,01460h		;2472   ; volumen del canal A
	add hl,bc			;2475
	ld a,(hl)			;2476   ; ya lo puso otro?
	and a			;2477   ; nadie la ha usado
	ld a,(014b4h)		;2478   ; volumen de ahora
	jr z,psg_periodo		;247b   ; psg_periodo: El periodo
	exx			;247d   ; ¿se guarda el volumen que tuviera?
	bit 3,d		;247e   ; ¿la nota es el ruido?
	exx			;2480   ; y esta no manda
	jr z,psg_periodo		;2481   ; psg_periodo: El periodo
	exx			;2483   ; al otro juego de registros: los avisos
	bit 2,d		;2484   ; ¿sin tocar el volumen?
	exx			;2486
	jr z,psg_periodo		;2487   ; psg_periodo: El periodo
	ld (hl),a			;2489   ; solo el volumen
	pop af			;248a
	ld (0145fh),a		;248b   ; el mezclador del PSG
	ret			;248e
psg_periodo:		; El periodo
	ld (hl),a			;248f   ; el volumen
	ld hl,01458h		;2490   ; los registros del PSG
	sla c		;2493   ; x2
	add hl,bc			;2495
	ld (hl),e			;2496   ; el periodo
	inc hl			;2497
	ld (hl),d			;2498
	pop af			;2499
	ld (0145fh),a		;249a   ; el mezclador del PSG
	ret			;249d

; ----------------------------------------------------------------------
; DATOS psg_bits: Los bits del mezclador: tres para abrir y tres para cerrar
;   0x249e..0x24a4  (6 bytes)
DATA_psg_bits:
	defb 0f7h,0efh,0dfh	; 249e
	defb 008h,010h,020h	; 24a1

; ----------------------------------------------------------------------
; DATOS tablas_donde: Las diez direcciones donde se apunta cada tabla: dentro
;   de las propias instrucciones del motor
;   0x24a4..0x24b8  (20 bytes)
DATA_tablas_donde:
	defw 026a5h,0202dh,02097h,01f80h,01f11h	; 24a4
	defw 01f0bh,01c71h,01c73h,01824h,02517h	; 24ae

; ----------------------------------------------------------------------
; DATOS tablas_de_fabrica: Las tablas del sistema: sonidos, envolventes,
;   vibratos, duraciones menos 1, tambores del PSG y del FM, duraciones dos
;   veces, instrumentos y ritmo
;   0x24b8..0x24cc  (20 bytes)
DATA_tablas_de_fabrica:
	defw 02a69h,02aa9h,02a6bh,02a58h,02a09h	; 24b8
	defw 02a31h,02a59h,02a59h,02971h,02949h	; 24c2

; ======================================================================
; CODIGO 0x24cc..0x277d  (689 bytes)
; ======================================================================


prepara_chip:		; Bit 0 de A: apuntar las tablas de datos; con el bit 1, las que traiga HL
	bit 0,a		;24cc
	jr z,prepara		;24ce   ; prepara: Apunta que chip hay y lo deja en su sitio
	bit 1,a		;24d0
	jr nz,prepara_chip_24D7		;24d2
	ld hl,024b8h		;24d4   ; todas las del sistema
prepara_chip_24D7:
	ld de,024b8h		;24d7   ; y si a una le falta la suya, tambien
	exx			;24da
	ld bc,00000h		;24db   ; desde la primera
apunta_tabla:		; Una tabla
	ld hl,024a4h		;24de   ; donde se guarda cada una
	add hl,bc			;24e1
	ld e,(hl)			;24e2   ; la direccion de esa variable
	inc hl			;24e3
	ld d,(hl)			;24e4
	ex de,hl			;24e5
	exx			;24e6
	ld c,(hl)			;24e7   ; lo que trae el juego
	inc hl			;24e8
	ld b,(hl)			;24e9
	inc hl			;24ea
	ld a,b			;24eb   ; un cero?
	or c			;24ec
	ld a,(de)			;24ed   ; entonces, la del sistema
	inc de			;24ee
	jr nz,apunta_tabla_pon		;24ef   ; apunta_tabla_pon: Y a su sitio
	ld c,a			;24f1
	ld a,(de)			;24f2
	ld b,a			;24f3
apunta_tabla_pon:		; Y a su sitio
	inc de			;24f4
	push bc			;24f5
	exx			;24f6
	pop de			;24f7
	ld (hl),e			;24f8   ; apuntada, byte bajo
	inc hl			;24f9
	ld (hl),d			;24fa   ; y alto
	ld a,c			;24fb
	add a,002h		;24fc
	ld c,a			;24fe   ; la siguiente
	cp 014h		;24ff   ; diez tablas
	jr nz,apunta_tabla		;2501   ; apunta_tabla: Una tabla
	ld a,(014b2h)		;2503
prepara:		; Apunta que chip hay y lo deja en su sitio
	ld (014b2h),a		;2506   ; que chip hay
	and a			;2509
	jp z,prepara_fin		;250a   ; solo el PSG
	ld b,009h		;250d   ; 9 pares
	bit 6,a		;250f   ; sin tambores no hace falta su tono
	call z,prepara_2516		;2511
	jr prepara_vol_2578		;2514   ; los canales FM a cero
prepara_2516:
	ld hl,02949h		;2516   ; los tonos de los tambores
	ld bc,0067ch		;2519   ; seis registros, puertos 7C y 7D
	bit 5,a		;251c   ; MSX-AUDIO?
	jr z,prepara_tono		;251e   ; prepara_tono: Registro y valor
	ld de,0000ch		;2520   ; los del MSX-AUDIO, 12 bytes mas alla
	add hl,de			;2523
	ld c,0c0h		;2524
prepara_tono:		; Registro y valor
	ld a,(hl)			;2526   ; el registro
	inc hl			;2527
	out (c),a		;2528   ; cual
	inc c			;252a
	ld a,(hl)			;252b
	out (c),a		;252c   ; y que
	inc hl			;252e
	dec c			;252f
	call espera_fm		;2530   ; espera_fm: push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	djnz prepara_tono		;2533   ; prepara_tono: Registro y valor
	ld a,c			;2535   ; OPLL?
	cp 07ch		;2536   ; el MSX-MUSIC ya esta
	jr z,prepara_music		;2538   ; prepara_music: Los volumenes de los tambores del MSX-MUSIC, a cero
prepara_op:		; Los operadores de los tambores del MSX-AUDIO
	ld c,030h		;253a   ; los tambores del MSX-AUDIO, a mano
prepara_reg:		; Un registro
	ld a,b			;253c   ; ... + operador
	or c			;253d   ; registros 20, 40, 60 y 80
	out (0c0h),a		;253e   ; registro del MSX-AUDIO
	ld a,(hl)			;2540
	out (0c1h),a		;2541   ; su valor
	inc hl			;2543
	and 000h		;2544   ; (espera)
	and 000h		;2546
	ld a,c			;2548   ; 0x30, 0x50, 0x70, 0x90
	add a,020h		;2549
	ld c,a			;254b
	cp 0b0h		;254c   ; y nada mas
	jr nz,prepara_reg		;254e   ; prepara_reg: Un registro
	inc b			;2550   ; el operador siguiente
	ld a,b			;2551
	cp 006h		;2552   ; seis operadores
	jr nz,prepara_op		;2554   ; prepara_op: Los operadores de los tambores del MSX-AUDIO
	ld hl,0ffffh		;2556   ; y sus volumenes, por mandar
	ld (014adh),hl		;2559   ; volumen de los tambores, ya puesto
	ld (014aeh),hl		;255c
	ret			;255f
prepara_music:		; Los volumenes de los tambores del MSX-MUSIC, a cero
	ld bc,00336h		;2560   ; registros 36, 37 y 38
	ld hl,014adh		;2563   ; volumen de los tambores, ya puesto
prepara_vol:		; Uno
	ld a,c			;2566
	out (07ch),a		;2567   ; registro del MSX-MUSIC
	ld a,0ffh		;2569   ; callados
	out (07dh),a		;256b   ; su valor
	ld (hl),a			;256d
	inc c			;256e   ; el siguiente
	inc hl			;256f
	call espera_fm		;2570   ; espera_fm: push hl / pop hl / ret: tiempo para el chip FM entre escrituras
	djnz prepara_vol		;2573   ; los tres
	ld b,006h		;2575   ; B = 6
	ret			;2577
prepara_vol_2578:
	call prepara_vol_257D		;2578   ; las voces
	jr prepara_copia_25AC		;257b   ; y el resto
prepara_vol_257D:
	ld a,(014b2h)		;257d   ; que chip hay
	bit 5,a		;2580   ; MSX-AUDIO
	ld c,0a0h		;2582   ; 0xA0
	jr nz,prepara_vol_2588		;2584   ; desde A0
	ld c,010h		;2586   ; o desde 10
prepara_vol_2588:
	ld de,0149bh		;2588   ; lo ultimo que se mando
	ld hl,014a4h		;258b   ; lo ultimo que se mando
prepara_vol_258E:
	ld a,c			;258e   ; el registro
	cp 019h		;258f   ; segun el chip
	jp c,prepara_vol_259B		;2591   ; hasta 18, el MSX-MUSIC
	out (0c0h),a		;2594   ; registro del MSX-AUDIO
	sub a			;2596
	out (0c1h),a		;2597   ; su valor
	jr prepara_copia		;2599   ; prepara_copia: Y su copia
prepara_vol_259B:
	out (07ch),a		;259b   ; registro del MSX-MUSIC
	sub a			;259d   ; el tono, a cero
	out (07dh),a		;259e   ; su valor
prepara_copia:		; Y su copia
	ld (de),a			;25a0   ; la copia del byte bajo
	ld (hl),0ffh		;25a1   ; que se vuelva a mandar
	inc de			;25a3
	inc hl			;25a4
	inc c			;25a5   ; el siguiente
	call espera_corta		;25a6   ; el chip necesita un respiro
	djnz prepara_vol_258E		;25a9   ; todos
	ret			;25ab
prepara_copia_25AC:
	ld a,(014b2h)		;25ac   ; que chip hay
	bit 5,a		;25af   ; MSX-AUDIO
	jr z,prepara_fin		;25b1   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld hl,01487h		;25b3   ; los registros del MSX-AUDIO
	ld de,01488h		;25b6
	ld bc,00011h		;25b9   ; 18 bytes
	ld (hl),0ffh		;25bc   ; ... a 0xFF: distintos, se escribiran
	ldir		;25be   ; el registro 1, a cero
	ld a,001h		;25c0   ; registro 1 del MSX-AUDIO
	out (0c0h),a		;25c2   ; registro del MSX-AUDIO
	sub a			;25c4
	out (0c1h),a		;25c5   ; su valor
prepara_fin:		; Sin instrumento propio ni nota nueva
	sub a			;25c7
	ld (014b0h),a		;25c8   ; instrumento propio
	sub a			;25cb
	ld (01457h),a		;25cc
	ld (01466h),a		;25cf   ; la ultima envolvente
	dec a			;25d2   ; 0xFF
	ld (01461h),a		;25d3   ; volumen del canal B
calla_todo:		; Las trece voces paradas y los chips callados
	push ix		;25d6
	ld ix,014b5h		;25d8   ; la primera voz
	ld de,00028h		;25dc   ; 0x28
	ld b,00eh		;25df
	sub a			;25e1
calla_voz:		; Una voz
	ld (ix+000h),a		;25e2   ; libre
	add ix,de		;25e5   ; las diez
	djnz calla_voz		;25e7   ; calla_voz: Una voz
	pop ix		;25e9
	ld a,(01457h)		;25eb
	res 5,a		;25ee   ; ya no: hay fundido
	ld (01457h),a		;25f0
	ld a,00fh		;25f3   ; el volumen general, a tope
	ld (0146bh),a		;25f5   ; volumen general
	sub a			;25f8
	ld (01455h),a		;25f9
	ld (01456h),a		;25fc   ; sonido que pide una partitura
L_25FF:
	di			;25ff   ; y se vuelca, para que se oiga el silencio
	call calla_chips		;2600   ; las salidas a cero
	push ix		;2603
	push iy		;2605
	call a_los_chips		;2607   ; a los chips
	pop iy		;260a
	pop ix		;260c
	ld a,(014b2h)		;260e   ; que chip hay
	ret			;2611
pide:		; Toca el sonido A sin tocar los registros de quien llama
	push bc			;2612   ; guarda los registros
	push de			;2613   ; el juego no pierde ningun registro
	push hl			;2614   ; lo guarda todo
	push ix		;2615   ; y IX
	di			;2617   ; sin interrupciones mientras reparte
	call pon_sonido		;2618   ; y arranca desde el cuadro siguiente
	ei			;261b   ; abiertas otra vez
	pop ix		;261c
	pop hl			;261e
	pop de			;261f
	pop bc			;2620
	ret			;2621
funde:		; Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	di			;2622
	push de			;2623
	push hl			;2624
	push ix		;2625
	ld (01468h),a		;2627   ; lo deprisa que baja el general
	sub a			;262a
	ld (01469h),a		;262b   ; cuenta del general
	ld ix,014b5h		;262e   ; la primera voz
funde_2632:
	ld e,a			;2632
	ld a,(ix+000h)		;2633   ; a que da: 0 tono, 1 ruido, 7 en uso
	and a			;2636
	ld a,e			;2637   ; esa voz no suena
	jr z,funde_2641		;2638
	or (ix+00bh)		;263a   ; las que suenan
	set 3,(ix+00bh)		;263d   ; le afecta
funde_2641:
	ld de,00028h		;2641   ; 0x28 bytes por ficha
	add ix,de		;2644
	djnz funde_2632		;2646
	pop ix		;2648
	push af			;264a   ; A trae si hay que empezar a la vez
	ld hl,01457h		;264b
	bit 7,c		;264e   ; bit 7 de C: baja
	res 7,c		;2650
	jr nz,funde_arriba		;2652   ; funde_arriba: Hacia arriba
	res 4,(hl)		;2654   ; ya no: fundido hacia arriba
	ld a,c			;2656
	ld (0146ah),a		;2657   ; hasta que volumen general
	ld c,000h		;265a
	jr funde_pon		;265c   ; funde_pon: En marcha; si ya habia otro, desde donde iba
funde_arriba:		; Hacia arriba
	set 4,(hl)		;265e   ; fundido hacia arriba
	ld a,c			;2660
	ld (0146ah),a		;2661   ; hasta que volumen general
	ld c,00fh		;2664
funde_pon:		; En marcha; si ya habia otro, desde donde iba
	pop af			;2666
	bit 5,(hl)		;2667   ; hay fundido
	set 5,(hl)		;2669   ; hay fundido
	jr z,funde_pon_2671		;266b
	bit 3,a		;266d
	jr nz,funde_pon_2675		;266f
funde_pon_2671:
	ld a,c			;2671   ; desde donde
	ld (0146bh),a		;2672   ; volumen general
funde_pon_2675:
	pop hl			;2675   ; otra bajada en marcha: la deja
	pop de			;2676
	ei			;2677   ; ya puede entrar la interrupcion
	ret			;2678
sonido_elige:		; 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	and a			;2679
	jr nz,puerta_que_sobra		;267a   ; puerta_que_sobra: Nadie la llama
pausa_sonido:		; Pide pausa
	ld a,003h		;267c   ; y que calle
pausa_pon:		; La apunta
	ld (01457h),a		;267e
	ret			;2681
sigue_sonido3:		; Quita la pausa
	ld a,001h		;2682   ; solo callado
	jr pausa_pon		;2684   ; pausa_pon: La apunta
puerta_que_sobra:		; Nadie la llama
	cp 001h		;2686
	jr z,sigue_sonido3		;2688   ; sigue_sonido3: Quita la pausa
	cp 002h		;268a
	jr nz,lee_aviso		;268c   ; lee_aviso: El aviso del sonido, y lo borra
	sub a			;268e
	ld (01453h),a		;268f   ; que sonido suena
	ret			;2692
lee_aviso:		; El aviso del sonido, y lo borra
	di			;2693   ; sin interrupciones
	ld a,(01453h)		;2694   ; sin uso conocido: solo se escribe
	push af			;2697
	sub a			;2698   ; borrado
	ld (01453h),a		;2699   ; sin uso conocido: solo se escribe
	pop af			;269c   ; A = el aviso
	ei			;269d   ; con interrupciones
	ret			;269e
pon_sonido:		; Reparte las voces del sonido A
	ld c,a			;269f   ; C = el numero
	add a,a			;26a0   ; x2
	ld e,a			;26a1   ; DE = A
	ld d,000h		;26a2
	ld hl,02a69h		;26a4   ; la tabla de los sonidos
	add hl,de			;26a7
	ld e,(hl)			;26a8   ; DE = la palabra de (HL)
	inc hl			;26a9
	ld d,(hl)			;26aa   ; cuantas voces, o cero si es una rutina
	ex de,hl			;26ab
	ld a,(hl)			;26ac   ; cuantas voces
	inc hl			;26ad
	and a			;26ae
	jr nz,pon_reparto		;26af   ; si empieza por 0, lo que sigue es codigo
	jp (hl)			;26b1   ; si lo hiciera, lo que sigue seria programa
para_sonido3:		; Parar la voz de un sonido si aun es suya. Nadie salta aqui
	pop hl			;26b2   ; una rutina suya
	ld a,(hl)			;26b3   ; la voz
	add a,a			;26b4   ; dos bytes por voz
	ld e,a			;26b5
	ld d,000h		;26b6   ; cuantas voces hay que mirar
	inc hl			;26b8
	push hl			;26b9
	ld hl,0277dh		;26ba   ; su ficha
	add hl,de			;26bd   ; su ficha
	ld e,(hl)			;26be
	inc hl			;26bf
	ld d,(hl)			;26c0
	push de			;26c1
	pop ix		;26c2   ; en IX
	ld a,(ix+011h)		;26c4   ; prioridad
	cp 0ffh		;26c7   ; una voz de ruido?
	jr nz,para_sonido3_26DB		;26c9
	ld a,(ix+014h)		;26cb   ; el mismo sonido?
	cp c			;26ce   ; la tiene este mismo sonido
	jr nz,para_sonido3_26DB		;26cf   ; lo lleva otro
	ld a,(ix+000h)		;26d1   ; y sigue sonando
	and a			;26d4
	jr z,para_sonido3_26DB		;26d5
	ld (ix+000h),001h		;26d7   ; se acaba en el cuadro siguiente
para_sonido3_26DB:
	pop hl			;26db
	ld a,(hl)			;26dc   ; la voz siguiente
	inc hl			;26dd
	and a			;26de
pon_reparto:		; Cuantas voces; con el bit 7, hay dos versiones
	ld b,a			;26df
	jp p,pon_voz		;26e0   ; bit 7: tiene version de FM
	ld a,(014b2h)		;26e3   ; sin FM...
	and a			;26e6
	jp p,pon_psg		;26e7   ; pon_psg: La direccion de la version del PSG
	inc hl			;26ea   ; la de FM, detras
	jp pon_cuantas		;26eb   ; pon_cuantas: Con el bit 7 sigue siendo FM: 11 bytes por voz
pon_psg:		; La direccion de la version del PSG
	ld a,(hl)			;26ee   ; ...se va a la del PSG
	inc hl			;26ef
	ld h,(hl)			;26f0
	ld l,a			;26f1
	ld b,(hl)			;26f2
pon_cuantas:		; Con el bit 7 sigue siendo FM: 11 bytes por voz
	inc hl			;26f3
	ld a,b			;26f4
	and 07fh		;26f5
	jp nz,pon_voz		;26f7   ; lleva voces
	jp (hl)			;26fa   ; cero voces: codigo
pon_voz:		; En que ficha va
	ld a,(hl)			;26fb   ; a que voz
	inc hl			;26fc
	push hl			;26fd   ; su ficha
	add a,a			;26fe   ; x2
	ld e,a			;26ff   ; DE = A
	ld d,000h		;2700
	ld hl,0277dh		;2702   ; donde esta la ficha de cada una de las diez voces
	add hl,de			;2705
	ld e,(hl)			;2706   ; la ficha de esa voz
	inc hl			;2707
	ld d,(hl)			;2708   ; cuantas voces, o cero si es una rutina
	pop hl			;2709
	ld a,(hl)			;270a
	and a			;270b
	jr z,pon_para		;270c   ; un 0: esa voz se para
	ld a,(de)			;270e
	bit 6,a		;270f   ; bit 6: esta voz no se deja quitar
	ret nz			;2711   ; bit 6: la voz no se deja quitar
	push de			;2712
	pop ix		;2713
	ld (ix+00ch),000h		;2715   ; mas avisos
	and a			;2719
	jr z,pon_nueva		;271a   ; el mismo sonido otra vez
	ld a,c			;271c   ; ¿ya era de este sonido?
	cp (ix+014h)		;271d   ; que sonido es
	jr nz,pon_nueva		;2720   ; pon_nueva: De quien es
	set 2,(ix+00ch)		;2722   ; se apunta que se repite
	jp pon_formato		;2726   ; pon_formato: 9 u 11 bytes
pon_nueva:		; De quien es
	ld (ix+014h),c		;2729   ; que sonido es
pon_formato:		; 9 u 11 bytes
	ld a,(014b2h)		;272c   ; que chip hay
	and a			;272f
	jp m,pon_larga		;2730   ; hay FM
pon_corta:		; Sin instrumento: para el PSG
	ld (ix+009h),000h		;2733   ; instrumento de FM
	ld (ix+00ah),000h		;2737   ; nueve bytes
	ld c,009h		;273b
	jp pon_copia		;273d   ; pon copia
pon_larga:		; Con instrumento y tambor
	bit 7,b		;2740   ; una larga, once
	jr z,pon_corta		;2742   ; bit 7: esta voz es de FM
	ld c,00bh		;2744   ; once bytes
pon_copia:		; Copia su cabecera
	ld a,b			;2746
	ld b,000h		;2747
	ldir		;2749   ; a su ficha
	ld b,a			;274b
	ld c,(ix+014h)		;274c   ; que sonido es
	ld a,(ix+005h)		;274f   ; para que la primera nota salga en el primer cuadro
	cpl			;2752
	inc a			;2753
	ld (ix+00fh),a		;2754   ; cuenta del tiempo
	sub a			;2757   ; todo lo demas, a cero
	ld (ix+00bh),a		;2758   ; avisos de la voz
	ld (ix+00dh),a		;275b   ; cuadros que lleva la nota
	ld (ix+015h),a		;275e   ; cuando se corta
	ld (ix+021h),a		;2761   ; desafina
	ld (ix+013h),a		;2764   ; la nota
	ld (ix+01ch),a		;2767   ; meta del tono, byte bajo
	ld (ix+01dh),a		;276a   ; meta del tono, byte alto, o el ruido
	inc a			;276d
	ld (ix+00eh),a		;276e   ; y la nota, en el cuadro siguiente
	jr pon_otra		;2771   ; pon_otra: La voz siguiente
pon_para:		; Parada
	ld (de),a			;2773   ; libre
	inc hl			;2774
pon_otra:		; La voz siguiente
	dec b			;2775   ; otra voz
	ld a,b			;2776
	and 07fh		;2777
	jp nz,pon_voz		;2779   ; las demas voces
	ret			;277c

; ----------------------------------------------------------------------
; DATOS fichas_voz: Donde esta la ficha de cada voz
;   0x277d..0x2797  (26 bytes)
DATA_fichas_voz:
	defw 014b5h,014ddh,01505h,0152dh,01555h,0157dh,015a5h,015cdh,015f5h,0161dh,01645h,0166dh,01695h	; 277d

; ----------------------------------------------------------------------
; DATOS notas_fm: Numero F y octava de las 96 notas del FM
;   0x2797..0x2857  (192 bytes)
DATA_notas_fm:
	defw 016bdh,00101h,00110h,00120h,00131h,00143h,00157h,0016bh,00181h,00198h,001b0h,001cah	; 2797
	defw 001e5h,00301h,00310h,00320h,00331h,00343h,00357h,0036bh,00381h,00398h,003b0h,003cah	; 27af
	defw 003e5h,00501h,00510h,00520h,00531h,00543h,00557h,0056bh,00581h,00598h,005b0h,005cah	; 27c7
	defw 005e5h,00701h,00710h,00720h,00731h,00743h,00757h,0076bh,00781h,00798h,007b0h,007cah	; 27df
	defw 007e5h,00901h,00910h,00920h,00931h,00943h,00957h,0096bh,00981h,00998h,009b0h,009cah	; 27f7
	defw 009e5h,00b01h,00b10h,00b20h,00b31h,00b43h,00b57h,00b6bh,00b81h,00b98h,00bb0h,00bcah	; 280f
	defw 00be5h,00d01h,00d10h,00d20h,00d31h,00d43h,00d57h,00d6bh,00d81h,00d98h,00db0h,00dcah	; 2827
	defw 00de5h,00f01h,00f10h,00f20h,00f31h,00f43h,00f57h,00f6bh,00f81h,00f98h,00fb0h,00fcah	; 283f

; ----------------------------------------------------------------------
; DATOS notas_psg: Periodo de las 121 notas del PSG
;   0x2857..0x2949  (242 bytes)
DATA_notas_psg:
	defw 00fe5h,00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch	; 2857
	defw 00878h,007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh	; 286f
	defw 0043ch,003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh	; 2887
	defw 0021eh,001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh	; 289f
	defw 0010fh,000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh	; 28b7
	defw 00087h,0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h	; 28cf
	defw 00043h,0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h	; 28e7
	defw 00021h,0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h	; 28ff
	defw 00010h,0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h	; 2917
	defw 00008h,00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h	; 292f
	defw 00004h	; 2947

; ----------------------------------------------------------------------
; DATOS prepara_music_datos: Tonos y volumenes de los tambores del MSX-MUSIC:
;   registro y valor
;   0x2949..0x2955  (12 bytes)
DATA_prepara_music_datos:
	defb 016h,020h	; 2949
	defb 017h,050h	; 294b
	defb 018h,0c0h	; 294d
	defb 026h,005h	; 294f
	defb 027h,005h	; 2951
	defb 028h,001h	; 2953

; ----------------------------------------------------------------------
; DATOS prepara_audio_datos: Los del MSX-AUDIO
;   0x2955..0x2961  (12 bytes)
DATA_prepara_audio_datos:
	defb 0a6h,080h	; 2955
	defb 0a7h,060h	; 2957
	defb 0a8h,013h	; 2959
	defb 0b6h,000h	; 295b
	defb 0b7h,000h	; 295d
	defb 0b8h,010h	; 295f

; ----------------------------------------------------------------------
; DATOS prepara_ops: Los seis operadores de los tambores del MSX-AUDIO:
;   registros 0x30, 0x50, 0x70 y 0x90
;   0x2961..0x2979  (24 bytes)
DATA_prepara_ops:
	defb 002h,03fh,0f8h,046h	; 2961
	defb 00eh,03fh,0f8h,046h	; 2965
	defb 00fh,03fh,0f8h,047h	; 2969
	defb 008h,03fh,0f8h,046h	; 296d
	defb 000h,03fh,0f8h,046h	; 2971
	defb 000h,03fh,0f8h,045h	; 2975

; ----------------------------------------------------------------------
; DATOS instrumentos: Los 18 instrumentos de FM del sistema, de 8 bytes, del 1
;   en adelante
;   0x2979..0x2a09  (144 bytes)
DATA_instrumentos:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h	; 2979  a!.G.Q$.
	defb 003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 2981  .A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h	; 2989  ..d.....
	defb 071h,071h,024h,005h,05ch,043h,018h,026h	; 2991  qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h	; 2999  "!...c..
	defb 031h,033h,008h,002h,07ah,052h,03fh,01ah	; 29a1  13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h	; 29a9  a!..sr..
	defb 023h,021h,065h,047h,0fah,061h,008h,006h	; 29b1  #!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h	; 29b9  aa.Fer..
	defb 061h,061h,04ch,007h,0e5h,094h,030h,016h	; 29c1  aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h	; 29c9  ..HA....
	defb 0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 29d1  ..&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h	; 29d9  QPJ....3
	defb 011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 29e1  .......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h	; 29e9  aE....\.
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 29f1  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 29f9  ........
	defb 047h,0b2h,086h,002h,0f4h,0f3h,0c0h,0d4h	; 2a01  G.......

; ----------------------------------------------------------------------
; DATOS tambores_psg: Los ocho tambores del PSG: instrumento, envolvente,
;   deslizado, ruido y nota
;   0x2a09..0x2a31  (40 bytes)
DATA_tambores_psg:
	defb 000h,002h,000h,044h,019h	; 2a09
	defb 000h,000h,000h,000h,00eh	; 2a0e
	defb 000h,04fh,019h,000h,000h	; 2a13
	defb 000h,000h,00eh,000h,044h	; 2a18
	defb 019h,000h,000h,000h,000h	; 2a1d
	defb 00eh,000h,04fh,019h,000h	; 2a22
	defb 000h,000h,000h,00eh,000h	; 2a27
	defb 044h,019h,000h,000h,000h	; 2a2c

; ----------------------------------------------------------------------
; DATOS tambores_fm: Los ocho del FM
;   0x2a31..0x2a59  (40 bytes)
DATA_tambores_fm:
	defb 005h,000h,000h,041h,019h	; 2a31
	defb 000h,000h,000h,005h,000h	; 2a36
	defb 000h,040h,019h,000h,000h	; 2a3b
	defb 000h,005h,000h,000h,042h	; 2a40
	defb 019h,000h,000h,000h,005h	; 2a45
	defb 000h,000h,043h,019h,000h	; 2a4a
	defb 000h,000h,005h,000h,000h	; 2a4f
	defb 044h,019h,000h,000h,000h	; 2a54

; ----------------------------------------------------------------------
; DATOS duraciones: Las 16 duraciones de las notas
;   0x2a59..0x2a69  (16 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,009h,012h,01eh,024h,02ah	; 2a59  ......... 0...$*

; ----------------------------------------------------------------------
; DATOS sonidos: Los dos sonidos del sistema
;   0x2a69..0x2a6d  (4 bytes)
DATA_sonidos:
	defw 02c5eh,02c75h	; 2a69  -> DATA_son_00 DATA_compases

; ----------------------------------------------------------------------
; DATOS vibratos: Donde empieza cada vibrato, del 1 en adelante
;   0x2a6d..0x2a73  (6 bytes)
DATA_vibratos:
	defw 02a73h,02a7ch,02a9eh	; 2a6d  -> DATA_vibratos_datos 0x2a7c 0x2a9e

; ----------------------------------------------------------------------
; DATOS vibratos_datos: Sus pasos
;   0x2a73..0x2aab  (56 bytes)
DATA_vibratos_datos:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h,000h,000h,000h,000h,000h,000h	; 2a73  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a83  ................
	defb 000h,000h,001h,000h,000h,0feh,000h,000h,001h,081h,008h,000h,000h,000h,001h,000h	; 2a93  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,082h	; 2aa3  ........

; ----------------------------------------------------------------------
; DATOS envolventes: Donde empieza cada envolvente, de la 1 en adelante
;   0x2aab..0x2acb  (32 bytes)
DATA_envolventes:
	defw 02acbh,02ae8h,02af3h,02afch,02b24h,02b33h,02b57h,02b82h	; 2aab
	defw 02b8fh,02bcah,02bd7h,02bdah,02c25h,02c30h,02c47h,02c4eh	; 2abb

; ----------------------------------------------------------------------
; DATOS envolventes_datos: El volumen, cuadro a cuadro. Con el bit 7, a donde
;   volver
;   0x2acb..0x2c5e  (403 bytes)
DATA_envolventes_datos:
	defb 000h,00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah	; 2acb  ................
	defb 009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh,00dh	; 2adb  ................
	defb 00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h,000h	; 2aeb  ................
	defb 080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh	; 2afb  ................
	defb 00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h	; 2b0b  ................
	defb 006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh,00dh	; 2b1b  ................
	defb 00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh,00dh	; 2b2b  ................
	defb 00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,008h	; 2b3b  ................
	defb 008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh,00fh	; 2b4b  ................
	defb 083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h	; 2b5b  ................
	defb 009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h,005h	; 2b6b  ................
	defb 004h,004h,003h,002h,001h,000h,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh,00dh	; 2b7b  ................
	defb 00ch,00bh,00ah,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh	; 2b8b  ................
	defb 00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah,00ah	; 2b9b  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,007h,007h,007h,007h	; 2bab  ................
	defb 007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h,002h,000h,080h,00ah	; 2bbb  ................
	defb 00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h,000h	; 2bcb  ................
	defb 00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh	; 2bdb  ................
	defb 00bh,00bh,00ah,00ah,00ah,000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h,008h	; 2beb  ................
	defb 008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,000h,009h,009h,009h,009h,009h	; 2bfb  ................
	defb 009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,005h,004h	; 2c0b  ................
	defb 004h,004h,003h,003h,002h,002h,001h,001h,000h,080h,00fh,00fh,00fh,00eh,00eh,00dh	; 2c1b  ................
	defb 00ch,00bh,00ah,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh	; 2c2b  ................
	defb 00bh,00ah,00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,00ch,00bh,008h,006h	; 2c3b  ................
	defb 004h,000h,080h,00ch,00dh,00eh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 2c4b  ................
	defb 00fh,00eh,080h	; 2c5b

; ----------------------------------------------------------------------
; DATOS son_00: Sonido 0 del sistema: silencio
;   0x2c5e..0x2c75  (23 bytes)
DATA_son_00:
	defb 001h,00dh,001h,00fh,000h,000h,000h,000h,000h,069h,02ch,0a6h,0a3h,00ch,094h,0c3h	; 2c5e  .........i,.....
	defb 038h,0e3h,030h,038h,030h,0e4h,082h	; 2c6e

; ----------------------------------------------------------------------
; DATOS compases: Lo deprisa que van las musicas del sistema
;   0x2c75..0x2c84  (15 bytes)
DATA_compases:
	defb 085h,0b4h,02ch,000h,001h	; 2c75
	defb 00dh,000h,002h,000h,06eh	; 2c7a
	defb 000h,0ddh,02ch,003h,000h	; 2c7f

; ----------------------------------------------------------------------
; DATOS son_01: Musica 1 del sistema: la del menu de desarrollo, que el juego
;   no ensena
;   0x2c84..0x2ee1  (605 bytes)
DATA_son_01:
	defb 001h,001h,00ch,000h,001h,00ch,06eh,001h,0dfh,02ch,00bh,000h,002h,001h,00fh,004h	; 2c84  ......n..,......
	defb 000h,000h,06eh,002h,07ah,02dh,007h,000h,003h,001h,00eh,002h,000h,000h,06eh,003h	; 2c94  ..n.z-........n.
	defb 004h,02eh,00eh,000h,004h,002h,00fh,000h,000h,000h,06eh,004h,0d9h,02eh,001h,001h	; 2ca4  ..........n.....
	defb 004h,000h,001h,00eh,009h,003h,000h,06eh,000h,0dfh,02ch,001h,001h,00fh,004h,000h	; 2cb4  .......n..,.....
	defb 000h,06eh,001h,07ah,02dh,002h,001h,00fh,004h,000h,000h,06eh,002h,009h,02eh,003h	; 2cc4  .n.z-......n....
	defb 00eh,00fh,004h,000h,000h,06eh,002h,0d9h,02eh,097h,002h,035h,0e4h,036h,0e2h,038h	; 2cd4  .....n.....5.6.8
	defb 0e4h,036h,0e2h,035h,0e5h,033h,031h,0e7h,038h,033h,0e4h,035h,0e2h,036h,0e4h,035h	; 2ce4  .6.5.31.83.5.6.5
	defb 0e2h,033h,0e5h,035h,033h,030h,02eh,02ch,035h,0e4h,036h,0e2h,038h,0e4h,036h,0e2h	; 2cf4  .3.530.,5.6.8.6.
	defb 035h,0e5h,033h,031h,0e7h,038h,036h,0e5h,038h,039h,03bh,03dh,0e9h,089h,00ch,031h	; 2d04  5.31.86.89;=...1
	defb 0e7h,02fh,0e5h,034h,02fh,0e7h,02dh,0e5h,000h,0e3h,02dh,0e1h,02fh,031h,0e7h,02fh	; 2d14  ./.4/.-...-./1./
	defb 0e5h,02dh,02ch,02dh,02fh,028h,031h,0e7h,02fh,0e5h,034h,02fh,0e7h,02dh,0e5h,000h	; 2d24  .-,-/(1./.4/.-..
	defb 0e3h,02dh,0e1h,02fh,031h,0edh,000h,0e3h,02eh,0e1h,02fh,031h,0e9h,089h,0f9h,035h	; 2d34  .-./1...../1...5
	defb 0e4h,036h,0e2h,038h,0e4h,036h,0e2h,035h,0e5h,033h,031h,0e7h,038h,033h,0e4h,035h	; 2d44  .6.8.6.5.31.83.5
	defb 0e2h,036h,0e4h,035h,0e2h,033h,0e5h,035h,033h,030h,02eh,02ch,035h,0e4h,036h,0e2h	; 2d54  .6.5.3.530.,5.6.
	defb 038h,0e4h,036h,0e2h,035h,0e5h,033h,031h,0e7h,038h,036h,0e5h,038h,039h,03bh,03dh	; 2d64  8.6.5.31.86.89;=
	defb 0e9h,089h,0fbh,080h,0dfh,02ch,031h,0e5h,000h,031h,033h,034h,000h,034h,034h,036h	; 2d74  .....,1..134.446
	defb 000h,036h,035h,033h,000h,031h,030h,031h,000h,031h,033h,034h,000h,034h,034h,033h	; 2d84  .653.101.134.443
	defb 02fh,033h,035h,036h,035h,033h,035h,032h,0e3h,031h,02fh,02dh,032h,031h,02fh,02dh	; 2d94  /3565352.1/-21/-
	defb 036h,031h,02fh,02dh,036h,031h,02fh,02dh,032h,031h,02fh,02dh,032h,031h,02fh,02dh	; 2da4  61/-61/-21/-21/-
	defb 034h,02fh,02dh,02ch,034h,02fh,02dh,02ch,032h,031h,02fh,02dh,032h,031h,02fh,02dh	; 2db4  4/-,4/-,21/-21/-
	defb 036h,031h,02fh,02dh,036h,031h,02fh,02dh,031h,035h,031h,02ch,031h,035h,031h,02ch	; 2dc4  61/-61/-151,151,
	defb 031h,02fh,02eh,02fh,031h,02fh,02eh,02ch,089h,005h,031h,0e5h,000h,031h,033h,034h	; 2dd4  1/./1/.,..1..134
	defb 000h,034h,034h,036h,000h,033h,035h,033h,000h,031h,030h,031h,000h,031h,033h,034h	; 2de4  .446.353.101.134
	defb 000h,034h,034h,036h,000h,033h,035h,036h,035h,033h,035h,089h,0fbh,080h,07ah,02dh	; 2df4  .446.356535...z-
	defb 0a0h,08eh,00bh,002h,005h,019h,0e5h,000h,0e4h,014h,0e2h,019h,0e5h,014h,015h,000h	; 2e04  ................
	defb 0e4h,01ch,0e2h,019h,0e5h,01ch,017h,000h,0e4h,01eh,0e2h,01bh,0e5h,01eh,014h,01bh	; 2e14  ................
	defb 018h,014h,019h,000h,0e4h,014h,0e2h,019h,0e5h,014h,015h,000h,0e4h,01ch,0e2h,019h	; 2e24  ................
	defb 0e5h,01ch,017h,000h,0e4h,01eh,0e2h,01bh,0e5h,01eh,019h,014h,0e2h,019h,014h,019h	; 2e34  ................
	defb 0e5h,000h,01ah,000h,0e3h,01ah,01ah,0e5h,000h,0e3h,01ah,01eh,0e5h,000h,0e3h,01eh	; 2e44  ................
	defb 01eh,0e5h,000h,0e3h,01eh,01ah,0e5h,000h,0e3h,01ah,01ah,0e5h,000h,0e3h,01ah,01ch	; 2e54  ................
	defb 0e5h,000h,0e3h,01ch,01ch,0e5h,000h,0e3h,01ch,01ah,0e5h,000h,0e3h,01ah,01ah,0e5h	; 2e64  ................
	defb 000h,0e3h,01ah,01eh,0e5h,000h,0e3h,01eh,01eh,0e5h,000h,0e3h,01eh,019h,0e5h,000h	; 2e74  ................
	defb 0e3h,019h,019h,0e5h,000h,0e3h,019h,019h,0e5h,000h,0e3h,019h,019h,0e5h,000h,0e3h	; 2e84  ................
	defb 019h,089h,005h,019h,0e5h,000h,0e4h,014h,0e2h,019h,0e5h,014h,015h,000h,0e4h,01ch	; 2e94  ................
	defb 0e2h,019h,0e5h,01ch,017h,000h,0e4h,012h,0e2h,01bh,0e5h,012h,014h,01bh,018h,014h	; 2ea4  ................
	defb 019h,000h,0e4h,014h,0e2h,019h,0e5h,014h,015h,000h,0e4h,01ch,0e2h,019h,0e5h,01ch	; 2eb4  ................
	defb 017h,000h,0e4h,012h,0e2h,01bh,0e5h,012h,019h,014h,0e2h,019h,014h,019h,0e5h,000h	; 2ec4  ................
	defb 089h,0fbh,080h,009h,02eh,0c2h,0e5h,0c2h,0c0h,0c2h,080h,0d9h,02eh	; 2ed4  .............

; ======================================================================
; CODIGO 0x2ee1..0x2fc3  (226 bytes)
; ======================================================================


L_2EE1:
	ld a,003h		;2ee1
	call 006b1h		;2ee3   ; pon_modo: Una de las siete pantallas del sistema
	ld a,001h		;2ee6
	call pide		;2ee8   ; pide: Toca el sonido A sin tocar los registros de quien llama
	ld hl,0020ch		;2eeb
	ld (0c00fh),hl		;2eee   ; 0xC00F donde se escribe
	ld hl,00a3dh		;2ef1
	ld (0c012h),hl		;2ef4
	xor a			;2ef7
	ld (0c014h),a		;2ef8   ; 0xC014 que chip de sonido hay
	ld de,02fc3h		;2efb   ; 0x2FC3 "DISC STATION / カイハツヨウ DISC / - DMSYS v2.51 -": disco de desarrollo
	call 0040ch		;2efe   ; escribe: Un texto: letras de un byte, kanji de dos y ordenes por debajo de 0x20
	call 0040ch		;2f01   ; escribe: Un texto: letras de un byte, kanji de dos y ordenes por debajo de 0x20
	call 0040ch		;2f04   ; escribe: Un texto: letras de un byte, kanji de dos y ordenes por debajo de 0x20
	ld a,008h		;2f07
	ld (0c028h),a		;2f09   ; 0xC028 lo deprisa que sale el texto
	ld a,0ffh		;2f0c
	ld (0c011h),a		;2f0e   ; 0xC011 el color del texto
	ld a,005h		;2f11
	ld (0c023h),a		;2f13   ; 0xC023 el modulo que esta puesto
	call menu_numero		;2f16   ; menu_numero: El numero del modulo elegido
pon_otra_2F19:
	ei			;2f19
	halt			;2f1a
	call 009b9h		;2f1b   ; mandos_a_numero: Los mandos, en un numero del 1 al 9
	call 009ddh		;2f1e   ; repite: La direccion se repite cada cuatro cuadros
	ld a,(0c024h)		;2f21   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;2f24   ; el boton
	jp nz,menu_mueve		;2f26   ; menu_mueve: A la derecha y abajo, el modulo siguiente; a la izquierda y arriba, el anterior
	call calla_todo		;2f29   ; calla_todo: Las trece voces paradas y los chips callados
	ld a,(0c023h)		;2f2c   ; 0xC023 el modulo que esta puesto
	ld a,(0c015h)		;2f2f   ; 0xC015 si la letra de kanji es de verdad
	ld (0c014h),a		;2f32   ; 0xC014 que chip de sonido hay
	ld a,(0fcc1h)		;2f35   ; 0xFCC1 EXPTBL: que ranuras estan divididas
	push af			;2f38
	pop iy		;2f39
	ld ix,00141h		;2f3b
	ld a,006h		;2f3f
	call 0c042h		;2f41   ; residente_llama: Llamar a otra ranura
	bit 4,a		;2f44
	jp nz,00ec8h		;2f46   ; arranca_juego: Carga el modulo que toca y salta a el
	xor a			;2f49
	ld (0c014h),a		;2f4a   ; 0xC014 que chip de sonido hay
	jp 00ec8h		;2f4d   ; arranca_juego: Carga el modulo que toca y salta a el
menu_mueve:		; A la derecha y abajo, el modulo siguiente; a la izquierda y arriba, el anterior
	ld a,(0c025h)		;2f50   ; la direccion, como numero
	cp 001h		;2f53   ; derecha
	jr z,menu_siguiente		;2f55   ; menu_siguiente: El siguiente
	cp 007h		;2f57   ; izquierda
	jr z,menu_anterior		;2f59   ; menu_anterior: El anterior
	cp 003h		;2f5b   ; arriba
	jr z,menu_anterior		;2f5d   ; menu_anterior: El anterior
	cp 005h		;2f5f   ; abajo
	jr nz,pon_otra_2F19		;2f61
menu_siguiente:		; El siguiente
	ld a,(0c023h)		;2f63   ; 0xC023 el modulo que esta puesto
	inc a			;2f66
	cp 02dh		;2f67   ; hay 44
	jr c,menu_siguiente_2F6D		;2f69
	ld a,001h		;2f6b   ; del ultimo al primero
menu_siguiente_2F6D:
	ld e,a			;2f6d
	ld d,000h		;2f6e
menu_siguiente_2F70:
	ld (0c023h),a		;2f70   ; 0xC023 el modulo que esta puesto
	call menu_numero		;2f73   ; menu_numero: El numero del modulo elegido
	jp pon_otra_2F19		;2f76
menu_anterior:		; El anterior
	ld a,(0c023h)		;2f79   ; 0xC023 el modulo que esta puesto
	dec a			;2f7c
	or a			;2f7d
	jr nz,menu_siguiente_2F70		;2f7e   ; ya era el primero
	ld a,02ch		;2f80   ; pues al ultimo
	jr menu_siguiente_2F70		;2f82
letra_doble:		; Un bloque de letras seguidas, E de ancho y D de alto. Nadie salta aqui
	ld c,l			;2f84   ; se guarda la columna
	xor a			;2f85   ; desde la letra 0
letra_doble_fila:		; Una fila
	ld b,e			;2f86   ; E letras por fila
letra_doble_una:		; Una letra
	push af			;2f87
	push de			;2f88
	push bc			;2f89
	push hl			;2f8a
	call 00dbfh		;2f8b   ; letra_estrecha
	pop hl			;2f8e
	ld a,004h		;2f8f   ; cuatro puntos a la derecha
	add a,l			;2f91
	ld l,a			;2f92
	pop bc			;2f93
	pop de			;2f94
	pop af			;2f95   ; la letra siguiente
	inc a			;2f96
	djnz letra_doble_una		;2f97   ; letra_doble_una: Una letra
	ld l,c			;2f99   ; vuelve a la primera columna
	ex af,af'			;2f9a
	ld a,008h		;2f9b   ; ocho lineas mas abajo
	add a,h			;2f9d
	ld h,a			;2f9e
	ex af,af'			;2f9f
	dec d			;2fa0   ; quedan filas?
	jr nz,letra_doble_fila		;2fa1   ; letra_doble_fila: Una fila
	ret			;2fa3
menu_numero:		; El numero del modulo elegido
	ld a,(0c023h)		;2fa4   ; el modulo elegido
	dec a			;2fa7
	add a,a			;2fa8   ; dos cifras por modulo
	ld e,a			;2fa9
	ld d,000h		;2faa
	ld hl,02ff5h		;2fac   ; sus letras
	add hl,de			;2faf
	ld de,0304dh		;2fb0   ; 0x304D El que se escribe, con su final
	ldi		;2fb3   ; las dos, con su final detras
	ldi		;2fb5
	ld hl,00c19h		;2fb7   ; fila 12, columna 25
	ld (0c00fh),hl		;2fba   ; 0xC00F donde se escribe
	ld de,0304dh		;2fbd   ; 0x304D El que se escribe, con su final
	jp 0040ch		;2fc0   ; escribe: Un texto: letras de un byte, kanji de dos y ordenes por debajo de 0x20

; ----------------------------------------------------------------------
; DATOS menu_textos: "DISC STATION / カイハツヨウ DISC / - DMSYS v2.51 -": disco de
;   desarrollo
;   0x2fc3..0x2ff5  (50 bytes)
DATA_menu_textos:
	defb 044h,049h,053h,043h,020h,053h,054h,041h,054h,049h,04fh,04eh,00dh,020h,020h,020h	; 2fc3  DISC STATION.   
	defb 020h,020h,020h,020h,020h,0b6h,0b2h,0cah,0c2h,0d6h,0b3h,044h,049h,053h,043h,00dh	; 2fd3       ......DISC.
	defb 020h,020h,02dh,020h,044h,04dh,053h,059h,053h,020h,076h,032h,02eh,035h,031h,020h	; 2fe3    - DMSYS v2.51 
	defb 02dh,00dh	; 2ff3

; ----------------------------------------------------------------------
; DATOS menu_numeros: Los 44 modulos, dos cifras cada uno
;   0x2ff5..0x304d  (88 bytes)
DATA_menu_numeros:
	defb 030h,031h	; 2ff5
	defb 030h,032h	; 2ff7
	defb 030h,033h	; 2ff9
	defb 030h,034h	; 2ffb
	defb 030h,035h	; 2ffd
	defb 030h,036h	; 2fff
	defb 030h,037h	; 3001
	defb 030h,038h	; 3003
	defb 030h,039h	; 3005
	defb 031h,030h	; 3007
	defb 031h,031h	; 3009
	defb 031h,032h	; 300b
	defb 031h,033h	; 300d
	defb 031h,034h	; 300f
	defb 031h,035h	; 3011
	defb 031h,036h	; 3013
	defb 031h,037h	; 3015
	defb 031h,038h	; 3017
	defb 031h,039h	; 3019
	defb 032h,030h	; 301b
	defb 032h,031h	; 301d
	defb 032h,032h	; 301f
	defb 032h,033h	; 3021
	defb 032h,034h	; 3023
	defb 032h,035h	; 3025
	defb 032h,036h	; 3027
	defb 032h,037h	; 3029
	defb 032h,038h	; 302b
	defb 032h,039h	; 302d
	defb 033h,030h	; 302f
	defb 033h,031h	; 3031
	defb 033h,032h	; 3033
	defb 033h,033h	; 3035
	defb 033h,034h	; 3037
	defb 033h,035h	; 3039
	defb 033h,036h	; 303b
	defb 033h,037h	; 303d
	defb 033h,038h	; 303f
	defb 033h,039h	; 3041
	defb 034h,030h	; 3043
	defb 034h,031h	; 3045
	defb 034h,032h	; 3047
	defb 034h,033h	; 3049
	defb 034h,034h	; 304b

; ----------------------------------------------------------------------
; DATOS menu_numero_texto: El que se escribe, con su final
;   0x304d..0x3050  (3 bytes)
DATA_menu_numero_texto:
	defb 000h,000h,00dh	; 304d

; ----------------------------------------------------------------------
; DATOS letras: Las 256 letras del sistema: ocho lineas cada una, con las
;   latinas y las japonesas
;   0x3050..0x3850  (2048 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3050  ........
	defb 07eh,042h,07eh,042h,07eh,042h,082h,000h	; 3058  ~B~B~B..
	defb 010h,092h,054h,010h,028h,044h,082h,000h	; 3060  ..T.(D..
	defb 012h,014h,0f8h,014h,034h,052h,092h,000h	; 3068  ....4R..
	defb 010h,010h,0feh,010h,038h,054h,092h,000h	; 3070  ....8T..
	defb 010h,028h,07ch,092h,038h,054h,0feh,000h	; 3078  .(|.8T..
	defb 010h,010h,010h,07ch,010h,010h,0feh,000h	; 3080  ...|....
	defb 07eh,042h,042h,07eh,042h,042h,07eh,000h	; 3088  ~BB~BB~.
	defb 040h,07eh,048h,03ch,028h,07eh,008h,000h	; 3090  @~H<(~..
	defb 0feh,092h,092h,0feh,082h,082h,086h,000h	; 3098  ........
	defb 004h,0eeh,0a4h,0efh,0a2h,0eah,006h,000h	; 30a0  ........
	defb 028h,044h,082h,03ch,014h,024h,04ch,000h	; 30a8  (D.<.$L.
	defb 028h,0c8h,05ch,0eah,06ch,0c8h,050h,000h	; 30b0  (.\.l.P.
	defb 07ch,020h,07ch,044h,07ch,044h,07ch,000h	; 30b8  | |D|D|.
	defb 00ch,070h,010h,0feh,010h,010h,010h,000h	; 30c0  .p......
	defb 07eh,010h,01eh,012h,022h,044h,008h,000h	; 30c8  ~..."D..
	defb 000h,07ch,028h,028h,028h,04eh,000h,000h	; 30d0  .|(((N..
	defb 010h,010h,010h,0ffh,000h,000h,000h,000h	; 30d8  ........
	defb 000h,000h,000h,0ffh,010h,010h,010h,010h	; 30e0  ........
	defb 010h,010h,010h,0f0h,010h,010h,010h,010h	; 30e8  ........
	defb 010h,010h,010h,01fh,010h,010h,010h,010h	; 30f0  ........
	defb 010h,010h,010h,0ffh,010h,010h,010h,010h	; 30f8  ........
	defb 010h,010h,010h,010h,010h,010h,010h,010h	; 3100  ........
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; 3108  ........
	defb 000h,000h,000h,01fh,010h,010h,010h,010h	; 3110  ........
	defb 000h,000h,000h,0f0h,010h,010h,010h,010h	; 3118  ........
	defb 010h,010h,010h,01fh,000h,000h,000h,000h	; 3120  ........
	defb 010h,010h,010h,0f0h,000h,000h,000h,000h	; 3128  ........
	defb 081h,042h,024h,018h,018h,024h,042h,081h	; 3130  .B$..$B.
	defb 010h,07ch,010h,010h,028h,044h,082h,000h	; 3138  .|..(D..
	defb 010h,010h,0feh,092h,0feh,010h,010h,000h	; 3140  ........
	defb 010h,010h,054h,054h,092h,010h,030h,000h	; 3148  ..TT..0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3150  ........
	defb 010h,038h,038h,010h,010h,000h,010h,000h	; 3158  .88.....
	defb 028h,028h,028h,000h,000h,000h,000h,000h	; 3160  (((.....
	defb 028h,02ch,038h,068h,02ch,038h,068h,028h	; 3168  (,8h,8h(
	defb 010h,03ch,050h,038h,014h,078h,010h,000h	; 3170  .<P8.x..
	defb 042h,0a4h,048h,010h,024h,04ah,084h,000h	; 3178  B.H.$J..
	defb 030h,048h,048h,030h,04ah,044h,03ah,000h	; 3180  0HH0JD:.
	defb 030h,030h,010h,020h,000h,000h,000h,000h	; 3188  00. ....
	defb 018h,030h,060h,060h,060h,030h,018h,000h	; 3190  .0```0..
	defb 030h,018h,00ch,00ch,00ch,018h,030h,000h	; 3198  0.....0.
	defb 010h,054h,038h,010h,038h,054h,010h,000h	; 31a0  .T8.8T..
	defb 000h,010h,010h,07ch,010h,010h,000h,000h	; 31a8  ...|....
	defb 000h,000h,000h,000h,060h,060h,020h,040h	; 31b0  ....`` @
	defb 000h,000h,000h,07ch,000h,000h,000h,000h	; 31b8  ...|....
	defb 000h,000h,000h,000h,000h,060h,060h,000h	; 31c0  .....``.
	defb 000h,004h,008h,010h,020h,040h,000h,000h	; 31c8  .... @..
	defb 078h,0cch,0dch,0ech,0cch,0cch,078h,000h	; 31d0  x.....x.
	defb 018h,038h,018h,018h,018h,018h,03ch,000h	; 31d8  .8....<.
	defb 07ch,0c6h,006h,01ch,060h,0c0h,0feh,000h	; 31e0  |...`...
	defb 07ch,0c6h,006h,01ch,006h,0c6h,07ch,000h	; 31e8  |.....|.
	defb 01ch,03ch,06ch,0cch,0cch,0feh,00ch,000h	; 31f0  .<l.....
	defb 0feh,0c0h,0fch,006h,006h,0c6h,07ch,000h	; 31f8  ......|.
	defb 018h,030h,060h,0fch,0c6h,0c6h,07ch,000h	; 3200  .0`...|.
	defb 0feh,0c6h,006h,00ch,018h,018h,018h,000h	; 3208  ........
	defb 07ch,0c6h,0c6h,07ch,0c6h,0c6h,07ch,000h	; 3210  |..|..|.
	defb 07ch,0c6h,0c6h,07eh,00ch,018h,030h,000h	; 3218  |..~..0.
	defb 000h,018h,018h,000h,000h,018h,018h,000h	; 3220  ........
	defb 000h,018h,018h,000h,018h,018h,008h,010h	; 3228  ........
	defb 008h,010h,020h,040h,020h,010h,008h,000h	; 3230  .. @ ...
	defb 000h,000h,07ch,000h,07ch,000h,000h,000h	; 3238  ..|.|...
	defb 040h,020h,010h,008h,010h,020h,040h,000h	; 3240  @ ... @.
	defb 038h,06ch,00ch,018h,010h,000h,010h,000h	; 3248  8l......
	defb 03ch,042h,09ah,0aah,0bch,082h,07ch,000h	; 3250  <B....|.
	defb 07ch,0c6h,0c6h,0c6h,0feh,0c6h,0c6h,000h	; 3258  |.......
	defb 0fch,0c6h,0c6h,0fch,0c6h,0c6h,0fch,000h	; 3260  ........
	defb 07ch,0c6h,0c0h,0c0h,0c0h,0c6h,07ch,000h	; 3268  |.....|.
	defb 0fch,0c6h,0c6h,0c6h,0c6h,0c6h,0fch,000h	; 3270  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0feh,000h	; 3278  ........
	defb 0feh,0c0h,0c0h,0fch,0c0h,0c0h,0c0h,000h	; 3280  ........
	defb 07ch,0c6h,0c0h,0deh,0c6h,0c6h,07ch,000h	; 3288  |.....|.
	defb 0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h,000h	; 3290  ........
	defb 018h,018h,018h,018h,018h,018h,018h,000h	; 3298  ........
	defb 00ch,00ch,00ch,00ch,00ch,06ch,038h,000h	; 32a0  .....l8.
	defb 0c6h,0cch,0d8h,0f0h,0d8h,0cch,0c6h,000h	; 32a8  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0feh,000h	; 32b0  ........
	defb 0c6h,0eeh,0feh,0d6h,0c6h,0c6h,0c6h,000h	; 32b8  ........
	defb 0c6h,0e6h,0f6h,0deh,0ceh,0c6h,0c6h,000h	; 32c0  ........
	defb 07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; 32c8  |.....|.
	defb 0fch,0c6h,0c6h,0c6h,0fch,0c0h,0c0h,000h	; 32d0  ........
	defb 07ch,0c6h,0c6h,0c6h,0deh,0ceh,07eh,000h	; 32d8  |.....~.
	defb 0fch,0c6h,0c6h,0fch,0d8h,0cch,0c6h,000h	; 32e0  ........
	defb 07ch,0c6h,0c0h,07ch,006h,0c6h,07ch,000h	; 32e8  |..|..|.
	defb 07eh,018h,018h,018h,018h,018h,018h,000h	; 32f0  ~.......
	defb 0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch,000h	; 32f8  ......|.
	defb 0c6h,0c6h,06ch,06ch,038h,038h,010h,000h	; 3300  ..ll88..
	defb 0c6h,0c6h,0c6h,0d6h,0feh,0eeh,0c6h,000h	; 3308  ........
	defb 0c6h,06ch,038h,038h,038h,06ch,0c6h,000h	; 3310  .l888l..
	defb 066h,066h,07eh,03ch,018h,018h,018h,000h	; 3318  ff~<....
	defb 0feh,00ch,018h,030h,060h,0c0h,0feh,000h	; 3320  ...0`...
	defb 03ch,030h,030h,030h,030h,030h,03ch,000h	; 3328  <00000<.
	defb 066h,066h,03ch,018h,03ch,018h,018h,000h	; 3330  ff<.<...
	defb 03ch,00ch,00ch,00ch,00ch,00ch,03ch,000h	; 3338  <.....<.
	defb 010h,028h,044h,000h,000h,000h,000h,000h	; 3340  .(D.....
	defb 000h,000h,000h,000h,000h,000h,0feh,000h	; 3348  ........
	defb 018h,018h,010h,008h,000h,000h,000h,000h	; 3350  ........
	defb 000h,000h,07ch,006h,07eh,0c6h,07eh,000h	; 3358  ..|.~.~.
	defb 0c0h,0c0h,0fch,0c6h,0c6h,0c6h,0fch,000h	; 3360  ........
	defb 000h,000h,07ch,0c6h,0c0h,0c6h,07ch,000h	; 3368  ..|...|.
	defb 006h,006h,07eh,0c6h,0c6h,0c6h,07eh,000h	; 3370  ..~...~.
	defb 000h,000h,07ch,0c6h,0feh,0c0h,07ch,000h	; 3378  ..|...|.
	defb 03ch,066h,060h,0f8h,060h,060h,060h,000h	; 3380  <f`.```.
	defb 000h,000h,07eh,0c6h,0c6h,07eh,006h,07ch	; 3388  ..~..~.|
	defb 0c0h,0c0h,0fch,0c6h,0c6h,0c6h,0c6h,000h	; 3390  ........
	defb 000h,018h,000h,018h,018h,018h,018h,000h	; 3398  ........
	defb 000h,018h,000h,018h,018h,018h,018h,030h	; 33a0  .......0
	defb 0c0h,0c0h,0c6h,0cch,0d8h,0fch,0c6h,000h	; 33a8  ........
	defb 038h,018h,018h,018h,018h,018h,018h,000h	; 33b0  8.......
	defb 000h,000h,0fch,0d6h,0d6h,0d6h,0d6h,000h	; 33b8  ........
	defb 000h,000h,0fch,0c6h,0c6h,0c6h,0c6h,000h	; 33c0  ........
	defb 000h,000h,07ch,0c6h,0c6h,0c6h,07ch,000h	; 33c8  ..|...|.
	defb 000h,000h,0bch,0c6h,0c6h,0fch,0c0h,0c0h	; 33d0  ........
	defb 000h,000h,07ah,0c6h,0c6h,07eh,006h,006h	; 33d8  ..z..~..
	defb 000h,000h,0bch,0c6h,0c0h,0c0h,0c0h,000h	; 33e0  ........
	defb 000h,000h,07ch,0c0h,07ch,006h,0fch,000h	; 33e8  ..|.|...
	defb 030h,078h,030h,030h,030h,030h,018h,000h	; 33f0  0x0000..
	defb 000h,000h,0c6h,0c6h,0c6h,0c6h,07ah,000h	; 33f8  ......z.
	defb 000h,000h,066h,066h,066h,03ch,018h,000h	; 3400  ..fff<..
	defb 000h,000h,0c6h,0d6h,0d6h,0d6h,0fch,000h	; 3408  ........
	defb 000h,000h,0c6h,06ch,038h,06ch,0c6h,000h	; 3410  ...l8l..
	defb 000h,000h,0c6h,0c6h,0c6h,07eh,006h,07ch	; 3418  .....~.|
	defb 000h,000h,0feh,00ch,038h,060h,0feh,000h	; 3420  ....8`..
	defb 018h,030h,030h,060h,030h,030h,018h,000h	; 3428  .00`00..
	defb 010h,010h,010h,000h,010h,010h,010h,000h	; 3430  ........
	defb 030h,018h,018h,00ch,018h,018h,030h,000h	; 3438  0.....0.
	defb 060h,092h,00ch,000h,000h,000h,000h,000h	; 3440  `.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3448  ........
	defb 010h,038h,07ch,0feh,0feh,038h,07ch,000h	; 3450  .8|..8|.
	defb 06ch,0feh,0feh,0feh,07ch,038h,010h,000h	; 3458  l...|8..
	defb 038h,038h,0feh,0feh,0d6h,010h,07ch,000h	; 3460  88....|.
	defb 010h,038h,07ch,0feh,07ch,038h,010h,000h	; 3468  .8|.|8..
	defb 000h,078h,084h,084h,084h,084h,078h,000h	; 3470  .x....x.
	defb 000h,078h,0fch,0fch,0fch,0fch,078h,000h	; 3478  .x....x.
	defb 010h,078h,030h,05ch,028h,040h,03ch,000h	; 3480  .x0\(@<.
	defb 000h,040h,0f8h,040h,070h,0a8h,050h,000h	; 3488  .@.@p.P.
	defb 000h,000h,080h,088h,088h,0a8h,040h,000h	; 3490  ......@.
	defb 000h,000h,070h,000h,0f0h,008h,070h,000h	; 3498  ..p...p.
	defb 000h,000h,060h,000h,0f0h,060h,0b0h,000h	; 34a0  ..`..`..
	defb 000h,000h,040h,0f0h,048h,0f0h,0d0h,000h	; 34a8  ..@.H...
	defb 000h,000h,050h,050h,0f8h,048h,040h,000h	; 34b0  ..PP.H@.
	defb 000h,000h,0a0h,0b0h,0e8h,0a8h,0b0h,000h	; 34b8  ........
	defb 000h,000h,020h,038h,020h,0f0h,0e8h,000h	; 34c0  .. 8 ...
	defb 000h,000h,000h,0f0h,008h,008h,030h,000h	; 34c8  ......0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 34d0  ........
	defb 020h,07ch,020h,07ch,0aah,092h,064h,000h	; 34d8   | |..d.
	defb 080h,084h,082h,082h,082h,0a2h,040h,000h	; 34e0  ......@.
	defb 01ch,000h,03ch,002h,002h,004h,018h,000h	; 34e8  ..<.....
	defb 018h,000h,07ch,008h,018h,028h,04eh,000h	; 34f0  ..|..(N.
	defb 020h,07ah,022h,03ch,062h,0a2h,06ch,000h	; 34f8   z"<b.l.
	defb 020h,024h,0f2h,02ah,04ah,048h,090h,000h	; 3500   $.*JH..
	defb 020h,078h,010h,07ch,008h,040h,038h,000h	; 3508   x.|.@8.
	defb 004h,008h,010h,020h,010h,008h,004h,000h	; 3510  ... ....
	defb 004h,084h,09eh,084h,084h,0a4h,048h,000h	; 3518  ......H.
	defb 03ch,008h,000h,000h,040h,082h,07ch,000h	; 3520  <...@.|.
	defb 020h,010h,07ch,008h,004h,040h,038h,000h	; 3528   .|..@8.
	defb 040h,040h,040h,040h,044h,044h,038h,000h	; 3530  @@@@DD8.
	defb 008h,0feh,038h,028h,038h,008h,030h,000h	; 3538  ..8(8.0.
	defb 048h,048h,0feh,048h,058h,040h,03ch,000h	; 3540  HH.HX@<.
	defb 03ch,018h,07eh,008h,010h,010h,00ch,000h	; 3548  <.~.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3550  ........
	defb 000h,000h,000h,000h,040h,0a0h,040h,000h	; 3558  ....@.@.
	defb 0e0h,080h,080h,080h,080h,000h,000h,000h	; 3560  ........
	defb 000h,000h,002h,002h,002h,002h,00eh,000h	; 3568  ........
	defb 000h,000h,000h,000h,000h,080h,040h,000h	; 3570  ......@.
	defb 000h,000h,000h,010h,000h,000h,000h,000h	; 3578  ........
	defb 0feh,002h,07eh,002h,002h,004h,078h,000h	; 3580  ..~...x.
	defb 000h,000h,0f8h,008h,030h,020h,040h,000h	; 3588  ....0 @.
	defb 000h,000h,018h,020h,0e0h,020h,020h,000h	; 3590  ... .  .
	defb 000h,000h,020h,0f8h,088h,010h,060h,000h	; 3598  .. ...`.
	defb 000h,000h,000h,070h,020h,020h,0f8h,000h	; 35a0  ...p  ..
	defb 000h,000h,010h,0f8h,030h,050h,090h,000h	; 35a8  ....0P..
	defb 000h,000h,040h,078h,0c8h,020h,020h,000h	; 35b0  ..@x.  .
	defb 000h,000h,000h,070h,010h,010h,0f8h,000h	; 35b8  ...p....
	defb 000h,000h,078h,008h,078h,008h,078h,000h	; 35c0  ..x.x.x.
	defb 000h,000h,0a8h,0a8h,008h,010h,060h,000h	; 35c8  ......`.
	defb 000h,000h,000h,0feh,000h,000h,000h,000h	; 35d0  ........
	defb 0feh,002h,024h,038h,020h,020h,040h,000h	; 35d8  ..$8  @.
	defb 002h,002h,004h,018h,0f0h,010h,010h,000h	; 35e0  ........
	defb 010h,0feh,082h,082h,004h,008h,030h,000h	; 35e8  ......0.
	defb 000h,07ch,010h,010h,010h,010h,0feh,000h	; 35f0  .|......
	defb 008h,0feh,018h,018h,028h,0c8h,008h,000h	; 35f8  ....(...
	defb 010h,0feh,012h,022h,022h,042h,086h,000h	; 3600  ...""B..
	defb 020h,07ch,010h,010h,07eh,008h,008h,000h	; 3608   |..~...
	defb 03eh,022h,042h,002h,004h,008h,030h,000h	; 3610  >"B...0.
	defb 020h,020h,07eh,088h,008h,008h,030h,000h	; 3618    ~...0.
	defb 000h,0feh,002h,002h,002h,002h,0feh,000h	; 3620  ........
	defb 044h,044h,0feh,044h,004h,008h,070h,000h	; 3628  DD.D..p.
	defb 0c0h,022h,0c2h,022h,004h,008h,0f0h,000h	; 3630  ."."....
	defb 000h,07ch,004h,008h,008h,014h,0e2h,000h	; 3638  .|......
	defb 040h,040h,0feh,044h,048h,040h,03ch,000h	; 3640  @@.DH@<.
	defb 082h,082h,042h,004h,004h,008h,070h,000h	; 3648  ..B...p.
	defb 03eh,042h,0a2h,014h,00ch,008h,030h,000h	; 3650  >B....0.
	defb 00ch,070h,010h,0feh,010h,010h,060h,000h	; 3658  .p....`.
	defb 0a0h,0a2h,0a2h,002h,002h,004h,078h,000h	; 3660  ......x.
	defb 07ch,000h,0feh,010h,010h,010h,060h,000h	; 3668  |.....`.
	defb 040h,040h,070h,04ch,040h,040h,040h,000h	; 3670  @@pL@@@.
	defb 008h,008h,0feh,008h,008h,010h,060h,000h	; 3678  ......`.
	defb 000h,07ch,000h,000h,000h,000h,0feh,000h	; 3680  .|......
	defb 07ch,004h,044h,028h,018h,018h,0e4h,000h	; 3688  |.D(....
	defb 010h,07ch,004h,008h,03ch,0d2h,010h,000h	; 3690  .|..<...
	defb 002h,002h,004h,004h,008h,010h,060h,000h	; 3698  ......`.
	defb 008h,024h,024h,044h,042h,082h,082h,000h	; 36a0  .$$DB...
	defb 042h,04ch,070h,040h,040h,040h,03eh,000h	; 36a8  BLp@@@>.
	defb 0feh,002h,002h,004h,004h,008h,070h,000h	; 36b0  ......p.
	defb 000h,020h,050h,088h,004h,002h,000h,000h	; 36b8  . P.....
	defb 010h,0feh,010h,054h,054h,092h,092h,000h	; 36c0  ...TT...
	defb 0feh,002h,002h,044h,038h,010h,008h,000h	; 36c8  ...D8...
	defb 070h,00eh,030h,00ch,000h,070h,00eh,000h	; 36d0  p.0..p..
	defb 010h,010h,020h,028h,044h,04ch,0f2h,000h	; 36d8  .. (DL..
	defb 004h,004h,024h,018h,008h,014h,060h,000h	; 36e0  ..$...`.
	defb 07ch,020h,020h,0feh,020h,020h,01ch,000h	; 36e8  |  .  ..
	defb 020h,03eh,0e2h,024h,010h,010h,010h,000h	; 36f0   >.$....
	defb 07ch,004h,004h,004h,004h,004h,0feh,000h	; 36f8  |.......
	defb 0feh,002h,002h,07eh,002h,002h,0feh,000h	; 3700  ...~....
	defb 07ch,000h,0feh,002h,002h,004h,078h,000h	; 3708  |.....x.
	defb 004h,044h,044h,044h,004h,008h,030h,000h	; 3710  .DDD..0.
	defb 028h,028h,028h,02ah,02ah,04ah,08ch,000h	; 3718  (((**J..
	defb 040h,040h,042h,042h,044h,048h,070h,000h	; 3720  @@BBDHp.
	defb 000h,0feh,082h,082h,082h,082h,0feh,000h	; 3728  ........
	defb 0feh,082h,082h,002h,002h,004h,078h,000h	; 3730  ......x.
	defb 060h,012h,002h,002h,002h,004h,078h,000h	; 3738  `.....x.
	defb 000h,000h,000h,000h,000h,005h,005h,000h	; 3740  ........
	defb 000h,000h,000h,000h,000h,007h,005h,007h	; 3748  ........
	defb 020h,078h,020h,02eh,020h,050h,04eh,000h	; 3750   x . PN.
	defb 010h,07ch,010h,03ch,042h,002h,01ch,000h	; 3758  .|.<B...
	defb 000h,000h,0fch,002h,002h,002h,01ch,000h	; 3760  ........
	defb 0feh,00ch,010h,020h,020h,010h,00ch,000h	; 3768  ...  ...
	defb 040h,024h,028h,010h,020h,040h,03ch,000h	; 3770  @$(. @<.
	defb 020h,0f4h,042h,048h,098h,0ach,034h,000h	; 3778   .BH..4.
	defb 09eh,084h,080h,080h,080h,0a0h,05eh,000h	; 3780  ......^.
	defb 044h,07ch,0aah,092h,096h,0aah,04eh,000h	; 3788  D|....N.
	defb 040h,0ech,052h,062h,0c6h,0cah,04eh,000h	; 3790  @.Rb..N.
	defb 038h,054h,092h,092h,092h,092h,064h,000h	; 3798  8T....d.
	defb 084h,09eh,084h,084h,08ch,096h,05ah,000h	; 37a0  ......Z.
	defb 014h,0e4h,046h,044h,044h,044h,038h,000h	; 37a8  ..FDDD8.
	defb 030h,008h,020h,010h,08ah,08ah,030h,000h	; 37b0  0. ...0.
	defb 000h,020h,050h,088h,004h,002h,000h,000h	; 37b8  . P.....
	defb 09eh,084h,09eh,084h,08ch,096h,05ah,000h	; 37c0  ......Z.
	defb 008h,07ch,008h,07ch,008h,078h,074h,000h	; 37c8  .|.|.xt.
	defb 070h,010h,010h,074h,09ch,096h,064h,000h	; 37d0  p..t..d.
	defb 020h,074h,022h,0e0h,0a2h,0e2h,03ch,000h	; 37d8   t"...<.
	defb 044h,07ch,0aah,0aah,09ah,092h,064h,000h	; 37e0  D|....d.
	defb 040h,0f0h,040h,0f0h,042h,042h,03ch,000h	; 37e8  @.@.BB<.
	defb 048h,048h,0fch,022h,02ch,020h,020h,000h	; 37f0  HH.",  .
	defb 008h,09ch,0aah,0cah,0cah,08ah,094h,000h	; 37f8  ........
	defb 010h,010h,01ch,010h,070h,098h,064h,000h	; 3800  ....p.d.
	defb 030h,008h,040h,078h,044h,004h,038h,000h	; 3808  0.@xD.8.
	defb 048h,044h,044h,044h,004h,008h,030h,000h	; 3810  HDDD..0.
	defb 03ch,018h,03ch,042h,01ah,026h,01ch,000h	; 3818  <.<B.&..
	defb 040h,0d8h,068h,048h,0c8h,0cah,04ch,000h	; 3820  @.hH..L.
	defb 07ch,008h,010h,03ch,042h,002h,03ch,000h	; 3828  |..<B.<.
	defb 040h,0d8h,064h,042h,0c2h,0c4h,058h,000h	; 3830  @.dB..X.
	defb 010h,010h,020h,020h,070h,04ah,08ch,000h	; 3838  ..  pJ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3840  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 3848  ........

; ----------------------------------------------------------------------
; DATOS sin_usar: Ceros
;   0x3850..0x3900  (176 bytes)
DATA_sin_usar:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3850  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3860  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3870  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3880  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3890  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 38a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,0d7h,035h,000h,000h	; 38b0  .............5..
	defb 000h,000h,00dh,000h,01ch,036h,00bh,000h,0cah,035h,008h,000h,0b7h,035h,005h,000h	; 38c0  .....6...5...5..
	defb 0d0h,028h,0ach,030h,0d0h,028h,0ach,030h,020h,05ch,044h,04dh,05ch,04ah,045h,053h	; 38d0  .(.0.(.0 \DM\JES
	defb 044h,053h,02eh,052h,045h,04ch,020h,049h,04eh,044h,045h,058h,044h,02eh,052h,045h	; 38e0  DS.REL INDEXD.RE
	defb 04ch,020h,046h,04fh,04eh,054h,02eh,052h,045h,04ch,00dh,00ah,009h,04ch,04eh,04bh	; 38f0  L FONT.REL...LNK

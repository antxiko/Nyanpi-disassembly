; ==========================================================================
; Nyanpi - MUSICSUM.COM: pone la musica de Sum the Forever (se ejecuta en 0xb000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ======================================================================
; CODIGO 0xb000..0xb0e5  (229 bytes)
; ======================================================================


pon_musica:		; Copia el motor a la pagina 1 y el puente a 0xDD00, y pone el gancho
	ld a,(0f342h)		;b000   ; 0xF342 en que ranura esta la memoria de la pagina 1
	ld h,040h		;b003   ; la memoria, en la pagina 1
	call 00024h		;b005   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: poner una ranura
	ld hl,0c483h		;b008   ; 0xC483 el motor, para copiar a 0x4000
	ld de,04000h		;b00b
	ld bc,00f48h		;b00e   ; 3912 bytes
	ldir		;b011
	di			;b013
	ld hl,0fd9fh		;b014   ; 0xFD9F el gancho de cada cuadro
	ld de,0c383h		;b017   ; 0xC383 el gancho que habia
	ld bc,00005h		;b01a
	ldir		;b01d   ; se guarda el gancho que habia
	ld a,(0f342h)		;b01f   ; 0xF342 en que ranura esta la memoria de la pagina 1
	ld (0c37fh),a		;b022   ; 0xC37F la ranura del motor, dentro del gancho
	ld hl,0c37eh		;b025   ; 0xC37E el gancho de cada cuadro, para copiar
	ld de,0fd9fh		;b028   ; 0xFD9F el gancho de cada cuadro
	ld bc,00005h		;b02b
	ldir		;b02e
	ld hl,0c388h		;b030   ; 0xC388 el puente, para copiar a 0xDD00
	ld de,0dd00h		;b033   ; 0xDD00 el sitio del puente
	ld bc,000fbh		;b036
	ldir		;b039
	ld a,(0fcc1h)		;b03b   ; 0xFCC1 EXPTBL: que ranuras estan divididas
	ld h,040h		;b03e   ; y la BIOS, otra vez en la pagina 1
	call 00024h		;b040   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: poner una ranura
	ei			;b043
	ld hl,0c000h		;b044   ; las partituras, a la VRAM: en la memoria no caben
	call 0dd8ah		;b047
	ld hl,0b11dh		;b04a   ; 0xB11D las seis partituras
	ld de,01261h		;b04d   ; 4705 bytes: seis musicas
	ld a,e			;b050
	or a			;b051
	ld b,000h		;b052
	jr z,manda_principio_B059		;b054   ; cuantos bytes sueltos
	ld b,a			;b056
manda_principio:		; Los primeros bytes
	otir		;b057
manda_principio_B059:
	ld a,d			;b059
	or a			;b05a
	jr z,manda_trozo_B063		;b05b
manda_trozo:		; 256 bytes cada vez
	otir		;b05d
	dec d			;b05f
	jp nz,manda_trozo		;b060   ; manda_trozo: 256 bytes cada vez
manda_trozo_B063:
	call busca_fm		;b063   ; busca_fm: Busca el MSX-MUSIC en las cuatro ranuras
	ret			;b066
busca_fm:		; Busca el MSX-MUSIC en las cuatro ranuras
	xor a			;b067
	ld (0dd0ch),a		;b068   ; 0xDD0C si hay FM
	cpl			;b06b   ; FFh: aun no se ha encontrado
	ld (0b11bh),a		;b06c   ; 0xB11B el FM de dentro del ordenador: en que ranura
	ld (0b11ch),a		;b06f   ; 0xB11C el FM en un cartucho: en que ranura
	ld hl,0fcc1h		;b072   ; 0xFCC1 EXPTBL: que ranuras estan divididas
	ld c,000h		;b075
	ld b,004h		;b077   ; cuatro ranuras
busca_ranura:		; Una
	push bc			;b079
	push hl			;b07a
	ld a,c			;b07b
	and 003h		;b07c
	call mira_ranura		;b07e   ; mira_ranura: ¿Tiene las letras "OPLL"?
	pop hl			;b081
	ld a,(hl)			;b082
	inc hl			;b083
	or a			;b084
	jp p,busca_otra		;b085   ; busca_otra: La siguiente
	push hl			;b088
	ld b,004h		;b089
	ld e,000h		;b08b
busca_subranura:		; Y sus cuatro subranuras
	ld a,e			;b08d
	add a,a			;b08e   ; la subranura, a los bits 2 y 3
	add a,a			;b08f
	or c			;b090
	or 080h		;b091   ; el bit 7: lleva subranuras
	call mira_ranura		;b093   ; mira_ranura: ¿Tiene las letras "OPLL"?
	inc e			;b096
	djnz busca_subranura		;b097   ; busca_subranura: Y sus cuatro subranuras
	pop hl			;b099
busca_otra:		; La siguiente
	pop bc			;b09a
	inc c			;b09b
	djnz busca_ranura		;b09c   ; busca_ranura: Una
	ld a,(0b11bh)		;b09e   ; ¿hay uno de dentro?
	inc a			;b0a1
	jr z,busca_otra_B0A9		;b0a2
	ld a,0ffh		;b0a4
	ld (0dd0ch),a		;b0a6   ; 0xDD0C si hay FM
busca_otra_B0A9:
	ld a,(0b11ch)		;b0a9   ; ¿y en un cartucho?
	inc a			;b0ac
	ret z			;b0ad
	ld a,(0dd0ch)		;b0ae   ; 0xDD0C si hay FM
	or a			;b0b1
	ret nz			;b0b2
	ld a,0ffh		;b0b3
	ld (0dd0ch),a		;b0b5   ; 0xDD0C si hay FM
	ld a,(0b11ch)		;b0b8   ; 0xB11C el FM en un cartucho: en que ranura
	ld e,001h		;b0bb   ; el bit que lo enciende
	ld hl,07ff6h		;b0bd
	jp 00014h		;b0c0   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribir en otra ranura
mira_ranura:		; ¿Tiene las letras "OPLL"?
	push bc			;b0c3
	push de			;b0c4
	ld c,a			;b0c5
	ld hl,0401ch		;b0c6   ; donde lleva su nombre
	ld de,0b0e5h		;b0c9   ; 0xB0E5 "OPLL"
	ld b,004h		;b0cc   ; cuatro letras
mira_letra:		; Una letra
	push bc			;b0ce
	push de			;b0cf
	ld a,c			;b0d0   ; una letra de la otra ranura
	call 0000ch		;b0d1   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: leer de otra ranura
	inc hl			;b0d4
	pop de			;b0d5
	ex de,hl			;b0d6
	cp (hl)			;b0d7   ; ¿es la que se espera?
	ex de,hl			;b0d8
	inc de			;b0d9
	pop bc			;b0da
	jr nz,mira_ranura_fin		;b0db   ; mira_ranura_fin: Recoge y vuelve
	djnz mira_letra		;b0dd   ; mira_letra: Una letra
	call mira_dentro		;b0df   ; mira_dentro: ¿Y "APRL", el de dentro del ordenador?
mira_ranura_fin:		; Recoge y vuelve
	pop de			;b0e2
	pop bc			;b0e3
	ret			;b0e4

; ----------------------------------------------------------------------
; DATOS letras_opll: "OPLL"
;   0xb0e5..0xb0e9  (4 bytes)
DATA_letras_opll:
	defb 04fh,050h,04ch,04ch	; b0e5

; ======================================================================
; CODIGO 0xb0e9..0xb118  (47 bytes)
; ======================================================================


mira_dentro:		; ¿Y "APRL", el de dentro del ordenador?
	ld a,c			;b0e9
	push bc			;b0ea
	ld hl,04018h		;b0eb
	call 0000ch		;b0ee   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: leer de otra ranura
	cp 041h		;b0f1   ; "A"
	jp z,mira_dentro_letras		;b0f3   ; mira_dentro_letras: Las otras tres letras
	pop bc			;b0f6
mira_cartucho:		; Es un cartucho
	ld a,c			;b0f7
	ld (0b11ch),a		;b0f8   ; 0xB11C el FM en un cartucho: en que ranura
	ret			;b0fb
mira_dentro_letras:		; Las otras tres letras
	pop bc			;b0fc
	ld de,0b118h		;b0fd   ; "PRL"
	ld b,003h		;b100
mira_dentro_letra:		; Una
	push bc			;b102
	push de			;b103
	ld a,c			;b104
	inc hl			;b105
	call 0000ch		;b106   ; BIOS RDSLT - Reads the value of an address in another slot | otra letra
	pop de			;b109
	ex de,hl			;b10a
	cp (hl)			;b10b
	ex de,hl			;b10c
	inc de			;b10d
	pop bc			;b10e
	jr nz,mira_cartucho		;b10f   ; mira_cartucho: Es un cartucho
	djnz mira_dentro_letra		;b111   ; mira_dentro_letra: Una
	ld a,c			;b113
	ld (0b11bh),a		;b114   ; 0xB11B el FM de dentro del ordenador: en que ranura
	ret			;b117

; ----------------------------------------------------------------------
; DATOS letras_prl: "PRL"
;   0xb118..0xb11b  (3 bytes)
DATA_letras_prl:
	defb 050h,052h,04ch	; b118

; ----------------------------------------------------------------------
; DATOS ranuras_fm: Donde se ha encontrado el FM
;   0xb11b..0xb11d  (2 bytes)
DATA_ranuras_fm:
	defb 000h,000h	; b11b

; ----------------------------------------------------------------------
; DATOS partituras: Las seis partituras, que se mandan a la VRAM
;   0xb11d..0xc37e  (4705 bytes)
DATA_partituras:
	defb 000h,021h,000h,085h,000h,0fah,000h,06fh,001h,0e4h,001h,0feh,001h,049h,002h,0a6h	; b11d  .!.....o.....I..
	defb 002h,0a6h,002h,0a6h,002h,0adh,002h,0a7h,002h,0b5h,002h,00ch,0b0h,001h,005h,001h	; b12d  ................
	defb 001h,0f0h,000h,0e0h,083h,080h,0e5h,017h,0d4h,005h,015h,029h,02ch,03ah,010h,0e5h	; b13d  ...........),:..
	defb 017h,0d5h,084h,015h,0f0h,000h,0fch,03ch,000h,0fbh,034h,000h,0f0h,000h,00ah,01ah	; b14d  .......<..4.....
	defb 01ah,01ah,019h,01ah,00ch,019h,005h,015h,0e4h,021h,0e3h,02ah,021h,013h,013h,035h	; b15d  .........!.*!..5
	defb 010h,015h,00ah,01ch,0e4h,011h,0e3h,01ch,01ah,015h,003h,016h,02ah,01ch,01ah,005h	; b16d  ............*...
	defb 016h,015h,013h,011h,0e3h,01ch,03ah,0e4h,0c0h,025h,00ah,01ch,0e4h,011h,0e3h,01ch	; b17d  ......:..%......
	defb 01ah,046h,045h,003h,016h,02ah,01ch,01ah,005h,016h,015h,013h,011h,0e3h,01ch,03ah	; b18d  .FE..*.........:
	defb 010h,0cfh,0e4h,015h,0feh,0f0h,000h,0e5h,027h,0d4h,087h,010h,015h,015h,015h,010h	; b19d  ........'.......
	defb 015h,015h,015h,010h,015h,015h,015h,025h,020h,0f0h,000h,010h,015h,015h,015h,010h	; b1ad  .......% .......
	defb 015h,015h,015h,010h,015h,015h,015h,010h,015h,015h,015h,010h,015h,015h,015h,010h	; b1bd  ................
	defb 016h,016h,016h,010h,015h,015h,015h,010h,015h,015h,015h,010h,015h,015h,015h,010h	; b1cd  ................
	defb 015h,015h,015h,010h,016h,016h,016h,010h,016h,016h,016h,010h,015h,015h,015h,010h	; b1dd  ................
	defb 015h,015h,015h,010h,015h,015h,015h,025h,020h,010h,015h,015h,015h,010h,015h,015h	; b1ed  .......% .......
	defb 015h,010h,016h,016h,016h,010h,016h,016h,016h,010h,015h,015h,015h,010h,015h,015h	; b1fd  ................
	defb 015h,010h,015h,015h,015h,025h,020h,0fbh,099h,000h,0f0h,000h,0e5h,027h,0d4h,087h	; b20d  .....% ......'..
	defb 010h,011h,011h,011h,010h,013h,013h,013h,010h,011h,011h,011h,021h,020h,0f0h,000h	; b21d  ............! ..
	defb 010h,011h,011h,011h,010h,011h,011h,011h,010h,013h,013h,013h,010h,013h,013h,013h	; b22d  ................
	defb 010h,011h,011h,011h,010h,011h,011h,011h,010h,013h,013h,013h,010h,013h,013h,013h	; b23d  ................
	defb 010h,011h,011h,011h,010h,011h,011h,011h,010h,013h,013h,013h,010h,013h,013h,013h	; b24d  ................
	defb 010h,011h,011h,011h,010h,013h,013h,013h,010h,011h,011h,011h,021h,020h,010h,011h	; b25d  ............! ..
	defb 011h,011h,010h,011h,011h,011h,010h,013h,013h,013h,010h,013h,013h,013h,010h,011h	; b26d  ................
	defb 011h,011h,010h,013h,013h,013h,010h,011h,011h,011h,021h,020h,0fbh,00eh,001h,0f0h	; b27d  ..........! ....
	defb 000h,0e5h,027h,0d3h,087h,010h,01ah,01ah,01ah,010h,019h,019h,019h,010h,01ah,01ah	; b28d  ..'.............
	defb 01ah,02ah,020h,0f0h,000h,010h,01ah,01ah,01ah,010h,01ah,01ah,01ah,010h,019h,019h	; b29d  .* .............
	defb 019h,010h,019h,019h,019h,010h,01ah,01ah,01ah,010h,01ah,01ah,01ah,010h,019h,019h	; b2ad  ................
	defb 019h,010h,019h,019h,019h,010h,01ah,01ah,01ah,010h,01ah,01ah,01ah,010h,01ah,01ah	; b2bd  ................
	defb 01ah,010h,01ah,01ah,01ah,010h,01ah,01ah,01ah,010h,019h,019h,019h,010h,01ah,01ah	; b2cd  ................
	defb 01ah,02ah,020h,010h,01ah,01ah,01ah,010h,01ah,01ah,01ah,010h,01ah,01ah,01ah,010h	; b2dd  .* .............
	defb 01ah,01ah,01ah,010h,01ah,01ah,01ah,010h,019h,019h,019h,010h,01ah,01ah,01ah,02ah	; b2ed  ...............*
	defb 020h,0fbh,083h,001h,0f0h,000h,0e5h,01fh,083h,050h,0d5h,005h,015h,029h,02ch,03ah	; b2fd   ........P...),:
	defb 010h,0e5h,01fh,0d5h,050h,015h,0f0h,000h,0fch,03ch,000h,0fbh,0f6h,001h,0f0h,000h	; b30d  ....P....<......
	defb 08dh,0e5h,017h,0d2h,00ah,01ah,005h,015h,00ah,01ah,01ah,015h,016h,019h,0f0h,000h	; b31d  ................
	defb 00ah,01ah,00ah,01ah,005h,015h,005h,015h,00ah,01ah,006h,016h,005h,015h,015h,015h	; b32d  ................
	defb 016h,019h,00ah,01ah,00ah,01ah,003h,013h,003h,013h,00ah,01ah,005h,015h,00ah,01ah	; b33d  ................
	defb 01ah,015h,016h,019h,00ah,01ah,00ah,01ah,003h,013h,003h,013h,00ah,01ah,005h,015h	; b34d  ................
	defb 00ah,01ah,01ah,01ah,016h,019h,0fbh,00eh,002h,0f0h,000h,0cfh,001h,0ceh,005h,0c1h	; b35d  ................
	defb 0cdh,000h,0d1h,003h,010h,001h,009h,001h,010h,001h,009h,001h,010h,001h,009h,001h	; b36d  ................
	defb 012h,009h,009h,009h,0f0h,000h,0d1h,002h,0fch,08fh,002h,0fch,095h,002h,013h,001h	; b37d  ................
	defb 009h,001h,0fch,08fh,002h,0fch,095h,002h,0d1h,000h,013h,001h,009h,001h,0fch,08fh	; b38d  ................
	defb 002h,0fch,09bh,002h,010h,001h,009h,001h,012h,009h,009h,001h,0fbh,064h,002h,0f0h	; b39d  .............d..
	defb 000h,011h,001h,009h,001h,0f0h,000h,011h,001h,009h,001h,0f0h,000h,011h,001h,009h	; b3ad  ................
	defb 001h,011h,001h,009h,001h,0feh,0ffh,012h,006h,00ch,024h,003h,002h,001h,010h,00eh	; b3bd  ..........$.....
	defb 007h,0cah,0e6h,044h,080h,000h,021h,000h,064h,000h,09ch,000h,0f8h,000h,04bh,001h	; b3cd  ...D..!.d.....K.
	defb 09dh,001h,016h,004h,0aah,002h,0b5h,002h,0f1h,002h,04bh,004h,035h,004h,09bh,004h	; b3dd  ..........K.5...
	defb 00ch,0b0h,001h,005h,001h,001h,0f0h,000h,0e0h,09bh,087h,0e5h,017h,0d4h,0f0h,000h	; b3ed  ................
	defb 0d8h,018h,0e4h,013h,013h,0e3h,018h,0e4h,013h,013h,0e3h,018h,0e4h,013h,0e3h,018h	; b3fd  ................
	defb 0e4h,013h,013h,023h,030h,0e3h,0dch,0fch,0ddh,001h,016h,01ch,03ah,0e3h,03ch,0e4h	; b40d  ...#0.......:.<.
	defb 033h,03ah,01ah,028h,01ah,028h,01ah,018h,01ah,058h,0fch,0ddh,001h,01ch,0e4h,011h	; b41d  3:.(.(...X......
	defb 033h,013h,015h,036h,037h,0e3h,0fbh,029h,000h,0f0h,000h,087h,0e5h,01fh,0d4h,0e1h	; b42d  3..67..)........
	defb 000h,0fch,087h,002h,0e5h,037h,0e1h,001h,0fch,0f8h,001h,0e4h,061h,0e7h,0e3h,06ch	; b43d  .....7......a..l
	defb 0e7h,06ah,0e7h,066h,0dch,087h,0d4h,0e5h,01fh,0e1h,000h,0fch,09fh,002h,0e5h,037h	; b44d  .j.f...........7
	defb 0e1h,001h,0fch,0f8h,001h,0e4h,061h,0e7h,0e3h,06ch,0e7h,07ah,0e7h,039h,0fbh,064h	; b45d  ......a..l.z.9.d
	defb 000h,0f0h,000h,090h,0e5h,00fh,0e2h,001h,000h,0bah,000h,02dh,082h,0d3h,013h,0c1h	; b46d  ...........-....
	defb 011h,011h,0ceh,013h,0c1h,011h,011h,0ceh,013h,0c1h,011h,0ceh,013h,0c1h,011h,011h	; b47d  ................
	defb 011h,003h,003h,013h,001h,001h,011h,0e2h,000h,0e1h,003h,0e5h,047h,000h,0fch,0f8h	; b48d  ............G...
	defb 001h,0e4h,061h,0e7h,0e3h,06ch,0e7h,06ah,0e7h,0f0h,001h,006h,0d9h,087h,0e5h,027h	; b49d  ..a..l.j.......'
	defb 0d4h,026h,035h,026h,035h,026h,025h,026h,043h,0e5h,047h,050h,0fch,0f8h,001h,0e4h	; b4ad  .&5&5&%&C.GP....
	defb 061h,0e7h,0e3h,06ch,0e7h,07ah,0e7h,0f0h,002h,009h,0fbh,09ch,000h,0f0h,000h,082h	; b4bd  a..l.z..........
	defb 0e5h,02fh,0d8h,0d4h,013h,0e3h,018h,018h,0e4h,013h,0e3h,018h,018h,0e4h,013h,0e3h	; b4cd  ./..............
	defb 018h,0e4h,013h,0e3h,018h,018h,0dch,038h,0d8h,0e4h,016h,015h,013h,0fch,010h,002h	; b4dd  .......8........
	defb 010h,0dch,036h,0d8h,016h,010h,0e3h,0dch,03ch,0e4h,0d8h,013h,010h,0dch,031h,0d8h	; b4ed  ..6.....<.....1.
	defb 011h,010h,0dch,032h,0d8h,012h,010h,0dch,033h,0d8h,013h,010h,0dch,033h,0d8h,013h	; b4fd  ...2....3....3..
	defb 0fch,010h,002h,010h,0dch,036h,0d8h,016h,010h,0dch,037h,0d8h,013h,0fbh,0f8h,000h	; b50d  .....6....7.....
	defb 0f0h,000h,082h,0e5h,02fh,0d8h,0d4h,012h,0e3h,017h,017h,0e4h,012h,0e3h,017h,017h	; b51d  ..../...........
	defb 0e4h,012h,0e3h,017h,0e4h,012h,0e3h,017h,017h,0dch,037h,0d8h,017h,01ah,01ch,0fch	; b52d  ..........7.....
	defb 03ah,002h,010h,0dch,03ah,0d8h,01ah,010h,0dch,038h,0d8h,01ch,010h,0dch,038h,0d8h	; b53d  :...:....8....8.
	defb 018h,010h,0dch,03ah,0d8h,01ah,010h,0dch,03ah,0d8h,01ah,010h,0dch,03ch,0d8h,01ch	; b54d  ...:....:....<..
	defb 0fch,03ah,002h,0e4h,010h,0dch,033h,0d8h,013h,010h,0dch,033h,0d8h,0e3h,019h,0fbh	; b55d  .:....3....3....
	defb 04bh,001h,0f0h,000h,08dh,0e5h,01fh,0d8h,0d2h,013h,0e3h,018h,018h,0e4h,013h,0e3h	; b56d  K...............
	defb 018h,018h,0e4h,013h,0e3h,018h,0e4h,013h,0e3h,018h,018h,038h,018h,01ah,01ch,0e4h	; b57d  ...........8....
	defb 0fch,062h,002h,0e3h,038h,0e4h,033h,0e3h,038h,0e4h,033h,031h,031h,032h,032h,033h	; b58d  .b..8.3.8.311223
	defb 0e3h,03ah,038h,03ch,0e4h,0fch,062h,002h,038h,0e3h,03ch,0e4h,033h,0e3h,039h,0fbh	; b59d  .:8<..b.8.<.3.9.
	defb 09dh,001h,0f0h,000h,038h,015h,018h,03ah,015h,01ah,03ch,01ch,0e4h,011h,033h,0e3h	; b5ad  ....8..:..<...3.
	defb 03ch,02ah,058h,01ah,018h,01ah,028h,030h,03ah,016h,01ah,03ch,0feh,0f0h,000h,08fh	; b5bd  <*X...(0:..<....
	defb 0f0h,000h,0d4h,0d9h,068h,0e7h,06ah,0e7h,06ch,0e7h,06ah,0e4h,061h,0e7h,0e3h,06ch	; b5cd  ....h.j.l.j.a..l
	defb 0e7h,06ah,0e7h,06ch,0feh,0f0h,000h,010h,0dch,031h,0d8h,011h,010h,0dch,031h,0d8h	; b5dd  .j.l.....1....1.
	defb 011h,010h,0dch,031h,0d8h,011h,010h,0dch,031h,0d8h,012h,0f5h,00ch,0f0h,000h,010h	; b5ed  ...1....1.......
	defb 0dch,033h,0d8h,013h,010h,0dch,0e3h,03ch,0d8h,01ch,0e4h,0f6h,028h,002h,0feh,0f0h	; b5fd  .3.....<....(...
	defb 000h,010h,0dch,038h,0d8h,018h,010h,0dch,038h,0d8h,018h,010h,0dch,038h,0d8h,018h	; b60d  ...8....8....8..
	defb 010h,0dch,038h,0d8h,01ah,0f5h,00ch,0f0h,000h,010h,0dch,03ah,0d8h,01ah,010h,0dch	; b61d  ..8........:....
	defb 038h,0d8h,018h,0f6h,052h,002h,0feh,0f0h,000h,031h,0e3h,038h,0e4h,031h,0e3h,038h	; b62d  8...R....1.8.1.8
	defb 0e4h,031h,0e3h,038h,0e4h,031h,032h,033h,0e3h,03ah,038h,038h,0e4h,033h,0e3h,03ah	; b63d  .1.8.123.:88.3.:
	defb 038h,0e4h,033h,0e3h,038h,0e4h,033h,0e3h,038h,0e4h,033h,0feh,0f0h,000h,0d8h,019h	; b64d  8.3.8.3.8.3.....
	defb 0e4h,014h,014h,0e3h,019h,0e4h,014h,014h,0e3h,019h,0e4h,014h,0e3h,019h,0e4h,014h	; b65d  ................
	defb 014h,024h,030h,0feh,0f0h,000h,016h,025h,016h,025h,016h,015h,016h,053h,0feh,0f0h	; b66d  .$0....%.%...S..
	defb 000h,0e0h,09bh,080h,0e5h,01fh,0d3h,0fbh,029h,000h,0f0h,000h,080h,0e5h,01fh,0d3h	; b67d  ........).......
	defb 0e1h,000h,0fch,087h,002h,0e5h,02fh,081h,0d4h,0e1h,00fh,0fch,0fbh,001h,0e4h,061h	; b68d  ....../........a
	defb 0e7h,0e3h,06ch,0e7h,06ah,0e7h,066h,0dch,080h,0d3h,0e5h,01fh,0e1h,000h,0fch,09fh	; b69d  ..l.j.f.........
	defb 002h,0e5h,02fh,081h,0d4h,0e1h,00fh,0fch,0fbh,001h,0e4h,061h,0e7h,0e3h,06ch,0e7h	; b6ad  ../........a..l.
	defb 07ah,0e7h,039h,0fbh,0b5h,002h,0f0h,000h,0e1h,008h,083h,0e5h,00fh,0f0h,002h,0d9h	; b6bd  z.9.............
	defb 0d2h,023h,0e3h,028h,028h,0e4h,023h,0e3h,028h,028h,0e4h,023h,0e3h,028h,0e4h,023h	; b6cd  .#.((.#.((.#.(.#
	defb 0e3h,028h,028h,028h,0e7h,0dbh,048h,048h,0d9h,028h,0dbh,04ah,04ah,0d9h,02ch,0e4h	; b6dd  .(((..HH.(.JJ.,.
	defb 0fch,08dh,003h,0dbh,082h,0e3h,028h,0ddh,083h,028h,0e4h,0dbh,082h,023h,0ddh,083h	; b6ed  ......(..(...#..
	defb 023h,0e3h,0dbh,082h,028h,0ddh,083h,028h,0e4h,0dbh,082h,023h,0ddh,083h,023h,0dbh	; b6fd  #...(..(...#..#.
	defb 082h,021h,0ddh,083h,021h,0dbh,082h,021h,0ddh,083h,021h,0dbh,082h,022h,0ddh,083h	; b70d  .!..!..!..!.."..
	defb 022h,0dbh,082h,022h,0ddh,083h,022h,0dbh,082h,023h,0ddh,083h,023h,0e3h,0dbh,082h	; b71d  "..".."..#..#...
	defb 02ah,0ddh,083h,02ah,0dbh,082h,028h,0ddh,083h,028h,0dbh,082h,02ch,0ddh,083h,02ch	; b72d  *..*..(..(..,..,
	defb 0e4h,0fch,08dh,003h,0dbh,082h,028h,0ddh,083h,028h,0e3h,0dbh,082h,02ch,0ddh,083h	; b73d  ......(..(...,..
	defb 02ch,0e4h,0dbh,082h,023h,0ddh,083h,023h,0e3h,0dbh,082h,029h,0ddh,083h,029h,0fbh	; b74d  ,...#..#...)..).
	defb 0f1h,002h,0f0h,002h,0dbh,082h,021h,0ddh,083h,021h,0e3h,0dbh,082h,028h,0ddh,083h	; b75d  ......!..!...(..
	defb 028h,0e4h,0dbh,082h,021h,0ddh,083h,021h,0e3h,0dbh,082h,028h,0ddh,083h,028h,0e4h	; b76d  (...!..!...(..(.
	defb 0dbh,082h,021h,0ddh,083h,021h,0e3h,0dbh,082h,028h,0ddh,083h,028h,0e4h,0dbh,082h	; b77d  ..!..!...(..(...
	defb 021h,0ddh,083h,021h,0dbh,082h,022h,0ddh,083h,022h,0dbh,082h,023h,0ddh,083h,023h	; b78d  !..!..".."..#..#
	defb 0e3h,0dbh,082h,02ah,0ddh,083h,02ah,0dbh,082h,028h,0ddh,083h,028h,0dbh,082h,028h	; b79d  ...*..*..(..(..(
	defb 0ddh,083h,028h,0e4h,0dbh,082h,023h,0ddh,083h,023h,0e3h,0dbh,082h,02ah,0ddh,083h	; b7ad  ..(...#..#...*..
	defb 02ah,0dbh,082h,028h,0ddh,083h,028h,0e4h,0dbh,082h,023h,0ddh,083h,023h,0dbh,082h	; b7bd  *..(..(...#..#..
	defb 0e3h,028h,0ddh,083h,028h,0e4h,0dbh,082h,023h,0ddh,083h,023h,0dbh,082h,0e3h,028h	; b7cd  .(..(...#..#...(
	defb 0ddh,083h,028h,0dbh,082h,0e4h,023h,0ddh,083h,023h,0feh,0f0h,000h,0c1h,0cdh,002h	; b7dd  ..(...#..#......
	defb 0d0h,002h,0cfh,004h,0ceh,007h,0f0h,000h,020h,030h,020h,030h,0f5h,070h,0f0h,000h	; b7ed  ........ 0 0.p..
	defb 011h,00dh,011h,00dh,0f6h,029h,004h,0fbh,021h,004h,003h,006h,012h,00ch,001h,01eh	; b7fd  .....)..!.......
	defb 018h,024h,015h,001h,006h,012h,01eh,003h,018h,024h,009h,004h,006h,001h,003h,002h	; b80d  .$.......$......
	defb 022h,024h,08fh,045h,0f0h,050h,005h,005h,001h,010h,00eh,007h,0cah,0e6h,044h,080h	; b81d  "$.E.P........D.
	defb 000h,002h,002h,004h,004h,081h,000h,003h,011h,002h,003h,05fh,021h,00fh,038h,000h	; b82d  ..........._!.8.
	defb 000h,002h,002h,004h,004h,081h,000h,002h,00fh,004h,003h,05fh,021h,00fh,038h,000h	; b83d  ..........._!.8.
	defb 000h,002h,002h,004h,004h,081h,001h,001h,0d0h,001h,007h,099h,001h,0fdh,038h,000h	; b84d  ..............8.
	defb 000h,002h,002h,004h,004h,081h,001h,001h,0d0h,001h,007h,099h,001h,0ffh,038h,000h	; b85d  ..............8.
	defb 0ffh,01bh,000h,028h,000h,0a3h,000h,0f2h,000h,03dh,001h,031h,000h,000h,000h,08fh	; b86d  ...(.....=.1....
	defb 001h,0bdh,001h,0f5h,001h,00fh,002h,000h,002h,017h,002h,0f0h,000h,0e0h,07dh,0e5h	; b87d  ..............}.
	defb 047h,0e1h,0ffh,082h,0d8h,0fbh,03ah,000h,0f0h,000h,0e5h,03fh,082h,0d8h,0fbh,03ah	; b88d  G.....:....?...:
	defb 000h,0f0h,000h,0e5h,037h,087h,0d8h,010h,0e1h,001h,0f0h,000h,0d4h,02ch,02ch,0c1h	; b89d  ....7........,,.
	defb 02ch,02ch,0c1h,02ch,02ch,0c1h,02ch,02ch,0c1h,02ch,02ch,0c1h,02ch,02ch,03ch,03ch	; b8ad  ,,.,,.,,.,,.,,<<
	defb 0c1h,0f0h,000h,0dch,055h,027h,058h,025h,028h,028h,027h,025h,037h,0e3h,06ch,000h	; b8bd  ....U'X%(('%7.l.
	defb 0e4h,057h,028h,05ah,027h,02ah,02ah,028h,027h,075h,000h,0f5h,008h,0f0h,000h,0c1h	; b8cd  .W(Z'**('u......
	defb 0d8h,0d4h,03ch,0e4h,035h,033h,025h,023h,0dch,0ceh,021h,021h,0e3h,02ch,02ah,0d8h	; b8dd  ..<.53%#..!!.,*.
	defb 0c1h,03ch,035h,0dch,0ceh,020h,0e4h,031h,0e3h,00ah,000h,05ch,008h,000h,027h,0e3h	; b8ed  .<5.. .1...\..'.
	defb 02ch,0e4h,028h,027h,035h,0e7h,0ceh,025h,0e7h,0ceh,005h,0c3h,000h,0f6h,06dh,000h	; b8fd  ,.('5..%......m.
	defb 0fbh,051h,000h,0f0h,000h,0e5h,04fh,082h,0d3h,0d9h,0f0h,001h,00ch,0c3h,00ah,0c3h	; b90d  .Q....O.........
	defb 008h,0c3h,017h,01ch,0f0h,001h,0d4h,0f5h,00ch,0f0h,001h,020h,025h,025h,025h,0f6h	; b91d  ........... %%%.
	defb 0b9h,000h,0f5h,010h,0f0h,001h,020h,024h,024h,024h,0f6h,0c4h,000h,020h,025h,015h	; b92d  ...... $$$... %.
	defb 0f5h,009h,0f0h,001h,0f5h,010h,0f0h,001h,015h,015h,0f6h,0d6h,000h,020h,025h,025h	; b93d  ............. %%
	defb 025h,020h,025h,025h,025h,020h,024h,024h,024h,020h,025h,015h,0f6h,0d2h,040h,0fbh	; b94d  % %%% $$$ %...@.
	defb 0b4h,000h,0f0h,000h,0e5h,04fh,082h,0d3h,0e1h,0ffh,0d9h,0f0h,001h,00ch,0c3h,00ah	; b95d  .....O..........
	defb 0c3h,008h,0c3h,017h,01ch,0e1h,000h,0f0h,001h,0d3h,0f5h,01ch,0f0h,001h,020h,02ch	; b96d  .............. ,
	defb 02ch,02ch,0f6h,00ch,001h,020h,02ch,01ch,0f5h,009h,0f0h,001h,0d4h,013h,013h,013h	; b97d  ,,... ,.........
	defb 013h,011h,011h,0e3h,01ch,01ch,0e4h,020h,021h,021h,021h,0e3h,020h,02ch,02ch,02ch	; b98d  ....... !!!. ,,,
	defb 020h,02ch,02ch,02ch,020h,02ch,01ch,0f6h,01ah,041h,0fbh,007h,001h,0f0h,000h,0e5h	; b99d   ,,, ,...A......
	defb 04fh,082h,0d3h,0e1h,001h,0d9h,0f0h,001h,00ch,0c3h,00ah,0c3h,008h,0c3h,017h,01ch	; b9ad  O...............
	defb 0e1h,000h,0f0h,001h,0d3h,0f5h,00ch,0f0h,001h,020h,028h,028h,028h,0f6h,057h,001h	; b9bd  ......... (((.W.
	defb 0f5h,010h,0f0h,001h,020h,02ah,02ah,02ah,0f6h,062h,001h,020h,028h,018h,0f5h,009h	; b9cd  .... ***.b. (...
	defb 0f0h,001h,019h,019h,019h,019h,01ah,01ah,018h,018h,020h,02ah,02ah,02ah,020h,028h	; b9dd  .......... *** (
	defb 028h,028h,020h,02ah,02ah,02ah,020h,028h,018h,0f6h,070h,041h,0fbh,052h,001h,0f0h	; b9ed  (( *** (..pA.R..
	defb 000h,0f0h,001h,030h,0e5h,01fh,082h,0d3h,0dch,0f0h,001h,050h,0f5h,010h,0f0h,001h	; b9fd  ...0.......P....
	defb 020h,027h,027h,027h,0f6h,09eh,001h,000h,0f5h,008h,0f0h,001h,01ch,01ch,01ch,01ch	; ba0d   '''............
	defb 060h,060h,020h,027h,027h,027h,000h,0f6h,0aah,001h,0fbh,099h,001h,0f0h,000h,088h	; ba1d  `` '''..........
	defb 0e5h,007h,0d2h,0f0h,000h,0f0h,001h,060h,060h,0f0h,001h,015h,010h,015h,010h,015h	; ba2d  .......``.......
	defb 010h,01ch,010h,01ch,010h,01ch,010h,01ch,010h,015h,015h,0f5h,008h,0f0h,001h,015h	; ba3d  ................
	defb 015h,015h,015h,01ah,01ah,015h,015h,01ah,010h,015h,010h,01ah,010h,015h,015h,0f6h	; ba4d  ................
	defb 0ddh,001h,0fbh,0c9h,001h,0f0h,000h,088h,0e5h,007h,0d2h,0e1h,002h,0fbh,0c3h,001h	; ba5d  ................
	defb 003h,002h,006h,00ch,001h,012h,009h,015h,018h,00ch,006h,060h,002h,048h,030h,001h	; ba6d  ...........`.H0.
	defb 010h,00eh,007h,0cah,0e6h,044h,080h,000h,021h,000h,07fh,000h,0c1h,000h,002h,001h	; ba7d  .....D..!.......
	defb 043h,001h,070h,001h,099h,001h,0d9h,001h,0d9h,001h,0d9h,001h,0e1h,001h,0dah,001h	; ba8d  C.p.............
	defb 0e9h,001h,00ch,0b0h,001h,005h,001h,001h,0f0h,000h,0e0h,07bh,082h,0e5h,00fh,0d8h	; ba9d  ...........{....
	defb 0d4h,015h,015h,0e3h,01ch,01ch,0e4h,015h,013h,011h,0e3h,01ch,0e4h,015h,010h,0e3h	; baad  ................
	defb 0dah,03ch,0d8h,015h,010h,0e5h,007h,0d4h,085h,015h,018h,0f0h,000h,0fch,04ch,000h	; babd  .<............L.
	defb 0fbh,044h,000h,0f0h,000h,01ch,01ch,01ch,01ah,01ch,01ch,01ch,01ah,01ch,01ah,048h	; bacd  .D.............H
	defb 01ch,01ah,03ch,01ah,018h,03ah,018h,017h,018h,017h,045h,015h,018h,01ch,01ch,01ch	; badd  ..<..:....E.....
	defb 01ah,01ch,01ch,01ch,01ah,01ch,01ah,048h,01ch,01ah,01ch,01ch,01ah,018h,03ah,03ch	; baed  .......H......:<
	defb 0e4h,055h,0e3h,015h,018h,0feh,0f0h,000h,0d4h,082h,0e5h,01fh,0dah,010h,015h,010h	; bafd  .U..............
	defb 015h,010h,015h,010h,015h,015h,010h,034h,015h,030h,010h,0f0h,000h,0fch,09fh,000h	; bb0d  .......4.0......
	defb 0fch,09fh,000h,0fbh,094h,000h,0f0h,000h,010h,015h,010h,015h,010h,015h,010h,015h	; bb1d  ................
	defb 010h,015h,010h,015h,010h,015h,010h,015h,010h,015h,010h,015h,010h,014h,010h,014h	; bb2d  ................
	defb 010h,015h,010h,015h,015h,030h,010h,0feh,0f0h,000h,0d3h,082h,0e5h,01fh,010h,01ch	; bb3d  .....0..........
	defb 010h,01ch,010h,01ch,010h,01ch,01ch,010h,03ch,01ch,030h,010h,0f0h,000h,0fch,0e0h	; bb4d  ........<.0.....
	defb 000h,0fch,0e0h,000h,0fbh,0d5h,000h,0f0h,000h,010h,01ch,010h,01ch,010h,01ch,010h	; bb5d  ................
	defb 01ch,010h,01ch,010h,01ch,010h,01ch,010h,01ch,010h,01ch,010h,01ch,010h,01ch,010h	; bb6d  ................
	defb 01ch,010h,01ch,010h,01ch,01ch,030h,010h,0feh,0f0h,000h,0d3h,082h,0e5h,01fh,010h	; bb7d  ......0.........
	defb 018h,010h,018h,010h,018h,010h,018h,018h,010h,03ah,018h,030h,010h,0f0h,000h,0fch	; bb8d  .........:.0....
	defb 021h,001h,0fch,021h,001h,0fbh,016h,001h,0f0h,000h,010h,018h,010h,018h,010h,018h	; bb9d  !..!............
	defb 010h,018h,010h,018h,010h,018h,010h,018h,010h,018h,010h,018h,010h,018h,010h,01ah	; bbad  ................
	defb 010h,01ah,010h,018h,010h,018h,018h,030h,010h,0feh,0f0h,000h,0d2h,0e5h,00fh,08dh	; bbbd  .......0........
	defb 035h,03ch,035h,03ch,015h,010h,03ch,035h,030h,0f0h,000h,0fch,05dh,001h,0fch,05dh	; bbcd  5<5<..<50...]..]
	defb 001h,0fbh,052h,001h,0f0h,000h,035h,03ch,035h,03ch,035h,03ch,035h,03ch,035h,03ch	; bbdd  ..R...5<5<5<5<5<
	defb 037h,03ch,035h,03ch,035h,030h,0feh,0f0h,000h,082h,0e5h,01fh,0e1h,002h,060h,0d5h	; bbed  7<5<50........`.
	defb 015h,015h,0e3h,01ch,01ch,0e4h,015h,013h,011h,0e3h,01ch,0e4h,015h,010h,0e3h,03ch	; bbfd  ...............<
	defb 015h,010h,0e5h,00fh,0d4h,083h,015h,018h,0f0h,000h,0fch,04ch,000h,0fbh,091h,001h	; bc0d  ...........L....
	defb 0f0h,000h,0cdh,001h,0ceh,001h,0cfh,001h,0d1h,002h,0c3h,0fch,0b8h,001h,0f0h,000h	; bc1d  ................
	defb 0fch,0b8h,001h,0fch,0b8h,001h,0fch,0ceh,001h,0fch,0c3h,001h,0fbh,0a7h,001h,0f0h	; bc2d  ................
	defb 000h,010h,008h,010h,008h,010h,008h,019h,000h,0feh,0f0h,000h,010h,008h,010h,008h	; bc3d  ................
	defb 010h,008h,03ah,018h,0feh,0f0h,000h,010h,008h,010h,008h,010h,008h,010h,008h,0feh	; bc4d  ..:.............
	defb 0ffh,003h,006h,001h,00ch,018h,024h,002h,001h,010h,00eh,007h,0cah,0e6h,044h,080h	; bc5d  ......$.......D.
	defb 000h,021h,000h,0bfh,000h,03fh,001h,0bfh,001h,03fh,002h,056h,002h,0f0h,002h,064h	; bc6d  .!...?...?.V...d
	defb 003h,064h,003h,064h,003h,06fh,003h,065h,003h,077h,003h,00ch,0b0h,001h,005h,001h	; bc7d  .d.d.o.e.w......
	defb 001h,0f0h,000h,0e0h,07bh,082h,0e5h,017h,0d4h,001h,003h,011h,01bh,01ah,018h,016h	; bc8d  ....{...........
	defb 0e4h,001h,0e3h,00ah,016h,000h,0e5h,017h,086h,0d4h,001h,0f0h,000h,0fch,043h,000h	; bc9d  ..............C.
	defb 0fbh,03bh,000h,0f0h,000h,026h,036h,006h,001h,026h,036h,006h,001h,006h,00ah,008h	; bcad  .;...&6..&6.....
	defb 006h,0e4h,041h,001h,023h,0e3h,03bh,00bh,0e4h,003h,021h,0e3h,03ah,00ah,00ah,02bh	; bcbd  ..A.#.;...!.:..+
	defb 035h,005h,005h,0e4h,041h,001h,023h,0e3h,03bh,00bh,0e4h,003h,021h,0e3h,03ah,00ah	; bccd  5...A.#.;...!.:.
	defb 00ah,02bh,035h,005h,005h,046h,000h,0e4h,0c1h,056h,0c1h,055h,0ceh,023h,0e3h,03bh	; bcdd  .+5..F...V.U.#.;
	defb 00bh,00bh,01bh,0e4h,005h,003h,021h,0e3h,03ah,00ah,00ah,01ah,001h,003h,021h,03bh	; bced  ......!.:.....!;
	defb 00bh,00bh,01bh,001h,003h,021h,03ah,00ah,00ah,04ah,000h,0e4h,0c1h,056h,055h,0ceh	; bcfd  .....!:..J...VU.
	defb 023h,0e3h,03bh,00bh,00bh,01bh,0e4h,005h,003h,021h,0e3h,03ah,00ah,00ah,01ah,001h	; bd0d  #.;......!.:....
	defb 003h,011h,01bh,01ah,018h,016h,0e4h,001h,0e3h,00ah,016h,000h,0ceh,001h,0feh,0f0h	; bd1d  ................
	defb 000h,087h,0e5h,027h,0d4h,010h,055h,050h,056h,056h,0f0h,000h,000h,006h,006h,006h	; bd2d  ...'..UPVV......
	defb 000h,006h,006h,006h,000h,006h,006h,006h,000h,006h,006h,006h,000h,006h,006h,006h	; bd3d  ................
	defb 000h,006h,006h,006h,000h,005h,005h,005h,000h,006h,006h,006h,000h,006h,006h,006h	; bd4d  ................
	defb 000h,006h,006h,006h,000h,005h,005h,005h,0d8h,056h,056h,058h,0deh,000h,006h,006h	; bd5d  .........VVX....
	defb 006h,0c0h,016h,010h,0cfh,000h,006h,006h,006h,0c0h,016h,010h,0cfh,000h,005h,005h	; bd6d  ................
	defb 005h,0c0h,015h,010h,0cfh,000h,006h,006h,006h,0d8h,056h,056h,058h,0deh,000h,006h	; bd7d  ..........VVX...
	defb 006h,006h,0c0h,016h,010h,0cfh,000h,006h,006h,006h,0c0h,016h,010h,0cfh,000h,005h	; bd8d  ................
	defb 005h,005h,000h,005h,005h,005h,000h,006h,006h,006h,016h,010h,0fbh,0cah,000h,0f0h	; bd9d  ................
	defb 000h,087h,0e5h,027h,0d4h,010h,051h,050h,051h,051h,0f0h,000h,000h,001h,001h,001h	; bdad  ...'..QPQQ......
	defb 000h,001h,001h,001h,000h,001h,001h,001h,000h,001h,001h,001h,000h,003h,003h,003h	; bdbd  ................
	defb 000h,003h,003h,003h,000h,001h,001h,001h,000h,001h,001h,001h,000h,003h,003h,003h	; bdcd  ................
	defb 000h,001h,001h,001h,000h,001h,001h,001h,0d8h,051h,051h,051h,0deh,000h,003h,003h	; bddd  .........QQQ....
	defb 003h,0c0h,013h,010h,0cfh,000h,001h,001h,001h,0c0h,011h,010h,0cfh,000h,001h,001h	; bded  ................
	defb 001h,0c0h,011h,010h,0cfh,000h,001h,001h,001h,0d8h,051h,051h,051h,0deh,000h,003h	; bdfd  ..........QQQ...
	defb 003h,003h,0c0h,013h,010h,0cfh,000h,001h,001h,001h,0c0h,011h,010h,0cfh,000h,001h	; be0d  ................
	defb 001h,001h,000h,001h,001h,001h,000h,001h,001h,001h,011h,010h,0fbh,04ah,001h,0f0h	; be1d  .............J..
	defb 000h,087h,0e5h,027h,0d3h,010h,05bh,050h,05ah,05ah,0f0h,000h,000h,00ah,00ah,00ah	; be2d  ...'..[PZZ......
	defb 000h,00ah,00ah,00ah,000h,00ah,00ah,00ah,000h,00ah,00ah,00ah,000h,00bh,00bh,00bh	; be3d  ................
	defb 000h,00ah,00ah,00ah,000h,00bh,00bh,00bh,000h,00ah,00ah,00ah,000h,00bh,00bh,00bh	; be4d  ................
	defb 000h,00ah,00ah,00ah,000h,00bh,00bh,00bh,0d8h,05ah,05ah,05bh,0deh,000h,00bh,00bh	; be5d  .........ZZ[....
	defb 00bh,0c0h,01bh,010h,0cfh,000h,00ah,00ah,00ah,0c0h,01ah,010h,0cfh,000h,00bh,00bh	; be6d  ................
	defb 00bh,0c0h,01bh,010h,0cfh,000h,00ah,00ah,00ah,0d8h,05ah,05ah,05bh,0deh,000h,00bh	; be7d  ..........ZZ[...
	defb 00bh,00bh,0c0h,01bh,010h,0cfh,000h,00ah,00ah,00ah,0c0h,01ah,010h,0cfh,000h,00bh	; be8d  ................
	defb 00bh,00bh,000h,00bh,00bh,00bh,000h,00ah,00ah,00ah,01ah,010h,0fbh,0cah,001h,0f0h	; be9d  ................
	defb 000h,010h,070h,050h,010h,000h,0f0h,001h,000h,0e5h,01fh,083h,0d5h,011h,0f0h,001h	; bead  ..pP............
	defb 0fch,043h,000h,0fbh,04eh,002h,0f0h,000h,0e5h,00fh,08dh,0d2h,010h,071h,056h,0dbh	; bebd  .C..N........qV.
	defb 0d1h,0e5h,01fh,006h,00ah,0e4h,0e5h,017h,001h,006h,0e3h,0e5h,00fh,0f0h,000h,0d1h	; becd  ................
	defb 006h,006h,006h,006h,006h,006h,003h,005h,006h,006h,006h,006h,006h,006h,008h,00ah	; bedd  ................
	defb 00bh,00bh,00bh,00bh,006h,006h,00ah,00bh,0e4h,001h,001h,001h,001h,0e3h,006h,006h	; beed  ................
	defb 008h,00ah,00bh,00bh,00bh,00bh,006h,006h,00ah,00bh,0e4h,001h,001h,0e3h,00ah,008h	; befd  ................
	defb 056h,046h,006h,0e4h,041h,001h,0e3h,00bh,00bh,00bh,00bh,00bh,00bh,00ah,008h,006h	; bf0d  VF..A...........
	defb 006h,006h,006h,006h,006h,00ah,00bh,0e4h,001h,001h,001h,001h,001h,001h,0e3h,00ah	; bf1d  ................
	defb 008h,006h,006h,006h,006h,056h,046h,006h,0e4h,041h,001h,0e3h,00bh,00bh,00bh,00bh	; bf2d  .....VF..A......
	defb 00bh,00bh,00ah,008h,006h,006h,006h,006h,006h,006h,00ah,00bh,0e4h,001h,001h,001h	; bf3d  ................
	defb 001h,001h,001h,0e3h,00ah,008h,006h,006h,006h,006h,016h,003h,005h,0fbh,06dh,002h	; bf4d  ..............m.
	defb 0f0h,000h,0cdh,000h,0d1h,000h,0cfh,001h,0ceh,004h,0c0h,020h,00ch,03ah,00ch,028h	; bf5d  ........... .:.(
	defb 00ch,030h,00ch,028h,00ch,039h,00ch,021h,00ch,01ah,008h,008h,008h,0f0h,000h,0fch	; bf6d  .0.(.9.!........
	defb 04fh,003h,0fch,04fh,003h,0fch,059h,003h,011h,001h,009h,001h,039h,00ch,030h,00ch	; bf7d  O..O..Y.....9.0.
	defb 033h,00ch,030h,00ch,033h,00ch,030h,00ch,0fch,04fh,003h,0fch,059h,003h,011h,001h	; bf8d  3.0.3.0..O..Y...
	defb 009h,001h,039h,00ch,030h,00ch,033h,00ch,030h,00ch,033h,00ch,030h,00ch,0fch,04fh	; bf9d  ..9.0.3.0.3.0..O
	defb 003h,0fch,059h,003h,011h,001h,009h,001h,012h,008h,008h,008h,0fbh,00dh,003h,0f0h	; bfad  ..Y.............
	defb 000h,011h,001h,009h,001h,011h,001h,009h,001h,0f0h,000h,011h,001h,009h,001h,011h	; bfbd  ................
	defb 001h,009h,001h,0feh,0ffh,006h,00ch,009h,003h,012h,018h,001h,030h,002h,006h,001h	; bfcd  ............0...
	defb 010h,00eh,007h,0cah,0e6h,044h,080h,000h,021h,000h,098h,000h,0feh,000h,096h,001h	; bfdd  .....D..!.......
	defb 02dh,002h,0a9h,002h,01eh,003h,089h,003h,089h,003h,089h,003h,092h,003h,08ah,003h	; bfed  -...............
	defb 09ah,003h,00ch,0b0h,001h,005h,001h,001h,0f0h,000h,0e0h,07bh,089h,0e5h,007h,000h	; bffd  ...........{....
	defb 010h,020h,0d5h,035h,045h,0f0h,000h,01ah,0e4h,021h,0e3h,03ch,04ah,058h,020h,066h	; c00d  . .5E....!.<JX f
	defb 066h,066h,068h,02ah,068h,066h,055h,020h,026h,066h,068h,06ah,0e4h,061h,0e3h,06ch	; c01d  ffh*hfU &fhj.a.l
	defb 06ah,035h,043h,061h,063h,025h,020h,033h,043h,063h,065h,036h,046h,068h,06ah,039h	; c02d  j5Cac% 3Cce6Fhj9
	defb 049h,069h,06ah,01ch,02ah,020h,048h,04ah,04ch,040h,020h,0e4h,031h,0e3h,04ch,01ah	; c03d  Iij.* HJL@ .1.L.
	defb 020h,068h,028h,068h,028h,028h,05ah,020h,035h,045h,058h,0e4h,041h,0e3h,048h,055h	; c04d   h(h((Z 5EX.A.HU
	defb 060h,035h,045h,05ah,0e4h,041h,0e3h,04ah,055h,060h,06ah,02ah,068h,01ah,06ch,02ch	; c05d  `5EZ.A.JU`j*h.l,
	defb 0e4h,061h,0e3h,02ch,035h,045h,015h,075h,069h,05ah,035h,045h,0fbh,02eh,000h,0f0h	; c06d  .a.,5E.uiZ5E....
	defb 000h,089h,0e5h,00fh,0d5h,000h,000h,0f0h,000h,0d5h,015h,02ah,038h,045h,053h,020h	; c07d  ...........*8ES 
	defb 061h,061h,061h,061h,026h,061h,0e3h,06ah,059h,020h,0e4h,023h,063h,065h,066h,066h	; c08d  aaaa&a.jY .#ceff
	defb 066h,066h,031h,0e3h,04ah,06ah,06ah,02ah,020h,036h,046h,066h,066h,03ah,04ah,06ah	; c09d  ff1.Jjj* 6Fff:Jj
	defb 06ah,03ch,04ch,0e4h,063h,065h,019h,021h,020h,0e3h,02ch,020h,03ah,04ah,01ah,020h	; c0ad  j<L.ce.! ., :J. 
	defb 0e4h,063h,023h,063h,023h,023h,055h,020h,031h,041h,055h,055h,020h,031h,041h,055h	; c0bd  .c#c##U 1AUU 1AU
	defb 05ah,020h,066h,026h,066h,016h,068h,028h,068h,028h,0e3h,02ch,01ch,07ch,0e4h,065h	; c0cd  Z f&f.h(h(.,.|.e
	defb 055h,020h,0fbh,0a0h,000h,0f0h,000h,086h,0d5h,0e5h,017h,0f5h,008h,0f0h,000h,041h	; c0dd  U .............A
	defb 041h,041h,041h,061h,041h,041h,041h,041h,041h,041h,041h,041h,0e3h,06ch,0e4h,0f6h	; c0ed  AAAaAAAAAAAA.l..
	defb 006h,001h,0f0h,000h,0d5h,020h,031h,041h,061h,021h,061h,0e3h,020h,04ch,04ch,04ch	; c0fd  ..... 1Aa!a. LLL
	defb 04ch,04ch,040h,04ch,040h,02ch,0e4h,011h,0e3h,01ah,01ah,019h,01ah,060h,06ah,02ah	; c10d  LL@L@,.......`j*
	defb 015h,060h,065h,025h,021h,021h,06ah,02ah,06ah,069h,029h,069h,02ch,04ch,04ch,04ch	; c11d  .`e%!!j*ji)i,LLL
	defb 04ch,0e5h,007h,0e4h,020h,025h,020h,033h,043h,020h,041h,041h,041h,041h,061h,021h	; c12d  L... % 3C AAAAa!
	defb 061h,0e5h,017h,0e3h,02ch,02ch,06ch,06ch,06ah,068h,01ah,060h,06ah,02ah,0e4h,021h	; c13d  a...,,lljh.`j*.!
	defb 021h,060h,061h,021h,071h,061h,041h,041h,041h,041h,021h,0e3h,02ah,02ah,060h,06ah	; c14d  !`a!qaAAAA!.**`j
	defb 02ah,07ah,06ah,04ah,04ah,04ah,04ah,02ah,016h,066h,076h,018h,068h,078h,079h,069h	; c15d  *zjJJJJ*.fv.hxyi
	defb 069h,029h,069h,02ah,04ah,04ah,04ah,04ah,06ah,07ah,0fbh,01bh,001h,0f0h,000h,086h	; c16d  i)i*JJJJjz......
	defb 0d4h,0e5h,017h,0f5h,008h,0f0h,000h,04ah,04ah,04ah,04ah,06ah,04ah,04ah,04ah,04ah	; c17d  .......JJJJjJJJJ
	defb 04ah,04ah,04ah,04ah,068h,0f6h,09eh,001h,0f0h,000h,0d4h,020h,03ah,04ah,06ah,02ah	; c18d  JJJJh...... :Jj*
	defb 06ah,020h,048h,048h,048h,048h,048h,040h,048h,040h,028h,016h,016h,015h,015h,013h	; c19d  j HHHHH@H@(.....
	defb 060h,063h,023h,0e3h,01ah,060h,06ah,02ah,0e4h,026h,026h,066h,026h,066h,065h,025h	; c1ad  `c#..`j*.&&f&fe%
	defb 065h,029h,049h,049h,049h,049h,0e5h,007h,020h,02ah,020h,038h,048h,020h,046h,046h	; c1bd  e)IIII.. * 8H FF
	defb 046h,046h,066h,026h,066h,0e5h,017h,028h,028h,068h,068h,0e4h,063h,0e3h,06ch,0e4h	; c1cd  FFf&f..((hh.c.l.
	defb 011h,060h,061h,021h,0e3h,025h,025h,060h,065h,025h,075h,065h,045h,045h,045h,045h	; c1dd  .`a!.%%`e%ueEEEE
	defb 025h,025h,025h,060h,065h,025h,075h,065h,045h,045h,045h,045h,025h,011h,061h,071h	; c1ed  %%%`e%ueEEEE%.aq
	defb 0e3h,01ch,06ch,07ch,0e4h,075h,065h,065h,025h,065h,025h,045h,045h,045h,045h,065h	; c1fd  ..l|.uee%e%EEEEe
	defb 075h,0fbh,0b1h,001h,0f0h,000h,08eh,0e5h,00fh,0d2h,02ah,025h,02ah,025h,02ah,025h	; c20d  u.........*%*%*%
	defb 02ah,025h,0f0h,000h,0d2h,02ah,025h,02ah,025h,028h,023h,028h,063h,068h,026h,021h	; c21d  *%...*%*%(#(ch&!
	defb 026h,021h,025h,0e3h,02ch,0e4h,025h,0e3h,06ch,0e4h,065h,023h,0e3h,02ah,0e4h,023h	; c22d  &!%.,.%.l.e#.*.#
	defb 0e3h,02ah,0e4h,02ah,025h,02ah,025h,026h,021h,026h,02ah,029h,025h,029h,02ch,02ah	; c23d  .*.*%*%&!&*)%),*
	defb 0e3h,02ah,0e4h,028h,0e3h,028h,0e4h,026h,0e3h,026h,0e4h,026h,02ah,028h,023h,028h	; c24d  .*.(.(.&.&.&*(#(
	defb 02ch,02ah,025h,02ah,025h,0e4h,021h,0e3h,028h,0e4h,021h,0e3h,028h,0e4h,021h,0e3h	; c25d  ,*%*%.!.(.!.(.!.
	defb 028h,0e4h,021h,0e3h,028h,02ah,025h,02ah,025h,02ah,025h,02ah,025h,026h,021h,026h	; c26d  (.!.(*%*%*%*%&!&
	defb 021h,028h,023h,028h,023h,029h,025h,029h,025h,02ah,025h,02ah,025h,0fbh,03bh,002h	; c27d  !(#(#)%)%*%*%.;.
	defb 0f0h,000h,083h,0e5h,007h,000h,010h,020h,0d5h,035h,045h,0f0h,000h,0d5h,01ah,0e4h	; c28d  ....... .5E.....
	defb 021h,0e3h,03ch,04ah,058h,020h,066h,066h,066h,068h,02ah,068h,066h,055h,020h,026h	; c29d  !.<JX fffh*hfU &
	defb 066h,068h,06ah,0e4h,061h,0e3h,06ch,06ah,035h,043h,061h,063h,025h,020h,033h,043h	; c2ad  fhj.a.lj5Cac% 3C
	defb 063h,065h,036h,046h,068h,06ah,039h,049h,069h,06ah,01ch,02ah,020h,048h,04ah,04ch	; c2bd  ce6Fhj9Iij.* HJL
	defb 040h,020h,0e4h,031h,0e3h,04ch,01ah,020h,068h,028h,068h,028h,028h,05ah,020h,035h	; c2cd  @ .1.L. h(h((Z 5
	defb 045h,058h,0e4h,041h,0e3h,048h,055h,060h,035h,045h,05ah,0e4h,041h,0e3h,04ah,055h	; c2dd  EX.A.HU`5EZ.A.JU
	defb 060h,06ah,02ah,068h,01ah,06ch,02ch,0e4h,061h,0e3h,02ch,035h,045h,015h,075h,069h	; c2ed  `j*h.l,.a.,5E.ui
	defb 05ah,020h,0fbh,0b4h,002h,0f0h,000h,0cdh,000h,0ceh,000h,0cfh,000h,0d1h,001h,0c2h	; c2fd  Z ..............
	defb 008h,028h,006h,008h,028h,006h,028h,003h,028h,003h,028h,003h,028h,003h,008h,028h	; c30d  .(..(.(.(.(.(..(
	defb 006h,008h,028h,006h,028h,003h,028h,003h,028h,003h,028h,003h,0f0h,000h,0fch,06ch	; c31d  ..(.(.(.(.(....l
	defb 003h,0fch,06ch,003h,0fch,06ch,003h,010h,019h,010h,019h,010h,019h,030h,006h,030h	; c32d  ..l..l.......0.0
	defb 006h,030h,003h,030h,003h,038h,006h,0fch,076h,003h,0fch,06ch,003h,0fch,06ch,003h	; c33d  .0.0.8..v..l..l.
	defb 0fbh,045h,003h,0f0h,000h,010h,008h,010h,008h,010h,008h,010h,008h,0f0h,000h,010h	; c34d  .E..............
	defb 008h,010h,008h,010h,008h,030h,006h,028h,006h,02ah,003h,028h,003h,028h,006h,0feh	; c35d  .....0.(.*.(.(..
	defb 0ffh,030h,018h,00ch,009h,003h,024h,006h,012h,001h,010h,00eh,007h,0cah,0e6h,044h	; c36d  .0....$........D
	defb 080h	; c37d

; ----------------------------------------------------------------------
; DATOS gancho_nuevo: Lo que se pone en el gancho de cada cuadro
;   0xc37e..0xc383  (5 bytes)
DATA_gancho_nuevo:
	defb 0c9h,000h,000h,040h,0c9h	; c37e

; ----------------------------------------------------------------------
; DATOS gancho_viejo: Sitio para el que hubiera
;   0xc383..0xc388  (5 bytes)
DATA_gancho_viejo:
	defb 000h,000h,000h,000h,000h	; c383

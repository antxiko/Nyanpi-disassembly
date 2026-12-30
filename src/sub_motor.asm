; ==========================================================================
; Nyanpi - SUMUSIC1.COM: el motor de musica y las partituras (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x400c  (12 bytes)
; ======================================================================


cuadro_e:		; Un cuadro de musica: aqui salta el gancho
	jp cuadro		;4000   ; cuadro: Los ruidos y la musica
toca_e:		; Tocar la musica
	jp toca		;4003   ; toca: Empieza la partitura del submarino
calla_e:		; Callar
	jp calla		;4006   ; calla: Callar
prepara_e:		; Buscar el FM y dejarlo todo a cero
	jp prepara		;4009   ; prepara: Busca el FM y borra las voces

; ----------------------------------------------------------------------
; DATOS variables: Los ruidos, el apagado y las copias del PSG
;   0x400c..0x4027  (27 bytes)
DATA_variables:
	defb 000h	; 400c
	defb 000h	; 400d
	defb 000h	; 400e
	defb 000h	; 400f
	defb 0ffh	; 4010
	defb 000h	; 4011
	defb 000h	; 4012
	defb 03fh	; 4013
	defb 000h	; 4014
	defb 000h	; 4015
	defb 000h	; 4016
	defb 000h	; 4017
	defb 000h	; 4018
	defb 000h	; 4019
	defb 000h	; 401a
	defb 000h	; 401b
	defb 000h	; 401c
	defb 000h	; 401d
	defb 000h	; 401e
	defb 000h	; 401f
	defb 000h	; 4020
	defb 000h	; 4021
	defb 03fh	; 4022
	defb 000h	; 4023
	defb 000h	; 4024
	defb 000h	; 4025
	defb 000h	; 4026

; ======================================================================
; CODIGO 0x4027..0x40ab  (132 bytes)
; ======================================================================


prepara:		; Busca el FM y borra las voces
	call busca_fm		;4027   ; busca_fm: Busca el MSX-MUSIC en las cuatro ranuras
	jp borra_voces		;402a   ; borra_voces: Todas las voces, a cero y acabadas
busca_fm:		; Busca el MSX-MUSIC en las cuatro ranuras
	xor a			;402d
	ld (04014h),a		;402e   ; 0x4014 si hay FM
	cpl			;4031   ; FFh: aun no se ha encontrado
	ld (040e1h),a		;4032   ; 0x40E1 el FM de dentro del ordenador: en que ranura
	ld (040e2h),a		;4035   ; EXPTBL: que ranuras llevan otras dentro
	ld hl,0fcc1h		;4038
	ld c,000h		;403b
	ld b,004h		;403d   ; cuatro ranuras
busca_ranura:		; Una
	push bc			;403f
	push hl			;4040
	ld a,c			;4041
	and 003h		;4042
	call mira_ranura		;4044   ; mira_ranura: ¿Tiene las letras "OPLL"?
	pop hl			;4047
	ld a,(hl)			;4048
	inc hl			;4049
	or a			;404a
	jp p,busca_otra		;404b   ; busca_otra: La siguiente
	push hl			;404e
	ld b,004h		;404f
	ld e,000h		;4051
busca_subranura:		; Y sus cuatro subranuras
	ld a,e			;4053
	add a,a			;4054   ; la subranura, a los bits 2 y 3
	add a,a			;4055
	or c			;4056
	or 080h		;4057   ; el bit 7: lleva subranuras
	call mira_ranura		;4059   ; mira_ranura: ¿Tiene las letras "OPLL"?
	inc e			;405c
	djnz busca_subranura		;405d   ; busca_subranura: Y sus cuatro subranuras
	pop hl			;405f
busca_otra:		; La siguiente
	pop bc			;4060
	inc c			;4061
	djnz busca_ranura		;4062   ; busca_ranura: Una
	ld a,(040e1h)		;4064   ; ¿hay uno de dentro?
	inc a			;4067
	jr z,busca_otra_406F		;4068
	ld a,0ffh		;406a
	ld (04014h),a		;406c   ; 0x4014 si hay FM
busca_otra_406F:
	ld a,(040e2h)		;406f   ; ¿se encontro en un cartucho?
	inc a			;4072
	ret z			;4073
	ld a,(04014h)		;4074   ; 0x4014 si hay FM
	or a			;4077
	ret nz			;4078
	ld a,0ffh		;4079
	ld (04014h),a		;407b   ; 0x4014 si hay FM
	ld a,(040e2h)		;407e   ; hay que encenderlo
	ld e,001h		;4081   ; el bit que lo enciende
	ld hl,07ff6h		;4083
	jp 00014h		;4086   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribir en otra ranura
mira_ranura:		; ¿Tiene las letras "OPLL"?
	push bc			;4089
	push de			;408a
	ld c,a			;408b
	ld hl,0401ch		;408c   ; "OPLL"
	ld de,040abh		;408f   ; 0x40AB "OPLL"
	ld b,004h		;4092   ; cuatro letras
mira_letra:		; Una letra
	push bc			;4094
	push de			;4095
	ld a,c			;4096   ; una letra de la otra ranura
	call 0000ch		;4097   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: leer de otra ranura
	inc hl			;409a
	pop de			;409b
	ex de,hl			;409c
	cp (hl)			;409d   ; ¿es la que se espera?
	ex de,hl			;409e
	inc de			;409f
	pop bc			;40a0
	jr nz,mira_ranura_fin		;40a1   ; mira_ranura_fin: Recoge y vuelve
	djnz mira_letra		;40a3   ; mira_letra: Una letra
	call mira_dentro		;40a5   ; mira_dentro: ¿Y "APRL", el de dentro del ordenador?
mira_ranura_fin:		; Recoge y vuelve
	pop de			;40a8
	pop bc			;40a9
	ret			;40aa

; ----------------------------------------------------------------------
; DATOS letras_opll: "OPLL"
;   0x40ab..0x40af  (4 bytes)
DATA_letras_opll:
	defb 04fh,050h,04ch,04ch	; 40ab

; ======================================================================
; CODIGO 0x40af..0x40de  (47 bytes)
; ======================================================================


mira_dentro:		; ¿Y "APRL", el de dentro del ordenador?
	ld a,c			;40af
	push bc			;40b0
	ld hl,04018h		;40b1   ; y cuatro letras antes
	call 0000ch		;40b4   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: leer de otra ranura
	cp 041h		;40b7   ; "A"
	jp z,mira_dentro_letras		;40b9   ; mira_dentro_letras: Las otras tres letras
	pop bc			;40bc
mira_cartucho:		; Es un cartucho
	ld a,c			;40bd
	ld (040e2h),a		;40be   ; 0x40E2 el FM en un cartucho: en que ranura
	ret			;40c1
mira_dentro_letras:		; Las otras tres letras
	pop bc			;40c2
	ld de,040deh		;40c3   ; "PRL"
	ld b,003h		;40c6
mira_dentro_letra:		; Una
	push bc			;40c8
	push de			;40c9
	ld a,c			;40ca
	inc hl			;40cb
	call 0000ch		;40cc   ; BIOS RDSLT - Reads the value of an address in another slot | otra letra
	pop de			;40cf   ; "PRL"
	ex de,hl			;40d0
	cp (hl)			;40d1
	ex de,hl			;40d2
	inc de			;40d3
	pop bc			;40d4
	jr nz,mira_cartucho		;40d5   ; mira_cartucho: Es un cartucho
	djnz mira_dentro_letra		;40d7   ; mira_dentro_letra: Una
	ld a,c			;40d9
	ld (040e1h),a		;40da   ; 0x40E1 el FM de dentro del ordenador: en que ranura
	ret			;40dd

; ----------------------------------------------------------------------
; DATOS letras_prl: "PRL"
;   0x40de..0x40e1  (3 bytes)
DATA_letras_prl:
	defb 050h,052h,04ch	; 40de

; ----------------------------------------------------------------------
; DATOS ranuras_fm: Donde se ha encontrado el FM
;   0x40e1..0x40e3  (2 bytes)
DATA_ranuras_fm:
	defb 000h,000h	; 40e1

; ======================================================================
; CODIGO 0x40e3..0x4c06  (2851 bytes)
; ======================================================================


borra_voces:		; Todas las voces, a cero y acabadas
	xor a			;40e3   ; desde 0x55B8
	ld hl,055b8h		;40e4   ; 0x55B8 las seis voces de FM: 47 bytes cada una
	ld d,h			;40e7   ; 483 bytes a cero
	ld e,l			;40e8
	inc de			;40e9
	ld (hl),a			;40ea
	ld bc,001e3h		;40eb
	ldir		;40ee
	ld (0400fh),a		;40f0   ; 0x400F si la musica se esta apagando, y cada cuanto
	cpl			;40f3
	ld (04010h),a		;40f4   ; 0x4010 si no hay musica
	ld a,03fh		;40f7
	ld (04022h),a		;40f9   ; 0x4022 el registro 7 del PSG, para la musica
	ld ix,055b8h		;40fc   ; 0x55B8 las seis voces de FM: 47 bytes cada una
	ld b,006h		;4100
borra_voces_4102:
	push bc			;4102
	ld (ix+00dh),001h		;4103   ; como esta la voz
	ld bc,0002fh		;4107   ; 47 bytes por voz
	add ix,bc		;410a
	pop bc			;410c
	djnz borra_voces_4102		;410d
	ld ix,056d2h		;410f   ; 0x56D2 las tres voces de PSG: 54 bytes cada una
	ld b,003h		;4113
borra_voces_4115:
	push bc			;4115
	ld (ix+00dh),001h		;4116   ; como esta la voz
	ld bc,00036h		;411a   ; 54 bytes por voz
	add ix,bc		;411d
	pop bc			;411f
	djnz borra_voces_4115		;4120
	ld ix,05774h		;4122   ; 0x5774 la ficha de los tambores
	ld (ix+00dh),001h		;4126   ; como esta la voz
	ret			;412a
toca:		; Empieza la partitura del submarino
	ld hl,05070h		;412b   ; la partitura de Summarine
	di			;412e
	push hl			;412f
	call borra_voces		;4130   ; borra_voces: Todas las voces, a cero y acabadas
	call calla_fm		;4133   ; calla_fm: Suelta las voces de FM y cierra el PSG
	pop hl			;4136
	ld (05791h),hl		;4137   ; ¿hay FM?
	ld e,l			;413a
	ld d,h			;413b
	defb 0fdh,06bh	;ld iyl,e		;413c
	defb 0fdh,062h	;ld iyh,d		;413e
	ld a,(04014h)		;4140   ; 0x4014 si hay FM
	or a			;4143
	jr z,toca_psg		;4144   ; toca_psg: Sin FM: tres voces de PSG
	ld b,006h		;4146
	ld ix,055b8h		;4148   ; seis voces de FM
	ld c,000h		;414c
toca_414E:
	push bc			;414e
	call pon_voz		;414f   ; pon_voz: Los valores del principio de una voz
	ld bc,0002fh		;4152
	add ix,bc		;4155
	pop bc			;4157
	inc c			;4158
	djnz toca_414E		;4159
	ld ix,05774h		;415b   ; 0x5774 la ficha de los tambores
	call lee_puntero		;415f   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (ix+000h),l		;4162   ; por donde va la partitura
	ld (ix+001h),h		;4165   ; y su parte alta
	ld (ix+00eh),001h		;4168   ; los cuadros que le quedan a la nota
	ld (ix+00ch),080h		;416c   ; que voz es
	res 0,(ix+00dh)		;4170   ; ¿ya ha acabado?
	ld ix,0573eh		;4174   ; 0x573E la tercera voz de PSG
	ld a,0dbh		;4178
	ld c,042h		;417a
	call pon_voz		;417c   ; pon_voz: Los valores del principio de una voz
	ld (ix+013h),a		;417f
	ld bc,00006h		;4182   ; la tercera voz del PSG acompania al FM
	add iy,bc		;4185
	jp toca_tablas		;4187   ; toca_tablas: Instrumentos, duraciones y vibratos
toca_psg:		; Sin FM: tres voces de PSG
	ld bc,00010h		;418a   ; la partitura de FM ocupa 16 bytes de la cabecera
	add iy,bc		;418d
	ld ix,056d2h		;418f   ; tres voces de PSG
	ld a,0f6h		;4193
	ld c,040h		;4195
	ld b,003h		;4197
toca_psg_4199:
	push bc			;4199
	call pon_voz		;419a   ; pon_voz: Los valores del principio de una voz
	ld (ix+013h),a		;419d
	ld bc,00036h		;41a0
	add ix,bc		;41a3
	pop bc			;41a5   ; el bit de la voz siguiente
	rlca			;41a6
	inc c			;41a7
	djnz toca_psg_4199		;41a8
toca_tablas:		; Instrumentos, duraciones y vibratos
	call lee_puntero		;41aa   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (05793h),hl		;41ad   ; 0x5793 los instrumentos de FM de la partitura
	call lee_puntero		;41b0   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (05795h),hl		;41b3   ; 0x5795 los de PSG
	call lee_puntero		;41b6   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (05797h),hl		;41b9   ; 0x5797 sus duraciones
	call lee_puntero		;41bc   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (05799h),hl		;41bf   ; 0x5799 sus vibratos
	ld a,(04014h)		;41c2   ; 0x4014 si hay FM
	or a			;41c5
	jr z,toca_ya		;41c6   ; toca_ya: Y a tocar
	ld bc,00e00h		;41c8
	call pon_fm		;41cb   ; los tambores del chip
	ld bc,03600h		;41ce
	call pon_fm		;41d1   ; pon_fm: Un registro del FM
	inc b			;41d4
	call pon_fm		;41d5   ; pon_fm: Un registro del FM
	inc b			;41d8
	call pon_fm		;41d9   ; pon_fm: Un registro del FM
	ld bc,00e20h		;41dc   ; los cinco volumenes
	call pon_fm		;41df   ; pon_fm: Un registro del FM
	ld hl,04c5ah		;41e2   ; seis registros
	ld b,006h		;41e5
toca_tambores:		; El tono de los tambores
	push bc			;41e7
	ld b,(hl)			;41e8
	inc hl			;41e9
	ld c,(iy+000h)		;41ea   ; la partitura: lo que sigue
	inc iy		;41ed
	call pon_fm		;41ef   ; pon_fm: Un registro del FM
	pop bc			;41f2
	djnz toca_tambores		;41f3   ; toca_tambores: El tono de los tambores
toca_ya:		; Y a tocar
	xor a			;41f5
	ld (0400fh),a		;41f6   ; 0x400F si la musica se esta apagando, y cada cuanto
	ld (0579bh),a		;41f9   ; 0x579B que voces han acabado, un bit cada una
	ld (04010h),a		;41fc   ; 0x4010 si no hay musica
	ld (0578ah),a		;41ff   ; 0x578A si ya se esta tocando un cuadro
	inc a			;4202
	ld (0578dh),a		;4203   ; 0x578D los cuadros que faltan para bajar otro poco
	ld a,080h		;4206
	ld (0578bh),a		;4208   ; 0x578B lo que se suma al compas
	ld a,0feh		;420b
	ld (0578ch),a		;420d   ; 0x578C la cuenta del compas
	ei			;4210
	ret			;4211
pon_voz:		; Los valores del principio de una voz
	call lee_puntero		;4212   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (ix+000h),l		;4215   ; por donde va la partitura
	ld (ix+001h),h		;4218   ; y su parte alta
	ld (ix+002h),l		;421b   ; a donde se vuelve
	ld (ix+003h),h		;421e   ; y su parte alta
	ld (ix+00eh),001h		;4221   ; los cuadros que le quedan a la nota
	ld (ix+010h),003h		;4225   ; la octava
	ld (ix+00ch),c		;4229   ; que voz es
	ld (ix+012h),001h		;422c   ; cuanto antes se corta
	ld (ix+00fh),07fh		;4230   ; el volumen
	res 0,(ix+00dh)		;4234   ; ¿ya ha acabado?
	ret			;4238
lee_puntero:		; Una direccion de la partitura: se cuenta desde su principio
	ld l,(iy+000h)		;4239   ; la partitura: lo que sigue
	ld h,(iy+001h)		;423c   ; y su parte alta
	inc iy		;423f
	inc iy		;4241
	add hl,de			;4243
	ret			;4244
calla:		; Callar
	di			;4245
	call calla_fm		;4246   ; calla_fm: Suelta las voces de FM y cierra el PSG
	ld a,03fh		;4249
	ld (04010h),a		;424b   ; 0x4010 si no hay musica
	ei			;424e
	ret			;424f
calla_fm:		; Suelta las voces de FM y cierra el PSG
	ld bc,02000h		;4250   ; las nueve voces, sueltas
	ld e,009h		;4253
calla_fm_4255:
	call pon_fm		;4255   ; una
	inc b			;4258
	dec e			;4259
	jr nz,calla_fm_4255		;425a
	ld a,03fh		;425c
	ld (04022h),a		;425e   ; 0x4022 el registro 7 del PSG, para la musica
	jp pon_mezclador		;4261   ; pon_mezclador: El registro 7 del PSG: lo de la musica y lo del ruido
cuadro:		; Los ruidos y la musica
	call ruidos		;4264   ; ruidos: Los ruidos, en las tres voces del PSG
	ld a,(04010h)		;4267   ; 0x4010 si no hay musica
	or a			;426a
	ret nz			;426b
	ld a,(0578ah)		;426c   ; 0x578A si ya se esta tocando un cuadro
	or a			;426f
	ret nz			;4270
	cpl			;4271
	ld (0578ah),a		;4272   ; el compas: solo se toca si la cuenta da la vuelta
	ld hl,0578ch		;4275   ; 0x578C la cuenta del compas
	ld a,(0578bh)		;4278   ; el compas: solo se toca si la cuenta da la vuelta
	add a,(hl)			;427b
	ld (hl),a			;427c
	sbc a,a			;427d
	ld (0578fh),a		;427e   ; la cuenta pasa de 255
	ld a,(0400fh)		;4281   ; 0x400F si la musica se esta apagando, y cada cuanto
	or a			;4284
	call nz,apagandose		;4285   ; apagandose: La musica baja un poco cada tantos cuadros
	di			;4288
	ld a,(04014h)		;4289   ; 0x4014 si hay FM
	or a			;428c
	jp nz,cuadro_fm		;428d   ; cuadro_fm: Con FM: seis voces, los tambores y una de PSG
	ld ix,056d2h		;4290   ; 0x56D2 las tres voces de PSG: 54 bytes cada una
	call voz		;4294   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,05708h		;4297   ; 0x5708 la segunda voz de PSG
	call voz		;429b   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,0573eh		;429e   ; 0x573E la tercera voz de PSG
	call voz		;42a2   ; voz: Una voz: ¿se ha acabado su nota?
	jp cuadro_fin		;42a5   ; cuadro_fin: Listo para el cuadro siguiente
cuadro_fm:		; Con FM: seis voces, los tambores y una de PSG
	ld ix,055b8h		;42a8   ; 0x55B8 las seis voces de FM: 47 bytes cada una
	call voz		;42ac   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,055e7h		;42af   ; la primera voz
	call voz		;42b3   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,05616h		;42b6   ; la segunda
	call voz		;42ba   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,05645h		;42bd   ; la tercera
	call voz		;42c1   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,05674h		;42c4   ; la cuarta
	call voz		;42c8   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,056a3h		;42cb   ; la quinta
	call voz		;42cf   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,05774h		;42d2   ; la sexta
	call tambores		;42d6   ; tambores: Los tambores
	ld ix,0573eh		;42d9   ; 0x573E la tercera voz de PSG
	call voz		;42dd   ; voz: Una voz: ¿se ha acabado su nota?
cuadro_fin:		; Listo para el cuadro siguiente
	ei			;42e0
	xor a			;42e1
	ld (0578ah),a		;42e2   ; 0x578A si ya se esta tocando un cuadro
	ret			;42e5
apagandose:		; La musica baja un poco cada tantos cuadros
	xor a			;42e6
	ld (05790h),a		;42e7   ; 0x5790 si hay que volver a escribir los volumenes
	ld hl,0578dh		;42ea   ; 0x578D los cuadros que faltan para bajar otro poco
	dec (hl)			;42ed   ; aun no toca bajar
	ret nz			;42ee
	ld a,(0400fh)		;42ef   ; 0x400F si la musica se esta apagando, y cada cuanto
	ld (hl),a			;42f2
	ld a,0ffh		;42f3
	ld (05790h),a		;42f5   ; 0x5790 si hay que volver a escribir los volumenes
	ld a,(0578eh)		;42f8   ; 0x578E cuanto se ha bajado ya
	add a,004h		;42fb
	jr nc,apagandose_430E		;42fd
	pop de			;42ff
	xor a			;4300   ; ¿ya no se oye?
	ld (0400fh),a		;4301   ; 0x400F si la musica se esta apagando, y cada cuanto
	ld a,03fh		;4304
	ld (04010h),a		;4306   ; 0x4010 si no hay musica
	call calla_fm		;4309   ; calla_fm: Suelta las voces de FM y cierra el PSG
	ld a,0ffh		;430c
apagandose_430E:
	ld (0578eh),a		;430e   ; 0x578E cuanto se ha bajado ya
	ret			;4311
voz:		; Una voz: ¿se ha acabado su nota?
	bit 0,(ix+00dh)		;4312   ; ¿ya ha acabado?
	ret nz			;4316
	ld a,(0578fh)		;4317   ; 0x578F si este cuadro no toca
	or a			;431a
	jp nz,voz_cada_cuadro		;431b   ; voz_cada_cuadro: Lo de cada cuadro: portamento, vibrato y envolvente
	ld de,voz_cada_cuadro		;431e
	push de			;4321
	dec (ix+00eh)		;4322   ; los cuadros que le quedan a la nota
	jr z,voz_sigue		;4325   ; voz_sigue: Lee lo que viene en la partitura
	ld a,(ix+012h)		;4327   ; cuanto antes se corta
	cp (ix+00eh)		;432a   ; ¿ya toca soltarla?
	ret c			;432d
	bit 4,(ix+011h)		;432e   ; ¿va ligada con la siguiente?
	ret nz			;4332
	jp suelta_nota		;4333   ; la suelta
voz_sigue:		; Lee lo que viene en la partitura
	ld l,(ix+000h)		;4336   ; por donde va la partitura
	ld h,(ix+001h)		;4339   ; y su parte alta
voz_lee:		; Un byte: nota, o una orden si pasa de 7Fh
	ld a,(hl)			;433c
	inc hl			;433d
	or a			;433e
	jp p,voz_nota		;433f   ; a donde vuelve cada orden: al byte siguiente
	ld bc,voz_lee		;4342
	push bc			;4345
	bit 6,a		;4346
	jp z,voz_instrumento		;4348   ; voz_instrumento: De 80h a BFh: el instrumento
	cp 0d0h		;434b
	jp c,voz_volumen_mas		;434d   ; voz_volumen_mas: De C0h a CFh: el volumen sube o baja
	cp 0d8h		;4350
	jp c,voz_octava		;4352   ; voz_octava: De D0h a D7h: la octava
	cp 0e0h		;4355
	jp c,voz_corte		;4357   ; voz_corte: De D8h a DFh: cuanto antes se corta la nota
	bit 4,a		;435a
	jp nz,tambores_orden		;435c   ; la orden, dentro de la propia instruccion que lee la tabla
	and 00fh		;435f
	ld b,a			;4361
	add a,a			;4362
	add a,b			;4363
	ld (voz_orden+1),a		;4364   ; el numero de orden, por tres: cada `jp` ocupa tres bytes
	ld a,(hl)			;4367   ; un byte de la orden
	inc hl			;4368
voz_orden:		; Salta a la orden: el numero se escribe dentro de este `jr`
	jr voz_orden		;4369   ; voz_orden: Salta a la orden: el numero se escribe dentro de este `jr`
L_436B:
	jp o_compas		;436b   ; o_compas: Orden 0: el compas
L_436E:
	jp o_desafina		;436e   ; o_desafina: Orden 1: desafinar
L_4371:
	jp o_vibrato		;4371   ; o_vibrato: Orden 2: el vibrato, cinco datos detras
L_4374:
	jp o_octava_baja		;4374   ; o_octava_baja: Orden 3: una octava menos
L_4377:
	jp o_octava_sube		;4377   ; o_octava_sube: Orden 4: una octava mas
L_437A:
	jp o_volumen		;437a   ; o_volumen: Orden 5: el volumen
L_437D:
	jp o_portamento		;437d   ; o_portamento: Orden 6: el portamento, de la tabla
L_4380:
	jp o_ligada		;4380   ; o_ligada: Orden 7: la nota siguiente, sin volver a atacar
L_4383:
	jp o_nada		;4383   ; o_nada: Ordenes que no hacen nada
L_4386:
	jp o_ruido		;4386   ; o_ruido: Orden 9: el tono del ruido
L_4389:
	jp o_mezcla		;4389   ; o_mezcla: Orden 10: tono, ruido o los dos
L_438C:
	jp o_sostenida		;438c   ; o_sostenida: Orden 11: el pedal
L_438F:
	jp o_nada		;438f   ; o_nada: Ordenes que no hacen nada
L_4392:
	jp o_nada		;4392   ; o_nada: Ordenes que no hacen nada
L_4395:
	jp o_nada		;4395   ; o_nada: Ordenes que no hacen nada
L_4398:
	jp o_nada		;4398   ; o_nada: Ordenes que no hacen nada
o_compas:		; Orden 0: el compas
	ld (0578bh),a		;439b   ; 0x578B lo que se suma al compas
	ret			;439e
o_desafina:		; Orden 1: desafinar
	ld (ix+018h),a		;439f   ; lo que se desafina
	ret			;43a2
o_vibrato:		; Orden 2: el vibrato, cinco datos detras
	res 6,(ix+00dh)		;43a3   ; ¿lleva vibrato?
	or a			;43a7
	ret z			;43a8
	set 6,(ix+00dh)		;43a9   ; 22h: donde guarda la ficha el vibrato
	ex af,af'			;43ad
	defb 0ddh,05dh	;ld e,ixl		;43ae
	defb 0ddh,054h	;ld d,ixh		;43b0
	ld a,022h		;43b2   ; donde guarda la ficha el vibrato
	add a,e			;43b4
	ld e,a			;43b5
	adc a,d			;43b6
	sub e			;43b7
	ld d,a			;43b8
	ex af,af'			;43b9
	ld (de),a			;43ba
	inc de			;43bb
	ld bc,00005h		;43bc
	ldir		;43bf   ; cinco bytes
	res 1,(ix+011h)		;43c1   ; ¿ya ha empezado el vibrato?
	ret			;43c5
o_octava_baja:		; Orden 3: una octava menos
	dec hl			;43c6
	dec (ix+010h)		;43c7   ; la octava
	ret			;43ca
o_octava_sube:		; Orden 4: una octava mas
	dec hl			;43cb
	inc (ix+010h)		;43cc   ; la octava
	ret			;43cf
o_volumen:		; Orden 5: el volumen
	ld (ix+00fh),a		;43d0   ; el volumen
pon_volumen_voz:		; El volumen, al FM o al PSG
	bit 6,(ix+00ch)		;43d3   ; que voz es
	jp nz,pon_volumen_psg		;43d7   ; pon_volumen_psg: El volumen, al PSG
	jp pon_volumen		;43da   ; pon_volumen: El volumen y el instrumento, al FM
o_portamento:		; Orden 6: el portamento, de la tabla
	res 3,(ix+00dh)		;43dd   ; ¿lleva portamento?
	or a			;43e1
	ret z			;43e2
	set 3,(ix+00dh)		;43e3   ; ¿lleva portamento?
	push hl			;43e7
	dec a			;43e8
	ld b,a			;43e9
	add a,a			;43ea
	add a,a			;43eb
	add a,b			;43ec
	ld hl,(05799h)		;43ed   ; 0x5799 sus vibratos
	add a,l			;43f0
	ld l,a			;43f1
	adc a,h			;43f2
	sub l			;43f3   ; 29h: donde guarda el portamento
	ld h,a			;43f4
	defb 0ddh,05dh	;ld e,ixl		;43f5
	defb 0ddh,054h	;ld d,ixh		;43f7
	ld a,029h		;43f9
	add a,e			;43fb
	ld e,a			;43fc
	adc a,d			;43fd
	sub e			;43fe
	ld d,a			;43ff
	ld bc,00005h		;4400
	ldir		;4403
	bit 6,(ix+00ch)		;4405   ; que voz es
	jr z,o_portamento_4413		;4409   ; los dos bits que dicen hacia donde
	ld a,0c0h		;440b
	xor (ix+02dh)		;440d   ; portamento: cada cuanto y hacia donde
	ld (ix+02dh),a		;4410   ; portamento: cada cuanto y hacia donde
o_portamento_4413:
	bit 6,(ix+011h)		;4413   ; ¿esta sonando?
	call nz,calcula_portamento		;4417   ; calcula_portamento: De cuanto se aparta y cuanto cambia en cada paso
	pop hl			;441a
	ret			;441b
o_ligada:		; Orden 7: la nota siguiente, sin volver a atacar
	set 5,(ix+011h)		;441c   ; ¿sigue sin volver a atacar?
o_nada:		; Ordenes que no hacen nada
	dec hl			;4420
	ret			;4421
o_ruido:		; Orden 9: el tono del ruido
	bit 6,(ix+00ch)		;4422   ; que voz es
	ret z			;4426
	ld c,a			;4427
	ld b,006h		;4428
	jp pon_psg_musica		;442a   ; pon_psg_musica: Un registro del PSG, si la voz no la tiene un ruido
o_mezcla:		; Orden 10: tono, ruido o los dos
	bit 6,(ix+00ch)		;442d   ; que voz es
	ret z			;4431
	ld c,a			;4432   ; los dos bits de arriba
	ld a,(ix+033h)		;4433   ; si va con tono o con ruido
	and 0c0h		;4436
	or c			;4438
	ld (ix+033h),a		;4439   ; si va con tono o con ruido
	ld a,(ix+013h)		;443c
	ld b,a			;443f
	cpl			;4440
	and c			;4441
	ld c,a			;4442
	ld a,(04022h)		;4443   ; 0x4022 el registro 7 del PSG, para la musica
	and b			;4446
	or c			;4447
	ld (04022h),a		;4448   ; 0x4022 el registro 7 del PSG, para la musica
	jp pon_mezclador		;444b   ; pon_mezclador: El registro 7 del PSG: lo de la musica y lo del ruido
o_sostenida:		; Orden 11: el pedal
	bit 6,(ix+00ch)		;444e   ; que voz es
	ret nz			;4452
	res 7,(ix+011h)		;4453   ; ¿sostenida?
	and 080h		;4457
	or (ix+011h)		;4459   ; como suena
	ld (ix+011h),a		;445c   ; como suena
	ret			;445f
voz_instrumento:		; De 80h a BFh: el instrumento
	and 03fh		;4460
	bit 6,(ix+00ch)		;4462   ; que voz es
	jr nz,voz_instrumento_psg		;4466   ; voz_instrumento_psg: Los del PSG: diez bytes cada uno
	inc a			;4468
	cp 010h		;4469   ; ¿es una voz de PSG?
	jr c,voz_instrumento_fijo		;446b   ; de 16 en adelante, propio
	sub 010h		;446d
	push hl			;446f
	add a,a			;4470
	add a,a			;4471
	ld l,a			;4472
	ld h,000h		;4473
	add hl,hl			;4475
	ld bc,(05793h)		;4476   ; 0x5793 los instrumentos de FM de la partitura
	add hl,bc			;447a
	ex de,hl			;447b
	ld hl,(04019h)		;447c   ; 0x4019 el instrumento que esta puesto en el FM
	xor a			;447f
	sbc hl,de		;4480
	jr z,voz_instrumento_4496		;4482
	ex de,hl			;4484   ; ¿es el que ya estaba?
	ld (04019h),hl		;4485   ; 0x4019 el instrumento que esta puesto en el FM
	ld a,(ix+00ch)		;4488   ; que voz es
	add a,030h		;448b   ; de numero a cifra
	ld b,a			;448d
	ld c,00fh		;448e
	call pon_fm		;4490   ; pon_fm: Un registro del FM
	call pon_instrumento		;4493   ; pon_instrumento: Uno propio: ocho registros
voz_instrumento_4496:
	pop hl			;4496
	xor a			;4497
voz_instrumento_fijo:		; Uno de los 15 que lleva el FM
	add a,a			;4498
	add a,a			;4499
	add a,a			;449a
	add a,a			;449b
	ld (ix+014h),a		;449c   ; el instrumento
	jp pon_volumen		;449f   ; el instrumento, en los cuatro bits de arriba
voz_instrumento_psg:		; Los del PSG: diez bytes cada uno
	push hl			;44a2
	add a,a			;44a3
	ld c,a			;44a4
	add a,a			;44a5
	ld l,a			;44a6
	ld h,000h		;44a7
	ld b,h			;44a9
	add hl,hl			;44aa
	add hl,bc			;44ab
	ld bc,(05795h)		;44ac   ; diez bytes por instrumento
	add hl,bc			;44b0
	ld (ix+014h),l		;44b1   ; el instrumento
	ld (ix+015h),h		;44b4   ; y su parte alta
	ld bc,00008h		;44b7
	add hl,bc			;44ba
	ld a,(hl)			;44bb
	ld (ix+033h),a		;44bc   ; si va con tono o con ruido
	and 03fh		;44bf
	ld c,a			;44c1
	ld a,(ix+013h)		;44c2
	ld e,a			;44c5
	cpl			;44c6
	and c			;44c7
	ld d,a			;44c8
	ld a,(04022h)		;44c9   ; 0x4022 el registro 7 del PSG, para la musica
	and e			;44cc
	or d			;44cd
	ld (04022h),a		;44ce   ; 0x4022 el registro 7 del PSG, para la musica
	bit 3,c		;44d1
	jr nz,voz_instrumento_psg_44DC		;44d3
	inc hl			;44d5
	ld c,(hl)			;44d6
	ld b,006h		;44d7
	call pon_psg_musica		;44d9   ; pon_psg_musica: Un registro del PSG, si la voz no la tiene un ruido
voz_instrumento_psg_44DC:
	call pon_mezclador		;44dc   ; pon_mezclador: El registro 7 del PSG: lo de la musica y lo del ruido
	pop hl			;44df
	ret			;44e0
pon_instrumento:		; Uno propio: ocho registros
	ld c,000h		;44e1
	ld b,008h		;44e3
pon_instrumento_44E5:
	push bc			;44e5
	ld b,c			;44e6
	ld c,(hl)			;44e7
	inc hl			;44e8
	call pon_fm		;44e9   ; los ocho, uno a uno
	pop bc			;44ec
	inc c			;44ed
	djnz pon_instrumento_44E5		;44ee
	ret			;44f0
voz_volumen_mas:		; De C0h a CFh: el volumen sube o baja
	ld b,(ix+00fh)		;44f1   ; el volumen
	and 00fh		;44f4
	add a,a			;44f6
	add a,a			;44f7
	add a,a			;44f8
	add a,a			;44f9
	sra a		;44fa
	sra a		;44fc
	jp m,voz_volumen_baja		;44fe   ; lo que cambia, con su signo
	add a,004h		;4501
	ld c,a			;4503
	ld a,b			;4504
	sub c			;4505   ; con su signo
	jp p,voz_volumen_pon		;4506   ; voz_volumen_pon: Y lo apunta
	xor a			;4509
	jr voz_volumen_pon		;450a   ; voz_volumen_pon: Y lo apunta
voz_volumen_baja:		; Con el signo cambiado
	ld c,a			;450c
	ld a,b			;450d
	sub c			;450e
	jp p,voz_volumen_pon		;450f   ; voz_volumen_pon: Y lo apunta
	ld a,07fh		;4512
voz_volumen_pon:		; Y lo apunta
	ld (ix+00fh),a		;4514   ; sin salirse
	jp pon_volumen_voz		;4517   ; pon_volumen_voz: El volumen, al FM o al PSG
voz_octava:		; De D0h a D7h: la octava
	and 007h		;451a
	ld (ix+010h),a		;451c   ; la octava
	ret			;451f
voz_corte:		; De D8h a DFh: cuanto antes se corta la nota
	call duracion		;4520   ; duracion: Lo que dura una nota, de la tabla de duraciones
	ld (ix+012h),a		;4523   ; cuanto antes se corta
	ret			;4526
voz_nota:		; Una nota: arriba lo que dura, abajo cual es; 0, silencio
	ld c,a			;4527
	ld (ix+000h),l		;4528   ; por donde va la partitura
	ld (ix+001h),h		;452b   ; y su parte alta
	res 4,(ix+011h)		;452e   ; ¿va ligada con la siguiente?
	ld a,(hl)			;4532
	cp 0e7h		;4533   ; ¿la siguiente va ligada?
	jr nz,voz_nota_453B		;4535
	set 4,(ix+011h)		;4537   ; ¿va ligada con la siguiente?
voz_nota_453B:
	ld a,c			;453b
	rrca			;453c
	rrca			;453d
	rrca			;453e
	rrca			;453f
	call duracion		;4540   ; duracion: Lo que dura una nota, de la tabla de duraciones
	ld (ix+00eh),a		;4543   ; los cuadros que le quedan a la nota
	ld a,c			;4546
	and 00fh		;4547
	jp z,suelta_nota		;4549   ; 15: sigue la que habia
	cp 00fh		;454c
	ret z			;454e
	call calcula_tono		;454f   ; calcula_tono: El tono de la nota, con su octava y lo que se desafine
	ld a,(ix+011h)		;4552   ; como suena
	res 5,(ix+011h)		;4555   ; ¿sigue sin volver a atacar?
	bit 5,a		;4559
	jp nz,pon_tono		;455b   ; el vibrato empieza otra vez
	ld a,c			;455e
	ex af,af'			;455f
	ld a,(ix+022h)		;4560   ; vibrato: lo que tarda en empezar
	ld (ix+01ch),a		;4563   ; los cuadros para el vibrato
	xor a			;4566
	ld (ix+019h),a		;4567   ; lo que se aparta del tono
	ld (ix+01ah),a		;456a   ; y su parte alta
	ld (ix+01bh),080h		;456d   ; los decimales de lo que se aparta
	call empieza_portamento		;4571   ; la nota esta sonando
	res 1,(ix+011h)		;4574   ; ¿ya ha empezado el vibrato?
	set 6,(ix+011h)		;4578   ; ¿esta sonando?
	bit 6,(ix+00ch)		;457c   ; que voz es
	jp z,pon_tono		;4580   ; pon_tono: El tono, al chip
	call ficha_instrumento		;4583   ; ficha_instrumento: El instrumento de la voz, en IY
	ld a,(iy+007h)		;4586   ; instrumento: el volumen con el que empieza y donde se queda
	add a,a			;4589
	add a,a			;458a
	add a,a			;458b
	add a,a			;458c
	ld (ix+030h),a		;458d   ; envolvente: por donde va el volumen
	ld (ix+034h),012h		;4590   ; envolvente: en que parte esta
	ld a,(iy+001h)		;4594   ; la envolvente, desde el principio
	ld (ix+032h),a		;4597   ; envolvente: cuantos pasos
	ld a,(iy+000h)		;459a   ; instrumento: el ataque, cuanto cambia
	ld (ix+031h),a		;459d   ; envolvente: lo que cambia
	ld (ix+02fh),001h		;45a0   ; envolvente: los cuadros para el paso
	call pon_volumen_psg		;45a4   ; pon_volumen_psg: El volumen, al PSG
	bit 0,(ix+033h)		;45a7   ; si va con tono o con ruido
	call z,pon_tono		;45ab   ; pon_tono: El tono, al chip
	bit 7,(ix+033h)		;45ae   ; si va con tono o con ruido
	ret z			;45b2
	ex af,af'			;45b3
	dec a			;45b4   ; una nota de ruido: cada una con su tono
	and 00fh		;45b5
	add a,04eh		;45b7
	ld l,a			;45b9
	adc a,04ch		;45ba
	sub l			;45bc
	ld h,a			;45bd
	ld c,(hl)			;45be
	ld b,006h		;45bf
	jp pon_psg_musica		;45c1   ; pon_psg_musica: Un registro del PSG, si la voz no la tiene un ruido
empieza_portamento:		; Si la voz lleva portamento, lo prepara
	bit 3,(ix+00dh)		;45c4   ; ¿lleva portamento?
	ret z			;45c8
calcula_portamento:		; De cuanto se aparta y cuanto cambia en cada paso
	res 2,(ix+00dh)		;45c9   ; ¿el portamento ha acabado?
	ld e,(ix+02bh)		;45cd   ; portamento: lo deprisa que va
	ld h,(ix+021h)		;45d0   ; lo que hay hasta el semitono
	call por_8		;45d3   ; por_8: H por E: el resultado en HL
	bit 6,(ix+00ch)		;45d6   ; que voz es
	jr z,calcula_portamento_45E9		;45da
	ld a,(ix+010h)		;45dc   ; la octava
	or a			;45df
	jr z,calcula_portamento_45E9		;45e0
	ld b,a			;45e2
calcula_portamento_45E3:
	srl h		;45e3
	rr l		;45e5
	djnz calcula_portamento_45E3		;45e7
calcula_portamento_45E9:
	ld (ix+01dh),l		;45e9   ; el intervalo por el semitono
	ld (ix+01eh),h		;45ec   ; y su parte alta
	ld (ix+01fh),l		;45ef   ; lo que baja
	ld (ix+020h),h		;45f2   ; y su parte alta
	ld a,l			;45f5
	ld e,(ix+02ah)		;45f6   ; portamento: cuantos semitonos
	call por_8		;45f9   ; por_8: H por E: el resultado en HL
	ld h,a			;45fc
	ld c,l			;45fd
	ld b,h			;45fe
	call por_8		;45ff   ; por_8: H por E: el resultado en HL
	ld a,h			;4602
	add a,c			;4603
	ld e,a			;4604
	adc a,b			;4605
	sub e			;4606
	ld d,a			;4607
	ld a,l			;4608
	add a,080h		;4609
	ld (ix+01bh),a		;460b   ; 7.5 de redondeo
	ex de,hl			;460e
	ld bc,00000h		;460f
	adc hl,bc		;4612
	bit 7,(ix+02dh)		;4614   ; portamento: cada cuanto y hacia donde
	jr z,calcula_portamento_pon		;4618   ; calcula_portamento_pon: Lo apunta
	xor a			;461a
	sub l			;461b
	ld l,a			;461c
	sbc a,h			;461d
	sub l			;461e
	ld h,a			;461f
calcula_portamento_pon:		; Lo apunta
	ld (ix+019h),l		;4620   ; lo que se aparta del tono
	ld (ix+01ah),h		;4623   ; y su parte alta
	ld c,(ix+00dh)		;4626   ; como esta la voz
	res 4,c		;4629
	bit 6,(ix+02dh)		;462b   ; portamento: cada cuanto y hacia donde
	jr z,calcula_portamento_pon_4633		;462f
	set 4,c		;4631
calcula_portamento_pon_4633:
	ld a,(ix+029h)		;4633   ; portamento: lo que tarda en empezar
	ld (ix+02eh),a		;4636   ; portamento: los cuadros para el paso
	ld a,(ix+02ch)		;4639   ; portamento: cuantos pasos
	ld (ix+028h),a		;463c   ; los pasos que quedan
	set 5,c		;463f
	ld (ix+00dh),c		;4641   ; como esta la voz
	ret			;4644
calcula_tono:		; El tono de la nota, con su octava y lo que se desafine
	dec a			;4645
	ld b,a			;4646
	add a,a			;4647
	add a,b			;4648   ; tres bytes por nota
	bit 6,(ix+00ch)		;4649   ; que voz es
	jr nz,calcula_tono_psg		;464d   ; calcula_tono_psg: Lo mismo para el PSG: cada octava, la mitad
	add a,006h		;464f
	ld l,a			;4651
	adc a,04ch		;4652
	sub l			;4654
	ld h,a			;4655
	ld a,(hl)			;4656
	inc hl			;4657
	ld (ix+021h),a		;4658   ; lo que hay hasta el semitono
	ld a,(hl)			;465b
	inc hl			;465c
	ld h,(hl)			;465d
	ld l,a			;465e
	ld a,(ix+018h)		;465f   ; lo que se desafina
	ld e,a			;4662
	rla			;4663
	sbc a,a			;4664
	ld d,a			;4665
	add hl,de			;4666
	ld a,(ix+010h)		;4667   ; la octava
	add a,a			;466a
	or h			;466b
	ld (ix+016h),l		;466c   ; el tono de la nota
	ld (ix+017h),a		;466f   ; y su parte alta
	ret			;4672
calcula_tono_psg:		; Lo mismo para el PSG: cada octava, la mitad
	add a,02ah		;4673
	ld l,a			;4675
	adc a,04ch		;4676
	sub l			;4678
	ld h,a			;4679
	ld a,(hl)			;467a
	inc hl			;467b   ; tres bytes por nota
	ld (ix+021h),a		;467c   ; lo que hay hasta el semitono
	ld a,(hl)			;467f
	inc hl			;4680
	ld h,(hl)			;4681
	ld l,a			;4682
	ld a,(ix+018h)		;4683   ; lo que se desafina
	ld e,a			;4686
	rla			;4687
	sbc a,a			;4688
	ld d,a			;4689
	add hl,de			;468a
	ld a,(ix+010h)		;468b   ; la octava
	or a			;468e
	jr z,calcula_tono_psg_4698		;468f
	ld b,a			;4691
calcula_tono_psg_4692:
	srl h		;4692   ; una octava, la mitad
	rr l		;4694
	djnz calcula_tono_psg_4692		;4696
calcula_tono_psg_4698:
	ld (ix+016h),l		;4698   ; el tono de la nota
	ld (ix+017h),h		;469b   ; y su parte alta
	ret			;469e
pon_tono:		; El tono, al chip
	ld l,(ix+016h)		;469f   ; el tono de la nota
	ld h,(ix+017h)		;46a2   ; y su parte alta
	ld e,(ix+019h)		;46a5   ; lo que se aparta del tono
	ld d,(ix+01ah)		;46a8   ; y su parte alta
	add hl,de			;46ab
	ld a,(ix+00ch)		;46ac   ; que voz es
	bit 6,a		;46af
	jr nz,pon_tono_psg		;46b1   ; pon_tono_psg: Al PSG, dos registros
	add a,010h		;46b3
	ld b,a			;46b5
	ld c,l			;46b6
	call pon_fm		;46b7   ; pon_fm: Un registro del FM
	ld a,b			;46ba
	add a,010h		;46bb   ; a 0x20: octava, pedal y si suena
	ld b,a			;46bd
	ld a,(ix+011h)		;46be   ; como suena
	and 0c0h		;46c1   ; octava, pedal y si suena
	srl a		;46c3
	srl a		;46c5
	or h			;46c7
	ld c,a			;46c8
	jp pon_fm		;46c9   ; pon_fm: Un registro del FM
pon_tono_psg:		; Al PSG, dos registros
	and 003h		;46cc
	add a,a			;46ce   ; dos registros por voz
	ld b,a			;46cf
	ld c,l			;46d0
	call pon_psg_musica		;46d1   ; pon_psg_musica: Un registro del PSG, si la voz no la tiene un ruido
	inc b			;46d4
	ld c,h			;46d5
	jp pon_psg_musica		;46d6   ; pon_psg_musica: Un registro del PSG, si la voz no la tiene un ruido
suelta_nota:		; Suelta la nota
	res 6,(ix+011h)		;46d9   ; ¿esta sonando?
	bit 6,(ix+00ch)		;46dd   ; que voz es
	jp z,pon_tono		;46e1   ; pon_tono: El tono, al chip
	call ficha_instrumento		;46e4   ; ficha_instrumento: El instrumento de la voz, en IY
	ld a,(iy+006h)		;46e7   ; al soltar baja de golpe
	and 0f0h		;46ea
	ld b,a			;46ec
	ld a,(ix+030h)		;46ed   ; envolvente: por donde va el volumen
	sub b			;46f0
	jr nc,suelta_nota_46F4		;46f1
	xor a			;46f3
suelta_nota_46F4:
	ld (ix+030h),a		;46f4   ; envolvente: por donde va el volumen
	ld (ix+034h),001h		;46f7   ; envolvente: en que parte esta
	ld a,(iy+005h)		;46fb   ; se acabo de atacar
	ld (ix+032h),a		;46fe   ; envolvente: cuantos pasos
	ld a,(iy+004h)		;4701   ; instrumento: al soltar, cuanto cambia
	ld (ix+031h),a		;4704   ; envolvente: lo que cambia
	jp pon_volumen_psg		;4707   ; pon_volumen_psg: El volumen, al PSG
pon_volumen:		; El volumen y el instrumento, al FM
	ld a,(0578eh)		;470a   ; lo que se haya apagado
	srl a		;470d
	add a,(ix+00fh)		;470f   ; el volumen
	jr c,pon_volumen_4717		;4712
	jp p,pon_volumen_4719		;4714
pon_volumen_4717:
	ld a,07fh		;4717
pon_volumen_4719:
	rra			;4719
	rra			;471a
	rra			;471b
	and 00fh		;471c   ; y con el instrumento
	or (ix+014h)		;471e   ; el instrumento
	ld c,a			;4721
	ld a,(ix+00ch)		;4722   ; que voz es
	add a,030h		;4725   ; de numero a cifra
	ld b,a			;4727
	jp pon_fm		;4728   ; pon_fm: Un registro del FM
voz_cada_cuadro:		; Lo de cada cuadro: portamento, vibrato y envolvente
	ld a,(05790h)		;472b   ; 0x5790 si hay que volver a escribir los volumenes
	or a			;472e
	call nz,pon_volumen_voz		;472f   ; pon_volumen_voz: El volumen, al FM o al PSG
	bit 6,(ix+00ch)		;4732   ; que voz es
	jr z,voz_cada_cuadro_4744		;4736
	bit 0,(ix+033h)		;4738   ; ¿lleva tono?
	jp nz,envolvente		;473c   ; envolvente: La envolvente: ataque, caida y suelta
	ld a,(ix+034h)		;473f   ; envolvente: en que parte esta
	or a			;4742
	ret z			;4743
voz_cada_cuadro_4744:
	ld c,(ix+00dh)		;4744   ; como esta la voz
	bit 3,c		;4747
	jr z,vibrato		;4749   ; vibrato: El vibrato
	bit 2,c		;474b
	jr nz,vibrato		;474d   ; vibrato: El vibrato
	dec (ix+02eh)		;474f   ; portamento: los cuadros para el paso
	jp nz,envolvente_psg		;4752   ; envolvente_psg: Solo las voces del PSG llevan envolvente hecha a mano
	ld a,(ix+02dh)		;4755   ; portamento: cada cuanto y hacia donde
	and 01fh		;4758
	ld (ix+02eh),a		;475a   ; cada cuantos cuadros
	dec (ix+028h)		;475d   ; los pasos que quedan
	jr nz,portamento_vuelta_4783		;4760
	bit 5,(ix+02dh)		;4762   ; portamento: cada cuanto y hacia donde
	jr nz,portamento_vuelta		;4766   ; portamento_vuelta: Ida y vuelta
	set 2,c		;4768
	ld (ix+00dh),c		;476a   ; como esta la voz
	jp vibrato		;476d   ; vibrato: El vibrato
portamento_vuelta:		; Ida y vuelta
	ld a,(ix+02ch)		;4770   ; portamento: cuantos pasos
	ld (ix+028h),a		;4773   ; los pasos que quedan
	ld a,c			;4776
	xor 020h		;4777
	bit 5,a		;4779
	jr nz,portamento_vuelta_477F		;477b
	xor 010h		;477d
portamento_vuelta_477F:
	ld a,c			;477f
	ld (ix+00dh),c		;4780   ; como esta la voz
portamento_vuelta_4783:
	bit 4,c		;4783
	jp nz,tono_baja		;4785   ; tono_baja: El tono baja
	jp tono_sube		;4788   ; tono_sube: El tono sube
vibrato:		; El vibrato
	bit 6,c		;478b
	jp z,envolvente_psg		;478d   ; envolvente_psg: Solo las voces del PSG llevan envolvente hecha a mano
	dec (ix+01ch)		;4790   ; los cuadros para el vibrato
	jp nz,envolvente_psg		;4793   ; envolvente_psg: Solo las voces del PSG llevan envolvente hecha a mano
	bit 1,(ix+011h)		;4796   ; ¿ya ha empezado el vibrato?
	jr nz,vibrato_paso		;479a   ; vibrato_paso: Un paso
	bit 6,(ix+00ch)		;479c   ; que voz es
	jr nz,vibrato_psg		;47a0   ; ¿ya ha empezado?
	ld e,(ix+021h)		;47a2   ; lo que hay hasta el semitono
	ld h,(ix+023h)		;47a5   ; vibrato: lo que sube
	call por_8		;47a8   ; por_8: H por E: el resultado en HL
	ld (ix+01dh),l		;47ab   ; lo que sube
	ld (ix+01eh),h		;47ae   ; y su parte alta
	ld h,(ix+024h)		;47b1   ; vibrato: lo que baja
	call por_8		;47b4   ; por_8: H por E: el resultado en HL
	ld (ix+01fh),l		;47b7   ; lo que baja
	ld (ix+020h),h		;47ba   ; y su parte alta
	jp vibrato_empieza		;47bd   ; vibrato_empieza: Media vuelta para empezar
vibrato_psg:		; Sus tonos, para el PSG
	ld e,(ix+021h)		;47c0   ; lo que hay hasta el semitono
	ld h,(ix+023h)		;47c3   ; vibrato: lo que sube
	call por_8		;47c6   ; por_8: H por E: el resultado en HL
	push hl			;47c9
	ld e,(ix+024h)		;47ca   ; vibrato: lo que baja
	call por_8		;47cd   ; por_8: H por E: el resultado en HL
	pop de			;47d0
	ld a,(ix+010h)		;47d1   ; la octava
	or a			;47d4
	jr z,vibrato_psg_47E2		;47d5
	ld b,a			;47d7
vibrato_psg_47D8:
	srl d		;47d8   ; una octava, la mitad de los dos
	rr e		;47da
	srl h		;47dc
	rr l		;47de
	djnz vibrato_psg_47D8		;47e0
vibrato_psg_47E2:
	ld (ix+01fh),l		;47e2   ; lo que baja
	ld (ix+020h),h		;47e5   ; y su parte alta
	ld (ix+01dh),e		;47e8   ; lo que sube
	ld (ix+01eh),d		;47eb   ; y su parte alta
vibrato_empieza:		; Media vuelta para empezar
	set 7,c		;47ee
	ld b,(ix+026h)		;47f0   ; vibrato: cuantos pasos baja
	bit 7,(ix+027h)		;47f3   ; vibrato: cada cuanto, y hacia donde empieza
	jr nz,vibrato_empieza_47FE		;47f7
	res 7,c		;47f9
	ld b,(ix+025h)		;47fb   ; vibrato: cuantos pasos sube
vibrato_empieza_47FE:
	srl b		;47fe
	ld (ix+028h),b		;4800   ; los pasos que quedan
	ld (ix+01bh),080h		;4803   ; los decimales de lo que se aparta
	set 1,(ix+011h)		;4807   ; ¿ya ha empezado el vibrato?
vibrato_paso:		; Un paso
	ld a,(ix+027h)		;480b   ; vibrato: cada cuanto, y hacia donde empieza
	and 01fh		;480e
	ld (ix+01ch),a		;4810   ; los cuadros para el vibrato
	dec (ix+028h)		;4813   ; los pasos que quedan
	jr nz,vibrato_guarda		;4816   ; vibrato_guarda: Hacia donde va
	bit 7,c		;4818
	jr z,vibrato_paso_4823		;481a
	res 7,c		;481c
	ld a,(ix+025h)		;481e   ; vibrato: cuantos pasos sube
	jr vibrato_paso_4828		;4821
vibrato_paso_4823:
	set 7,c		;4823
	ld a,(ix+026h)		;4825   ; vibrato: cuantos pasos baja
vibrato_paso_4828:
	ld (ix+028h),a		;4828   ; los pasos que quedan
vibrato_guarda:		; Hacia donde va
	ld (ix+00dh),c		;482b   ; como esta la voz
	bit 7,c		;482e
	jr nz,tono_baja		;4830   ; tono_baja: El tono baja
tono_sube:		; El tono sube
	ld l,(ix+01dh)		;4832   ; lo que sube
	ld h,(ix+01eh)		;4835   ; y su parte alta
	ld a,(ix+01bh)		;4838   ; los decimales de lo que se aparta
	add a,l			;483b
	ld (ix+01bh),a		;483c   ; los decimales que se arrastran
	ld a,h			;483f
	adc a,000h		;4840
	jr z,envolvente_psg		;4842   ; envolvente_psg: Solo las voces del PSG llevan envolvente hecha a mano
	add a,(ix+019h)		;4844   ; lo que se aparta del tono
	ld e,a			;4847
	ld (ix+019h),a		;4848   ; lo que se aparta del tono
	adc a,(ix+01ah)		;484b   ; y su parte alta
	sub e			;484e
	ld (ix+01ah),a		;484f   ; y su parte alta
	jr tono_cambia		;4852   ; tono_cambia: Al chip
tono_baja:		; El tono baja
	ld l,(ix+01fh)		;4854   ; lo que baja
	ld h,(ix+020h)		;4857   ; y su parte alta
	ld a,(ix+01bh)		;485a   ; los decimales de lo que se aparta
	sub l			;485d
	ld (ix+01bh),a		;485e   ; los decimales de lo que se aparta
	ld a,h			;4861
	adc a,000h		;4862
	jr z,envolvente_psg		;4864   ; envolvente_psg: Solo las voces del PSG llevan envolvente hecha a mano
	ld e,a			;4866
	ld a,(ix+019h)		;4867   ; lo que se aparta del tono
	sub e			;486a
	ld (ix+019h),a		;486b   ; lo que se aparta del tono
	ld a,(ix+01ah)		;486e   ; y su parte alta
	sbc a,000h		;4871
	ld (ix+01ah),a		;4873   ; y su parte alta
tono_cambia:		; Al chip
	call pon_tono		;4876   ; pon_tono: El tono, al chip
envolvente_psg:		; Solo las voces del PSG llevan envolvente hecha a mano
	bit 6,(ix+00ch)		;4879   ; que voz es
	ret z			;487d
envolvente:		; La envolvente: ataque, caida y suelta
	dec (ix+02fh)		;487e   ; envolvente: los cuadros para el paso
	ret nz			;4881
	call ficha_instrumento		;4882   ; ficha_instrumento: El instrumento de la voz, en IY
	ld a,(iy+006h)		;4885   ; instrumento: cada cuantos cuadros, y lo que pierde al soltar
	and 00fh		;4888
	ld (ix+02fh),a		;488a   ; envolvente: los cuadros para el paso
	ld a,(ix+034h)		;488d   ; envolvente: en que parte esta
	and 00fh		;4890
	ret z			;4892
	ld a,(ix+030h)		;4893   ; el volumen de ahora
	ld d,a			;4896
	ld b,(ix+031h)		;4897   ; por donde va
	bit 0,b		;489a
	jr z,envolvente_48A7		;489c
	res 0,b		;489e   ; bit 0: baja
	sub b			;48a0
	jr nc,envolvente_48AB		;48a1
	xor a			;48a3
	jp envolvente_48AB		;48a4
envolvente_48A7:
	add a,b			;48a7
	jr nc,envolvente_48AB		;48a8
	sbc a,a			;48aa
envolvente_48AB:
	ld e,a			;48ab
	dec (ix+032h)		;48ac   ; envolvente: cuantos pasos
	jr nz,envolvente_48D3		;48af
	dec (ix+034h)		;48b1   ; envolvente: en que parte esta
	ld a,011h		;48b4
	cp (ix+034h)		;48b6   ; envolvente: en que parte esta
	jr nz,envolvente_48D3		;48b9
	ld a,(iy+003h)		;48bb   ; del ataque a la caida
	ld (ix+032h),a		;48be   ; envolvente: cuantos pasos
	ld a,(iy+002h)		;48c1   ; instrumento: la caida, cuanto cambia
	ld (ix+031h),a		;48c4   ; envolvente: lo que cambia
	ld a,(iy+007h)		;48c7   ; instrumento: el volumen con el que empieza y donde se queda
	and 0f0h		;48ca
	ld c,a			;48cc
	ld a,e			;48cd
	sub c			;48ce
	jr nc,envolvente_48D2		;48cf
	xor a			;48d1
envolvente_48D2:
	ld e,a			;48d2
envolvente_48D3:
	ld a,d			;48d3
	cp e			;48d4
	ret z			;48d5
	ld (ix+030h),e		;48d6   ; envolvente: por donde va el volumen
pon_volumen_psg:		; El volumen, al PSG
	ld a,(0578eh)		;48d9   ; 0x578E cuanto se ha bajado ya
	add a,(ix+00fh)		;48dc   ; el volumen
	jr c,pon_volumen_psg_48E4		;48df
	jp p,pon_volumen_psg_48E6		;48e1
pon_volumen_psg_48E4:
	ld a,07fh		;48e4
pon_volumen_psg_48E6:
	cpl			;48e6   ; en el PSG el volumen va al reves
	rra			;48e7
	rra			;48e8
	rra			;48e9
	and 00fh		;48ea
	ld e,a			;48ec
	ld a,(ix+030h)		;48ed   ; envolvente: por donde va el volumen
	and 0f0h		;48f0
	ld b,004h		;48f2   ; lo que quita la envolvente
pon_volumen_psg_48F4:
	add a,a			;48f4
	jr nc,pon_volumen_psg_48F8		;48f5
	add a,e			;48f7
pon_volumen_psg_48F8:
	djnz pon_volumen_psg_48F4		;48f8
	add a,00fh		;48fa
	rra			;48fc
	rra			;48fd
	rra			;48fe
	rra			;48ff
	and 00fh		;4900
	ld c,a			;4902
	ld a,(ix+00ch)		;4903   ; suma tantas veces como diga la envolvente
	and 003h		;4906
	add a,008h		;4908
	ld b,a			;490a
	jp pon_psg_musica		;490b   ; pon_psg_musica: Un registro del PSG, si la voz no la tiene un ruido
ficha_instrumento:		; El instrumento de la voz, en IY
	ld c,(ix+014h)		;490e   ; el instrumento
	ld b,(ix+015h)		;4911   ; y su parte alta
	defb 0fdh,069h	;ld iyl,c		;4914
	defb 0fdh,060h	;ld iyh,b		;4916
	ret			;4918
por_8:		; H por E: el resultado en HL
	ld l,000h		;4919
	ld d,l			;491b   ; ocho bits
	ld b,008h		;491c
por_8_491E:
	add hl,hl			;491e   ; suma si el bit es 1
	jr nc,por_8_4922		;491f
	add hl,de			;4921
por_8_4922:
	djnz por_8_491E		;4922
	ret			;4924
duracion:		; Lo que dura una nota, de la tabla de duraciones
	and 007h		;4925
	add a,(ix+00ah)		;4927   ; su tabla de duraciones
	ld e,a			;492a
	adc a,(ix+00bh)		;492b   ; y su parte alta
	sub e			;492e
	ld d,a			;492f
	ld a,(de)			;4930
	ret			;4931
tambores:		; Los tambores
	bit 0,(ix+00dh)		;4932   ; ¿ya ha acabado?
	ret nz			;4936
	ld a,(05790h)		;4937   ; 0x5790 si hay que volver a escribir los volumenes
	or a			;493a
	call nz,pon_volumen_tambores		;493b   ; los volumenes, otra vez
	ld a,(0578fh)		;493e   ; 0x578F si este cuadro no toca
	or a			;4941
	ret nz			;4942
	dec (ix+00eh)		;4943   ; los cuadros que le quedan a la nota
	ret nz			;4946
	ld l,(ix+000h)		;4947   ; por donde va la partitura
	ld h,(ix+001h)		;494a   ; y su parte alta
tambores_lee:		; Un byte de su partitura
	ld a,(hl)			;494d
	inc hl			;494e
	or a			;494f
	jp p,tambores_toca		;4950   ; tambores_toca: Un golpe: un bit por tambor
	ld bc,tambores_lee		;4953
	push bc			;4956
	cp 060h		;4957
	jp c,tambores_suelta		;4959   ; tambores_suelta: Suelta alguno
	cp 0c8h		;495c
	jp c,tambores_duracion		;495e   ; tambores_duracion: La duracion de los que no la traen
	cp 0cdh		;4961
	jp c,tambores_mas		;4963   ; tambores_mas: El volumen de uno, un poco mas o menos
	cp 0d2h		;4966
	jp c,tambores_volumen		;4968   ; tambores_volumen: El volumen de uno
tambores_orden:		; Las ordenes de los tambores, y las de la E0h en adelante de las voces
	and 00fh		;496b
	ld b,a			;496d
	add a,a			;496e
	add a,b			;496f
	ld (tambores_orden_4975+1),a		;4970   ; igual: por tres, dentro del `jr`
	ld a,(hl)			;4973
	inc hl			;4974
tambores_orden_4975:
	jr tambores_orden_4975		;4975
L_4977:
	jp o_duraciones		;4977   ; o_duraciones: Orden 0: que tabla de duraciones
L_497A:
	jp o_marca_mas		;497a   ; o_marca_mas: Orden 1: suma uno a una bandera
L_497D:
	jp o_marca_menos		;497d   ; o_marca_menos: Orden 2: resta uno
L_4980:
	jp o_marca		;4980   ; o_marca: Orden 3: pone una bandera
L_4983:
	jp o_si_marca		;4983   ; o_si_marca: Orden 4: salta si la bandera vale lo que se diga
L_4986:
	jp o_vueltas		;4986   ; o_vueltas: Orden 5: cuantas vueltas
L_4989:
	jp o_repite		;4989   ; o_repite: Orden 6: vuelve, si quedan vueltas
L_498C:
	jp o_ultima		;498c   ; o_ultima: Orden 7: salta en la ultima vuelta
L_498F:
	jp o_en_vuelta		;498f   ; o_en_vuelta: Orden 8: salta en la vuelta que se diga
L_4992:
	jp o_cuenta_mas		;4992   ; o_cuenta_mas: Orden 9: una vuelta mas
L_4995:
	jp o_cuenta_mas_2		;4995   ; o_cuenta_mas_2: Orden 10: lo mismo
L_4998:
	jp o_salta		;4998   ; o_salta: Orden 11: salta
L_499B:
	jp o_llama		;499b   ; o_llama: Orden 12: toca un trozo y vuelve
L_499E:
	jp o_llama_en_vuelta		;499e   ; o_llama_en_vuelta: Orden 13: lo mismo, en la vuelta que se diga
L_49A1:
	jp o_vuelve		;49a1   ; o_vuelve: Orden 14: vuelve
L_49A4:
	jp o_acaba		;49a4   ; o_acaba: Orden 15: la voz ha acabado; si no queda ninguna, calla
tambores_toca:		; Un golpe: un bit por tambor
	ld e,a			;49a7
	and 01fh		;49a8
	jr z,tambores_espera		;49aa   ; tambores_espera: Y cuanto se espera
	cpl			;49ac
	and 01fh		;49ad
	and (ix+015h)		;49af   ; y su parte alta
	or 020h		;49b2
	ld c,a			;49b4   ; los que se van a tocar, se sueltan antes
	ld b,00eh		;49b5
	call pon_fm		;49b7   ; pon_fm: Un registro del FM
	ld a,e			;49ba
	and 01fh		;49bb
	or 020h		;49bd
	or (ix+015h)		;49bf   ; y se tocan
	ld (ix+015h),a		;49c2   ; y su parte alta
	ld c,a			;49c5
	ld b,00eh		;49c6
	call pon_fm		;49c8   ; pon_fm: Un registro del FM
tambores_espera:		; Y cuanto se espera
	bit 5,e		;49cb
	jr z,tambores_espera_49D4		;49cd
	ld a,(hl)			;49cf
	inc hl			;49d0   ; bit 5: trae detras lo que dura
	jp tambores_espera_49D7		;49d1
tambores_espera_49D4:
	ld a,(ix+014h)		;49d4   ; el instrumento
tambores_espera_49D7:
	ld (ix+00eh),a		;49d7   ; los cuadros que le quedan a la nota
	ld (ix+000h),l		;49da   ; por donde va la partitura
	ld (ix+001h),h		;49dd   ; y su parte alta
	ret			;49e0
tambores_suelta:		; Suelta alguno
	cpl			;49e1
	and 01fh		;49e2
	and (ix+015h)		;49e4   ; y su parte alta
	or 020h		;49e7   ; los que no se han soltado
	ld (ix+015h),a		;49e9   ; y su parte alta
	ld c,a			;49ec
	ld b,00eh		;49ed
	jp pon_fm		;49ef   ; pon_fm: Un registro del FM
tambores_duracion:		; La duracion de los que no la traen
	call duracion		;49f2   ; duracion: Lo que dura una nota, de la tabla de duraciones
	ld (ix+014h),a		;49f5   ; el instrumento
	ret			;49f8
tambores_mas:		; El volumen de uno, un poco mas o menos
	sub 0c8h		;49f9
	ld c,a			;49fb
	ld b,000h		;49fc
	ld d,(hl)			;49fe
	inc hl			;49ff
	push hl			;4a00
	ld hl,05783h		;4a01   ; 0x5783 los cinco volumenes de los tambores
	add hl,bc			;4a04
	ld a,(hl)			;4a05
	and 00fh		;4a06   ; no menos que 0
	add a,d			;4a08
	jp p,tambores_mas_4A0D		;4a09
	xor a			;4a0c
tambores_mas_4A0D:
	cp 010h		;4a0d   ; ni mas que 15
	jr c,tambores_mas_4A13		;4a0f
	ld a,00fh		;4a11
tambores_mas_4A13:
	ld (hl),a			;4a13
	pop hl			;4a14
	jp pon_volumen_tambores		;4a15   ; pon_volumen_tambores: Los cinco volumenes, al chip
tambores_volumen:		; El volumen de uno
	sub 0cdh		;4a18
	ld c,a			;4a1a
	ld b,000h		;4a1b
	ld d,(hl)			;4a1d
	inc hl			;4a1e
	push hl			;4a1f
	ld hl,05783h		;4a20   ; 0x5783 los cinco volumenes de los tambores
	add hl,bc			;4a23
	ld (hl),d			;4a24
	pop hl			;4a25
pon_volumen_tambores:		; Los cinco volumenes, al chip
	push hl			;4a26
	ld a,(0578eh)		;4a27   ; lo que se haya apagado
	rrca			;4a2a
	rrca			;4a2b
	rrca			;4a2c
	rrca			;4a2d
	and 00fh		;4a2e
	ld e,a			;4a30
	ld hl,05783h		;4a31   ; 0x5783 los cinco volumenes de los tambores
	ld a,(hl)			;4a34
	inc hl			;4a35
	call volumen_tope		;4a36   ; volumen_tope: Con lo que se haya apagado, hasta 15
	ld c,a			;4a39
	ld b,036h		;4a3a   ; registro 36h: el bombo
	call pon_fm		;4a3c   ; pon_fm: Un registro del FM
	ld d,002h		;4a3f
pon_volumen_tambores_4A41:
	ld a,(hl)			;4a41
	inc hl			;4a42
	call volumen_tope		;4a43   ; volumen_tope: Con lo que se haya apagado, hasta 15
	add a,a			;4a46
	add a,a			;4a47
	add a,a			;4a48
	add a,a			;4a49
	ld c,a			;4a4a
	ld a,(hl)			;4a4b
	inc hl			;4a4c
	call volumen_tope		;4a4d   ; volumen_tope: Con lo que se haya apagado, hasta 15
	or c			;4a50
	ld c,a			;4a51
	inc b			;4a52
	call pon_fm		;4a53   ; pon_fm: Un registro del FM
	dec d			;4a56
	jr nz,pon_volumen_tambores_4A41		;4a57
	pop hl			;4a59
	ret			;4a5a
volumen_tope:		; Con lo que se haya apagado, hasta 15
	add a,e			;4a5b
	cp 010h		;4a5c
	ret c			;4a5e
	ld a,00fh		;4a5f
	ret			;4a61
o_duraciones:		; Orden 0: que tabla de duraciones
	add a,a			;4a62
	add a,a			;4a63
	add a,a			;4a64
	ld de,(05797h)		;4a65   ; ocho duraciones por tabla
	add a,e			;4a69
	ld e,a			;4a6a   ; ocho bytes por tabla
	ld (ix+00ah),a		;4a6b   ; su tabla de duraciones
	adc a,d			;4a6e
	sub e			;4a6f
	ld (ix+00bh),a		;4a70   ; y su parte alta
	ret			;4a73
o_marca_mas:		; Orden 1: suma uno a una bandera
	push hl			;4a74
	add a,015h		;4a75   ; las banderas estan en 0x4015
	ld l,a			;4a77
	adc a,040h		;4a78
	sub l			;4a7a
	ld h,a			;4a7b
	inc (hl)			;4a7c   ; una mas
	pop hl			;4a7d
	ret			;4a7e
o_marca_menos:		; Orden 2: resta uno
	push hl			;4a7f
	add a,015h		;4a80   ; las banderas estan en 0x4015
	ld l,a			;4a82
	adc a,040h		;4a83
	sub l			;4a85
	ld h,a			;4a86
	dec (hl)			;4a87   ; una menos
	pop hl			;4a88
	ret			;4a89
o_marca:		; Orden 3: pone una bandera
	ld e,(hl)			;4a8a
	inc hl			;4a8b
	push hl			;4a8c
	add a,015h		;4a8d   ; las banderas estan en 0x4015
	ld l,a			;4a8f
	adc a,040h		;4a90
	sub l			;4a92
	ld h,a			;4a93
	ld (hl),e			;4a94   ; lo que se diga
	pop hl			;4a95
	ret			;4a96
o_si_marca:		; Orden 4: salta si la bandera vale lo que se diga
	ld c,a			;4a97
	ld a,(hl)			;4a98
	inc hl			;4a99
	ld e,(hl)			;4a9a
	inc hl			;4a9b   ; que bandera, cuanto y a donde
	ld d,(hl)			;4a9c
	inc hl			;4a9d
	push hl			;4a9e
	ld b,000h		;4a9f
	ld hl,04015h		;4aa1   ; 0x4015 las banderas de la partitura
	add hl,bc			;4aa4
	cp (hl)			;4aa5
	pop hl			;4aa6
	ret nz			;4aa7
	ld hl,(05791h)		;4aa8   ; 0x5791 la partitura
	add hl,de			;4aab
	ret			;4aac
o_vueltas:		; Orden 5: cuantas vueltas
	ld c,a			;4aad
	and 003h		;4aae
	add a,006h		;4ab0   ; el contador, dentro de la instruccion
	ld (04abbh),a		;4ab2
	srl c		;4ab5
	srl c		;4ab7
	ld (ix+006h),c		;4ab9   ; cuantas vueltas quedan
	ret			;4abc
o_repite:		; Orden 6: vuelve, si quedan vueltas
	ld e,a			;4abd
	ld d,(hl)			;4abe
	inc hl			;4abf
	ld a,d			;4ac0
	rlca			;4ac1   ; los dos bits de arriba: que contador
	rlca			;4ac2
	and 003h		;4ac3
	add a,006h		;4ac5
	ld (04acch),a		;4ac7   ; dentro de la instruccion que descuenta
	dec (ix+006h)		;4aca   ; cuantas vueltas quedan
	ret z			;4acd
	ld a,d			;4ace
	and 03fh		;4acf   ; la direccion son los otros 14 bits
	ld d,a			;4ad1
o_salta_a:		; Salta
	ld hl,(05791h)		;4ad2   ; 0x5791 la partitura
	add hl,de			;4ad5   ; cuenta desde el principio de la partitura
	ret			;4ad6
o_ultima:		; Orden 7: salta en la ultima vuelta
	ld e,a			;4ad7
	ld d,(hl)			;4ad8
	inc hl			;4ad9
	ld a,d			;4ada
	rlca			;4adb
	rlca			;4adc
	and 003h		;4add
	add a,006h		;4adf
	ld (04ae6h),a		;4ae1
	dec (ix+006h)		;4ae4   ; cuantas vueltas quedan
	ret nz			;4ae7
	ld a,d			;4ae8
	and 03fh		;4ae9
	ld d,a			;4aeb
	ld hl,(05791h)		;4aec   ; 0x5791 la partitura
	add hl,de			;4aef
	ret			;4af0
o_en_vuelta:		; Orden 8: salta en la vuelta que se diga
	ld b,a			;4af1
	ld e,(hl)			;4af2
	inc hl			;4af3
	ld d,(hl)			;4af4
	inc hl			;4af5
	ld a,d			;4af6
	rlca			;4af7
	rlca			;4af8
	and 003h		;4af9
	add a,006h		;4afb
	ld (04b03h),a		;4afd
	ld a,b			;4b00
	cp (ix+006h)		;4b01   ; cuantas vueltas quedan
	ret nz			;4b04
	ld a,d			;4b05
	and 03fh		;4b06
	ld d,a			;4b08
	ld hl,(05791h)		;4b09   ; 0x5791 la partitura
	add hl,de			;4b0c
	ret			;4b0d
o_cuenta_mas:		; Orden 9: una vuelta mas
	add a,006h		;4b0e
	ld (04b15h),a		;4b10
	inc (ix+006h)		;4b13   ; cuantas vueltas quedan
	ret			;4b16
o_cuenta_mas_2:		; Orden 10: lo mismo
	add a,006h		;4b17
	ld (04b1eh),a		;4b19
	inc (ix+006h)		;4b1c   ; cuantas vueltas quedan
	ret			;4b1f
o_salta:		; Orden 11: salta
	ld e,a			;4b20
	ld d,(hl)			;4b21
	ld hl,(05791h)		;4b22   ; 0x5791 la partitura
	add hl,de			;4b25
	ret			;4b26
o_llama:		; Orden 12: toca un trozo y vuelve
	ld e,a			;4b27
	ld d,(hl)			;4b28
	inc hl			;4b29
o_llama_4B2A:
	ld (ix+002h),l		;4b2a   ; a donde se vuelve
	ld (ix+003h),h		;4b2d   ; aqui se vuelve
	ld c,(ix+00ah)		;4b30   ; su tabla de duraciones
	ld b,(ix+00bh)		;4b33   ; y su parte alta
	ld (ix+004h),c		;4b36   ; cuenta desde el principio de la partitura
	ld (ix+005h),b		;4b39   ; y su parte alta
	ld hl,(05791h)		;4b3c   ; 0x5791 la partitura
	add hl,de			;4b3f
	ret			;4b40
o_llama_en_vuelta:		; Orden 13: lo mismo, en la vuelta que se diga
	ld b,a			;4b41
	ld e,(hl)			;4b42
	inc hl			;4b43
	ld d,(hl)			;4b44
	inc hl			;4b45
	ld a,d			;4b46
	rlca			;4b47   ; los dos bits de arriba: que contador
	rlca			;4b48
	and 003h		;4b49
	add a,006h		;4b4b   ; el registro de la ficha: del 6 al 9
	ld (04b53h),a		;4b4d   ; dentro de la instruccion que compara
	ld a,b			;4b50
	cp (ix+006h)		;4b51   ; cuantas vueltas quedan
	ret nz			;4b54
	ld a,d			;4b55
	and 03fh		;4b56   ; la direccion son los otros 14 bits
	ld d,a			;4b58
	jr o_llama_4B2A		;4b59
o_vuelve:		; Orden 14: vuelve
	ld l,(ix+002h)		;4b5b   ; a donde se vuelve
	ld h,(ix+003h)		;4b5e   ; y su parte alta
	ld e,(ix+004h)		;4b61   ; las duraciones que habia
	ld d,(ix+005h)		;4b64   ; y su parte alta
	ld (ix+00ah),e		;4b67   ; su tabla de duraciones
	ld (ix+00bh),d		;4b6a   ; y su parte alta
	ret			;4b6d
o_acaba:		; Orden 15: la voz ha acabado; si no queda ninguna, calla
	pop de			;4b6e
	set 0,(ix+00dh)		;4b6f   ; ¿ya ha acabado?
	ld b,(ix+00ch)		;4b73   ; que voz es
	ld a,009h		;4b76
	bit 6,b		;4b78   ; el PSG va detras
	jr nz,o_acaba_4B83		;4b7a
	ld a,00ch		;4b7c
	bit 7,b		;4b7e
	jr nz,o_acaba_4B83		;4b80
	xor a			;4b82
o_acaba_4B83:
	ld c,a			;4b83
	ld hl,00001h		;4b84
	ld a,b			;4b87
	and 00fh		;4b88   ; que voz
	add a,c			;4b8a
	jr z,o_acaba_4B91		;4b8b
	ld b,a			;4b8d
o_acaba_4B8E:
	add hl,hl			;4b8e   ; un bit por voz
	djnz o_acaba_4B8E		;4b8f
o_acaba_4B91:
	ld de,(0579bh)		;4b91   ; 0x579B que voces han acabado, un bit cada una
	ld a,d			;4b95
	or h			;4b96
	ld d,a			;4b97   ; se apunta la que ha acabado
	ld a,e			;4b98
	or l			;4b99
	ld e,a			;4b9a
	ld (0579bh),de		;4b9b   ; ¿han acabado todas?
	ld hl,01fffh		;4b9f
	sbc hl,de		;4ba2
	ret nz			;4ba4
	ld a,03fh		;4ba5
	ld (04010h),a		;4ba7   ; 0x4010 si no hay musica
	jp calla_fm		;4baa   ; calla_fm: Suelta las voces de FM y cierra el PSG
pon_mezclador:		; El registro 7 del PSG: lo de la musica y lo del ruido
	ld c,000h		;4bad
	ld a,(04013h)		;4baf   ; 0x4013 el registro 7 del PSG, para el ruido
	ld b,a			;4bb2
	ld a,(04022h)		;4bb3   ; 0x4022 el registro 7 del PSG, para la musica
	ld e,a			;4bb6
	ld d,009h		;4bb7   ; tres voces
	ld a,003h		;4bb9
mezcla_voz:		; Una voz: si la tiene un ruido, manda el ruido
	push af			;4bbb
	ld a,b			;4bbc   ; ¿esta ocupada por un ruido?
	and d			;4bbd
	cp d			;4bbe
	jr nz,mezcla_voz_4BC3		;4bbf
	ld a,e			;4bc1
	and d			;4bc2   ; lo que pide la musica
mezcla_voz_4BC3:
	or c			;4bc3
	ld c,a			;4bc4
	rlc d		;4bc5   ; el bit de la voz siguiente
	pop af			;4bc7
	dec a			;4bc8
	jr nz,mezcla_voz		;4bc9   ; mezcla_voz: Una voz: si la tiene un ruido, manda el ruido
	set 7,c		;4bcb   ; el bit 7, siempre a 1
	ld b,007h		;4bcd
	jp pon_psg		;4bcf   ; pon_psg: Un registro del PSG: B cual, C cuanto
pon_psg_musica:		; Un registro del PSG, si la voz no la tiene un ruido
	call apunta_psg		;4bd2   ; apunta_psg: Y su copia, para cuando acabe el ruido
	bit 0,(ix+035h)		;4bd5   ; ¿la tiene un ruido?
	ret nz			;4bd9
	ld a,b			;4bda   ; el registro 6 es el del ruido
	cp 006h		;4bdb
	jr nz,pon_psg		;4bdd   ; pon_psg: Un registro del PSG: B cual, C cuanto
	ld a,(04026h)		;4bdf   ; 0x4026 si el ruido lleva ruido blanco
	or a			;4be2
	ret nz			;4be3
pon_psg:		; Un registro del PSG: B cual, C cuanto
	ld a,b			;4be4
	out (0a0h),a		;4be5
	ld a,c			;4be7
	out (0a1h),a		;4be8
	ret			;4bea
apunta_psg:		; Y su copia, para cuando acabe el ruido
	push hl			;4beb
	ld a,b			;4bec
	add a,01bh		;4bed   ; la copia esta en 0x401B
	ld l,a			;4bef
	adc a,040h		;4bf0
	sub l			;4bf2
	ld h,a			;4bf3
	ld (hl),c			;4bf4   ; lo apunta
	pop hl			;4bf5
	ret			;4bf6
pon_fm:		; Un registro del FM
	ex (sp),hl			;4bf7   ; una espera: el FM es lento
	ex (sp),hl			;4bf8
	nop			;4bf9
	nop			;4bfa
	ld a,b			;4bfb
	out (07ch),a		;4bfc   ; por los puertos 7Ch y 7Dh
	ex (sp),hl			;4bfe
	ex (sp),hl			;4bff
	nop			;4c00
	nop			;4c01
	ld a,c			;4c02
	out (07dh),a		;4c03
	ret			;4c05

; ----------------------------------------------------------------------
; DATOS notas_fm: Las doce notas del FM: lo que hay hasta la siguiente, y el
;   tono
;   0x4c06..0x4c2a  (36 bytes)
DATA_notas_fm:
	defb 00bh,0abh,000h	; 4c06
	defb 00ah,0b6h,000h	; 4c09
	defb 00ch,0c0h,000h	; 4c0c
	defb 00ch,0cch,000h	; 4c0f
	defb 00dh,0d8h,000h	; 4c12
	defb 00dh,0e5h,000h	; 4c15
	defb 00fh,0f2h,000h	; 4c18
	defb 00fh,001h,001h	; 4c1b
	defb 010h,010h,001h	; 4c1e
	defb 012h,020h,001h	; 4c21
	defb 012h,032h,001h	; 4c24
	defb 014h,044h,001h	; 4c27

; ----------------------------------------------------------------------
; DATOS notas_psg: Las del PSG
;   0x4c2a..0x4c4e  (36 bytes)
DATA_notas_psg:
	defb 0c0h,05ch,00dh	; 4c2a
	defb 0b4h,09ch,00ch	; 4c2d
	defb 0ach,0e8h,00bh	; 4c30
	defb 0a1h,03ch,00bh	; 4c33
	defb 099h,09bh,00ah	; 4c36
	defb 090h,002h,00ah	; 4c39
	defb 087h,072h,009h	; 4c3c
	defb 080h,0ebh,008h	; 4c3f
	defb 079h,06bh,008h	; 4c42
	defb 072h,0f2h,007h	; 4c45
	defb 06ch,080h,007h	; 4c48
	defb 066h,014h,007h	; 4c4b

; ----------------------------------------------------------------------
; DATOS tonos_ruido: El tono del ruido para cada nota
;   0x4c4e..0x4c5a  (12 bytes)
DATA_tonos_ruido:
	defb 000h,001h,004h,007h,00ah,00dh,010h,013h,016h,019h,01ch,01fh	; 4c4e  ............

; ----------------------------------------------------------------------
; DATOS registros_tambores: Los seis registros del tono de los tambores
;   0x4c5a..0x4c60  (6 bytes)
DATA_registros_tambores:
	defb 016h,017h,018h,026h,027h,028h	; 4c5a

; ======================================================================
; CODIGO 0x4c60..0x5006  (934 bytes)
; ======================================================================


ruidos:		; Los ruidos, en las tres voces del PSG
	ld a,(0400ch)		;4c60   ; 0x400C el ruido que se pide
	or a			;4c63
	jp z,ruido_sigue		;4c64   ; ¿se pide alguno?
	ld d,a			;4c67
	and 07fh		;4c68
	ld e,a			;4c6a
	inc e			;4c6b
	xor a			;4c6c
	ld (0400ch),a		;4c6d   ; 0x400C el ruido que se pide
	ld a,(04012h)		;4c70   ; 0x4012 lo que manda el ruido que suena
	cp e			;4c73
	jp nc,ruido_sigue		;4c74   ; el que suena manda mas
	dec e			;4c77
	ld a,e			;4c78
	ld (04012h),a		;4c79   ; 0x4012 lo que manda el ruido que suena
	ld a,d			;4c7c
	or a			;4c7d
	ld hl,(0400dh)		;4c7e   ; 0x400D donde esta el ruido que se pide con el bit 7
	jp m,ruido_empieza		;4c81   ; dos bytes por ruido
	dec a			;4c84
	add a,a			;4c85
	ld c,a			;4c86
	ld b,000h		;4c87
	ld hl,0551dh		;4c89   ; 0x551D donde esta cada ruido
	add hl,bc			;4c8c
	ld a,(hl)			;4c8d
	inc hl			;4c8e
	ld h,(hl)			;4c8f
	ld l,a			;4c90
ruido_empieza:		; Lee su cabecera
	ld a,0ffh		;4c91
	ld (04011h),a		;4c93   ; 0x4011 si hay un ruido en marcha
	ld a,(hl)			;4c96
	inc hl			;4c97
	ld (04013h),a		;4c98   ; el bit 7: esta fuera de la tabla
	ld b,a			;4c9b
	inc hl			;4c9c
	ld a,b			;4c9d
	and 038h		;4c9e
	cp 038h		;4ca0
	ld a,000h		;4ca2   ; 38h: sin ruido blanco
	jr z,ruido_voces		;4ca4   ; ruido_voces: Que voces ocupa
	ld a,(hl)			;4ca6
	inc hl			;4ca7
	ld b,a			;4ca8
	and 01fh		;4ca9
	ld (05025h),a		;4cab   ; 0x5025 el tono del ruido
	ld a,b			;4cae
	rrca			;4caf
	rrca			;4cb0
	rrca			;4cb1
	rrca			;4cb2
	rrca			;4cb3
	and 003h		;4cb4
	ld (05026h),a		;4cb6   ; 0x5026 como cambia el ruido blanco
	ld e,(hl)			;4cb9
	inc hl			;4cba
	ld a,e			;4cbb
	rlca			;4cbc
	sbc a,a			;4cbd
	ld d,a			;4cbe
	ld (05032h),de		;4cbf   ; 0x5032 lo que cambia
	ld a,(hl)			;4cc3
	inc hl			;4cc4
	ld (05031h),a		;4cc5   ; 0x5031 lo que tarda en cambiar
	xor a			;4cc8
	ld (05030h),a		;4cc9   ; 0x5030 la cuenta del cambio
	dec a			;4ccc
ruido_voces:		; Que voces ocupa
	ld (04026h),a		;4ccd   ; 0x4026 si el ruido lleva ruido blanco
	push hl			;4cd0
	call devuelve_psg		;4cd1   ; devuelve_psg: Los registros, como los llevaba la musica
	call pon_mezclador		;4cd4   ; pon_mezclador: El registro 7 del PSG: lo de la musica y lo del ruido
	pop hl			;4cd7
	ld ix,05037h		;4cd8   ; 0x5037 las tres voces del ruido
	ld iy,0501eh		;4cdc   ; 0x501E donde se dice que una voz esta ocupada por un ruido
	ld a,(04013h)		;4ce0   ; donde se apunta que voz esta ocupada
	ld c,a			;4ce3
	ld b,000h		;4ce4
	ld a,003h		;4ce6
ruido_voces_4CE8:
	ex af,af'			;4ce8
	xor a			;4ce9   ; de las tres voces, las que diga el primer byte
	rr c		;4cea
	jr nc,ruido_voces_4CF2		;4cec
	bit 2,c		;4cee
	jr nz,ruido_voces_4D0B		;4cf0   ; de dos voces, las que diga el primer byte
ruido_voces_4CF2:
	ld (ix+00fh),a		;4cf2   ; por que cuarto de la nota va
	ld (ix+010h),a		;4cf5   ; los cuadros que lleva en ese cuarto
	cpl			;4cf8
	ld e,(iy+000h)		;4cf9   ; la voz, para el ruido
	ld d,(iy+001h)		;4cfc   ; lo que cambia el tono
	ld (de),a			;4cff
	inc b			;4d00
	ld (ix+011h),l		;4d01   ; la nota que sigue
	ld (ix+012h),h		;4d04   ; y su parte alta
	ld de,00007h		;4d07
	add hl,de			;4d0a
ruido_voces_4D0B:
	ld (ix+00eh),a		;4d0b   ; ¿esta voz lleva ruido?
	ld de,00013h		;4d0e
	add ix,de		;4d11   ; 19 bytes por ficha
	inc iy		;4d13
	inc iy		;4d15
	ex af,af'			;4d17
	dec a			;4d18
	jr nz,ruido_voces_4CE8		;4d19   ; siete bytes por nota
	ld a,b			;4d1b
	add a,a			;4d1c
	add a,a			;4d1d
	add a,a			;4d1e
	sub b			;4d1f
	ld l,a			;4d20
	xor a			;4d21
	ld h,a			;4d22
	ld (05034h),hl		;4d23   ; 0x5034 lo que hay que saltar para la nota siguiente
ruido_sigue:		; El que este sonando
	ld a,(04011h)		;4d26   ; 0x4011 si hay un ruido en marcha
	or a			;4d29
	ret z			;4d2a
	xor a			;4d2b
	ld (05036h),a		;4d2c   ; 0x5036 si queda alguna voz del ruido
	ld a,(04026h)		;4d2f   ; 0x4026 si el ruido lleva ruido blanco
	or a			;4d32
	jr z,ruido_cada_voz		;4d33   ; ruido_cada_voz: Las tres voces
	ld ix,05026h		;4d35   ; 0x5026 como cambia el ruido blanco
	call ruido_cambia		;4d39   ; ruido_cambia: El cambio de tono de este cuadro
	ld hl,(0502dh)		;4d3c   ; 0x502D cuanto ha cambiado ya
	ld a,(05025h)		;4d3f   ; 0x5025 el tono del ruido
	ld e,a			;4d42
	ld d,000h		;4d43
	call suma_tope		;4d45   ; el registro 6 llega a 31
	ld a,l			;4d48
	cp 020h		;4d49   ; el registro 6 llega a 31
	jr c,ruido_sigue_4D4F		;4d4b
	ld a,01fh		;4d4d
ruido_sigue_4D4F:
	ld c,a			;4d4f
	ld b,006h		;4d50
	call pon_psg		;4d52   ; pon_psg: Un registro del PSG: B cual, C cuanto
ruido_cada_voz:		; Las tres voces
	ld ix,05037h		;4d55   ; 0x5037 las tres voces del ruido
	xor a			;4d59
	ld (05024h),a		;4d5a   ; 0x5024 de que voz del PSG se trata
ruido_cada_voz_4D5D:
	ld a,(ix+00eh)		;4d5d   ; ¿esta voz lleva ruido?
	or a			;4d60
	jp z,ruido_otra_voz		;4d61   ; ruido_otra_voz: La siguiente
	ld e,(ix+011h)		;4d64   ; la nota que sigue
	ld d,(ix+012h)		;4d67   ; y su parte alta
	defb 0fdh,06bh	;ld iyl,e		;4d6a
	defb 0fdh,062h	;ld iyh,d		;4d6c
	ld a,(ix+00fh)		;4d6e   ; por que cuarto de la nota va
	or (ix+010h)		;4d71   ; los cuadros que lleva en ese cuarto
	call z,ruido_nota		;4d74   ; ruido_nota: Prepara el cambio de tono de una nota
	ld a,(ix+00fh)		;4d77   ; por que cuarto de la nota va
	cp 004h		;4d7a
	jr c,ruido_volumen		;4d7c   ; cuatro cuartos por nota
	ld c,009h		;4d7e
	ld a,(05024h)		;4d80   ; 0x5024 de que voz del PSG se trata
	or a			;4d83
	jr z,ruido_cierra_voz		;4d84   ; ruido_cierra_voz: Se ha acabado: cierra la voz
	rlc c		;4d86
	dec a			;4d88
	jr z,ruido_cierra_voz		;4d89   ; ruido_cierra_voz: Se ha acabado: cierra la voz
	rlc c		;4d8b
ruido_cierra_voz:		; Se ha acabado: cierra la voz
	ld a,(04013h)		;4d8d   ; 0x4013 el registro 7 del PSG, para el ruido
	or c			;4d90   ; el bit de esa voz, cerrado
	ld (04013h),a		;4d91   ; 0x4013 el registro 7 del PSG, para el ruido
	call pon_mezclador		;4d94   ; pon_mezclador: El registro 7 del PSG: lo de la musica y lo del ruido
	xor a			;4d97
	jr ruido_pinta		;4d98   ; ruido_pinta: Al chip, y a la nota siguiente si toca
ruido_volumen:		; El volumen del cuarto de la nota que toque
	ld b,a			;4d9a
	ld a,(04011h)		;4d9b   ; 0x4011 si hay un ruido en marcha
	ld (05036h),a		;4d9e   ; 0x5036 si queda alguna voz del ruido
	srl b		;4da1
	push af			;4da3   ; dos volumenes por byte
	ld a,b			;4da4
	add a,005h		;4da5
	ld l,a			;4da7   ; dos volumenes por byte
	ld h,000h		;4da8
	defb 0fdh,04dh	;ld c,iyl		;4daa
	defb 0fdh,044h	;ld b,iyh		;4dac
	add hl,bc			;4dae
	ld b,(hl)			;4daf
	pop af			;4db0
	ld a,b			;4db1
	jr nc,ruido_pinta		;4db2   ; ruido_pinta: Al chip, y a la nota siguiente si toca
	rrca			;4db4
	rrca			;4db5
	rrca			;4db6
	rrca			;4db7
ruido_pinta:		; Al chip, y a la nota siguiente si toca
	and 00fh		;4db8
	ld c,a			;4dba
	ld a,(05024h)		;4dbb   ; 0x5024 de que voz del PSG se trata
	add a,008h		;4dbe
	ld b,a			;4dc0
	call pon_psg		;4dc1   ; pon_psg: Un registro del PSG: B cual, C cuanto
	call ruido_cambia		;4dc4   ; ruido_cambia: El cambio de tono de este cuadro
	inc (ix+010h)		;4dc7   ; un cuadro mas
	ld a,(ix+010h)		;4dca   ; los cuadros que lleva en ese cuarto
	cp (iy+004h)		;4dcd   ; cuantos cuadros dura cada cuarto
	jr nz,ruido_tono		;4dd0   ; ruido_tono: El tono, con lo que haya cambiado
	inc (ix+00fh)		;4dd2   ; ¿se ha acabado el cuarto?
	ld (ix+010h),000h		;4dd5   ; los cuadros que lleva en ese cuarto
	ld a,(ix+00fh)		;4dd9   ; por que cuarto de la nota va
	cp 004h		;4ddc   ; un cuarto mas
	jr nc,ruido_pinta_4DEF		;4dde
	bit 7,(iy+003h)		;4de0   ; ¿el cambio vuelve a empezar en cada cuarto?
	jr z,ruido_tono		;4de4   ; ruido_tono: El tono, con lo que haya cambiado
	ld (ix+00ah),000h		;4de6   ; ¿el cambio vuelve a empezar?
	call ruido_cambia		;4dea   ; ruido_cambia: El cambio de tono de este cuadro
	jr ruido_tono		;4ded   ; ruido_tono: El tono, con lo que haya cambiado
ruido_pinta_4DEF:
	bit 7,(iy+000h)		;4def   ; ¿es la ultima nota?
	jr nz,ruido_tono		;4df3   ; era la ultima
	defb 0fdh,05dh	;ld e,iyl		;4df5
	defb 0fdh,054h	;ld d,iyh		;4df7
	ld hl,(05034h)		;4df9   ; 0x5034 lo que hay que saltar para la nota siguiente
	add hl,de			;4dfc
	ld (ix+011h),l		;4dfd   ; la nota que sigue
	ld (ix+012h),h		;4e00   ; y su parte alta
	ld (ix+00fh),000h		;4e03   ; por que cuarto de la nota va
ruido_tono:		; El tono, con lo que haya cambiado
	ld a,(iy+003h)		;4e07   ; la nota y la octava
	ld b,a			;4e0a
	and 00fh		;4e0b   ; las doce notas
	add a,a			;4e0d
	ld l,a			;4e0e
	ld h,000h		;4e0f   ; las doce notas
	ld de,05006h		;4e11   ; 0x5006 Las doce notas, para los ruidos
	add hl,de			;4e14
	ld e,(hl)			;4e15
	inc hl			;4e16
	ld d,(hl)			;4e17
	ld l,(ix+007h)		;4e18   ; cuanto ha cambiado ya
	ld h,(ix+008h)		;4e1b   ; y su parte alta
	call suma_tope		;4e1e   ; suma_tope: Suma, sin bajar de cero
	ld a,b			;4e21
	rra			;4e22
	rra			;4e23
	rra			;4e24
	rra			;4e25
	and 007h		;4e26
	jr z,ruido_tono_tope		;4e28   ; ruido_tono_tope: Como mucho, FFFh
	ld b,a			;4e2a
ruido_tono_4E2B:
	srl h		;4e2b   ; una octava, la mitad
	rr l		;4e2d
	djnz ruido_tono_4E2B		;4e2f
ruido_tono_tope:		; Como mucho, FFFh
	ld a,h			;4e31
	and 0f0h		;4e32
	jr z,ruido_tono_tope_4E39		;4e34
	ld hl,00fffh		;4e36
ruido_tono_tope_4E39:
	ld a,(05024h)		;4e39   ; 0x5024 de que voz del PSG se trata
	add a,a			;4e3c
	ld b,a			;4e3d
	ld c,l			;4e3e
	call pon_psg		;4e3f   ; dos registros por voz
	inc b			;4e42
	ld c,h			;4e43
	call pon_psg		;4e44   ; pon_psg: Un registro del PSG: B cual, C cuanto
ruido_otra_voz:		; La siguiente
	ld bc,00013h		;4e47
	add ix,bc		;4e4a
	ld hl,05024h		;4e4c   ; 0x5024 de que voz del PSG se trata
	inc (hl)			;4e4f
	ld a,(hl)			;4e50
	cp 003h		;4e51
	jp nz,ruido_cada_voz_4D5D		;4e53
	ld a,(05036h)		;4e56   ; 0x5036 si queda alguna voz del ruido
	ld (04011h),a		;4e59   ; 0x4011 si hay un ruido en marcha
	or a			;4e5c
	ret nz			;4e5d
	ld (04012h),a		;4e5e   ; 0x4012 lo que manda el ruido que suena
	ld (04026h),a		;4e61   ; 0x4026 si el ruido lleva ruido blanco
devuelve_psg:		; Los registros, como los llevaba la musica
	ld hl,0401bh		;4e64   ; 0x401B los once registros del PSG, los de la musica
	ld b,000h		;4e67
devuelve_psg_4E69:
	ld c,(hl)			;4e69
	inc hl			;4e6a
	call pon_psg		;4e6b   ; pon_psg: Un registro del PSG: B cual, C cuanto
	inc b			;4e6e
	ld a,b			;4e6f
	cp 00bh		;4e70
	jr nz,devuelve_psg_4E69		;4e72
	ld hl,0501eh		;4e74   ; 0x501E donde se dice que una voz esta ocupada por un ruido
	xor a			;4e77
	ld b,003h		;4e78
devuelve_psg_4E7A:
	ld e,(hl)			;4e7a   ; las voces, otra vez para la musica
	inc hl			;4e7b
	ld d,(hl)			;4e7c
	inc hl			;4e7d
	ld (de),a			;4e7e
	djnz devuelve_psg_4E7A		;4e7f
	ret			;4e81
ruido_nota:		; Prepara el cambio de tono de una nota
	ld a,(iy+000h)		;4e82   ; cuanto, y de que clase
	push af			;4e85
	and 00fh		;4e86
	inc a			;4e88
	ld e,a			;4e89
	ld a,(iy+001h)		;4e8a   ; lo que cambia el tono
	or a			;4e8d
	push af			;4e8e
	jp p,ruido_nota_4E94		;4e8f
	neg		;4e92
ruido_nota_4E94:
	ld h,a			;4e94
	call por_8		;4e95   ; por_8: H por E: el resultado en HL
	pop af			;4e98
	jp p,ruido_nota_4EA2		;4e99
	xor a			;4e9c
	sub l			;4e9d
	ld l,a			;4e9e
	sbc a,a			;4e9f
	sub h			;4ea0
	ld h,a			;4ea1
ruido_nota_4EA2:
	ld (ix+00ch),l		;4ea2   ; lo que cambia
	ld (ix+00dh),h		;4ea5   ; y su parte alta
	pop af			;4ea8
	rr a		;4ea9
	rr a		;4eab
	rr a		;4ead
	rr a		;4eaf
	and 003h		;4eb1
	ld (ix+000h),a		;4eb3   ; que clase de cambio: ninguno, rampa, onda o golpes
	ld a,(iy+002h)		;4eb6   ; lo que tarda
	ld (ix+00bh),a		;4eb9   ; lo que tarda
	ld (ix+00ah),000h		;4ebc   ; ¿ya ha empezado el cambio?
	ret			;4ec0
suma_tope:		; Suma, sin bajar de cero
	add hl,de			;4ec1
	bit 7,h		;4ec2
	ret z			;4ec4
	ld hl,00000h		;4ec5
	ret			;4ec8
ruido_cambia:		; El cambio de tono de este cuadro
	ld de,ruido_cambia_fin		;4ec9
	push de			;4ecc
	ld a,(ix+00ah)		;4ecd   ; ¿ya ha empezado el cambio?
	or a			;4ed0
	jr z,cambio_empieza		;4ed1   ; cambio_empieza: La primera vez
	ld a,(ix+000h)		;4ed3   ; que clase de cambio: ninguno, rampa, onda o golpes
	ld c,a			;4ed6
	add a,a			;4ed7
	add a,c			;4ed8
	ld (cambio_salta+1),a		;4ed9
cambio_salta:		; Al paso de su clase: el numero se escribe dentro de este `jr`
	jr cambio_salta		;4edc   ; cambio_salta: Al paso de su clase: el numero se escribe dentro de este `jr`
L_4EDE:
	jp cambio_nada_paso		;4ede   ; cambio_nada_paso: Nada
L_4EE1:
	jp cambio_onda_paso		;4ee1   ; cambio_onda_paso: Un paso de la onda
L_4EE4:
	jp cambio_golpes_paso		;4ee4   ; cambio_golpes_paso: Un paso de los golpes
L_4EE7:
	jp cambio_rampa_paso		;4ee7   ; cambio_rampa_paso: Un paso de la rampa
cambio_empieza:		; La primera vez
	ld a,(ix+000h)		;4eea   ; que clase de cambio: ninguno, rampa, onda o golpes
	ld c,a			;4eed
	add a,a			;4eee
	add a,c			;4eef
	ld (cambio_empieza_salta+1),a		;4ef0
cambio_empieza_salta:		; Igual, dentro del `jr`
	jr cambio_empieza_salta		;4ef3   ; cambio_empieza_salta: Igual, dentro del `jr`
L_4EF5:
	jp cambio_nada		;4ef5   ; cambio_nada: Sin cambio
L_4EF8:
	jp cambio_onda		;4ef8   ; cambio_onda: Una onda: sube la mitad del tiempo y baja la otra
L_4EFB:
	jp cambio_golpes		;4efb   ; cambio_golpes: A golpes: de un lado a otro
L_4EFE:
	jp cambio_rampa		;4efe   ; cambio_rampa: Reparte el cambio entre los cuadros que dura
ruido_cambia_fin:		; Ha dado una vuelta entera a la cuenta
	inc (ix+00ah)		;4f01   ; ¿ya ha empezado el cambio?
	ret nz			;4f04
	ld (ix+00ah),080h		;4f05   ; ¿ya ha empezado el cambio?
	ret			;4f09
cambio_nada:		; Sin cambio
	ld (ix+007h),000h		;4f0a   ; cuanto ha cambiado ya
	ld (ix+008h),000h		;4f0e   ; y su parte alta
	ret			;4f12
cambio_onda:		; Una onda: sube la mitad del tiempo y baja la otra
	ld a,(ix+00bh)		;4f13   ; lo que tarda
	srl a		;4f16   ; la mitad del tiempo
	inc a			;4f18
	ld (ix+004h),a		;4f19   ; cuantos cuadros dura
	jr cambio_rampa_4F41		;4f1c
cambio_golpes:		; A golpes: de un lado a otro
	ld l,(ix+00ch)		;4f1e   ; lo que cambia
	ld h,(ix+00dh)		;4f21   ; y su parte alta
	ld (ix+005h),l		;4f24   ; lo que tiene que cambiar
	ld (ix+006h),h		;4f27   ; y su parte alta
	ld (ix+007h),l		;4f2a   ; cuanto ha cambiado ya
	ld (ix+008h),h		;4f2d   ; y su parte alta
	ld (ix+009h),000h		;4f30   ; el resto que se arrastra
	ld a,(ix+00bh)		;4f34   ; lo que tarda
	ld (ix+004h),a		;4f37   ; cuantos cuadros dura
	ret			;4f3a
cambio_rampa:		; Reparte el cambio entre los cuadros que dura
	ld a,(ix+00bh)		;4f3b   ; lo que tarda
	ld (ix+004h),a		;4f3e   ; cuantos cuadros dura
cambio_rampa_4F41:
	ld l,(ix+00ch)		;4f41   ; lo que cambia
	ld h,(ix+00dh)		;4f44   ; con su signo
	ld (ix+005h),l		;4f47   ; lo que tiene que cambiar
	ld (ix+006h),h		;4f4a   ; y su parte alta
	ld a,h			;4f4d
	or a			;4f4e
	jp p,cambio_rampa_4F58		;4f4f
	xor a			;4f52
	sub l			;4f53
	ld l,a			;4f54
	sbc a,a			;4f55
	sub h			;4f56
	ld h,a			;4f57
cambio_rampa_4F58:
	ld c,(ix+004h)		;4f58   ; cuantos cuadros dura
	xor a			;4f5b
	ld d,a			;4f5c
	ld e,a			;4f5d
	ex de,hl			;4f5e
	ld b,010h		;4f5f
cambio_rampa_4F61:
	ex de,hl			;4f61   ; division de 16 bits
	add hl,hl			;4f62
	adc a,a			;4f63
	jr c,cambio_rampa_4F69		;4f64
	cp c			;4f66
	jr c,cambio_rampa_4F6B		;4f67
cambio_rampa_4F69:
	sub c			;4f69
	or a			;4f6a
cambio_rampa_4F6B:
	ccf			;4f6b
	ex de,hl			;4f6c
	adc hl,hl		;4f6d   ; el resto, aparte
	djnz cambio_rampa_4F61		;4f6f
	ld (ix+001h),l		;4f71   ; cuanto cambia en cada cuadro
	ld (ix+002h),h		;4f74   ; y su parte alta
	ld (ix+003h),a		;4f77   ; lo que sobra de la division
	xor a			;4f7a
	ld (ix+007h),a		;4f7b   ; cuanto ha cambiado ya
	ld (ix+008h),a		;4f7e   ; y su parte alta
	ld (ix+009h),a		;4f81   ; el resto que se arrastra
cambio_nada_paso:		; Nada
	ret			;4f84
cambio_onda_paso:		; Un paso de la onda
	call cambio_suma		;4f85   ; cambio_suma: Lo que toca en este cuadro
	or a			;4f88
	sbc hl,de		;4f89   ; ¿ha llegado al final?
	jr nz,cambio_golpes_paso_4FA7		;4f8b
	xor a			;4f8d
	sub e			;4f8e   ; pues vuelve: el cambio, con el signo contrario
	ld e,a			;4f8f
	sbc a,a			;4f90
	sub d			;4f91
	ld d,a			;4f92
	jr cambio_golpes_paso_4FA7		;4f93
cambio_golpes_paso:		; Un paso de los golpes
	ld a,(ix+009h)		;4f95   ; ¿ya toca el golpe?
	inc (ix+009h)		;4f98   ; el resto que se arrastra
	cp (ix+004h)		;4f9b   ; cuantos cuadros dura
	ret nz			;4f9e
	ld (ix+009h),001h		;4f9f   ; el resto que se arrastra
	ex de,hl			;4fa3
	call cambio_rampa_paso_4FB7		;4fa4
cambio_golpes_paso_4FA7:
	ld (ix+005h),e		;4fa7   ; lo que tiene que cambiar
	ld (ix+006h),d		;4faa   ; y su parte alta
	ret			;4fad
cambio_rampa_paso:		; Un paso de la rampa
	call cambio_suma		;4fae   ; cambio_suma: Lo que toca en este cuadro
	ex de,hl			;4fb1
	or a			;4fb2
	sbc hl,de		;4fb3
	jr nz,cambio_rampa_paso_4FC1		;4fb5
cambio_rampa_paso_4FB7:
	xor a			;4fb7
	sub (ix+005h)		;4fb8   ; lo que tiene que cambiar
	ld e,a			;4fbb
	sbc a,a			;4fbc
	sub (ix+006h)		;4fbd   ; y su parte alta
	ld d,a			;4fc0
cambio_rampa_paso_4FC1:
	ld (ix+007h),e		;4fc1   ; cuanto ha cambiado ya
	ld (ix+008h),d		;4fc4   ; y su parte alta
	ret			;4fc7
cambio_suma:		; Lo que toca en este cuadro
	ld l,(ix+001h)		;4fc8   ; cuanto cambia en cada cuadro
	ld h,(ix+002h)		;4fcb   ; y su parte alta
	ld e,(ix+005h)		;4fce   ; lo que falta
	ld d,(ix+006h)		;4fd1   ; y su parte alta
	bit 7,d		;4fd4   ; el signo
	jr z,cambio_suma_4FDE		;4fd6
	xor a			;4fd8   ; el signo
	sub l			;4fd9
	ld l,a			;4fda
	sbc a,a			;4fdb
	sub h			;4fdc
	ld h,a			;4fdd
cambio_suma_4FDE:
	ld c,(ix+007h)		;4fde   ; cuanto ha cambiado ya
	ld b,(ix+008h)		;4fe1   ; y su parte alta
	add hl,bc			;4fe4
	ld a,(ix+009h)		;4fe5   ; lo que sobra se reparte
	add a,(ix+003h)		;4fe8   ; lo que sobra se reparte
	jr c,cambio_suma_4FF5		;4feb
	cp (ix+004h)		;4fed   ; cuantos cuadros dura
	jr c,cambio_suma_4FFC		;4ff0
	sub (ix+004h)		;4ff2   ; cuantos cuadros dura
cambio_suma_4FF5:
	inc hl			;4ff5
	bit 7,d		;4ff6
	jr z,cambio_suma_4FFC		;4ff8
	dec hl			;4ffa
	dec hl			;4ffb
cambio_suma_4FFC:
	ld (ix+007h),l		;4ffc   ; cuanto ha cambiado ya
	ld (ix+008h),h		;4fff   ; y su parte alta
	ld (ix+009h),a		;5002   ; el resto que se arrastra
	ret			;5005

; ----------------------------------------------------------------------
; DATOS notas_ruidos: Las doce notas, para los ruidos
;   0x5006..0x501e  (24 bytes)
DATA_notas_ruidos:
	defw 00d5ch,00c9ch,00be8h,00b3ch,00a9bh,00a02h,00972h,008ebh,0086bh,007f2h,00780h,00714h	; 5006

; ----------------------------------------------------------------------
; DATOS voces_ruidos: Donde se dice que una voz del PSG esta ocupada
;   0x501e..0x5024  (6 bytes)
DATA_voces_ruidos:
	defw 05707h,0573dh,05773h	; 501e

; ----------------------------------------------------------------------
; DATOS variables_ruidos: Las variables de los ruidos, a cero
;   0x5024..0x5070  (76 bytes)
DATA_variables_ruidos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5024  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5034  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5044  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5054  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5064  ............

; ----------------------------------------------------------------------
; DATOS partitura: La musica de Summarine 707
;   0x5070..0x551d  (1197 bytes)
DATA_partitura:
	defb 024h,000h,061h,000h,09fh,000h,0deh,000h,055h,001h,0cch,001h,0fbh,003h,060h,004h	; 5070  $.a.....U.....`.
	defb 0d1h,002h,093h,002h,086h,002h,075h,004h,085h,004h,061h,004h,0adh,004h,00ch,0b0h	; 5080  ......u...a.....
	defb 001h,005h,001h,001h,0f0h,000h,0e0h,09bh,087h,0e5h,017h,0d4h,0e1h,000h,0d8h,0f0h	; 5090  ................
	defb 000h,010h,018h,0dah,038h,0d8h,018h,0dah,038h,0d8h,018h,018h,018h,018h,018h,01ah	; 50a0  ....8...8.......
	defb 01ah,018h,010h,0fch,062h,002h,018h,01ah,0dah,03ch,038h,015h,016h,038h,015h,016h	; 50b0  ....b....<8..8..
	defb 038h,0dah,03ah,036h,033h,03ah,0d8h,0fch,062h,002h,016h,01ah,03ch,03ah,0fbh,02fh	; 50c0  8.:63:..b...<:./
	defb 000h,0f0h,000h,087h,0e5h,01fh,0d4h,0dah,0e1h,002h,010h,018h,038h,017h,037h,017h	; 50d0  ............8.7.
	defb 016h,016h,015h,015h,013h,011h,0e3h,01ch,010h,08fh,0e5h,03fh,0e1h,000h,0fch,042h	; 50e0  ...........?...B
	defb 002h,04ah,04ch,0e4h,041h,0e3h,03ch,038h,087h,0e5h,01fh,0dah,0d4h,0fch,051h,002h	; 50f0  .JL.A.<8......Q.
	defb 08fh,0e5h,03fh,0fch,042h,002h,0e4h,041h,0e3h,04ch,04ah,047h,0fbh,061h,000h,0f0h	; 5100  ..?.B..A.LJG.a..
	defb 000h,050h,0deh,090h,0e5h,00fh,0e2h,001h,000h,0bah,000h,02dh,082h,0e1h,000h,0d4h	; 5110  .P.........-....
	defb 011h,013h,003h,003h,011h,0e2h,000h,000h,08fh,0e5h,03fh,0e1h,002h,0fch,042h,002h	; 5120  ..........?...B.
	defb 04ah,04ch,0e4h,041h,0e3h,03ch,038h,087h,0e5h,027h,0dah,0d4h,0fch,051h,002h,08fh	; 5130  JL.A.<8..'...Q..
	defb 0e5h,03fh,0fch,042h,002h,0e4h,041h,0e3h,04ch,04ah,077h,0fbh,09fh,000h,0f0h,000h	; 5140  .?.B..A.LJw.....
	defb 082h,0e5h,02fh,0d3h,0dah,03ch,040h,030h,0e4h,036h,035h,013h,011h,0e3h,03ch,010h	; 5150  ../..<@0.65...<.
	defb 0d4h,031h,011h,010h,011h,010h,011h,010h,031h,011h,010h,011h,010h,011h,010h,031h	; 5160  .1......1......1
	defb 011h,010h,011h,010h,011h,010h,0e3h,03ch,01ch,010h,01ch,010h,01ch,0e4h,010h,031h	; 5170  .......<.......1
	defb 011h,010h,011h,010h,011h,010h,036h,016h,010h,033h,013h,010h,035h,015h,010h,035h	; 5180  ......6..3..5..5
	defb 015h,010h,036h,016h,010h,033h,016h,010h,031h,011h,010h,011h,010h,011h,010h,031h	; 5190  ..6..3..1......1
	defb 011h,010h,011h,010h,011h,010h,031h,011h,010h,011h,010h,011h,010h,0e3h,03ch,01ch	; 51a0  ......1.......<.
	defb 010h,01ch,010h,01ch,0e4h,010h,031h,011h,010h,011h,010h,011h,010h,031h,011h,010h	; 51b0  ......1......1..
	defb 033h,013h,0fbh,0deh,000h,0f0h,000h,082h,0e5h,02fh,0d3h,0dah,038h,040h,030h,0d4h	; 51c0  3......../..8@0.
	defb 033h,032h,0e3h,01ch,01ah,038h,0d3h,010h,038h,018h,010h,018h,010h,018h,010h,038h	; 51d0  32...8..8......8
	defb 018h,010h,018h,010h,018h,010h,03ah,01ah,010h,01ah,010h,01ah,010h,038h,018h,010h	; 51e0  ......:......8..
	defb 018h,010h,018h,010h,03ah,01ah,010h,01ah,010h,01ah,010h,03ch,01ch,010h,01ch,010h	; 51f0  ....:......<....
	defb 01ch,0e4h,010h,031h,011h,010h,032h,012h,010h,033h,013h,0e3h,010h,03ch,01ch,010h	; 5200  ...1..2..3...<..
	defb 038h,018h,010h,018h,010h,018h,010h,038h,018h,010h,018h,010h,018h,010h,03ah,01ah	; 5210  8......8......:.
	defb 010h,01ah,010h,01ah,010h,038h,018h,010h,018h,010h,018h,010h,03ah,01ah,010h,01ah	; 5220  .....8......:...
	defb 010h,01ah,010h,03ah,01ah,010h,0e4h,031h,011h,0fbh,055h,001h,0f0h,000h,0d1h,08dh	; 5230  ...:...1..U.....
	defb 0e5h,00fh,0d9h,018h,010h,040h,030h,040h,010h,0e5h,017h,0d9h,018h,01ah,01ch,0e4h	; 5240  .....@0@........
	defb 031h,0e3h,038h,0e4h,031h,0e3h,038h,0e4h,031h,0e3h,038h,0e4h,031h,0e3h,038h,0e4h	; 5250  1.8.1.8.1.8.1.8.
	defb 033h,0e3h,03ah,0e4h,033h,0e3h,03ah,038h,0e4h,033h,038h,0e3h,038h,0e4h,033h,0e3h	; 5260  3.:.3.:8.38.8.3.
	defb 03ah,0e4h,033h,0e3h,03ah,038h,0e4h,033h,038h,0e3h,038h,0e4h,031h,031h,032h,031h	; 5270  :.3.:8.38.8.1121
	defb 033h,0e3h,03ah,038h,03ch,0e4h,031h,0e3h,038h,0e4h,031h,0e3h,038h,0e4h,031h,0e3h	; 5280  3.:8<.1.8.1.8.1.
	defb 038h,0e4h,031h,0e3h,038h,0e4h,033h,0e3h,03ah,0e4h,033h,0e3h,03ah,038h,0e4h,033h	; 5290  8.1.8.3.:.3.:8.3
	defb 038h,0e3h,038h,0e4h,033h,0e3h,03ah,0e4h,033h,0e3h,035h,036h,036h,037h,036h,0fbh	; 52a0  8.8.3.:.3.56676.
	defb 0cch,001h,0f0h,000h,0d5h,0d9h,048h,04ah,04ch,04ah,0e4h,041h,0e3h,04ch,04ah,048h	; 52b0  ......HJLJ.A.LJH
	defb 0feh,0f0h,000h,011h,013h,035h,012h,013h,035h,0dah,036h,033h,0e3h,03ch,0e4h,036h	; 52c0  .....5..5.63.<.6
	defb 0d8h,0feh,0f0h,000h,018h,018h,015h,018h,040h,01ah,01ah,018h,01ah,018h,010h,011h	; 52d0  ........@.......
	defb 010h,0dah,0f0h,001h,003h,015h,026h,020h,01ah,018h,01ah,008h,020h,0dbh,01ah,01ah	; 52e0  ......& .... ...
	defb 016h,01ah,040h,01ah,01ah,0feh,0f0h,000h,0e0h,09bh,080h,0e5h,01fh,0d3h,0e1h,000h	; 52f0  ..@.............
	defb 0fbh,02fh,000h,0f0h,000h,080h,0e5h,01fh,0d3h,0dah,0e1h,010h,010h,018h,038h,017h	; 5300  ./............8.
	defb 037h,017h,016h,016h,015h,015h,013h,011h,0e3h,01ch,010h,081h,0e5h,02fh,0e1h,000h	; 5310  7............/..
	defb 0fch,042h,002h,04ah,04ch,0e4h,041h,0e3h,03ch,038h,080h,0e5h,01fh,0dah,0d3h,0fch	; 5320  .B.JL.A.<8......
	defb 051h,002h,081h,0e5h,02fh,0fch,042h,002h,0e4h,041h,0e3h,04ch,04ah,047h,0fbh,093h	; 5330  Q.../.B..A.LJG..
	defb 002h,0f0h,000h,083h,0e5h,017h,0f0h,001h,0ddh,0d1h,018h,060h,01ah,0dfh,038h,038h	; 5340  ...........`..88
	defb 0ddh,01ch,0fch,089h,003h,0d2h,0dfh,082h,013h,0f0h,002h,0d8h,083h,013h,0e3h,0dah	; 5350  ................
	defb 082h,01ah,0d8h,083h,01ah,0e4h,0dah,082h,013h,0d8h,083h,013h,0e3h,0dah,082h,01ah	; 5360  ................
	defb 0d8h,083h,01ah,0d1h,0dah,082h,018h,0d8h,083h,018h,0e4h,0dah,082h,013h,0d8h,083h	; 5370  ................
	defb 013h,0dah,082h,018h,0dah,083h,038h,038h,0e3h,082h,018h,0d8h,083h,018h,0d2h,0dah	; 5380  ......88........
	defb 082h,011h,0d8h,083h,011h,0dah,082h,011h,0d8h,083h,011h,0dah,082h,012h,0d8h,083h	; 5390  ................
	defb 012h,0dah,082h,012h,0d8h,083h,012h,0d2h,0dah,082h,013h,0d8h,083h,013h,0e3h,0dah	; 53a0  ................
	defb 082h,01ah,0d8h,083h,01ah,0dah,082h,018h,0d8h,083h,018h,0dah,01ch,0d8h,01ch,0fch	; 53b0  ................
	defb 089h,003h,0d2h,0dah,082h,013h,0d8h,083h,013h,0e3h,0dah,082h,01ah,0d8h,083h,01ah	; 53c0  ................
	defb 0e4h,0dah,082h,013h,0d8h,083h,013h,0dah,082h,015h,0d8h,083h,015h,0d2h,0dah,082h	; 53d0  ................
	defb 016h,0d8h,083h,016h,0dah,082h,016h,0d8h,083h,016h,0dah,082h,017h,0d8h,083h,017h	; 53e0  ................
	defb 0dah,082h,017h,0d8h,083h,017h,0fbh,0d1h,002h,0f0h,002h,0d2h,0dah,082h,011h,0d8h	; 53f0  ................
	defb 083h,011h,0e3h,0dah,082h,018h,0d8h,083h,018h,0e4h,0dah,082h,011h,0d8h,083h,011h	; 5400  ................
	defb 0e3h,0dah,082h,018h,0d8h,083h,018h,0d2h,0dah,082h,011h,0d8h,083h,011h,0e3h,0dah	; 5410  ................
	defb 082h,018h,0d8h,083h,018h,0e4h,0dah,082h,011h,0d8h,083h,011h,0e3h,0dah,082h,018h	; 5420  ................
	defb 0d8h,083h,018h,0d2h,0dah,082h,013h,0d8h,083h,013h,0e3h,0dah,082h,01ah,0d8h,083h	; 5430  ................
	defb 01ah,0e4h,0dah,082h,013h,0d8h,083h,013h,0e3h,0dah,082h,01ah,0d8h,083h,01ah,0d1h	; 5440  ................
	defb 0dah,082h,018h,0d8h,083h,018h,0e4h,0dah,082h,013h,0d8h,083h,013h,0dah,082h,018h	; 5450  ................
	defb 0dah,083h,038h,038h,0e3h,082h,018h,0d8h,083h,018h,0feh,0f0h,000h,0c1h,0cdh,002h	; 5460  ..88............
	defb 0d0h,002h,0cfh,004h,0ceh,006h,0f0h,000h,019h,001h,00dh,001h,00dh,001h,00dh,001h	; 5470  ................
	defb 00dh,001h,00dh,001h,020h,018h,0fch,043h,004h,011h,00dh,011h,00dh,011h,02dh,003h	; 5480  .... ..C......-.
	defb 02dh,003h,011h,00dh,0fch,043h,004h,011h,00dh,011h,00dh,011h,00dh,00dh,00dh,0fch	; 5490  -....C..........
	defb 043h,004h,011h,00dh,011h,00dh,011h,02dh,003h,02dh,003h,011h,00dh,0fch,04dh,004h	; 54a0  C......-.-....M.
	defb 0fbh,006h,004h,0f0h,000h,011h,00dh,011h,00dh,011h,00dh,011h,00dh,0f0h,000h,011h	; 54b0  ................
	defb 00dh,011h,00dh,011h,00dh,011h,00dh,011h,00dh,011h,00dh,011h,00dh,011h,00dh,0feh	; 54c0  ................
	defb 0ffh,003h,006h,002h,00ch,018h,048h,001h,015h,012h,006h,00ch,003h,018h,004h,048h	; 54d0  ......H........H
	defb 001h,002h,006h,001h,003h,022h,024h,08fh,045h,0f0h,050h,005h,005h,001h,010h,00eh	; 54e0  ....."$.E.P.....
	defb 007h,0cah,0e6h,044h,080h,000h,003h,011h,002h,003h,05fh,021h,00fh,038h,000h,000h	; 54f0  ...D......_!.8..
	defb 002h,00fh,004h,003h,05fh,021h,00fh,038h,000h,001h,001h,0d0h,001h,007h,099h,001h	; 5500  ...._!.8........
	defb 0fdh,038h,000h,001h,001h,0d0h,001h,007h,099h,001h,0ffh,038h,000h	; 5510  .8.........8.

; ----------------------------------------------------------------------
; DATOS ruidos_donde: Donde esta cada uno de los siete ruidos
;   0x551d..0x552b  (14 bytes)
DATA_ruidos_donde:
	defw 0556ah,055ach,0557ah,05599h,05586h,05553h,0552bh	; 551d

; ----------------------------------------------------------------------
; DATOS ruidos_datos: Los siete ruidos
;   0x552b..0x55b8  (141 bytes)
DATA_ruidos_datos:
	defb 0b7h,00ah,074h,00eh,005h,000h,000h,001h,000h,003h,0edh,0cbh,000h,000h,001h,000h	; 552b  ..t.............
	defb 003h,0dfh,0e9h,000h,000h,001h,000h,005h,0edh,0dch,000h,000h,001h,000h,009h,0bfh	; 553b  ................
	defb 0cdh,080h,000h,001h,000h,013h,0bfh,069h,0beh,00ah,01fh,07fh,001h,030h,003h,05fh	; 554b  .......i.....0._
	defb 06fh,01fh,07fh,001h,050h,003h,07fh,08fh,095h,057h,009h,060h,00ah,0efh,07bh,0beh	; 555b  o...P....W.`..{.
	defb 00ah,000h,000h,001h,060h,003h,08fh,08fh,080h,000h,001h,060h,003h,08fh,08fh,0b6h	; 556b  ....`......`....
	defb 00ah,000h,000h,001h,0bfh,07fh,005h,020h,00ah,0cfh,07ah,0b6h,00ah,074h,00eh,008h	; 557b  ....... ..z..t..
	defb 01fh,044h,025h,050h,003h,07fh,0cfh,098h,081h,003h,070h,00ch,0dfh,07bh,0b7h,00ah	; 558b  .D%P......p..{..
	defb 074h,00eh,008h,000h,000h,001h,000h,003h,07fh,0cfh,080h,000h,001h,000h,00ch,0dfh	; 559b  t...............
	defb 07bh,0b6h,00ah,066h,00fh,024h,09fh,07fh,045h,060h,007h,0bdh,049h	; 55ab  {..f.$..E`..I

; ----------------------------------------------------------------------
; DATOS fichas (tramo): El sitio de las fichas de las voces; en el disco hay
;   restos de un texto sobre mandos MIDI
;   0x55b8..0x579c  (484 bytes)  de 0x55b8..0x57a4 (492 bytes)
DATA_fichas:
	defb 001h,000h,00ch,0dfh,07bh,0b6h,00ah,066h,00fh,024h,09fh,07fh,045h,060h,007h,0bdh	; 55b8  ....{..f.$..E`..
	defb 049h,08ch,083h,057h,083h,058h,083h,05eh,081h,05bh,082h,052h,0feh,03bh,082h,076h	; 55c8  I..W.X.^.[.R.;.v
	defb 009h,081h,07bh,082h,050h,082h,04fh,009h,083h,08ch,083h,093h,083h,04fh,083h,058h	; 55d8  ..{.P.O......O.X
	defb 083h,05ah,083h,062h,083h,067h,082h,0cch,090h,0e6h,093h,0aah,083h,041h,083h,068h	; 55e8  .Z.b.g.......A.h
	defb 083h,08ch,083h,058h,0feh,03bh,082h,061h,009h,081h,07bh,082h,050h,082h,051h,009h	; 55f8  ...X.;.a..{.P.Q.
	defb 083h,060h,083h,083h,083h,093h,083h,06ch,083h,08bh,083h,060h,083h,046h,083h,062h	; 5608  .`.....l...`.F.b
	defb 083h,04eh,083h,066h,081h,05bh,083h,05eh,0feh,03bh,009h,009h,089h,0bah,088h,0cah	; 5618  .N.f.[.^.;......
	defb 082h,053h,083h,072h,083h,062h,083h,067h,009h,083h,060h,083h,083h,083h,093h,083h	; 5628  .S.r.b.g..`.....
	defb 06ch,083h,08bh,083h,069h,083h,093h,083h,06fh,081h,05bh,081h,069h,082h,04fh,081h	; 5638  l...i...o.[.i.O.
	defb 07ch,082h,057h,081h,06ah,0feh,03bh,009h,009h,083h,072h,083h,062h,083h,067h,082h	; 5648  |.W.j.;...r.b.g.
	defb 055h,009h,082h,06fh,082h,072h,082h,066h,083h,072h,083h,062h,083h,067h,0feh,03bh	; 5658  U..o.r.f.r.b.g.;
	defb 009h,009h,083h,072h,083h,062h,083h,067h,082h,056h,009h,083h,08ah,083h,059h,083h	; 5668  ...r.b.g.V....Y.
	defb 080h,083h,072h,083h,062h,083h,067h,0feh,03bh,082h,061h,009h,081h,07bh,082h,050h	; 5678  ..r.b.g.;.a..{.P
	defb 082h,052h,009h,082h,06bh,082h,065h,082h,06eh,08ah,0d6h,08ch,057h,082h,0cch,083h	; 5688  .R..k.e.n...W...
	defb 08fh,081h,05bh,083h,04eh,009h,081h,069h,08fh,0e3h,088h,0cah,082h,0a9h,082h,0e7h	; 5698  ..[.N..i........
	defb 081h,06ah,0feh,03bh,009h,009h,009h,083h,05ch,083h,074h,083h,067h,083h,072h,083h	; 56a8  .j.;....\.t.g.r.
	defb 075h,083h,089h,081h,05bh,083h,067h,082h,0cch,095h,0fbh,08ch,0fch,0feh,03bh,009h	; 56b8  u...[.g.......;.
	defb 009h,009h,08ch,0bbh,08dh,0ddh,083h,05ch,083h,074h,083h,067h,083h,072h,083h,075h	; 56c8  .......\.t.g.r.u
	defb 083h,089h,081h,05bh,083h,067h,082h,0aah,08eh,077h,092h,0e8h,082h,0b3h,082h,0eah	; 56d8  ...[.g...w......
	defb 082h,0c4h,082h,0a2h,082h,0e9h,082h,0a9h,0feh,03bh,009h,009h,009h,093h,0c1h,08eh	; 56e8  .........;......
	defb 0eah,082h,06bh,082h,065h,082h,06eh,082h,0cch,08ch,04ah,082h,0e8h,095h,0d4h,082h	; 56f8  ..k.e.n...J.....
	defb 0b5h,097h,070h,083h,08fh,081h,05bh,083h,04eh,0feh,03bh,009h,009h,009h,093h,0c1h	; 5708  ..p...[.N.;.....
	defb 08eh,0eah,082h,06bh,082h,065h,082h,06eh,082h,0cch,095h,0fbh,08ch,0fch,0feh,03bh	; 5718  ...k.e.n.......;
	defb 009h,009h,009h,093h,0c1h,08eh,0eah,082h,06bh,082h,065h,082h,06eh,082h,0cdh,08eh	; 5728  ........k.e.n...
	defb 077h,092h,0e8h,082h,0b3h,082h,0eah,082h,0c4h,082h,0a2h,082h,0e9h,082h,0a9h,0feh	; 5738  w...............
	defb 03bh,009h,009h,009h,093h,0c1h,08eh,0eah,082h,06bh,082h,065h,082h,06eh,082h,0cch	; 5748  ;........k.e.n..
	defb 08fh,088h,097h,09dh,082h,0cdh,08fh,049h,082h,0c1h,082h,0c4h,082h,0a2h,082h,0e9h	; 5758  .......I........
	defb 082h,0a9h,0feh,03bh,009h,009h,009h,082h,06dh,082h,08fh,082h,074h,082h,093h,082h	; 5768  ...;....m...t...
	defb 085h,081h,07ch,081h,07ch,081h,07ch,081h,07ch,081h,07ch,081h,07ch,081h,07ch,081h	; 5778  ..|.|.|.|.|.|.|.
	defb 07ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5788  |...............
	defb 000h,000h,000h,000h	; 5798

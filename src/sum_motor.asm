; ==========================================================================
; Nyanpi - MUSICSUM.COM: el motor de musica (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x4009  (9 bytes)
; ======================================================================


cuadro_e:		; Un cuadro de musica: aqui salta el gancho
	jp cuadro		;4000   ; cuadro: Si el cuadro anterior no ha acabado, no hace nada
toca_e:		; Tocar una musica
	jp toca		;4003   ; toca: Empieza la partitura que esta en HL
calla_e:		; Callar
	jp calla		;4006   ; calla: Callar

; ----------------------------------------------------------------------
; DATOS variables: Si se apaga, si calla, las banderas y el ruido pedido
;   0x4009..0x4014  (11 bytes)
DATA_variables:
	defb 000h	; 4009
	defb 0ffh	; 400a
	defb 000h	; 400b
	defb 0ffh	; 400c
	defb 000h	; 400d
	defb 000h	; 400e
	defb 000h	; 400f
	defb 000h	; 4010
	defb 000h	; 4011
	defb 000h	; 4012
	defb 03fh	; 4013

; ======================================================================
; CODIGO 0x4014..0x4028  (20 bytes)
; ======================================================================


cuadro:		; Si el cuadro anterior no ha acabado, no hace nada
	ld a,(0400bh)		;4014   ; ¿aun esta tocando?
	or a			;4017
	ret nz			;4018
	cpl			;4019
	ld (0400bh),a		;401a   ; 0x400B si ya se esta tocando un cuadro
	call musica		;401d   ; musica: Las seis voces de FM, y los tambores o tres voces mas
	call ruidos		;4020   ; ruidos: Los ruidos, en dos voces del PSG
	xor a			;4023
	ld (0400bh),a		;4024   ; 0x400B si ya se esta tocando un cuadro
	ret			;4027

; ----------------------------------------------------------------------
; DATOS ordenes_voz: Las 16 ordenes de las voces
;   0x4028..0x4048  (32 bytes)
DATA_ordenes_voz:
	defw 0429eh,042a2h,042a6h,042c9h,042ceh,042d3h,042d9h,0430ah	; 4028
	defw 0430eh,0430fh,0430fh,04311h,04310h,0430eh,0430eh,0430eh	; 4038

; ----------------------------------------------------------------------
; DATOS ordenes_tambores: Las 16 de los tambores
;   0x4048..0x4068  (32 bytes)
DATA_ordenes_tambores:
	defw 04712h,04724h,0472dh,0472dh,04738h,04738h,04748h,0475bh	; 4048
	defw 0475bh,0475bh,0475bh,0475bh,0475fh,04779h,04779h,0478ch	; 4058

; ----------------------------------------------------------------------
; DATOS notas_fm: Las doce notas del FM: lo que hay hasta la siguiente, y el
;   tono
;   0x4068..0x408c  (36 bytes)
DATA_notas_fm:
	defb 00bh,0abh,000h	; 4068
	defb 00ah,0b6h,000h	; 406b
	defb 00ch,0c0h,000h	; 406e
	defb 00ch,0cch,000h	; 4071
	defb 00dh,0d8h,000h	; 4074
	defb 00dh,0e5h,000h	; 4077
	defb 00fh,0f2h,000h	; 407a
	defb 00fh,001h,001h	; 407d
	defb 010h,010h,001h	; 4080
	defb 012h,020h,001h	; 4083
	defb 012h,032h,001h	; 4086
	defb 014h,044h,001h	; 4089

; ----------------------------------------------------------------------
; DATOS registros_tambores: Los seis registros del tono de los tambores
;   0x408c..0x4092  (6 bytes)
DATA_registros_tambores:
	defb 016h,017h,018h,026h,027h,028h	; 408c

; ======================================================================
; CODIGO 0x4092..0x4ad2  (2624 bytes)
; ======================================================================


toca:		; Empieza la partitura que esta en HL
	di			;4092
	push hl			;4093
	call borra_voces		;4094   ; borra_voces: Todas las voces, a cero
	call calla_fm		;4097   ; calla_fm: Suelta las nueve voces de FM
	pop hl			;409a
	ld (04ce7h),hl		;409b   ; 0x4CE7 la partitura
	push hl			;409e
	pop iy		;409f   ; la primera marca: con tambores o sin ellos
	ex de,hl			;40a1
	ld a,(iy+000h)		;40a2   ; la partitura: lo que sigue
	ld (04cf2h),a		;40a5   ; 0x4CF2 si va sin tambores
	inc iy		;40a8
	call pon_voces		;40aa   ; pon_voces: Las seis voces de FM y las tres que se usan si no hay tambores
	ld ix,04ce9h		;40ad   ; 0x4CE9 los instrumentos de la partitura
	ld b,003h		;40b1
toca_tablas:		; Donde estan sus instrumentos, sus duraciones y sus vibratos
	call lee_puntero		;40b3   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (ix+000h),l		;40b6   ; por donde va la partitura
	ld (ix+001h),h		;40b9   ; y su parte alta
	inc ix		;40bc
	inc ix		;40be
	djnz toca_tablas		;40c0   ; toca_tablas: Donde estan sus instrumentos, sus duraciones y sus vibratos
	xor a			;40c2
	ld (04009h),a		;40c3   ; 0x4009 si la musica se esta apagando, y cada cuanto
	ld (0400ah),a		;40c6   ; 0x400A si no hay musica
	ld (04ce2h),a		;40c9   ; 0x4CE2 la cuenta del compas
	ld (04cefh),a		;40cc   ; 0x4CEF cuantas voces han acabado
	ld (04ce6h),a		;40cf   ; 0x4CE6 si hay que volver a escribir los volumenes
	ld (0400dh),a		;40d2   ; el compas del principio
	inc a			;40d5
	ld (04ce3h),a		;40d6   ; 0x4CE3 los cuadros que faltan para bajar otro poco
	ld a,07fh		;40d9
	ld (04ce1h),a		;40db   ; 0x4CE1 lo que se suma al compas
	ld a,(04cf2h)		;40de   ; el volumen de los tambores
	or a			;40e1
	jp nz,toca_ya		;40e2   ; toca_ya: Y a tocar
	ld bc,03600h		;40e5
	call pon_fm		;40e8   ; pon_fm: Un registro del FM
	inc b			;40eb
	call pon_fm		;40ec   ; enciende los tambores del chip
	inc b			;40ef
	call pon_fm		;40f0   ; pon_fm: Un registro del FM
	ld bc,00e20h		;40f3   ; los cinco volumenes
	call pon_fm		;40f6   ; pon_fm: Un registro del FM
	ld hl,0408ch		;40f9   ; seis registros
	ld b,006h		;40fc
toca_tambores:		; El tono de los tambores
	push bc			;40fe
	ld b,(hl)			;40ff
	inc hl			;4100
	ld c,(iy+000h)		;4101   ; la partitura: lo que sigue
	inc iy		;4104
	call pon_fm		;4106   ; pon_fm: Un registro del FM
	pop bc			;4109
	djnz toca_tambores		;410a   ; toca_tambores: El tono de los tambores
toca_ya:		; Y a tocar
	ei			;410c
	ret			;410d
pon_voces:		; Las seis voces de FM y las tres que se usan si no hay tambores
	ld b,006h		;410e
	ld ix,04b24h		;4110   ; seis voces
	ld c,000h		;4114
pon_voces_4116:
	push bc			;4116
	call pon_voz		;4117   ; pon_voz: Los valores del principio de una voz
	ld bc,0002fh		;411a
	add ix,bc		;411d
	pop bc			;411f
	inc c			;4120
	djnz pon_voces_4116		;4121
	ld ix,04ccbh		;4123   ; 0x4CCB la ficha de los tambores
	call pon_partitura		;4127   ; pon_partitura: Por donde empieza una voz
	ld (ix+00ch),080h		;412a   ; que voz es
	ld b,003h		;412e
	ld ix,04c3eh		;4130   ; las otras tres
	ld c,006h		;4134
pon_voces_4136:
	push bc			;4136
	call pon_voz		;4137   ; pon_voz: Los valores del principio de una voz
	ld bc,0002fh		;413a
	add ix,bc		;413d
	pop bc			;413f
	inc c			;4140
	djnz pon_voces_4136		;4141
	ret			;4143
pon_voz:		; Los valores del principio de una voz
	call pon_partitura		;4144   ; pon_partitura: Por donde empieza una voz
	ld (ix+010h),003h		;4147   ; la octava
	ld (ix+00ch),c		;414b   ; que voz es
	ld (ix+012h),001h		;414e   ; cuanto antes se corta
	ld (ix+00fh),07fh		;4152   ; el volumen
	ld (ix+018h),000h		;4156   ; lo que se desafina
	res 6,(ix+00dh)		;415a   ; sin vibrato ni pedal
	ld (ix+011h),000h		;415e   ; como suena
	ret			;4162
pon_partitura:		; Por donde empieza una voz
	call lee_puntero		;4163   ; lee_puntero: Una direccion de la partitura: se cuenta desde su principio
	ld (ix+000h),l		;4166   ; por donde va la partitura
	ld (ix+001h),h		;4169   ; y su parte alta
	ld (ix+002h),l		;416c   ; a donde se vuelve
	ld (ix+003h),h		;416f   ; y su parte alta
	ld (ix+00eh),001h		;4172   ; los cuadros que le quedan a la nota
	ret			;4176
lee_puntero:		; Una direccion de la partitura: se cuenta desde su principio
	ld l,(iy+000h)		;4177   ; la partitura: lo que sigue
	ld h,(iy+001h)		;417a   ; y su parte alta
	inc iy		;417d
	inc iy		;417f
	add hl,de			;4181
	ret			;4182
calla:		; Callar
	di			;4183
	call calla_fm		;4184   ; calla_fm: Suelta las nueve voces de FM
	ld a,03fh		;4187
	ld (0400ah),a		;4189   ; 0x400A si no hay musica
	ei			;418c
	ret			;418d
calla_fm:		; Suelta las nueve voces de FM
	ld bc,00e00h		;418e   ; de la 0Eh en adelante: los registros de soltar
	call pon_fm		;4191   ; pon_fm: Un registro del FM
	ld e,009h		;4194
calla_fm_4196:
	call pon_fm		;4196   ; pon_fm: Un registro del FM
	inc b			;4199
	dec e			;419a
	jr nz,calla_fm_4196		;419b
	ret			;419d
borra_voces:		; Todas las voces, a cero
	ld hl,04b24h		;419e   ; 0x4B24 las nueve voces de FM: 47 bytes cada una
	ld e,l			;41a1   ; 462 bytes a cero
	ld d,h			;41a2
	inc de			;41a3
	ld bc,001ceh		;41a4
	ld (hl),000h		;41a7
	ldir		;41a9
	ld a,03fh		;41ab
	ld (0400ah),a		;41ad   ; 0x400A si no hay musica
	ret			;41b0
musica:		; Las seis voces de FM, y los tambores o tres voces mas
	ld a,(0400ah)		;41b1   ; 0x400A si no hay musica
	or a			;41b4
	ret nz			;41b5
	ld hl,04ce2h		;41b6   ; 0x4CE2 la cuenta del compas
	ld a,(04ce1h)		;41b9   ; el compas: solo se toca si la cuenta da la vuelta
	add a,(hl)			;41bc
	ld (hl),a			;41bd
	sbc a,a			;41be
	ld (04ce5h),a		;41bf   ; 0x4CE5 si este cuadro no toca
	ld a,(04009h)		;41c2   ; 0x4009 si la musica se esta apagando, y cada cuanto
	or a			;41c5
	call nz,apagandose		;41c6   ; apagandose: La musica baja un poco cada tantos cuadros
	ld ix,04b24h		;41c9   ; la segunda voz
	call voz		;41cd   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,04b53h		;41d0   ; la tercera
	call voz		;41d4   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,04b82h		;41d7   ; la cuarta
	call voz		;41db   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,04bb1h		;41de   ; la quinta
	call voz		;41e2   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,04be0h		;41e5   ; la sexta
	call voz		;41e9   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,04c0fh		;41ec
	call voz		;41f0   ; voz: Una voz: ¿se ha acabado su nota?
	ld a,(04cf2h)		;41f3   ; 0x4CF2 si va sin tambores
	or a			;41f6
	jp nz,musica_nueve		;41f7   ; musica_nueve: Sin tambores: nueve voces
	ld ix,04ccbh		;41fa   ; los tambores van en su propia ficha
	jp tambores		;41fe   ; tambores: Los tambores
musica_nueve:		; Sin tambores: nueve voces
	ld ix,04c3eh		;4201   ; la septima
	call voz		;4205   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,04c6dh		;4208   ; la octava
	call voz		;420c   ; voz: Una voz: ¿se ha acabado su nota?
	ld ix,04c9ch		;420f   ; la novena
	jp voz		;4213   ; voz: Una voz: ¿se ha acabado su nota?
apagandose:		; La musica baja un poco cada tantos cuadros
	xor a			;4216
	ld (04ce6h),a		;4217   ; 0x4CE6 si hay que volver a escribir los volumenes
	ld hl,04ce3h		;421a   ; 0x4CE3 los cuadros que faltan para bajar otro poco
	dec (hl)			;421d   ; aun no toca bajar
	ret nz			;421e
	ld a,(04009h)		;421f   ; 0x4009 si la musica se esta apagando, y cada cuanto
	ld (hl),a			;4222
	ld a,0ffh		;4223
	ld (04ce6h),a		;4225   ; 0x4CE6 si hay que volver a escribir los volumenes
	ld a,(04ce4h)		;4228   ; 0x4CE4 cuanto se ha bajado ya
	add a,004h		;422b
	jr nc,apagandose_423E		;422d
	pop de			;422f
	xor a			;4230   ; ¿ya no se oye?
	ld (04009h),a		;4231   ; 0x4009 si la musica se esta apagando, y cada cuanto
	ld a,03fh		;4234
	ld (0400ah),a		;4236   ; 0x400A si no hay musica
	call calla_fm		;4239   ; calla_fm: Suelta las nueve voces de FM
	ld a,0ffh		;423c
apagandose_423E:
	ld (04ce4h),a		;423e   ; 0x4CE4 cuanto se ha bajado ya
	ret			;4241
voz:		; Una voz: ¿se ha acabado su nota?
	bit 0,(ix+00dh)		;4242   ; ¿ya ha acabado?
	ret nz			;4246
	ld de,voz_cada_cuadro		;4247
	push de			;424a
	ld a,(04ce5h)		;424b   ; 0x4CE5 si este cuadro no toca
	or a			;424e
	ret nz			;424f
	dec (ix+00eh)		;4250   ; los cuadros que le quedan a la nota
	jr z,voz_sigue		;4253   ; voz_sigue: Lee lo que viene en la partitura
	ld a,(ix+012h)		;4255   ; cuanto antes se corta
	cp (ix+00eh)		;4258   ; ¿ya toca soltarla?
	ret c			;425b
	bit 4,(ix+011h)		;425c   ; ¿va ligada con la siguiente?
	ret nz			;4260
	jp suelta_nota		;4261   ; la suelta
voz_sigue:		; Lee lo que viene en la partitura
	ld l,(ix+000h)		;4264   ; por donde va la partitura
	ld h,(ix+001h)		;4267   ; y su parte alta
voz_lee:		; Un byte: nota, o una orden si pasa de 7Fh
	ld a,(hl)			;426a
	inc hl			;426b
	or a			;426c
	jp p,voz_nota		;426d   ; a donde vuelve cada orden: al byte siguiente
	ld bc,voz_lee		;4270
	push bc			;4273
	bit 6,a		;4274
	jp z,voz_instrumento		;4276   ; voz_instrumento: De 80h a BFh: el instrumento
	cp 0d0h		;4279
	jp c,voz_volumen_mas		;427b   ; voz_volumen_mas: De C0h a CFh: el volumen sube o baja
	cp 0d8h		;427e
	jp c,voz_octava		;4280   ; voz_octava: De D0h a D7h: la octava
	cp 0e0h		;4283
	jp c,voz_corte		;4285   ; voz_corte: De D8h a DFh: cuanto antes se corta la nota
	bit 4,a		;4288
	jp nz,tambores_orden		;428a   ; la orden, dentro de la propia instruccion que lee la tabla
	ld b,a			;428d
	and 00fh		;428e
	add a,a			;4290
	add a,028h		;4291
	ld (0429ah),a		;4293
	ld a,(hl)			;4296
	inc hl			;4297
	ld iy,(04028h)		;4298   ; 0x4028 Las 16 ordenes de las voces
	jp (iy)		;429c
o_compas:		; Orden 0: el compas
	ld (04ce1h),a		;429e   ; 0x4CE1 lo que se suma al compas
	ret			;42a1
o_desafina:		; Orden 1: desafinar
	ld (ix+018h),a		;42a2   ; lo que se desafina
	ret			;42a5
o_vibrato:		; Orden 2: el vibrato, cinco datos detras
	res 6,(ix+00dh)		;42a6   ; ¿lleva vibrato?
	or a			;42aa
	ret z			;42ab
	set 6,(ix+00dh)		;42ac   ; 22h: donde guarda la ficha el vibrato
	ex af,af'			;42b0
	defb 0ddh,05dh	;ld e,ixl		;42b1
	defb 0ddh,054h	;ld d,ixh		;42b3
	ld a,022h		;42b5
	add a,e			;42b7
	ld e,a			;42b8
	adc a,d			;42b9
	sub e			;42ba
	ld d,a			;42bb
	ex af,af'			;42bc
	ld (de),a			;42bd
	inc de			;42be
	ld bc,00005h		;42bf
	ldir		;42c2
	res 1,(ix+011h)		;42c4   ; ¿ya ha empezado el vibrato?
	ret			;42c8
o_octava_baja:		; Orden 3: una octava menos
	dec hl			;42c9
	dec (ix+010h)		;42ca   ; la octava
	ret			;42cd
o_octava_sube:		; Orden 4: una octava mas
	dec hl			;42ce
	inc (ix+010h)		;42cf   ; la octava
	ret			;42d2
o_volumen:		; Orden 5: el volumen
	ld (ix+00fh),a		;42d3   ; el volumen
	jp pon_volumen		;42d6   ; pon_volumen: El volumen y el instrumento, al chip
o_portamento:		; Orden 6: el portamento, de la tabla
	res 3,(ix+00dh)		;42d9   ; ¿lleva portamento?
	or a			;42dd
	ret z			;42de
	set 3,(ix+00dh)		;42df   ; ¿lleva portamento?
	push hl			;42e3
	dec a			;42e4
	ld b,a			;42e5
	add a,a			;42e6
	add a,a			;42e7
	add a,b			;42e8
	ld hl,(04cedh)		;42e9   ; 0x4CED sus vibratos
	add a,l			;42ec
	ld l,a			;42ed
	adc a,h			;42ee
	sub l			;42ef   ; 29h: donde guarda el portamento
	ld h,a			;42f0
	defb 0ddh,05dh	;ld e,ixl		;42f1
	defb 0ddh,054h	;ld d,ixh		;42f3
	ld a,029h		;42f5
	add a,e			;42f7
	ld e,a			;42f8
	adc a,d			;42f9
	sub e			;42fa
	ld d,a			;42fb
	ld bc,00005h		;42fc
	ldir		;42ff
	bit 6,(ix+011h)		;4301   ; ¿esta sonando?
	call nz,calcula_portamento		;4305   ; calcula_portamento: De cuanto se aparta y cuanto cambia en cada paso
	pop hl			;4308
	ret			;4309
o_ligada:		; Orden 7: la nota siguiente, sin volver a atacar
	set 5,(ix+011h)		;430a   ; ¿sigue sin volver a atacar?
o_nada:		; Ordenes que aqui no hacen nada
	dec hl			;430e
o_nada_1:		; Lleva un dato, y no se usa
	ret			;430f
o_nada_2:		; Lo mismo
	ret			;4310
o_sostenida:		; Orden 12: el pedal
	res 7,(ix+011h)		;4311   ; ¿sostenida?
	and 080h		;4315
	or (ix+011h)		;4317   ; como suena
	ld (ix+011h),a		;431a   ; como suena
	ret			;431d
voz_instrumento:		; De 80h a BFh: el instrumento
	and 03fh		;431e
	inc a			;4320
	cp 010h		;4321
	jr c,voz_instrumento_fijo		;4323   ; de 16 en adelante, propio
	sub 010h		;4325
	push hl			;4327
	add a,a			;4328
	ld c,a			;4329
	ld b,000h		;432a
	add a,a			;432c
	ld l,a			;432d
	ld h,b			;432e
	add hl,hl			;432f
	add hl,hl			;4330
	sbc hl,bc		;4331
	ld bc,(04ce9h)		;4333   ; 14 bytes por instrumento
	add hl,bc			;4337
	push hl			;4338
	ld a,(hl)			;4339
	inc hl			;433a
	call o_vibrato		;433b   ; o_vibrato: Orden 2: el vibrato, cinco datos detras
	pop de			;433e
	ld hl,(04cf0h)		;433f   ; 0x4CF0 el instrumento que esta puesto en el FM
	xor a			;4342
	sbc hl,de		;4343
	jr z,voz_instrumento_435D		;4345
	ex de,hl			;4347   ; ¿es el que ya estaba?
	ld (04cf0h),hl		;4348   ; 0x4CF0 el instrumento que esta puesto en el FM
	ld bc,00006h		;434b
	add hl,bc			;434e
	ld a,(ix+00ch)		;434f   ; que voz es
	add a,030h		;4352   ; de numero a cifra
	ld b,a			;4354
	ld c,00fh		;4355
	call pon_fm		;4357   ; pon_fm: Un registro del FM
	call pon_instrumento		;435a   ; pon_instrumento: Uno propio: ocho registros
voz_instrumento_435D:
	pop hl			;435d
	xor a			;435e
voz_instrumento_fijo:		; Uno de los 15 que lleva el chip
	add a,a			;435f
	add a,a			;4360
	add a,a			;4361
	add a,a			;4362
	ld (ix+014h),a		;4363   ; el instrumento
	jp pon_volumen		;4366   ; el instrumento, en los cuatro bits de arriba
pon_instrumento:		; Uno propio: ocho registros
	ld c,000h		;4369
	ld b,008h		;436b
pon_instrumento_436D:
	push bc			;436d
	ld b,c			;436e
	ld c,(hl)			;436f
	inc hl			;4370
	call pon_fm		;4371   ; los ocho, uno a uno
	pop bc			;4374
	inc c			;4375
	djnz pon_instrumento_436D		;4376
	ret			;4378
voz_volumen_mas:		; De C0h a CFh: el volumen sube o baja
	ld b,(ix+00fh)		;4379   ; el volumen
	and 00fh		;437c
	add a,a			;437e
	add a,a			;437f
	add a,a			;4380
	add a,a			;4381
	sra a		;4382
	sra a		;4384
	jp m,voz_volumen_baja		;4386   ; lo que cambia, con su signo
	add a,004h		;4389
	ld c,a			;438b
	ld a,b			;438c
	sub c			;438d
	jp p,voz_volumen_pon		;438e   ; voz_volumen_pon: Y lo apunta
	xor a			;4391
	jr voz_volumen_pon		;4392   ; voz_volumen_pon: Y lo apunta
voz_volumen_baja:		; Con el signo cambiado
	ld c,a			;4394
	ld a,b			;4395
	sub c			;4396
	jp p,voz_volumen_pon		;4397   ; voz_volumen_pon: Y lo apunta
	ld a,07fh		;439a
voz_volumen_pon:		; Y lo apunta
	ld (ix+00fh),a		;439c   ; sin salirse
	jp pon_volumen		;439f   ; pon_volumen: El volumen y el instrumento, al chip
voz_octava:		; De D0h a D7h: la octava
	and 007h		;43a2
	ld (ix+010h),a		;43a4   ; la octava
	ret			;43a7
voz_corte:		; De D8h a DFh: cuanto antes se corta la nota
	call duracion		;43a8   ; duracion: Lo que dura una nota, de la tabla de duraciones
	ld (ix+012h),a		;43ab   ; cuanto antes se corta
	ret			;43ae
voz_nota:		; Una nota: arriba lo que dura, abajo cual es; 0, silencio
	ld c,a			;43af
	ld (ix+000h),l		;43b0   ; por donde va la partitura
	ld (ix+001h),h		;43b3   ; y su parte alta
	res 4,(ix+011h)		;43b6   ; ¿va ligada con la siguiente?
	ld a,(hl)			;43ba
	cp 0e7h		;43bb   ; ¿la siguiente va ligada?
	jr nz,voz_nota_43C3		;43bd
	set 4,(ix+011h)		;43bf   ; ¿va ligada con la siguiente?
voz_nota_43C3:
	ld a,c			;43c3
	rrca			;43c4
	rrca			;43c5
	rrca			;43c6
	rrca			;43c7
	call duracion		;43c8   ; duracion: Lo que dura una nota, de la tabla de duraciones
	ld (ix+00eh),a		;43cb   ; los cuadros que le quedan a la nota
	ld a,c			;43ce
	and 00fh		;43cf
	jp z,suelta_nota		;43d1   ; 15: sigue la que habia
	cp 00fh		;43d4
	ret z			;43d6
	call calcula_tono		;43d7   ; calcula_tono: El tono de la nota, con su octava y lo que se desafine
	ld a,(ix+011h)		;43da   ; como suena
	res 5,(ix+011h)		;43dd   ; ¿sigue sin volver a atacar?
	bit 5,a		;43e1
	jp nz,pon_tono		;43e3   ; el vibrato empieza otra vez
	ld a,c			;43e6
	ex af,af'			;43e7
	ld a,(ix+022h)		;43e8   ; vibrato: lo que tarda en empezar
	ld (ix+01ch),a		;43eb   ; los cuadros para el vibrato
	xor a			;43ee
	ld (ix+019h),a		;43ef   ; lo que se aparta del tono
	ld (ix+01ah),a		;43f2   ; y su parte alta
	ld (ix+01bh),080h		;43f5   ; los decimales de lo que se aparta
	call empieza_portamento		;43f9   ; la nota esta sonando
	res 1,(ix+011h)		;43fc   ; ¿ya ha empezado el vibrato?
	set 6,(ix+011h)		;4400   ; ¿esta sonando?
	jp pon_tono		;4404   ; pon_tono: El tono, al chip
empieza_portamento:		; Si la voz lleva portamento, lo prepara
	bit 3,(ix+00dh)		;4407   ; ¿lleva portamento?
	ret z			;440b
calcula_portamento:		; De cuanto se aparta y cuanto cambia en cada paso
	res 2,(ix+00dh)		;440c   ; ¿el portamento ha acabado?
	ld e,(ix+02bh)		;4410   ; portamento: lo deprisa que va
	ld h,(ix+021h)		;4413   ; lo que hay hasta el semitono
	call por_8		;4416   ; por_8: H por E: el resultado en HL
	ld (ix+01dh),l		;4419   ; el intervalo por el semitono
	ld (ix+01eh),h		;441c   ; y su parte alta
	ld (ix+01fh),l		;441f   ; lo que baja
	ld (ix+020h),h		;4422   ; y su parte alta
	ld a,l			;4425
	ld e,(ix+02ah)		;4426   ; portamento: cuantos semitonos
	call por_8		;4429   ; por_8: H por E: el resultado en HL
	ld h,a			;442c
	ld c,l			;442d
	ld b,h			;442e
	call por_8		;442f   ; por_8: H por E: el resultado en HL
	ld a,h			;4432
	add a,c			;4433
	ld e,a			;4434
	adc a,b			;4435
	sub e			;4436
	ld d,a			;4437
	ld a,l			;4438
	add a,080h		;4439
	ld (ix+01bh),a		;443b   ; 7.5 de redondeo
	ex de,hl			;443e
	ld bc,00000h		;443f
	adc hl,bc		;4442
	bit 7,(ix+02dh)		;4444   ; portamento: cada cuanto y hacia donde
	jr z,calcula_portamento_pon		;4448   ; calcula_portamento_pon: Lo apunta
	xor a			;444a
	sub l			;444b
	ld l,a			;444c
	sbc a,h			;444d
	sub l			;444e
	ld h,a			;444f
calcula_portamento_pon:		; Lo apunta
	ld (ix+019h),l		;4450   ; lo que se aparta del tono
	ld (ix+01ah),h		;4453   ; y su parte alta
	ld c,(ix+00dh)		;4456   ; como esta la voz
	res 4,c		;4459
	bit 6,(ix+02dh)		;445b   ; portamento: cada cuanto y hacia donde
	jr z,calcula_portamento_pon_4463		;445f
	set 4,c		;4461
calcula_portamento_pon_4463:
	ld a,(ix+029h)		;4463   ; portamento: lo que tarda en empezar
	ld (ix+02eh),a		;4466   ; portamento: los cuadros para el paso
	ld a,(ix+02ch)		;4469   ; portamento: cuantos pasos
	ld (ix+028h),a		;446c   ; los pasos que quedan
	set 5,c		;446f
	ld (ix+00dh),c		;4471   ; como esta la voz
	ret			;4474
calcula_tono:		; El tono de la nota, con su octava y lo que se desafine
	dec a			;4475
	ld b,a			;4476
	add a,a			;4477
	add a,b			;4478
	add a,068h		;4479   ; la tabla de notas esta en 0x4068: tres bytes cada una
	ld (04483h),a		;447b
	inc a			;447e
	ld (04489h),a		;447f
	ld a,(04068h)		;4482   ; 0x4068 Las doce notas del FM: lo que hay hasta la siguiente, y el tono
	ld (ix+021h),a		;4485   ; lo que hay hasta el semitono
	ld hl,(04069h)		;4488
	ld a,(ix+018h)		;448b   ; lo que se desafina
	ld e,a			;448e
	rla			;448f
	sbc a,a			;4490
	ld d,a			;4491
	add hl,de			;4492
	ld a,(ix+010h)		;4493   ; la octava
	add a,a			;4496
	or h			;4497
	ld (ix+016h),l		;4498   ; el tono de la nota
	ld (ix+017h),a		;449b   ; y su parte alta
	ret			;449e
pon_tono:		; El tono, al chip
	ld l,(ix+016h)		;449f   ; el tono de la nota
	ld h,(ix+017h)		;44a2   ; y su parte alta
	ld e,(ix+019h)		;44a5   ; lo que se aparta del tono
	ld d,(ix+01ah)		;44a8   ; a 0x10: la parte baja del tono
	add hl,de			;44ab
	ld a,h			;44ac
	and 01fh		;44ad
	ld h,a			;44af
	ld a,(ix+00ch)		;44b0   ; que voz es
	add a,010h		;44b3
	ld b,a			;44b5
	ld c,l			;44b6
	call pon_fm		;44b7   ; pon_fm: Un registro del FM
	ld a,b			;44ba
	add a,010h		;44bb   ; a 0x20: octava, pedal y si suena
	ld b,a			;44bd
	ld a,(ix+011h)		;44be   ; como suena
	and 0c0h		;44c1
	srl a		;44c3
	srl a		;44c5
	ld c,a			;44c7
	ld a,h			;44c8
	and 00fh		;44c9
	or c			;44cb
	ld c,a			;44cc
	jp pon_fm		;44cd   ; pon_fm: Un registro del FM
suelta_nota:		; Suelta la nota
	res 6,(ix+011h)		;44d0   ; ¿esta sonando?
	jr pon_tono		;44d4   ; pon_tono: El tono, al chip
pon_volumen:		; El volumen y el instrumento, al chip
	ld a,(04ce4h)		;44d6   ; lo que se haya apagado
	srl a		;44d9
	add a,(ix+00fh)		;44db   ; el volumen
	jr c,pon_volumen_44E3		;44de
	jp p,pon_volumen_44E5		;44e0
pon_volumen_44E3:
	ld a,07fh		;44e3
pon_volumen_44E5:
	rra			;44e5
	rra			;44e6
	rra			;44e7
	and 00fh		;44e8   ; y con el instrumento
	or (ix+014h)		;44ea   ; el instrumento
	ld c,a			;44ed
	ld a,(ix+00ch)		;44ee   ; que voz es
	add a,030h		;44f1   ; de numero a cifra
	ld b,a			;44f3
	jp pon_fm		;44f4   ; pon_fm: Un registro del FM
voz_cada_cuadro:		; Lo de cada cuadro: el portamento y el vibrato
	ld a,(04ce6h)		;44f7   ; 0x4CE6 si hay que volver a escribir los volumenes
	or a			;44fa
	call nz,pon_volumen		;44fb   ; pon_volumen: El volumen y el instrumento, al chip
	ld c,(ix+00dh)		;44fe   ; como esta la voz
	bit 3,c		;4501
	jr z,vibrato		;4503   ; vibrato: El vibrato
	bit 2,c		;4505
	jr nz,vibrato		;4507   ; vibrato: El vibrato
	dec (ix+02eh)		;4509   ; portamento: los cuadros para el paso
	ret nz			;450c
	ld a,(ix+02dh)		;450d   ; portamento: cada cuanto y hacia donde
	and 01fh		;4510
	ld (ix+02eh),a		;4512   ; cada cuantos cuadros
	dec (ix+028h)		;4515   ; los pasos que quedan
	jr nz,portamento_paso		;4518   ; portamento_paso: Un paso
	bit 5,(ix+02dh)		;451a   ; portamento: cada cuanto y hacia donde
	jr nz,portamento_vuelta		;451e   ; portamento_vuelta: Ida y vuelta
	set 2,c		;4520
	ld (ix+00dh),c		;4522   ; como esta la voz
	jp vibrato		;4525   ; vibrato: El vibrato
portamento_vuelta:		; Ida y vuelta
	ld a,(ix+02ch)		;4528   ; portamento: cuantos pasos
	ld (ix+028h),a		;452b   ; los pasos que quedan
	ld a,c			;452e
	xor 020h		;452f
	bit 5,a		;4531
	jr nz,portamento_vuelta_4537		;4533
	xor 010h		;4535
portamento_vuelta_4537:
	ld c,a			;4537
	ld (ix+00dh),c		;4538   ; como esta la voz
portamento_paso:		; Un paso
	bit 4,c		;453b
	jp nz,tono_baja		;453d   ; tono_baja: El tono baja
	jp tono_sube		;4540   ; tono_sube: El tono sube
vibrato:		; El vibrato
	bit 6,c		;4543
	ret z			;4545
	dec (ix+01ch)		;4546   ; los cuadros para el vibrato
	ret nz			;4549
	bit 1,(ix+011h)		;454a   ; ¿ya ha empezado el vibrato?
	jr nz,vibrato_paso		;454e   ; ¿ya ha empezado?
	ld e,(ix+021h)		;4550   ; lo que hay hasta el semitono
	ld h,(ix+023h)		;4553   ; vibrato: lo que sube
	call por_8		;4556   ; por_8: H por E: el resultado en HL
	ld (ix+01dh),l		;4559   ; lo que sube
	ld (ix+01eh),h		;455c   ; y su parte alta
	ld h,(ix+024h)		;455f   ; vibrato: lo que baja
	call por_8		;4562   ; por_8: H por E: el resultado en HL
	ld (ix+01fh),l		;4565   ; lo que baja
	ld (ix+020h),h		;4568   ; y su parte alta
	set 7,c		;456b
	ld b,(ix+026h)		;456d   ; vibrato: cuantos pasos baja
	bit 7,(ix+027h)		;4570   ; vibrato: cada cuanto, y hacia donde empieza
	jr nz,vibrato_empieza		;4574   ; vibrato_empieza: Media vuelta para empezar
	res 7,c		;4576
	ld b,(ix+025h)		;4578   ; vibrato: cuantos pasos sube
vibrato_empieza:		; Media vuelta para empezar
	srl b		;457b
	ld (ix+028h),b		;457d   ; los pasos que quedan
	ld (ix+01bh),080h		;4580   ; los decimales de lo que se aparta
	set 1,(ix+011h)		;4584   ; ¿ya ha empezado el vibrato?
vibrato_paso:		; Un paso
	ld a,(ix+027h)		;4588   ; vibrato: cada cuanto, y hacia donde empieza
	and 01fh		;458b
	ld (ix+01ch),a		;458d   ; los cuadros para el vibrato
	dec (ix+028h)		;4590   ; los pasos que quedan
	jr nz,vibrato_guarda		;4593   ; vibrato_guarda: Hacia donde va
	bit 7,c		;4595
	jr z,vibrato_paso_45A0		;4597
	res 7,c		;4599
	ld a,(ix+025h)		;459b   ; vibrato: cuantos pasos sube
	jr vibrato_paso_45A5		;459e
vibrato_paso_45A0:
	set 7,c		;45a0
	ld a,(ix+026h)		;45a2   ; vibrato: cuantos pasos baja
vibrato_paso_45A5:
	ld (ix+028h),a		;45a5   ; los pasos que quedan
vibrato_guarda:		; Hacia donde va
	ld (ix+00dh),c		;45a8   ; como esta la voz
	bit 7,c		;45ab
	jr nz,tono_baja		;45ad   ; tono_baja: El tono baja
tono_sube:		; El tono sube
	ld l,(ix+01dh)		;45af   ; lo que sube
	ld h,(ix+01eh)		;45b2   ; y su parte alta
	ld a,(ix+01bh)		;45b5   ; los decimales de lo que se aparta
	add a,l			;45b8
	ld (ix+01bh),a		;45b9   ; los decimales que se arrastran
	ld a,h			;45bc
	adc a,000h		;45bd
	ret z			;45bf
	add a,(ix+019h)		;45c0   ; lo que se aparta del tono
	ld e,a			;45c3
	ld (ix+019h),a		;45c4   ; lo que se aparta del tono
	adc a,(ix+01ah)		;45c7   ; y su parte alta
	sub e			;45ca
	ld (ix+01ah),a		;45cb   ; y su parte alta
	jp pon_tono		;45ce   ; pon_tono: El tono, al chip
tono_baja:		; El tono baja
	ld l,(ix+01fh)		;45d1   ; lo que baja
	ld h,(ix+020h)		;45d4   ; y su parte alta
	ld a,(ix+01bh)		;45d7   ; los decimales de lo que se aparta
	sub l			;45da
	ld (ix+01bh),a		;45db   ; los decimales de lo que se aparta
	ld a,h			;45de
	adc a,000h		;45df
	ret z			;45e1
	ld e,a			;45e2
	ld a,(ix+019h)		;45e3   ; lo que se aparta del tono
	sub e			;45e6
	ld (ix+019h),a		;45e7   ; lo que se aparta del tono
	ld a,(ix+01ah)		;45ea   ; y su parte alta
	sbc a,000h		;45ed
	ld (ix+01ah),a		;45ef   ; y su parte alta
	jp pon_tono		;45f2   ; pon_tono: El tono, al chip
por_8:		; H por E: el resultado en HL
	ld l,000h		;45f5
	ld d,l			;45f7   ; ocho bits
	ld b,008h		;45f8
por_8_45FA:
	add hl,hl			;45fa   ; suma si el bit es 1
	jr nc,por_8_45FE		;45fb
	add hl,de			;45fd
por_8_45FE:
	djnz por_8_45FA		;45fe
	ret			;4600
duracion:		; Lo que dura una nota, de la tabla de duraciones
	and 007h		;4601
	add a,(ix+00ah)		;4603   ; su tabla de duraciones
	ld e,a			;4606
	adc a,(ix+00bh)		;4607   ; y su parte alta
	sub e			;460a
	ld d,a			;460b
	ld a,(de)			;460c
	ret			;460d
tambores:		; Los tambores
	bit 0,(ix+00dh)		;460e   ; ¿ya ha acabado?
	ret nz			;4612
	ld a,(04ce6h)		;4613   ; 0x4CE6 si hay que volver a escribir los volumenes
	or a			;4616
	call nz,pon_volumen_tambores		;4617   ; los volumenes, otra vez
	ld a,(04ce5h)		;461a   ; 0x4CE5 si este cuadro no toca
	or a			;461d
	ret nz			;461e
	dec (ix+00eh)		;461f   ; los cuadros que le quedan a la nota
	ret nz			;4622
	ld l,(ix+000h)		;4623   ; por donde va la partitura
	ld h,(ix+001h)		;4626   ; y su parte alta
tambores_lee:		; Un byte de su partitura
	ld a,(hl)			;4629
	inc hl			;462a
	or a			;462b
	jp p,tambores_toca		;462c   ; tambores_toca: Un golpe: un bit por tambor
	ld bc,tambores_lee		;462f
	push bc			;4632
	cp 0a0h		;4633
	jp c,tambores_suelta		;4635   ; tambores_suelta: Suelta alguno
	cp 0c8h		;4638
	jp c,tambores_duracion		;463a   ; tambores_duracion: La duracion de los que no la traen
	cp 0cdh		;463d
	jp c,tambores_mas		;463f   ; tambores_mas: El volumen de uno, un poco mas o menos
	cp 0d2h		;4642
	jp c,tambores_volumen		;4644   ; tambores_volumen: El volumen de uno
tambores_orden:		; Las ordenes, de la segunda tabla
	and 00fh		;4647
	add a,a			;4649   ; dos bytes por orden
	add a,048h		;464a
	ld (04653h),a		;464c
	ld a,(hl)			;464f
	inc hl			;4650
	ld iy,(04048h)		;4651   ; la direccion, de la segunda tabla
	jp (iy)		;4655
tambores_toca:		; Un golpe: un bit por tambor
	ld e,a			;4657
	and 01fh		;4658
	jr z,tambores_espera		;465a   ; tambores_espera: Y cuanto se espera
	cpl			;465c
	and 01fh		;465d
	and (ix+015h)		;465f   ; y su parte alta
	or 020h		;4662
	ld c,a			;4664   ; los que se van a tocar, se sueltan antes
	ld b,00eh		;4665
	call pon_fm		;4667   ; pon_fm: Un registro del FM
	ld a,e			;466a
	and 01fh		;466b
	or 020h		;466d
	or (ix+015h)		;466f   ; y se tocan
	ld (ix+015h),a		;4672   ; y su parte alta
	ld c,a			;4675
	ld b,00eh		;4676
	call pon_fm		;4678   ; pon_fm: Un registro del FM
tambores_espera:		; Y cuanto se espera
	bit 5,e		;467b
	jr z,tambores_espera_4684		;467d
	ld a,(hl)			;467f
	inc hl			;4680   ; bit 5: trae detras lo que dura
	jp tambores_espera_4687		;4681
tambores_espera_4684:
	ld a,(ix+014h)		;4684   ; el instrumento
tambores_espera_4687:
	ld (ix+00eh),a		;4687   ; los cuadros que le quedan a la nota
	ld (ix+000h),l		;468a   ; por donde va la partitura
	ld (ix+001h),h		;468d   ; y su parte alta
	ret			;4690
tambores_suelta:		; Suelta alguno
	cpl			;4691
	and 01fh		;4692
	and (ix+015h)		;4694   ; y su parte alta
	or 020h		;4697   ; los que no se han soltado
	ld (ix+015h),a		;4699   ; y su parte alta
	ld c,a			;469c
	ld b,00eh		;469d
	jp pon_fm		;469f   ; pon_fm: Un registro del FM
tambores_duracion:		; La duracion de los que no la traen
	call duracion		;46a2   ; duracion: Lo que dura una nota, de la tabla de duraciones
	ld (ix+014h),a		;46a5   ; el instrumento
	ret			;46a8
tambores_mas:		; El volumen de uno, un poco mas o menos
	sub 0c8h		;46a9
	ld c,a			;46ab
	ld b,000h		;46ac
	ld d,(hl)			;46ae
	inc hl			;46af
	push hl			;46b0
	ld hl,04cdah		;46b1   ; 0x4CDA los cinco volumenes de los tambores
	add hl,bc			;46b4
	ld a,(hl)			;46b5
	and 00fh		;46b6   ; no menos que 0
	add a,d			;46b8
	jp p,tambores_mas_46BD		;46b9
	xor a			;46bc
tambores_mas_46BD:
	cp 010h		;46bd   ; ni mas que 15
	jr c,tambores_mas_46C3		;46bf
	ld a,00fh		;46c1
tambores_mas_46C3:
	ld (hl),a			;46c3
	pop hl			;46c4
	jp pon_volumen_tambores		;46c5   ; pon_volumen_tambores: Los cinco volumenes, al chip
tambores_volumen:		; El volumen de uno
	sub 0cdh		;46c8
	ld c,a			;46ca
	ld b,000h		;46cb
	ld d,(hl)			;46cd
	inc hl			;46ce
	push hl			;46cf
	ld hl,04cdah		;46d0   ; 0x4CDA los cinco volumenes de los tambores
	add hl,bc			;46d3
	ld (hl),d			;46d4
	pop hl			;46d5
pon_volumen_tambores:		; Los cinco volumenes, al chip
	push hl			;46d6
	ld a,(04ce4h)		;46d7   ; lo que se haya apagado
	rrca			;46da
	rrca			;46db
	rrca			;46dc
	rrca			;46dd
	and 00fh		;46de
	ld e,a			;46e0
	ld hl,04cdah		;46e1   ; 0x4CDA los cinco volumenes de los tambores
	ld a,(hl)			;46e4
	inc hl			;46e5
	call volumen_tope		;46e6   ; volumen_tope: Con lo que se haya apagado, hasta 15
	ld c,a			;46e9
	ld b,036h		;46ea   ; registro 36h: el bombo
	call pon_fm		;46ec   ; pon_fm: Un registro del FM
	ld d,002h		;46ef
pon_volumen_tambores_46F1:
	ld a,(hl)			;46f1
	inc hl			;46f2
	call volumen_tope		;46f3   ; volumen_tope: Con lo que se haya apagado, hasta 15
	add a,a			;46f6
	add a,a			;46f7
	add a,a			;46f8
	add a,a			;46f9
	ld c,a			;46fa
	ld a,(hl)			;46fb
	inc hl			;46fc
	call volumen_tope		;46fd   ; volumen_tope: Con lo que se haya apagado, hasta 15
	or c			;4700
	ld c,a			;4701
	inc b			;4702
	call pon_fm		;4703   ; pon_fm: Un registro del FM
	dec d			;4706
	jr nz,pon_volumen_tambores_46F1		;4707
	pop hl			;4709
	ret			;470a
volumen_tope:		; Con lo que se haya apagado, hasta 15
	add a,e			;470b
	cp 010h		;470c
	ret c			;470e
	ld a,00fh		;470f
	ret			;4711
o_duraciones:		; Orden 0: que tabla de duraciones
	add a,a			;4712
	add a,a			;4713
	add a,a			;4714
	ld de,(04cebh)		;4715   ; ocho duraciones por tabla
	add a,e			;4719
	ld e,a			;471a   ; ocho bytes por tabla
	ld (ix+00ah),a		;471b   ; su tabla de duraciones
	adc a,d			;471e
	sub e			;471f
	ld (ix+00bh),a		;4720   ; y su parte alta
	ret			;4723
o_marca_mas:		; Orden 1: suma uno a una bandera
	push hl			;4724
	add a,00ch		;4725
	ld l,a			;4727   ; las banderas, en la misma pagina que el motor
	ld h,040h		;4728
	inc (hl)			;472a
	pop hl			;472b
	ret			;472c
o_marca:		; Orden 2: pone una bandera
	ld e,(hl)			;472d
	inc hl			;472e
	push hl			;472f
	add a,00ch		;4730   ; en la pagina 40h, desde 0Ch
	ld l,a			;4732
	ld h,040h		;4733
	ld (hl),e			;4735
	pop hl			;4736
	ret			;4737
o_vueltas:		; Orden 3: cuantas vueltas
	ld c,a			;4738
	and 003h		;4739
	add a,006h		;473b   ; el contador, dentro de la instruccion
	ld (04746h),a		;473d
	srl c		;4740
	srl c		;4742
	ld (ix+006h),c		;4744   ; cuantas vueltas quedan
	ret			;4747
o_repite:		; Orden 4: vuelve, si quedan vueltas
	call lee_salto		;4748   ; lee_salto: Donde se salta, y que contador
	ld (04750h),a		;474b
	dec (ix+006h)		;474e   ; cuantas vueltas quedan
	ret z			;4751
	ld a,d			;4752
	and 03fh		;4753
	ld d,a			;4755
o_salta_a:		; Salta
	ld hl,(04ce7h)		;4756   ; 0x4CE7 la partitura
	add hl,de			;4759
	ret			;475a
o_salta:		; Orden 5: salta
	ld e,a			;475b
	ld d,(hl)			;475c
	jr o_salta_a		;475d   ; o_salta_a: Salta
o_llama:		; Orden 6: toca un trozo y vuelve
	ld e,a			;475f
	ld d,(hl)			;4760
	inc hl			;4761
	ld (ix+002h),l		;4762   ; a donde se vuelve
	ld (ix+003h),h		;4765   ; aqui se vuelve
	ld c,(ix+00ah)		;4768   ; su tabla de duraciones
	ld b,(ix+00bh)		;476b   ; y su parte alta
	ld (ix+004h),c		;476e   ; cuenta desde el principio de la partitura
	ld (ix+005h),b		;4771   ; y su parte alta
	ld hl,(04ce7h)		;4774   ; 0x4CE7 la partitura
	add hl,de			;4777
	ret			;4778
o_vuelve:		; Orden 7: vuelve
	ld l,(ix+002h)		;4779   ; a donde se vuelve
	ld h,(ix+003h)		;477c   ; y su parte alta
	ld e,(ix+004h)		;477f   ; las duraciones que habia
	ld d,(ix+005h)		;4782   ; y su parte alta
	ld (ix+00ah),e		;4785   ; su tabla de duraciones
	ld (ix+00bh),d		;4788   ; y su parte alta
	ret			;478b
o_acaba:		; Orden 15: la voz ha acabado; si no queda ninguna, calla
	pop bc			;478c
	set 0,(ix+00dh)		;478d   ; ¿ya ha acabado?
	ld hl,04cefh		;4791   ; siete partes: seis voces y los tambores
	inc (hl)			;4794
	ld a,(hl)			;4795
	cp 007h		;4796
	ret nz			;4798
	ld a,03fh		;4799
	ld (0400ah),a		;479b   ; 0x400A si no hay musica
	jp calla_fm		;479e   ; calla_fm: Suelta las nueve voces de FM
lee_salto:		; Donde se salta, y que contador
	ld e,a			;47a1
	ld d,(hl)			;47a2
	inc hl			;47a3
	ld a,d			;47a4
	rlca			;47a5   ; los dos bits de arriba: que contador
	rlca			;47a6
	and 003h		;47a7
	add a,006h		;47a9   ; el registro de la ficha: del 6 al 9
	ret			;47ab
pon_mezclador:		; El registro 7 del PSG, para el ruido
	ld a,(04013h)		;47ac   ; 0x4013 el registro 7 del PSG, para el ruido
	and 03fh		;47af
	or 080h		;47b1
	ld c,a			;47b3
	ld b,007h		;47b4
pon_psg:		; Un registro del PSG: B cual, C cuanto
	ld a,b			;47b6
	out (0a0h),a		;47b7   ; el puerto A0h: que registro del PSG
	ld a,c			;47b9
	out (0a1h),a		;47ba   ; el puerto A1h: lo que se escribe
	ret			;47bc
pon_fm:		; Un registro del FM
	ex (sp),hl			;47bd   ; una espera: el FM es lento
	ex (sp),hl			;47be
	nop			;47bf
	nop			;47c0
	ld a,b			;47c1
	out (07ch),a		;47c2   ; por los puertos 7Ch y 7Dh
	ex (sp),hl			;47c4
	ex (sp),hl			;47c5
	nop			;47c6
	nop			;47c7
	ld a,c			;47c8
	out (07dh),a		;47c9
	ret			;47cb
ruidos:		; Los ruidos, en dos voces del PSG
	ld a,(0400eh)		;47cc   ; 0x400E el ruido que se pide
	or a			;47cf
	jp z,ruido_sigue		;47d0   ; ¿se pide alguno?
	ld d,a			;47d3
	and 07fh		;47d4
	ld e,a			;47d6
	inc e			;47d7
	xor a			;47d8
	ld (0400eh),a		;47d9   ; 0x400E el ruido que se pide
	ld a,d			;47dc
	or a			;47dd
	ld hl,(0400fh)		;47de   ; 0x400F donde esta el ruido que se pide con el bit 7
	jp m,ruido_empieza		;47e1   ; el bit 7: esta fuera de la tabla
	dec a			;47e4
	ld l,a			;47e5
	add a,a			;47e6
	add a,l			;47e7
	ld l,a			;47e8
	ld h,000h		;47e9   ; tres bytes por ruido
	ld bc,04cf3h		;47eb   ; 0x4CF3 donde esta cada ruido y lo que manda
	add hl,bc			;47ee
	ld e,(hl)			;47ef
	inc hl			;47f0
	ld d,(hl)			;47f1
	inc hl			;47f2
	ld a,(hl)			;47f3
	ex de,hl			;47f4
	ld e,a			;47f5
ruido_empieza:		; ¿Manda mas que el que suena?
	ld a,(04012h)		;47f6   ; 0x4012 lo que manda el ruido que suena
	cp e			;47f9
	jp nc,ruido_sigue		;47fa   ; el que suena manda mas
	dec e			;47fd
	ld a,e			;47fe
	ld (04012h),a		;47ff   ; 0x4012 lo que manda el ruido que suena
	ld a,0ffh		;4802
	ld (04011h),a		;4804   ; 0x4011 si hay un ruido en marcha
	ld a,(hl)			;4807
	inc hl			;4808
	ld (04013h),a		;4809   ; 0x4013 el registro 7 del PSG, para el ruido
	ld b,a			;480c
	inc hl			;480d
	ld a,b			;480e
	and 038h		;480f
	cp 038h		;4811
	ld a,000h		;4813   ; 38h: sin ruido blanco
	jr z,ruido_voces		;4815   ; ruido_voces: Que voces lleva
	ld a,(hl)			;4817
	inc hl			;4818
	ld b,a			;4819
	and 01fh		;481a
	ld (04aebh),a		;481c   ; 0x4AEB el tono del ruido
	ld a,b			;481f
	rrca			;4820
	rrca			;4821
	rrca			;4822
	rrca			;4823
	rrca			;4824
	and 003h		;4825
	ld (04af0h),a		;4827   ; 0x4AF0 como cambia el ruido blanco
	ld e,(hl)			;482a
	inc hl			;482b
	ld a,e			;482c
	rlca			;482d
	sbc a,a			;482e
	ld d,a			;482f
	ld (04afch),de		;4830   ; 0x4AFC lo que cambia
	ld a,(hl)			;4834
	inc hl			;4835
	ld (04afbh),a		;4836   ; 0x4AFB lo que tarda en cambiar
	xor a			;4839
	ld (04afah),a		;483a   ; 0x4AFA la cuenta del cambio
	dec a			;483d
ruido_voces:		; Que voces lleva
	ld (04aech),a		;483e   ; 0x4AEC si lleva ruido blanco
	push hl			;4841
	call pon_mezclador		;4842   ; pon_mezclador: El registro 7 del PSG, para el ruido
	pop hl			;4845
	ld ix,04afeh		;4846   ; 0x4AFE las dos voces del ruido
	ld a,(04013h)		;484a   ; 0x4013 el registro 7 del PSG, para el ruido
	ld c,a			;484d
	ld b,000h		;484e
	ld a,002h		;4850
ruido_voces_4852:
	ex af,af'			;4852
	xor a			;4853
	rr c		;4854
	jr nc,ruido_voces_485C		;4856
	bit 2,c		;4858
	jr nz,ruido_voces_486E		;485a   ; de dos voces, las que diga el primer byte
ruido_voces_485C:
	ld (ix+00fh),a		;485c   ; por que cuarto de la nota va
	ld (ix+010h),a		;485f   ; los cuadros que lleva en ese cuarto
	inc b			;4862
	ld (ix+011h),l		;4863   ; la nota que sigue
	ld (ix+012h),h		;4866   ; y su parte alta
	ld de,00007h		;4869
	add hl,de			;486c
	cpl			;486d
ruido_voces_486E:
	ld (ix+00eh),a		;486e   ; ¿esta voz lleva ruido?
	ld de,00013h		;4871
	add ix,de		;4874
	ex af,af'			;4876
	dec a			;4877
	jr nz,ruido_voces_4852		;4878   ; siete bytes por nota
	ld a,b			;487a
	add a,a			;487b
	add a,a			;487c
	add a,a			;487d
	sub b			;487e
	ld l,a			;487f
	xor a			;4880
	ld h,a			;4881
	ld (04aedh),hl		;4882   ; 0x4AED lo que hay que saltar para la nota siguiente
ruido_sigue:		; El que este sonando
	ld a,(04011h)		;4885   ; 0x4011 si hay un ruido en marcha
	or a			;4888
	ret z			;4889
	xor a			;488a
	ld (04aefh),a		;488b   ; 0x4AEF si queda alguna voz del ruido
	ld a,(04aech)		;488e   ; 0x4AEC si lleva ruido blanco
	or a			;4891
	jr z,ruido_cada_voz		;4892   ; ruido_cada_voz: Una voz y la otra
	ld ix,04af0h		;4894   ; 0x4AF0 como cambia el ruido blanco
	call ruido_cambia		;4898   ; ruido_cambia: El cambio de tono de este cuadro
	ld hl,(04af7h)		;489b   ; 0x4AF7 cuanto ha cambiado ya
	ld a,(04aebh)		;489e   ; 0x4AEB el tono del ruido
	ld e,a			;48a1
	ld d,000h		;48a2
	call suma_tope		;48a4   ; el registro 6 llega a 31
	ld a,l			;48a7
	cp 020h		;48a8
	jr c,ruido_sigue_48AE		;48aa
	ld a,01fh		;48ac
ruido_sigue_48AE:
	ld c,a			;48ae
	ld b,006h		;48af
	call pon_psg		;48b1   ; pon_psg: Un registro del PSG: B cual, C cuanto
ruido_cada_voz:		; Una voz y la otra
	ld ix,04afeh		;48b4   ; 0x4AFE las dos voces del ruido
	xor a			;48b8
	ld (04aeah),a		;48b9   ; 0x4AEA de que voz del PSG se trata
ruido_cada_voz_48BC:
	ld a,(ix+00eh)		;48bc   ; ¿esta voz lleva ruido?
	or a			;48bf
	jp z,ruido_otra_voz		;48c0   ; ruido_otra_voz: La otra voz
	ld e,(ix+011h)		;48c3   ; la nota que sigue
	ld d,(ix+012h)		;48c6   ; y su parte alta
	defb 0fdh,06bh	;ld iyl,e		;48c9
	defb 0fdh,062h	;ld iyh,d		;48cb
	ld a,(ix+00fh)		;48cd   ; por que cuarto de la nota va
	or (ix+010h)		;48d0   ; los cuadros que lleva en ese cuarto
	call z,ruido_nota		;48d3   ; ruido_nota: Prepara el cambio de tono de una nota
	ld a,(ix+00fh)		;48d6   ; por que cuarto de la nota va
	cp 004h		;48d9
	jr c,ruido_volumen		;48db   ; cuatro cuartos por nota
	ld c,009h		;48dd
	ld a,(04aeah)		;48df   ; 0x4AEA de que voz del PSG se trata
	or a			;48e2
	jr z,ruido_cierra_voz		;48e3   ; ruido_cierra_voz: Se ha acabado: cierra la voz
	rlc c		;48e5
	dec a			;48e7
	jr z,ruido_cierra_voz		;48e8   ; ruido_cierra_voz: Se ha acabado: cierra la voz
	rlc c		;48ea
ruido_cierra_voz:		; Se ha acabado: cierra la voz
	ld a,(04013h)		;48ec   ; 0x4013 el registro 7 del PSG, para el ruido
	or c			;48ef   ; el bit de esa voz, cerrado
	ld (04013h),a		;48f0   ; 0x4013 el registro 7 del PSG, para el ruido
	call pon_mezclador		;48f3   ; pon_mezclador: El registro 7 del PSG, para el ruido
	xor a			;48f6
	jr ruido_pinta		;48f7   ; ruido_pinta: Al chip, y a la nota siguiente si toca
ruido_volumen:		; El volumen del cuarto de la nota que toque
	ld b,a			;48f9
	ld a,(04011h)		;48fa   ; 0x4011 si hay un ruido en marcha
	ld (04aefh),a		;48fd   ; 0x4AEF si queda alguna voz del ruido
	srl b		;4900
	push af			;4902   ; dos volumenes por byte
	ld a,b			;4903
	add a,005h		;4904
	ld l,a			;4906
	ld h,000h		;4907
	defb 0fdh,04dh	;ld c,iyl		;4909
	defb 0fdh,044h	;ld b,iyh		;490b
	add hl,bc			;490d
	ld b,(hl)			;490e
	pop af			;490f
	ld a,b			;4910
	jr nc,ruido_pinta		;4911   ; ruido_pinta: Al chip, y a la nota siguiente si toca
	rrca			;4913
	rrca			;4914
	rrca			;4915
	rrca			;4916
ruido_pinta:		; Al chip, y a la nota siguiente si toca
	and 00fh		;4917
	ld c,a			;4919
	ld a,(04aeah)		;491a   ; 0x4AEA de que voz del PSG se trata
	add a,008h		;491d
	ld b,a			;491f
	call pon_psg		;4920   ; pon_psg: Un registro del PSG: B cual, C cuanto
	call ruido_cambia		;4923   ; ruido_cambia: El cambio de tono de este cuadro
	inc (ix+010h)		;4926   ; los cuadros que lleva en ese cuarto
	ld a,(ix+010h)		;4929   ; los cuadros que lleva en ese cuarto
	cp (iy+004h)		;492c   ; cuantos cuadros dura cada cuarto
	jr nz,ruido_tono		;492f   ; ruido_tono: El tono, con lo que haya cambiado
	inc (ix+00fh)		;4931   ; ¿se ha acabado el cuarto?
	ld (ix+010h),000h		;4934   ; los cuadros que lleva en ese cuarto
	ld a,(ix+00fh)		;4938   ; por que cuarto de la nota va
	cp 004h		;493b
	jr nc,ruido_pinta_494E		;493d
	bit 7,(iy+003h)		;493f   ; ¿el cambio vuelve a empezar en cada cuarto?
	jr z,ruido_tono		;4943   ; ruido_tono: El tono, con lo que haya cambiado
	ld (ix+00ah),000h		;4945   ; ¿el cambio vuelve a empezar?
	call ruido_cambia		;4949   ; ruido_cambia: El cambio de tono de este cuadro
	jr ruido_tono		;494c   ; ruido_tono: El tono, con lo que haya cambiado
ruido_pinta_494E:
	bit 7,(iy+000h)		;494e   ; ¿es la ultima nota?
	jr nz,ruido_tono		;4952   ; era la ultima
	defb 0fdh,05dh	;ld e,iyl		;4954
	defb 0fdh,054h	;ld d,iyh		;4956
	ld hl,(04aedh)		;4958   ; 0x4AED lo que hay que saltar para la nota siguiente
	add hl,de			;495b
	ld (ix+011h),l		;495c   ; la nota que sigue
	ld (ix+012h),h		;495f   ; y su parte alta
	ld (ix+00fh),000h		;4962   ; por que cuarto de la nota va
ruido_tono:		; El tono, con lo que haya cambiado
	ld a,(iy+003h)		;4966   ; la nota y la octava
	ld b,a			;4969
	and 00fh		;496a
	add a,a			;496c
	ld l,a			;496d
	ld h,000h		;496e   ; las doce notas
	ld de,04ad2h		;4970   ; 0x4AD2 Las doce notas del PSG
	add hl,de			;4973
	ld e,(hl)			;4974
	inc hl			;4975
	ld d,(hl)			;4976
	ld l,(ix+007h)		;4977   ; cuanto ha cambiado ya
	ld h,(ix+008h)		;497a   ; y su parte alta
	call suma_tope		;497d   ; suma_tope: Suma, sin bajar de cero
	ld a,b			;4980
	rra			;4981
	rra			;4982
	rra			;4983
	rra			;4984
	and 007h		;4985
	jr z,ruido_tono_tope		;4987   ; ruido_tono_tope: Como mucho, FFFh
	ld b,a			;4989
ruido_tono_498A:
	srl h		;498a   ; una octava, la mitad
	rr l		;498c
	djnz ruido_tono_498A		;498e
ruido_tono_tope:		; Como mucho, FFFh
	ld a,h			;4990
	and 0f0h		;4991
	jr z,ruido_tono_tope_4998		;4993
	ld hl,00fffh		;4995
ruido_tono_tope_4998:
	ld a,(04aeah)		;4998   ; 0x4AEA de que voz del PSG se trata
	add a,a			;499b
	ld b,a			;499c
	ld c,l			;499d
	call pon_psg		;499e   ; dos registros por voz
	inc b			;49a1
	ld c,h			;49a2
	call pon_psg		;49a3   ; pon_psg: Un registro del PSG: B cual, C cuanto
ruido_otra_voz:		; La otra voz
	ld bc,00013h		;49a6
	add ix,bc		;49a9
	ld hl,04aeah		;49ab   ; 0x4AEA de que voz del PSG se trata
	inc (hl)			;49ae
	ld a,(hl)			;49af
	cp 002h		;49b0
	jp nz,ruido_cada_voz_48BC		;49b2
	ld a,(04aefh)		;49b5   ; 0x4AEF si queda alguna voz del ruido
	ld (04011h),a		;49b8   ; 0x4011 si hay un ruido en marcha
	or a			;49bb
	ret nz			;49bc
	ld (04012h),a		;49bd   ; 0x4012 lo que manda el ruido que suena
	ld (04aech),a		;49c0   ; 0x4AEC si lleva ruido blanco
	ret			;49c3
ruido_nota:		; Prepara el cambio de tono de una nota
	ld a,(iy+000h)		;49c4   ; cuanto, y de que clase
	push af			;49c7
	and 00fh		;49c8
	inc a			;49ca
	ld e,a			;49cb
	ld a,(iy+001h)		;49cc   ; lo que cambia el tono
	or a			;49cf
	push af			;49d0
	jp p,ruido_nota_49D6		;49d1
	neg		;49d4
ruido_nota_49D6:
	ld h,a			;49d6
	call por_8		;49d7   ; por_8: H por E: el resultado en HL
	pop af			;49da
	jp p,ruido_nota_49E4		;49db
	xor a			;49de
	sub l			;49df
	ld l,a			;49e0
	sbc a,a			;49e1
	sub h			;49e2
	ld h,a			;49e3
ruido_nota_49E4:
	ld (ix+00ch),l		;49e4   ; lo que cambia
	ld (ix+00dh),h		;49e7   ; y su parte alta
	pop af			;49ea
	rr a		;49eb
	rr a		;49ed
	rr a		;49ef
	rr a		;49f1
	and 003h		;49f3
	ld (ix+000h),a		;49f5   ; que clase de cambio: ninguno, rampa, onda o golpes
	ld a,(iy+002h)		;49f8   ; lo que tarda
	ld (ix+00bh),a		;49fb   ; lo que tarda
	ld (ix+00ah),000h		;49fe   ; ¿ya ha empezado el cambio?
	ret			;4a02
suma_tope:		; Suma, sin bajar de cero
	add hl,de			;4a03
	bit 7,h		;4a04
	ret z			;4a06
	ld hl,00000h		;4a07
	ret			;4a0a
ruido_cambia:		; El cambio de tono de este cuadro
	ld de,ruido_cambia_fin		;4a0b
	push de			;4a0e
	ld a,(ix+00ah)		;4a0f   ; ¿ya ha empezado el cambio?
	or a			;4a12
	ld a,(ix+000h)		;4a13   ; que clase de cambio: ninguno, rampa, onda o golpes
	jr z,ruido_cambia_4A1D		;4a16
	or a			;4a18
	jr z,cambio_rampa_4A7D		;4a19
	jr cambio_rampa_paso		;4a1b   ; cambio_rampa_paso: Un paso
ruido_cambia_4A1D:
	or a			;4a1d
	jr z,cambio_nada		;4a1e   ; cambio_nada: Sin cambio
	jr cambio_rampa		;4a20   ; ¿ha empezado?
ruido_cambia_fin:		; Ha dado una vuelta entera a la cuenta
	inc (ix+00ah)		;4a22   ; ¿ya ha empezado el cambio?
	ret nz			;4a25
	ld (ix+00ah),080h		;4a26   ; ¿ya ha empezado el cambio?
	ret			;4a2a
cambio_nada:		; Sin cambio
	ld (ix+007h),000h		;4a2b   ; cuanto ha cambiado ya
	ld (ix+008h),000h		;4a2f   ; y su parte alta
	ret			;4a33
cambio_rampa:		; Reparte el cambio entre los cuadros que dura
	ld a,(ix+00bh)		;4a34   ; lo que tarda
	ld (ix+004h),a		;4a37   ; cuantos cuadros dura
	ld l,(ix+00ch)		;4a3a   ; lo que cambia
	ld h,(ix+00dh)		;4a3d   ; con su signo
	ld (ix+005h),l		;4a40   ; lo que tiene que cambiar
	ld (ix+006h),h		;4a43   ; y su parte alta
	ld a,h			;4a46
	or a			;4a47
	jp p,cambio_rampa_4A51		;4a48
	xor a			;4a4b
	sub l			;4a4c
	ld l,a			;4a4d
	sbc a,a			;4a4e
	sub h			;4a4f
	ld h,a			;4a50
cambio_rampa_4A51:
	ld c,(ix+004h)		;4a51   ; cuantos cuadros dura
	xor a			;4a54
	ld d,a			;4a55
	ld e,a			;4a56
	ex de,hl			;4a57
	ld b,010h		;4a58
cambio_rampa_4A5A:
	ex de,hl			;4a5a   ; division de 16 bits
	add hl,hl			;4a5b
	adc a,a			;4a5c
	jr c,cambio_rampa_4A62		;4a5d
	cp c			;4a5f
	jr c,cambio_rampa_4A64		;4a60
cambio_rampa_4A62:
	sub c			;4a62
	or a			;4a63
cambio_rampa_4A64:
	ccf			;4a64
	ex de,hl			;4a65
	adc hl,hl		;4a66   ; el resto, aparte
	djnz cambio_rampa_4A5A		;4a68
	ld (ix+001h),l		;4a6a   ; cuanto cambia en cada cuadro
	ld (ix+002h),h		;4a6d   ; y su parte alta
	ld (ix+003h),a		;4a70   ; lo que sobra de la division
	xor a			;4a73
	ld (ix+007h),a		;4a74   ; cuanto ha cambiado ya
	ld (ix+008h),a		;4a77   ; y su parte alta
	ld (ix+009h),a		;4a7a   ; el resto que se arrastra
cambio_rampa_4A7D:
	ret			;4a7d
cambio_rampa_paso:		; Un paso
	ld l,(ix+001h)		;4a7e   ; cuanto cambia en cada cuadro
	ld h,(ix+002h)		;4a81   ; y su parte alta
	ld e,(ix+005h)		;4a84   ; lo que falta
	ld d,(ix+006h)		;4a87   ; y su parte alta
	bit 7,d		;4a8a
	jr z,cambio_rampa_paso_4A94		;4a8c
	xor a			;4a8e   ; el signo
	sub l			;4a8f
	ld l,a			;4a90
	sbc a,a			;4a91
	sub h			;4a92
	ld h,a			;4a93
cambio_rampa_paso_4A94:
	ld c,(ix+007h)		;4a94   ; cuanto ha cambiado ya
	ld b,(ix+008h)		;4a97   ; y su parte alta
	add hl,bc			;4a9a
	ld a,(ix+009h)		;4a9b   ; el resto que se arrastra
	add a,(ix+003h)		;4a9e   ; lo que sobra se reparte
	jr c,cambio_rampa_paso_4AAB		;4aa1
	cp (ix+004h)		;4aa3   ; cuantos cuadros dura
	jr c,cambio_rampa_paso_4AB2		;4aa6
	sub (ix+004h)		;4aa8   ; cuantos cuadros dura
cambio_rampa_paso_4AAB:
	inc hl			;4aab
	bit 7,d		;4aac
	jr z,cambio_rampa_paso_4AB2		;4aae
	dec hl			;4ab0
	dec hl			;4ab1
cambio_rampa_paso_4AB2:
	ld (ix+007h),l		;4ab2   ; cuanto ha cambiado ya
	ld (ix+008h),h		;4ab5   ; y su parte alta
	ld (ix+009h),a		;4ab8   ; el resto que se arrastra
	ex de,hl			;4abb   ; ¿ya ha llegado?
	or a			;4abc
	sbc hl,de		;4abd
	jr nz,cambio_rampa_paso_4ACB		;4abf
	xor a			;4ac1
	sub (ix+005h)		;4ac2   ; lo que tiene que cambiar
	ld e,a			;4ac5
	sbc a,a			;4ac6
	sub (ix+006h)		;4ac7   ; y su parte alta
	ld d,a			;4aca
cambio_rampa_paso_4ACB:
	ld (ix+007h),e		;4acb   ; cuanto ha cambiado ya
	ld (ix+008h),d		;4ace   ; lo nuevo
	ret			;4ad1

; ----------------------------------------------------------------------
; DATOS notas_psg: Las doce notas del PSG
;   0x4ad2..0x4aea  (24 bytes)
DATA_notas_psg:
	defw 00d5dh,00c9ch,00be7h,00b3ch,00a9bh,00a02h,00973h,008ebh,0086bh,007f2h,00780h,00714h	; 4ad2

; ----------------------------------------------------------------------
; DATOS fichas: Las fichas de las voces y las variables, a cero
;   0x4aea..0x4cf3  (521 bytes)
DATA_fichas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4aea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4afa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4b9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4baa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4bfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4c9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4caa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4cea  .........

; ----------------------------------------------------------------------
; DATOS ruidos_donde: Los 24 ruidos: donde estan y lo que mandan
;   0x4cf3..0x4d3b  (72 bytes)
DATA_ruidos_donde:
	defb 07eh,04dh,001h	; 4cf3
	defb 087h,04dh,001h	; 4cf6
	defb 03bh,04dh,001h	; 4cf9
	defb 04bh,04dh,001h	; 4cfc
	defb 05bh,04dh,001h	; 4cff
	defb 06eh,04dh,002h	; 4d02
	defb 090h,04dh,004h	; 4d05
	defb 0a9h,04dh,003h	; 4d08
	defb 0a0h,04dh,005h	; 4d0b
	defb 0bch,04dh,006h	; 4d0e
	defb 0dah,04dh,007h	; 4d11
	defb 0f8h,04dh,006h	; 4d14
	defb 035h,04eh,007h	; 4d17
	defb 048h,04eh,006h	; 4d1a
	defb 069h,04eh,006h	; 4d1d
	defb 08ah,04eh,005h	; 4d20
	defb 09dh,04eh,008h	; 4d23
	defb 0fah,04eh,003h	; 4d26
	defb 03ch,04fh,003h	; 4d29
	defb 00ah,04fh,003h	; 4d2c
	defb 029h,04fh,003h	; 4d2f
	defb 016h,04fh,003h	; 4d32
	defb 0e3h,04eh,007h	; 4d35
	defb 0bbh,04eh,008h	; 4d38

; ----------------------------------------------------------------------
; DATOS ruidos_datos: Los ruidos: dos bytes de cabecera, a veces tres mas, y
;   siete por nota
;   0x4d3b..0x4f48  (525 bytes)
DATA_ruidos_datos:
	defb 0beh,00ah,03fh,00ch,001h,047h,002h,0eeh,0eeh,0bfh,00ch,001h,047h,005h,0ach,057h	; 4d3b  ..?..G......G..W
	defb 0beh,00ah,03fh,00ch,001h,04ah,002h,0eeh,0eeh,0bfh,00ch,001h,04ah,005h,0ach,057h	; 4d4b  ..?..J......J..W
	defb 0aeh,00ah,06eh,0f1h,013h,0bfh,07fh,007h,064h,005h,0bdh,079h,080h,000h,001h,000h	; 4d5b  ..n.....d..y....
	defb 00dh,0dfh,06ah,0beh,00ah,032h,07fh,001h,043h,003h,0ffh,0ffh,0bfh,081h,011h,040h	; 4d6b  ..j..2..C......@
	defb 005h,0beh,059h,0beh,00ah,0bfh,07fh,002h,050h,001h,0dfh,09bh,0beh,00ah,0bfh,081h	; 4d7b  ..Y.....P.......
	defb 002h,030h,001h,0dfh,09bh,0beh,00ah,03fh,081h,003h,042h,002h,09fh,0adh,0b8h,07fh	; 4d8b  .0.....?..B.....
	defb 003h,060h,002h,0bfh,08ah,0beh,00ah,0bah,081h,010h,050h,003h,0cfh,08ah,0a4h,00ah	; 4d9b  .`........P.....
	defb 067h,00fh,001h,0bfh,035h,002h,050h,004h,0efh,0cfh,0bfh,031h,002h,033h,004h,0efh	; 4dab  g...5.P....1.3..
	defb 0cfh,0bch,00ah,03fh,030h,004h,056h,002h,0dfh,08bh,03fh,046h,004h,046h,002h,0dfh	; 4dbb  ...?0.V...?F.F..
	defb 09bh,0bfh,030h,004h,059h,005h,0dfh,09ah,0bfh,046h,004h,049h,005h,0cfh,09bh,0bch	; 4dcb  ..0.Y....F.I....
	defb 00ah,03fh,07fh,004h,0c0h,007h,0dfh,0afh,03fh,081h,001h,02bh,007h,097h,0dbh,0bfh	; 4ddb  .?......?..+....
	defb 07fh,04dh,0b0h,011h,0dfh,08ah,0bfh,081h,046h,02bh,011h,0edh,0ebh,0ach,00ah,07eh	; 4deb  .M......F+.....~
	defb 00fh,005h,03fh,07fh,007h,0a0h,003h,0cfh,0cfh,03fh,07fh,006h,030h,003h,0cfh,0fdh	; 4dfb  ..?......?..0...
	defb 03fh,07fh,006h,0a0h,003h,0efh,0fbh,03fh,07fh,008h,030h,003h,0edh,0fah,03fh,07fh	; 4e0b  ?......?..0...?.
	defb 006h,0a3h,003h,0cfh,0e9h,03fh,07dh,008h,031h,003h,0eeh,0fch,0bfh,07fh,006h,0a0h	; 4e1b  .....?}.1.......
	defb 008h,0cfh,069h,0bfh,07fh,006h,030h,008h,0cfh,078h,0b4h,00ah,07fh,00fh,005h,0bfh	; 4e2b  ..i...0..x......
	defb 07fh,003h,0a6h,005h,0efh,0cfh,0bfh,07fh,004h,020h,005h,0efh,0cfh,0aeh,00ah,074h	; 4e3b  ......... .....t
	defb 00fh,005h,03fh,07fh,004h,0a0h,002h,0cfh,0cbh,000h,000h,001h,010h,002h,08fh,0fdh	; 4e4b  ..?.............
	defb 0bfh,07fh,004h,0b3h,002h,0deh,0ach,080h,000h,001h,000h,005h,0efh,0bdh,0aeh,00ah	; 4e5b  ................
	defb 074h,00fh,005h,03fh,07fh,004h,0e0h,002h,0cfh,0cbh,000h,000h,001h,010h,002h,08fh	; 4e6b  t..?............
	defb 0fdh,0bfh,07fh,004h,0d3h,002h,0deh,0ach,080h,000h,001h,000h,005h,0efh,0bdh,0ach	; 4e7b  ................
	defb 00ah,067h,00fh,004h,0bfh,07fh,001h,0a3h,003h,0efh,09bh,0bfh,081h,01dh,023h,003h	; 4e8b  .g............#.
	defb 0ffh,09dh,0beh,00ah,000h,000h,001h,0d4h,001h,09fh,08ch,000h,000h,001h,0e0h,001h	; 4e9b  ................
	defb 08fh,08ch,000h,000h,001h,0dbh,001h,09fh,08ch,080h,000h,001h,0e4h,002h,09fh,08ch	; 4eab  ................
	defb 0b7h,00ah,074h,00eh,005h,000h,000h,001h,000h,003h,0edh,0cbh,000h,000h,001h,000h	; 4ebb  ..t.............
	defb 003h,0dfh,0e9h,000h,000h,001h,000h,005h,0edh,0dch,000h,000h,001h,000h,009h,0bfh	; 4ecb  ................
	defb 0cdh,080h,000h,001h,000h,013h,0bfh,069h,0beh,00ah,01fh,07fh,001h,030h,003h,05fh	; 4edb  .......i.....0._
	defb 06fh,01fh,07fh,001h,050h,003h,07fh,08fh,095h,057h,009h,060h,00ah,0efh,07bh,0beh	; 4eeb  o...P....W.`..{.
	defb 00ah,000h,000h,001h,060h,003h,08fh,08fh,080h,000h,001h,060h,003h,08fh,08fh,0b6h	; 4efb  ....`......`....
	defb 00ah,000h,000h,001h,0bfh,07fh,005h,020h,00ah,0cfh,07ah,0b6h,00ah,074h,00eh,008h	; 4f0b  ....... ..z..t..
	defb 01fh,044h,025h,050h,003h,07fh,0cfh,098h,081h,003h,070h,00ch,0dfh,07bh,0b7h,00ah	; 4f1b  .D%P......p..{..
	defb 074h,00eh,008h,000h,000h,001h,000h,003h,07fh,0cfh,080h,000h,001h,000h,00ch,0dfh	; 4f2b  t...............
	defb 07bh,0b6h,00ah,066h,00fh,024h,09fh,07fh,045h,060h,007h,0bdh,049h	; 4f3b  {..f.$..E`..I

; ----------------------------------------------------------------------
; DATOS sobra: Lo que hay en el fichero detras del motor: no se copia
;   0x4f48..0x4f76  (46 bytes)
DATA_sobra:
	defb 0eah,01ah,0eeh,01ah,0ech,01ah,0edh,01ah,0ffh,0ffh,0ffh,0ffh,0f0h,01ah,0f2h,01ah	; 4f48  ................
	defb 0ffh,0ffh,0f3h,01ah,0ffh,0ffh,0f5h,01ah,0ffh,0ffh,0f7h,01ah,0f8h,01ah,0f9h,01ah	; 4f58  ................
	defb 005h,01bh,0fbh,01ah,0fch,01ah,0fdh,01ah,0feh,01ah,0ffh,0ffh,000h,01bh	; 4f68  ..............

; ==========================================================================
; Nyanpi - SUMMR.BIN: Summarine 707 (se ejecuta en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa4e1  (1249 bytes)
; ======================================================================


prepara_e:		; USR: pone todo a su valor del principio
	jp prepara		;a000   ; prepara: Los puertos del VDP y las variables
pantalla_e:		; USR1: los dibujos y la pantalla
	jp pantalla		;a003   ; pantalla: Copia las letras a los tercios de abajo y pone los dibujos
juega_e:		; USR2: la partida
	jp juega		;a006   ; juega: La musica, la partida y como acaba
prepara:		; Los puertos del VDP y las variables
	push hl			;a009
	ld a,(00006h)		;a00a   ; los puertos, donde los dice la BIOS
	ld (0d100h),a		;a00d   ; 0xD100 el puerto de leer datos del VDP
	inc a			;a010
	ld (0d101h),a		;a011   ; 0xD101 el puerto de leer el estado del VDP
	ld a,(00007h)		;a014   ; 0x0007 el puerto de escribir en el VDP, escrito en la BIOS
	ld (0d102h),a		;a017   ; 0xD102 el puerto de datos del VDP
	inc a			;a01a
	ld (0d103h),a		;a01b   ; 0xD103 el puerto de ordenes del VDP
	inc a			;a01e
	ld (0d104h),a		;a01f   ; sin chasquido de teclas
	inc a			;a022
	ld (0d105h),a		;a023   ; 0xD105 el puerto indirecto del VDP
	ld b,020h		;a026
	ld hl,0d3a7h		;a028   ; 0xD3A7 los 32 sprites: Y, X y dibujo
	xor a			;a02b   ; la Y fuera y lo demas a cero
prepara_sprites:		; Los 32 sprites, fuera de la pantalla
	ld (hl),0d3h		;a02c   ; D3h: fuera de la pantalla
	inc hl			;a02e
	ld (hl),a			;a02f
	inc hl			;a030
	ld (hl),a			;a031
	inc hl			;a032
	ld (hl),a			;a033
	inc hl			;a034
	djnz prepara_sprites		;a035   ; prepara_sprites: Los 32 sprites, fuera de la pantalla
	ld hl,08070h		;a037   ; X 70h, Y 80h
	ld (0d34ah),hl		;a03a   ; en medio de la pantalla
	ld a,001h		;a03d
	ld (0d34eh),a		;a03f   ; 0xD34E hacia donde mira: 1, a la derecha
	xor a			;a042
	ld (0d350h),a		;a043   ; mira a la derecha
	ld (0d34fh),a		;a046   ; 0xD34F el dibujo de la helice
	ld a,0d3h		;a049
	ld (0d352h),a		;a04b   ; 0xD352 las dos burbujas
	ld (0d356h),a		;a04e   ; 0xD356 la segunda burbuja
	ld a,0e0h		;a051   ; las burbujas, sin salir
	ld (0d354h),a		;a053   ; 0xD354 el dibujo de la primera burbuja
	ld a,0e4h		;a056
	ld (0d358h),a		;a058   ; 0xD358 el dibujo de la segunda burbuja
	xor a			;a05b
	ld (0d355h),a		;a05c   ; 0xD355 su cuenta
	ld (0d359h),a		;a05f   ; 0xD359 su cuenta
	ld (0d35ah),a		;a062   ; 0xD35A los cuadros que faltan para otra burbuja
	ld a,080h		;a065
	ld (0d363h),a		;a067   ; 0xD363 el aire que queda, de 128
	xor a			;a06a
	ld (0d364h),a		;a06b   ; lleno: 128
	ld (0d368h),a		;a06e   ; 0xD368 que hace el torpedo
	ld hl,0d400h		;a071   ; 0xD400 un sprite que se queda a medias
	ld (0d365h),hl		;a074   ; 0xD365 la X del torpedo
	ld a,0ffh		;a077   ; el torpedo, fuera
	ld (0d3a3h),a		;a079   ; 0xD3A3 por que dibujo va la explosion; FF, ninguna
	ld hl,01608h		;a07c
	ld (0d369h),hl		;a07f   ; 0xD369 la X del destructor
	xor a			;a082
	ld (0d36bh),a		;a083   ; sin explosion
	ld (0d36eh),a		;a086   ; el destructor, arriba a la izquierda
	ld a,008h		;a089
	ld (0d36ch),a		;a08b   ; 0xD36C cuantos cuadros va hacia el mismo lado
	ld a,001h		;a08e
	ld (0d36dh),a		;a090   ; 0xD36D hacia donde va el destructor: 1, a la derecha
	xor a			;a093
	ld (0d370h),a		;a094   ; 0xD370 la cuenta de la espuma
	ld (0d36fh),a		;a097   ; 0xD36F el dibujo de su espuma
	xor a			;a09a
	ld (0d371h),a		;a09b   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	ld a,001h		;a09e
	ld (0d372h),a		;a0a0   ; con un torpedo se hunde
	ld (0d373h),a		;a0a3   ; 0xD373 los torpedos que aguanta el proximo
	ld hl,0d376h		;a0a6   ; 0xD376 las diez cargas de profundidad: 4 bytes cada una
	ld b,028h		;a0a9   ; las diez, 40 bytes
prepara_cargas:		; Las diez cargas, sin soltar
	ld (hl),0d3h		;a0ab   ; D3h: fuera de la pantalla
	inc hl			;a0ad
	djnz prepara_cargas		;a0ae   ; prepara_cargas: Las diez cargas, sin soltar
	ld a,001h		;a0b0
	ld (0d39eh),a		;a0b2   ; sin cargas todavia
	ld a,0ffh		;a0b5
	ld (0d39fh),a		;a0b7   ; 0xD39F cada cuantos cuadros suelta una carga
	ld a,006h		;a0ba   ; seis cargas a la vez, como mucho
	ld (0d3a0h),a		;a0bc   ; 0xD3A0 cuantas cargas hay a la vez
	ld hl,00000h		;a0bf
	ld (0d346h),hl		;a0c2   ; 0xD346 por que columna del fondo se va
	ld c,000h		;a0c5
prepara_decorado:		; Las 32 columnas del principio
	push bc			;a0c7
	ld a,c			;a0c8
	call pinta_columna		;a0c9   ; pinta_columna: Una columna del fondo del mar, en la columna A
	pop bc			;a0cc
	ld hl,(0d346h)		;a0cd   ; 0xD346 por que columna del fondo se va
	inc hl			;a0d0
	ld (0d346h),hl		;a0d1   ; 0xD346 por que columna del fondo se va
	inc c			;a0d4
	ld a,c			;a0d5   ; 32 columnas
	cp 020h		;a0d6
	jp nz,prepara_decorado		;a0d8   ; prepara_decorado: Las 32 columnas del principio
	ld a,010h		;a0db   ; cada 16 cuadros
	ld (0d348h),a		;a0dd   ; 0xD348 cada cuantos cuadros corre el decorado
	xor a			;a0e0
	ld (0d349h),a		;a0e1   ; 0xD349 los cuadros que lleva sin correr
	xor a			;a0e4
	ld (0d351h),a		;a0e5   ; 0xD351 como acaba: bit 0, encallado; bit 1, sin aire; bit 2, le ha dado una carga
	ld hl,00000h		;a0e8
	ld (0d427h),hl		;a0eb   ; ningun hundido
	ld b,005h		;a0ee
	ld hl,0d429h		;a0f0   ; 0xD429 los hundidos, en cifras
prepara_cifras:		; El marcador, "00000"
	ld (hl),030h		;a0f3   ; "0"
	inc hl			;a0f5
	djnz prepara_cifras		;a0f6   ; prepara_cifras: El marcador, "00000"
	xor a			;a0f8
	ld (0d3a5h),a		;a0f9   ; 0xD3A5 los hundidos desde la ultima vez que subio la dificultad
	ld (0d3a6h),a		;a0fc   ; 0xD3A6 la dificultad, de 0 a 7
	xor a			;a0ff   ; sin chasquido de teclas
	ld (0f3dbh),a		;a100   ; 0xF3DB el chasquido de las teclas
	pop hl			;a103
	ret			;a104
pantalla:		; Copia las letras a los tercios de abajo y pone los dibujos
	push hl			;a105
	call apaga		;a106   ; apaga: Y apagada
	ld h,088h		;a109   ; los colores de las letras, a los otros dos tercios
	ld d,020h		;a10b   ; las letras de arriba, copiadas mas abajo
	ld b,008h		;a10d
	call copia_tercio		;a10f   ; copia_tercio: 2 KB de una parte a otra de la VRAM
	ld d,028h		;a112
	call copia_tercio		;a114   ; copia_tercio: 2 KB de una parte a otra de la VRAM
	ld d,030h		;a117
	call copia_tercio		;a119   ; y sus dibujos
	ld h,080h		;a11c
	ld d,000h		;a11e
	ld b,008h		;a120
	call copia_tercio		;a122   ; copia_tercio: 2 KB de una parte a otra de la VRAM
	ld d,008h		;a125
	call copia_tercio		;a127   ; copia_tercio: 2 KB de una parte a otra de la VRAM
	ld d,010h		;a12a
	call copia_tercio		;a12c   ; los dibujos de los sprites
	xor a			;a12f   ; todos los dibujos salen de la pagina de 8000h
	ld hl,0addeh		;a130   ; 1856 bytes de dibujos
	ld de,03800h		;a133
	ld bc,00740h		;a136   ; 1 KB de cada vez
	call a_la_vram		;a139   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;a13c   ; todo el fondo, a 0Fh
	ld d,00fh		;a13d
	ld hl,01c00h		;a13f
	ld bc,00060h		;a142
	call llena_vram		;a145   ; primero los dibujos y despues los colores
	xor a			;a148   ; los colores del fondo del mar
	ld hl,0b51eh		;a149   ; el segundo KB de dibujos
	ld de,01cc0h		;a14c   ; del sprite 12 en adelante
	ld bc,001a0h		;a14f
	call a_la_vram		;a152   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;a155   ; en los primeros 64 KB de la VRAM
	ld d,0d4h		;a156
	ld hl,01e00h		;a158
	ld bc,00080h		;a15b
	call llena_vram		;a15e   ; el color 9
	ld d,009h		;a161
	ld a,075h		;a163
	ld e,006h		;a165   ; el color 9, claro
	call pon_color		;a167   ; pon_color: Un color
	xor a			;a16a   ; en los primeros 64 KB de la VRAM
	ld hl,0b67eh		;a16b   ; el marcador y la superficie
	ld de,01800h		;a16e
	ld bc,000c0h		;a171   ; seis filas
	call a_la_vram		;a174   ; a_la_vram: BC bytes de HL a la VRAM
	call enciende		;a177   ; enciende: La pantalla, encendida
	pop hl			;a17a
	ret			;a17b
juega:		; La musica, la partida y como acaba
	push hl			;a17c
	call 0dd00h		;a17d
	call bucle		;a180   ; bucle: Un cuadro de la partida
	ld a,(0d351h)		;a183   ; ¿sin aire?
	bit 1,a		;a186
	jr nz,juega_ahogado		;a188   ; juega_ahogado: Acabo sin aire
	call muere_golpe		;a18a   ; muere_golpe: El submarino revienta: 40 explosiones pequenias al azar
	jr juega_fin		;a18d   ; juega_fin: La musica se va apagando
juega_ahogado:		; Acabo sin aire
	call muere_ahogado		;a18f   ; muere_ahogado: Sin aire: el alma sube 48 puntos
juega_fin:		; La musica se va apagando
	call 0dd06h		;a192
	ld a,006h		;a195   ; el ruido 6: se acabo
	call 0dd09h		;a197
	pop hl			;a19a
	ret			;a19b
muere_golpe:		; El submarino revienta: 40 explosiones pequenias al azar
	ld a,007h		;a19c   ; el ruido de la explosion
	call 0dd09h		;a19e
	ld b,028h		;a1a1   ; 40 veces
muere_golpe_A1A3:
	push bc			;a1a3
	ld a,r		;a1a4   ; R, que cambia solo: el azar
	and 00fh		;a1a6   ; de 0 a 15
	ld d,a			;a1a8   ; un sitio al azar
	ld a,r		;a1a9   ; R, que cambia solo: el azar
	and 00fh		;a1ab
	ld e,a			;a1ad
	ld hl,(0d34ah)		;a1ae   ; 0xD34A la X del submarino
	ld a,h			;a1b1
	add a,008h		;a1b2
	add a,d			;a1b4
	ld h,a			;a1b5
	ld a,l			;a1b6
	sub 008h		;a1b7
	add a,e			;a1b9
	ld l,a			;a1ba
	ex de,hl			;a1bb
	ld hl,0d000h		;a1bc   ; 0xD000 un sitio de paso
	dec d			;a1bf
	ld (hl),d			;a1c0   ; la Y del sprite
	inc hl			;a1c1
	ld (hl),e			;a1c2   ; dos sprites
	inc hl			;a1c3
	ld (hl),078h		;a1c4
	inc hl			;a1c6
	inc hl			;a1c7
	ld (hl),d			;a1c8   ; la Y del sprite
	inc hl			;a1c9
	ld (hl),e			;a1ca   ; su X
	inc hl			;a1cb
	ld (hl),07ch		;a1cc
	halt			;a1ce   ; hasta el cuadro siguiente
	xor a			;a1cf   ; en los primeros 64 KB de la VRAM
	ld hl,01e40h		;a1d0   ; en los sprites 16 y 17
	call vram_escribe		;a1d3   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld a,(0d102h)		;a1d6   ; 0xD102 el puerto de datos del VDP
	ld c,a			;a1d9
	ld b,008h		;a1da
	ld hl,0d000h		;a1dc   ; 0xD000 un sitio de paso
	di			;a1df
	otir		;a1e0
	ei			;a1e2
	ld hl,01800h		;a1e3
muere_golpe_espera:		; Espera entre una y otra
	dec hl			;a1e6
	ld a,h			;a1e7   ; una cuenta a mano
	or l			;a1e8
	jr nz,muere_golpe_espera		;a1e9   ; muere_golpe_espera: Espera entre una y otra
	pop bc			;a1eb
	djnz muere_golpe_A1A3		;a1ec
	ret			;a1ee
muere_ahogado:		; Sin aire: el alma sube 48 puntos
	xor a			;a1ef   ; en los primeros 64 KB de la VRAM
	ld d,0d3h		;a1f0   ; los sprites 18 en adelante
	ld hl,01e48h		;a1f2   ; quita los otros sprites
	ld bc,00018h		;a1f5
	call llena_vram		;a1f8   ; llena_vram: BC bytes iguales a la VRAM
	xor a			;a1fb   ; en los primeros 64 KB de la VRAM
	ld hl,0b65eh		;a1fc   ; el segundo KB de colores
	ld de,01d40h		;a1ff   ; otros colores para el alma
	ld bc,00020h		;a202   ; 32 bytes de colores
	call a_la_vram		;a205   ; a_la_vram: BC bytes de HL a la VRAM
	ld b,030h		;a208   ; 48 pasos
muere_ahogado_paso:		; Un punto mas arriba
	push bc			;a20a
	ld hl,(0d34ah)		;a20b   ; 0xD34A la X del submarino
	dec h			;a20e   ; un punto mas arriba
	ld (0d34ah),hl		;a20f   ; 0xD34A la X del submarino
	ex de,hl			;a212
	ld hl,0d000h		;a213   ; 0xD000 un sitio de paso
	dec d			;a216
	ld (hl),d			;a217   ; la Y del sprite
	inc hl			;a218
	ld (hl),e			;a219   ; su X
	inc hl			;a21a
	ld (hl),080h		;a21b
	inc hl			;a21d
	inc hl			;a21e
	ld (hl),d			;a21f   ; la Y del sprite
	inc hl			;a220
	ld (hl),e			;a221   ; su X
	inc hl			;a222
	ld (hl),084h		;a223
	inc hl			;a225
	inc hl			;a226
	ld a,d			;a227
	add a,00eh		;a228
	ld d,a			;a22a
	ld (hl),d			;a22b   ; la Y del sprite
	inc hl			;a22c
	ld (hl),e			;a22d   ; su X
	inc hl			;a22e
	ld (hl),088h		;a22f
	inc hl			;a231
	inc hl			;a232
	ld (hl),d			;a233   ; la Y del sprite
	inc hl			;a234
	ld (hl),e			;a235   ; su X
	inc hl			;a236
	ld (hl),08ch		;a237
	halt			;a239   ; hasta el cuadro siguiente
	xor a			;a23a   ; en los primeros 64 KB de la VRAM
	ld hl,01e48h		;a23b   ; en su sitio de la tabla
	call vram_escribe		;a23e   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld a,(0d102h)		;a241   ; 0xD102 el puerto de datos del VDP
	ld c,a			;a244
	ld b,010h		;a245
	ld hl,0d000h		;a247   ; 0xD000 un sitio de paso
	di			;a24a
	otir		;a24b
	ei			;a24d
	ld hl,02710h		;a24e   ; la espera
muere_ahogado_espera:		; Espera entre paso y paso
	dec hl			;a251
	ld a,h			;a252   ; una cuenta a mano
	or l			;a253
	jr nz,muere_ahogado_espera		;a254   ; muere_ahogado_espera: Espera entre paso y paso
	pop bc			;a256
	djnz muere_ahogado_paso		;a257   ; muere_ahogado_paso: Un punto mas arriba
	ret			;a259
bucle:		; Un cuadro de la partida
	call corre_decorado		;a25a   ; corre_decorado: Una casilla cada tantos cuadros
	call mueve_submarino		;a25d   ; lee, mueve y pinta, cada cosa por su lado
	call torpedo		;a260   ; torpedo: El torpedo, y lo pinta
	call burbujas		;a263   ; burbujas: Las dos burbujas
	call aire		;a266   ; aire: El aire: baja sumergido y se llena en la superficie
	call destructor		;a269   ; destructor: El destructor: navega, tocado, se hunde o no esta
	call cargas		;a26c   ; cargas: Las cargas de profundidad
	call explosion		;a26f   ; explosion: La explosion del torpedo
	halt			;a272   ; hasta el cuadro siguiente
	call manda_explosion		;a273   ; manda_explosion: El dibujo de la explosion
editor_bucle:		; Un cuadro del editor
	call manda_sprites		;a276   ; manda_sprites: Los sprites, a la VRAM
	call manda_decorado		;a279   ; manda_decorado: El decorado, a la pantalla
	call manda_puntos		;a27c   ; manda_puntos: Los hundidos
	call manda_aire		;a27f   ; manda_aire: La barra del aire
	ld a,(0d351h)		;a282   ; ¿se ha acabado?
	or a			;a285
	ret nz			;a286
	jp bucle		;a287   ; bucle: Un cuadro de la partida
toca_roca_2x4:		; ¿Hay roca en cuatro casillas de ancho por dos de alto? Con acarreo, si
	ex de,hl			;a28a
	ld a,d			;a28b
	sub 030h		;a28c   ; la fila: las seis primeras son el cielo
	and 0f8h		;a28e   ; la fila, por ocho
	ld h,000h		;a290
	ld l,a			;a292
	add hl,hl			;a293
	add hl,hl			;a294
	ld d,000h		;a295
	srl e		;a297   ; la columna: la X entre ocho
	srl e		;a299
	srl e		;a29b
	dec e			;a29d
	add hl,de			;a29e
	ld de,0d106h		;a29f   ; 32 casillas por fila
	add hl,de			;a2a2   ; de 0 a 3, roca; de 4 en adelante, agua
	ld a,(hl)			;a2a3
	cp 004h		;a2a4   ; ¿roca?
	jr c,toca_roca_si		;a2a6   ; toca_roca_si: Hay roca
	inc hl			;a2a8
	ld a,(hl)			;a2a9
	cp 004h		;a2aa
	jr c,toca_roca_si		;a2ac   ; toca_roca_si: Hay roca
	inc hl			;a2ae
	ld a,(hl)			;a2af
	cp 004h		;a2b0
	jr c,toca_roca_si		;a2b2   ; toca_roca_si: Hay roca
	inc hl			;a2b4
	ld a,(hl)			;a2b5
	cp 004h		;a2b6
	jr c,toca_roca_si		;a2b8   ; la fila de abajo
	ld de,0001dh		;a2ba
	add hl,de			;a2bd
	ld a,(hl)			;a2be
	cp 004h		;a2bf   ; ¿roca, una fila mas abajo?
	jr c,toca_roca_si		;a2c1   ; toca_roca_si: Hay roca
	inc hl			;a2c3
	ld a,(hl)			;a2c4
	cp 004h		;a2c5
	jr c,toca_roca_si		;a2c7   ; toca_roca_si: Hay roca
	inc hl			;a2c9
	ld a,(hl)			;a2ca
	cp 004h		;a2cb
	jr c,toca_roca_si		;a2cd   ; toca_roca_si: Hay roca
	inc hl			;a2cf
	ld a,(hl)			;a2d0
	cp 004h		;a2d1
	jr c,toca_roca_si		;a2d3   ; toca_roca_si: Hay roca
	or a			;a2d5
	ret			;a2d6
toca_roca_si:		; Hay roca
	scf			;a2d7
	ret			;a2d8
toca_roca:		; ¿Hay roca en ese punto?
	ex de,hl			;a2d9
	ld a,d			;a2da
	sub 030h		;a2db   ; las seis primeras filas son cielo
	and 0f8h		;a2dd
	ld h,000h		;a2df
	ld l,a			;a2e1
	add hl,hl			;a2e2
	add hl,hl			;a2e3
	ld d,000h		;a2e4
	srl e		;a2e6   ; la X entre ocho
	srl e		;a2e8
	srl e		;a2ea
	dec e			;a2ec
	add hl,de			;a2ed
	ld de,0d106h		;a2ee   ; 0xD106 el decorado: 18 filas de 32 casillas
	add hl,de			;a2f1
	ld a,(hl)			;a2f2   ; con acarreo: roca
	cp 004h		;a2f3
	ret			;a2f5
aire:		; El aire: baja sumergido y se llena en la superficie
	ld a,(0d351h)		;a2f6   ; 0xD351 como acaba: bit 0, encallado; bit 1, sin aire; bit 2, le ha dado una carga
	ld b,a			;a2f9
	ld a,(0d363h)		;a2fa   ; 0xD363 el aire que queda, de 128
	ld l,a			;a2fd
	ld a,(0d34bh)		;a2fe   ; 0xD34B la Y del submarino
	cp 020h		;a301   ; ¿esta en la superficie?
	jr z,aire_llena		;a303   ; aire_llena: Arriba del todo
	ld a,(0d364h)		;a305   ; 0xD364 la cuenta para gastar aire
	inc a			;a308
	ld (0d364h),a		;a309   ; 0xD364 la cuenta para gastar aire
	cp 010h		;a30c   ; cada 16 cuadros se gasta un punto
	jr c,aire_barra		;a30e   ; aire_barra: La barra: ocho casillas de ocho puntos
	xor a			;a310
	ld (0d364h),a		;a311   ; 0xD364 la cuenta para gastar aire
	dec l			;a314
	jr nz,aire_barra		;a315   ; aire_barra: La barra: ocho casillas de ocho puntos
	set 1,b		;a317   ; se acabo: se ahoga
	jr aire_barra		;a319   ; aire_barra: La barra: ocho casillas de ocho puntos
aire_llena:		; Arriba del todo
	inc l			;a31b
	ld a,l			;a31c
	cp 080h		;a31d   ; 128 es el deposito lleno
	jr c,aire_barra		;a31f   ; aire_barra: La barra: ocho casillas de ocho puntos
	ld l,080h		;a321
aire_barra:		; La barra: ocho casillas de ocho puntos
	ld a,b			;a323
	ld (0d351h),a		;a324   ; 0xD351 como acaba: bit 0, encallado; bit 1, sin aire; bit 2, le ha dado una carga
	ld a,l			;a327
	ld (0d363h),a		;a328   ; 0xD363 el aire que queda, de 128
	ld a,l			;a32b
	cp 020h		;a32c   ; 32 de 128
	jr nc,aire_barra_A346		;a32e   ; con menos de un cuarto, avisa
	ld a,(0d42eh)		;a330   ; 0xD42E la cuenta del aviso de que falta aire
	inc a			;a333
	ld (0d42eh),a		;a334   ; 0xD42E la cuenta del aviso de que falta aire
	cp 040h		;a337   ; cada 64 cuadros
	jr c,aire_barra_A346		;a339
	xor a			;a33b
	ld (0d42eh),a		;a33c   ; 0xD42E la cuenta del aviso de que falta aire
	ld a,001h		;a33f   ; el pitido
	push hl			;a341
	call 0dd09h		;a342
	pop hl			;a345
aire_barra_A346:
	ex de,hl			;a346
	ld hl,0d35bh		;a347   ; 0xD35B la barra del aire: 8 casillas
	ld b,008h		;a34a
aire_barra_A34C:
	ld (hl),01eh		;a34c   ; vacias
	inc hl			;a34e
	djnz aire_barra_A34C		;a34f
	ex de,hl			;a351   ; ocho puntos por casilla
	ld c,010h		;a352   ; entre ocho
	call divide_8		;a354   ; divide_8: L entre C: el cociente en L y el resto en H
	dec h			;a357
	inc h			;a358
	jr z,aire_barra_A35C		;a359
	inc l			;a35b
aire_barra_A35C:
	dec l			;a35c
	inc l			;a35d
	ret z			;a35e
	ld b,l			;a35f   ; las que quedan
	ld hl,0d35bh		;a360   ; 0xD35B la barra del aire: 8 casillas
aire_barra_A363:
	ld (hl),01fh		;a363   ; una casilla llena
	inc hl			;a365
	djnz aire_barra_A363		;a366
	ret			;a368
mueve_submarino:		; Hacia donde se aprieta
	ld a,(0d349h)		;a369   ; 0xD349 los cuadros que lleva sin correr
	or a			;a36c
	call z,arrastra		;a36d   ; arrastra: El decorado lo empuja hacia la izquierda si lo alcanza
	xor a			;a370
	call 000d5h		;a371   ; BIOS GTSTCK - Returns the joystick status | primero el teclado
	or a			;a374
	jr nz,mueve_submarino_A37C		;a375
	ld a,001h		;a377
	call 000d5h		;a379   ; BIOS GTSTCK - Returns the joystick status | y si no, el mando
mueve_submarino_A37C:
	ld hl,submarino_queda		;a37c   ; a donde vuelve cada direccion
	push hl			;a37f   ; cada salto ocupa tres bytes
	ld b,a			;a380
	add a,a			;a381
	add a,b			;a382
	ld b,000h		;a383
	ld c,a			;a385
	ld hl,L_A38B		;a386   ; la tabla de saltos
	add hl,bc			;a389
	jp (hl)			;a38a
L_A38B:
	jp va_quieto		;a38b   ; va_quieto: Quieto
L_A38E:
	jp va_arriba		;a38e   ; va_arriba: Arriba
L_A391:
	jp va_arriba_derecha		;a391   ; va_arriba_derecha: Arriba y a la derecha
L_A394:
	jp va_derecha		;a394   ; va_derecha: A la derecha
L_A397:
	jp va_abajo_derecha		;a397   ; va_abajo_derecha: Abajo y a la derecha
L_A39A:
	jp va_abajo		;a39a   ; va_abajo: Abajo
L_A39D:
	jp va_abajo_izquierda		;a39d   ; va_abajo_izquierda: Abajo y a la izquierda
L_A3A0:
	jp va_izquierda		;a3a0   ; va_izquierda: A la izquierda
L_A3A3:
	jp va_arriba_izquierda		;a3a3   ; va_arriba_izquierda: Arriba y a la izquierda
va_quieto:		; Quieto
	ld hl,00000h		;a3a6   ; lo que se mueve: en X y en Y
	ld (0d34ch),hl		;a3a9   ; 0xD34C lo que se mueve: en X y en Y
	ret			;a3ac
va_arriba:		; Arriba
	ld hl,0fe00h		;a3ad   ; Y -2
	ld (0d34ch),hl		;a3b0   ; 0xD34C lo que se mueve: en X y en Y
	ret			;a3b3
va_arriba_derecha:		; Arriba y a la derecha
	ld hl,0fe02h		;a3b4   ; Y -2, X +2
	ld (0d34ch),hl		;a3b7   ; 0xD34C lo que se mueve: en X y en Y
	ld a,001h		;a3ba
	ld (0d34eh),a		;a3bc   ; 0xD34E hacia donde mira: 1, a la derecha
	ret			;a3bf
va_derecha:		; A la derecha
	ld hl,00002h		;a3c0   ; X +2
	ld (0d34ch),hl		;a3c3   ; 0xD34C lo que se mueve: en X y en Y
	ld a,001h		;a3c6
	ld (0d34eh),a		;a3c8   ; 0xD34E hacia donde mira: 1, a la derecha
	ret			;a3cb
va_abajo_derecha:		; Abajo y a la derecha
	ld hl,00202h		;a3cc   ; Y +2, X +2
	ld (0d34ch),hl		;a3cf   ; 0xD34C lo que se mueve: en X y en Y
	ld a,001h		;a3d2
	ld (0d34eh),a		;a3d4   ; 0xD34E hacia donde mira: 1, a la derecha
	ret			;a3d7
va_abajo:		; Abajo
	ld hl,00200h		;a3d8   ; Y +2
	ld (0d34ch),hl		;a3db   ; 0xD34C lo que se mueve: en X y en Y
	ret			;a3de
va_abajo_izquierda:		; Abajo y a la izquierda
	ld hl,002feh		;a3df   ; Y +2, X -2
	ld (0d34ch),hl		;a3e2   ; 0xD34C lo que se mueve: en X y en Y
	xor a			;a3e5
	ld (0d34eh),a		;a3e6   ; 0xD34E hacia donde mira: 1, a la derecha
	ret			;a3e9
va_izquierda:		; A la izquierda
	ld hl,000feh		;a3ea   ; X -2
	ld (0d34ch),hl		;a3ed   ; 0xD34C lo que se mueve: en X y en Y
	xor a			;a3f0
	ld (0d34eh),a		;a3f1   ; 0xD34E hacia donde mira: 1, a la derecha
	ret			;a3f4
va_arriba_izquierda:		; Arriba y a la izquierda
	ld hl,0fefeh		;a3f5   ; Y -2, X -2
	ld (0d34ch),hl		;a3f8   ; 0xD34C lo que se mueve: en X y en Y
	xor a			;a3fb
	ld (0d34eh),a		;a3fc   ; 0xD34E hacia donde mira: 1, a la derecha
	ret			;a3ff
submarino_queda:		; Donde queda, si no hay roca
	ex de,hl			;a400
	ld hl,(0d34ah)		;a401   ; 0xD34A la X del submarino
	ld a,d			;a404
	add a,h			;a405
	cp 020h		;a406   ; de la 32...
	jr c,submarino_queda_A410		;a408
	cp 0a1h		;a40a
	jr nc,submarino_queda_A414		;a40c   ; ...a la 160
	jr submarino_queda_A416		;a40e
submarino_queda_A410:
	ld a,020h		;a410
	jr submarino_queda_A416		;a412
submarino_queda_A414:
	ld a,0a0h		;a414
submarino_queda_A416:
	ld h,a			;a416
	push de			;a417
	push hl			;a418
	ld a,h			;a419   ; 16 puntos mas abajo
	add a,010h		;a41a
	ld h,a			;a41c
	call toca_roca_2x4		;a41d   ; la barriga del submarino
	pop hl			;a420
	pop de			;a421
	jr nc,submarino_queda_A428		;a422
	ld a,(0d34bh)		;a424   ; roca: no sube ni baja
	ld h,a			;a427
submarino_queda_A428:
	ld a,e			;a428
	add a,l			;a429
	cp 008h		;a42a   ; de la 8...
	jr c,submarino_queda_A434		;a42c
	cp 0e9h		;a42e
	jr nc,submarino_queda_A438		;a430   ; ...a la 232
	jr submarino_queda_A43A		;a432
submarino_queda_A434:
	ld a,008h		;a434
	jr submarino_queda_A43A		;a436
submarino_queda_A438:
	ld a,0e8h		;a438
submarino_queda_A43A:
	ld l,a			;a43a
	push hl			;a43b
	ld a,h			;a43c   ; la fila de su barriga
	add a,010h		;a43d
	ld h,a			;a43f
	call toca_roca_2x4		;a440   ; toca_roca_2x4: ¿Hay roca en cuatro casillas de ancho por dos de alto? Con acarreo, si
	pop hl			;a443
	jr nc,submarino_queda_A44A		;a444
	ld a,(0d34ah)		;a446   ; roca: no avanza
	ld l,a			;a449
submarino_queda_A44A:
	ld (0d34ah),hl		;a44a   ; 0xD34A la X del submarino
	ld a,(0d350h)		;a44d   ; 0xD350 la cuenta de la helice
	inc a			;a450
	ld (0d350h),a		;a451   ; 0xD350 la cuenta de la helice
	cp 008h		;a454   ; la helice, cada ocho cuadros
	jr c,pinta_submarino		;a456   ; pinta_submarino: Sus seis sprites
	xor a			;a458
	ld (0d350h),a		;a459   ; 0xD350 la cuenta de la helice
	ld a,(0d34fh)		;a45c   ; 0xD34F el dibujo de la helice
	ld b,000h		;a45f   ; el primer dibujo
	or a			;a461
	jr nz,submarino_queda_A466		;a462
	ld b,008h		;a464   ; o el segundo
submarino_queda_A466:
	ld a,b			;a466
	ld (0d34fh),a		;a467   ; 0xD34F el dibujo de la helice
pinta_submarino:		; Sus seis sprites
	ld a,(0d34fh)		;a46a   ; 0xD34F el dibujo de la helice
	ld b,a			;a46d
	ld a,(0d34eh)		;a46e   ; seis dibujos por lado
	add a,a			;a471
	add a,a			;a472
	add a,a			;a473
	add a,a			;a474
	add a,a			;a475
	ld c,a			;a476
	ld de,(0d34ah)		;a477   ; 0xD34A la X del submarino
	ld hl,0d3efh		;a47b   ; 0xD3EF los sprites del submarino
	dec d			;a47e
	ld (hl),d			;a47f   ; la Y del sprite
	inc hl			;a480
	ld (hl),e			;a481   ; su X
	inc hl			;a482
	ld (hl),c			;a483   ; su dibujo
	inc hl			;a484
	inc hl			;a485
	ld a,c			;a486
	add a,004h		;a487
	ld c,a			;a489
	ld (hl),d			;a48a   ; la Y del sprite
	inc hl			;a48b
	ld (hl),e			;a48c   ; su X
	inc hl			;a48d   ; dos arriba
	ld (hl),c			;a48e   ; su dibujo
	inc hl			;a48f
	inc hl			;a490
	push bc			;a491
	push hl			;a492
	ld a,(0d34eh)		;a493   ; 0xD34E hacia donde mira: 1, a la derecha
	add a,a			;a496
	ld b,000h		;a497
	ld c,a			;a499
	ld hl,0a4e1h		;a49a   ; donde va la proa y la popa
	add hl,bc			;a49d
	ld (0d000h),hl		;a49e   ; 0xD000 un sitio de paso
	ld a,e			;a4a1
	add a,(hl)			;a4a2
	ld e,a			;a4a3
	ld a,d			;a4a4
	add a,010h		;a4a5
	ld d,a			;a4a7
	pop hl			;a4a8
	pop bc			;a4a9
	ld a,c			;a4aa
	add a,004h		;a4ab
	ld c,a			;a4ad
	ld (hl),d			;a4ae   ; la Y del sprite
	inc hl			;a4af
	ld (hl),e			;a4b0   ; su X
	inc hl			;a4b1
	ld (hl),c			;a4b2   ; su dibujo
	inc hl			;a4b3
	inc hl			;a4b4
	ld a,c			;a4b5
	add a,004h		;a4b6
	ld c,a			;a4b8   ; dos abajo
	ld (hl),d			;a4b9   ; la Y del sprite
	inc hl			;a4ba
	ld (hl),e			;a4bb   ; su X
	inc hl			;a4bc
	ld (hl),c			;a4bd   ; su dibujo
	inc hl			;a4be
	inc hl			;a4bf
	push hl			;a4c0
	ld hl,(0d000h)		;a4c1   ; 0xD000 un sitio de paso
	inc hl			;a4c4
	ld a,(0d34ah)		;a4c5   ; 0xD34A la X del submarino
	add a,(hl)			;a4c8
	ld e,a			;a4c9
	pop hl			;a4ca
	ld a,c			;a4cb
	add a,b			;a4cc
	add a,004h		;a4cd
	ld c,a			;a4cf
	ld (hl),d			;a4d0   ; la Y del sprite
	inc hl			;a4d1
	ld (hl),e			;a4d2   ; su X
	inc hl			;a4d3
	ld (hl),c			;a4d4   ; su dibujo
	inc hl			;a4d5
	inc hl			;a4d6
	ld a,c			;a4d7
	add a,004h		;a4d8
	ld c,a			;a4da
	ld (hl),d			;a4db   ; la Y del sprite
	inc hl			;a4dc
	ld (hl),e			;a4dd   ; su X
	inc hl			;a4de
	ld (hl),c			;a4df   ; su dibujo
	ret			;a4e0

; ----------------------------------------------------------------------
; DATOS submarino_sitios: Donde van la helice y la proa, segun a donde mire
;   0xa4e1..0xa4e5  (4 bytes)
DATA_submarino_sitios:
	defb 0f8h,008h	; a4e1
	defb 008h,0f8h	; a4e3

; ======================================================================
; CODIGO 0xa4e5..0xaa2c  (1351 bytes)
; ======================================================================


arrastra:		; El decorado lo empuja hacia la izquierda si lo alcanza
	ld hl,(0d34ah)		;a4e5   ; 0xD34A la X del submarino
	push hl			;a4e8
	ld a,h			;a4e9   ; a la altura de su barriga
	add a,010h		;a4ea
	ld h,a			;a4ec
	call toca_roca_2x4		;a4ed   ; toca_roca_2x4: ¿Hay roca en cuatro casillas de ancho por dos de alto? Con acarreo, si
	pop hl			;a4f0
	ret nc			;a4f1
	ld a,l			;a4f2   ; ocho puntos a la izquierda
	sub 008h		;a4f3   ; ¿queda sitio?
	cp 008h		;a4f5
	ld l,a			;a4f7
	ld (0d34ah),hl		;a4f8   ; 0xD34A la X del submarino
	ret nc			;a4fb
	ld a,(0d351h)		;a4fc   ; 0xD351 como acaba: bit 0, encallado; bit 1, sin aire; bit 2, le ha dado una carga
	set 0,a		;a4ff   ; aplastado contra el borde
	ld (0d351h),a		;a501   ; 0xD351 como acaba: bit 0, encallado; bit 1, sin aire; bit 2, le ha dado una carga
	ret			;a504
burbujas:		; Las dos burbujas
	ld ix,0d352h		;a505   ; 0xD352 las dos burbujas
	call mueve_burbuja		;a509   ; mueve_burbuja: Una: sube y crece
	ld ix,0d356h		;a50c   ; 0xD356 la segunda burbuja
	call mueve_burbuja		;a510   ; mueve_burbuja: Una: sube y crece
	ld hl,0d352h		;a513   ; 0xD352 las dos burbujas
	ld de,0d3cfh		;a516   ; 0xD3CF los sprites de las burbujas
	ld bc,00008h		;a519   ; dos burbujas
	ldir		;a51c
	ret			;a51e
mueve_burbuja:		; Una: sube y crece
	ld a,(ix+000h)		;a51f   ; la Y
	cp 0d3h		;a522   ; D3h: fuera de la pantalla
	jp z,sale_burbuja		;a524   ; sale_burbuja: Una nueva, cada 64 cuadros
	ld c,(ix+003h)		;a527   ; su cuenta
	inc c			;a52a
	ld a,c			;a52b
	and 00fh		;a52c
	cp 002h		;a52e
	jr c,mueve_burbuja_A547		;a530   ; dos cuadros por punto
	ld a,c			;a532
	and 0f0h		;a533
	ld c,a			;a535
	ld a,(ix+000h)		;a536   ; la Y
	dec a			;a539   ; un punto mas arriba
	ld (ix+000h),a		;a53a   ; ha llegado arriba
	cp 030h		;a53d   ; la superficie
	jr nc,mueve_burbuja_A547		;a53f
	ld (ix+000h),0d3h		;a541   ; la Y
	jr mueve_burbuja_A558		;a545
mueve_burbuja_A547:
	ld h,(ix+000h)		;a547   ; la Y
	ld l,(ix+001h)		;a54a   ; la X
	push bc			;a54d
	call toca_roca		;a54e   ; toca_roca: ¿Hay roca en ese punto?
	pop bc			;a551
	jr nc,mueve_burbuja_A558		;a552
	ld (ix+000h),0d3h		;a554   ; roca: revienta
mueve_burbuja_A558:
	ld a,c			;a558
	add a,010h		;a559
	ld c,a			;a55b
	and 0f0h		;a55c
	cp 080h		;a55e
	jr c,mueve_burbuja_A573		;a560   ; cada ocho cuentas crece
	ld a,c			;a562
	and 00fh		;a563
	ld c,a			;a565
	ld b,0e0h		;a566   ; los dos dibujos de la burbuja, por turnos
	ld a,(ix+002h)		;a568   ; el dibujo
	cp b			;a56b
	jr nz,mueve_burbuja_A570		;a56c
	ld b,0e4h		;a56e
mueve_burbuja_A570:
	ld (ix+002h),b		;a570   ; el dibujo
mueve_burbuja_A573:
	ld (ix+003h),c		;a573   ; su cuenta
	ret			;a576
sale_burbuja:		; Una nueva, cada 64 cuadros
	ld a,(0d35ah)		;a577   ; 0xD35A los cuadros que faltan para otra burbuja
	inc a			;a57a
	ld (0d35ah),a		;a57b   ; 0xD35A los cuadros que faltan para otra burbuja
	cp 040h		;a57e   ; cada 64 cuadros
	ret c			;a580
	xor a			;a581
	ld (0d35ah),a		;a582   ; 0xD35A los cuadros que faltan para otra burbuja
	ld hl,(0d34ah)		;a585   ; 0xD34A la X del submarino
	ld a,h			;a588   ; cerca de la superficie no salen
	cp 030h		;a589
	ret c			;a58b
	add a,00ch		;a58c
	ld (ix+000h),a		;a58e   ; la Y
	ld a,l			;a591   ; sale de la torreta
	sub 004h		;a592
	ld l,a			;a594
	ld a,(0d34eh)		;a595   ; 0xD34E hacia donde mira: 1, a la derecha
	add a,a			;a598
	add a,a			;a599
	add a,a			;a59a
	add a,a			;a59b
	add a,l			;a59c
	ld (ix+001h),a		;a59d   ; la X
	ret			;a5a0
torpedo:		; El torpedo, y lo pinta
	call mueve_torpedo		;a5a1   ; mueve_torpedo: Segun lo que este haciendo
	ld hl,0d407h		;a5a4   ; 0xD407 los sprites del torpedo
	ld de,(0d365h)		;a5a7   ; 0xD365 la X del torpedo
	dec d			;a5ab
	ld a,(0d367h)		;a5ac   ; 0xD367 el dibujo del torpedo
	ld c,a			;a5af
	ld (hl),d			;a5b0   ; la Y del sprite
	inc hl			;a5b1
	ld (hl),e			;a5b2   ; su X
	inc hl			;a5b3
	ld (hl),c			;a5b4   ; su dibujo
	inc hl			;a5b5
	inc hl			;a5b6
	ld a,c			;a5b7
	add a,004h		;a5b8
	ld c,a			;a5ba
	ld (hl),d			;a5bb   ; la Y del sprite
	inc hl			;a5bc
	ld (hl),e			;a5bd   ; su X
	inc hl			;a5be
	ld (hl),c			;a5bf   ; su dibujo
	ret			;a5c0
mueve_torpedo:		; Segun lo que este haciendo
	xor a			;a5c1
	call 000d8h		;a5c2   ; BIOS GTTRIG - Returns current trigger status | la barra
	or a			;a5c5
	jr nz,mueve_torpedo_A5CD		;a5c6
	ld a,001h		;a5c8   ; el gatillo del mando 1
	call 000d8h		;a5ca   ; BIOS GTTRIG - Returns current trigger status | o el boton del mando
mueve_torpedo_A5CD:
	ld b,a			;a5cd
	ld a,(0d368h)		;a5ce   ; 0xD368 que hace el torpedo
	ld e,a			;a5d1
	add a,a			;a5d2
	add a,e			;a5d3
	ld d,000h		;a5d4
	ld e,a			;a5d6
	ld hl,L_A5DC		;a5d7   ; tres bytes por salto
	add hl,de			;a5da
	jp (hl)			;a5db
L_A5DC:
	jp torpedo_espera		;a5dc   ; torpedo_espera: Sin lanzar: ¿aprieta?
L_A5DF:
	jp torpedo_izquierda		;a5df   ; torpedo_izquierda: Va a la izquierda mientras no se suelte
L_A5E2:
	jp torpedo_derecha		;a5e2   ; torpedo_derecha: Va a la derecha mientras no se suelte
L_A5E5:
	jp torpedo_gira_izquierda		;a5e5   ; torpedo_gira_izquierda: Se ha soltado: gira hacia arriba
L_A5E8:
	jp torpedo_gira_derecha		;a5e8   ; torpedo_gira_derecha: Lo mismo desde el otro lado
L_A5EB:
	jp torpedo_sube		;a5eb   ; torpedo_sube: Sube hasta la superficie
torpedo_espera:		; Sin lanzar: ¿aprieta?
	ld a,b			;a5ee
	or a			;a5ef
	ret z			;a5f0
	ld a,(0d3a3h)		;a5f1   ; mientras se vea la explosion, no
	cp 0ffh		;a5f4
	ret nz			;a5f6
	ld a,002h		;a5f7   ; el ruido de lanzar
	call 0dd09h		;a5f9
	ld a,(0d34bh)		;a5fc   ; 0xD34B la Y del submarino
	add a,010h		;a5ff
	ld (0d366h),a		;a601   ; 0xD366 la Y del torpedo
	ld a,(0d34eh)		;a604   ; 0xD34E hacia donde mira: 1, a la derecha
	or a			;a607
	jr nz,torpedo_a_la_derecha		;a608   ; torpedo_a_la_derecha: Sale hacia donde mira
	ld a,098h		;a60a   ; el dibujo que mira a la izquierda
	ld (0d367h),a		;a60c   ; 0xD367 el dibujo del torpedo
	ld a,(0d34ah)		;a60f   ; 0xD34A la X del submarino
	sub 008h		;a612   ; sale por delante
	ld (0d365h),a		;a614   ; 0xD365 la X del torpedo
	ld a,001h		;a617
	ld (0d368h),a		;a619   ; 0xD368 que hace el torpedo
	ret			;a61c
torpedo_a_la_derecha:		; Sale hacia donde mira
	ld a,0b8h		;a61d   ; el que mira a la derecha
	ld (0d367h),a		;a61f   ; 0xD367 el dibujo del torpedo
	ld a,(0d34ah)		;a622   ; 0xD34A la X del submarino
	add a,008h		;a625
	ld (0d365h),a		;a627   ; 0xD365 la X del torpedo
	ld a,002h		;a62a
	ld (0d368h),a		;a62c   ; 2: va a la derecha
	ret			;a62f
torpedo_izquierda:		; Va a la izquierda mientras no se suelte
	ld a,b			;a630
	or a			;a631
	jr nz,torpedo_izquierda_A639		;a632
	ld a,003h		;a634   ; se ha soltado: a girar
	ld (0d368h),a		;a636   ; 0xD368 que hace el torpedo
torpedo_izquierda_A639:
	ld a,(0d365h)		;a639   ; 0xD365 la X del torpedo
	sub 003h		;a63c   ; tres puntos por cuadro
	ld (0d365h),a		;a63e   ; 0xD365 la X del torpedo
	jr nc,torpedo_izquierda_A647		;a641
	call torpedo_quita		;a643   ; torpedo_quita: Lo quita
	ret			;a646
torpedo_izquierda_A647:
	ld hl,(0d365h)		;a647   ; 0xD365 la X del torpedo
	ld a,h			;a64a   ; la punta del torpedo
	add a,004h		;a64b
	ld h,a			;a64d
	call toca_roca		;a64e   ; toca_roca: ¿Hay roca en ese punto?
	call c,torpedo_quita		;a651   ; contra la roca, se pierde
	ret			;a654
torpedo_derecha:		; Va a la derecha mientras no se suelte
	ld a,b			;a655
	or a			;a656
	jr nz,torpedo_derecha_A65E		;a657
	ld a,004h		;a659   ; 4: gira
	ld (0d368h),a		;a65b   ; 0xD368 que hace el torpedo
torpedo_derecha_A65E:
	ld a,(0d365h)		;a65e   ; 0xD365 la X del torpedo
	add a,003h		;a661
	ld (0d365h),a		;a663   ; 0xD365 la X del torpedo
	cp 0f0h		;a666   ; se sale por la derecha
	jr c,torpedo_derecha_A66E		;a668
	call torpedo_quita		;a66a   ; torpedo_quita: Lo quita
	ret			;a66d
torpedo_derecha_A66E:
	ld hl,(0d365h)		;a66e   ; 0xD365 la X del torpedo
	ld a,h			;a671
	add a,004h		;a672
	ld h,a			;a674
	ld a,l			;a675
	add a,008h		;a676
	ld l,a			;a678
	call toca_roca		;a679   ; toca_roca: ¿Hay roca en ese punto?
	call c,torpedo_quita		;a67c   ; torpedo_quita: Lo quita
	ret			;a67f
torpedo_gira_izquierda:		; Se ha soltado: gira hacia arriba
	ld a,0a0h		;a680   ; inclinado hacia la derecha
	ld (0d367h),a		;a682   ; 0xD367 el dibujo del torpedo
	ld hl,(0d365h)		;a685   ; 0xD365 la X del torpedo
	call toca_roca		;a688   ; toca_roca: ¿Hay roca en ese punto?
	jr nc,torpedo_gira_izquierda_A691		;a68b
	call torpedo_quita		;a68d   ; torpedo_quita: Lo quita
	ret			;a690
torpedo_gira_izquierda_A691:
	ld a,005h		;a691   ; desde ahora, hacia arriba
	ld (0d368h),a		;a693   ; 0xD368 que hace el torpedo
	ret			;a696
torpedo_gira_derecha:		; Lo mismo desde el otro lado
	ld a,0b0h		;a697   ; inclinado hacia la izquierda
	ld (0d367h),a		;a699   ; 0xD367 el dibujo del torpedo
	ld hl,(0d365h)		;a69c   ; 0xD365 la X del torpedo
	ld a,l			;a69f
	add a,008h		;a6a0
	ld l,a			;a6a2
	call toca_roca		;a6a3   ; toca_roca: ¿Hay roca en ese punto?
	jr nc,torpedo_gira_derecha_A6AC		;a6a6
	call torpedo_quita		;a6a8   ; torpedo_quita: Lo quita
	ret			;a6ab
torpedo_gira_derecha_A6AC:
	ld a,005h		;a6ac   ; 5: sube
	ld (0d368h),a		;a6ae   ; 0xD368 que hace el torpedo
	ret			;a6b1
torpedo_sube:		; Sube hasta la superficie
	ld a,0a8h		;a6b2   ; de pie
	ld (0d367h),a		;a6b4   ; 0xD367 el dibujo del torpedo
	ld a,(0d366h)		;a6b7   ; 0xD366 la Y del torpedo
	sub 003h		;a6ba   ; tres puntos por cuadro
	ld (0d366h),a		;a6bc   ; 0xD366 la Y del torpedo
	cp 030h		;a6bf   ; la superficie
	jr nc,torpedo_sube_A6C8		;a6c1
	call torpedo_quita		;a6c3   ; torpedo_quita: Lo quita
	jr torpedo_llega		;a6c6   ; torpedo_llega: Ha llegado arriba: ¿le ha dado al destructor?
torpedo_sube_A6C8:
	ld h,a			;a6c8
	ld a,(0d365h)		;a6c9   ; 0xD365 la X del torpedo
	add a,008h		;a6cc
	ld l,a			;a6ce
	call toca_roca		;a6cf   ; toca_roca: ¿Hay roca en ese punto?
	call c,torpedo_quita		;a6d2   ; torpedo_quita: Lo quita
	ret			;a6d5
torpedo_llega:		; Ha llegado arriba: ¿le ha dado al destructor?
	xor a			;a6d6
	ld (0d3a3h),a		;a6d7   ; empieza la explosion
	ld (0d3a4h),a		;a6da   ; 0xD3A4 la cuenta de la explosion
	ld a,012h		;a6dd   ; en la linea 18
	ld (0d3a2h),a		;a6df   ; 0xD3A2 la Y de la explosion
	ld a,(0d365h)		;a6e2   ; 0xD365 la X del torpedo
	ld (0d3a1h),a		;a6e5   ; ¿habia ya uno tocado?
	ld a,(0d371h)		;a6e8   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	or a			;a6eb
	jr nz,torpedo_falla		;a6ec   ; torpedo_falla: No le ha dado
	ld a,(0d365h)		;a6ee   ; ocho puntos a cada lado
	add a,008h		;a6f1
	ld c,a			;a6f3
	ld a,(0d369h)		;a6f4   ; 0xD369 la X del destructor
	sub 004h		;a6f7
	ld b,a			;a6f9   ; 24 puntos de ancho
	ld a,c			;a6fa
	cp b			;a6fb
	jr c,torpedo_falla		;a6fc   ; torpedo_falla: No le ha dado
	ld a,b			;a6fe
	add a,018h		;a6ff
	ld b,a			;a701
	ld a,c			;a702   ; tocado
	cp b			;a703
	jr nc,torpedo_falla		;a704   ; torpedo_falla: No le ha dado
	ld a,001h		;a706   ; 1: tocado
	ld (0d371h),a		;a708   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	xor a			;a70b
	ld (0d374h),a		;a70c   ; 0xD374 los cuadros que lleva tocado
	ld a,005h		;a70f   ; el ruido de acertar
	call 0dd09h		;a711
	ret			;a714
torpedo_falla:		; No le ha dado
	ld a,004h		;a715   ; el de fallar
	call 0dd09h		;a717
	ret			;a71a
torpedo_quita:		; Lo quita
	xor a			;a71b
	ld (0d368h),a		;a71c   ; 0xD368 que hace el torpedo
	ld a,0d4h		;a71f   ; 212: fuera de la pantalla
	ld (0d366h),a		;a721   ; 0xD366 la Y del torpedo
	ret			;a724
explosion:		; La explosion del torpedo
	ld a,(0d3a3h)		;a725   ; 0xD3A3 por que dibujo va la explosion; FF, ninguna
	cp 0ffh		;a728
	jp z,explosion_quita		;a72a   ; explosion_quita: Sin explosion
	ld de,(0d3a1h)		;a72d   ; cuatro sprites
	dec d			;a731
	ld hl,0d3d7h		;a732   ; 0xD3D7 los sprites de la explosion
	ld (hl),d			;a735   ; la Y del sprite
	inc hl			;a736
	ld (hl),e			;a737   ; su X
	inc hl			;a738
	ld (hl),0c0h		;a739
	inc hl			;a73b
	inc hl			;a73c
	ld (hl),d			;a73d   ; la Y del sprite
	inc hl			;a73e
	ld (hl),e			;a73f   ; su X
	inc hl			;a740
	ld (hl),0c4h		;a741
	inc hl			;a743
	inc hl			;a744
	ld a,d			;a745
	add a,010h		;a746
	ld d,a			;a748
	ld (hl),d			;a749   ; la Y del sprite
	inc hl			;a74a
	ld (hl),e			;a74b   ; su X
	inc hl			;a74c
	ld (hl),0c8h		;a74d
	inc hl			;a74f
	inc hl			;a750
	ld (hl),d			;a751   ; la Y del sprite
	inc hl			;a752
	ld (hl),e			;a753   ; su X
	inc hl			;a754
	ld (hl),0cch		;a755
	ld a,(0d3a4h)		;a757   ; 0xD3A4 la cuenta de la explosion
	inc a			;a75a
	ld (0d3a4h),a		;a75b   ; 0xD3A4 la cuenta de la explosion
	cp 004h		;a75e   ; cada cuatro cuadros
	ret c			;a760
	xor a			;a761
	ld (0d3a4h),a		;a762   ; 0xD3A4 la cuenta de la explosion
	ld a,(0d3a3h)		;a765   ; 0xD3A3 por que dibujo va la explosion; FF, ninguna
	inc a			;a768
	cp 00ch		;a769   ; doce dibujos
	jr c,explosion_A76F		;a76b
	ld a,0ffh		;a76d   ; ya esta
explosion_A76F:
	ld (0d3a3h),a		;a76f   ; 0xD3A3 por que dibujo va la explosion; FF, ninguna
	ret			;a772
explosion_quita:		; Sin explosion
	ld hl,0d3d7h		;a773   ; 0xD3D7 los sprites de la explosion
	ld b,010h		;a776   ; cuatro sprites: 16 bytes
explosion_quita_A778:
	ld (hl),0d3h		;a778   ; D3h: fuera de la pantalla
	inc hl			;a77a
	djnz explosion_quita_A778		;a77b
	ret			;a77d
cargas:		; Las cargas de profundidad
	ld ix,0d376h		;a77e   ; las diez, aunque solo se usan seis
	ld a,(0d3a0h)		;a782   ; 0xD3A0 cuantas cargas hay a la vez
	ld b,a			;a785
cargas_A786:
	push bc			;a786
	call mueve_carga		;a787   ; mueve_carga: Una: baja, choca con la roca o con el submarino
	ld bc,00004h		;a78a   ; cuatro bytes por carga
	add ix,bc		;a78d
	pop bc			;a78f
	djnz cargas_A786		;a790
	ld hl,0d376h		;a792   ; 0xD376 las diez cargas de profundidad: 4 bytes cada una
	ld de,0d3a7h		;a795   ; 0xD3A7 los 32 sprites: Y, X y dibujo
	ld bc,00028h		;a798
	ldir		;a79b   ; las diez, a los sprites
	ret			;a79d
mueve_carga:		; Una: baja, choca con la roca o con el submarino
	ld a,(ix+000h)		;a79e   ; la Y
	cp 0d3h		;a7a1   ; D3h: fuera de la pantalla
	jp z,suelta_carga		;a7a3   ; suelta_carga: Una nueva, si toca
	ld c,(ix+003h)		;a7a6   ; su cuenta
	inc c			;a7a9
	ld a,c			;a7aa
	and 00fh		;a7ab
	cp 002h		;a7ad
	jr c,mueve_carga_A7C6		;a7af   ; un punto cada dos cuadros
	ld a,c			;a7b1
	and 0f0h		;a7b2
	ld c,a			;a7b4
	ld a,(ix+000h)		;a7b5   ; la Y
	inc a			;a7b8
	ld (ix+000h),a		;a7b9   ; la Y
	cp 0b8h		;a7bc   ; 184: el fondo
	jr c,mueve_carga_A7C6		;a7be
	ld (ix+000h),0d3h		;a7c0   ; la Y
	jr mueve_carga_A80F		;a7c4
mueve_carga_A7C6:
	ld h,(ix+000h)		;a7c6   ; la Y
	ld l,(ix+001h)		;a7c9   ; la X
	push bc			;a7cc
	push hl			;a7cd
	call toca_roca		;a7ce   ; toca_roca: ¿Hay roca en ese punto?
	pop hl			;a7d1
	pop bc			;a7d2
	jr nc,mueve_carga_A7DB		;a7d3
	ld (ix+000h),0d3h		;a7d5   ; roca: desaparece
	jr mueve_carga_A80F		;a7d9
mueve_carga_A7DB:
	ld a,h			;a7db   ; su centro
	add a,002h		;a7dc
	ld h,a			;a7de
	ld a,l			;a7df
	add a,002h		;a7e0
	ld l,a			;a7e2
	ld de,(0d34ah)		;a7e3   ; 0xD34A la X del submarino
	ld a,d			;a7e7
	add a,012h		;a7e8   ; lo que ocupa el submarino
	ld d,a			;a7ea
	ld a,e			;a7eb
	sub 004h		;a7ec   ; ocho puntos de margen
	ld e,a			;a7ee
	ld a,h			;a7ef
	cp d			;a7f0   ; ¿por encima?
	jr c,mueve_carga_A80F		;a7f1
	ld a,d			;a7f3
	add a,00ch		;a7f4
	ld d,a			;a7f6
	ld a,h			;a7f7
	cp d			;a7f8   ; ¿por debajo?
	jr nc,mueve_carga_A80F		;a7f9
	ld a,l			;a7fb
	cp e			;a7fc   ; ¿a la izquierda?
	jr c,mueve_carga_A80F		;a7fd
	ld a,e			;a7ff
	add a,018h		;a800
	ld e,a			;a802
	ld a,l			;a803
	cp e			;a804   ; ¿a la derecha?
	jr nc,mueve_carga_A80F		;a805
	ld a,(0d351h)		;a807   ; le ha dado
	set 2,a		;a80a   ; el bit 2: le ha dado una carga
	ld (0d351h),a		;a80c   ; 0xD351 como acaba: bit 0, encallado; bit 1, sin aire; bit 2, le ha dado una carga
mueve_carga_A80F:
	ld a,c			;a80f
	add a,010h		;a810
	ld c,a			;a812
	and 0f0h		;a813
	cp 040h		;a815   ; cada cuatro cuadros da una vuelta
	jr c,mueve_carga_A82B		;a817
	ld a,c			;a819
	and 00fh		;a81a
	ld c,a			;a81c
	ld a,(ix+002h)		;a81d   ; el dibujo
	add a,004h		;a820
	cp 0ddh		;a822   ; cuatro dibujos
	jr c,mueve_carga_A828		;a824
	ld a,0d0h		;a826   ; vuelta al primer dibujo
mueve_carga_A828:
	ld (ix+002h),a		;a828   ; el dibujo
mueve_carga_A82B:
	ld (ix+003h),c		;a82b   ; su cuenta
	ret			;a82e
suelta_carga:		; Una nueva, si toca
	ld a,(0d371h)		;a82f   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	or a			;a832
	ret nz			;a833   ; solo si el destructor navega
	ld a,(0d39fh)		;a834   ; 0xD39F cada cuantos cuadros suelta una carga
	ld b,a			;a837
	ld a,(0d39eh)		;a838   ; 0xD39E los cuadros que lleva sin soltar otra
	or a			;a83b
	jr z,suelta_carga_A847		;a83c
	inc a			;a83e
	cp b			;a83f   ; ¿toca ya?
	jr c,suelta_carga_A843		;a840
	xor a			;a842
suelta_carga_A843:
	ld (0d39eh),a		;a843   ; 0xD39E los cuadros que lleva sin soltar otra
	ret			;a846
suelta_carga_A847:
	inc a			;a847
	ld (0d39eh),a		;a848   ; 0xD39E los cuadros que lleva sin soltar otra
	ld (ix+000h),030h		;a84b   ; desde la linea 48
	ld a,(0d369h)		;a84f   ; 0xD369 la X del destructor
	add a,004h		;a852
	ld (ix+001h),a		;a854   ; la X
	ld a,r		;a857   ; un dibujo al azar
	and 003h		;a859
	add a,a			;a85b
	add a,a			;a85c
	add a,0d0h		;a85d
	ld (ix+002h),a		;a85f   ; el dibujo
	ld (ix+003h),000h		;a862   ; su cuenta
	ret			;a866
destructor:		; El destructor: navega, tocado, se hunde o no esta
	ld a,(0d371h)		;a867   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	cp 001h		;a86a
	jp z,destructor_tocado		;a86c   ; destructor_tocado: Tiembla 32 cuadros
	cp 002h		;a86f   ; 2: se hunde
	jp z,destructor_se_hunde		;a871   ; destructor_se_hunde: Baja hasta tocar la roca
	cp 003h		;a874   ; 3: no esta
	jp z,destructor_vuelve		;a876   ; destructor_vuelve: Y sale otro por un lado
	ld hl,(0d369h)		;a879   ; 0xD369 la X del destructor
	ld a,(0d36ch)		;a87c   ; 0xD36C cuantos cuadros va hacia el mismo lado
	ld b,a			;a87f
	ld a,(0d36bh)		;a880   ; 0xD36B los cuadros que lleva hacia el mismo lado
	inc a			;a883
	ld (0d36bh),a		;a884   ; 0xD36B los cuadros que lleva hacia el mismo lado
	cp b			;a887
	jr c,destructor_navega		;a888   ; un rato al azar
	xor a			;a88a
	ld (0d36bh),a		;a88b   ; 0xD36B los cuadros que lleva hacia el mismo lado
	ld a,r		;a88e   ; R, que cambia solo: el azar
	and 007h		;a890   ; hasta 112 cuadros
	add a,a			;a892
	add a,a			;a893
	add a,a			;a894
	add a,a			;a895
	ld (0d36ch),a		;a896   ; 0xD36C cuantos cuadros va hacia el mismo lado
	ld a,(0d34ah)		;a899   ; hacia donde este el submarino
	ld b,a			;a89c
	ld a,l			;a89d
	ld c,000h		;a89e
	cp b			;a8a0
	jr nc,destructor_A8A5		;a8a1
	ld c,001h		;a8a3   ; a la derecha
destructor_A8A5:
	ld a,c			;a8a5
	ld (0d36dh),a		;a8a6   ; 0xD36D hacia donde va el destructor: 1, a la derecha
destructor_navega:		; Un punto por cuadro
	ld a,(0d36dh)		;a8a9   ; 0xD36D hacia donde va el destructor: 1, a la derecha
	or a			;a8ac
	jr nz,destructor_navega_A8BF		;a8ad
	ld a,l			;a8af
	dec a			;a8b0   ; el borde de la izquierda
	cp 008h		;a8b1
	jr nc,destructor_navega_A8BC		;a8b3
	ld a,001h		;a8b5   ; se da la vuelta
	ld (0d36dh),a		;a8b7   ; 0xD36D hacia donde va el destructor: 1, a la derecha
	ld a,008h		;a8ba
destructor_navega_A8BC:
	ld l,a			;a8bc
	jr destructor_navega_A8CC		;a8bd
destructor_navega_A8BF:
	ld a,l			;a8bf
	inc a			;a8c0
	cp 0e9h		;a8c1
	jr c,destructor_navega_A8CB		;a8c3   ; y el de la derecha
	xor a			;a8c5   ; se da la vuelta
	ld (0d36dh),a		;a8c6   ; 0xD36D hacia donde va el destructor: 1, a la derecha
	ld a,0e8h		;a8c9
destructor_navega_A8CB:
	ld l,a			;a8cb
destructor_navega_A8CC:
	ld (0d369h),hl		;a8cc   ; 0xD369 la X del destructor
	jp pinta_destructor		;a8cf   ; pinta_destructor: Sus seis sprites y la espuma
destructor_tocado:		; Tiembla 32 cuadros
	ld a,(0d374h)		;a8d2   ; 0xD374 los cuadros que lleva tocado
	inc a			;a8d5
	ld (0d374h),a		;a8d6   ; 0xD374 los cuadros que lleva tocado
	ld b,a			;a8d9
	and 001h		;a8da   ; tiembla un punto
	add a,016h		;a8dc
	ld (0d36ah),a		;a8de   ; 0xD36A la Y del destructor
	ld a,050h		;a8e1   ; otro color
	ld (0d36eh),a		;a8e3   ; 0xD36E el dibujo del destructor
	ld a,b			;a8e6
	cp 020h		;a8e7
	jp c,pinta_destructor		;a8e9   ; 32 cuadros
	ld a,016h		;a8ec   ; vuelve a su sitio
	ld (0d36ah),a		;a8ee   ; 0xD36A la Y del destructor
	xor a			;a8f1
	ld (0d36eh),a		;a8f2   ; 0xD36E el dibujo del destructor
	ld a,(0d372h)		;a8f5   ; 0xD372 los torpedos que aguanta aun
	dec a			;a8f8
	ld (0d372h),a		;a8f9   ; un torpedo menos
	or a			;a8fc
	jp nz,destructor_aguanta		;a8fd   ; destructor_aguanta: Aun aguanta otro torpedo
	ld hl,(0d427h)		;a900   ; 0xD427 los hundidos
	ld de,0ffffh		;a903   ; ¿ya no caben mas?
	call compara_de		;a906   ; compara_de: HL con DE
	jr z,destructor_tocado_A90C		;a909
	inc hl			;a90b
destructor_tocado_A90C:
	ld (0d427h),hl		;a90c   ; 0xD427 los hundidos
	call pasa_a_cifras		;a90f   ; se hunde
	ld a,002h		;a912   ; 2: se hunde
	ld (0d371h),a		;a914   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	ld a,050h		;a917
	ld (0d36eh),a		;a919   ; 0xD36E el dibujo del destructor
	xor a			;a91c
	ld (0d375h),a		;a91d   ; 0xD375 la cuenta de hundirse
	jp pinta_destructor		;a920   ; pinta_destructor: Sus seis sprites y la espuma
destructor_aguanta:		; Aun aguanta otro torpedo
	xor a			;a923
	ld (0d371h),a		;a924   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	jp pinta_destructor		;a927   ; pinta_destructor: Sus seis sprites y la espuma
destructor_se_hunde:		; Baja hasta tocar la roca
	ld hl,(0d369h)		;a92a   ; 0xD369 la X del destructor
	ld a,(0d375h)		;a92d   ; 0xD375 la cuenta de hundirse
	inc a			;a930
	ld (0d375h),a		;a931   ; 0xD375 la cuenta de hundirse
	cp 004h		;a934
	jr c,destructor_se_hunde_A940		;a936   ; cuatro puntos cada cuatro cuadros
	ld a,h			;a938   ; cuatro puntos mas abajo
	add a,004h		;a939
	ld h,a			;a93b
	xor a			;a93c
	ld (0d375h),a		;a93d   ; 0xD375 la cuenta de hundirse
destructor_se_hunde_A940:
	ld a,h			;a940
	cp 030h		;a941   ; debajo del agua mira si hay roca
	jr c,destructor_se_hunde_A961		;a943
	push hl			;a945
	add a,00dh		;a946
	ld h,a			;a948
	call toca_roca_2x4		;a949   ; toca_roca_2x4: ¿Hay roca en cuatro casillas de ancho por dos de alto? Con acarreo, si
	pop hl			;a94c
	jr nc,destructor_se_hunde_A961		;a94d
	ld a,003h		;a94f   ; 3: ya no esta
	ld (0d371h),a		;a951   ; ha llegado al fondo
	ld a,020h		;a954   ; 32 cuadros hasta el siguiente
	ld (0d375h),a		;a956   ; 0xD375 la cuenta de hundirse
	ld a,003h		;a959   ; el ruido de reventar
	call 0dd09h		;a95b
	ld hl,0d400h		;a95e   ; 0xD400 un sprite que se queda a medias
destructor_se_hunde_A961:
	ld (0d369h),hl		;a961   ; 0xD369 la X del destructor
	jp pinta_destructor		;a964   ; pinta_destructor: Sus seis sprites y la espuma
destructor_vuelve:		; Y sale otro por un lado
	ld a,(0d375h)		;a967   ; 0xD375 la cuenta de hundirse
	dec a			;a96a
	ld (0d375h),a		;a96b   ; 0xD375 la cuenta de hundirse
	or a			;a96e
	jp nz,pinta_destructor		;a96f   ; pinta_destructor: Sus seis sprites y la espuma
	ld hl,01608h		;a972   ; por la izquierda o por la derecha, al azar
	ld a,r		;a975   ; R, que cambia solo: el azar
	and 001h		;a977
	jr z,destructor_vuelve_A97D		;a979
	ld l,0e8h		;a97b   ; o por la derecha
destructor_vuelve_A97D:
	ld (0d369h),hl		;a97d   ; 0xD369 la X del destructor
	call sube_dificultad		;a980   ; sube_dificultad: Cada cuatro hundidos sube la dificultad
	ld a,(0d373h)		;a983   ; lo que aguanta segun la dificultad
	ld (0d372h),a		;a986   ; 0xD372 los torpedos que aguanta aun
	xor a			;a989
	ld (0d371h),a		;a98a   ; 0xD371 que le pasa al destructor: 0 navega, 1 tocado, 2 se hunde, 3 no esta
	ld (0d36eh),a		;a98d   ; 0xD36E el dibujo del destructor
pinta_destructor:		; Sus seis sprites y la espuma
	ld a,(0d370h)		;a990   ; 0xD370 la cuenta de la espuma
	inc a			;a993
	ld (0d370h),a		;a994   ; 0xD370 la cuenta de la espuma
	cp 00ch		;a997   ; la espuma, cada 12 cuadros
	jr c,pinta_destructor_A9AD		;a999
	xor a			;a99b
	ld (0d370h),a		;a99c   ; 0xD370 la cuenta de la espuma
	ld a,(0d36fh)		;a99f   ; 0xD36F el dibujo de su espuma
	ld b,000h		;a9a2
	or a			;a9a4
	jr nz,pinta_destructor_A9A9		;a9a5
	ld b,008h		;a9a7
pinta_destructor_A9A9:
	ld a,b			;a9a9
	ld (0d36fh),a		;a9aa   ; 0xD36F el dibujo de su espuma
pinta_destructor_A9AD:
	ld de,(0d369h)		;a9ad   ; 0xD369 la X del destructor
	ld hl,0d40fh		;a9b1   ; 0xD40F los sprites del destructor
	dec d			;a9b4
	ld (hl),d			;a9b5   ; la Y del sprite
	inc hl			;a9b6
	ld (hl),e			;a9b7   ; su X
	inc hl			;a9b8
	ld a,(0d36eh)		;a9b9   ; 0xD36E el dibujo del destructor
	add a,040h		;a9bc
	ld (hl),a			;a9be
	inc hl			;a9bf
	inc hl			;a9c0
	ld (hl),d			;a9c1   ; la Y del sprite
	inc hl			;a9c2
	ld (hl),e			;a9c3   ; su X
	inc hl			;a9c4
	add a,004h		;a9c5
	ld (hl),a			;a9c7
	inc hl			;a9c8
	inc hl			;a9c9
	ld c,048h		;a9ca   ; los del otro lado
	ld d,018h		;a9cc   ; 24 dibujos mas alla
	ld a,(0d36dh)		;a9ce   ; 0xD36D hacia donde va el destructor: 1, a la derecha
	or a			;a9d1
	jr nz,pinta_destructor_A9D6		;a9d2
	ld d,000h		;a9d4
pinta_destructor_A9D6:
	ld a,c			;a9d6
	add a,d			;a9d7
	ld c,a			;a9d8
	push hl			;a9d9
	ld a,(0d36dh)		;a9da   ; 0xD36D hacia donde va el destructor: 1, a la derecha
	add a,a			;a9dd
	ld d,000h		;a9de
	ld e,a			;a9e0
	ld hl,0aa2ch		;a9e1   ; 0xAA2C Lo mismo para el destructor
	add hl,de			;a9e4
	ld (0d000h),hl		;a9e5   ; 0xD000 un sitio de paso
	ld de,(0d369h)		;a9e8   ; 0xD369 la X del destructor
	dec d			;a9ec
	ld a,e			;a9ed
	add a,(hl)			;a9ee
	ld e,a			;a9ef
	ld a,d			;a9f0
	add a,00dh		;a9f1
	ld d,a			;a9f3
	pop hl			;a9f4
	ld (hl),d			;a9f5   ; la Y del sprite
	inc hl			;a9f6
	ld (hl),e			;a9f7   ; su X
	inc hl			;a9f8
	ld (hl),c			;a9f9   ; su dibujo
	inc hl			;a9fa
	inc hl			;a9fb
	ld a,c			;a9fc
	add a,004h		;a9fd
	ld c,a			;a9ff
	ld (hl),d			;aa00   ; la Y del sprite
	inc hl			;aa01
	ld (hl),e			;aa02   ; su X
	inc hl			;aa03
	ld (hl),c			;aa04   ; su dibujo
	inc hl			;aa05
	inc hl			;aa06
	push hl			;aa07
	ld hl,(0d000h)		;aa08   ; 0xD000 un sitio de paso
	inc hl			;aa0b
	ld a,(0d369h)		;aa0c   ; 0xD369 la X del destructor
	add a,(hl)			;aa0f
	ld e,a			;aa10
	pop hl			;aa11
	ld a,(0d36fh)		;aa12   ; 0xD36F el dibujo de su espuma
	ld b,a			;aa15
	ld a,c			;aa16
	add a,b			;aa17
	add a,004h		;aa18
	ld c,a			;aa1a
	ld (hl),d			;aa1b   ; la Y del sprite
	inc hl			;aa1c
	ld (hl),e			;aa1d   ; su X
	inc hl			;aa1e
	ld (hl),c			;aa1f   ; su dibujo
	inc hl			;aa20
	inc hl			;aa21
	ld a,c			;aa22
	add a,004h		;aa23
	ld c,a			;aa25
	ld (hl),d			;aa26   ; la Y del sprite
	inc hl			;aa27
	ld (hl),e			;aa28   ; su X
	inc hl			;aa29
	ld (hl),c			;aa2a   ; su dibujo
	ret			;aa2b

; ----------------------------------------------------------------------
; DATOS destructor_sitios: Lo mismo para el destructor
;   0xaa2c..0xaa30  (4 bytes)
DATA_destructor_sitios:
	defb 0f8h,008h	; aa2c
	defb 008h,0f8h	; aa2e

; ======================================================================
; CODIGO 0xaa30..0xabbd  (397 bytes)
; ======================================================================


pasa_a_cifras:		; Los hundidos, en cinco cifras
	ex de,hl			;aa30
	ld bc,02710h		;aa31   ; decenas de millar
	call divide_16		;aa34   ; divide_16: DE entre BC: el cociente en DE y el resto en HL
	ld a,e			;aa37
	add a,030h		;aa38   ; de numero a cifra
	ld (0d429h),a		;aa3a   ; 0xD429 los hundidos, en cifras
	ex de,hl			;aa3d
	ld bc,003e8h		;aa3e   ; los millares
	call divide_16		;aa41   ; millares
	ld a,e			;aa44
	add a,030h		;aa45   ; de numero a cifra
	ld (0d42ah),a		;aa47   ; 0xD42A la segunda cifra
	ex de,hl			;aa4a
	ld bc,00064h		;aa4b
	call divide_16		;aa4e   ; las centenas
	ld a,e			;aa51   ; centenas
	add a,030h		;aa52   ; de numero a cifra
	ld (0d42bh),a		;aa54   ; 0xD42B la tercera cifra
	ld c,00ah		;aa57   ; entre diez
	call divide_8		;aa59   ; decenas y unidades
	ld a,l			;aa5c
	add a,030h		;aa5d   ; decenas y unidades
	ld (0d42ch),a		;aa5f   ; 0xD42C la cuarta cifra
	ld a,h			;aa62   ; decenas
	add a,030h		;aa63   ; de numero a cifra
	ld (0d42dh),a		;aa65   ; 0xD42D la quinta cifra
	ret			;aa68
sube_dificultad:		; Cada cuatro hundidos sube la dificultad
	ld a,(0d3a5h)		;aa69   ; 0xD3A5 los hundidos desde la ultima vez que subio la dificultad
	inc a			;aa6c
	ld (0d3a5h),a		;aa6d   ; 0xD3A5 los hundidos desde la ultima vez que subio la dificultad
	cp 004h		;aa70   ; cada cuatro
	ret c			;aa72
	xor a			;aa73   ; vuelve a contar
	ld (0d3a5h),a		;aa74   ; 0xD3A5 los hundidos desde la ultima vez que subio la dificultad
	ld a,(0d3a6h)		;aa77   ; 0xD3A6 la dificultad, de 0 a 7
	inc a			;aa7a
	cp 008h		;aa7b
	jr c,sube_dificultad_AA81		;aa7d
	ld a,007h		;aa7f   ; siete, como mucho
sube_dificultad_AA81:
	ld (0d3a6h),a		;aa81   ; 0xD3A6 la dificultad, de 0 a 7
	ld b,a			;aa84
	add a,a			;aa85
	add a,b			;aa86
	ld b,000h		;aa87
	ld c,a			;aa89
	ld hl,L_AA8F		;aa8a   ; la tabla de saltos
	add hl,bc			;aa8d
	jp (hl)			;aa8e
L_AA8F:
	jp nivel_0		;aa8f   ; nivel_0: Como al principio
L_AA92:
	jp nivel_1		;aa92   ; nivel_1: Aguantan dos torpedos
L_AA95:
	jp nivel_2		;aa95   ; nivel_2: Cuatro torpedos
L_AA98:
	jp nivel_3		;aa98   ; nivel_3: Seis torpedos, y cargas mas a menudo
L_AA9B:
	jp nivel_4		;aa9b   ; nivel_4: Cargas mas a menudo aun
L_AA9E:
	jp nivel_5		;aa9e   ; nivel_5: El decorado corre mas
L_AAA1:
	jp nivel_6		;aaa1   ; nivel_6: Y mas
nivel_0:		; Como al principio
	ret			;aaa4
nivel_1:		; Aguantan dos torpedos
	ld a,002h		;aaa5   ; dos torpedos
	ld (0d373h),a		;aaa7   ; 0xD373 los torpedos que aguanta el proximo
	ret			;aaaa
nivel_2:		; Cuatro torpedos
	ld a,004h		;aaab   ; cuatro torpedos
	ld (0d373h),a		;aaad   ; 0xD373 los torpedos que aguanta el proximo
	ret			;aab0
nivel_3:		; Seis torpedos, y cargas mas a menudo
	ld a,006h		;aab1
	ld (0d373h),a		;aab3   ; 0xD373 los torpedos que aguanta el proximo
	ld a,0d0h		;aab6   ; cada 208 cuadros
	ld (0d39fh),a		;aab8   ; 0xD39F cada cuantos cuadros suelta una carga
	ret			;aabb
nivel_4:		; Cargas mas a menudo aun
	ld a,070h		;aabc   ; cada 112 cuadros
	ld (0d39fh),a		;aabe   ; 0xD39F cada cuantos cuadros suelta una carga
	ret			;aac1
nivel_5:		; El decorado corre mas
	ld a,00ch		;aac2   ; cada 12 cuadros
	ld (0d348h),a		;aac4   ; 0xD348 cada cuantos cuadros corre el decorado
	ret			;aac7
nivel_6:		; Y mas
	ld a,008h		;aac8   ; cada 8 cuadros
	ld (0d348h),a		;aaca   ; 0xD348 cada cuantos cuadros corre el decorado
	ret			;aacd
corre_decorado:		; Una casilla cada tantos cuadros
	ld a,(0d348h)		;aace   ; 0xD348 cada cuantos cuadros corre el decorado
	ld b,a			;aad1
	ld a,(0d349h)		;aad2   ; 0xD349 los cuadros que lleva sin correr
	inc a			;aad5
	ld (0d349h),a		;aad6   ; 0xD349 los cuadros que lleva sin correr
	cp b			;aad9   ; aun no toca
	ret c			;aada
	xor a			;aadb
	ld (0d349h),a		;aadc   ; 0xD349 los cuadros que lleva sin correr
	ld hl,(0d346h)		;aadf   ; 0xD346 por que columna del fondo se va
	inc hl			;aae2
	ld bc,00100h		;aae3   ; el fondo mide 256 columnas
	call compara_bc		;aae6   ; compara_bc: HL con BC
	jr nz,corre_decorado_AAEE		;aae9
	ld hl,00030h		;aaeb   ; y vuelve a la 48
corre_decorado_AAEE:
	ld (0d346h),hl		;aaee   ; 0xD346 por que columna del fondo se va
	call corre_filas		;aaf1   ; corre_filas: Todas las filas, una casilla a la izquierda
	ret			;aaf4
corre_filas:		; Todas las filas, una casilla a la izquierda
	ld a,012h		;aaf5   ; 18 filas
	ld hl,0d107h		;aaf7   ; 0xD107 el decorado, una casilla a la derecha
	ld de,0d106h		;aafa   ; 0xD106 el decorado: 18 filas de 32 casillas
corre_filas_AAFD:
	ldi		;aafd   ; 31 casillas
	ldi		;aaff
	ldi		;ab01
	ldi		;ab03
	ldi		;ab05
	ldi		;ab07
	ldi		;ab09
	ldi		;ab0b
	ldi		;ab0d   ; una mas
	ldi		;ab0f
	ldi		;ab11
	ldi		;ab13
	ldi		;ab15
	ldi		;ab17
	ldi		;ab19
	ldi		;ab1b
	ldi		;ab1d   ; una mas
	ldi		;ab1f
	ldi		;ab21
	ldi		;ab23
	ldi		;ab25
	ldi		;ab27
	ldi		;ab29
	ldi		;ab2b
	ldi		;ab2d   ; una mas
	ldi		;ab2f
	ldi		;ab31
	ldi		;ab33
	ldi		;ab35
	ldi		;ab37
	ldi		;ab39
	inc hl			;ab3b
	inc de			;ab3c
	dec a			;ab3d   ; la fila siguiente
	jp nz,corre_filas_AAFD		;ab3e
	ld a,01fh		;ab41   ; la columna que entra, por la derecha
	call pinta_columna		;ab43   ; pinta_columna: Una columna del fondo del mar, en la columna A
	ret			;ab46
pinta_columna:		; Una columna del fondo del mar, en la columna A
	ld d,000h		;ab47
	ld e,a			;ab49
	ld hl,0d106h		;ab4a   ; 0xD106 el decorado: 18 filas de 32 casillas
	add hl,de			;ab4d
	ex de,hl			;ab4e
	ld hl,(0d346h)		;ab4f   ; 0xD346 por que columna del fondo se va
	add hl,hl			;ab52   ; 18 bytes por columna
	ld b,h			;ab53   ; por dos
	ld c,l			;ab54
	add hl,hl			;ab55
	add hl,hl			;ab56
	add hl,hl			;ab57   ; por 18
	add hl,bc			;ab58
	ld bc,0b73eh		;ab59   ; donde estan las columnas
	add hl,bc			;ab5c
	ld bc,00020h		;ab5d
	ld a,012h		;ab60   ; 18 filas
pinta_columna_AB62:
	ex af,af'			;ab62
	ld a,(hl)			;ab63   ; una casilla
	ld (de),a			;ab64
	inc hl			;ab65   ; 32 casillas mas abajo en la pantalla
	ex de,hl			;ab66
	add hl,bc			;ab67
	ex de,hl			;ab68
	ex af,af'			;ab69
	dec a			;ab6a
	jp nz,pinta_columna_AB62		;ab6b
	ret			;ab6e
manda_explosion:		; El dibujo de la explosion
	ld a,(0d3a3h)		;ab6f   ; 0xD3A3 por que dibujo va la explosion; FF, ninguna
	cp 0ffh		;ab72
	ret z			;ab74
	ld a,(0d3a3h)		;ab75   ; 0xD3A3 por que dibujo va la explosion; FF, ninguna
	ld d,000h		;ab78
	ld e,a			;ab7a
	ld hl,0abbdh		;ab7b   ; que dibujo toca
	add hl,de			;ab7e
	ld a,(hl)			;ab7f   ; cuantos
	ld h,000h		;ab80
	ld l,a			;ab82   ; por 128
	add hl,hl			;ab83
	add hl,hl			;ab84   ; 128 bytes cada uno
	add hl,hl			;ab85
	add hl,hl			;ab86
	add hl,hl			;ab87
	add hl,hl			;ab88
	add hl,hl			;ab89
	ld de,0c93eh		;ab8a   ; 0xC93E Los ocho dibujos de la explosion, de 32 x 32
	add hl,de			;ab8d
	di			;ab8e
	ld a,(0d103h)		;ab8f   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;ab92
	ld a,000h		;ab93
	out (c),a		;ab95   ; R#14
	ld a,08eh		;ab97   ; R#14: los bits altos de la direccion
	out (c),a		;ab99
	xor a			;ab9b
	out (c),a		;ab9c
	ld a,07eh		;ab9e   ; en 0x3E00
	out (c),a		;aba0
	ei			;aba2
	dec c			;aba3
	ld a,010h		;aba4   ; 128 bytes
manda_explosion_ABA6:
	di			;aba6   ; ocho de golpe
	outi		;aba7
	outi		;aba9
	outi		;abab
	outi		;abad
	outi		;abaf
	outi		;abb1
	outi		;abb3
	outi		;abb5
	ei			;abb7
	dec a			;abb8   ; 16 veces
	jp nz,manda_explosion_ABA6		;abb9
	ret			;abbc

; ----------------------------------------------------------------------
; DATOS explosion_orden: En que orden van los dibujos de la explosion
;   0xabbd..0xabc9  (12 bytes)
DATA_explosion_orden:
	defb 000h,001h,003h,005h,007h,006h,005h,004h,003h,002h,001h,000h	; abbd  ............

; ======================================================================
; CODIGO 0xabc9..0xadde  (533 bytes)
; ======================================================================


manda_sprites:		; Los sprites, a la VRAM
	di			;abc9
	ld a,(0d103h)		;abca   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;abcd
	ld a,000h		;abce
	out (c),a		;abd0
	ld a,08eh		;abd2   ; R#14: los bits altos de la direccion
	out (c),a		;abd4
	xor a			;abd6
	out (c),a		;abd7
	ld a,05eh		;abd9
	out (c),a		;abdb   ; en 0x1E00
	ei			;abdd
	dec c			;abde
	ld hl,0d3a7h		;abdf   ; 0xD3A7 los 32 sprites: Y, X y dibujo
	ld a,020h		;abe2   ; 128 bytes
manda_sprites_ABE4:
	di			;abe4   ; un sprite
	outi		;abe5
	outi		;abe7
	outi		;abe9
	outi		;abeb
	ei			;abed
	dec a			;abee   ; los 32
	jp nz,manda_sprites_ABE4		;abef
	ret			;abf2
manda_decorado:		; El decorado, a la pantalla
	ld a,(0d103h)		;abf3   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;abf6
	di			;abf7
	ld a,000h		;abf8
	out (c),a		;abfa
	ld a,08eh		;abfc   ; R#14: los bits altos de la direccion
	out (c),a		;abfe
	ld a,0c0h		;ac00
	out (c),a		;ac02
	ld a,058h		;ac04   ; en 0x18C0: la fila 6
	out (c),a		;ac06
	ei			;ac08
	dec c			;ac09
	ld hl,0d106h		;ac0a   ; 0xD106 el decorado: 18 filas de 32 casillas
	ld a,012h		;ac0d   ; 18 filas
manda_decorado_AC0F:
	di			;ac0f   ; una fila entera de golpe
	outi		;ac10
	outi		;ac12
	outi		;ac14
	outi		;ac16
	outi		;ac18
	outi		;ac1a
	outi		;ac1c
	outi		;ac1e   ; sin comprobar nada: no hay tiempo
	outi		;ac20
	outi		;ac22
	outi		;ac24
	outi		;ac26
	outi		;ac28
	outi		;ac2a
	outi		;ac2c
	outi		;ac2e   ; mas
	outi		;ac30
	outi		;ac32
	outi		;ac34
	outi		;ac36
	outi		;ac38
	outi		;ac3a
	outi		;ac3c
	outi		;ac3e   ; y mas
	outi		;ac40
	outi		;ac42
	outi		;ac44
	outi		;ac46
	outi		;ac48
	outi		;ac4a
	outi		;ac4c
	outi		;ac4e
	ei			;ac50
	dec a			;ac51   ; la fila siguiente
	jr nz,manda_decorado_AC0F		;ac52
	ret			;ac54
manda_aire:		; La barra del aire
	ld a,(0d103h)		;ac55   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;ac58
	di			;ac59
	ld a,000h		;ac5a
	out (c),a		;ac5c
	ld a,08eh		;ac5e   ; R#14: los bits altos de la direccion
	out (c),a		;ac60
	ld a,017h		;ac62
	out (c),a		;ac64
	ld a,058h		;ac66
	out (c),a		;ac68   ; en la primera fila, columna 23
	ei			;ac6a
	dec c			;ac6b
	ld hl,0d35bh		;ac6c   ; 0xD35B la barra del aire: 8 casillas
	di			;ac6f
	outi		;ac70
	outi		;ac72
	outi		;ac74
	outi		;ac76
	outi		;ac78
	outi		;ac7a
	outi		;ac7c
	outi		;ac7e
	ei			;ac80
	ret			;ac81
manda_puntos:		; Los hundidos
	ld a,(0d103h)		;ac82   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;ac85
	di			;ac86
	ld a,000h		;ac87
	out (c),a		;ac89
	ld a,08eh		;ac8b   ; R#14: los bits altos de la direccion
	out (c),a		;ac8d
	ld a,009h		;ac8f
	out (c),a		;ac91
	ld a,058h		;ac93
	out (c),a		;ac95   ; en la primera fila, columna 9
	ei			;ac97
	dec c			;ac98
	ld hl,0d429h		;ac99   ; 0xD429 los hundidos, en cifras
	di			;ac9c
	outi		;ac9d
	outi		;ac9f
	outi		;aca1
	outi		;aca3
	outi		;aca5
	ei			;aca7
	ret			;aca8
copia_tercio:		; 2 KB de una parte a otra de la VRAM
	push bc			;aca9
	push de			;acaa
	push hl			;acab
copia_tercio_ACAC:
	push bc			;acac
	push hl			;acad
	xor a			;acae   ; en los primeros 64 KB de la VRAM
	ld l,000h		;acaf   ; por un sitio de paso
	call vram_lee		;acb1   ; vram_lee: Para leer
	ld a,(0d100h)		;acb4   ; 0xD100 el puerto de leer datos del VDP
	ld c,a			;acb7
	ld hl,0d000h		;acb8   ; 0xD000 un sitio de paso
	ld b,000h		;acbb
	di			;acbd
	inir		;acbe   ; 256 bytes
	ei			;acc0
	ld h,d			;acc1
	ld l,000h		;acc2
	xor a			;acc4   ; en los primeros 64 KB de la VRAM
	call vram_escribe		;acc5   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld a,(0d102h)		;acc8   ; 0xD102 el puerto de datos del VDP
	ld c,a			;accb
	ld hl,0d000h		;accc   ; 0xD000 un sitio de paso
	ld b,000h		;accf
	di			;acd1
	otir		;acd2   ; y a su sitio
	ei			;acd4
	pop hl			;acd5
	pop bc			;acd6
	inc h			;acd7
	inc d			;acd8
	dec b			;acd9
	jp nz,copia_tercio_ACAC		;acda
	pop hl			;acdd
	pop de			;acde
	pop bc			;acdf
	ret			;ace0
compara_de:		; HL con DE
	push hl			;ace1
	or a			;ace2
	sbc hl,de		;ace3
	pop hl			;ace5
	ret			;ace6
compara_bc:		; HL con BC
	push hl			;ace7
	or a			;ace8
	sbc hl,bc		;ace9
	pop hl			;aceb
	ret			;acec
divide_16:		; DE entre BC: el cociente en DE y el resto en HL
	ld hl,00000h		;aced
	ld a,010h		;acf0   ; 16 bits
divide_16_ACF2:
	sla e		;acf2
	rl d		;acf4   ; un bit cada vez
	adc hl,hl		;acf6
	sbc hl,bc		;acf8   ; ¿cabe?
	jr c,divide_16_ACFF		;acfa
	inc e			;acfc
	jr divide_16_AD00		;acfd
divide_16_ACFF:
	add hl,bc			;acff
divide_16_AD00:
	dec a			;ad00
	jr nz,divide_16_ACF2		;ad01
	ret			;ad03
divide_8:		; L entre C: el cociente en L y el resto en H
	ld h,000h		;ad04
	ld b,008h		;ad06   ; ocho bits
divide_8_AD08:
	add hl,hl			;ad08
	ld a,h			;ad09
	sub c			;ad0a   ; ¿cabe?
	jr c,divide_8_AD0F		;ad0b
	inc l			;ad0d
	ld h,a			;ad0e
divide_8_AD0F:
	djnz divide_8_AD08		;ad0f
	ret			;ad11
pon_registro:		; El registro C del VDP
	ld a,c			;ad12
	ex af,af'			;ad13   ; lo que se escribe, aparte
	ld a,(0d103h)		;ad14   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;ad17
	ex af,af'			;ad18
	di			;ad19
	out (c),b		;ad1a   ; primero el valor
	nop			;ad1c
	out (c),a		;ad1d   ; y despues el registro
	ei			;ad1f
	ret			;ad20
enciende:		; La pantalla, encendida
	push bc			;ad21
	ld a,(0f3e0h)		;ad22   ; 0xF3E0 copia de R#1
	or 040h		;ad25   ; bit 6 de R#1
	ld (0f3e0h),a		;ad27   ; 0xF3E0 copia de R#1
	ld b,a			;ad2a
	ld c,081h		;ad2b
	call pon_registro		;ad2d   ; pon_registro: El registro C del VDP
	pop bc			;ad30
	ret			;ad31
apaga:		; Y apagada
	push bc			;ad32
	ld a,(0f3e0h)		;ad33   ; 0xF3E0 copia de R#1
	and 0bfh		;ad36   ; todos menos el bit 6
	ld (0f3e0h),a		;ad38   ; 0xF3E0 copia de R#1
	ld b,a			;ad3b
	ld c,081h		;ad3c
	call pon_registro		;ad3e   ; pon_registro: El registro C del VDP
	pop bc			;ad41
	ret			;ad42
vram_escribe:		; La direccion de la VRAM donde se escribe
	push bc			;ad43
	push hl			;ad44
	and 001h		;ad45   ; ¿los 64 KB de arriba?
	rlca			;ad47
	rlca			;ad48
	ld c,a			;ad49
	ld a,h			;ad4a
	rlca			;ad4b
	rlca			;ad4c
	and 003h		;ad4d
	add a,c			;ad4f   ; R#14: los bits altos
	ld b,a			;ad50
	ld c,08eh		;ad51   ; R#14: los bits altos de la direccion
	call pon_registro		;ad53   ; pon_registro: El registro C del VDP
	res 7,h		;ad56
	set 6,h		;ad58   ; el bit 6: para escribir
	ld a,(0d103h)		;ad5a   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;ad5d
	di			;ad5e
	out (c),l		;ad5f
	nop			;ad61
	out (c),h		;ad62
	ei			;ad64
	pop hl			;ad65
	pop bc			;ad66
	ret			;ad67
vram_lee:		; Para leer
	push bc			;ad68
	push hl			;ad69
	and 001h		;ad6a   ; ¿los 64 KB de arriba?
	rlca			;ad6c
	rlca			;ad6d
	ld c,a			;ad6e
	ld a,h			;ad6f
	rlca			;ad70
	rlca			;ad71
	and 003h		;ad72
	add a,c			;ad74
	ld b,a			;ad75
	ld c,08eh		;ad76   ; R#14: los bits altos de la direccion
	call pon_registro		;ad78   ; pon_registro: El registro C del VDP
	ld a,(0d103h)		;ad7b   ; 0xD103 el puerto de ordenes del VDP
	ld c,a			;ad7e
	res 7,h		;ad7f   ; sin el bit 6: para leer
	res 6,h		;ad81   ; sin el bit 6: para leer
	di			;ad83
	out (c),l		;ad84
	nop			;ad86
	out (c),h		;ad87
	ei			;ad89
	pop hl			;ad8a
	pop bc			;ad8b
	ret			;ad8c
llena_vram:		; BC bytes iguales a la VRAM
	push bc			;ad8d
	push de			;ad8e
	push hl			;ad8f
	call vram_escribe		;ad90   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld h,b			;ad93
	ld l,c			;ad94
	ld a,(0d102h)		;ad95   ; 0xD102 el puerto de datos del VDP
	ld c,a			;ad98
llena_vram_AD99:
	di			;ad99   ; siempre el mismo
	out (c),d		;ad9a
	ei			;ad9c
	dec hl			;ad9d
	ld a,h			;ad9e   ; ¿quedan?
	or l			;ad9f   ; ¿quedan?
	jp nz,llena_vram_AD99		;ada0
	pop hl			;ada3
	pop de			;ada4
	pop bc			;ada5
	ret			;ada6
a_la_vram:		; BC bytes de HL a la VRAM
	push bc			;ada7
	push de			;ada8
	push hl			;ada9
	ex de,hl			;adaa
	call vram_escribe		;adab   ; vram_escribe: La direccion de la VRAM donde se escribe
	ex de,hl			;adae
	ld d,b			;adaf
	ld e,c			;adb0
	ld a,(0d102h)		;adb1   ; 0xD102 el puerto de datos del VDP
	ld c,a			;adb4
a_la_vram_ADB5:
	ld a,(hl)			;adb5   ; un byte
	di			;adb6
	out (c),a		;adb7
	ei			;adb9
	inc hl			;adba
	dec de			;adbb
	ld a,d			;adbc
	or e			;adbd   ; ¿quedan?
	jp nz,a_la_vram_ADB5		;adbe
	pop hl			;adc1
	pop de			;adc2
	pop bc			;adc3
	ret			;adc4
pon_color:		; Un color
	push af			;adc5
	push bc			;adc6
	push hl			;adc7
	ld h,a			;adc8   ; el color, aparte
	ld b,d			;adc9
	ld c,090h		;adca
	call pon_registro		;adcc   ; pon_registro: El registro C del VDP
	ld a,(0d104h)		;adcf   ; rojo y azul
	ld c,a			;add2
	di			;add3   ; y verde
	out (c),h		;add4
	nop			;add6   ; y verde
	out (c),e		;add7
	ei			;add9
	pop hl			;adda
	pop bc			;addb
	pop af			;addc
	ret			;addd

; ----------------------------------------------------------------------
; DATOS dibujos: Los dibujos de los sprites: submarino, destructor, burbujas,
;   torpedo, cargas
;   0xadde..0xb51e  (1856 bytes)
DATA_dibujos:
	defb 000h,003h,00fh,01fh,01fh,03fh,03fh,017h,022h,040h,080h,080h,080h,080h,040h,020h	; adde  .....??."@....@ 
	defb 000h,0f0h,0fch,0feh,0feh,0ffh,0ffh,0ffh,0ffh,01fh,002h,002h,00eh,002h,002h,004h	; adee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,008h,01dh,03fh,07fh,07fh,07fh,07fh,03fh,01fh	; adfe  .........?....?.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h,0fch,0fch,0f0h,0fch,0fch,0f8h	; ae0e  ................
	defb 000h,007h,01ch,027h,05fh,07fh,0ffh,0ffh,0c3h,0dbh,0e3h,07fh,070h,036h,018h,007h	; ae1e  ...'_.......p6..
	defb 07eh,080h,07eh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; ae2e  ~.~.............
	defb 000h,000h,003h,018h,020h,000h,000h,000h,03ch,024h,01ch,000h,00fh,009h,007h,000h	; ae3e  .... ...<$......
	defb 001h,07fh,081h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; ae4e  ................
	defb 0fch,00fh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; ae5e  ................
	defb 000h,080h,0e0h,0b0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0e0h,080h,000h	; ae6e  ................
	defb 000h,0f0h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae7e  ................
	defb 000h,000h,000h,040h,003h,003h,006h,007h,006h,003h,003h,000h,000h,000h,000h,000h	; ae8e  ...@............
	defb 0fch,00fh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; ae9e  ................
	defb 000h,080h,0e0h,0b0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0e0h,080h,000h	; aeae  ................
	defb 000h,0f0h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aebe  ................
	defb 000h,000h,000h,040h,000h,003h,007h,006h,007h,003h,000h,000h,000h,000h,000h,000h	; aece  ...@............
	defb 000h,00fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0f8h,040h,040h,070h,040h,040h,020h	; aede  ..?.......@@p@@ 
	defb 000h,0c0h,0f0h,0f8h,0f8h,0fch,0fch,0e8h,044h,002h,001h,001h,001h,001h,002h,004h	; aeee  ........D.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,03fh,03fh,00fh,03fh,03fh,01fh	; aefe  ..........??.??.
	defb 000h,000h,000h,000h,000h,000h,000h,010h,0b8h,0fch,0feh,0feh,0feh,0feh,0fch,0f8h	; af0e  ................
	defb 07eh,001h,07eh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; af1e  ~.~.............
	defb 000h,0e0h,038h,0e4h,0fah,0feh,0ffh,0ffh,0c3h,0dbh,0c7h,0feh,00eh,06ch,018h,0e0h	; af2e  ..8..........l..
	defb 080h,0feh,081h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; af3e  ................
	defb 000h,000h,0c0h,018h,004h,000h,000h,000h,03ch,024h,038h,000h,0f0h,090h,0e0h,000h	; af4e  ........<$8.....
	defb 000h,001h,007h,00dh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,00fh,007h,001h,000h	; af5e  ................
	defb 03fh,0f0h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh	; af6e  ?.?............?
	defb 000h,000h,000h,002h,0c0h,0c0h,060h,0e0h,060h,0c0h,0c0h,000h,000h,000h,000h,000h	; af7e  ......`.`.......
	defb 000h,00fh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af8e  ................
	defb 000h,001h,007h,00dh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,00fh,007h,001h,000h	; af9e  ................
	defb 03fh,0f0h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh	; afae  ?.?............?
	defb 000h,000h,000h,002h,000h,0c0h,0e0h,060h,0e0h,0c0h,000h,000h,000h,000h,000h,000h	; afbe  .......`........
	defb 000h,00fh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; afce  ................
	defb 007h,018h,020h,040h,080h,088h,09eh,0ffh,0e1h,061h,065h,07fh,040h,040h,020h,01fh	; afde  .. @.....ae.@@ .
	defb 0f0h,00ch,002h,002h,001h,009h,03dh,07fh,0c3h,043h,053h,07fh,001h,081h,002h,0fch	; afee  ......=..CS.....
	defb 000h,007h,01fh,03fh,07fh,077h,061h,000h,01eh,01eh,01ah,000h,03fh,03fh,01fh,000h	; affe  ...?.wa.....??..
	defb 000h,0f0h,0fch,0fch,0feh,0f6h,0c2h,080h,03ch,0bch,0ach,080h,0feh,07eh,0fch,000h	; b00e  ........<....~..
	defb 0f0h,00fh,000h,008h,014h,008h,02ah,01ch,07fh,00fh,000h,000h,000h,000h,000h,000h	; b01e  ......*.........
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; b02e  ................
	defb 0f0h,0ffh,0ffh,0f7h,0ebh,0f7h,0d5h,063h,000h,030h,01fh,00fh,007h,001h,000h,000h	; b03e  .......c.0......
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; b04e  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h	; b05e  ................
	defb 000h,007h,0f8h,000h,000h,000h,000h,000h,0f8h,000h,000h,060h,040h,060h,000h,000h	; b06e  ...........`@`..
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,00fh,0ffh,0ffh,0ffh,000h,000h	; b07e  ................
	defb 000h,007h,0ffh,0ffh,0ffh,0feh,0feh,0fch,000h,0f8h,08eh,08fh,08fh,006h,000h,000h	; b08e  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h	; b09e  ................
	defb 000h,007h,0f8h,000h,000h,000h,000h,000h,0f8h,000h,000h,040h,060h,040h,000h,000h	; b0ae  ...........@`@..
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,00fh,0ffh,0ffh,0ffh,000h,000h	; b0be  ................
	defb 000h,007h,0ffh,0ffh,0ffh,0feh,0feh,0fch,000h,0f8h,08eh,08fh,08fh,006h,000h,000h	; b0ce  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h	; b0de  ................
	defb 00fh,0f0h,000h,010h,028h,010h,054h,038h,0feh,0f0h,000h,000h,000h,000h,000h,000h	; b0ee  ....(.T8........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h	; b0fe  ................
	defb 00fh,0ffh,0ffh,0efh,0d7h,0efh,0abh,0c6h,000h,00ch,0f8h,0f0h,0e0h,080h,000h,000h	; b10e  ................
	defb 000h,0e0h,01fh,000h,000h,000h,000h,000h,01fh,000h,000h,006h,002h,006h,000h,000h	; b11e  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,00fh,000h,000h,000h,000h,000h	; b12e  ................
	defb 000h,0e0h,0ffh,0ffh,0ffh,07fh,07fh,03fh,000h,01fh,071h,0f1h,0f1h,060h,000h,000h	; b13e  .......?..q..`..
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0f0h,0ffh,0ffh,0ffh,000h,000h	; b14e  ................
	defb 000h,0e0h,01fh,000h,000h,000h,000h,000h,01fh,000h,000h,002h,006h,002h,000h,000h	; b15e  ................
	defb 000h,000h,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,00fh,000h,000h,000h,000h,000h	; b16e  ................
	defb 000h,0e0h,0ffh,0ffh,0ffh,07fh,07fh,03fh,000h,01fh,071h,0f1h,0f1h,060h,000h,000h	; b17e  .......?..q..`..
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,0f0h,0ffh,0ffh,0ffh,000h,000h	; b18e  ................
	defb 000h,001h,001h,031h,02eh,010h,008h,030h,0c0h,060h,018h,010h,016h,02ah,032h,001h	; b19e  ...1...0.`...*2.
	defb 080h,080h,040h,04ch,034h,008h,008h,004h,003h,006h,008h,008h,048h,0b4h,08ch,000h	; b1ae  ..@L4.......H...
	defb 000h,000h,000h,000h,011h,00fh,007h,00fh,03fh,01fh,007h,00fh,009h,011h,001h,000h	; b1be  ........?.......
	defb 000h,000h,080h,080h,0c8h,0f0h,0f0h,0f8h,0fch,0f8h,0f0h,0f0h,0b0h,008h,000h,000h	; b1ce  ................
	defb 007h,01fh,07fh,07fh,0ffh,0f0h,0c8h,044h,040h,080h,080h,080h,080h,040h,030h,00fh	; b1de  .......D@....@0.
	defb 0e0h,0f8h,0feh,0feh,0ffh,00fh,013h,022h,002h,001h,001h,001h,001h,002h,00ch,0f0h	; b1ee  ......."........
	defb 000h,000h,000h,000h,000h,00fh,037h,0bbh,0bfh,07fh,07fh,07fh,07fh,03fh,00fh,000h	; b1fe  ......7......?..
	defb 000h,000h,000h,000h,000h,0f0h,0ech,0ddh,0fdh,0feh,0feh,0feh,0feh,0fch,0f0h,000h	; b20e  ................
	defb 038h,040h,094h,0a0h,0b0h,060h,040h,04fh,070h,040h,070h,0f8h,0fdh,0feh,07ch,038h	; b21e  8@...`@Op@p...|8
	defb 01ch,002h,029h,005h,00dh,006h,082h,0f2h,00eh,002h,00eh,01fh,0bfh,07fh,03eh,01ch	; b22e  ..)...........>.
	defb 007h,03fh,06bh,05fh,04fh,01fh,03fh,030h,00fh,03fh,00fh,077h,07ah,078h,038h,000h	; b23e  .?k_O.?0.?.wzx8.
	defb 0e0h,0fch,0d6h,0fah,0f2h,0f8h,07ch,00ch,0f0h,0fch,0f0h,0eeh,05eh,01eh,01ch,000h	; b24e  ......|.....^...
	defb 007h,018h,020h,040h,088h,09eh,0bfh,0e9h,0e5h,063h,07fh,040h,043h,044h,020h,01fh	; b25e  .. @.....c.@CD .
	defb 0f0h,00ch,002h,002h,009h,03dh,07fh,04bh,0d3h,063h,07fh,001h,0e1h,011h,002h,0fch	; b26e  .....=.K.c......
	defb 000h,007h,01fh,03fh,077h,061h,040h,016h,01ah,01ch,000h,03fh,03ch,03bh,01fh,000h	; b27e  ...?wa@....?<;..
	defb 000h,0f0h,0fch,0fch,0f6h,0c2h,080h,0b4h,02ch,09ch,080h,0feh,01eh,0eeh,0fch,000h	; b28e  ........,.......
	defb 000h,000h,000h,000h,000h,000h,07fh,080h,080h,07fh,000h,000h,000h,000h,000h,000h	; b29e  ................
	defb 000h,000h,000h,000h,000h,000h,0e3h,004h,01ch,0e3h,000h,000h,000h,000h,000h,000h	; b2ae  ................
	defb 000h,000h,000h,000h,000h,000h,07fh,0ffh,07fh,000h,000h,000h,000h,000h,000h,000h	; b2be  ................
	defb 000h,000h,000h,000h,000h,000h,0e3h,0fbh,0e3h,000h,000h,000h,000h,000h,000h,000h	; b2ce  ................
	defb 000h,000h,018h,024h,022h,011h,008h,004h,002h,001h,000h,000h,000h,000h,000h,000h	; b2de  ...$"...........
	defb 000h,000h,000h,000h,000h,000h,080h,040h,020h,020h,0d0h,02ch,012h,010h,008h,000h	; b2ee  .......@  .,....
	defb 000h,000h,038h,01ch,01eh,00fh,007h,003h,001h,000h,000h,000h,000h,000h,000h,000h	; b2fe  ..8.............
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0c0h,030h,01ch,00eh,00ch,000h,000h	; b30e  ..........0.....
	defb 001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,001h,000h,000h,002h,002h	; b31e  ................
	defb 080h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,080h,080h,080h,040h,040h	; b32e  .@@@@@@@@@@...@@
	defb 001h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,000h,001h,001h,003h,003h	; b33e  ................
	defb 000h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,000h,000h,000h,080h,080h	; b34e  ................
	defb 000h,000h,000h,000h,000h,000h,001h,002h,004h,004h,00bh,034h,048h,008h,010h,000h	; b35e  ...........4H...
	defb 000h,000h,018h,024h,044h,088h,010h,020h,040h,080h,000h,000h,000h,000h,000h,000h	; b36e  ...$D.. @.......
	defb 000h,000h,000h,000h,000h,000h,001h,003h,007h,003h,00ch,038h,070h,030h,000h,000h	; b37e  ...........8p0..
	defb 000h,000h,01ch,038h,078h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h,000h	; b38e  ...8x...........
	defb 000h,000h,000h,000h,000h,000h,0c7h,020h,038h,0c7h,000h,000h,000h,000h,000h,000h	; b39e  ....... 8.......
	defb 000h,000h,000h,000h,000h,000h,0feh,001h,001h,0feh,000h,000h,000h,000h,000h,000h	; b3ae  ................
	defb 000h,000h,000h,000h,000h,000h,0c7h,0dfh,0c7h,000h,000h,000h,000h,000h,000h,000h	; b3be  ................
	defb 000h,000h,000h,000h,000h,000h,0feh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h	; b3ce  ................
	defb 001h,004h,004h,008h,008h,010h,001h,013h,01bh,03eh,02eh,044h,000h,004h,04fh,0fbh	; b3de  .........>.D..O.
	defb 0c0h,020h,0d0h,0f0h,070h,038h,018h,008h,03ch,0ech,0c4h,042h,005h,024h,0b2h,0f7h	; b3ee  . ..p8..<..B.$..
	defb 000h,003h,003h,007h,007h,00fh,01eh,00ch,004h,001h,011h,03bh,03fh,03bh,030h,004h	; b3fe  ...........;?;0.
	defb 000h,0c0h,020h,000h,080h,0c0h,0e0h,0f0h,0c0h,010h,038h,0bch,0f8h,0d8h,04ch,008h	; b40e  .. .......8...L.
	defb 0c9h,004h,014h,004h,054h,068h,0bbh,0bbh,07eh,04eh,084h,000h,004h,00fh,07bh,0ffh	; b41e  ....Th..~N....{.
	defb 0b6h,058h,028h,034h,036h,01fh,008h,03ah,0eeh,0c6h,041h,004h,024h,0b2h,0f6h,0ffh	; b42e  .X(46..:..A.$...
	defb 036h,03bh,02bh,03bh,02bh,017h,044h,044h,001h,031h,03bh,03fh,03bh,030h,004h,000h	; b43e  6;+;+.DD.1;?;0..
	defb 040h,0a0h,0d0h,0c8h,0c8h,0e0h,0f4h,0c4h,010h,038h,0bch,0f8h,0d8h,04ch,008h,000h	; b44e  @........8...L..
	defb 000h,0f0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b45e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b46e  ................
	defb 0c0h,0e0h,070h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b47e  ..p0............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b48e  ................
	defb 060h,060h,060h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b49e  ````............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ae  ................
	defb 030h,070h,0e0h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4be  0p..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ce  ................
	defb 03ch,042h,0b1h,0a1h,0a1h,081h,042h,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; b4de  <B....B<........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ee  ................
	defb 000h,03ch,042h,0b1h,0a1h,042h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4fe  .<B..B<.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b50e  ................

; ----------------------------------------------------------------------
; DATOS colores: Los colores de los sprites, linea a linea
;   0xb51e..0xb65e  (320 bytes)
DATA_colores:
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; b51e  ................
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b52e  DDDDDDDDDDDDDDDD
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; b53e  ................
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b54e  DDDDDDDDDDDDDDDD
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; b55e  ................
	defb 04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah	; b56e  JJJJJJJJJJJJJJJJ
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b57e  ................
	defb 049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h	; b58e  IIIIIIIIIIIIIIII
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,006h,006h,006h,006h,006h,006h	; b59e  ................
	defb 04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04fh,04eh,04eh,04eh,04eh,04eh,04eh	; b5ae  OOOOOOOOOONNNNNN
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,006h,006h,006h,006h,006h,006h	; b5be  ................
	defb 04fh,04fh,04fh,04fh,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah,04ah	; b5ce  OOOOJJJJJJJJJJJJ
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b5de  ................
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh	; b5ee  NNNNNNNNNNNNNNNN
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b5fe  ................
	defb 046h,046h,046h,046h,046h,046h,046h,049h,049h,049h,049h,049h,049h,049h,049h,049h	; b60e  FFFFFFFIIIIIIIII
	defb 001h,001h,001h,001h,001h,001h,001h,001h,008h,008h,008h,001h,001h,001h,001h,001h	; b61e  ................
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,046h,046h,046h,046h,046h,046h,046h,046h	; b62e  NNNNNNNNFFFFFFFF
	defb 001h,001h,001h,001h,001h,001h,001h,001h,008h,008h,008h,00ah,00ah,00ah,00ah,00ah	; b63e  ................
	defb 04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,04eh,046h,046h,046h,046h,046h,046h,046h	; b64e  NNNNNNNNNFFFFFFF

; ----------------------------------------------------------------------
; DATOS colores_alma: Los del alma del ahogado
;   0xb65e..0xb67e  (32 bytes)
DATA_colores_alma:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; b65e  ................
	defb 049h,049h,049h,049h,049h,049h,049h,049h,04ch,04ch,04ch,04ch,04ch,04ch,04ch,04ch	; b66e  IIIIIIIILLLLLLLL

; ----------------------------------------------------------------------
; DATOS cielo: Las seis primeras filas: marcador, barra del aire, nubes y olas
;   0xb67e..0xb73e  (192 bytes)
DATA_cielo:
	defb 020h,099h,0deh,097h,0e1h,0fdh,09dh,093h,03dh,030h,030h,030h,030h,030h,020h,020h,020h,020h,020h,09bh,0fdh,09fh,03dh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,020h	; b67e   .......=00000     ...=........ 
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; b69e  ................................
	defb 00ch,00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,00eh,00fh,005h,005h,005h,005h,005h,00ah,00ch	; b6be  ................................
	defb 00ch,00ch,00ch,00ch,00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,010h,011h,005h,005h,00ah,00ch,00ch,00ch,00ch	; b6de  ................................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00bh,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,00ah,00ch,00ch,00ch,00ch,00ch,00ch	; b6fe  ................................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; b71e  ................................

; ----------------------------------------------------------------------
; DATOS fondo: El fondo del mar: 256 columnas de 18 casillas
;   0xb73e..0xc93e  (4608 bytes)
DATA_fondo:
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b73e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b750  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b762  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b774  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b786  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h	; b798  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h	; b7aa  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; b7bc  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h	; b7ce  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h	; b7e0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; b7f2  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; b804  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; b816  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b828  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h	; b83a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h	; b84c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h	; b85e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h	; b870  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h	; b882  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h	; b894  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h	; b8a6  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h	; b8b8  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h	; b8ca  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h	; b8dc  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b8ee  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b900  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b912  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b924  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; b936  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h	; b948  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h	; b95a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h	; b96c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h	; b97e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h	; b990  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h	; b9a2  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h	; b9b4  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; b9c6  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h	; b9d8  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; b9ea  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h	; b9fc  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; ba0e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h	; ba20  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; ba32  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h	; ba44  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; ba56  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; ba68  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; ba7a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; ba8c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h	; ba9e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; bab0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; bac2  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; bad4  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; bae6  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h	; baf8  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bb0a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bb1c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bb2e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bb40  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bb52  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,001h	; bb64  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,001h	; bb76  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,001h	; bb88  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,001h	; bb9a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h	; bbac  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h	; bbbe  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,006h,008h,004h,000h,001h,001h,001h,001h,001h,001h,001h	; bbd0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; bbe2  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bbf4  ..................
	defb 004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc06  ..................
	defb 004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc18  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc2a  ..................
	defb 004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc3c  ..................
	defb 004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc4e  ..................
	defb 004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc60  ..................
	defb 004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc72  ..................
	defb 004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc84  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bc96  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bca8  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bcba  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bccc  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bcde  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h	; bcf0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bd02  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h	; bd14  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; bd26  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; bd38  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,002h,004h,004h,004h,004h,004h,004h,000h,001h	; bd4a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bd5c  ..................
	defb 004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bd6e  ..................
	defb 004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bd80  ..................
	defb 004h,004h,004h,006h,008h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bd92  ..................
	defb 004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bda4  ..................
	defb 004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bdb6  ..................
	defb 004h,004h,004h,004h,006h,008h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bdc8  ..................
	defb 004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bdda  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; bdec  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,002h,004h,004h,004h,004h,004h,004h,000h,001h	; bdfe  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; be10  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; be22  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; be34  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h	; be46  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h	; be58  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,000h,001h	; be6a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h	; be7c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h	; be8e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,004h,004h,004h,000h,001h,001h	; bea0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,006h,008h,004h,007h,009h,000h,001h,001h,001h,001h,001h	; beb2  ..................
	defb 004h,004h,004h,004h,006h,008h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; bec4  ..................
	defb 004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bed6  ..................
	defb 004h,004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bee8  ..................
	defb 004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; befa  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf0c  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf1e  ..................
	defb 004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf30  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; bf42  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; bf54  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h	; bf66  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h	; bf78  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h	; bf8a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h	; bf9c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bfae  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; bfc0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h	; bfd2  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; bfe4  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; bff6  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; c008  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; c01a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; c02c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; c03e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; c050  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,000h,001h	; c062  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c074  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,000h,001h	; c086  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c098  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,000h,001h	; c0aa  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c0bc  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c0ce  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c0e0  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c0f2  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c104  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c116  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c128  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c13a  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c14c  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c15e  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c170  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c182  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c194  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c1a6  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c1b8  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c1ca  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c1dc  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c1ee  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c200  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c212  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c224  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c236  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c248  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c25a  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c26c  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c27e  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c290  ..................
	defb 004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c2a2  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c2b4  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c2c6  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c2d8  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c2ea  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c2fc  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c30e  ..................
	defb 004h,004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c320  ..................
	defb 004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c332  ..................
	defb 004h,004h,006h,008h,000h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c344  ..................
	defb 004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,000h,001h	; c356  ..................
	defb 004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,000h,001h	; c368  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,000h,001h	; c37a  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c38c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c39e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c3b0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c3c2  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c3d4  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c3e6  ..................
	defb 004h,004h,004h,004h,004h,004h,006h,008h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c3f8  ..................
	defb 004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c40a  ..................
	defb 004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c41c  ..................
	defb 004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c42e  ..................
	defb 004h,006h,008h,004h,000h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c440  ..................
	defb 004h,007h,009h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c452  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c464  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c476  ..................
	defb 004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c488  ..................
	defb 004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,000h,001h	; c49a  ..................
	defb 004h,004h,000h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c4ac  ..................
	defb 004h,004h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c4be  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c4d0  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c4e2  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c4f4  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c506  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c518  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c52a  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c53c  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c54e  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c560  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c572  ..................
	defb 004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c584  ..................
	defb 004h,004h,000h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c596  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c5a8  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c5ba  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,000h,001h	; c5cc  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,002h,004h,004h,004h,004h,000h,001h	; c5de  ..................
	defb 004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,002h,004h,004h,004h,004h,000h,001h	; c5f0  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,002h,004h,004h,004h,004h,000h,001h	; c602  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,002h,004h,004h,004h,004h,004h,000h,001h	; c614  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c626  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c638  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h	; c64a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; c65c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h	; c66e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,008h,004h,000h,001h,001h,001h,001h,001h	; c680  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,007h,009h,000h,001h,001h,001h,001h,001h,001h	; c692  ..................
	defb 004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c6a4  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c6b6  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c6c8  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c6da  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c6ec  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; c6fe  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h	; c710  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h	; c722  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h	; c734  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; c746  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c758  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c76a  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c77c  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c78e  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c7a0  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c7b2  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c7c4  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c7d6  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c7e8  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c7fa  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c80c  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; c81e  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h	; c830  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c842  ..................
	defb 004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c854  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c866  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c878  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c88a  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c89c  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c8ae  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c8c0  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c8d2  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c8e4  ..................
	defb 004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c8f6  ..................
	defb 004h,004h,004h,004h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; c908  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h,001h	; c91a  ..................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,000h,001h,001h,001h,001h	; c92c  ..................

; ----------------------------------------------------------------------
; DATOS explosion_dibujos: Los ocho dibujos de la explosion, de 32 x 32
;   0xc93e..0xcd3e  (1024 bytes)
DATA_explosion_dibujos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c93e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c94e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c95e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c96e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,004h,004h,008h	; c97e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,0d0h,0f0h	; c98e  ............. ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h	; c99e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,000h	; c9ae  .............. .
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,004h,004h,008h,008h,010h,001h,013h	; c9fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,0d0h,0f0h,070h,038h,018h,008h	; ca0e  ......... ..p8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,007h,00fh,01eh,00ch	; ca1e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,000h,080h,0c0h,0e0h,0f0h	; ca2e  .......... .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca3e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca4e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca5e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca6e  ................
	defb 000h,000h,000h,000h,001h,004h,004h,008h,008h,010h,001h,013h,01bh,03eh,02eh,044h	; ca7e  .............>.D
	defb 000h,000h,000h,000h,0c0h,020h,0d0h,0f0h,070h,038h,018h,008h,03ch,0ech,0c4h,042h	; ca8e  ..... ..p8..<..B
	defb 000h,000h,000h,000h,000h,003h,003h,007h,007h,00fh,01eh,00ch,004h,001h,011h,03bh	; ca9e  ...............;
	defb 000h,000h,000h,000h,000h,0c0h,020h,000h,080h,0c0h,0e0h,0f0h,0c0h,010h,038h,0bch	; caae  ...... .......8.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cabe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cace  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cade  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; caee  ................
	defb 001h,004h,004h,008h,008h,010h,001h,013h,01bh,03eh,02eh,044h,000h,004h,04fh,0fbh	; cafe  .........>.D..O.
	defb 0c0h,020h,0d0h,0f0h,070h,038h,018h,008h,03ch,0ech,0c4h,042h,005h,024h,0b2h,0f7h	; cb0e  . ..p8..<..B.$..
	defb 000h,003h,003h,007h,007h,00fh,01eh,00ch,004h,001h,011h,03bh,03fh,03bh,030h,004h	; cb1e  ...........;?;0.
	defb 000h,0c0h,020h,000h,080h,0c0h,0e0h,0f0h,0c0h,010h,038h,0bch,0f8h,0d8h,04ch,008h	; cb2e  .. .......8...L.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,004h,004h,008h	; cb3e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,0d0h,0f0h	; cb4e  ............. ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h	; cb5e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,000h	; cb6e  .............. .
	defb 008h,010h,001h,013h,01bh,03eh,02eh,044h,000h,004h,04fh,0fbh,0c9h,004h,014h,004h	; cb7e  .....>.D..O.....
	defb 070h,038h,018h,008h,03ch,0ech,0c4h,042h,005h,024h,0b2h,0f7h,0b6h,058h,028h,034h	; cb8e  p8..<..B.$...X(4
	defb 007h,00fh,01eh,00ch,004h,001h,011h,03bh,03fh,03bh,030h,004h,036h,03bh,02bh,03bh	; cb9e  .......;?;0.6;+;
	defb 080h,0c0h,0e0h,0f0h,0c0h,010h,038h,0bch,0f8h,0d8h,04ch,008h,040h,0a0h,0d0h,0c8h	; cbae  ......8...L.@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,004h,004h,008h,008h,010h,001h,013h	; cbbe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,0d0h,0f0h,070h,038h,018h,008h	; cbce  ......... ..p8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,007h,007h,00fh,01eh,00ch	; cbde  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,020h,000h,080h,0c0h,0e0h,0f0h	; cbee  .......... .....
	defb 01bh,03eh,02eh,044h,000h,004h,04fh,0fbh,0c9h,004h,014h,004h,054h,068h,0bbh,0bbh	; cbfe  .>.D..O.....Th..
	defb 03ch,0ech,0c4h,042h,005h,024h,0b2h,0f7h,0b6h,058h,028h,034h,036h,01fh,008h,03ah	; cc0e  <..B.$...X(46..:
	defb 004h,001h,011h,03bh,03fh,03bh,030h,004h,036h,03bh,02bh,03bh,02bh,017h,044h,044h	; cc1e  ...;?;0.6;+;+.DD
	defb 0c0h,010h,038h,0bch,0f8h,0d8h,04ch,008h,040h,0a0h,0d0h,0c8h,0c8h,0e0h,0f4h,0c4h	; cc2e  ..8...L.@.......
	defb 000h,000h,000h,000h,001h,004h,004h,008h,008h,010h,001h,013h,01bh,03eh,02eh,044h	; cc3e  .............>.D
	defb 000h,000h,000h,000h,0c0h,020h,0d0h,0f0h,070h,038h,018h,008h,03ch,0ech,0c4h,042h	; cc4e  ..... ..p8..<..B
	defb 000h,000h,000h,000h,000h,003h,003h,007h,007h,00fh,01eh,00ch,004h,001h,011h,03bh	; cc5e  ...............;
	defb 000h,000h,000h,000h,000h,0c0h,020h,000h,080h,0c0h,0e0h,0f0h,0c0h,010h,038h,0bch	; cc6e  ...... .......8.
	defb 000h,004h,04fh,0fbh,0c9h,004h,014h,004h,054h,068h,0bbh,0bbh,07eh,04eh,084h,000h	; cc7e  ..O.....Th..~N..
	defb 005h,024h,0b2h,0f7h,0b6h,058h,028h,034h,036h,01fh,008h,03ah,0eeh,0c6h,041h,004h	; cc8e  .$...X(46..:..A.
	defb 03fh,03bh,030h,004h,036h,03bh,02bh,03bh,02bh,017h,044h,044h,001h,031h,03bh,03fh	; cc9e  ?;0.6;+;+.DD.1;?
	defb 0f8h,0d8h,04ch,008h,040h,0a0h,0d0h,0c8h,0c8h,0e0h,0f4h,0c4h,010h,038h,0bch,0f8h	; ccae  ..L.@........8..
	defb 001h,004h,004h,008h,008h,010h,001h,013h,01bh,03eh,02eh,044h,000h,004h,04fh,0fbh	; ccbe  .........>.D..O.
	defb 0c0h,020h,0d0h,0f0h,070h,038h,018h,008h,03ch,0ech,0c4h,042h,005h,024h,0b2h,0f7h	; ccce  . ..p8..<..B.$..
	defb 000h,003h,003h,007h,007h,00fh,01eh,00ch,004h,001h,011h,03bh,03fh,03bh,030h,004h	; ccde  ...........;?;0.
	defb 000h,0c0h,020h,000h,080h,0c0h,0e0h,0f0h,0c0h,010h,038h,0bch,0f8h,0d8h,04ch,008h	; ccee  .. .......8...L.
	defb 0c9h,004h,014h,004h,054h,068h,0bbh,0bbh,07eh,04eh,084h,000h,000h,040h,040h,080h	; ccfe  ....Th..~N...@@.
	defb 0b6h,058h,028h,034h,036h,01fh,008h,03ah,0eeh,0c6h,041h,004h,024h,022h,000h,000h	; cd0e  .X(46..:..A.$"..
	defb 036h,03bh,02bh,03bh,02bh,017h,044h,044h,001h,031h,03bh,03fh,03fh,03fh,03fh,07fh	; cd1e  6;+;+.DD.1;????.
	defb 040h,0a0h,0d0h,0c8h,0c8h,0e0h,0f4h,0c4h,010h,038h,0bch,0f8h,0d8h,0dch,0feh,0ffh	; cd2e  @........8......

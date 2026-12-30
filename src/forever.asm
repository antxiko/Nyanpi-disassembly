; ==========================================================================
; Nyanpi - SUMFE.BIN: Sum the Forever (se ejecuta en 0x9800)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09800


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
la310h:	equ 0x0a310

; ======================================================================
; CODIGO 0x9800..0xa354  (2900 bytes)
; ======================================================================


mira_shift_e:		; USR: ¿SHIFT?
	jp mira_shift		;9800   ; mira_shift: D400: 0xFF si se aprieta SHIFT
prepara_e:		; USR1: los dibujos y la pantalla
	jp prepara		;9803   ; prepara: Reparte los dibujos por los tres tercios de SCREEN 4
juega_e:		; USR2: la partida
	jp juega		;9806   ; juega: Marcador, puntos a cero, cinco vidas y a empezar
prepara:		; Reparte los dibujos por los tres tercios de SCREEN 4
	push bc			;9809
	push de			;980a
	push hl			;980b
	ld a,(00006h)		;980c   ; los puertos del VDP, donde los dice la BIOS
	ld (0d684h),a		;980f   ; 0xD684 el puerto de leer datos del VDP
	inc a			;9812
	ld (0d685h),a		;9813   ; 0xD685 el puerto de leer el estado del VDP
	ld a,(00007h)		;9816   ; 0x0007 el puerto de escribir en el VDP, escrito en la BIOS
	ld (0d681h),a		;9819   ; 0xD681 el puerto de datos del VDP
	inc a			;981c
	ld (0d682h),a		;981d   ; 0xD682 el puerto de ordenes del VDP
	inc a			;9820
	ld (0d683h),a		;9821   ; sin chasquido de teclas
	xor a			;9824
	ld (0f3dbh),a		;9825   ; 0xF3DB el chasquido de las teclas
	call apaga		;9828   ; apaga: Y apagada
	xor a			;982b   ; todos los dibujos salen de la pagina de 8000h
	ld hl,08000h		;982c
	ld de,0d000h		;982f   ; 0xD000 un sitio de paso
	ld bc,00400h		;9832   ; 1 KB de cada vez
	call de_la_vram		;9835   ; de_la_vram: BC bytes de la VRAM a DE
	xor a			;9838   ; en los primeros 64 KB de la VRAM
	ld hl,0d000h		;9839   ; 0xD000 un sitio de paso
	ld de,00000h		;983c   ; al primer tercio
	call a_la_vram		;983f   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;9842   ; en los primeros 64 KB de la VRAM
	ld de,00800h		;9843   ; al segundo
	call a_la_vram		;9846   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;9849   ; en los primeros 64 KB de la VRAM
	ld de,01000h		;984a   ; al tercero
	call a_la_vram		;984d   ; primero los dibujos y despues los colores
	xor a			;9850   ; en los primeros 64 KB de la VRAM
	ld hl,08400h		;9851   ; el segundo KB de dibujos
	ld de,0d000h		;9854   ; 0xD000 un sitio de paso
	ld bc,00400h		;9857
	call de_la_vram		;985a   ; de_la_vram: BC bytes de la VRAM a DE
	xor a			;985d   ; en los primeros 64 KB de la VRAM
	ld hl,0d000h		;985e   ; 0xD000 un sitio de paso
	ld de,00400h		;9861
	call a_la_vram		;9864   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;9867   ; en los primeros 64 KB de la VRAM
	ld de,00c00h		;9868
	call a_la_vram		;986b   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;986e   ; en los primeros 64 KB de la VRAM
	ld de,01400h		;986f
	call a_la_vram		;9872   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;9875   ; en los primeros 64 KB de la VRAM
	ld hl,08800h		;9876   ; los colores
	ld de,0d000h		;9879   ; 0xD000 un sitio de paso
	ld bc,00400h		;987c
	call de_la_vram		;987f   ; de_la_vram: BC bytes de la VRAM a DE
	xor a			;9882   ; en los primeros 64 KB de la VRAM
	ld hl,0d000h		;9883   ; 0xD000 un sitio de paso
	ld de,02000h		;9886
	call a_la_vram		;9889   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;988c   ; en los primeros 64 KB de la VRAM
	ld de,02800h		;988d
	call a_la_vram		;9890   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;9893   ; en los primeros 64 KB de la VRAM
	ld de,03000h		;9894
	call a_la_vram		;9897   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;989a   ; en los primeros 64 KB de la VRAM
	ld hl,08c00h		;989b   ; el segundo KB de colores
	ld de,0d000h		;989e   ; 0xD000 un sitio de paso
	ld bc,00400h		;98a1
	call de_la_vram		;98a4   ; de_la_vram: BC bytes de la VRAM a DE
	xor a			;98a7   ; en los primeros 64 KB de la VRAM
	ld hl,0d000h		;98a8   ; 0xD000 un sitio de paso
	ld de,02400h		;98ab
	call a_la_vram		;98ae   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;98b1   ; en los primeros 64 KB de la VRAM
	ld de,02c00h		;98b2
	call a_la_vram		;98b5   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;98b8   ; las casillas, a cero
	ld de,03400h		;98b9
	call a_la_vram		;98bc   ; a_la_vram: BC bytes de HL a la VRAM
	xor a			;98bf   ; en los primeros 64 KB de la VRAM
	ld hl,01800h		;98c0   ; las 768 casillas
	ld bc,00300h		;98c3
	ld d,020h		;98c6
	call llena_vram		;98c8   ; llena_vram: BC bytes iguales a la VRAM
	xor a			;98cb
	ld d,001h		;98cc   ; el color 1
	ld e,000h		;98ce
	ld b,00eh		;98d0   ; 14 colores
prepara_colores:		; Los colores 1 a 14, a negro
	call pon_color		;98d2   ; pon_color: Un color: D el numero, A y E lo que vale
	inc d			;98d5
	djnz prepara_colores		;98d6   ; prepara_colores: Los colores 1 a 14, a negro
	ld a,077h		;98d8
	ld e,007h		;98da   ; y el 7 de verde
	call pon_color		;98dc   ; el color 7, blanco: el del marcador
	call enciende		;98df   ; enciende: La pantalla, encendida
	pop hl			;98e2
	pop de			;98e3
	pop bc			;98e4
	ret			;98e5
juega:		; Marcador, puntos a cero, cinco vidas y a empezar
	push bc			;98e6
	push de			;98e7
	push hl			;98e8
	xor a			;98e9   ; el marcador, arriba del todo
	ld hl,0a417h		;98ea   ; 0xA417 Las cuatro filas de arriba, con SCORE, STAGE y SUM
	ld de,01800h		;98ed   ; el marcador: SCORE, STAGE y SUM, con el nombre del escenario
	ld bc,00080h		;98f0   ; cuatro filas
	call a_la_vram		;98f3   ; a_la_vram: BC bytes de HL a la VRAM
	ld hl,00000h		;98f6   ; ningun punto
	ld (0d6ech),hl		;98f9   ; 0xD6EC la puntuacion
	ld a,005h		;98fc
	ld (0d6a9h),a		;98fe   ; cinco vidas
	xor a			;9901
	ld (0d6b0h),a		;9902   ; 0xD6B0 el dibujo del jugador
	ld (0d6b1h),a		;9905   ; 0xD6B1 la cuenta del dibujo
	ld a,005h		;9908   ; el decorado, dentro de cinco cuadros
	ld (0d6aah),a		;990a   ; 0xD6AA los cuadros que faltan para mover el decorado
	xor a			;990d
	ld (0d6a8h),a		;990e   ; el primer escenario
	call empieza_escenario		;9911   ; empieza_escenario: Los dibujos, el decorado, los colores, la musica y los enemigos del escenario
	call bucle		;9914   ; bucle: Un cuadro de la partida
	pop hl			;9917
	pop de			;9918
	pop bc			;9919
	ret			;991a
aparece:		; Los colores suben de cero al suyo
	push bc			;991b
	push de			;991c
	push hl			;991d
	push iy		;991e
	ld b,01ch		;9920   ; 28 bytes: dos por color
	ld hl,0d686h		;9922   ; 0xD686 los 14 colores que se ven
aparece_cero:		; Los 14 colores, a cero
	ld (hl),000h		;9925
	inc hl			;9927
	djnz aparece_cero		;9928   ; aparece_cero: Los 14 colores, a cero
	push ix		;992a
	ld hl,0d000h		;992c   ; 0xD000 un sitio de paso
	ld b,01ch		;992f
aparece_faltan:		; Cuanto tiene que esperar cada componente para llegar a la vez
	ld a,(ix+000h)		;9931   ; el rojo
	rrca			;9934   ; los bits 4 a 6
	rrca			;9935
	rrca			;9936
	rrca			;9937
	and 007h		;9938
	ld c,a			;993a
	ld a,007h		;993b   ; lo que tarda en empezar
	sub c			;993d   ; 7 menos lo que vale
	ld (hl),a			;993e
	inc hl			;993f
	ld a,(ix+000h)		;9940   ; el color: rojo y azul
	and 007h		;9943   ; el azul
	ld c,a			;9945
	ld a,007h		;9946
	sub c			;9948
	ld (hl),a			;9949
	inc hl			;994a
	ld a,(ix+001h)		;994b   ; el color: verde
	and 007h		;994e
	ld c,a			;9950   ; el verde
	ld a,007h		;9951
	sub c			;9953
	ld (hl),a			;9954
	inc hl			;9955
	inc ix		;9956
	inc ix		;9958
	dec b			;995a   ; los 14
	jp nz,aparece_faltan		;995b   ; aparece_faltan: Cuanto tiene que esperar cada componente para llegar a la vez
	pop ix		;995e
	ld d,007h		;9960
aparece_paso:		; Siete pasos
	ld hl,0d686h		;9962   ; 0xD686 los 14 colores que se ven
	ld iy,0d000h		;9965   ; 0xD000 un sitio de paso
	ld b,00eh		;9969
aparece_paso_996B:
	ld a,(iy+000h)		;996b   ; los pasos que faltan para que empiece a subir
	or a			;996e
	jr z,aparece_paso_9978		;996f   ; ¿aun espera?
	dec a			;9971   ; aun no
	ld (iy+000h),a		;9972   ; los pasos que faltan para que empiece a subir
	jp aparece_paso_997C		;9975
aparece_paso_9978:
	ld a,(hl)			;9978
	add a,010h		;9979   ; un punto mas de rojo
	ld (hl),a			;997b
aparece_paso_997C:
	inc iy		;997c
	ld a,(iy+000h)		;997e   ; los pasos que faltan para que empiece a subir
	or a			;9981
	jr z,aparece_paso_998B		;9982
	dec a			;9984
	ld (iy+000h),a		;9985   ; los pasos que faltan para que empiece a subir
	jp aparece_paso_998E		;9988
aparece_paso_998B:
	ld a,(hl)			;998b
	inc a			;998c   ; de azul
	ld (hl),a			;998d
aparece_paso_998E:
	inc iy		;998e
	inc hl			;9990
	ld a,(iy+000h)		;9991   ; los pasos que faltan para que empiece a subir
	or a			;9994
	jr z,aparece_paso_999E		;9995
	dec a			;9997
	ld (iy+000h),a		;9998   ; los pasos que faltan para que empiece a subir
	jp aparece_paso_99A1		;999b
aparece_paso_999E:
	ld a,(hl)			;999e
	inc a			;999f   ; de verde
	ld (hl),a			;99a0
aparece_paso_99A1:
	inc iy		;99a1
	inc hl			;99a3
	dec b			;99a4
	jp nz,aparece_paso_996B		;99a5
	halt			;99a8   ; seis cuadros por paso
	halt			;99a9   ; hasta el cuadro siguiente
	halt			;99aa   ; hasta el cuadro siguiente
	halt			;99ab   ; hasta el cuadro siguiente
	halt			;99ac   ; hasta el cuadro siguiente
	halt			;99ad   ; hasta el cuadro siguiente
	call pon_colores		;99ae   ; pon_colores: Los colores, al VDP
	dec d			;99b1   ; siete pasos
	jp nz,aparece_paso		;99b2   ; aparece_paso: Siete pasos
	pop iy		;99b5
	pop hl			;99b7
	pop de			;99b8
	pop bc			;99b9
	ret			;99ba
desaparece:		; Los colores bajan hasta cero
	push bc			;99bb
	push de			;99bc
	push hl			;99bd
	ld d,007h		;99be
desaparece_99C0:
	ld hl,0d686h		;99c0   ; 0xD686 los 14 colores que se ven
	ld b,00eh		;99c3
desaparece_99C5:
	ld a,(hl)			;99c5
	and 0f0h		;99c6   ; ¿queda rojo?
	jr z,desaparece_99CE		;99c8
	ld a,(hl)			;99ca
	sub 010h		;99cb   ; un punto menos de rojo
	ld (hl),a			;99cd
desaparece_99CE:
	ld a,(hl)			;99ce
	and 00fh		;99cf   ; ¿azul?
	jr z,desaparece_99D6		;99d1
	ld a,(hl)			;99d3
	dec a			;99d4   ; uno menos de azul
	ld (hl),a			;99d5
desaparece_99D6:
	inc hl			;99d6
	ld a,(hl)			;99d7
	or a			;99d8
	jr z,desaparece_99DE		;99d9   ; ¿verde?
	ld a,(hl)			;99db
	dec a			;99dc   ; uno menos de verde
	ld (hl),a			;99dd
desaparece_99DE:
	inc hl			;99de
	dec b			;99df
	jp nz,desaparece_99C5		;99e0
	halt			;99e3   ; hasta el cuadro siguiente
	halt			;99e4   ; hasta el cuadro siguiente
	halt			;99e5   ; hasta el cuadro siguiente
	halt			;99e6   ; hasta el cuadro siguiente
	halt			;99e7   ; hasta el cuadro siguiente
	halt			;99e8   ; hasta el cuadro siguiente
	call pon_colores		;99e9   ; seis cuadros por paso
	dec d			;99ec
	jp nz,desaparece_99C0		;99ed
	pop hl			;99f0
	pop de			;99f1
	pop bc			;99f2
	ret			;99f3
pon_colores:		; Los colores, al VDP
	push bc			;99f4
	push hl			;99f5
	ld b,001h		;99f6
	ld c,090h		;99f8   ; R#16: desde el color 1
	call pon_registro		;99fa   ; pon_registro: El registro C del VDP
	ld hl,0d686h		;99fd   ; 0xD686 los 14 colores que se ven
	ld b,01ch		;9a00   ; 28 bytes
	ld a,(0d683h)		;9a02   ; 0xD683 el puerto de los colores
	ld c,a			;9a05
	otir		;9a06
	pop hl			;9a08
	pop bc			;9a09
	ret			;9a0a
mira_shift:		; D400: 0xFF si se aprieta SHIFT
	push af			;9a0b
	push bc			;9a0c
	push hl			;9a0d
	ld hl,0d400h		;9a0e   ; 0xD400 si se aprieta SHIFT, para el BASIC
	ld (hl),000h		;9a11   ; suelta
	ld a,006h		;9a13   ; la fila 6
	call fila_teclado		;9a15   ; fila_teclado: La fila A del teclado
	and 001h		;9a18   ; bit 0: SHIFT
	jr nz,mira_shift_9A1E		;9a1a
	ld (hl),0ffh		;9a1c   ; apretada
mira_shift_9A1E:
	pop hl			;9a1e
	pop bc			;9a1f
	pop af			;9a20
	ret			;9a21
lee_direccion:		; Los cursores o el mando
	push bc			;9a22
	push de			;9a23
	push hl			;9a24
	xor a			;9a25
	call direccion		;9a26   ; primero el teclado
	ld b,a			;9a29
	push bc			;9a2a
	ld a,001h		;9a2b
	call direccion		;9a2d   ; direccion: Hacia donde se aprieta: A = 0, el teclado
	pop bc			;9a30   ; y si no, el mando 1
	ld c,a			;9a31
	ld a,b			;9a32
	or a			;9a33
	jr nz,lee_direccion_9A37		;9a34
	ld a,c			;9a36
lee_direccion_9A37:
	ld (0d6abh),a		;9a37   ; 0xD6AB hacia donde se aprieta
	pop hl			;9a3a
	pop de			;9a3b
	pop bc			;9a3c
	ret			;9a3d
lee_gatillo:		; Un disparo por cada vez que se aprieta
	push bc			;9a3e
	push de			;9a3f
	push hl			;9a40
	xor a			;9a41   ; primero la barra
	call boton		;9a42   ; boton: El gatillo A: 0, la barra; los demas, un mando
	ld d,a			;9a45
	ld a,001h		;9a46   ; y si no, el boton del mando 1
	call boton		;9a48   ; boton: El gatillo A: 0, la barra; los demas, un mando
	ld e,a			;9a4b
	ld a,d			;9a4c
	or a			;9a4d
	jr nz,lee_gatillo_9A51		;9a4e   ; lo mismo con los botones
	ld a,e			;9a50
lee_gatillo_9A51:
	or a			;9a51
	jr z,gatillo_suelto		;9a52   ; gatillo_suelto: Suelto
	ld d,0ffh		;9a54   ; ¿estaba ya apretado?
	ld a,(0d6adh)		;9a56   ; 0xD6AD si el gatillo ya estaba apretado
	or a			;9a59
	jr z,lee_gatillo_9A5E		;9a5a
	ld d,000h		;9a5c
lee_gatillo_9A5E:
	ld a,d			;9a5e
	ld (0d6ach),a		;9a5f   ; 0xD6AC si toca disparar
	ld a,0ffh		;9a62   ; hasta que se suelte
	ld (0d6adh),a		;9a64   ; 0xD6AD si el gatillo ya estaba apretado
	pop hl			;9a67
	pop de			;9a68
	pop bc			;9a69
	ret			;9a6a
gatillo_suelto:		; Suelto
	xor a			;9a6b
	ld (0d6ach),a		;9a6c   ; 0xD6AC si toca disparar
	ld (0d6adh),a		;9a6f   ; 0xD6AD si el gatillo ya estaba apretado
	pop hl			;9a72
	pop de			;9a73
	pop bc			;9a74
	ret			;9a75
pon_letra:		; La letra A en la fila D y la columna E
	push bc			;9a76
	push de			;9a77
	push hl			;9a78
	push af			;9a79
	ld h,000h		;9a7a
	ld l,d			;9a7c   ; 32 casillas por fila
	add hl,hl			;9a7d
	add hl,hl			;9a7e
	add hl,hl			;9a7f
	add hl,hl			;9a80
	add hl,hl			;9a81
	ld d,000h		;9a82
	add hl,de			;9a84
	ld de,01800h		;9a85
	add hl,de			;9a88
	xor a			;9a89   ; donde empieza la pantalla
	call vram_escribe		;9a8a   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld a,(0d681h)		;9a8d   ; 0xD681 el puerto de datos del VDP
	ld c,a			;9a90
	pop af			;9a91
	out (c),a		;9a92
	pop hl			;9a94
	pop de			;9a95
	pop bc			;9a96
	ret			;9a97
quita_sprites:		; Los 32, fuera de la pantalla
	ld hl,0d6eeh		;9a98   ; 0xD6EE los 32 sprites: Y, X, dibujo y color
	ld b,020h		;9a9b   ; 32 sprites
quita_sprites_9A9D:
	ld (hl),0d3h		;9a9d   ; 211: debajo de todo
	inc hl			;9a9f
	ld (hl),000h		;9aa0   ; y a la izquierda
	inc hl			;9aa2
	ld (hl),000h		;9aa3
	inc hl			;9aa5
	ld (hl),000h		;9aa6
	inc hl			;9aa8
	djnz quita_sprites_9A9D		;9aa9
	ld hl,0d6eeh		;9aab   ; 0xD6EE los 32 sprites: Y, X, dibujo y color
	ld de,01e00h		;9aae
	ld bc,00080h		;9ab1   ; los 128 bytes
	xor a			;9ab4   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;9ab5   ; a_la_vram: BC bytes de HL a la VRAM
	ret			;9ab8
bucle:		; Un cuadro de la partida
	call jugador		;9ab9   ; jugador: El dibujo y el movimiento del jugador
	call dispara		;9abc   ; dispara: Un disparo, si hay sitio
	call mueve_disparos		;9abf   ; mueve_disparos: Los disparos, ocho puntos por cuadro
	call enemigos		;9ac2   ; enemigos: Mueve los enemigos y mira si chocan
	call pinta_explosiones		;9ac5   ; pinta_explosiones: Las dos explosiones
	call mueve_decorado		;9ac8   ; mueve_decorado: El decorado corre una casilla cada cinco cuadros
	call avance		;9acb   ; avance: Lo que se lleva andado: la figurita de arriba
	call mira_trampa		;9ace   ; mira_trampa: CTRL, S, U y M a la vez: escenario acabado
	halt			;9ad1   ; hasta el cuadro siguiente
	call manda_sprites		;9ad2   ; manda_sprites: Los sprites, a la VRAM
	call manda_decorado		;9ad5   ; manda_decorado: El decorado, a la pantalla
	call pinta_puntos		;9ad8   ; pinta_puntos: Los puntos, en cinco cifras
	ld a,(0d6b2h)		;9adb   ; 0xD6B2 si le han dado
	or a			;9ade   ; le han dado
	jp nz,tocado		;9adf   ; tocado: Le han dado: cae hasta salirse por abajo
	ld a,(0d76eh)		;9ae2   ; 0xD76E si se ha acabado el escenario
	or a			;9ae5
	jp z,bucle		;9ae6   ; bucle: Un cuadro de la partida
	call quita_sprites		;9ae9   ; quita_sprites: Los 32, fuera de la pantalla
	call desaparece		;9aec   ; la musica se va apagando
	call 0dd06h		;9aef
	ld b,000h		;9af2   ; 256 cuadros
bucle_9AF4:
	halt			;9af4   ; hasta el cuadro siguiente
	djnz bucle_9AF4		;9af5
	call 0dd03h		;9af7
	ld a,(0d6a8h)		;9afa   ; 0xD6A8 por que escenario se va
	inc a			;9afd
	ld (0d6a8h),a		;9afe   ; ¿era el ultimo?
	cp 006h		;9b01
	ret z			;9b03
	call empieza_escenario		;9b04   ; empieza_escenario: Los dibujos, el decorado, los colores, la musica y los enemigos del escenario
	jp bucle		;9b07   ; bucle: Un cuadro de la partida
tocado:		; Le han dado: cae hasta salirse por abajo
	ld c,000h		;9b0a
tocado_9B0C:
	push bc			;9b0c
	ld a,00ch		;9b0d   ; el ruido de caer
	call 0dd09h		;9b0f
	pop bc			;9b12
	inc c			;9b13
	ld a,c			;9b14
	cp 011h		;9b15   ; no pasa de 16
	jr c,tocado_9B1B		;9b17   ; cada vez mas deprisa, hasta 16 puntos
	ld c,010h		;9b19
tocado_9B1B:
	ld de,(0d6aeh)		;9b1b   ; 0xD6AE la X del jugador
	ld a,d			;9b1f
	add a,c			;9b20
	ld d,a			;9b21
	ld (0d6aeh),de		;9b22   ; 0xD6AE la X del jugador
	cp 0d3h		;9b26   ; D3h: fuera de la pantalla
	jp nc,pierde_vida		;9b28   ; ¿ya se ha salido?
	push bc			;9b2b
	call pinta_jugador		;9b2c   ; pinta_jugador: Los seis sprites del jugador
	pop bc			;9b2f
	ld b,004h		;9b30   ; cuatro cuadros por paso
tocado_9B32:
	halt			;9b32   ; hasta el cuadro siguiente
	djnz tocado_9B32		;9b33
	push bc			;9b35
	call manda_sprites		;9b36   ; manda_sprites: Los sprites, a la VRAM
	pop bc			;9b39
	jp tocado_9B0C		;9b3a
pierde_vida:		; Una vida menos
	call quita_sprites		;9b3d   ; quita_sprites: Los 32, fuera de la pantalla
	ld a,(0d6a9h)		;9b40   ; 0xD6A9 las vidas
	dec a			;9b43
	ld (0d6a9h),a		;9b44   ; 0xD6A9 las vidas
	push af			;9b47
	add a,030h		;9b48   ; lo escribe en el marcador
	ld de,0021dh		;9b4a   ; en la fila 2, columna 29
	call pon_letra		;9b4d   ; pon_letra: La letra A en la fila D y la columna E
	pop af			;9b50
	jp z,se_acabo		;9b51   ; se_acabo: Sin vidas: GAME OVER
	call salen_enemigos		;9b54   ; enemigos nuevos
	jp bucle		;9b57   ; bucle: Un cuadro de la partida
se_acabo:		; Sin vidas: GAME OVER
	call desaparece		;9b5a   ; desaparece: Los colores bajan hasta cero
	call 0dd06h		;9b5d
	ld b,064h		;9b60   ; cien cuadros
se_acabo_9B62:
	halt			;9b62   ; cien cuadros
	djnz se_acabo_9B62		;9b63
	call 0dd03h		;9b65
	ld hl,01880h		;9b68   ; borra la pantalla
	ld bc,00280h		;9b6b   ; 20 filas
	ld d,020h		;9b6e
	xor a			;9b70   ; en los primeros 64 KB de la VRAM
	call llena_vram		;9b71   ; llena_vram: BC bytes iguales a la VRAM
	ld hl,0a533h		;9b74   ; "GAME OVER"
	ld de,01980h		;9b77   ; en medio de la pantalla
	ld bc,00015h		;9b7a
	xor a			;9b7d   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;9b7e   ; a_la_vram: BC bytes de HL a la VRAM
	ld hl,0a548h		;9b81   ; "CONTINUE なし": no hay
	ld de,019c0h		;9b84   ; "CONTINUE"
	ld bc,00016h		;9b87   ; 22 letras
	xor a			;9b8a   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;9b8b   ; a_la_vram: BC bytes de HL a la VRAM
	ld a,017h		;9b8e   ; el 23
	call 0dd09h		;9b90   ; el ruido del final
	ld b,000h		;9b93   ; y otros 256 cuadros
se_acabo_9B95:
	halt			;9b95   ; hasta el cuadro siguiente
	djnz se_acabo_9B95		;9b96
	ret			;9b98
pinta_puntos:		; Los puntos, en cinco cifras
	ld de,(0d6ech)		;9b99   ; 0xD6EC la puntuacion
	ld bc,02710h		;9b9d   ; las decenas de millar
	call divide_16		;9ba0   ; divide_16: DE entre BC: el cociente en DE y el resto en HL
	ld a,e			;9ba3
	add a,030h		;9ba4   ; de numero a cifra
	ld (0d000h),a		;9ba6   ; 0xD000 un sitio de paso
	ex de,hl			;9ba9
	ld bc,003e8h		;9baa   ; los millares
	call divide_16		;9bad   ; divide_16: DE entre BC: el cociente en DE y el resto en HL
	ld a,e			;9bb0
	add a,030h		;9bb1   ; de numero a cifra
	ld (0d001h),a		;9bb3   ; 0xD001 la segunda cifra
	ex de,hl			;9bb6
	ld bc,00064h		;9bb7
	call divide_16		;9bba   ; las centenas
	ld a,e			;9bbd
	add a,030h		;9bbe   ; de numero a cifra
	ld (0d002h),a		;9bc0   ; 0xD002 la tercera cifra
	ld c,00ah		;9bc3   ; entre diez
	call divide_8		;9bc5   ; decenas y unidades
	ld a,l			;9bc8
	add a,030h		;9bc9   ; de numero a cifra
	ld (0d003h),a		;9bcb   ; 0xD003 la cuarta cifra
	ld a,h			;9bce
	add a,030h		;9bcf   ; de numero a cifra
	ld (0d004h),a		;9bd1   ; 0xD004 la quinta cifra
	ld b,000h		;9bd4
	ld c,08eh		;9bd6   ; R#14: los bits altos de la direccion
	call pon_registro		;9bd8   ; R#14
	ld a,(0d682h)		;9bdb   ; 0xD682 el puerto de ordenes del VDP
	ld c,a			;9bde
	ld a,022h		;9bdf   ; en la fila 2, columna 2
	di			;9be1
	out (c),a		;9be2
	ld a,058h		;9be4
	out (c),a		;9be6
	ei			;9be8
	dec c			;9be9
	ld hl,0d000h		;9bea   ; 0xD000 un sitio de paso
	ld b,005h		;9bed
	otir		;9bef   ; cinco cifras
	ret			;9bf1
divide_16:		; DE entre BC: el cociente en DE y el resto en HL
	ld hl,00000h		;9bf2
	ld a,010h		;9bf5   ; 16 bits
divide_16_9BF7:
	sla e		;9bf7
	rl d		;9bf9
	adc hl,hl		;9bfb
	sbc hl,bc		;9bfd
	jr c,divide_16_9C04		;9bff   ; si no cabe, se deshace
	inc e			;9c01
	jr divide_16_9C05		;9c02
divide_16_9C04:
	add hl,bc			;9c04
divide_16_9C05:
	dec a			;9c05
	jr nz,divide_16_9BF7		;9c06
	ret			;9c08
divide_8:		; L entre C: el cociente en L y el resto en H
	ld h,000h		;9c09
	ld b,008h		;9c0b   ; ocho bits
divide_8_9C0D:
	add hl,hl			;9c0d
	ld a,h			;9c0e   ; ¿cabe?
	sub c			;9c0f
	jr c,divide_8_9C14		;9c10
	inc l			;9c12
	ld h,a			;9c13   ; el resto
divide_8_9C14:
	djnz divide_8_9C0D		;9c14
	ret			;9c16
pinta_explosiones:		; Las dos explosiones
	ld ix,0d6e4h		;9c17   ; 0xD6E4 las dos explosiones
	ld hl,0d716h		;9c1b   ; 0xD716 los sprites de las explosiones
	ld b,002h		;9c1e
pinta_explosiones_9C20:
	ld a,(ix+000h)		;9c20   ; los cuadros que le quedan a la explosion
	or a			;9c23
	jp z,pinta_explosiones_9C3D		;9c24
	dec a			;9c27
	ld (ix+000h),a		;9c28   ; los cuadros que le quedan a la explosion
	ld d,(ix+001h)		;9c2b   ; la Y
	dec d			;9c2e
	ld e,(ix+002h)		;9c2f   ; la X
	ld (hl),d			;9c32   ; la Y del sprite
	inc hl			;9c33
	ld (hl),e			;9c34   ; su X
	inc hl			;9c35
	ld (hl),06ch		;9c36   ; el dibujo de la explosion
	inc hl			;9c38
	inc hl			;9c39
	jp pinta_explosiones_9C47		;9c3a
pinta_explosiones_9C3D:
	ld (hl),0d3h		;9c3d   ; D3h: fuera de la pantalla
	inc hl			;9c3f
	ld (hl),000h		;9c40
	inc hl			;9c42
	ld (hl),000h		;9c43
	inc hl			;9c45
	inc hl			;9c46
pinta_explosiones_9C47:
	inc ix		;9c47   ; la siguiente: tres bytes
	inc ix		;9c49
	inc ix		;9c4b
	dec b			;9c4d
	jp nz,pinta_explosiones_9C20		;9c4e
	ret			;9c51
enemigos:		; Mueve los enemigos y mira si chocan
	ld hl,0d71eh		;9c52   ; 0xD71E los sprites de los enemigos
	ld ix,0d6bch		;9c55   ; 0xD6BC los enemigos: 10 fichas de 4 bytes
	ld a,(0d6b9h)		;9c59   ; 0xD6B9 cuantos enemigos hay
	ld b,a			;9c5c
enemigos_9C5D:
	ld a,(0d6bbh)		;9c5d   ; 0xD6BB lo que suben y bajan los enemigos
	ld d,a			;9c60
	ld e,(ix+001h)		;9c61   ; la Y
	ld a,(ix+003h)		;9c64   ; ¿sube o baja?
	or a			;9c67
	jr nz,enemigos_9C7B		;9c68
	ld a,e			;9c6a
	sub d			;9c6b   ; sube
	cp 020h		;9c6c   ; arriba del todo, se da la vuelta
	jr nc,enemigos_9C76		;9c6e
	ld a,020h		;9c70
	ld (ix+003h),001h		;9c72   ; hacia donde va
enemigos_9C76:
	ld (ix+001h),a		;9c76   ; la Y
	jr enemigos_9C8A		;9c79
enemigos_9C7B:
	ld a,e			;9c7b
	add a,d			;9c7c
	cp 0b1h		;9c7d   ; 176: el fondo
	jr c,enemigos_9C87		;9c7f
	ld a,0b0h		;9c81   ; y abajo del todo
	ld (ix+003h),000h		;9c83   ; hacia donde va
enemigos_9C87:
	ld (ix+001h),a		;9c87   ; la Y
enemigos_9C8A:
	ld a,(0d6bah)		;9c8a   ; 0xD6BA lo que corren los enemigos de lado
	ld e,a			;9c8d
	ld a,(ix+002h)		;9c8e   ; la X
	sub e			;9c91   ; mas a la izquierda
	ld (ix+002h),a		;9c92   ; la X
	call c,sale_enemigo		;9c95   ; si se sale por la izquierda, vuelve a salir
	call mira_disparos		;9c98   ; mira_disparos: ¿Le ha dado algun disparo?
	call mira_jugador		;9c9b   ; mira_jugador: ¿Toca al jugador?
	ld d,(ix+001h)		;9c9e   ; la Y
	ld e,(ix+002h)		;9ca1   ; la X
	dec d			;9ca4
	ld (hl),d			;9ca5   ; la Y del sprite
	inc hl			;9ca6
	ld (hl),e			;9ca7   ; su X
	inc hl			;9ca8
	ld (hl),070h		;9ca9   ; el dibujo del enemigo
	inc hl			;9cab
	inc hl			;9cac
	ld (hl),d			;9cad   ; la Y del sprite
	inc hl			;9cae
	ld (hl),e			;9caf   ; su X
	inc hl			;9cb0   ; el segundo sprite, encima
	ld (hl),074h		;9cb1   ; y el de encima
	inc hl			;9cb3
	inc hl			;9cb4
	inc ix		;9cb5
	inc ix		;9cb7
	inc ix		;9cb9
	inc ix		;9cbb
	dec b			;9cbd
	jp nz,enemigos_9C5D		;9cbe
	ret			;9cc1
mira_jugador:		; ¿Toca al jugador?
	ld a,(ix+001h)		;9cc2   ; la Y
	add a,008h		;9cc5
	ld e,a			;9cc7
	ld a,(0d6afh)		;9cc8   ; 0xD6AF la Y del jugador
	add a,004h		;9ccb
	cp e			;9ccd
	ret nc			;9cce
	add a,018h		;9ccf   ; por arriba
	cp e			;9cd1
	ret c			;9cd2
	ld a,(ix+002h)		;9cd3   ; y por abajo
	add a,008h		;9cd6
	ld e,a			;9cd8
	ld a,(0d6aeh)		;9cd9   ; 0xD6AE la X del jugador
	add a,00ah		;9cdc
	cp e			;9cde   ; por la izquierda
	ret nc			;9cdf
	add a,00ch		;9ce0   ; por la izquierda
	cp e			;9ce2   ; y por la derecha
	ret c			;9ce3
	ld a,0ffh		;9ce4   ; le ha dado
	ld (0d6b2h),a		;9ce6   ; 0xD6B2 si le han dado
	ret			;9ce9
mira_disparos:		; ¿Le ha dado algun disparo?
	ld iy,0d6b3h		;9cea   ; 0xD6B3 los dos disparos
	ld d,002h		;9cee
mira_disparos_9CF0:
	ld a,(iy+000h)		;9cf0   ; ¿hay disparo?
	or a			;9cf3
	jp z,mira_disparos_otro		;9cf4   ; mira_disparos_otro: El otro disparo
	ld a,(iy+001h)		;9cf7   ; la Y del disparo
	add a,004h		;9cfa
	ld e,a			;9cfc
	ld a,(ix+001h)		;9cfd   ; la Y del enemigo
	cp e			;9d00
	jp nc,mira_disparos_otro		;9d01   ; mira_disparos_otro: El otro disparo
	add a,010h		;9d04
	cp e			;9d06
	jp c,mira_disparos_otro		;9d07   ; mira_disparos_otro: El otro disparo
	ld a,(iy+002h)		;9d0a   ; la X del disparo
	add a,004h		;9d0d
	ld e,a			;9d0f
	ld a,(ix+002h)		;9d10   ; la X del enemigo
	cp e			;9d13
	jp nc,mira_disparos_otro		;9d14   ; mira_disparos_otro: El otro disparo
	add a,010h		;9d17
	cp e			;9d19   ; ocho por ocho puntos
	jp c,mira_disparos_otro		;9d1a   ; mira_disparos_otro: El otro disparo
	push hl			;9d1d
	ld hl,(0d6ech)		;9d1e   ; 0xD6EC la puntuacion
	ld de,0ffffh		;9d21   ; ¿ya no caben mas?
	or a			;9d24
	sbc hl,de		;9d25
	jr z,mira_disparos_9D30		;9d27
	ld hl,(0d6ech)		;9d29   ; un punto por enemigo: en la pantalla lleva tres ceros detras
	inc hl			;9d2c
	ld (0d6ech),hl		;9d2d   ; 0xD6EC la puntuacion
mira_disparos_9D30:
	pop hl			;9d30   ; el disparo desaparece
	ld (iy+000h),000h		;9d31   ; ¿hay disparo?
	ld d,(ix+001h)		;9d35   ; la Y del enemigo
	ld e,(ix+002h)		;9d38   ; la X del enemigo
	call pon_explosion		;9d3b   ; pon_explosion: Una explosion, si hay sitio
	call sale_enemigo		;9d3e   ; sale_enemigo: Vuelve a salir: por la derecha, o por arriba o abajo
	push bc			;9d41
	push de			;9d42
	push hl			;9d43
	push ix		;9d44
	push iy		;9d46
	ld a,00eh		;9d48   ; el de acertar
	call 0dd09h		;9d4a   ; el ruido de acertar
	pop iy		;9d4d
	pop ix		;9d4f
	pop hl			;9d51
	pop de			;9d52
	pop bc			;9d53
	ret			;9d54
mira_disparos_otro:		; El otro disparo
	inc iy		;9d55   ; tres bytes por disparo
	inc iy		;9d57
	inc iy		;9d59
	dec d			;9d5b   ; el otro
	jp nz,mira_disparos_9CF0		;9d5c
	ret			;9d5f
pon_explosion:		; Una explosion, si hay sitio
	push bc			;9d60
	push ix		;9d61
	ld ix,0d6e4h		;9d63   ; 0xD6E4 las dos explosiones
	ld b,002h		;9d67
pon_explosion_9D69:
	ld a,(ix+000h)		;9d69   ; los cuadros que le quedan a la explosion
	or a			;9d6c
	jp nz,pon_explosion_9D7D		;9d6d
	ld (ix+000h),004h		;9d70   ; los cuadros que le quedan a la explosion
	ld (ix+001h),d		;9d74   ; cuatro cuadros
	ld (ix+002h),e		;9d77   ; la X
	jp pon_explosion_9D87		;9d7a
pon_explosion_9D7D:
	inc ix		;9d7d
	inc ix		;9d7f
	inc ix		;9d81
	dec b			;9d83
	jp nz,pon_explosion_9D69		;9d84
pon_explosion_9D87:
	pop ix		;9d87
	pop bc			;9d89
	ret			;9d8a
sale_enemigo:		; Vuelve a salir: por la derecha, o por arriba o abajo
	ld a,b			;9d8b
	and 001h		;9d8c   ; los pares y los impares
	jr nz,sale_enemigo_9DA9		;9d8e   ; los pares, por la derecha
	ld a,r		;9d90   ; R, que cambia solo: el azar
	and 007h		;9d92
	add a,a			;9d94   ; una altura de ocho, al azar
	add a,a			;9d95
	add a,a			;9d96
	add a,a			;9d97
	add a,030h		;9d98   ; de numero a cifra
	ld (ix+001h),a		;9d9a   ; la Y
	ld (ix+002h),0f0h		;9d9d   ; la X
	ld a,r		;9da1   ; R, que cambia solo: el azar
	and 001h		;9da3
	ld (ix+003h),a		;9da5   ; hacia donde va
	ret			;9da8
sale_enemigo_9DA9:
	ld a,r		;9da9   ; R, que cambia solo: el azar
	and 003h		;9dab   ; una de cuatro columnas
	add a,a			;9dad   ; los impares, por la derecha de arriba o de abajo
	add a,a			;9dae
	add a,a			;9daf
	add a,a			;9db0
	add a,0c0h		;9db1
	ld (ix+002h),a		;9db3   ; la X
	ld a,r		;9db6   ; R, que cambia solo: el azar
	and 001h		;9db8
	ld (ix+003h),a		;9dba   ; hacia donde va
	jr nz,sale_enemigo_9DC4		;9dbd
	ld (ix+001h),0b0h		;9dbf   ; de abajo sube
	ret			;9dc3
sale_enemigo_9DC4:
	ld (ix+001h),020h		;9dc4   ; la Y
	ret			;9dc8
mueve_disparos:		; Los disparos, ocho puntos por cuadro
	ld ix,0d6b3h		;9dc9   ; 0xD6B3 los dos disparos
	ld hl,0d70eh		;9dcd   ; 0xD70E los sprites de los disparos
	ld b,002h		;9dd0
mueve_disparos_9DD2:
	ld a,(ix+000h)		;9dd2   ; si esta en marcha
	or a			;9dd5
	jp z,mueve_disparos_9DFD		;9dd6
	ld a,(ix+002h)		;9dd9   ; la X
	add a,008h		;9ddc   ; ocho puntos por cuadro
	cp 0f8h		;9dde
	jp c,mueve_disparos_9DEA		;9de0   ; se ha salido
	ld (ix+000h),000h		;9de3   ; si esta en marcha
	jp mueve_disparos_9DFD		;9de7
mueve_disparos_9DEA:
	ld (ix+002h),a		;9dea   ; la X
	ld e,a			;9ded
	ld d,(ix+001h)		;9dee   ; la Y
	dec d			;9df1
	ld (hl),d			;9df2   ; la Y del sprite
	inc hl			;9df3
	ld (hl),e			;9df4   ; su X
	inc hl			;9df5
	ld (hl),068h		;9df6   ; el dibujo del disparo
	inc hl			;9df8
	inc hl			;9df9
	jp mueve_disparos_9E07		;9dfa
mueve_disparos_9DFD:
	ld (hl),0d3h		;9dfd   ; D3h: fuera de la pantalla
	inc hl			;9dff
	ld (hl),000h		;9e00
	inc hl			;9e02
	ld (hl),000h		;9e03
	inc hl			;9e05
	inc hl			;9e06
mueve_disparos_9E07:
	inc ix		;9e07   ; el siguiente
	inc ix		;9e09
	inc ix		;9e0b
	dec b			;9e0d
	jp nz,mueve_disparos_9DD2		;9e0e
	ret			;9e11
dispara:		; Un disparo, si hay sitio
	call lee_gatillo		;9e12   ; lee_gatillo: Un disparo por cada vez que se aprieta
	ld a,(0d6ach)		;9e15   ; 0xD6AC si toca disparar
	or a			;9e18
	ret z			;9e19
	ld b,002h		;9e1a
	ld hl,0d6b3h		;9e1c   ; 0xD6B3 los dos disparos
dispara_9E1F:
	ld a,(hl)			;9e1f   ; ¿esta libre?
	or a			;9e20
	jr nz,dispara_9E39		;9e21
	ld (hl),0ffh		;9e23   ; en marcha
	inc hl			;9e25
	ld de,(0d6aeh)		;9e26   ; 0xD6AE la X del jugador
	ld a,d			;9e2a   ; sale de delante del jugador
	add a,00ah		;9e2b
	ld (hl),a			;9e2d   ; diez puntos mas abajo
	inc hl			;9e2e
	ld a,e			;9e2f
	add a,00ch		;9e30
	ld (hl),a			;9e32   ; y doce a la derecha
	ld a,005h		;9e33   ; el ruido de disparar
	call 0dd09h		;9e35   ; el ruido de disparar
	ret			;9e38
dispara_9E39:
	inc hl			;9e39   ; el otro
	inc hl			;9e3a
	inc hl			;9e3b
	djnz dispara_9E1F		;9e3c
	ret			;9e3e
mira_trampa:		; CTRL, S, U y M a la vez: escenario acabado
	ld a,006h		;9e3f
	call fila_teclado		;9e41   ; fila_teclado: La fila A del teclado
	and 002h		;9e44   ; CTRL
	or a			;9e46
	ret nz			;9e47
	ld a,005h		;9e48
	call fila_teclado		;9e4a   ; fila_teclado: La fila A del teclado
	and 005h		;9e4d   ; S y U
	or a			;9e4f
	ret nz			;9e50
	ld a,004h		;9e51
	call fila_teclado		;9e53   ; fila_teclado: La fila A del teclado
	and 004h		;9e56   ; M
	or a			;9e58
	ret nz			;9e59
	ld a,0ffh		;9e5a
	ld (0d76eh),a		;9e5c   ; como si se hubiera llegado
	ret			;9e5f
manda_sprites:		; Los sprites, a la VRAM
	ld b,000h		;9e60   ; R#14, a cero
	ld c,08eh		;9e62   ; R#14: los bits altos de la direccion
	call pon_registro		;9e64   ; pon_registro: El registro C del VDP
	ld a,(0d682h)		;9e67   ; 0xD682 el puerto de ordenes del VDP
	ld c,a			;9e6a
	ld a,000h		;9e6b
	di			;9e6d
	out (c),a		;9e6e
	ld a,05eh		;9e70   ; en 0x1E00
	out (c),a		;9e72
	ei			;9e74
	dec c			;9e75
	ld hl,0d6eeh		;9e76   ; 0xD6EE los 32 sprites: Y, X, dibujo y color
	ld b,080h		;9e79   ; 128 bytes
	otir		;9e7b
	ret			;9e7d
avance:		; Lo que se lleva andado: la figurita de arriba
	ld a,(0d6ebh)		;9e7e   ; 0xD6EB la cuenta para andar otro poco
	inc a			;9e81
	ld (0d6ebh),a		;9e82   ; 0xD6EB la cuenta para andar otro poco
	cp 032h		;9e85   ; cada 50 cuadros
	jp c,avance_9EA6		;9e87
	xor a			;9e8a
	ld (0d6ebh),a		;9e8b   ; 0xD6EB la cuenta para andar otro poco
	ld a,(0d6eah)		;9e8e   ; 0xD6EA lo que se lleva andado, de 0 a 56
	inc a			;9e91
	cp 038h		;9e92   ; 56 puntos: el final
	jr nc,avance_9E9C		;9e94
	ld (0d6eah),a		;9e96   ; 0xD6EA lo que se lleva andado, de 0 a 56
	jp avance_9EA6		;9e99
avance_9E9C:
	ld a,038h		;9e9c   ; 56 es el tope
	ld (0d6eah),a		;9e9e   ; 0xD6EA lo que se lleva andado, de 0 a 56
	ld a,0ffh		;9ea1   ; escenario acabado
	ld (0d76eh),a		;9ea3   ; 0xD76E si se ha acabado el escenario
avance_9EA6:
	ld hl,0d6eeh		;9ea6   ; 0xD6EE los 32 sprites: Y, X, dibujo y color
	ld a,(0d6eah)		;9ea9   ; 0xD6EA lo que se lleva andado, de 0 a 56
	add a,008h		;9eac
	ld c,a			;9eae
	ld (hl),00fh		;9eaf   ; en la linea 15
	inc hl			;9eb1
	ld (hl),c			;9eb2
	inc hl			;9eb3
	ld (hl),000h		;9eb4   ; dos sprites
	inc hl			;9eb6
	inc hl			;9eb7
	ld (hl),00fh		;9eb8
	inc hl			;9eba
	ld (hl),c			;9ebb
	inc hl			;9ebc
	ld (hl),004h		;9ebd   ; el segundo dibujo
	ret			;9ebf
jugador:		; El dibujo y el movimiento del jugador
	ld a,(0d6b1h)		;9ec0   ; 0xD6B1 la cuenta del dibujo
	inc a			;9ec3
	ld (0d6b1h),a		;9ec4   ; 0xD6B1 la cuenta del dibujo
	cp 004h		;9ec7   ; cuatro cuadros
	jr c,jugador_9EDB		;9ec9
	xor a			;9ecb   ; el dibujo cambia cada cuatro cuadros
	ld (0d6b1h),a		;9ecc   ; 0xD6B1 la cuenta del dibujo
	ld a,(0d6b0h)		;9ecf   ; 0xD6B0 el dibujo del jugador
	inc a			;9ed2
	cp 004h		;9ed3   ; cuatro dibujos
	jr c,jugador_9ED8		;9ed5
	xor a			;9ed7
jugador_9ED8:
	ld (0d6b0h),a		;9ed8   ; 0xD6B0 el dibujo del jugador
jugador_9EDB:
	call lee_direccion		;9edb   ; lee_direccion: Los cursores o el mando
	ld de,(0d6aeh)		;9ede   ; 0xD6AE la X del jugador
	ld a,(0d6abh)		;9ee2   ; 0: quieto
	or a			;9ee5
	jp z,jugador_queda		;9ee6   ; jugador_queda: Donde se queda
	ld hl,jugador_queda		;9ee9
	push hl			;9eec
	dec a			;9eed
	ld c,a			;9eee
	add a,a			;9eef
	add a,c			;9ef0
	ld b,000h		;9ef1
	ld c,a			;9ef3
	ld hl,L_9EF9		;9ef4
	add hl,bc			;9ef7
	jp (hl)			;9ef8
L_9EF9:
	jp va_arriba		;9ef9   ; va_arriba: Arriba, hasta la linea 32
L_9EFC:
	jp va_arriba_derecha		;9efc   ; va_arriba_derecha: Arriba y a la derecha
L_9EFF:
	jp va_derecha		;9eff   ; va_derecha: A la derecha, hasta 224
L_9F02:
	jp va_abajo_derecha		;9f02   ; va_abajo_derecha: Abajo y a la derecha
L_9F05:
	jp va_abajo		;9f05   ; va_abajo: Abajo, hasta 160
L_9F08:
	jp va_abajo_izquierda		;9f08   ; va_abajo_izquierda: Abajo y a la izquierda
L_9F0B:
	jp va_izquierda		;9f0b   ; va_izquierda: A la izquierda
L_9F0E:
	jp va_arriba_izquierda		;9f0e   ; va_arriba_izquierda: Arriba y a la izquierda
va_arriba:		; Arriba, hasta la linea 32
	ld a,d			;9f11
	sub 002h		;9f12   ; dos puntos por cuadro
	cp 020h		;9f14
	jr nc,va_arriba_9F1A		;9f16
	ld a,020h		;9f18   ; no pasa del marcador
va_arriba_9F1A:
	ld d,a			;9f1a
	ret			;9f1b
va_arriba_derecha:		; Arriba y a la derecha
	ld a,d			;9f1c
	sub 002h		;9f1d
	cp 020h		;9f1f
	jr nc,va_arriba_derecha_9F25		;9f21
	ld a,020h		;9f23
va_arriba_derecha_9F25:
	ld d,a			;9f25   ; y a la derecha
	ld a,e			;9f26
	add a,002h		;9f27
	cp 0e1h		;9f29
	jr c,va_arriba_derecha_9F2F		;9f2b
	ld a,0e0h		;9f2d   ; el tope de la derecha
va_arriba_derecha_9F2F:
	ld e,a			;9f2f
	ret			;9f30
va_derecha:		; A la derecha, hasta 224
	ld a,e			;9f31
	add a,002h		;9f32
	cp 0e1h		;9f34
	jr c,va_derecha_9F3A		;9f36
	ld a,0e0h		;9f38   ; el tope de la derecha
va_derecha_9F3A:
	ld e,a			;9f3a
	ret			;9f3b
va_abajo_derecha:		; Abajo y a la derecha
	ld a,d			;9f3c
	add a,002h		;9f3d
	cp 0a1h		;9f3f
	jr c,va_abajo_derecha_9F45		;9f41
	ld a,0a0h		;9f43   ; el tope de abajo
va_abajo_derecha_9F45:
	ld d,a			;9f45   ; y a la derecha
	ld a,e			;9f46
	add a,002h		;9f47
	cp 0e1h		;9f49
	jr c,va_abajo_derecha_9F4F		;9f4b
	ld a,0e0h		;9f4d   ; el tope de la derecha
va_abajo_derecha_9F4F:
	ld e,a			;9f4f
	ret			;9f50
va_abajo:		; Abajo, hasta 160
	ld a,d			;9f51
	add a,002h		;9f52
	cp 0a1h		;9f54
	jr c,va_abajo_9F5A		;9f56
	ld a,0a0h		;9f58   ; el tope de abajo
va_abajo_9F5A:
	ld d,a			;9f5a
	ret			;9f5b
va_abajo_izquierda:		; Abajo y a la izquierda
	ld a,d			;9f5c
	add a,002h		;9f5d
	cp 0a1h		;9f5f
	jr c,va_abajo_izquierda_9F65		;9f61
	ld a,0a0h		;9f63
va_abajo_izquierda_9F65:
	ld d,a			;9f65
	ld a,e			;9f66
	sub 002h		;9f67   ; y a la izquierda
	jr nc,va_abajo_izquierda_9F6C		;9f69
	xor a			;9f6b   ; el tope de la izquierda
va_abajo_izquierda_9F6C:
	ld e,a			;9f6c
	ret			;9f6d
va_izquierda:		; A la izquierda
	ld a,e			;9f6e
	sub 002h		;9f6f
	jr nc,va_izquierda_9F74		;9f71
	xor a			;9f73   ; el tope de la izquierda
va_izquierda_9F74:
	ld e,a			;9f74
	ret			;9f75
va_arriba_izquierda:		; Arriba y a la izquierda
	ld a,d			;9f76
	sub 002h		;9f77
	cp 020h		;9f79
	jr nc,va_arriba_izquierda_9F7F		;9f7b
	ld a,020h		;9f7d   ; no pasa del marcador
va_arriba_izquierda_9F7F:
	ld d,a			;9f7f
	ld a,e			;9f80
	sub 002h		;9f81   ; y a la izquierda
	jr nc,va_arriba_izquierda_9F86		;9f83
	xor a			;9f85
va_arriba_izquierda_9F86:
	ld e,a			;9f86
	ret			;9f87
jugador_queda:		; Donde se queda
	ld (0d6aeh),de		;9f88   ; 0xD6AE la X del jugador
pinta_jugador:		; Los seis sprites del jugador
	ld hl,0d6f6h		;9f8c   ; 0xD6F6 los seis sprites del jugador
	dec d			;9f8f
	ld a,(0d6b0h)		;9f90   ; 0xD6B0 el dibujo del jugador
	add a,a			;9f93
	add a,a			;9f94
	add a,a			;9f95
	ld c,a			;9f96
	add a,a			;9f97
	add a,c			;9f98   ; 24 por dibujo: seis sprites
	add a,008h		;9f99
	ld c,a			;9f9b
	ld a,e			;9f9c
	add a,008h		;9f9d
	ld e,a			;9f9f
	ld (hl),d			;9fa0   ; la Y del sprite
	inc hl			;9fa1
	ld (hl),e			;9fa2   ; su X
	inc hl			;9fa3
	ld (hl),c			;9fa4   ; su dibujo
	inc hl			;9fa5
	inc hl			;9fa6
	ld a,c			;9fa7
	add a,004h		;9fa8
	ld c,a			;9faa
	ld (hl),d			;9fab   ; la Y del sprite
	inc hl			;9fac
	ld (hl),e			;9fad   ; su X
	inc hl			;9fae
	ld (hl),c			;9faf   ; su dibujo
	inc hl			;9fb0
	inc hl			;9fb1
	ld a,c			;9fb2
	add a,004h		;9fb3
	ld c,a			;9fb5
	ld a,d			;9fb6
	add a,010h		;9fb7
	ld d,a			;9fb9
	ld a,e			;9fba
	sub 008h		;9fbb   ; el segundo renglon, debajo
	ld e,a			;9fbd
	ld (hl),d			;9fbe   ; la Y del sprite
	inc hl			;9fbf
	ld (hl),e			;9fc0   ; su X
	inc hl			;9fc1
	ld (hl),c			;9fc2   ; su dibujo
	inc hl			;9fc3
	inc hl			;9fc4
	ld a,c			;9fc5
	add a,004h		;9fc6
	ld c,a			;9fc8
	ld (hl),d			;9fc9   ; la Y del sprite
	inc hl			;9fca
	ld (hl),e			;9fcb   ; su X
	inc hl			;9fcc
	ld (hl),c			;9fcd   ; su dibujo
	inc hl			;9fce
	inc hl			;9fcf
	ld a,c			;9fd0
	add a,004h		;9fd1
	ld c,a			;9fd3
	ld a,e			;9fd4
	add a,010h		;9fd5
	ld e,a			;9fd7
	ld (hl),d			;9fd8   ; la Y del sprite
	inc hl			;9fd9
	ld (hl),e			;9fda   ; su X
	inc hl			;9fdb
	ld (hl),c			;9fdc   ; su dibujo
	inc hl			;9fdd
	inc hl			;9fde
	ld a,c			;9fdf
	add a,004h		;9fe0
	ld c,a			;9fe2
	ld (hl),d			;9fe3   ; la Y del sprite
	inc hl			;9fe4
	ld (hl),e			;9fe5   ; su X
	inc hl			;9fe6
	ld (hl),c			;9fe7   ; su dibujo
	ret			;9fe8
mueve_decorado:		; El decorado corre una casilla cada cinco cuadros
	ld a,(0d6aah)		;9fe9   ; 0xD6AA los cuadros que faltan para mover el decorado
	dec a			;9fec
	ld (0d6aah),a		;9fed   ; 0xD6AA los cuadros que faltan para mover el decorado
	or a			;9ff0   ; cada cinco cuadros
	ret nz			;9ff1
	ld a,005h		;9ff2
	ld (0d6aah),a		;9ff4   ; 0xD6AA los cuadros que faltan para mover el decorado
	ld hl,0d402h		;9ff7   ; 20 filas
	ld de,0d401h		;9ffa   ; 0xD401 el decorado: 20 filas de 32
	ld b,014h		;9ffd
mueve_fila:		; Una fila: la primera casilla pasa a la ultima
	push bc			;9fff
	ld a,(de)			;a000   ; la primera casilla se guarda
	ldi		;a001
	ldi		;a003
	ldi		;a005
	ldi		;a007
	ldi		;a009   ; de una en una: 31 casillas
	ldi		;a00b
	ldi		;a00d
	ldi		;a00f
	ldi		;a011
	ldi		;a013
	ldi		;a015
	ldi		;a017
	ldi		;a019   ; una mas
	ldi		;a01b
	ldi		;a01d
	ldi		;a01f
	ldi		;a021
	ldi		;a023
	ldi		;a025
	ldi		;a027
	ldi		;a029   ; una mas
	ldi		;a02b
	ldi		;a02d
	ldi		;a02f
	ldi		;a031
	ldi		;a033
	ldi		;a035
	ldi		;a037
	ldi		;a039
	ldi		;a03b
	ldi		;a03d
	ld (de),a			;a03f   ; y la primera, detras del todo
	inc de			;a040
	inc hl			;a041
	pop bc			;a042
	dec b			;a043
	jp nz,mueve_fila		;a044   ; mueve_fila: Una fila: la primera casilla pasa a la ultima
	ret			;a047
manda_decorado:		; El decorado, a la pantalla
	ld b,000h		;a048   ; 640 bytes
	ld c,08eh		;a04a   ; R#14: los bits altos de la direccion
	call pon_registro		;a04c   ; pon_registro: El registro C del VDP
	ld a,(0d682h)		;a04f   ; 0xD682 el puerto de ordenes del VDP
	ld c,a			;a052
	ld a,080h		;a053
	di			;a055
	out (c),a		;a056
	ld a,058h		;a058
	out (c),a		;a05a
	ei			;a05c
	dec c			;a05d   ; al puerto de datos
	ld hl,0d401h		;a05e   ; 0xD401 el decorado: 20 filas de 32
	ld b,000h		;a061
	otir		;a063   ; 256 bytes
	ld b,000h		;a065
	otir		;a067   ; otros 256
	ld b,080h		;a069
	otir		;a06b   ; y 128
	ret			;a06d
empieza_escenario:		; Los dibujos, el decorado, los colores, la musica y los enemigos del escenario
	push bc			;a06e
	push de			;a06f
	push hl			;a070
	ld a,(0d6a8h)		;a071   ; 0xD6A8 por que escenario se va
	ld hl,0d6a2h		;a074   ; en que orden van
	add a,l			;a077
	ld l,a			;a078
	ld a,h			;a079
	adc a,000h		;a07a
	ld h,a			;a07c
	ld a,(hl)			;a07d   ; el escenario que toca
	push af			;a07e
	add a,a			;a07f
	ld h,000h		;a080   ; donde estan sus dibujos en la VRAM
	ld l,a			;a082
	ld de,0a503h		;a083   ; 0xA503 Donde estan los dibujos de cada escenario, en la VRAM
	add hl,de			;a086
	ld e,(hl)			;a087
	inc hl			;a088
	ld d,(hl)			;a089
	push de			;a08a
	ld hl,0d000h		;a08b   ; 0xD000 un sitio de paso
	ex de,hl			;a08e   ; 1472 bytes
	ld bc,005c0h		;a08f   ; los del decorado y los enemigos
	xor a			;a092   ; en los primeros 64 KB de la VRAM
	call de_la_vram		;a093   ; de_la_vram: BC bytes de la VRAM a DE
	ld hl,0d000h		;a096   ; 0xD000 un sitio de paso
	ld de,03800h		;a099   ; a los dibujos de los sprites
	ld bc,003c0h		;a09c
	xor a			;a09f   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;a0a0   ; a_la_vram: BC bytes de HL a la VRAM
	pop de			;a0a3
	ld hl,003c0h		;a0a4   ; y detras, sus colores
	add hl,de			;a0a7
	ld de,0d000h		;a0a8   ; 0xD000 un sitio de paso
	ld bc,00200h		;a0ab
	xor a			;a0ae   ; en los primeros 64 KB de la VRAM
	call de_la_vram		;a0af   ; de_la_vram: BC bytes de la VRAM a DE
	ld hl,0d000h		;a0b2   ; 0xD000 un sitio de paso
	ld de,01c00h		;a0b5   ; en 0x1C00
	ld bc,00200h		;a0b8
	xor a			;a0bb   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;a0bc   ; a_la_vram: BC bytes de HL a la VRAM
	call quita_sprites		;a0bf   ; quita_sprites: Los 32, fuera de la pantalla
	pop af			;a0c2
	push af			;a0c3
	add a,a			;a0c4
	ld h,000h		;a0c5
	ld l,a			;a0c7   ; dos bytes por escenario
	ld de,0a50fh		;a0c8   ; 0xA50F Y sus decorados
	add hl,de			;a0cb
	ld e,(hl)			;a0cc
	inc hl			;a0cd
	ld d,(hl)			;a0ce
	ld hl,0d401h		;a0cf   ; el decorado: 20 filas de 32
	ex de,hl			;a0d2
	ld bc,00280h		;a0d3   ; 640 casillas
	xor a			;a0d6   ; en los primeros 64 KB de la VRAM
	call de_la_vram		;a0d7   ; de_la_vram: BC bytes de la VRAM a DE
	ld hl,0d401h		;a0da   ; 0xD401 el decorado: 20 filas de 32
	ld de,01880h		;a0dd   ; debajo del marcador
	xor a			;a0e0   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;a0e1   ; a_la_vram: BC bytes de HL a la VRAM
	pop af			;a0e4
	push af			;a0e5
	ld d,000h		;a0e6
	ld e,a			;a0e8
	ld hl,0a51bh		;a0e9   ; 0xA51B Que musica lleva cada uno
	add hl,de			;a0ec
	ld a,(hl)			;a0ed   ; cual
	call 0dd00h		;a0ee
	ld a,(0d6a8h)		;a0f1   ; 0xD6A8 por que escenario se va
	add a,031h		;a0f4   ; que musica lleva
	ld de,0001dh		;a0f6   ; en la fila 0, columna 29
	call pon_letra		;a0f9   ; pon_letra: La letra A en la fila D y la columna E
	ld a,(0d6a9h)		;a0fc   ; el numero del escenario
	add a,030h		;a0ff   ; de numero a cifra
	ld de,0021dh		;a101   ; en la fila 2, columna 29
	call pon_letra		;a104   ; pon_letra: La letra A en la fila D y la columna E
	pop af			;a107   ; cuantas vidas
	push af			;a108
	add a,a			;a109
	ld b,a			;a10a
	add a,a			;a10b
	add a,a			;a10c
	add a,a			;a10d
	add a,b			;a10e
	ld b,000h		;a10f
	ld c,a			;a111
	ld hl,0a497h		;a112   ; 0xA497 Los nombres de los seis escenarios, en dos renglones de nueve letras
	add hl,bc			;a115
	ld de,0182ch		;a116   ; su nombre: dos renglones de nueve letras
	ld bc,00009h		;a119   ; nueve letras
	xor a			;a11c   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;a11d   ; a_la_vram: BC bytes de HL a la VRAM
	ld de,00009h		;a120
	add hl,de			;a123
	ld de,0184ch		;a124   ; y otras nueve, debajo
	ld bc,00009h		;a127
	xor a			;a12a   ; en los primeros 64 KB de la VRAM
	call a_la_vram		;a12b   ; a_la_vram: BC bytes de HL a la VRAM
	pop af			;a12e
	push af			;a12f
	add a,a			;a130
	add a,a			;a131
	ld b,a			;a132
	add a,a			;a133
	add a,a			;a134
	add a,a			;a135
	sub b			;a136   ; 28 bytes por escenario
	ld b,000h		;a137
	ld c,a			;a139
	ld hl,0a36fh		;a13a   ; 0xA36F Los 14 colores de cada uno de los seis escenarios
	add hl,bc			;a13d
	push hl			;a13e   ; sus 14 colores
	pop ix		;a13f
	call aparece		;a141   ; aparece: Los colores suben de cero al suyo
	pop af			;a144
	push af			;a145
	xor a			;a146
	ld (0d6eah),a		;a147   ; 0xD6EA lo que se lleva andado, de 0 a 56
	ld (0d6ebh),a		;a14a   ; 0xD6EB la cuenta para andar otro poco
	ld (0d76eh),a		;a14d   ; 0xD76E si se ha acabado el escenario
	pop af			;a150
	ld hl,0a521h		;a151   ; 0xA521 Lo que suben y bajan sus enemigos
	ld d,000h		;a154
	ld e,a			;a156   ; nada andado
	add hl,de			;a157
	ld a,(hl)			;a158   ; cuanto
	ld (0d6bbh),a		;a159   ; 0xD6BB lo que suben y bajan los enemigos
	ld hl,0a527h		;a15c   ; lo que suben y bajan los enemigos
	add hl,de			;a15f
	ld a,(hl)			;a160
	ld (0d6bah),a		;a161   ; lo que corren
	ld a,(0d6a8h)		;a164   ; 0xD6A8 por que escenario se va
	ld d,000h		;a167
	ld e,a			;a169
	ld hl,0a52dh		;a16a   ; y cuantos son
	add hl,de			;a16d
	ld a,(hl)			;a16e   ; cuantos
	ld (0d6b9h),a		;a16f   ; 0xD6B9 cuantos enemigos hay
	call salen_enemigos		;a172   ; salen_enemigos: Los diez enemigos, en sus sitios de salida
	pop hl			;a175
	pop de			;a176
	pop bc			;a177
	ret			;a178
salen_enemigos:		; Los diez enemigos, en sus sitios de salida
	ld b,00ah		;a179
	ld hl,0d6bch		;a17b   ; diez
salen_enemigos_A17E:
	ld (hl),000h		;a17e
	inc hl			;a180
	ld a,b			;a181
	and 001h		;a182   ; uno si y otro no
	jp nz,salen_enemigos_A19F		;a184   ; una altura al azar
	ld a,r		;a187   ; R, que cambia solo: el azar
	and 007h		;a189
	add a,a			;a18b
	add a,a			;a18c
	add a,a			;a18d
	add a,a			;a18e
	add a,030h		;a18f   ; de numero a cifra
	ld (hl),a			;a191
	inc hl			;a192   ; desde la derecha
	ld (hl),0f0h		;a193   ; en el borde de la derecha
	inc hl			;a195
	ld a,r		;a196   ; R, que cambia solo: el azar
	and 001h		;a198   ; sube o baja
	ld (hl),a			;a19a
	inc hl			;a19b
	jp salen_enemigos_A1BC		;a19c
salen_enemigos_A19F:
	ld a,r		;a19f   ; R, que cambia solo: el azar
	and 001h		;a1a1
	ld e,a			;a1a3   ; desde arriba o desde abajo
	jr nz,salen_enemigos_A1AA		;a1a4
	ld a,0b0h		;a1a6   ; abajo del todo
	jr salen_enemigos_A1AC		;a1a8
salen_enemigos_A1AA:
	ld a,020h		;a1aa
salen_enemigos_A1AC:
	ld (hl),a			;a1ac   ; la Y
	inc hl			;a1ad
	ld a,r		;a1ae   ; R, que cambia solo: el azar
	and 003h		;a1b0   ; una de cuatro columnas
	add a,a			;a1b2
	add a,a			;a1b3
	add a,a			;a1b4
	add a,a			;a1b5
	add a,0c0h		;a1b6
	ld (hl),a			;a1b8
	inc hl			;a1b9
	ld (hl),e			;a1ba   ; hacia donde va
	inc hl			;a1bb
salen_enemigos_A1BC:
	djnz salen_enemigos_A17E		;a1bc
	xor a			;a1be   ; nada en marcha
	ld (0d6b3h),a		;a1bf   ; 0xD6B3 los dos disparos
	ld (0d6b6h),a		;a1c2   ; sin disparos, sin explosiones
	ld (0d6e4h),a		;a1c5   ; 0xD6E4 las dos explosiones
	ld (0d6e7h),a		;a1c8   ; 0xD6E7 la segunda explosion
	ld (0d6adh),a		;a1cb   ; 0xD6AD si el gatillo ya estaba apretado
	ld (0d6ach),a		;a1ce   ; 0xD6AC si toca disparar
	ld (0d6b2h),a		;a1d1   ; el jugador, a la izquierda y en medio
	ld de,09070h		;a1d4
	ld (0d6aeh),de		;a1d7   ; 0xD6AE la X del jugador
	ret			;a1db
pon_registro:		; El registro C del VDP
	ld a,c			;a1dc
	ex af,af'			;a1dd   ; lo que se escribe, aparte
	ld a,(0d682h)		;a1de   ; 0xD682 el puerto de ordenes del VDP
	ld c,a			;a1e1
	ex af,af'			;a1e2
	di			;a1e3
	out (c),b		;a1e4   ; primero el valor
	nop			;a1e6
	out (c),a		;a1e7   ; y despues el registro
	ei			;a1e9
	ret			;a1ea
enciende:		; La pantalla, encendida
	push bc			;a1eb
	ld a,(0f3e0h)		;a1ec   ; 0xF3E0 copia de R#1
	or 040h		;a1ef   ; bit 6 de R#1
	ld (0f3e0h),a		;a1f1   ; 0xF3E0 copia de R#1
	ld b,a			;a1f4
	ld c,081h		;a1f5
	call pon_registro		;a1f7   ; pon_registro: El registro C del VDP
	pop bc			;a1fa
	ret			;a1fb
apaga:		; Y apagada
	push bc			;a1fc
	ld a,(0f3e0h)		;a1fd   ; 0xF3E0 copia de R#1
	and 0bfh		;a200   ; todos menos el bit 6
	ld (0f3e0h),a		;a202   ; 0xF3E0 copia de R#1
	ld b,a			;a205
	ld c,081h		;a206
	call pon_registro		;a208   ; pon_registro: El registro C del VDP
	pop bc			;a20b
	ret			;a20c
vram_escribe:		; La direccion de la VRAM donde se escribe
	push bc			;a20d
	push hl			;a20e
	and 001h		;a20f   ; ¿los 64 KB de arriba?
	rlca			;a211
	rlca			;a212
	ld c,a			;a213
	ld a,h			;a214
	rlca			;a215
	rlca			;a216
	and 003h		;a217
	add a,c			;a219   ; R#14: los bits altos
	ld b,a			;a21a
	ld c,08eh		;a21b   ; R#14: los bits altos de la direccion
	call pon_registro		;a21d   ; pon_registro: El registro C del VDP
	res 7,h		;a220
	set 6,h		;a222   ; el bit 6: para escribir
	ld a,(0d682h)		;a224   ; 0xD682 el puerto de ordenes del VDP
	ld c,a			;a227
	di			;a228
	out (c),l		;a229
	nop			;a22b
	out (c),h		;a22c
	ei			;a22e
	pop hl			;a22f
	pop bc			;a230
	ret			;a231
vram_lee:		; Para leer
	push bc			;a232
	push hl			;a233
	and 001h		;a234   ; ¿los 64 KB de arriba?
	rlca			;a236
	rlca			;a237
	ld c,a			;a238
	ld a,h			;a239
	rlca			;a23a
	rlca			;a23b
	and 003h		;a23c
	add a,c			;a23e
	ld b,a			;a23f
	ld c,08eh		;a240   ; R#14: los bits altos de la direccion
	call pon_registro		;a242   ; pon_registro: El registro C del VDP
	ld a,(0d682h)		;a245   ; 0xD682 el puerto de ordenes del VDP
	ld c,a			;a248
	res 7,h		;a249   ; sin el bit 6: para leer
	res 6,h		;a24b
	di			;a24d
	out (c),l		;a24e
	nop			;a250
	out (c),h		;a251
	ei			;a253
	pop hl			;a254
	pop bc			;a255
	ret			;a256
llena_vram:		; BC bytes iguales a la VRAM
	push bc			;a257
	push de			;a258
	push hl			;a259
	call vram_escribe		;a25a   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld h,b			;a25d
	ld l,c			;a25e
	ld a,(0d681h)		;a25f   ; 0xD681 el puerto de datos del VDP
	ld c,a			;a262
llena_vram_A263:
	out (c),d		;a263   ; siempre el mismo
	dec hl			;a265
	ld a,h			;a266   ; ¿quedan?
	or l			;a267
	jp nz,llena_vram_A263		;a268
	pop hl			;a26b
	pop de			;a26c
	pop bc			;a26d
	ret			;a26e
a_la_vram:		; BC bytes de HL a la VRAM
	push bc			;a26f
	push de			;a270
	push hl			;a271
	ex de,hl			;a272
	call vram_escribe		;a273   ; vram_escribe: La direccion de la VRAM donde se escribe
	ex de,hl			;a276
	ld d,b			;a277
	ld e,c			;a278
	ld a,(0d681h)		;a279   ; 0xD681 el puerto de datos del VDP
	ld c,a			;a27c
a_la_vram_A27D:
	ld a,(hl)			;a27d   ; un byte
	out (c),a		;a27e
	inc hl			;a280
	dec de			;a281
	ld a,d			;a282
	or e			;a283   ; ¿quedan?
	jp nz,a_la_vram_A27D		;a284
	pop hl			;a287
	pop de			;a288
	pop bc			;a289
	ret			;a28a
de_la_vram:		; BC bytes de la VRAM a DE
	push bc			;a28b
	push de			;a28c
	push hl			;a28d
	call vram_lee		;a28e   ; vram_lee: Para leer
	ex de,hl			;a291
	ld d,b			;a292
	ld e,c			;a293
	ld a,(0d684h)		;a294   ; 0xD684 el puerto de leer datos del VDP
	ld c,a			;a297
de_la_vram_A298:
	in a,(c)		;a298   ; un byte
	ld (hl),a			;a29a
	inc hl			;a29b
	dec de			;a29c
	ld a,d			;a29d
	or e			;a29e   ; ¿quedan?
	jp nz,de_la_vram_A298		;a29f
	pop hl			;a2a2
	pop de			;a2a3
	pop bc			;a2a4
	ret			;a2a5
pon_color:		; Un color: D el numero, A y E lo que vale
	push af			;a2a6
	push bc			;a2a7
	push hl			;a2a8
	ld h,a			;a2a9   ; el color, aparte
	ld b,d			;a2aa
	ld c,090h		;a2ab
	call pon_registro		;a2ad   ; pon_registro: El registro C del VDP
	ld a,(0d683h)		;a2b0   ; 0xD683 el puerto de los colores
	ld c,a			;a2b3
	di			;a2b4   ; rojo y azul
	out (c),h		;a2b5
	nop			;a2b7   ; y verde
	out (c),e		;a2b8
	ei			;a2ba
	pop hl			;a2bb
	pop bc			;a2bc
	pop af			;a2bd
	ret			;a2be
boton:		; El gatillo A: 0, la barra; los demas, un mando
	dec a			;a2bf   ; 0 es la barra
	jp m,boton_barra		;a2c0   ; boton_barra: La barra
	push bc			;a2c3
	ld bc,la310h		;a2c4
	push af			;a2c7
	and 001h		;a2c8   ; el mando 1 o el 2
	jr z,boton_A2CE		;a2ca   ; el mando 2
	ld b,0dch		;a2cc
boton_A2CE:
	pop af			;a2ce
	and 002h		;a2cf
	jr z,boton_A2D5		;a2d1
	ld c,020h		;a2d3   ; el segundo boton
boton_A2D5:
	di			;a2d5
	ld a,00fh		;a2d6
	out (0a0h),a		;a2d8   ; el registro 15 del PSG: que mando
	ld a,b			;a2da
	out (0a1h),a		;a2db
	ld a,00eh		;a2dd
	out (0a0h),a		;a2df
	in a,(0a2h)		;a2e1   ; lo que hay en el mando
	ei			;a2e3   ; y el 14: como esta
	cpl			;a2e4
	and c			;a2e5   ; solo ese boton
	ld a,000h		;a2e6
	jr z,boton_A2EB		;a2e8
	dec a			;a2ea
boton_A2EB:
	pop bc			;a2eb
	ret			;a2ec
boton_barra:		; La barra
	di			;a2ed
	in a,(0aah)		;a2ee   ; el puerto AAh: que fila
	and 0f0h		;a2f0
	or 008h		;a2f2   ; la fila 8
	out (0aah),a		;a2f4
	in a,(0a9h)		;a2f6   ; el puerto A9h: que teclas
	ei			;a2f8
	rra			;a2f9   ; el bit 0: la barra
	ld a,000h		;a2fa
	ret c			;a2fc
	dec a			;a2fd
	ret			;a2fe
direccion:		; Hacia donde se aprieta: A = 0, el teclado
	dec a			;a2ff
	jp m,direccion_teclado		;a300   ; direccion_teclado: Los cursores
	push bc			;a303
	ld b,a			;a304
	ld a,00fh		;a305
	di			;a307   ; ¿que mando?
	out (0a0h),a		;a308
	in a,(0a2h)		;a30a
	djnz direccion_A315		;a30c
	and 0dfh		;a30e   ; el mando 1
L_A310:
	or 04ch		;a310
	jp direccion_A319		;a312
direccion_A315:
	and 0afh		;a315   ; el mando 2
	or 003h		;a317
direccion_A319:
	out (0a1h),a		;a319
	ld a,00eh		;a31b
	out (0a0h),a		;a31d
	in a,(0a2h)		;a31f
	ei			;a321
	cpl			;a322   ; un 0 es apretado
	and 00fh		;a323   ; los cuatro bits de la direccion
	push hl			;a325
	ld hl,0a363h		;a326   ; donde esta en la tabla
	ld b,008h		;a329
direccion_A32B:
	cp (hl)			;a32b   ; ¿es esta?
	jr z,direccion_A331		;a32c
	dec hl			;a32e
	djnz direccion_A32B		;a32f
direccion_A331:
	ld a,b			;a331
	pop hl			;a332
	pop bc			;a333
	ret			;a334
direccion_teclado:		; Los cursores
	di			;a335
	in a,(0aah)		;a336
	and 0f0h		;a338
	or 008h		;a33a   ; la fila 8: los cursores
	out (0aah),a		;a33c
	in a,(0a9h)		;a33e   ; que cursores
	ei			;a340
	and 0f0h		;a341
	push bc			;a343
	push hl			;a344
	ld hl,0a35bh		;a345   ; la misma tabla, para las teclas
	ld b,008h		;a348
direccion_teclado_A34A:
	cp (hl)			;a34a   ; ¿es esta?
	jr z,direccion_teclado_A350		;a34b
	dec hl			;a34d
	djnz direccion_teclado_A34A		;a34e
direccion_teclado_A350:
	ld a,b			;a350
	pop hl			;a351
	pop bc			;a352
	ret			;a353

; ----------------------------------------------------------------------
; DATOS cursores: Los cuatro cursores apretados, en cada una de las ocho
;   direcciones
;   0xa354..0xa35c  (8 bytes)
DATA_cursores:
	defb 0d0h,050h,070h,030h,0b0h,0a0h,0e0h,0c0h	; a354  .Pp0....

; ----------------------------------------------------------------------
; DATOS mandos: Lo mismo, con el mando
;   0xa35c..0xa364  (8 bytes)
DATA_mandos:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; a35c  ........

; ======================================================================
; CODIGO 0xa364..0xa36f  (11 bytes)
; ======================================================================


fila_teclado:		; La fila A del teclado
	ld c,a			;a364
	in a,(0aah)		;a365   ; el puerto AAh: que fila
	and 0f0h		;a367
	add a,c			;a369
	out (0aah),a		;a36a
	in a,(0a9h)		;a36c   ; el puerto A9h: sus teclas, a 0 las apretadas
	ret			;a36e

; ----------------------------------------------------------------------
; DATOS colores: Los 14 colores de cada uno de los seis escenarios
;   0xa36f..0xa417  (168 bytes)
DATA_colores:
	defb 000h,000h,074h,004h,007h,000h,077h,007h,070h,000h,051h,001h,027h,006h,050h,005h,040h,004h,070h,007h,070h,004h,011h,004h,000h,005h,055h,005h	; a36f  ..t...w.p.Q.'.P.@.p.p.....U.
	defb 000h,000h,074h,004h,070h,000h,070h,007h,070h,000h,077h,007h,070h,000h,007h,007h,040h,004h,070h,007h,070h,004h,000h,005h,004h,007h,055h,005h	; a38b  ..t.p.p.p.w.p...@.p.p.....U.
	defb 000h,000h,074h,004h,070h,007h,074h,004h,077h,007h,074h,004h,007h,000h,070h,000h,050h,000h,070h,007h,000h,004h,000h,005h,000h,006h,055h,005h	; a3a7  ..t.p.t.w.t...p.P.p.......U.
	defb 000h,000h,000h,005h,070h,000h,000h,005h,077h,007h,000h,005h,074h,004h,074h,004h,050h,000h,070h,007h,070h,004h,074h,006h,007h,000h,055h,005h	; a3c3  ....p...w...t.t.P.p.p.t...U.
	defb 000h,000h,070h,007h,077h,007h,074h,004h,077h,007h,074h,004h,007h,000h,070h,000h,050h,000h,070h,007h,007h,007h,074h,006h,070h,004h,055h,005h	; a3df  ..p.w.t.w.t...p.P.p...t.p.U.
	defb 000h,000h,074h,004h,007h,000h,070h,007h,077h,007h,070h,007h,050h,000h,007h,007h,070h,004h,070h,007h,060h,003h,050h,002h,000h,004h,055h,005h	; a3fb  ..t...p.w.p.P...p.p.`.P...U.

; ----------------------------------------------------------------------
; DATOS marcador: Las cuatro filas de arriba, con SCORE, STAGE y SUM
;   0xa417..0xa497  (128 bytes)
DATA_marcador:
	defb 020h,053h,043h,04fh,052h,045h,020h,020h,020h,020h,020h,001h,002h,002h,002h,002h,002h,002h,002h,002h,002h,003h,020h,053h,054h,041h,047h,045h,020h,030h,020h,020h	; a417   SCORE     ........... STAGE 0  
	defb 020h,020h,030h,030h,030h,030h,030h,030h,030h,030h,020h,004h,020h,020h,020h,020h,020h,020h,020h,020h,020h,005h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; a437    00000000 .         .          
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,004h,020h,020h,020h,020h,020h,020h,020h,020h,020h,005h,020h,053h,055h,04dh,020h,03dh,020h,030h,020h,020h	; a457             .         . SUM = 0  
	defb 020h,009h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00bh,006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,008h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; a477   .....................          

; ----------------------------------------------------------------------
; DATOS nombres: Los nombres de los seis escenarios, en dos renglones de nueve
;   letras
;   0xa497..0xa503  (108 bytes)
DATA_nombres:
	defb 053h,055h,04dh,027h,053h,020h,020h,020h,020h	; a497  SUM'S    
	defb 041h,044h,056h,045h,04eh,054h,055h,052h,045h	; a4a0  ADVENTURE
	defb 020h,054h,045h,053h,054h,020h,020h,020h,020h	; a4a9   TEST    
	defb 020h,020h,044h,052h,049h,056h,045h,052h,020h	; a4b2    DRIVER 
	defb 020h,042h,041h,054h,054h,04ch,045h,020h,020h	; a4bb   BATTLE  
	defb 020h,020h,057h,04fh,052h,04bh,045h,052h,020h	; a4c4    WORKER 
	defb 04dh,041h,053h,04bh,045h,044h,020h,020h,020h	; a4cd  MASKED   
	defb 052h,049h,044h,045h,052h,020h,053h,055h,04dh	; a4d6  RIDER SUM
	defb 04fh,053h,041h,04dh,055h,043h,048h,041h,04eh	; a4df  OSAMUCHAN
	defb 053h,049h,04fh,048h,049h,047h,041h,052h,049h	; a4e8  SIOHIGARI
	defb 053h,055h,04dh,04dh,041h,052h,049h,04eh,045h	; a4f1  SUMMARINE
	defb 020h,020h,020h,037h,030h,037h,020h,020h,020h	; a4fa     707   

; ----------------------------------------------------------------------
; DATOS dibujos_donde: Donde estan los dibujos de cada escenario, en la VRAM
;   0xa503..0xa50f  (12 bytes)
DATA_dibujos_donde:
	defw 09000h,095c0h,09b80h,0a140h,0a700h,0acc0h	; a503

; ----------------------------------------------------------------------
; DATOS decorados_donde: Y sus decorados
;   0xa50f..0xa51b  (12 bytes)
DATA_decorados_donde:
	defw 0b280h,0b500h,0b780h,0ba00h,0bc80h,0bf00h	; a50f

; ----------------------------------------------------------------------
; DATOS musicas: Que musica lleva cada uno
;   0xa51b..0xa521  (6 bytes)
DATA_musicas:
	defb 000h,004h,002h,005h,003h,001h	; a51b

; ----------------------------------------------------------------------
; DATOS enemigos_alto: Lo que suben y bajan sus enemigos
;   0xa521..0xa527  (6 bytes)
DATA_enemigos_alto:
	defb 001h,002h,001h,003h,001h,002h	; a521

; ----------------------------------------------------------------------
; DATOS enemigos_lado: Lo que corren
;   0xa527..0xa52d  (6 bytes)
DATA_enemigos_lado:
	defb 001h,001h,002h,001h,003h,003h	; a527

; ----------------------------------------------------------------------
; DATOS enemigos_cuantos: Y cuantos son, segun se vaya por el primero o por el
;   sexto
;   0xa52d..0xa533  (6 bytes)
DATA_enemigos_cuantos:
	defb 003h,003h,004h,006h,008h,00ah	; a52d

; ----------------------------------------------------------------------
; DATOS t_game_over: "GAME OVER"
;   0xa533..0xa548  (21 bytes)
DATA_t_game_over:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,047h,041h,04dh,045h	; a533              GAME
	defb 020h,04fh,056h,045h,052h	; a543

; ----------------------------------------------------------------------
; DATOS t_continue: "CONTINUE なし": no hay
;   0xa548..0xa55e  (22 bytes)
DATA_t_continue:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,043h,04fh,04eh,054h,049h	; a548             CONTI
	defb 04eh,055h,045h,020h,010h,011h	; a558

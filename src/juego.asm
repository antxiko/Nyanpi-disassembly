; ==========================================================================
; Nyanpi - Nyanpi: el juego (modulo 20) (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x40c8  (200 bytes)
; ======================================================================


entrada:		; Aqui salta DMSYS al cargar el modulo
	jp arranca		;4000   ; arranca: Prepara la pantalla, trae los dibujos y las rondas, y mira hasta donde se ha llegado
probar_ronda:		; Lo que llama el editor con PLAY: jugar la ronda que se esta haciendo
	call pon_interrupcion		;4003   ; pon_interrupcion: El gancho de cada cuadro, a la interrupcion del juego
	di			;4006   ; callado mientras se prepara
	ld hl,06142h		;4007   ; todo a negro
	ld de,0d105h		;400a   ; 0xD105 los 16 colores que se ven
	ld bc,00020h		;400d
	ldir		;4010
	call pon_colores		;4012   ; pon_colores: Los 16 colores
	call pon_dibujos		;4015   ; pon_dibujos: Los dibujos de los sprites: 54, y lo demas a cero
	ld a,0d8h		;4018
	ld (0d700h),a		;401a   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;401d
	ld (0d103h),a		;401f   ; 0xD103 cuantos sprites van en este cuadro
	call espera_cuadro		;4022   ; espera_cuadro: Espera un cuadro
	ld a,005h		;4025
	ld (0d790h),a		;4027   ; 0xD790 en que parte esta el juego
	ld hl,04286h		;402a   ; a donde volver al acabar la prueba: quita la interrupcion y vuelve al editor
	push hl			;402d
	ld (0d793h),sp		;402e   ; se guarda la pila, para salir desde cualquier sitio
	jp parte		;4032   ; parte: Salta a la parte del juego que diga D790
arranca:		; Prepara la pantalla, trae los dibujos y las rondas, y mira hasta donde se ha llegado
	di			;4035
	ld sp,0d000h		;4036
	call 0c00ch		;4039   ; DMSYS: la memoria en la pagina 0
	call pon_pantalla		;403c   ; pon_pantalla: SCREEN 5, con sprites de 16 x 16
	ld hl,06142h		;403f   ; 0x6142 Todo negro
	ld de,0d105h		;4042   ; 0xD105 los 16 colores que se ven
	ld bc,00020h		;4045
	ldir		;4048
	call pon_colores		;404a   ; pon_colores: Los 16 colores
	call carga_rondas		;404d   ; carga_rondas: Las 40 rondas, a la VRAM
	call carga_dibujos		;4050   ; carga_dibujos: Los dibujos a la pantalla escondida y la portada de elegir gato, comprimida, a la VRAM
	call lee_ronda		;4053   ; lee_ronda: Lee del disco hasta donde se llego
	jr nc,arranca_4062		;4056   ; ¿habia algo guardado?
	ld hl,00101h		;4058   ; si no, por la ronda 1
	ld (0d791h),hl		;405b   ; 0xD791 la ronda
	xor a			;405e
	ld (0d796h),a		;405f   ; 0xD796 hasta que ronda se ha llegado
arranca_4062:
	jr a_la_portada_4072		;4062
a_la_portada:		; Volver a la portada
	ld hl,06142h		;4064   ; 0x6142 Todo negro
	ld de,0d105h		;4067   ; 0xD105 los 16 colores que se ven
	ld bc,00020h		;406a
	ldir		;406d
	call pon_colores		;406f   ; pon_colores: Los 16 colores
a_la_portada_4072:
	di			;4072   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;4073   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;4076
	inc c			;4077
	ld a,(0ffe7h)		;4078   ; 0xFFE7 copia de R#8
	or 020h		;407b   ; bit 5: el color 0 tambien se pinta
	and 0fdh		;407d   ; bit 1: sprites encendidos
	ld (0ffe7h),a		;407f   ; 0xFFE7 copia de R#8
	out (c),a		;4082
	ld a,088h		;4084   ; R#8: sprites si o no
	out (c),a		;4086
	ld a,001h		;4088
	ld (0f3e6h),a		;408a   ; 0xF3E6 copia de R#7
	out (c),a		;408d
	ld a,087h		;408f   ; R#7: el borde, de color 1
	out (c),a		;4091
	xor a			;4093
	ld b,a			;4094
	ld hl,0d000h		;4095   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
a_la_portada_4098:
	ld (hl),a			;4098
	inc hl			;4099
	djnz a_la_portada_4098		;409a   ; 512 bytes: tareas y variables, a cero
a_la_portada_409C:
	ld (hl),a			;409c
	inc hl			;409d
	djnz a_la_portada_409C		;409e
	ld a,0d8h		;40a0   ; un solo sprite, fuera de la pantalla
	ld (0d700h),a		;40a2   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;40a5
	ld (0d103h),a		;40a7   ; 0xD103 cuantos sprites van en este cuadro
	call pon_interrupcion		;40aa   ; pon_interrupcion: El gancho de cada cuadro, a la interrupcion del juego
	ld hl,06c7ah		;40ad   ; donde estan las musicas del juego
	ld a,003h		;40b0   ; 3: las tablas
	call 0012ah		;40b2   ; DMSYS: donde estan los sonidos
	call 00124h		;40b5   ; DMSYS: callar la musica
	xor a			;40b8
	ld (0d797h),a		;40b9   ; 0xD797 que gato va: de la 0 a la 7
	ld (0d790h),a		;40bc   ; 0xD790 en que parte esta el juego
parte:		; Salta a la parte del juego que diga D790
	ld a,(0d790h)		;40bf   ; 0xD790 en que parte esta el juego
	ld hl,040c8h		;40c2   ; 0x40C8 Las siete partes
	jp salta_tabla		;40c5   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS partes: Las siete partes: portada, cartel, partida, nombres, editor,
;   prueba y elegir gato
;   0x40c8..0x40d6  (14 bytes)
DATA_partes:
	defw 05a56h,05a05h,040d6h,05df2h,05de6h,040d6h,05d4bh	; 40c8

; ======================================================================
; CODIGO 0x40d6..0x42f5  (543 bytes)
; ======================================================================


empieza_ronda:		; Trae el mapa de la ronda, lo pinta y pone al gato
	xor a			;40d6   ; borra las tareas
	ld b,a			;40d7
	ld hl,0d000h		;40d8   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
empieza_ronda_40DB:
	ld (hl),a			;40db
	inc hl			;40dc
	djnz empieza_ronda_40DB		;40dd
empieza_ronda_40DF:
	ld (hl),a			;40df
	inc hl			;40e0
	djnz empieza_ronda_40DF		;40e1
	ld a,0ffh		;40e3   ; como si no se apretara nada
	ld (0d126h),a		;40e5   ; 0xD126 las teclas del cuadro anterior
	ld a,(0d795h)		;40e8   ; 0xD795 las banderas de la partida
	and 0c0h		;40eb   ; solo se guardan bit 7 y bit 6
	ld (0d795h),a		;40ed   ; 0xD795 las banderas de la partida
	ld hl,06c5ah		;40f0   ; la primera fila: el rotulo "*NYAN PUZZLE  ROUND 00"
	ld de,0d200h		;40f3   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	ld bc,00020h		;40f6
	ldir		;40f9
	ld a,(0d790h)		;40fb   ; 0xD790 en que parte esta el juego
	cp 005h		;40fe   ; en la prueba, el mapa sale de la memoria del editor
	jr nz,empieza_ronda_410C		;4100
	ld hl,0b000h		;4102   ; 0xB000 el mapa que se esta haciendo en el editor
	ld bc,002e0h		;4105
	ldir		;4108
	jr empieza_ronda_4135		;410a
empieza_ronda_410C:
	ld a,(0d791h)		;410c   ; 0xD791 la ronda
	sub 001h		;410f   ; las rondas cuentan desde 1
	ld h,a			;4111
	add a,a			;4112   ; 768 bytes cada una: 0x300
	add a,h			;4113
	ld h,a			;4114
	ld l,000h		;4115
	ld de,00000h		;4117   ; las del disco empiezan en 0x10000 de la VRAM
	ld a,(0d795h)		;411a   ; 0xD795 las banderas de la partida
	bit 7,a		;411d
	jr z,empieza_ronda_4124		;411f
	ld de,0c000h		;4121   ; y las del usuario, en 0x1C000
empieza_ronda_4124:
	add hl,de			;4124
	call vram_lee_alta		;4125   ; vram_lee_alta: Para leer de los 64 KB de arriba
	ld hl,0d220h		;4128   ; las 23 filas que quedan
	ld b,000h		;412b
	inir		;412d
	inir		;412f
	ld b,0e0h		;4131
	inir		;4133
empieza_ronda_4135:
	call pinta_ronda		;4135   ; pinta_ronda: Pinta el mapa, busca al gato y cuenta los ovillos
	ld a,(0d790h)		;4138   ; 0xD790 en que parte esta el juego
	cp 005h		;413b
	jr nz,empieza_ronda_414D		;413d
	ld hl,042f5h		;413f   ; "TEST PLAY"
	ld de,01100h		;4142
	ld bc,00901h		;4145
	call pon_rotulo		;4148   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	jr empieza_ronda_4156		;414b
empieza_ronda_414D:
	ld de,01800h		;414d
	ld a,(0d792h)		;4150   ; 0xD792 la ronda, para escribirla
	call pon_numero		;4153   ; pon_numero: Escribe un numero de dos cifras
empieza_ronda_4156:
	ld de,01d00h		;4156
	ld a,(0d128h)		;4159   ; 0xD128 cuantos ovillos quedan, para escribirlo
	call pon_numero		;415c   ; pon_numero: Escribe un numero de dos cifras
	ld hl,04322h		;415f   ; la tarea 0: el gato
	ld (0d000h),hl		;4162   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
	ld ix,0d000h		;4165   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
	call aparece		;4169   ; aparece la pantalla
	ld a,002h		;416c   ; la musica de la partida
	call 0012dh		;416e   ; DMSYS: tocar un sonido
	ei			;4171
bucle:		; Un cuadro de la partida
	call tareas		;4172   ; tareas: Llama a las ocho tareas: el gato y los tornos
	ld a,(0d103h)		;4175   ; el sprite de detras del ultimo se pone fuera
	add a,a			;4178
	add a,a			;4179
	ld e,a			;417a
	ld d,000h		;417b
	ld hl,0d700h		;417d   ; 0xD700 los sprites: Y, X y dibujo
	add hl,de			;4180
	ld (hl),0d8h		;4181   ; D8h: el VDP no mira mas sprites
	call parpadean		;4183   ; parpadean: Mientras queden ovillos, cambia los colores cada 16 cuadros
	call mira_escape		;4186   ; mira_escape: STOP, a la portada; ESC, la ronda otra vez
	ld hl,0d795h		;4189   ; 0xD795 las banderas de la partida
	bit 4,(hl)		;418c   ; ¿ya se ha acabado la ronda?
	jr z,bucle_espera		;418e   ; bucle_espera: Espera a que la interrupcion pinte
	res 4,(hl)		;4190
	ld a,0d8h		;4192
	ld (0d700h),a		;4194   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;4197
	ld (0d103h),a		;4199   ; 0xD103 cuantos sprites van en este cuadro
	call desaparece		;419c   ; desaparece: A negro
	ld a,001h		;419f
	ld (0d790h),a		;41a1   ; la parte 1: el cartel de la siguiente
	jp parte		;41a4   ; parte: Salta a la parte del juego que diga D790
bucle_espera:		; Espera a que la interrupcion pinte
	ld a,0ffh		;41a7
	ld (0d100h),a		;41a9   ; 0xD100 si se espera al cuadro: la interrupcion lo pone a cero
	ld hl,0d101h		;41ac   ; 0xD101 la cuenta de cuadros
	inc (hl)			;41af
	ei			;41b0
bucle_espera_41B1:
	ld hl,0d102h		;41b1   ; 0xD102 otra cuenta de cuadros
	inc (hl)			;41b4
	ld a,(0d100h)		;41b5   ; lo pondra a cero la interrupcion
	or a			;41b8
	jr nz,bucle_espera_41B1		;41b9
	jp bucle		;41bb   ; bucle: Un cuadro de la partida
espera_cuadro:		; Espera un cuadro
	push hl			;41be
	ld a,0ffh		;41bf
	ld (0d100h),a		;41c1   ; 0xD100 si se espera al cuadro: la interrupcion lo pone a cero
	ld hl,0d101h		;41c4   ; 0xD101 la cuenta de cuadros
	inc (hl)			;41c7
	ei			;41c8
espera_cuadro_41C9:
	ld hl,0d102h		;41c9   ; 0xD102 otra cuenta de cuadros
	inc (hl)			;41cc
	ld a,(0d100h)		;41cd   ; 0xD100 si se espera al cuadro: la interrupcion lo pone a cero
	or a			;41d0
	jr nz,espera_cuadro_41C9		;41d1
	pop hl			;41d3
	ret			;41d4
parpadean:		; Mientras queden ovillos, cambia los colores cada 16 cuadros
	ld a,(0d127h)		;41d5   ; 0xD127 cuantos ovillos quedan
	or a			;41d8   ; si no queda ninguno, ya no parpadea
	ret z			;41d9
	ld a,(0d101h)		;41da   ; 0xD101 la cuenta de cuadros
	and 00fh		;41dd   ; una vez cada 16 cuadros
	ret nz			;41df
	ld a,(0d795h)		;41e0   ; 0xD795 las banderas de la partida
	and 004h		;41e3   ; dos juegos de colores, por turnos
	sla a		;41e5
	sla a		;41e7
	sla a		;41e9
	ld e,a			;41eb
	ld d,000h		;41ec
	ld hl,06106h		;41ee
	add hl,de			;41f1
	ld de,0d109h		;41f2   ; 0xD109 los colores 2 a 7
	ld bc,0000ch		;41f5
	ldir		;41f8
	ld a,(0d795h)		;41fa   ; 0xD795 las banderas de la partida
	or 001h		;41fd   ; que se ponga en la interrupcion
	xor 004h		;41ff
	ld (0d795h),a		;4201   ; 0xD795 las banderas de la partida
	ret			;4204
mira_escape:		; STOP, a la portada; ESC, la ronda otra vez
	di			;4205
	ld a,007h		;4206   ; la fila 7: ESC, TAB, STOP
	call fila_teclado		;4208   ; fila_teclado: Lee la fila A del teclado
	bit 4,a		;420b   ; ¿STOP?
	jr nz,mira_escape_4235		;420d
	call 00124h		;420f   ; DMSYS: callar la musica
	call desaparece		;4212   ; desaparece: A negro
	ld a,0d8h		;4215
	ld (0d700h),a		;4217   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;421a
	ld (0d103h),a		;421c   ; 0xD103 cuantos sprites van en este cuadro
	call espera_cuadro		;421f   ; espera_cuadro: Espera un cuadro
	ld a,(0d790h)		;4222   ; 0xD790 en que parte esta el juego
	cp 005h		;4225
	jr nz,mira_escape_422E		;4227
mira_escape_4229:
	ld sp,(0d793h)		;4229   ; en la prueba, al editor
	ret			;422d
mira_escape_422E:
	pop hl			;422e
	call quita_interrupcion		;422f   ; quita_interrupcion: Deja el gancho que habia: para leer el disco
	jp a_la_portada		;4232   ; a_la_portada: Volver a la portada
mira_escape_4235:
	bit 2,a		;4235   ; ¿ESC?
	ret nz			;4237
	call 00124h		;4238   ; DMSYS: callar la musica
	call desaparece		;423b   ; desaparece: A negro
	ld a,0d8h		;423e
	ld (0d700h),a		;4240   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;4243
	ld (0d103h),a		;4245   ; 0xD103 cuantos sprites van en este cuadro
	call espera_cuadro		;4248   ; espera_cuadro: Espera un cuadro
	ld a,(0d790h)		;424b   ; 0xD790 en que parte esta el juego
	cp 005h		;424e
	jr z,mira_escape_4229		;4250   ; y en la prueba, lo mismo que STOP
	pop hl			;4252
	ld a,001h		;4253   ; la parte 1: el cartel, y la misma ronda
	ld (0d790h),a		;4255   ; 0xD790 en que parte esta el juego
	jp parte		;4258   ; parte: Salta a la parte del juego que diga D790
fila_teclado:		; Lee la fila A del teclado
	push af			;425b
	ld a,(0fcc1h)		;425c   ; 0xFCC1 EXPTBL: que ranuras estan divididas
	push af			;425f
	pop iy		;4260
	ld ix,00141h		;4262
	pop af			;4266
	jp 0001ch		;4267   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llamar a otra ranura
gancho_viejo:		; Llamar al gancho que habia. Nadie la llama
	ld hl,interrupcion_42E0		;426a
	jp (hl)			;426d
pon_interrupcion:		; El gancho de cada cuadro, a la interrupcion del juego
	ld hl,0fd9fh		;426e   ; 0xFD9F el gancho de cada cuadro
	ld de,interrupcion_42E0		;4271   ; se guarda el gancho que habia
	ld bc,00005h		;4274
	ldir		;4277
	di			;4279
	ld a,0c3h		;427a   ; un `jp`
	ld (0fd9fh),a		;427c   ; 0xFD9F el gancho de cada cuadro
	ld hl,interrupcion		;427f
	ld (0fda0h),hl		;4282   ; 0xFDA0 a donde salta el gancho de cada cuadro
	ret			;4285
quita_interrupcion:		; Deja el gancho que habia: para leer el disco
	di			;4286
	ld hl,interrupcion_42E0		;4287
	ld de,0fd9fh		;428a   ; 0xFD9F el gancho de cada cuadro
	ld bc,00005h		;428d
	ldir		;4290
	ret			;4292
interrupcion:		; Sprites, colores, dibujos y musica, en cada cuadro
	di			;4293
	push af			;4294
	push bc			;4295
	push de			;4296
	push hl			;4297
	push ix		;4298
	push iy		;429a
	exx			;429c
	ex af,af'			;429d
	push af			;429e
	push bc			;429f
	push de			;42a0
	push hl			;42a1
	ld a,(0d100h)		;42a2   ; 0xD100 si se espera al cuadro: la interrupcion lo pone a cero
	or a			;42a5   ; ¿la partida espera?
	jr z,interrupcion_42C1		;42a6
	xor a			;42a8
	ld (0d100h),a		;42a9   ; 0xD100 si se espera al cuadro: la interrupcion lo pone a cero
	call pinta_sprites		;42ac   ; los sprites
	ld hl,0d795h		;42af   ; 0xD795 las banderas de la partida
	bit 0,(hl)		;42b2   ; ¿hay colores nuevos?
	jr z,interrupcion_42BE		;42b4
	ld hl,0d795h		;42b6   ; 0xD795 las banderas de la partida
	res 0,(hl)		;42b9
	call pon_colores		;42bb   ; pon_colores: Los 16 colores
interrupcion_42BE:
	call cambia_dibujos		;42be   ; los dibujos que cambian
interrupcion_42C1:
	ld a,(0c018h)		;42c1   ; la ranura de la memoria
	push af			;42c4
	pop iy		;42c5
	ld ix,00121h		;42c7
	call 0c042h		;42cb   ; la musica, dentro de DMSYS
	pop hl			;42ce
	pop de			;42cf
	pop bc			;42d0
	pop af			;42d1
	exx			;42d2
	ex af,af'			;42d3
	pop iy		;42d4
	pop ix		;42d6
	pop hl			;42d8
	pop de			;42d9
	pop bc			;42da
	pop af			;42db
	ei			;42dc
	jp interrupcion_42E0		;42dd   ; y despues, el gancho que habia
interrupcion_42E0:
	nop			;42e0   ; cinco bytes: aqui se copia el gancho que hubiera
	nop			;42e1
	nop			;42e2
	nop			;42e3
	nop			;42e4
	nop			;42e5
pon_borde:		; El color del borde. Nadie la llama
	push bc			;42e6
	ld b,a			;42e7
	ld a,(0c017h)		;42e8   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;42eb
	inc c			;42ec
	out (c),b		;42ed
	ld a,087h		;42ef
	out (c),a		;42f1
	pop bc			;42f3
	ret			;42f4

; ----------------------------------------------------------------------
; DATOS test_play: "TEST PLAY"
;   0x42f5..0x42fe  (9 bytes)
DATA_test_play:
	defb 054h,045h,053h,054h,020h,050h,04ch,041h,059h	; 42f5  TEST PLAY

; ======================================================================
; CODIGO 0x42fe..0x4bae  (2224 bytes)
; ======================================================================


tareas:		; Llama a las ocho tareas: el gato y los tornos
	ld ix,0d000h		;42fe   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
	ld b,008h		;4302   ; ocho tareas
tareas_4304:
	ld e,(ix+000h)		;4304   ; la rutina de la tarea
	ld d,(ix+001h)		;4307   ; y su parte alta
	ld a,d			;430a   ; rutina 0: libre
	or a			;430b
	jr z,tareas_vuelta_431A		;430c
	push ix		;430e
	push bc			;4310
	ld hl,tareas_vuelta		;4311   ; a donde vuelve cada tarea
	push hl			;4314
	ex de,hl			;4315
	jp (hl)			;4316
tareas_vuelta:		; Aqui vuelve cada tarea
	pop bc			;4317
	pop ix		;4318
tareas_vuelta_431A:
	ld de,00020h		;431a   ; 32 bytes por tarea
	add ix,de		;431d
	djnz tareas_4304		;431f
	ret			;4321
gato:		; El gato: lee las teclas y sigue por donde iba
	push ix		;4322
	call lee_teclas		;4324   ; lee_teclas: Las teclas, y cuales acaban de apretarse
	pop ix		;4327
	bit 7,(ix+002h)		;4329   ; la primera vez
	jr nz,gato_4340		;432d
	ld hl,gato_anda		;432f
	ld (ix+010h),l		;4332   ; el paso en el que esta
	ld (ix+011h),h		;4335   ; y su parte alta
	ld (ix+017h),000h		;4338   ; los cuadros que lleva quieto
	set 7,(ix+002h)		;433c   ; ¿ya ha empezado?
gato_4340:
	ld l,(ix+010h)		;4340   ; el paso en el que esta
	ld h,(ix+011h)		;4343   ; y su parte alta
	jp (hl)			;4346
gato_salta:		; Quieto con el boton de saltar apretado: elige hacia donde
	ld a,(0c024h)		;4347   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 0,a		;434a   ; con arriba o abajo apretados
	jr z,gato_salta_4352		;434c
	bit 5,a		;434e   ; ¿la barra, Z o el boton 2?
	jr nz,gato_salta_nada		;4350   ; el boton de saltar se ha soltado
gato_salta_4352:
	cpl			;4352
	and 00ch		;4353   ; izquierda o derecha
	jr z,gato_salta_4393		;4355
	srl a		;4357   ; 1, a la izquierda
	srl a		;4359
	and 001h		;435b
	ld b,a			;435d
	ld a,(ix+002h)		;435e   ; como esta: mira a la izquierda, da un paso, salta
	and 0feh		;4361
	or b			;4363
	ld (ix+002h),a		;4364   ; como esta: mira a la izquierda, da un paso, salta
	ld a,(ix+002h)		;4367   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;436a
	add a,a			;436c   ; el dibujo de saltar: 8 o 10
	add a,008h		;436d
	ld (ix+012h),a		;436f   ; que dibujo lleva
	ld (ix+00ah),000h		;4372   ; lo que se mueve en X
	ld (ix+00ch),0feh		;4376   ; sube dos puntos por cuadro
	ld hl,gato_sube		;437a
	ld (ix+010h),l		;437d   ; el paso en el que esta
	ld (ix+011h),h		;4380   ; y su parte alta
	ld (ix+018h),00dh		;4383   ; durante 13 cuadros
	res 3,(ix+002h)		;4387   ; ¿ha tropezado al subir?
	ld a,010h		;438b   ; el ruido de saltar
	call 0012dh		;438d   ; DMSYS: tocar un sonido
	jp gato_sube		;4390   ; gato_sube: Subiendo
gato_salta_4393:
	ld a,(ix+002h)		;4393   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;4396   ; agachado, listo para saltar
	add a,00ch		;4398
	ld (ix+012h),a		;439a   ; que dibujo lleva
	jp gato_pinta		;439d   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_salta_nada:		; Lo ha soltado: se queda como estaba
	ld hl,gato_anda		;43a0
	ld (ix+010h),l		;43a3   ; el paso en el que esta
	ld (ix+011h),h		;43a6   ; y su parte alta
	ld a,(ix+013h)		;43a9   ; el dibujo que llevaba
	ld (ix+012h),a		;43ac   ; que dibujo lleva
	ld (ix+017h),000h		;43af   ; los cuadros que lleva quieto
	jp gato_anda		;43b3   ; gato_anda: De pie: anda, empuja, coge, sale o se cae
gato_sube:		; Subiendo
	dec (ix+018h)		;43b6   ; los cuadros que le quedan de subir
	ld a,(ix+018h)		;43b9   ; los cuadros que le quedan de subir
	and 003h		;43bc   ; solo mira cada cuatro cuadros
	jp nz,gato_sube_cuenta		;43be   ; gato_sube_cuenta: ¿Se acaba la subida?
	ld a,(ix+002h)		;43c1   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;43c4
	add a,a			;43c6   ; 1 o -1
	sub 001h		;43c7
	neg		;43c9
	ld (ix+00ah),a		;43cb   ; lo que se mueve en X
	call choca		;43ce   ; choca: Mira que casillas tiene delante y debajo, o encima
	ld (ix+00ah),000h		;43d1   ; no se mueve de lado mientras sube
	bit 0,(ix+003h)		;43d5   ; ¿choca de lado?
	jr z,gato_sube_43E8		;43d9
	set 3,(ix+002h)		;43db   ; hay algo al lado: el borde de una plataforma
	bit 1,(ix+003h)		;43df   ; ¿choca por arriba o pisa?
	jr nz,gato_sube_cuenta_442A		;43e3
	jp gato_sube_cuenta		;43e5   ; gato_sube_cuenta: ¿Se acaba la subida?
gato_sube_43E8:
	bit 3,(ix+002h)		;43e8   ; ¿habia algo al lado hace un momento?
	jp nz,gato_sobre_borde		;43ec   ; gato_sobre_borde: Ha encontrado un borde: se mete en el
	bit 1,(ix+003h)		;43ef   ; ¿choca por arriba o pisa?
	jr nz,gato_sube_cuenta_442A		;43f3
	jp gato_sube_cuenta		;43f5   ; gato_sube_cuenta: ¿Se acaba la subida?
gato_sobre_borde:		; Ha encontrado un borde: se mete en el
	ld hl,gato_avanza		;43f8   ; ya no: ha pasado el borde
	ld (ix+010h),l		;43fb   ; el paso en el que esta
	ld (ix+011h),h		;43fe   ; y su parte alta
	ld (ix+019h),009h		;4401   ; los cuadros que le quedan en lo alto
	ld a,(ix+002h)		;4405   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;4408
	add a,a			;440a
	sub 001h		;440b
	neg		;440d
	ld (ix+00ah),a		;440f   ; lo que se mueve en X
	ld (ix+00ch),000h		;4412   ; lo que se mueve en Y
	ld a,(ix+002h)		;4416   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;4419
	add a,00eh		;441b
	ld (ix+012h),a		;441d   ; que dibujo lleva
	jp gato_avanza		;4420   ; gato_avanza: Entra en el borde, ocho puntos
gato_sube_cuenta:		; ¿Se acaba la subida?
	ld a,(ix+018h)		;4423   ; los cuadros que le quedan de subir
	or a			;4426
	jp nz,gato_pinta		;4427   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_sube_cuenta_442A:
	ld hl,gato_arriba		;442a
	ld (ix+010h),l		;442d   ; el paso en el que esta
	ld (ix+011h),h		;4430   ; y su parte alta
	ld (ix+019h),005h		;4433   ; cinco cuadros arriba
	ld (ix+00ch),000h		;4437   ; lo que se mueve en Y
gato_arriba:		; En lo mas alto, cinco cuadros quieto
	dec (ix+019h)		;443b   ; los cuadros que le quedan en lo alto
	ld a,(ix+019h)		;443e   ; los cuadros que le quedan en lo alto
	or a			;4441
	jp nz,gato_pinta		;4442   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
	ld (ix+00ah),000h		;4445   ; lo que se mueve en X
	ld (ix+00ch),002h		;4449   ; y a probar si hay suelo
	ld (ix+00eh),000h		;444d   ; la casilla que tiene de lado
	call choca		;4451   ; choca: Mira que casillas tiene delante y debajo, o encima
	bit 1,(ix+003h)		;4454   ; ¿choca por arriba o pisa?
	jr z,gato_a_caer		;4458   ; gato_a_caer: Nada debajo: a caer
	ld (ix+00ch),000h		;445a   ; lo que se mueve en Y
	ld (ix+00dh),000h		;445e   ; quieto en el suelo
	ld hl,gato_anda		;4462
	ld (ix+010h),l		;4465   ; el paso en el que esta
	ld (ix+011h),h		;4468   ; y su parte alta
	ld a,(ix+002h)		;446b   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;446e
	add a,a			;4470
	add a,a			;4471
	ld (ix+012h),a		;4472   ; que dibujo lleva
	ld (ix+017h),000h		;4475   ; los cuadros que lleva quieto
	jp gato_anda		;4479   ; gato_anda: De pie: anda, empuja, coge, sale o se cae
gato_a_caer:		; Nada debajo: a caer
	ld hl,gato_cae		;447c
	ld (ix+010h),l		;447f   ; el paso en el que esta
	ld (ix+011h),h		;4482   ; y su parte alta
	ld a,(ix+002h)		;4485   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;4488
	add a,a			;448a
	add a,a			;448b
	ld (ix+013h),a		;448c   ; el dibujo que llevaba
	ld (ix+016h),005h		;448f   ; cinco cuadros antes de caer
	jp gato_cae		;4493   ; gato_cae: Cayendo
gato_avanza:		; Entra en el borde, ocho puntos
	dec (ix+019h)		;4496   ; los cuadros que le quedan en lo alto
	ld a,(ix+019h)		;4499   ; los cuadros que le quedan en lo alto
	or a			;449c
	jr z,gato_avanza_44AA		;449d
	and 007h		;449f
	jp nz,gato_pinta		;44a1   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
	call choca		;44a4   ; choca: Mira que casillas tiene delante y debajo, o encima
	jp gato_pinta		;44a7   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_avanza_44AA:
	ld (ix+00ah),000h		;44aa   ; lo que se mueve en X
	ld (ix+00ch),000h		;44ae   ; lo que se mueve en Y
	ld hl,gato_anda		;44b2
	ld (ix+010h),l		;44b5   ; el paso en el que esta
	ld (ix+011h),h		;44b8   ; y su parte alta
	ld a,(ix+002h)		;44bb   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;44be
	add a,a			;44c0
	add a,a			;44c1
	ld (ix+012h),a		;44c2   ; que dibujo lleva
	ld (ix+017h),000h		;44c5   ; los cuadros que lleva quieto
	jp gato_anda		;44c9   ; gato_anda: De pie: anda, empuja, coge, sale o se cae
gato_sentado:		; Quieto mucho rato: se sienta y mueve la cola
	ld a,(0c024h)		;44cc   ; 0xC024 las teclas y los botones, sin apretar a 1
	cpl			;44cf   ; ¿alguna tecla?
	and 03fh		;44d0
	jr z,gato_sentado_44EA		;44d2
	ld hl,gato_anda		;44d4
	ld (ix+010h),l		;44d7   ; el paso en el que esta
	ld (ix+011h),h		;44da   ; y su parte alta
	ld a,(ix+013h)		;44dd   ; el dibujo que llevaba
	ld (ix+012h),a		;44e0   ; que dibujo lleva
	ld (ix+017h),000h		;44e3   ; los cuadros que lleva quieto
	jp gato_anda		;44e7   ; gato_anda: De pie: anda, empuja, coge, sale o se cae
gato_sentado_44EA:
	ld a,(0d101h)		;44ea   ; 0xD101 la cuenta de cuadros
	srl a		;44ed
	srl a		;44ef   ; la cola se mueve cada cuatro cuadros
	and 001h		;44f1
	add a,012h		;44f3
	ld b,a			;44f5
	ld a,(ix+002h)		;44f6   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;44f9
	sla a		;44fb
	add a,b			;44fd
	ld (ix+012h),a		;44fe   ; que dibujo lleva
	jp gato_pinta		;4501   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_cae:		; Cayendo
	dec (ix+016h)		;4504   ; los cuadros que lleva cayendo
	ld a,(ix+016h)		;4507   ; los cuadros que lleva cayendo
	or a			;450a
	jp nz,gato_cae_452C		;450b
	ld (ix+00ch),000h		;450e   ; para de caer: ha tocado suelo
	ld (ix+00dh),000h		;4512   ; y sus decimales
	ld hl,gato_anda		;4516
	ld (ix+010h),l		;4519   ; el paso en el que esta
	ld (ix+011h),h		;451c   ; y su parte alta
	ld a,(ix+013h)		;451f   ; el dibujo que llevaba
	ld (ix+012h),a		;4522   ; que dibujo lleva
	ld (ix+017h),000h		;4525   ; los cuadros que lleva quieto
	jp gato_anda		;4529   ; gato_anda: De pie: anda, empuja, coge, sale o se cae
gato_cae_452C:
	ld a,(ix+002h)		;452c   ; el dibujo de caer: 10 u 11, segun a donde mire
	and 001h		;452f
	add a,010h		;4531
	ld (ix+012h),a		;4533   ; que dibujo lleva
	jp gato_pinta		;4536   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_empuja:		; Empujando un torno: anda con el
	ld hl,0d795h		;4539   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;453c   ; ¿se ha atascado el torno?
	jr nz,gato_empuja_459E		;453e
	bit 5,(hl)		;4540   ; ¿tiene que andar mas para seguir el brazo?
	jr z,gato_empuja_455F		;4542
	xor a			;4544
	ld (ix+00ah),a		;4545   ; lo que se mueve en X
	ld a,(ix+002h)		;4548   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;454b
	add a,a			;454d
	add a,008h		;454e
	ld (ix+012h),a		;4550   ; que dibujo lleva
	dec (ix+01bh)		;4553   ; los cuadros que le quedan de empujar
	ld a,(ix+01bh)		;4556   ; los cuadros que le quedan de empujar
	or a			;4559
	jr z,gato_empuja_4598		;455a
	jp gato_pinta		;455c   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_empuja_455F:
	ld a,(ix+002h)		;455f   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;4562
	add a,a			;4564
	sub 001h		;4565
	neg		;4567
	ld (ix+00ah),a		;4569   ; lo que se mueve en X
	dec (ix+01bh)		;456c   ; los cuadros que le quedan de empujar
	ld a,(ix+01bh)		;456f   ; los cuadros que le quedan de empujar
	or a			;4572
	jr z,gato_empuja_459E		;4573
	inc (ix+014h)		;4575   ; los cuadros para cambiar de dibujo
	ld a,(ix+014h)		;4578   ; los cuadros para cambiar de dibujo
	cp 004h		;457b
	jp c,gato_pinta		;457d   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
	ld a,(ix+012h)		;4580   ; cuatro dibujos para andar
	inc a			;4583
	and 003h		;4584
	bit 0,(ix+002h)		;4586   ; ¿mira a la izquierda?
	jr z,gato_empuja_458E		;458a
	or 004h		;458c
gato_empuja_458E:
	ld (ix+012h),a		;458e   ; que dibujo lleva
	ld (ix+014h),000h		;4591   ; los cuadros para cambiar de dibujo
	jp gato_pinta		;4595   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_empuja_4598:
	ld a,(ix+013h)		;4598   ; el dibujo que llevaba
	ld (ix+012h),a		;459b   ; que dibujo lleva
gato_empuja_459E:
	ld (ix+00ah),000h		;459e   ; lo que se mueve en X
	ld (ix+00ch),000h		;45a2   ; lo que se mueve en Y
	ld hl,gato_anda		;45a6
	ld (ix+010h),l		;45a9   ; el paso en el que esta
	ld (ix+011h),h		;45ac   ; y su parte alta
	ld (ix+017h),000h		;45af   ; los cuadros que lleva quieto
	jp gato_anda		;45b3   ; gato_anda: De pie: anda, empuja, coge, sale o se cae
gato_anda:		; De pie: anda, empuja, coge, sale o se cae
	bit 4,(ix+002h)		;45b6   ; ¿esta dando un paso?
	jr z,gato_anda_45D2		;45ba
	dec (ix+015h)		;45bc   ; los cuadros que le quedan al paso
	ld a,(ix+015h)		;45bf   ; los cuadros que le quedan al paso
	or a			;45c2
	jp nz,gato_quieto		;45c3   ; gato_quieto: Cuenta lo que lleva parado
	res 4,(ix+002h)		;45c6   ; el paso se ha acabado
	ld (ix+00ah),000h		;45ca   ; lo que se mueve en X
	ld (ix+00bh),000h		;45ce   ; cae dos puntos por cuadro, si puede
gato_anda_45D2:
	ld (ix+00ch),002h		;45d2   ; lo que se mueve en Y
	ld (ix+00dh),000h		;45d6   ; y sus decimales
	call choca		;45da   ; choca: Mira que casillas tiene delante y debajo, o encima
	ld a,(ix+00eh)		;45dd   ; la casilla que tiene de lado
	or a			;45e0
	jr z,gato_anda_45E7		;45e1
	res 6,(ix+002h)		;45e3   ; ¿aun no ha soltado el salto?
gato_anda_45E7:
	ld a,(0c024h)		;45e7   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;45ea   ; con el boton 1 apretado no se empuja
	jr nz,gato_anda_45F5		;45ec
	ld (ix+00eh),000h		;45ee   ; la casilla que tiene de lado
	jp gato_sale		;45f2   ; gato_sale: ¿Tiene al lado la salida, y no queda ninguno?
gato_anda_45F5:
	ld a,(ix+00eh)		;45f5   ; la casilla que tiene de lado
	cp 002h		;45f8   ; las casillas 2 a 4 son el brazo de pie de un torno
	jr c,gato_coge		;45fa   ; gato_coge: ¿Tiene al lado un ovillo?
	cp 005h		;45fc
	jr nc,gato_coge		;45fe   ; gato_coge: ¿Tiene al lado un ovillo?
	push ix		;4600
	pop hl			;4602
	ld de,00020h		;4603   ; la ficha siguiente: la del torno
	add hl,de			;4606
	push hl			;4607
	pop iy		;4608
	ld hl,torno		;460a   ; empieza por el torno
	ld (iy+000h),l		;460d   ; la rutina de la tarea
	ld (iy+001h),h		;4610   ; y su parte alta
	ld (iy+002h),000h		;4613   ; como esta: mira a la izquierda, da un paso, salta
	ld a,(ix+00eh)		;4617   ; la casilla que tiene de lado
	ld (iy+00eh),a		;461a   ; la casilla que tiene de lado
	ld a,(ix+002h)		;461d   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;4620
	ld (iy+002h),a		;4622   ; como esta: mira a la izquierda, da un paso, salta
	ld a,(ix+008h)		;4625   ; la columna
	ld (iy+008h),a		;4628   ; la columna
	ld a,(ix+009h)		;462b   ; la fila
	ld (iy+009h),a		;462e   ; la fila
	ld (ix+00eh),000h		;4631   ; la casilla que tiene de lado
	ld hl,gato_empuja		;4635
	ld (ix+010h),l		;4638   ; el paso en el que esta
	ld (ix+011h),h		;463b   ; y su parte alta
	ld (ix+01bh),019h		;463e   ; 25 cuadros empujando
	ld (ix+00ah),000h		;4642   ; lo que se mueve en X
	ld (ix+00ch),000h		;4646   ; lo que se mueve en Y
	res 4,(ix+002h)		;464a   ; ¿esta dando un paso?
	ld a,(ix+012h)		;464e   ; que dibujo lleva
	ld (ix+013h),a		;4651   ; el dibujo que llevaba
	jp gato_pinta		;4654   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_coge:		; ¿Tiene al lado un ovillo?
	ld a,(ix+00eh)		;4657   ; la casilla que tiene de lado
	cp 008h		;465a   ; las casillas 8 y 9 son un ovillo
	jr c,gato_sale		;465c   ; gato_sale: ¿Tiene al lado la salida, y no queda ninguno?
	cp 00ah		;465e
	jr nc,gato_sale		;4660   ; gato_sale: ¿Tiene al lado la salida, y no queda ninguno?
	call coge		;4662   ; coge: Quita el ovillo del mapa: 2 x 2 casillas
	ld (ix+00eh),000h		;4665   ; la casilla que tiene de lado
	ld a,(0d795h)		;4669   ; 0xD795 las banderas de la partida
	bit 6,a		;466c   ; sin salida en el mapa, basta con cogerlos todos
	jr nz,gato_sale_4680		;466e
	jp gato_en_el_aire		;4670   ; gato_en_el_aire: ¿Hay suelo?
gato_sale:		; ¿Tiene al lado la salida, y no queda ninguno?
	ld a,(ix+00eh)		;4673   ; la casilla que tiene de lado
	cp 00ch		;4676   ; las casillas 12 a 15 son la salida
	jp c,gato_en_el_aire		;4678   ; gato_en_el_aire: ¿Hay suelo?
	cp 010h		;467b
	jp nc,gato_en_el_aire		;467d   ; gato_en_el_aire: ¿Hay suelo?
gato_sale_4680:
	ld a,(0d127h)		;4680   ; ¿queda alguno?
	or a			;4683
	jp nz,gato_en_el_aire		;4684   ; gato_en_el_aire: ¿Hay suelo?
	ld a,(0d790h)		;4687   ; 0xD790 en que parte esta el juego
	cp 005h		;468a   ; en la prueba se acaba aqui
	jr nz,ronda_acabada		;468c   ; ronda_acabada: La pantalla se va a oscuras, la ronda sube uno y suena la musica
	call 00124h		;468e   ; DMSYS: callar la musica
	ld sp,(0d793h)		;4691   ; 0xD793 la pila que habia en el editor
	jp desaparece		;4695   ; desaparece: A negro
ronda_acabada:		; La pantalla se va a oscuras, la ronda sube uno y suena la musica
	ld a,013h		;4698   ; el ruido de acabar
	call 0012dh		;469a   ; DMSYS: tocar un sonido
	ld a,007h		;469d
	ld (0d104h),a		;469f   ; 0xD104 cuantos pasos le quedan al fundido
ronda_acabada_46A2:
	ld hl,0d105h		;46a2   ; 0xD105 los 16 colores que se ven
	ld de,06162h		;46a5   ; los colores a los que se va la pantalla
	call funde_acerca		;46a8   ; funde_acerca: Un paso, cada color uno mas cerca del suyo
	jr c,ronda_acabada_46C3		;46ab
	ld hl,0d795h		;46ad   ; 0xD795 las banderas de la partida
	set 0,(hl)		;46b0
	call espera_cuadro		;46b2   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46b5   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46b8   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46bb   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46be   ; espera_cuadro: Espera un cuadro
	jr ronda_acabada_46A2		;46c1
ronda_acabada_46C3:
	ld hl,0d795h		;46c3   ; 0xD795 las banderas de la partida
	set 0,(hl)		;46c6
	call espera_cuadro		;46c8   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46cb   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46ce   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46d1   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;46d4   ; espera_cuadro: Espera un cuadro
	ld a,004h		;46d7   ; la musica de ronda acabada
	call 0012dh		;46d9   ; DMSYS: tocar un sonido
	ld hl,0d791h		;46dc   ; 0xD791 la ronda
	inc (hl)			;46df   ; la ronda siguiente
	inc hl			;46e0
	ld a,(hl)			;46e1
	add a,001h		;46e2
	daa			;46e4   ; en decimal
	ld (hl),a			;46e5
	xor a			;46e6
	ld (0d101h),a		;46e7   ; 0xD101 la cuenta de cuadros
	ld hl,gato_celebra		;46ea
	ld (ix+010h),l		;46ed   ; el paso en el que esta
	ld (ix+011h),h		;46f0   ; y su parte alta
	ld (ix+00ah),000h		;46f3   ; lo que se mueve en X
	ld (ix+00ch),000h		;46f7   ; lo que se mueve en Y
	ld hl,00140h		;46fb   ; 320 cuadros de fiesta
	ld (ix+01ah),l		;46fe   ; los cuadros que faltan para acabar
	ld (ix+01bh),h		;4701   ; los cuadros que le quedan de empujar
	jp gato_pinta		;4704   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_en_el_aire:		; ¿Hay suelo?
	ld a,(ix+00ch)		;4707   ; lo que se mueve en Y
	or a			;470a
	jr z,gato_mira_salto		;470b   ; gato_mira_salto: ¿Aprieta el boton de saltar?
	ld hl,gato_cae		;470d
	ld (ix+010h),l		;4710   ; el paso en el que esta
	ld (ix+011h),h		;4713   ; y su parte alta
	ld a,(ix+012h)		;4716   ; que dibujo lleva
	ld (ix+013h),a		;4719   ; el dibujo que llevaba
	ld (ix+016h),005h		;471c   ; los cuadros que lleva cayendo
	jp gato_cae		;4720   ; gato_cae: Cayendo
gato_mira_salto:		; ¿Aprieta el boton de saltar?
	ld a,(0c024h)		;4723   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 5,a		;4726   ; ¿la barra, Z o el boton 2?
	jr nz,gato_mira_salto_474E		;4728
	bit 6,(ix+002h)		;472a   ; ¿aun no ha soltado el salto?
	jr nz,gato_mira_lado		;472e   ; gato_mira_lado: ¿Izquierda o derecha?
	ld hl,gato_salta		;4730
	ld (ix+010h),l		;4733   ; el paso en el que esta
	ld (ix+011h),h		;4736   ; y su parte alta
	ld a,(ix+012h)		;4739   ; que dibujo lleva
	ld (ix+013h),a		;473c   ; el dibujo que llevaba
	res 4,(ix+002h)		;473f   ; ¿esta dando un paso?
	set 6,(ix+002h)		;4743   ; no vuelve a saltar hasta que se suelte
	ld (ix+00ah),000h		;4747   ; lo que se mueve en X
	jp gato_pinta		;474b   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
gato_mira_salto_474E:
	res 6,(ix+002h)		;474e   ; ¿aun no ha soltado el salto?
gato_mira_lado:		; ¿Izquierda o derecha?
	ld a,(0c024h)		;4752   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 3,a		;4755   ; ¿derecha?
	jr nz,gato_mira_lado_4763		;4757
	res 0,(ix+002h)		;4759   ; a la derecha
	ld (ix+00ah),001h		;475d   ; lo que se mueve en X
	jr gato_mira_lado_476F		;4761
gato_mira_lado_4763:
	bit 2,a		;4763
	jr nz,gato_quieto_4781		;4765
	set 0,(ix+002h)		;4767   ; a la izquierda
	ld (ix+00ah),0ffh		;476b   ; lo que se mueve en X
gato_mira_lado_476F:
	set 4,(ix+002h)		;476f   ; ¿esta dando un paso?
	ld (ix+015h),008h		;4773   ; cada paso son ocho puntos
	ld (ix+017h),000h		;4777   ; los cuadros que lleva quieto
	call choca		;477b   ; choca: Mira que casillas tiene delante y debajo, o encima
gato_quieto:		; Cuenta lo que lleva parado
	inc (ix+014h)		;477e   ; los cuadros para cambiar de dibujo
gato_quieto_4781:
	inc (ix+017h)		;4781   ; los cuadros que lleva quieto
	ld a,(ix+017h)		;4784   ; los cuadros que lleva quieto
	or a			;4787   ; 256 cuadros quieto
	jr nz,gato_patas		;4788   ; gato_patas: Mueve las patas cada cuatro cuadros
	ld hl,gato_sentado		;478a
	ld (ix+010h),l		;478d   ; el paso en el que esta
	ld (ix+011h),h		;4790   ; y su parte alta
	ld a,(ix+012h)		;4793   ; que dibujo lleva
	ld (ix+013h),a		;4796   ; el dibujo que llevaba
gato_patas:		; Mueve las patas cada cuatro cuadros
	ld a,(ix+014h)		;4799   ; los cuadros para cambiar de dibujo
	cp 004h		;479c
	jr c,gato_pinta		;479e   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
	ld a,(ix+012h)		;47a0   ; que dibujo lleva
	inc a			;47a3
	and 003h		;47a4
	bit 0,(ix+002h)		;47a6   ; los dibujos 0 a 3 miran a la derecha y los 4 a 7, a la izquierda
	jr z,gato_patas_47AE		;47aa
	or 004h		;47ac
gato_patas_47AE:
	ld (ix+012h),a		;47ae   ; que dibujo lleva
	ld (ix+014h),000h		;47b1   ; los cuadros para cambiar de dibujo
gato_pinta:		; La mueve y la pinta: dos sprites de dos colores
	call mueve		;47b5   ; mueve: Suma la velocidad a la posicion, y saca la casilla
	ld hl,060b2h		;47b8   ; los colores del dibujo
	ld d,(ix+004h)		;47bb   ; la X, en puntos
	ld e,(ix+006h)		;47be   ; la Y, en puntos
	ld a,(ix+012h)		;47c1   ; que dibujo lleva
	add a,a			;47c4
	add a,a			;47c5
	add a,a			;47c6
	ld b,a			;47c7
	call pon_sprite		;47c8   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
	ld hl,060c2h		;47cb   ; los del contorno
	ld d,(ix+004h)		;47ce   ; la X, en puntos
	ld e,(ix+006h)		;47d1   ; la Y, en puntos
	ld a,(ix+012h)		;47d4   ; que dibujo lleva
	add a,a			;47d7
	add a,a			;47d8
	add a,a			;47d9
	add a,004h		;47da
	ld b,a			;47dc
	call pon_sprite		;47dd   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
	ld de,01d00h		;47e0
	ld a,(0d128h)		;47e3   ; cuantos quedan, arriba a la derecha
	call pon_numero		;47e6   ; pon_numero: Escribe un numero de dos cifras
	ret			;47e9
coge:		; Quita el ovillo del mapa: 2 x 2 casillas
	bit 0,(ix+002h)		;47ea   ; ¿mira a la izquierda?
	jr nz,coge_4800		;47ee
	ld b,(ix+008h)		;47f0   ; a la derecha, dos casillas mas alla
	ld c,(ix+009h)		;47f3   ; la fila
	inc b			;47f6
	inc b			;47f7
	call que_casilla		;47f8   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 008h		;47fb   ; tiene que ser la esquina del ovillo
	ret nz			;47fd
	jr coge_480E		;47fe
coge_4800:
	ld b,(ix+008h)		;4800   ; la columna
	ld c,(ix+009h)		;4803   ; la fila
	dec b			;4806   ; a la izquierda, dos casillas antes
	dec b			;4807
	call que_casilla		;4808   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 008h		;480b
	ret nz			;480d
coge_480E:
	ld h,b			;480e
	ld l,c			;480f
	ld de,00202h		;4810   ; dos por dos casillas
	call borra_casillas		;4813   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld hl,0d127h		;4816   ; uno menos
	dec (hl)			;4819
	ld a,(0d128h)		;481a   ; 0xD128 cuantos ovillos quedan, para escribirlo
	sub 001h		;481d
	daa			;481f
	ld (0d128h),a		;4820   ; 0xD128 cuantos ovillos quedan, para escribirlo
	or a			;4823
	jr nz,coge_482B		;4824
	ld a,015h		;4826   ; el ruido de que ya no quedan
	call 0012dh		;4828   ; DMSYS: tocar un sonido
coge_482B:
	ld a,011h		;482b   ; el de coger un ovillo
	call 0012dh		;482d   ; DMSYS: tocar un sonido
	ret			;4830
gato_celebra:		; Ronda acabada: da vueltas sobre si misma durante 320 cuadros
	ld a,(0d101h)		;4831   ; 0xD101 la cuenta de cuadros
	and 01fh		;4834   ; cada 32 cuadros se vuelve
	or a			;4836
	jr nz,gato_celebra_4845		;4837
	ld a,(ix+012h)		;4839   ; que dibujo lleva
	srl a		;483c
	add a,008h		;483e
	ld (ix+012h),a		;4840   ; que dibujo lleva
	jr gato_celebra_4858		;4843
gato_celebra_4845:
	cp 010h		;4845
	jr nz,gato_celebra_4858		;4847
	ld a,(ix+002h)		;4849   ; como esta: mira a la izquierda, da un paso, salta
	xor 001h		;484c
	ld (ix+002h),a		;484e   ; como esta: mira a la izquierda, da un paso, salta
	and 001h		;4851
	add a,a			;4853
	add a,a			;4854
	ld (ix+012h),a		;4855   ; que dibujo lleva
gato_celebra_4858:
	ld l,(ix+01ah)		;4858   ; los cuadros que faltan para acabar
	ld h,(ix+01bh)		;485b   ; los cuadros que le quedan de empujar
	ld de,00000h		;485e
	scf			;4861
	sbc hl,de		;4862
	ld (ix+01ah),l		;4864   ; los cuadros que faltan para acabar
	ld (ix+01bh),h		;4867   ; los cuadros que le quedan de empujar
	jp nz,gato_pinta		;486a   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
	ld hl,0d795h		;486d   ; 0xD795 las banderas de la partida
	set 4,(hl)		;4870   ; la ronda se ha acabado
	bit 7,(hl)		;4872   ; con las rondas del usuario no se guarda nada
	call z,guarda_ronda		;4874   ; guarda_ronda: Apunta en el disco hasta donde se ha llegado
	jp gato_pinta		;4877   ; gato_pinta: La mueve y la pinta: dos sprites de dos colores
mueve:		; Suma la velocidad a la posicion, y saca la casilla
	ld h,(ix+004h)		;487a   ; la X, en puntos
	ld l,(ix+005h)		;487d   ; y sus decimales
	ld d,(ix+00ah)		;4880   ; lo que se mueve en X
	ld e,(ix+00bh)		;4883   ; y sus decimales
	add hl,de			;4886
	ld (ix+004h),h		;4887   ; la X, en puntos
	ld (ix+005h),l		;488a   ; y sus decimales
	ld h,(ix+006h)		;488d   ; la Y, en puntos
	ld l,(ix+007h)		;4890   ; y sus decimales
	ld d,(ix+00ch)		;4893   ; lo que se mueve en Y
	ld e,(ix+00dh)		;4896   ; y sus decimales
	add hl,de			;4899
	ld (ix+006h),h		;489a   ; la Y, en puntos
	ld (ix+007h),l		;489d   ; y sus decimales
	ld a,(ix+004h)		;48a0   ; la X, en puntos
	srl a		;48a3
	srl a		;48a5
	srl a		;48a7
	ld (ix+008h),a		;48a9   ; la columna
	ld a,(ix+006h)		;48ac   ; la Y, en puntos
	srl a		;48af
	srl a		;48b1
	srl a		;48b3
	ld (ix+009h),a		;48b5   ; la fila
	ret			;48b8
choca:		; Mira que casillas tiene delante y debajo, o encima
	ld a,(ix+003h)		;48b9   ; con que choca
	and 0fch		;48bc   ; sin choques
	ld (ix+003h),a		;48be   ; con que choca
	ld h,(ix+00ah)		;48c1   ; lo que se mueve en X
	ld l,(ix+00bh)		;48c4   ; y sus decimales
	ld de,00000h		;48c7
	or a			;48ca
	adc hl,de		;48cb
	jr z,choca_alto		;48cd   ; choca_alto: Lo mismo, de arriba abajo
	ld a,h			;48cf
	rla			;48d0   ; ¿hacia donde va?
	jr c,choca_4908		;48d1
	ld a,(ix+009h)		;48d3   ; la fila
	add a,a			;48d6   ; 32 casillas por fila
	add a,a			;48d7
	ld l,a			;48d8
	ld h,000h		;48d9
	add hl,hl			;48db
	add hl,hl			;48dc
	add hl,hl			;48dd
	ld a,(ix+008h)		;48de   ; la columna
	add a,002h		;48e1   ; a la derecha, la casilla de detras de su cuerpo
	ld e,a			;48e3
	ld d,000h		;48e4
	add hl,de			;48e6
	ld de,0d200h		;48e7   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	add hl,de			;48ea
	ld a,(hl)			;48eb
	or a			;48ec
	jr nz,choca_48F4		;48ed   ; la de los pies
	ld de,00020h		;48ef   ; si no, la de debajo
	add hl,de			;48f2
	ld a,(hl)			;48f3
choca_48F4:
	ld (ix+00eh),a		;48f4   ; la casilla que tiene de lado
	or a			;48f7
	jr z,choca_4906		;48f8
	set 0,(ix+003h)		;48fa   ; choca: se para
	ld (ix+00ah),000h		;48fe   ; lo que se mueve en X
	ld (ix+00bh),000h		;4902   ; y sus decimales
choca_4906:
	jr choca_alto		;4906   ; choca_alto: Lo mismo, de arriba abajo
choca_4908:
	ld a,(ix+009h)		;4908   ; la fila
	add a,a			;490b
	add a,a			;490c
	ld l,a			;490d
	ld h,000h		;490e
	add hl,hl			;4910
	add hl,hl			;4911
	add hl,hl			;4912
	ld a,(ix+008h)		;4913   ; la columna
	sub 001h		;4916   ; a la izquierda, la de delante
	ld e,a			;4918
	ld d,000h		;4919
	add hl,de			;491b
	ld de,0d200h		;491c   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	add hl,de			;491f
	ld a,(hl)			;4920
	or a			;4921
	jr nz,choca_48F4		;4922
	ld de,00020h		;4924
	add hl,de			;4927
	ld a,(hl)			;4928
	jr choca_48F4		;4929
choca_alto:		; Lo mismo, de arriba abajo
	ld h,(ix+00ch)		;492b   ; lo que se mueve en Y
	ld l,(ix+00dh)		;492e   ; y sus decimales
	ld de,00000h		;4931
	or a			;4934
	adc hl,de		;4935
	jr z,choca_alto_497E		;4937
	ld a,h			;4939
	rla			;493a
	jr c,choca_alto_495F		;493b
	ld a,(ix+009h)		;493d   ; la fila
	add a,002h		;4940   ; hacia abajo, la fila de debajo de los pies
	add a,a			;4942
	add a,a			;4943
	ld l,a			;4944
	ld h,000h		;4945
	add hl,hl			;4947
	add hl,hl			;4948
	add hl,hl			;4949
	ld e,(ix+008h)		;494a   ; la columna
	ld d,000h		;494d
	add hl,de			;494f
	ld de,0d200h		;4950   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	add hl,de			;4953
	ld a,(hl)			;4954
	or a			;4955
	jr nz,choca_alto_495A		;4956
	inc hl			;4958   ; cada pie en una casilla
	ld a,(hl)			;4959
choca_alto_495A:
	ld (ix+00fh),a		;495a   ; la que tiene debajo o encima
	jr choca_alto_497E		;495d
choca_alto_495F:
	ld a,(ix+009h)		;495f   ; la fila
	sub 001h		;4962   ; hacia arriba, la de encima de la cabeza
	add a,a			;4964
	add a,a			;4965
	ld l,a			;4966
	ld h,000h		;4967
	add hl,hl			;4969
	add hl,hl			;496a
	add hl,hl			;496b
	ld e,(ix+008h)		;496c   ; la columna
	ld d,000h		;496f
	add hl,de			;4971
	ld de,0d200h		;4972   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	add hl,de			;4975
	ld a,(hl)			;4976
	or a			;4977
	jr nz,choca_alto_495A		;4978
	inc hl			;497a
	ld a,(hl)			;497b
	jr choca_alto_495A		;497c
choca_alto_497E:
	ld a,(ix+00fh)		;497e   ; la que tiene debajo o encima
	or a			;4981
	jr z,choca_alto_4990		;4982
	set 1,(ix+003h)		;4984   ; ¿choca por arriba o pisa?
	ld (ix+00ch),000h		;4988   ; lo que se mueve en Y
	ld (ix+00dh),000h		;498c   ; y sus decimales
choca_alto_4990:
	ret			;4990
torno:		; Un torno empujado: busca el eje, quita los brazos y mira si pueden girar
	ld hl,0d795h		;4991   ; 0xD795 las banderas de la partida
	res 1,(hl)		;4994
	res 5,(hl)		;4996
	ld a,(ix+002h)		;4998   ; como esta: mira a la izquierda, da un paso, salta
	or a			;499b
	jr z,torno_49A2		;499c
	ld b,0ffh		;499e   ; el eje esta un poco mas a la derecha o a la izquierda
	jr torno_49A4		;49a0
torno_49A2:
	ld b,002h		;49a2
torno_49A4:
	ld a,(ix+008h)		;49a4   ; la columna
	add a,b			;49a7
	ld (ix+004h),a		;49a8   ; la X, en puntos
	ld a,(ix+00eh)		;49ab   ; la casilla que tiene de lado
	cp 002h		;49ae   ; ¿la punta del brazo de arriba?
	jr nz,torno_49CD		;49b0
	ld b,(ix+004h)		;49b2   ; la X, en puntos
	ld a,(ix+009h)		;49b5   ; la fila
	add a,002h		;49b8
	ld c,a			;49ba
	call que_casilla		;49bb   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 001h		;49be   ; ¿el eje, justo debajo?
	jr z,torno_49C8		;49c0
	inc c			;49c2
	ld hl,0d795h		;49c3   ; 0xD795 las banderas de la partida
	set 5,(hl)		;49c6   ; hay que andar una casilla mas
torno_49C8:
	ld (ix+006h),c		;49c8   ; la Y, en puntos
	jr torno_49FA		;49cb
torno_49CD:
	cp 003h		;49cd   ; ¿el medio del brazo?
	jr nz,torno_49E4		;49cf
	ld c,(ix+009h)		;49d1   ; la fila
	dec c			;49d4
	ld b,(ix+004h)		;49d5   ; la X, en puntos
	call que_casilla		;49d8   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 001h		;49db   ; el eje, encima o debajo
	jp nz,torno_atascado		;49dd   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld b,001h		;49e0
	jr torno_49EB		;49e2
torno_49E4:
	ld b,002h		;49e4
	ld hl,0d795h		;49e6   ; 0xD795 las banderas de la partida
	set 5,(hl)		;49e9
torno_49EB:
	ld a,(ix+009h)		;49eb   ; la fila
	sub b			;49ee
	ld (ix+006h),a		;49ef   ; la Y, en puntos
	ld a,(ix+002h)		;49f2   ; como esta: mira a la izquierda, da un paso, salta
	xor 001h		;49f5   ; si se empuja el brazo de abajo, gira al reves
	ld (ix+002h),a		;49f7   ; como esta: mira a la izquierda, da un paso, salta
torno_49FA:
	push ix		;49fa
	pop iy		;49fc
	ld (ix+003h),000h		;49fe   ; con que choca
	ld b,(ix+004h)		;4a02   ; la X, en puntos
	ld c,(ix+006h)		;4a05   ; la Y, en puntos
	dec c			;4a08
	dec c			;4a09
	call que_casilla		;4a0a   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 002h		;4a0d   ; ¿la punta del brazo de arriba?
	jr nz,torno_4A1D		;4a0f
	set 0,(ix+003h)		;4a11   ; ¿choca de lado?
	push bc			;4a15   ; se borra del mapa: el dibujo sigue hasta que gire
	pop hl			;4a16
	ld de,00102h		;4a17
	call borra_mapa		;4a1a   ; borra_mapa: Solo del mapa
torno_4A1D:
	inc c			;4a1d
	inc c			;4a1e
	inc c			;4a1f
	call que_casilla		;4a20   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 003h		;4a23   ; 4... la punta del de abajo: 3 es el medio
	jr nz,torno_4A33		;4a25
	set 2,(ix+003h)		;4a27   ; ¿brazo de abajo?
	push bc			;4a2b
	pop hl			;4a2c
	ld de,00102h		;4a2d
	call borra_mapa		;4a30   ; borra_mapa: Solo del mapa
torno_4A33:
	inc b			;4a33
	dec c			;4a34
	call que_casilla		;4a35   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 006h		;4a38   ; 6: el medio del de la derecha
	jr nz,torno_4A48		;4a3a
	set 1,(ix+003h)		;4a3c   ; ¿choca por arriba o pisa?
	push bc			;4a40
	pop hl			;4a41
	ld de,00201h		;4a42
	call borra_mapa		;4a45   ; borra_mapa: Solo del mapa
torno_4A48:
	dec b			;4a48
	dec b			;4a49
	dec b			;4a4a
	call que_casilla		;4a4b   ; que_casilla: Que hay en la columna B y la fila C del mapa
	cp 005h		;4a4e   ; 5: la punta del de la izquierda
	jr nz,torno_4A5E		;4a50
	set 3,(ix+003h)		;4a52   ; ¿brazo de la izquierda?
	push bc			;4a56
	pop hl			;4a57
	ld de,00201h		;4a58
	call borra_mapa		;4a5b   ; borra_mapa: Solo del mapa
torno_4A5E:
	ld a,(ix+002h)		;4a5e   ; 0: como las agujas del reloj
	or a			;4a61
	jp nz,torno_izquierdas		;4a62   ; torno_izquierdas: Hacia la izquierda: al reves que las agujas del reloj
	bit 0,(ix+003h)		;4a65   ; ¿choca de lado?
	jr z,torno_4A7F		;4a69
	ld b,(ix+004h)		;4a6b   ; la X, en puntos
	ld c,(ix+006h)		;4a6e   ; la Y, en puntos
	dec c			;4a71
	dec c			;4a72
	inc b			;4a73
	call libre_alto		;4a74   ; ¿hay sitio arriba a la derecha?
	call c,torno_atascado		;4a77   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,000h		;4a7a
	call crea_brazo		;4a7c   ; crea_brazo: Una tarea por cada brazo que gira
torno_4A7F:
	bit 1,(ix+003h)		;4a7f   ; ¿choca por arriba o pisa?
	jr z,torno_4A97		;4a83
	ld b,(ix+004h)		;4a85   ; la X, en puntos
	ld c,(ix+006h)		;4a88   ; la Y, en puntos
	inc c			;4a8b
	call libre_ancho		;4a8c   ; ¿y abajo a la derecha?
	call c,torno_atascado		;4a8f   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,001h		;4a92
	call crea_brazo		;4a94   ; crea_brazo: Una tarea por cada brazo que gira
torno_4A97:
	bit 2,(ix+003h)		;4a97   ; ¿brazo de abajo?
	jr z,torno_4AB0		;4a9b
	ld b,(ix+004h)		;4a9d   ; la X, en puntos
	ld c,(ix+006h)		;4aa0   ; la Y, en puntos
	dec b			;4aa3
	dec b			;4aa4
	call libre_alto		;4aa5   ; ¿y abajo a la izquierda?
	call c,torno_atascado		;4aa8   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,002h		;4aab
	call crea_brazo		;4aad   ; crea_brazo: Una tarea por cada brazo que gira
torno_4AB0:
	bit 3,(ix+003h)		;4ab0   ; ¿brazo de la izquierda?
	jr z,torno_suena		;4ab4   ; torno_suena: Si no se ha atascado, suena
	ld b,(ix+004h)		;4ab6   ; la X, en puntos
	ld c,(ix+006h)		;4ab9   ; la Y, en puntos
	dec b			;4abc
	dec b			;4abd
	dec c			;4abe
	dec c			;4abf
	call libre_ancho		;4ac0   ; ¿y arriba a la izquierda?
	call c,torno_atascado		;4ac3   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,003h		;4ac6
	call crea_brazo		;4ac8   ; crea_brazo: Una tarea por cada brazo que gira
	jp torno_suena		;4acb   ; torno_suena: Si no se ha atascado, suena
torno_izquierdas:		; Hacia la izquierda: al reves que las agujas del reloj
	bit 0,(ix+003h)		;4ace   ; ¿choca de lado?
	jr z,torno_izquierdas_4AE9		;4ad2
	ld b,(ix+004h)		;4ad4   ; la X, en puntos
	ld c,(ix+006h)		;4ad7   ; la Y, en puntos
	dec c			;4ada
	dec c			;4adb
	dec b			;4adc
	dec b			;4add
	call libre_alto		;4ade   ; libre_alto: ¿Y dos de ancho por tres de alto?
	call c,torno_atascado		;4ae1   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,082h		;4ae4   ; el bit 7: al reves
	call crea_brazo		;4ae6   ; crea_brazo: Una tarea por cada brazo que gira
torno_izquierdas_4AE9:
	bit 1,(ix+003h)		;4ae9   ; ¿choca por arriba o pisa?
	jr z,torno_izquierdas_4B02		;4aed
	ld b,(ix+004h)		;4aef   ; la X, en puntos
	ld c,(ix+006h)		;4af2   ; la Y, en puntos
	dec c			;4af5
	dec c			;4af6
	call libre_ancho		;4af7   ; libre_ancho: ¿Estan vacias tres casillas de ancho por dos de alto? Con acarreo, no
	call c,torno_atascado		;4afa   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,083h		;4afd
	call crea_brazo		;4aff   ; crea_brazo: Una tarea por cada brazo que gira
torno_izquierdas_4B02:
	bit 2,(ix+003h)		;4b02   ; ¿brazo de abajo?
	jr z,torno_izquierdas_4B1A		;4b06
	ld b,(ix+004h)		;4b08   ; la X, en puntos
	ld c,(ix+006h)		;4b0b   ; la Y, en puntos
	inc b			;4b0e
	call libre_alto		;4b0f   ; libre_alto: ¿Y dos de ancho por tres de alto?
	call c,torno_atascado		;4b12   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,080h		;4b15
	call crea_brazo		;4b17   ; crea_brazo: Una tarea por cada brazo que gira
torno_izquierdas_4B1A:
	bit 3,(ix+003h)		;4b1a   ; ¿brazo de la izquierda?
	jr z,torno_suena		;4b1e   ; torno_suena: Si no se ha atascado, suena
	ld b,(ix+004h)		;4b20   ; la X, en puntos
	ld c,(ix+006h)		;4b23   ; la Y, en puntos
	dec b			;4b26
	dec b			;4b27
	inc c			;4b28
	call libre_ancho		;4b29   ; libre_ancho: ¿Estan vacias tres casillas de ancho por dos de alto? Con acarreo, no
	call c,torno_atascado		;4b2c   ; torno_atascado: No puede girar: todos los brazos vuelven a su sitio
	ld a,081h		;4b2f
	call crea_brazo		;4b31   ; crea_brazo: Una tarea por cada brazo que gira
torno_suena:		; Si no se ha atascado, suena
	ld hl,0d795h		;4b34   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4b37   ; si se atasca, no suena
	jr nz,torno_suena_4B40		;4b39
	ld a,012h		;4b3b   ; el del torno
	call 0012dh		;4b3d   ; DMSYS: tocar un sonido
torno_suena_4B40:
	ld (ix+000h),000h		;4b40   ; la rutina de la tarea
	ld (ix+001h),000h		;4b44   ; y su parte alta
	ret			;4b48
torno_atascado:		; No puede girar: todos los brazos vuelven a su sitio
	ld hl,0d795h		;4b49   ; 0xD795 las banderas de la partida
	set 1,(hl)		;4b4c
	ret			;4b4e
crea_brazo:		; Una tarea por cada brazo que gira
	push iy		;4b4f
	pop hl			;4b51
	ld de,00020h		;4b52
	add hl,de			;4b55
	push hl			;4b56
	pop iy		;4b57
	ld hl,brazo		;4b59   ; la rutina del brazo
	ld (iy+000h),l		;4b5c   ; la rutina de la tarea
	ld (iy+001h),h		;4b5f   ; y su parte alta
	ld (iy+002h),a		;4b62   ; como esta: mira a la izquierda, da un paso, salta
	ld h,(ix+004h)		;4b65   ; la X, en puntos
	ld l,(ix+006h)		;4b68   ; la Y, en puntos
	ld (iy+008h),h		;4b6b   ; la columna
	ld (iy+009h),l		;4b6e   ; la fila
	ld (iy+014h),018h		;4b71   ; 24 cuadros
	ret			;4b75
brazo:		; Un brazo que gira: tres dibujos, ocho cuadros cada uno
	ld b,(ix+008h)		;4b76   ; la columna
	ld c,(ix+009h)		;4b79   ; la fila
	ld a,(ix+002h)		;4b7c   ; como esta: mira a la izquierda, da un paso, salta
	bit 7,a		;4b7f   ; bit 7: al reves
	jp nz,brazo_al_reves		;4b81   ; brazo_al_reves: Los cuatro giros al reves
	ld hl,04f8bh		;4b84   ; 0x4F8B Los ocho giros: cuatro como las agujas del reloj y cuatro al reves
	jp salta_tabla		;4b87   ; salta_tabla: Salta a la direccion A de la tabla HL
brazo_arriba_derecha:		; Del brazo de arriba al de la derecha
	ld hl,0d795h		;4b8a   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4b8d   ; ¿se ha atascado?
	jp nz,brazo_queda_arriba		;4b8f   ; brazo_queda_arriba: Escrito arriba
	ld a,(ix+014h)		;4b92   ; los cuadros para cambiar de dibujo
	or a			;4b95
	jp z,brazo_queda_derecha		;4b96   ; se acabo la cuenta
	and 007h		;4b99   ; solo cambia cada ocho cuadros
	jp nz,brazo_pinta		;4b9b   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4b9e   ; los cuadros para cambiar de dibujo
	srl a		;4ba1   ; cual de los tres dibujos
	srl a		;4ba3
	srl a		;4ba5
	dec a			;4ba7
	ld hl,04baeh		;4ba8   ; 0x4BAE Los tres dibujos del giro, del ultimo al primero
	jp salta_tabla		;4bab   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_1: Los tres dibujos del giro, del ultimo al primero
;   0x4bae..0x4bb4  (6 bytes)
DATA_pasos_1:
	defw 04bb4h,04bcah,04be0h	; 4bae  -> brazo_arriba_derecha_4BB4 brazo_arriba_derecha_4BCA brazo_arriba_derecha_4BE0

; ======================================================================
; CODIGO 0x4bb4..0x4c35  (129 bytes)
; ======================================================================


brazo_arriba_derecha_4BB4:
	ld de,00509h		;4bb4   ; lo que se aparta del eje
	call brazo_sitio		;4bb7   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06a72h		;4bba   ; los dibujos de girar por arriba a la derecha
	ld de,00080h		;4bbd
	add hl,de			;4bc0
	ld de,0001ch		;4bc1
	call pide_dibujo		;4bc4   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4bc7   ; brazo_pinta: Los dos sprites del brazo
brazo_arriba_derecha_4BCA:
	ld de,0040dh		;4bca
	call brazo_sitio		;4bcd   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06a72h		;4bd0   ; 0x6A72 Entre arriba y la derecha
	ld de,00040h		;4bd3
	add hl,de			;4bd6
	ld de,0001ch		;4bd7
	call pide_dibujo		;4bda   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4bdd   ; brazo_pinta: Los dos sprites del brazo
brazo_arriba_derecha_4BE0:
	push bc			;4be0
	pop hl			;4be1
	dec l			;4be2
	dec l			;4be3
	ld de,00102h		;4be4   ; borra de la pantalla el brazo quieto
	call borra_casillas		;4be7   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01ch		;4bea   ; que dibujo lleva
	ld de,0000eh		;4bee
	call brazo_sitio		;4bf1   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06a72h		;4bf4   ; 0x6A72 Entre arriba y la derecha
	ld de,0001ch		;4bf7
	call pide_dibujo		;4bfa   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4bfd   ; brazo_pinta: Los dos sprites del brazo
brazo_queda_derecha:		; Lo deja escrito en el mapa: a la derecha del eje
	ld hl,06c52h		;4c00   ; las casillas 6 y 7
	ld a,(hl)			;4c03
	inc hl			;4c04
	inc b			;4c05
	call pon_brazo		;4c06   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	ld a,(hl)			;4c09
	inc b			;4c0a
	call pon_brazo		;4c0b   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	jp brazo_acaba		;4c0e   ; brazo_acaba: La tarea se borra
brazo_derecha_abajo:		; Del de la derecha al de abajo
	ld hl,0d795h		;4c11   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4c14
	jp nz,brazo_queda_derecha		;4c16   ; brazo_queda_derecha: Lo deja escrito en el mapa: a la derecha del eje
	ld a,(ix+014h)		;4c19   ; los cuadros para cambiar de dibujo
	or a			;4c1c
	jp z,brazo_queda_abajo		;4c1d   ; brazo_queda_abajo: Escrito abajo
	and 007h		;4c20
	jp nz,brazo_pinta		;4c22   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4c25   ; los cuadros para cambiar de dibujo
	srl a		;4c28
	srl a		;4c2a
	srl a		;4c2c
	dec a			;4c2e
	ld hl,04c35h		;4c2f   ; 0x4C35 Los del segundo giro
	jp salta_tabla		;4c32   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_2: Los del segundo giro
;   0x4c35..0x4c3b  (6 bytes)
DATA_pasos_2:
	defw 04c3bh,04c4dh,04c63h	; 4c35  -> brazo_derecha_abajo_4C3B brazo_derecha_abajo_4C4D brazo_derecha_abajo_4C63

; ======================================================================
; CODIGO 0x4c3b..0x4cbb  (128 bytes)
; ======================================================================


brazo_derecha_abajo_4C3B:
	ld de,000fch		;4c3b
	call brazo_sitio		;4c3e   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,068f2h		;4c41   ; 0x68F2 El brazo que gira entre la derecha y abajo
	ld de,0001dh		;4c44
	call pide_dibujo		;4c47   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4c4a   ; brazo_pinta: Los dos sprites del brazo
brazo_derecha_abajo_4C4D:
	ld de,004fdh		;4c4d
	call brazo_sitio		;4c50   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,068f2h		;4c53   ; 0x68F2 El brazo que gira entre la derecha y abajo
	ld de,00040h		;4c56
	add hl,de			;4c59
	ld de,0001dh		;4c5a
	call pide_dibujo		;4c5d   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4c60   ; brazo_pinta: Los dos sprites del brazo
brazo_derecha_abajo_4C63:
	push bc			;4c63
	pop hl			;4c64
	inc h			;4c65
	ld de,00201h		;4c66
	call borra_casillas		;4c69   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01dh		;4c6c   ; que dibujo lleva
	ld de,00501h		;4c70
	call brazo_sitio		;4c73   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,068f2h		;4c76   ; 0x68F2 El brazo que gira entre la derecha y abajo
	ld de,00080h		;4c79
	add hl,de			;4c7c
	ld de,0001dh		;4c7d
	call pide_dibujo		;4c80   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4c83   ; brazo_pinta: Los dos sprites del brazo
brazo_queda_abajo:		; Escrito abajo
	ld hl,06c54h		;4c86   ; las casillas 3 y 4
	ld a,(hl)			;4c89
	inc hl			;4c8a
	inc c			;4c8b
	call pon_brazo		;4c8c   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	ld a,(hl)			;4c8f
	inc c			;4c90
	call pon_brazo		;4c91   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	jp brazo_acaba		;4c94   ; brazo_acaba: La tarea se borra
brazo_abajo_izquierda:		; Del de abajo al de la izquierda
	ld hl,0d795h		;4c97   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4c9a
	jp nz,brazo_queda_abajo		;4c9c   ; brazo_queda_abajo: Escrito abajo
	ld a,(ix+014h)		;4c9f   ; los cuadros para cambiar de dibujo
	or a			;4ca2
	jp z,brazo_queda_izquierda		;4ca3   ; brazo_queda_izquierda: Escrito a la izquierda
	and 007h		;4ca6
	jp nz,brazo_pinta		;4ca8   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4cab   ; los cuadros para cambiar de dibujo
	srl a		;4cae
	srl a		;4cb0
	srl a		;4cb2
	dec a			;4cb4
	ld hl,04cbbh		;4cb5   ; 0x4CBB Los del tercero
	jp salta_tabla		;4cb8   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_3: Los del tercero
;   0x4cbb..0x4cc1  (6 bytes)
DATA_pasos_3:
	defw 04cc1h,04cd3h,04ce9h	; 4cbb  -> brazo_abajo_izquierda_4CC1 brazo_abajo_izquierda_4CD3 brazo_abajo_izquierda_4CE9

; ======================================================================
; CODIGO 0x4cc1..0x4d41  (128 bytes)
; ======================================================================


brazo_abajo_izquierda_4CC1:
	ld de,0f301h		;4cc1
	call brazo_sitio		;4cc4   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,069b2h		;4cc7   ; 0x69B2 Entre abajo y la izquierda
	ld de,0001eh		;4cca
	call pide_dibujo		;4ccd   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4cd0   ; brazo_pinta: Los dos sprites del brazo
brazo_abajo_izquierda_4CD3:
	ld de,0f4fdh		;4cd3
	call brazo_sitio		;4cd6   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,069b2h		;4cd9   ; 0x69B2 Entre abajo y la izquierda
	ld de,00040h		;4cdc
	add hl,de			;4cdf
	ld de,0001eh		;4ce0
	call pide_dibujo		;4ce3   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4ce6   ; brazo_pinta: Los dos sprites del brazo
brazo_abajo_izquierda_4CE9:
	push bc			;4ce9
	pop hl			;4cea
	inc l			;4ceb
	ld de,00102h		;4cec
	call borra_casillas		;4cef   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01eh		;4cf2   ; que dibujo lleva
	ld de,0f8fch		;4cf6
	call brazo_sitio		;4cf9   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,069b2h		;4cfc   ; 0x69B2 Entre abajo y la izquierda
	ld de,00080h		;4cff
	add hl,de			;4d02
	ld de,0001eh		;4d03
	call pide_dibujo		;4d06   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4d09   ; brazo_pinta: Los dos sprites del brazo
brazo_queda_izquierda:		; Escrito a la izquierda
	ld hl,06c56h		;4d0c   ; las casillas 6 y 5
	ld a,(hl)			;4d0f
	inc hl			;4d10
	dec b			;4d11
	call pon_brazo		;4d12   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	ld a,(hl)			;4d15
	dec b			;4d16
	call pon_brazo		;4d17   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	jp brazo_acaba		;4d1a   ; brazo_acaba: La tarea se borra
brazo_izquierda_arriba:		; Del de la izquierda al de arriba
	ld hl,0d795h		;4d1d   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4d20
	jp nz,brazo_queda_izquierda		;4d22   ; brazo_queda_izquierda: Escrito a la izquierda
	ld a,(ix+014h)		;4d25   ; los cuadros para cambiar de dibujo
	or a			;4d28
	jp z,brazo_queda_arriba		;4d29   ; brazo_queda_arriba: Escrito arriba
	and 007h		;4d2c
	jp nz,brazo_pinta		;4d2e   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4d31   ; los cuadros para cambiar de dibujo
	srl a		;4d34
	srl a		;4d36
	srl a		;4d38
	dec a			;4d3a
	ld hl,04d41h		;4d3b   ; 0x4D41 Los del cuarto
	jp salta_tabla		;4d3e   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_4: Los del cuarto
;   0x4d41..0x4d47  (6 bytes)
DATA_pasos_4:
	defw 04d47h,04d5dh,04d73h	; 4d41  -> brazo_izquierda_arriba_4D47 brazo_izquierda_arriba_4D5D brazo_izquierda_arriba_4D73

; ======================================================================
; CODIGO 0x4d47..0x4dd0  (137 bytes)
; ======================================================================


brazo_izquierda_arriba_4D47:
	ld de,0f80eh		;4d47
	call brazo_sitio		;4d4a   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06b32h		;4d4d   ; 0x6B32 Entre la izquierda y arriba
	ld de,00080h		;4d50
	add hl,de			;4d53
	ld de,0001fh		;4d54
	call pide_dibujo		;4d57   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4d5a   ; brazo_pinta: Los dos sprites del brazo
brazo_izquierda_arriba_4D5D:
	ld de,0f40dh		;4d5d
	call brazo_sitio		;4d60   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06b32h		;4d63   ; 0x6B32 Entre la izquierda y arriba
	ld de,00040h		;4d66
	add hl,de			;4d69
	ld de,0001fh		;4d6a
	call pide_dibujo		;4d6d   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4d70   ; brazo_pinta: Los dos sprites del brazo
brazo_izquierda_arriba_4D73:
	push bc			;4d73
	pop hl			;4d74
	dec h			;4d75
	dec h			;4d76
	ld de,00201h		;4d77
	call borra_casillas		;4d7a   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01fh		;4d7d   ; que dibujo lleva
	ld de,0f309h		;4d81
	call brazo_sitio		;4d84   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06b32h		;4d87   ; 0x6B32 Entre la izquierda y arriba
	ld de,0001fh		;4d8a
	call pide_dibujo		;4d8d   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4d90   ; brazo_pinta: Los dos sprites del brazo
brazo_queda_arriba:		; Escrito arriba
	ld hl,06c58h		;4d93   ; las casillas 3 y 2
	ld a,(hl)			;4d96
	inc hl			;4d97
	dec c			;4d98
	call pon_brazo		;4d99   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	ld a,(hl)			;4d9c
	dec c			;4d9d
	call pon_brazo		;4d9e   ; pon_brazo: Lo escribe en el mapa y en la pantalla
	jp brazo_acaba		;4da1   ; brazo_acaba: La tarea se borra
brazo_al_reves:		; Los cuatro giros al reves
	and 07fh		;4da4
	ld hl,04f93h		;4da6
	jp salta_tabla		;4da9   ; salta_tabla: Salta a la direccion A de la tabla HL
brazo_abajo_derecha:		; Al reves: de abajo a la derecha
	ld hl,0d795h		;4dac   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4daf
	jp nz,brazo_queda_abajo		;4db1   ; brazo_queda_abajo: Escrito abajo
	ld a,(ix+014h)		;4db4   ; los cuadros para cambiar de dibujo
	or a			;4db7
	jp z,brazo_queda_derecha		;4db8   ; brazo_queda_derecha: Lo deja escrito en el mapa: a la derecha del eje
	and 007h		;4dbb
	jp nz,brazo_pinta		;4dbd   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4dc0   ; los cuadros para cambiar de dibujo
	srl a		;4dc3
	srl a		;4dc5
	srl a		;4dc7
	dec a			;4dc9
	ld hl,04dd0h		;4dca   ; 0x4DD0 Al reves, el primero
	jp salta_tabla		;4dcd   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_5: Al reves, el primero
;   0x4dd0..0x4dd6  (6 bytes)
DATA_pasos_5:
	defw 04e0bh,04df5h,04dd6h	; 4dd0  -> brazo_abajo_derecha_4E0B brazo_abajo_derecha_4DF5 brazo_abajo_derecha_4DD6

; ======================================================================
; CODIGO 0x4dd6..0x4e45  (111 bytes)
; ======================================================================


brazo_abajo_derecha_4DD6:
	push bc			;4dd6
	pop hl			;4dd7
	inc l			;4dd8
	ld de,00102h		;4dd9
	call borra_casillas		;4ddc   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01dh		;4ddf   ; que dibujo lleva
	ld de,000fch		;4de3
	call brazo_sitio		;4de6   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,068f2h		;4de9   ; 0x68F2 El brazo que gira entre la derecha y abajo
	ld de,0001dh		;4dec
	call pide_dibujo		;4def   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4df2   ; brazo_pinta: Los dos sprites del brazo
brazo_abajo_derecha_4DF5:
	ld de,004fdh		;4df5
	call brazo_sitio		;4df8   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,068f2h		;4dfb   ; 0x68F2 El brazo que gira entre la derecha y abajo
	ld de,00040h		;4dfe
	add hl,de			;4e01
	ld de,0001dh		;4e02
	call pide_dibujo		;4e05   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4e08   ; brazo_pinta: Los dos sprites del brazo
brazo_abajo_derecha_4E0B:
	ld de,00501h		;4e0b
	call brazo_sitio		;4e0e   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,068f2h		;4e11   ; 0x68F2 El brazo que gira entre la derecha y abajo
	ld de,00080h		;4e14
	add hl,de			;4e17
	ld de,0001dh		;4e18
	call pide_dibujo		;4e1b   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4e1e   ; brazo_pinta: Los dos sprites del brazo
brazo_derecha_arriba:		; Al reves: de la derecha arriba
	ld hl,0d795h		;4e21   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4e24
	jp nz,brazo_queda_izquierda		;4e26   ; brazo_queda_izquierda: Escrito a la izquierda
	ld a,(ix+014h)		;4e29   ; los cuadros para cambiar de dibujo
	or a			;4e2c
	jp z,brazo_queda_abajo		;4e2d   ; brazo_queda_abajo: Escrito abajo
	and 007h		;4e30
	jp nz,brazo_pinta		;4e32   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4e35   ; los cuadros para cambiar de dibujo
	srl a		;4e38
	srl a		;4e3a
	srl a		;4e3c
	dec a			;4e3e
	ld hl,04e45h		;4e3f   ; 0x4E45 Al reves, el segundo
	jp salta_tabla		;4e42   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_6: Al reves, el segundo
;   0x4e45..0x4e4b  (6 bytes)
DATA_pasos_6:
	defw 04e81h,04e6bh,04e4bh	; 4e45  -> brazo_derecha_arriba_4E81 brazo_derecha_arriba_4E6B brazo_derecha_arriba_4E4B

; ======================================================================
; CODIGO 0x4e4b..0x4ebb  (112 bytes)
; ======================================================================


brazo_derecha_arriba_4E4B:
	push bc			;4e4b
	pop hl			;4e4c
	dec h			;4e4d
	dec h			;4e4e
	ld de,00201h		;4e4f
	call borra_casillas		;4e52   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01eh		;4e55   ; que dibujo lleva
	ld de,0f301h		;4e59
	call brazo_sitio		;4e5c   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,069b2h		;4e5f   ; 0x69B2 Entre abajo y la izquierda
	ld de,0001eh		;4e62
	call pide_dibujo		;4e65   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4e68   ; brazo_pinta: Los dos sprites del brazo
brazo_derecha_arriba_4E6B:
	ld de,0f4fdh		;4e6b
	call brazo_sitio		;4e6e   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,069b2h		;4e71   ; 0x69B2 Entre abajo y la izquierda
	ld de,00040h		;4e74
	add hl,de			;4e77
	ld de,0001eh		;4e78
	call pide_dibujo		;4e7b   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4e7e   ; brazo_pinta: Los dos sprites del brazo
brazo_derecha_arriba_4E81:
	ld de,0f8fch		;4e81
	call brazo_sitio		;4e84   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,069b2h		;4e87   ; 0x69B2 Entre abajo y la izquierda
	ld de,00080h		;4e8a
	add hl,de			;4e8d
	ld de,0001eh		;4e8e
	call pide_dibujo		;4e91   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4e94   ; brazo_pinta: Los dos sprites del brazo
brazo_arriba_izquierda:		; Al reves: de arriba a la izquierda
	ld hl,0d795h		;4e97   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4e9a
	jp nz,brazo_queda_arriba		;4e9c   ; brazo_queda_arriba: Escrito arriba
	ld a,(ix+014h)		;4e9f   ; los cuadros para cambiar de dibujo
	or a			;4ea2
	jp z,brazo_queda_izquierda		;4ea3   ; brazo_queda_izquierda: Escrito a la izquierda
	and 007h		;4ea6
	jp nz,brazo_pinta		;4ea8   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4eab   ; los cuadros para cambiar de dibujo
	srl a		;4eae
	srl a		;4eb0
	srl a		;4eb2
	dec a			;4eb4
	ld hl,04ebbh		;4eb5   ; 0x4EBB Al reves, el tercero
	jp salta_tabla		;4eb8   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_7: Al reves, el tercero
;   0x4ebb..0x4ec1  (6 bytes)
DATA_pasos_7:
	defw 04efbh,04ee5h,04ec1h	; 4ebb  -> brazo_arriba_izquierda_4EFB brazo_arriba_izquierda_4EE5 brazo_arriba_izquierda_4EC1

; ======================================================================
; CODIGO 0x4ec1..0x4f31  (112 bytes)
; ======================================================================


brazo_arriba_izquierda_4EC1:
	push bc			;4ec1
	pop hl			;4ec2
	dec l			;4ec3
	dec l			;4ec4
	ld de,00102h		;4ec5
	call borra_casillas		;4ec8   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01fh		;4ecb   ; que dibujo lleva
	ld de,0f80eh		;4ecf
	call brazo_sitio		;4ed2   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06b32h		;4ed5   ; 0x6B32 Entre la izquierda y arriba
	ld de,00080h		;4ed8
	add hl,de			;4edb
	ld de,0001fh		;4edc
	call pide_dibujo		;4edf   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4ee2   ; brazo_pinta: Los dos sprites del brazo
brazo_arriba_izquierda_4EE5:
	ld de,0f40dh		;4ee5
	call brazo_sitio		;4ee8   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06b32h		;4eeb   ; 0x6B32 Entre la izquierda y arriba
	ld de,00040h		;4eee
	add hl,de			;4ef1
	ld de,0001fh		;4ef2
	call pide_dibujo		;4ef5   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4ef8   ; brazo_pinta: Los dos sprites del brazo
brazo_arriba_izquierda_4EFB:
	ld de,0f309h		;4efb
	call brazo_sitio		;4efe   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06b32h		;4f01   ; 0x6B32 Entre la izquierda y arriba
	ld de,0001fh		;4f04
	call pide_dibujo		;4f07   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4f0a   ; brazo_pinta: Los dos sprites del brazo
brazo_izquierda_abajo:		; Al reves: de la izquierda abajo
	ld hl,0d795h		;4f0d   ; 0xD795 las banderas de la partida
	bit 1,(hl)		;4f10
	jp nz,brazo_queda_derecha		;4f12   ; brazo_queda_derecha: Lo deja escrito en el mapa: a la derecha del eje
	ld a,(ix+014h)		;4f15   ; los cuadros para cambiar de dibujo
	or a			;4f18
	jp z,brazo_queda_arriba		;4f19   ; brazo_queda_arriba: Escrito arriba
	and 007h		;4f1c
	jp nz,brazo_pinta		;4f1e   ; brazo_pinta: Los dos sprites del brazo
	ld a,(ix+014h)		;4f21   ; los cuadros para cambiar de dibujo
	srl a		;4f24
	srl a		;4f26
	srl a		;4f28
	dec a			;4f2a
	ld hl,04f31h		;4f2b   ; 0x4F31 Al reves, el cuarto
	jp salta_tabla		;4f2e   ; salta_tabla: Salta a la direccion A de la tabla HL

; ----------------------------------------------------------------------
; DATOS pasos_8: Al reves, el cuarto
;   0x4f31..0x4f37  (6 bytes)
DATA_pasos_8:
	defw 04f70h,04f5ah,04f37h	; 4f31  -> brazo_izquierda_abajo_4F70 brazo_izquierda_abajo_4F5A brazo_izquierda_abajo_4F37

; ======================================================================
; CODIGO 0x4f37..0x4f8b  (84 bytes)
; ======================================================================


brazo_izquierda_abajo_4F37:
	push bc			;4f37
	pop hl			;4f38
	inc h			;4f39
	ld de,00201h		;4f3a
	call borra_casillas		;4f3d   ; borra_casillas: Borra un trozo del mapa y de la pantalla
	ld (ix+012h),01ch		;4f40   ; que dibujo lleva
	ld de,00509h		;4f44
	call brazo_sitio		;4f47   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06a72h		;4f4a   ; 0x6A72 Entre arriba y la derecha
	ld de,00080h		;4f4d
	add hl,de			;4f50
	ld de,0001ch		;4f51
	call pide_dibujo		;4f54   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4f57   ; brazo_pinta: Los dos sprites del brazo
brazo_izquierda_abajo_4F5A:
	ld de,0040dh		;4f5a
	call brazo_sitio		;4f5d   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06a72h		;4f60   ; 0x6A72 Entre arriba y la derecha
	ld de,00040h		;4f63
	add hl,de			;4f66
	ld de,0001ch		;4f67
	call pide_dibujo		;4f6a   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4f6d   ; brazo_pinta: Los dos sprites del brazo
brazo_izquierda_abajo_4F70:
	ld de,0000eh		;4f70
	call brazo_sitio		;4f73   ; brazo_sitio: Donde va el sprite: la casilla y lo que diga DE
	ld hl,06a72h		;4f76   ; 0x6A72 Entre arriba y la derecha
	ld de,0001ch		;4f79
	call pide_dibujo		;4f7c   ; pide_dibujo: Apunta un dibujo de sprite para cambiarlo en la interrupcion
	jp brazo_pinta		;4f7f   ; brazo_pinta: Los dos sprites del brazo
brazo_acaba:		; La tarea se borra
	ld (ix+000h),000h		;4f82   ; la rutina de la tarea
	ld (ix+001h),000h		;4f86   ; y su parte alta
	ret			;4f8a

; ----------------------------------------------------------------------
; DATOS giros: Los ocho giros: cuatro como las agujas del reloj y cuatro al
;   reves
;   0x4f8b..0x4f9b  (16 bytes)
DATA_giros:
	defw 04b8ah,04c11h,04c97h,04d1dh	; 4f8b  -> brazo_arriba_derecha brazo_derecha_abajo brazo_abajo_izquierda brazo_izquierda_arriba
	defw 04dach,04e21h,04e97h,04f0dh	; 4f93  -> brazo_abajo_derecha brazo_derecha_arriba brazo_arriba_izquierda brazo_izquierda_abajo

; ======================================================================
; CODIGO 0x4f9b..0x52c0  (805 bytes)
; ======================================================================


brazo_sitio:		; Donde va el sprite: la casilla y lo que diga DE
	ld a,(ix+008h)		;4f9b   ; la columna
	add a,a			;4f9e   ; ocho puntos por casilla
	add a,a			;4f9f
	add a,a			;4fa0
	add a,d			;4fa1
	ld (ix+004h),a		;4fa2   ; la X, en puntos
	ld a,(ix+009h)		;4fa5   ; la fila
	add a,a			;4fa8
	add a,a			;4fa9
	add a,a			;4faa
	sub e			;4fab
	ld (ix+006h),a		;4fac   ; la Y, en puntos
	ret			;4faf
brazo_pinta:		; Los dos sprites del brazo
	dec (ix+014h)		;4fb0   ; los cuadros para cambiar de dibujo
	ld hl,060d2h		;4fb3   ; 0x60D2 El color 14: los brazos que giran
	ld d,(ix+004h)		;4fb6   ; la X, en puntos
	ld e,(ix+006h)		;4fb9   ; la Y, en puntos
	ld a,(ix+012h)		;4fbc   ; que dibujo lleva
	add a,a			;4fbf
	add a,a			;4fc0
	add a,a			;4fc1
	ld b,a			;4fc2
	call pon_sprite		;4fc3   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
	ld hl,060c2h		;4fc6   ; 0x60C2 El color 1, sumado al otro sprite: el contorno
	ld d,(ix+004h)		;4fc9   ; la X, en puntos
	ld e,(ix+006h)		;4fcc   ; la Y, en puntos
	ld a,(ix+012h)		;4fcf   ; que dibujo lleva
	add a,a			;4fd2
	add a,a			;4fd3
	add a,a			;4fd4
	add a,004h		;4fd5
	ld b,a			;4fd7
	jp pon_sprite		;4fd8   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
libre_ancho:		; ¿Estan vacias tres casillas de ancho por dos de alto? Con acarreo, no
	ld (ix+008h),b		;4fdb   ; la columna
	ld (ix+009h),c		;4fde   ; la fila
	ld b,002h		;4fe1
libre_ancho_4FE3:
	ld c,b			;4fe3
	ld b,003h		;4fe4
libre_ancho_4FE6:
	ld a,(ix+009h)		;4fe6   ; la fila
	add a,a			;4fe9
	add a,a			;4fea
	ld l,a			;4feb
	ld h,000h		;4fec
	add hl,hl			;4fee   ; 32 casillas por fila
	add hl,hl			;4fef
	add hl,hl			;4ff0
	ld e,(ix+008h)		;4ff1   ; la columna
	ld d,000h		;4ff4
	add hl,de			;4ff6
	ld de,0d200h		;4ff7   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	add hl,de			;4ffa
	ld a,(hl)			;4ffb
	or a			;4ffc   ; ¿vacia?
	jr nz,libre_ancho_5014		;4ffd
	inc (ix+008h)		;4fff   ; la columna
	djnz libre_ancho_4FE6		;5002
	dec (ix+008h)		;5004   ; la columna
	dec (ix+008h)		;5007   ; la columna
	dec (ix+008h)		;500a   ; la columna
	inc (ix+009h)		;500d   ; la fila
	ld b,c			;5010
	djnz libre_ancho_4FE3		;5011
	scf			;5013   ; sin acarreo: hay sitio
libre_ancho_5014:
	ccf			;5014
	ret			;5015
libre_alto:		; ¿Y dos de ancho por tres de alto?
	ld (ix+008h),b		;5016   ; la columna
	ld (ix+009h),c		;5019   ; la fila
	ld b,003h		;501c
libre_alto_501E:
	ld c,b			;501e
	ld b,002h		;501f
libre_alto_5021:
	ld a,(ix+009h)		;5021   ; la fila
	add a,a			;5024
	add a,a			;5025
	ld l,a			;5026
	ld h,000h		;5027
	add hl,hl			;5029
	add hl,hl			;502a
	add hl,hl			;502b
	ld e,(ix+008h)		;502c   ; la columna
	ld d,000h		;502f
	add hl,de			;5031
	ld de,0d200h		;5032   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	add hl,de			;5035
	ld a,(hl)			;5036
	or a			;5037   ; ¿vacia?
	jr nz,libre_alto_504C		;5038
	inc (ix+008h)		;503a   ; la columna
	djnz libre_alto_5021		;503d
	dec (ix+008h)		;503f   ; la columna
	dec (ix+008h)		;5042   ; la columna
	inc (ix+009h)		;5045   ; la fila
	ld b,c			;5048
	djnz libre_alto_501E		;5049
	scf			;504b
libre_alto_504C:
	ccf			;504c
	ret			;504d
salta_tabla:		; Salta a la direccion A de la tabla HL
	add a,a			;504e   ; dos bytes por direccion
	ld e,a			;504f
	ld d,000h		;5050
	add hl,de			;5052
	ld a,(hl)			;5053
	inc hl			;5054
	ld h,(hl)			;5055
	ld l,a			;5056
	jp (hl)			;5057
marca:		; La marca de elegir gato: cuatro columnas y dos filas
	ld a,(0d125h)		;5058   ; 0xD125 las teclas recien apretadas, a 0
	bit 3,a		;505b   ; ¿derecha?
	jr nz,marca_507D		;505d
	ld a,(ix+004h)		;505f   ; la X, en puntos
	cp 0c0h		;5062   ; de la ultima columna, a la primera
	jr nz,marca_5071		;5064
	ld a,(0d797h)		;5066   ; 0xD797 que gato va: de la 0 a la 7
	sub 003h		;5069
	ld (0d797h),a		;506b   ; 0xD797 que gato va: de la 0 a la 7
	xor a			;506e
	jr marca_5077		;506f
marca_5071:
	ld hl,0d797h		;5071   ; 0xD797 que gato va: de la 0 a la 7
	inc (hl)			;5074
	add a,040h		;5075   ; cada gato, 64 puntos mas alla
marca_5077:
	ld (ix+004h),a		;5077   ; la X, en puntos
	jp marca_50C8		;507a
marca_507D:
	bit 2,a		;507d   ; ¿izquierda?
	jr nz,marca_509F		;507f
	ld a,(ix+004h)		;5081   ; la X, en puntos
	or a			;5084
	jr nz,marca_5093		;5085
	ld a,(0d797h)		;5087   ; 0xD797 que gato va: de la 0 a la 7
	add a,003h		;508a
	ld (0d797h),a		;508c   ; 0xD797 que gato va: de la 0 a la 7
	ld a,0c0h		;508f
	jr marca_5099		;5091
marca_5093:
	ld hl,0d797h		;5093   ; 0xD797 que gato va: de la 0 a la 7
	dec (hl)			;5096
	sub 040h		;5097
marca_5099:
	ld (ix+004h),a		;5099   ; la X, en puntos
	jp marca_50C8		;509c
marca_509F:
	bit 0,a		;509f   ; ¿arriba o abajo?
	jr z,marca_50A7		;50a1
	bit 1,a		;50a3
	jr nz,marca_50CD		;50a5
marca_50A7:
	ld a,(ix+006h)		;50a7   ; la Y, en puntos
	or a			;50aa
	jr nz,marca_50B9		;50ab
	ld a,(0d797h)		;50ad   ; 0xD797 que gato va: de la 0 a la 7
	add a,004h		;50b0   ; la fila de abajo son cuatro mas
	ld (0d797h),a		;50b2   ; 0xD797 que gato va: de la 0 a la 7
	ld a,058h		;50b5
	jr marca_50C2		;50b7
marca_50B9:
	ld a,(0d797h)		;50b9   ; 0xD797 que gato va: de la 0 a la 7
	sub 004h		;50bc
	ld (0d797h),a		;50be   ; 0xD797 que gato va: de la 0 a la 7
	xor a			;50c1
marca_50C2:
	ld (ix+006h),a		;50c2   ; la Y, en puntos
	jp marca_50C8		;50c5
marca_50C8:
	ld a,013h		;50c8   ; el de la marca y el de acabar
	call 0012dh		;50ca   ; DMSYS: tocar un sonido
marca_50CD:
	ld a,(0d101h)		;50cd   ; 0xD101 la cuenta de cuadros
	and 00fh		;50d0
	bit 0,a		;50d2   ; parpadea
	jr z,marca_50DF		;50d4
	ld b,010h		;50d6
	ld hl,060e2h		;50d8   ; 0x60E2 El color de la marca de elegir gato: cambia en cada cuadro
marca_50DB:
	ld (hl),a			;50db
	inc hl			;50dc
	djnz marca_50DB		;50dd
marca_50DF:
	ld hl,06c32h		;50df   ; donde va cada esquina
	ld b,00ah		;50e2
marca_50E4:
	ld a,(hl)			;50e4
	inc hl			;50e5
	add a,(ix+004h)		;50e6   ; la X, en puntos
	ld d,a			;50e9
	ld a,(hl)			;50ea
	inc hl			;50eb
	add a,(ix+006h)		;50ec   ; la Y, en puntos
	ld e,a			;50ef
	push hl			;50f0
	ld hl,060e2h		;50f1   ; 0x60E2 El color de la marca de elegir gato: cambia en cada cuadro
	push bc			;50f4
	ld b,000h		;50f5
	call pon_sprite		;50f7   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
	pop bc			;50fa
	pop hl			;50fb
	djnz marca_50E4		;50fc
	ld b,006h		;50fe
marca_5100:
	ld a,(hl)			;5100
	inc hl			;5101
	add a,(ix+004h)		;5102   ; la X, en puntos
	ld d,a			;5105
	ld a,(hl)			;5106
	inc hl			;5107
	add a,(ix+006h)		;5108   ; la Y, en puntos
	ld e,a			;510b
	push hl			;510c
	ld hl,060e2h		;510d   ; un color distinto cada vez
	ld (ix+012h),a		;5110   ; que dibujo lleva
	push bc			;5113
	ld b,004h		;5114
	call pon_sprite		;5116   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
	pop bc			;5119
	pop hl			;511a
	djnz marca_5100		;511b
	ret			;511d
corre:		; El gato de los nombres: corre sin parar
	inc (ix+004h)		;511e   ; la X, en puntos
	inc (ix+014h)		;5121   ; los cuadros para cambiar de dibujo
	ld a,(ix+014h)		;5124   ; los cuadros para cambiar de dibujo
	cp 004h		;5127
	jr c,corre_5138		;5129
	ld a,(ix+012h)		;512b   ; que dibujo lleva
	inc a			;512e
	and 003h		;512f
	ld (ix+012h),a		;5131   ; que dibujo lleva
	ld (ix+014h),000h		;5134   ; los cuadros para cambiar de dibujo
corre_5138:
	ld hl,060b2h		;5138   ; 0x60B2 El color 10 en las 16 lineas: el cuerpo
	ld d,(ix+004h)		;513b   ; la X, en puntos
	ld e,(ix+006h)		;513e   ; la Y, en puntos
	ld a,(ix+012h)		;5141   ; que dibujo lleva
	add a,a			;5144
	add a,a			;5145
	add a,a			;5146
	ld b,a			;5147
	call pon_sprite		;5148   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
	ld hl,060f2h		;514b   ; 0x60F2 El color 3, sumado al otro sprite
	ld d,(ix+004h)		;514e   ; la X, en puntos
	ld e,(ix+006h)		;5151   ; la Y, en puntos
	ld a,(ix+012h)		;5154   ; que dibujo lleva
	add a,a			;5157
	add a,a			;5158
	add a,a			;5159
	add a,004h		;515a
	ld b,a			;515c
	jp pon_sprite		;515d   ; pon_sprite: Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
corre_y_para:		; La ultima: corre hasta el centro y se sienta
	ld a,(ix+002h)		;5160   ; como esta: mira a la izquierda, da un paso, salta
	bit 7,a		;5163
	jr z,corre_y_para_516E		;5165
	ld l,(ix+010h)		;5167   ; el paso en el que esta
	ld h,(ix+011h)		;516a   ; y su parte alta
	jp (hl)			;516d
corre_y_para_516E:
	inc (ix+004h)		;516e   ; la X, en puntos
	inc (ix+014h)		;5171   ; los cuadros para cambiar de dibujo
	inc (ix+015h)		;5174   ; los cuadros que le quedan al paso
	ld a,(ix+014h)		;5177   ; los cuadros para cambiar de dibujo
	cp 004h		;517a   ; cuatro cuadros por dibujo
	jr c,corre_y_para_518B		;517c
	ld a,(ix+012h)		;517e   ; que dibujo lleva
	inc a			;5181
	and 003h		;5182
	ld (ix+012h),a		;5184   ; que dibujo lleva
	ld (ix+014h),000h		;5187   ; los cuadros para cambiar de dibujo
corre_y_para_518B:
	ld a,(ix+015h)		;518b   ; los cuadros que le quedan al paso
	cp 078h		;518e   ; 120 puntos: hasta el centro
	jp nz,corre_5138		;5190
	ld hl,corre_sentado		;5193
	ld (ix+010h),l		;5196   ; el paso en el que esta
	ld (ix+011h),h		;5199   ; y su parte alta
	ld (ix+012h),019h		;519c   ; el dibujo de sentarse
	set 7,(ix+002h)		;51a0   ; ¿ya ha empezado?
	jp corre_5138		;51a4
corre_sentado:		; Un segundo sentado
	inc (ix+016h)		;51a7   ; los cuadros que lleva cayendo
	ld a,(ix+016h)		;51aa   ; los cuadros que lleva cayendo
	cp 03ch		;51ad   ; un segundo
	jp nz,corre_5138		;51af
	ld hl,corre_fin		;51b2
	ld (ix+010h),l		;51b5   ; el paso en el que esta
	ld (ix+011h),h		;51b8   ; y su parte alta
	ld (ix+012h),009h		;51bb   ; que dibujo lleva
corre_fin:		; Y se queda mirando
	jp corre_5138		;51bf
carga_dibujos:		; Los dibujos a la pantalla escondida y la portada de elegir gato, comprimida, a la VRAM
	ld a,001h		;51c2   ; el modulo 21: los dibujos
	call 0c009h		;51c4   ; DMSYS: leer un modulo en 0x8000
	ld hl,08000h		;51c7
	ld de,00020h		;51ca   ; en la fila 256 de la VRAM, donde no se ve
	ld bc,00010h		;51cd   ; 256 x 128 puntos: los 16 KB del modulo
	call manda_bloque		;51d0   ; manda_bloque: Copia un bloque de la memoria a la pantalla: DE sitio y BC tamano, de ocho en ocho puntos
	ld a,005h		;51d3   ; el modulo 25: la pantalla de elegir gato
	call 0c009h		;51d5   ; DMSYS: leer un modulo en 0x8000
	ld hl,08000h		;51d8
	call vram_escribe_alta		;51db   ; vram_escribe_alta: La misma, en los 64 KB de arriba
	ld hl,08000h		;51de
	ld de,04000h		;51e1   ; 16 KB
carga_dibujos_51E4:
	outi		;51e4
	dec de			;51e6
	ld a,d			;51e7
	or e			;51e8
	jr nz,carga_dibujos_51E4		;51e9
carga_menu:		; El modulo 22: la portada y el editor
	ld a,002h		;51eb   ; el modulo 22: la portada y el editor
	call 0c009h		;51ed   ; DMSYS: leer un modulo en 0x8000
	jp 0c00ch		;51f0   ; DMSYS: la memoria en la pagina 0
carga_gatos:		; El modulo 26: los otros gatos
	ld a,006h		;51f3   ; el modulo 26: los otros gatos
	call 0c009h		;51f5   ; DMSYS: leer un modulo en 0x8000
	jp 0c00ch		;51f8   ; DMSYS: la memoria en la pagina 0
carga_rondas:		; Las 40 rondas, a la VRAM
	ld a,003h		;51fb   ; el modulo 23: las rondas 1 a 20
	call 0c009h		;51fd   ; DMSYS: leer un modulo en 0x8000
	ld hl,08000h		;5200
	ld de,00040h		;5203   ; en la fila 512
	ld bc,00010h		;5206
	call manda_bloque		;5209   ; manda_bloque: Copia un bloque de la memoria a la pantalla: DE sitio y BC tamano, de ocho en ocho puntos
	ld a,004h		;520c   ; el modulo 24: las rondas 21 a 40
	call 0c009h		;520e   ; DMSYS: leer un modulo en 0x8000
	ld hl,08000h		;5211
	ld de,0004fh		;5214   ; y detras: 30 sectores mas alla
	ld bc,00010h		;5217
	call manda_bloque		;521a   ; manda_bloque: Copia un bloque de la memoria a la pantalla: DE sitio y BC tamano, de ocho en ocho puntos
	jp 0c00ch		;521d   ; DMSYS: la memoria en la pagina 0
guarda_ronda:		; Apunta en el disco hasta donde se ha llegado
	ld a,(0d796h)		;5220   ; 0xD796 hasta que ronda se ha llegado
	ld b,a			;5223
	ld a,(0d791h)		;5224   ; 0xD791 la ronda
	cp 029h		;5227   ; 41 rondas: ya estan todas pasadas
	ret z			;5229
	cp b			;522a   ; ¿se ha llegado mas lejos que nunca?
	ret z			;522b
	ret c			;522c
	ld (0d796h),a		;522d   ; 0xD796 hasta que ronda se ha llegado
	call quita_interrupcion		;5230   ; quita_interrupcion: Deja el gancho que habia: para leer el disco
	call mira_disco		;5233   ; mira_disco: ¿Es el disco del juego? Mira la etiqueta "DS #NYAN"
	jr c,guarda_ronda_mal		;5236   ; guarda_ronda_mal: No es el disco del juego: no se guarda
	ld c,01ah		;5238   ; BDOS 1Ah: donde leer
	ld de,0b800h		;523a   ; 0xB800 el sector 1439: la ronda a la que se ha llegado
	call 0f37dh		;523d   ; el BDOS: el disco
	ld hl,0b800h		;5240   ; 0xB800 el sector 1439: la ronda a la que se ha llegado
	ld a,(0d791h)		;5243   ; 0xD791 la ronda
	ld (hl),a			;5246
	ld a,(0d792h)		;5247   ; 0xD792 la ronda, para escribirla
	inc hl			;524a
	ld (hl),a			;524b
	ld c,030h		;524c
	ld de,0059fh		;524e   ; el sector 1439, el ultimo del disco
	ld hl,00100h		;5251   ; un sector
	call 0f37dh		;5254   ; el BDOS: el disco
	call pon_interrupcion		;5257   ; pon_interrupcion: El gancho de cada cuadro, a la interrupcion del juego
	or a			;525a
	ret			;525b
guarda_ronda_mal:		; No es el disco del juego: no se guarda
	call pon_interrupcion		;525c   ; pon_interrupcion: El gancho de cada cuadro, a la interrupcion del juego
	scf			;525f
	ret			;5260
lee_ronda:		; Lee del disco hasta donde se llego
	call mira_disco		;5261   ; mira_disco: ¿Es el disco del juego? Mira la etiqueta "DS #NYAN"
	jr c,lee_ronda_5294		;5264
	ld c,01ah		;5266   ; BDOS 1Ah: donde leer
	ld de,0b800h		;5268   ; 0xB800 el sector 1439: la ronda a la que se ha llegado
	call 0f37dh		;526b   ; el BDOS: el disco
	ld c,02fh		;526e
	ld de,0059fh		;5270
	ld hl,00100h		;5273
	call 0f37dh		;5276   ; lo guardado
	or a			;5279   ; ¿ha fallado?
	jr nz,lee_ronda_5294		;527a
	ld hl,0b800h		;527c   ; 0xB800 el sector 1439: la ronda a la que se ha llegado
	ld a,(hl)			;527f
	or a			;5280   ; 0: nada guardado
	jr z,lee_ronda_5294		;5281
	cp 029h		;5283   ; y mas de 40, no vale
	jr nc,lee_ronda_5294		;5285
	ld (0d791h),a		;5287   ; 0xD791 la ronda
	ld (0d796h),a		;528a   ; 0xD796 hasta que ronda se ha llegado
	inc hl			;528d
	ld a,(hl)			;528e
	ld (0d792h),a		;528f   ; 0xD792 la ronda, para escribirla
	or a			;5292
	ret			;5293
lee_ronda_5294:
	scf			;5294
	ret			;5295
mira_disco:		; ¿Es el disco del juego? Mira la etiqueta "DS #NYAN"
	ld c,01ah		;5296   ; BDOS 1Ah: donde leer
	ld de,0b800h		;5298   ; 0xB800 el sector 1439: la ronda a la que se ha llegado
	call 0f37dh		;529b   ; el BDOS: el disco
	ld c,02fh		;529e   ; el sector 0: el arranque
	ld de,00000h		;52a0
	ld hl,00100h		;52a3
	call 0f37dh		;52a6   ; el BDOS: el disco
	or a			;52a9
	jr nz,mira_disco_52BE		;52aa
	ld hl,0b803h		;52ac
	ld de,052c0h		;52af   ; "DS #NYAN"
	ld b,008h		;52b2
mira_disco_52B4:
	ld a,(de)			;52b4
	inc de			;52b5
	cp (hl)			;52b6   ; ¿la misma letra?
	jr nz,mira_disco_52BE		;52b7
	inc hl			;52b9
	djnz mira_disco_52B4		;52ba
	or a			;52bc
	ret			;52bd
mira_disco_52BE:
	scf			;52be   ; con acarreo: no es
	ret			;52bf

; ----------------------------------------------------------------------
; DATOS etiqueta: "DS #NYAN": la marca del disco del juego
;   0x52c0..0x52c8  (8 bytes)
DATA_etiqueta:
	defb 044h,053h,020h,023h,04eh,059h,041h,04eh	; 52c0  DS #NYAN

; ======================================================================
; CODIGO 0x52c8..0x58f7  (1583 bytes)
; ======================================================================


lee_teclas:		; Las teclas, y cuales acaban de apretarse
	call 00118h		;52c8   ; DMSYS: leer el teclado y los mandos
	ld a,(0d126h)		;52cb   ; 0xD126 las teclas del cuadro anterior
	ld b,a			;52ce
	ld a,(0c024h)		;52cf   ; 0xC024 las teclas y los botones, sin apretar a 1
	ld (0d126h),a		;52d2   ; 0xD126 las teclas del cuadro anterior
	and b			;52d5   ; las que antes no estaban
	xor b			;52d6
	cpl			;52d7
	ld (0d125h),a		;52d8   ; 0xD125 las teclas recien apretadas, a 0
	ret			;52db
espera_teclas:		; Un cuadro, y ¿ha apretado para seguir?
	call espera_cuadro		;52dc   ; espera_cuadro: Espera un cuadro
	call lee_teclas		;52df   ; lee_teclas: Las teclas, y cuales acaban de apretarse
	ld a,(0d125h)		;52e2   ; 0xD125 las teclas recien apretadas, a 0
	bit 5,a		;52e5   ; la barra, Z o el segundo boton
	ret			;52e7
pon_pantalla:		; SCREEN 5, con sprites de 16 x 16
	di			;52e8   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;52e9   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;52ec
	inc c			;52ed
	ld a,(0f3dfh)		;52ee   ; 0xF3DF copia de R#0
	and 0f1h		;52f1   ; los modos, fuera
	or 006h		;52f3   ; SCREEN 5
	ld (0f3dfh),a		;52f5   ; 0xF3DF copia de R#0
	out (c),a		;52f8
	ld a,080h		;52fa   ; R#0: modo de pantalla
	out (c),a		;52fc
	ld a,(0f3e0h)		;52fe   ; 16 x 16, sin ampliar
	and 0e7h		;5301
	or 000h		;5303
	ld (0f3e0h),a		;5305   ; 0xF3E0 copia de R#1
	out (c),a		;5308
	ld a,081h		;530a   ; R#1
	out (c),a		;530c
	ld a,00fh		;530e   ; R#6: los dibujos de los sprites, en 0x7800
	out (c),a		;5310
	ld a,086h		;5312   ; R#6: los dibujos de los sprites
	out (c),a		;5314
	ld a,0efh		;5316   ; R#5: donde estan, en 0x7600
	out (c),a		;5318
	ld a,085h		;531a   ; R#5: donde estan los sprites
	out (c),a		;531c
	ld a,000h		;531e
	out (c),a		;5320
	ld a,08bh		;5322   ; R#11: donde estan los sprites, arriba
	out (c),a		;5324
	ei			;5326
ver_pagina:		; Que pagina se ve
	xor a			;5327
	rrca			;5328
	rrca			;5329
	rrca			;532a
	and 060h		;532b   ; la pagina, a los bits 5 y 6
	or 01fh		;532d
	ld b,a			;532f
	ld a,(0c017h)		;5330   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;5333
	inc c			;5334
	di			;5335
	out (c),b		;5336
	ld a,082h		;5338   ; R#2: que pagina se ve
	out (c),a		;533a
	ei			;533c
	ret			;533d
espera_vdp:		; Espera a que el VDP acabe
	call lee_estado		;533e   ; lee_estado: El registro de estado 2
	and 001h		;5341   ; el bit 0: sigue ocupado
	jr nz,espera_vdp		;5343   ; espera_vdp: Espera a que el VDP acabe
	ret			;5345
lee_estado:		; El registro de estado 2
	di			;5346   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;5347   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;534a
	inc c			;534b
	ld a,002h		;534c
	out (c),a		;534e
	ld a,08fh		;5350   ; R#15: que estado se lee
	out (c),a		;5352
	ld a,(0c017h)		;5354   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;5357
	inc c			;5358
	in a,(c)		;5359
	ld b,000h		;535b
	out (c),b		;535d
	ld b,08fh		;535f
	out (c),b		;5361
	ei			;5363
	ret			;5364
manda_bloque:		; Copia un bloque de la memoria a la pantalla: DE sitio y BC tamano, de ocho en ocho puntos
	push hl			;5365
	push bc			;5366
	call espera_vdp		;5367   ; con las interrupciones quitadas
	di			;536a   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;536b   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;536e
	inc c			;536f
	ld a,024h		;5370   ; desde el registro 36
	out (c),a		;5372
	ld a,091h		;5374   ; R#17: por que registro se empieza
	out (c),a		;5376   ; R#17: a partir de que registro
	inc c			;5378
	inc c			;5379
	ld a,d			;537a
	add a,a			;537b
	ld l,a			;537c
	ld h,000h		;537d
	add hl,hl			;537f
	add hl,hl			;5380
	out (c),l		;5381   ; a X
	xor a			;5383
	out (c),h		;5384   ; X, lo alto
	ld a,e			;5386
	add a,a			;5387
	ld l,a			;5388
	ld h,000h		;5389
	add hl,hl			;538b
	add hl,hl			;538c
	out (c),l		;538d   ; a Y
	xor a			;538f
	out (c),h		;5390   ; a que pagina
	pop de			;5392
	ld a,d			;5393
	add a,a			;5394
	ld l,a			;5395
	ld h,000h		;5396
	add hl,hl			;5398
	add hl,hl			;5399
	out (c),l		;539a   ; el ancho
	ld d,l			;539c
	xor a			;539d
	out (c),h		;539e   ; el ancho, lo alto
	ld a,e			;53a0
	add a,a			;53a1
	ld l,a			;53a2
	ld h,000h		;53a3
	add hl,hl			;53a5
	add hl,hl			;53a6
	out (c),l		;53a7   ; el alto
	ld e,l			;53a9
	xor a			;53aa
	out (c),h		;53ab   ; el alto, lo alto
	pop hl			;53ad
	ld a,(hl)			;53ae
	inc hl			;53af
	out (c),a		;53b0   ; el color
	xor a			;53b2
	out (c),a		;53b3   ; en que sentido
	ld a,0f0h		;53b5   ; F0h: del ordenador a la pantalla, byte a byte
	out (c),a		;53b7   ; y la orden: el VDP empieza
	ld a,(0c017h)		;53b9   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;53bc
	inc c			;53bd
	ld a,0ach		;53be   ; los demas bytes, por el registro 44
	out (c),a		;53c0
	ld a,091h		;53c2   ; R#17: por que registro se empieza
	out (c),a		;53c4
	inc c			;53c6
	inc c			;53c7
	srl d		;53c8
	ld b,d			;53ca
	dec b			;53cb
	ei			;53cc
manda_bloque_53CD:
	otir		;53cd
	ld b,d			;53cf
	dec e			;53d0
	jr nz,manda_bloque_53CD		;53d1
	ret			;53d3
copia_bloque:		; Copia un bloque de una parte a otra de la VRAM
	push bc			;53d4
	call espera_vdp		;53d5   ; espera_vdp: Espera a que el VDP acabe
	di			;53d8   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;53d9   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;53dc
	inc c			;53dd
	ld a,020h		;53de   ; desde el registro 32
	out (c),a		;53e0
	ld a,091h		;53e2   ; R#17: por que registro se empieza
	out (c),a		;53e4   ; R#17: a partir de que registro
	inc c			;53e6
	inc c			;53e7
	ex de,hl			;53e8
	push hl			;53e9
	ld a,d			;53ea
	add a,a			;53eb
	ld l,a			;53ec
	ld h,000h		;53ed
	add hl,hl			;53ef
	add hl,hl			;53f0
	out (c),l		;53f1   ; copiar desde X
	xor a			;53f3
	out (c),h		;53f4   ; X, lo alto
	ld a,e			;53f6
	add a,a			;53f7
	ld l,a			;53f8
	ld h,000h		;53f9
	add hl,hl			;53fb
	add hl,hl			;53fc
	out (c),l		;53fd   ; desde Y
	xor a			;53ff
	out (c),h		;5400   ; de que pagina
	pop de			;5402
	ld a,d			;5403
	add a,a			;5404
	ld l,a			;5405
	ld h,000h		;5406
	add hl,hl			;5408
	add hl,hl			;5409
	out (c),l		;540a   ; a X
	xor a			;540c
	out (c),h		;540d   ; X, lo alto
	ld a,e			;540f
	add a,a			;5410
	ld l,a			;5411
	ld h,000h		;5412
	add hl,hl			;5414
	add hl,hl			;5415
	out (c),l		;5416   ; a Y
	xor a			;5418
	out (c),h		;5419   ; a que pagina
	pop de			;541b
	ld a,d			;541c
	add a,a			;541d
	ld l,a			;541e
	ld h,000h		;541f
	add hl,hl			;5421
	add hl,hl			;5422
	out (c),l		;5423   ; el ancho
	xor a			;5425
	out (c),h		;5426   ; el ancho, lo alto
	ld a,e			;5428
	add a,a			;5429
	ld l,a			;542a
	ld h,000h		;542b
	add hl,hl			;542d
	add hl,hl			;542e
	out (c),l		;542f   ; el alto
	xor a			;5431
	out (c),h		;5432   ; el alto, lo alto
	xor a			;5434
	out (c),a		;5435   ; el color
	xor a			;5437
	out (c),a		;5438   ; en que sentido
	ld a,0d0h		;543a   ; D0h: copiar dentro de la VRAM, byte a byte
	out (c),a		;543c   ; y la orden: el VDP empieza
	ei			;543e
	ret			;543f
rellena_bloque:		; Rellena un bloque de un color. Nadie la llama
	push bc			;5440
	call espera_vdp		;5441   ; espera_vdp: Espera a que el VDP acabe
	di			;5444   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;5445   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;5448
	inc c			;5449
	ld a,024h		;544a
	out (c),a		;544c
	ld a,091h		;544e   ; R#17: por que registro se empieza
	out (c),a		;5450   ; R#17: a partir de que registro
	inc c			;5452
	inc c			;5453
	ex de,hl			;5454
	push hl			;5455
	ld a,d			;5456
	add a,a			;5457
	ld l,a			;5458
	ld h,000h		;5459
	add hl,hl			;545b
	add hl,hl			;545c
	out (c),l		;545d   ; a X
	xor a			;545f
	out (c),h		;5460   ; X, lo alto
	ld a,e			;5462
	add a,a			;5463
	ld l,a			;5464
	ld h,000h		;5465
	add hl,hl			;5467
	add hl,hl			;5468
	out (c),l		;5469   ; a Y
	xor a			;546b
	out (c),h		;546c   ; a que pagina
	pop de			;546e
	ld a,d			;546f
	add a,a			;5470
	ld l,a			;5471
	ld h,000h		;5472
	add hl,hl			;5474
	add hl,hl			;5475
	out (c),l		;5476   ; el ancho
	xor a			;5478
	out (c),h		;5479   ; el ancho, lo alto
	ld a,e			;547b
	add a,a			;547c
	ld l,a			;547d
	ld h,000h		;547e
	add hl,hl			;5480
	add hl,hl			;5481
	out (c),l		;5482   ; el alto
	xor a			;5484
	out (c),h		;5485   ; el alto, lo alto
	pop de			;5487
	out (c),d		;5488   ; el color
	xor a			;548a
	out (c),a		;548b   ; en que sentido
	ld a,0c0h		;548d   ; C0h: rellenar
	out (c),a		;548f   ; y la orden: el VDP empieza
	ei			;5491
	jp espera_vdp		;5492   ; espera_vdp: Espera a que el VDP acabe
pinta_sprites:		; Los sprites y sus colores, a la VRAM
	ld a,(0d103h)		;5495   ; 0xD103 cuantos sprites van en este cuadro
	or a			;5498   ; ¿hay sprites que pintar?
	ret z			;5499
	ld hl,07600h		;549a   ; la tabla de sprites
	call vram_escribe		;549d   ; vram_escribe: La direccion de la VRAM donde se escribe
	di			;54a0
	ld hl,0d700h		;54a1   ; 0xD700 los sprites: Y, X y dibujo
	ld a,(0d103h)		;54a4   ; 0xD103 cuantos sprites van en este cuadro
	inc a			;54a7   ; uno mas: el que corta la lista
	add a,a			;54a8
	add a,a			;54a9
	ld b,a			;54aa
	otir		;54ab
	ld hl,07400h		;54ad   ; sus colores, 16 bytes por sprite
	call vram_escribe		;54b0   ; vram_escribe: La direccion de la VRAM donde se escribe
	di			;54b3
	ld hl,0d500h		;54b4   ; 0xD500 los colores de los sprites, linea a linea
	ld a,(0d103h)		;54b7   ; 0xD103 cuantos sprites van en este cuadro
	add a,a			;54ba
	add a,a			;54bb
	add a,a			;54bc
	add a,a			;54bd
	ld b,a			;54be
	jr nc,pinta_sprites_54C3		;54bf
	otir		;54c1
pinta_sprites_54C3:
	otir		;54c3
	xor a			;54c5
	ld (0d103h),a		;54c6   ; 0xD103 cuantos sprites van en este cuadro
	ret			;54c9
vram_escribe:		; La direccion de la VRAM donde se escribe
	di			;54ca   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;54cb   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;54ce
	inc c			;54cf
	ld a,h			;54d0
	rlca			;54d1
	rlca			;54d2
	and 003h		;54d3   ; la direccion, bits 14 y 15
	out (c),a		;54d5
	ld a,08eh		;54d7   ; R#14
	out (c),a		;54d9
	nop			;54db
	out (c),l		;54dc
	ld a,h			;54de
	and 03fh		;54df
	or 040h		;54e1
	out (c),a		;54e3
	dec c			;54e5
	ei			;54e6
	ret			;54e7
vram_escribe_alta:		; La misma, en los 64 KB de arriba
	di			;54e8   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;54e9   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;54ec
	inc c			;54ed
	ld a,h			;54ee
	rlca			;54ef
	rlca			;54f0
	and 003h		;54f1
	or 004h		;54f3   ; bit 16: la mitad de arriba
	out (c),a		;54f5
	ld a,08eh		;54f7   ; R#14: los bits altos de la direccion
	out (c),a		;54f9
	nop			;54fb
	out (c),l		;54fc
	ld a,h			;54fe
	and 03fh		;54ff
	or 040h		;5501
	out (c),a		;5503
	dec c			;5505
	ei			;5506
	ret			;5507
vram_lee_alta:		; Para leer de los 64 KB de arriba
	di			;5508   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;5509   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;550c
	inc c			;550d
	ld a,h			;550e
	rlca			;550f
	rlca			;5510
	and 003h		;5511
	or 004h		;5513
	out (c),a		;5515
	ld a,08eh		;5517   ; R#14: los bits altos de la direccion
	out (c),a		;5519
	nop			;551b
	out (c),l		;551c
	ld a,h			;551e
	and 03fh		;551f
	out (c),a		;5521
	dec c			;5523
	ei			;5524
	ret			;5525
pon_sprite:		; Apunta un sprite: D la Y, E la X, B el dibujo y HL sus colores
	push hl			;5526
	push de			;5527
	ld a,(0d103h)		;5528   ; 0xD103 cuantos sprites van en este cuadro
	add a,a			;552b
	add a,a			;552c
	ld e,a			;552d
	ld d,000h		;552e
	ld hl,0d700h		;5530   ; cuatro bytes por sprite
	add hl,de			;5533
	pop de			;5534
	ld (hl),e			;5535
	inc hl			;5536
	ld (hl),d			;5537
	inc hl			;5538
	ld (hl),b			;5539
	ld a,(0d103h)		;553a   ; 0xD103 cuantos sprites van en este cuadro
	add a,a			;553d
	add a,a			;553e
	ld l,a			;553f
	ld h,000h		;5540
	add hl,hl			;5542
	add hl,hl			;5543
	ld de,0d500h		;5544   ; y 16 de colores
	add hl,de			;5547
	ex de,hl			;5548
	pop hl			;5549
	ld bc,00010h		;554a
	ldir		;554d   ; una linea, un color
	ld hl,0d103h		;554f   ; 0xD103 cuantos sprites van en este cuadro
	inc (hl)			;5552
	ret			;5553
pon_casilla:		; Pinta la casilla A en la columna D y la fila E
	ld l,a			;5554
	ld h,000h		;5555
	add hl,hl			;5557   ; 32 casillas por fila en la hoja de dibujos
	add hl,hl			;5558
	add hl,hl			;5559
	ld a,h			;555a
	add a,020h		;555b   ; que esta en la fila 32: la 256 de la VRAM
	ld h,l			;555d
	ld l,a			;555e
	ld a,h			;555f
	srl a		;5560
	srl a		;5562
	srl a		;5564
	ld h,a			;5566
	ld bc,00101h		;5567   ; una casilla
	jp copia_bloque		;556a   ; copia_bloque: Copia un bloque de una parte a otra de la VRAM
pinta_ronda:		; Pinta el mapa, busca al gato y cuenta los ovillos
	ld hl,0d795h		;556d   ; 0xD795 las banderas de la partida
	set 6,(hl)		;5570   ; de momento, sin salida
	ld hl,0d200h		;5572   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	ld ix,0d000h		;5575   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
	ld de,00000h		;5579
	ld (0d127h),de		;557c   ; 0xD127 cuantos ovillos quedan
	ld (ix+004h),008h		;5580   ; por si el mapa no dice donde esta el gato
	ld (ix+006h),010h		;5584   ; la Y, en puntos
	ld (ix+008h),001h		;5588   ; la columna
	ld (ix+009h),002h		;558c   ; la fila
	ld b,018h		;5590
pinta_ronda_5592:
	ld c,b			;5592
	ld b,020h		;5593
pinta_ronda_5595:
	ld a,(hl)			;5595
	bit 7,a		;5596   ; con el bit 7, una pared
	jr z,pinta_ronda_559C		;5598
	ld a,001h		;559a
pinta_ronda_559C:
	cp 01eh		;559c   ; 1Eh: aqui empieza el gato
	jr nz,pinta_ronda_55C7		;559e
	ld a,d			;55a0
	add a,a			;55a1
	add a,a			;55a2
	add a,a			;55a3
	ld (ix+004h),a		;55a4   ; la X, en puntos
	ld a,e			;55a7
	add a,a			;55a8
	add a,a			;55a9
	add a,a			;55aa
	ld (ix+006h),a		;55ab   ; la Y, en puntos
	ld (ix+00ah),000h		;55ae   ; lo que se mueve en X
	ld (ix+00bh),000h		;55b2   ; y sus decimales
	ld (ix+00ch),000h		;55b6   ; lo que se mueve en Y
	ld (ix+00dh),000h		;55ba   ; y sus decimales
	push hl			;55be
	push de			;55bf
	call mueve		;55c0   ; mueve: Suma la velocidad a la posicion, y saca la casilla
	pop de			;55c3
	pop hl			;55c4
	jr pinta_ronda_55F5		;55c5
pinta_ronda_55C7:
	cp 00ch		;55c7   ; 0Ch: la salida
	jr nz,pinta_ronda_55D2		;55c9
	push hl			;55cb
	ld hl,0d795h		;55cc   ; 0xD795 las banderas de la partida
	res 6,(hl)		;55cf
	pop hl			;55d1
pinta_ronda_55D2:
	cp 008h		;55d2   ; 08h: un ovillo
	jr nz,pinta_ronda_55E9		;55d4
	push af			;55d6
	push hl			;55d7
	ld hl,0d127h		;55d8   ; 0xD127 cuantos ovillos quedan
	inc (hl)			;55db
	ld a,(0d128h)		;55dc   ; 0xD128 cuantos ovillos quedan, para escribirlo
	add a,001h		;55df
	daa			;55e1
	ld (0d128h),a		;55e2   ; 0xD128 cuantos ovillos quedan, para escribirlo
	pop hl			;55e5
	pop af			;55e6
	jr pinta_ronda_55F8		;55e7
pinta_ronda_55E9:
	cp 01fh		;55e9   ; 1Fh, 3Eh y 3Fh: el resto del gato
	jr z,pinta_ronda_55F5		;55eb
	cp 03eh		;55ed
	jr z,pinta_ronda_55F5		;55ef
	cp 03fh		;55f1
	jr nz,pinta_ronda_55F8		;55f3
pinta_ronda_55F5:
	ld (hl),000h		;55f5   ; el gato no se queda en el mapa
	xor a			;55f7
pinta_ronda_55F8:
	inc hl			;55f8
	push hl			;55f9
	push de			;55fa
	push bc			;55fb
	call pon_casilla		;55fc   ; pon_casilla: Pinta la casilla A en la columna D y la fila E
	pop bc			;55ff
	pop de			;5600
	pop hl			;5601
	inc d			;5602
	djnz pinta_ronda_5595		;5603   ; 32 columnas
	ld d,000h		;5605
	inc e			;5607
	ld b,c			;5608
	djnz pinta_ronda_5592		;5609
	ret			;560b
pon_colores:		; Los 16 colores
	ld hl,0d105h		;560c   ; 0xD105 los 16 colores que se ven
	ld a,(0c017h)		;560f   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;5612
	inc c			;5613
	xor a			;5614
	out (c),a		;5615   ; desde el color 0
	ld a,090h		;5617   ; R#16
	out (c),a		;5619
	inc c			;561b
	ld b,020h		;561c
	otir		;561e
	ret			;5620
pon_dibujos:		; Los dibujos de los sprites: 54, y lo demas a cero
	ld hl,07800h		;5621
	call vram_escribe		;5624   ; vram_escribe: La direccion de la VRAM donde se escribe
	di			;5627
	ld hl,068f2h		;5628   ; hasta donde llegan los dibujos
	ld de,06232h		;562b   ; 0x6232 Los 54 dibujos de los sprites, de 16 x 16
	or a			;562e
	sbc hl,de		;562f
	ex de,hl			;5631
	ld hl,06232h		;5632   ; 0x6232 Los 54 dibujos de los sprites, de 16 x 16
	ld b,e			;5635
	ld a,e			;5636
	or a			;5637
	jr z,pon_dibujos_563C		;5638
	otir		;563a
pon_dibujos_563C:
	ld b,d			;563c
pon_dibujos_563D:
	ld d,b			;563d
	ld b,000h		;563e   ; lo demas, a cero
	otir		;5640
	ld b,d			;5642
	djnz pon_dibujos_563D		;5643
	ret			;5645
pon_marca:		; Los dos dibujos de la marca de elegir
	ld hl,07800h		;5646
	call vram_escribe		;5649   ; vram_escribe: La direccion de la VRAM donde se escribe
	di			;564c
	ld b,040h		;564d
	ld hl,06bf2h		;564f   ; los dos dibujos de la marca
	otir		;5652
	ret			;5654
pide_dibujo:		; Apunta un dibujo de sprite para cambiarlo en la interrupcion
	push hl			;5655
	push de			;5656
	ld a,(0d129h)		;5657   ; 0xD129 cuantos dibujos de sprite hay que cambiar
	add a,a			;565a
	add a,a			;565b
	ld e,a			;565c
	ld d,000h		;565d
	ld hl,0d780h		;565f   ; 0xD780 la lista de dibujos de sprite que hay que cambiar
	add hl,de			;5662
	pop de			;5663
	pop bc			;5664
	ld (hl),b			;5665
	inc hl			;5666
	ld (hl),c			;5667
	inc hl			;5668
	ld (hl),d			;5669
	inc hl			;566a
	ld (hl),e			;566b
	ld hl,0d129h		;566c   ; 0xD129 cuantos dibujos de sprite hay que cambiar
	inc (hl)			;566f
	ret			;5670
cambia_dibujos:		; Los cambia
	ld a,(0d129h)		;5671   ; 0xD129 cuantos dibujos de sprite hay que cambiar
	or a			;5674
	jr z,cambia_dibujos_56A8		;5675
	ld b,a			;5677
	ld iy,0d780h		;5678   ; cuatro bytes por pedido
cambia_dibujos_567C:
	push bc			;567c
	ld h,(iy+002h)		;567d   ; como esta: mira a la izquierda, da un paso, salta
	ld l,(iy+003h)		;5680   ; con que choca
	add hl,hl			;5683   ; 64 bytes por dibujo
	add hl,hl			;5684
	add hl,hl			;5685
	add hl,hl			;5686
	add hl,hl			;5687
	add hl,hl			;5688
	ex de,hl			;5689
	ld hl,07800h		;568a
	add hl,de			;568d
	call vram_escribe		;568e   ; vram_escribe: La direccion de la VRAM donde se escribe
	di			;5691
	ld h,(iy+000h)		;5692   ; la rutina de la tarea
	ld l,(iy+001h)		;5695   ; y su parte alta
	ld b,040h		;5698
	otir		;569a
	ld de,00004h		;569c
	add iy,de		;569f
	pop bc			;56a1
	djnz cambia_dibujos_567C		;56a2
	xor a			;56a4
	ld (0d129h),a		;56a5   ; 0xD129 cuantos dibujos de sprite hay que cambiar
cambia_dibujos_56A8:
	ret			;56a8
pon_numero:		; Escribe un numero de dos cifras
	push af			;56a9
	push de			;56aa
	and 00fh		;56ab
	cp 00ah		;56ad   ; ¿letra o cifra? los numeros van en decimal
	jr nc,pon_numero_56B5		;56af
	add a,030h		;56b1   ; de numero a cifra
	jr pon_numero_56B7		;56b3
pon_numero_56B5:
	add a,037h		;56b5
pon_numero_56B7:
	call pon_casilla		;56b7   ; pon_casilla: Pinta la casilla A en la columna D y la fila E
	pop de			;56ba
	pop af			;56bb
	dec d			;56bc
	srl a		;56bd   ; la otra cifra
	srl a		;56bf
	srl a		;56c1
	srl a		;56c3
	cp 00ah		;56c5
	jr nc,pon_numero_56CD		;56c7
	add a,030h		;56c9   ; de numero a cifra
	jr pon_numero_56CF		;56cb
pon_numero_56CD:
	add a,038h		;56cd
pon_numero_56CF:
	jp pon_casilla		;56cf   ; pon_casilla: Pinta la casilla A en la columna D y la fila E
borra_casillas:		; Borra un trozo del mapa y de la pantalla
	ld b,e			;56d2   ; E, lo alto; D, lo ancho
borra_casillas_56D3:
	push hl			;56d3
	ld c,b			;56d4
	ld b,d			;56d5
borra_casillas_56D6:
	push de			;56d6
	ld d,h			;56d7
	ld e,l			;56d8
	push hl			;56d9
	push bc			;56da
	push hl			;56db
	xor a			;56dc   ; la casilla vacia, en la pantalla
	call pon_casilla		;56dd   ; pon_casilla: Pinta la casilla A en la columna D y la fila E
	pop hl			;56e0
	xor a			;56e1   ; y en el mapa
	call pon_mapa		;56e2   ; pon_mapa: Escribe A en el mapa
	pop bc			;56e5
	pop hl			;56e6
	inc h			;56e7
	pop de			;56e8
	djnz borra_casillas_56D6		;56e9
	pop hl			;56eb
	inc l			;56ec
	ld b,c			;56ed
	djnz borra_casillas_56D3		;56ee
	ret			;56f0
borra_mapa:		; Solo del mapa
	push bc			;56f1
	ld b,e			;56f2
borra_mapa_56F3:
	push hl			;56f3
	ld c,b			;56f4
	ld b,d			;56f5
borra_mapa_56F6:
	push de			;56f6
	ld d,h			;56f7
	ld e,l			;56f8
	push hl			;56f9
	push bc			;56fa
	xor a			;56fb   ; vacia
	call pon_mapa		;56fc   ; pon_mapa: Escribe A en el mapa
	pop bc			;56ff
	pop hl			;5700
	inc h			;5701
	pop de			;5702
	djnz borra_mapa_56F6		;5703
	pop hl			;5705
	inc l			;5706
	ld b,c			;5707
	djnz borra_mapa_56F3		;5708
	pop bc			;570a
	ret			;570b
que_casilla:		; Que hay en la columna B y la fila C del mapa
	ld a,c			;570c
	add a,a			;570d
	add a,a			;570e
	ld l,a			;570f
	ld h,000h		;5710
	add hl,hl			;5712
	add hl,hl			;5713
	add hl,hl			;5714
	ld e,b			;5715
	ld d,000h		;5716
	add hl,de			;5718
	ld de,0d200h		;5719   ; 0xD200 el mapa de la ronda: 24 filas de 32 casillas
	add hl,de			;571c
	ld a,(hl)			;571d   ; la casilla
	ret			;571e
pon_mapa:		; Escribe A en el mapa
	push af			;571f   ; el registro L es la fila y H, la columna
	push hl			;5720
	ld a,l			;5721
	add a,a			;5722
	add a,a			;5723
	ld l,a			;5724
	ld h,000h		;5725
	add hl,hl			;5727
	add hl,hl			;5728
	add hl,hl			;5729
	pop de			;572a
	ld e,d			;572b
	ld d,000h		;572c
	add hl,de			;572e
	ld de,0d200h		;572f   ; donde empieza el mapa
	add hl,de			;5732
	pop af			;5733
	ld (hl),a			;5734   ; lo escribe
	ret			;5735
pon_brazo:		; Lo escribe en el mapa y en la pantalla
	push hl			;5736
	push af			;5737
	ld a,c			;5738   ; la fila por 32
	add a,a			;5739
	add a,a			;573a
	ld l,a			;573b
	ld h,000h		;573c
	add hl,hl			;573e
	add hl,hl			;573f
	add hl,hl			;5740
	ld e,b			;5741
	ld d,000h		;5742
	add hl,de			;5744
	ld de,0d200h		;5745   ; donde empieza el mapa
	add hl,de			;5748
	pop af			;5749
	ld (hl),a			;574a   ; en el mapa
	push bc			;574b
	ld d,b			;574c   ; y en la pantalla
	ld e,c			;574d
	call pon_casilla		;574e   ; pon_casilla: Pinta la casilla A en la columna D y la fila E
	pop bc			;5751
	pop hl			;5752
	ret			;5753
limpia:		; La pantalla entera, con el espacio
	ld hl,00000h		;5754   ; desde la esquina
	ld de,02018h		;5757   ; 32 x 24 casillas
	ld b,e			;575a
limpia_575B:
	push hl			;575b
	ld c,b			;575c
	ld b,d			;575d
limpia_575E:
	push de			;575e
	ld d,h			;575f
	ld e,l			;5760
	push hl			;5761
	push bc			;5762
	ld a,020h		;5763   ; el espacio
	call pon_casilla		;5765   ; pon_casilla: Pinta la casilla A en la columna D y la fila E
	pop bc			;5768
	pop hl			;5769
	inc h			;576a
	pop de			;576b
	djnz limpia_575E		;576c
	pop hl			;576e
	inc l			;576f
	ld b,c			;5770
	djnz limpia_575B		;5771
	ret			;5773
pon_rotulo:		; Un rotulo: HL las letras, DE el sitio y BC lo que mide
	ld (0d12ah),de		;5774   ; 0xD12A donde se escribe el rotulo
	ld (0d12ch),bc		;5778   ; 0xD12C lo que mide el rotulo
	ld b,c			;577c
pon_rotulo_577D:
	ld c,b			;577d
	ld a,(0d12dh)		;577e   ; 0xD12D lo alto del rotulo
	ld b,a			;5781
pon_rotulo_5782:
	ld a,(hl)			;5782
	inc hl			;5783
	push hl			;5784
	push de			;5785
	push bc			;5786
	call pon_casilla		;5787   ; pon_casilla: Pinta la casilla A en la columna D y la fila E
	pop bc			;578a
	pop de			;578b
	pop hl			;578c
	inc d			;578d
	djnz pon_rotulo_5782		;578e
	inc e			;5790
	ld a,(0d12bh)		;5791   ; 0xD12B la columna del rotulo
	ld d,a			;5794
	ld b,c			;5795
	djnz pon_rotulo_577D		;5796
	ret			;5798
funde_sube:		; Un paso de los colores, de menos a mas
	ld b,020h		;5799
funde_sube_579B:
	ld a,(hl)			;579b
	srl a		;579c   ; rojo, en los cuatro bits de arriba
	srl a		;579e
	srl a		;57a0
	srl a		;57a2
	ld c,a			;57a4
	ld a,(de)			;57a5
	srl a		;57a6
	srl a		;57a8
	srl a		;57aa
	srl a		;57ac
	cp c			;57ae
	jr z,funde_sube_57BD		;57af
	push hl			;57b1
	ld hl,0d104h		;57b2   ; 0xD104 cuantos pasos le quedan al fundido
	sub (hl)			;57b5   ; lo que falta para el final del fundido
	pop hl			;57b6
	jr c,funde_sube_57BD		;57b7
	cp c			;57b9
	jr c,funde_sube_57BD		;57ba
	ld c,a			;57bc
funde_sube_57BD:
	sla c		;57bd   ; otra vez a los cuatro bits de arriba
	sla c		;57bf
	sla c		;57c1
	sla c		;57c3
	push bc			;57c5
	ld a,(hl)			;57c6
	and 00fh		;57c7   ; el azul, en los de abajo
	ld c,a			;57c9
	ld a,(de)			;57ca
	and 00fh		;57cb
	cp c			;57cd
	jr z,funde_sube_57DC		;57ce
	push hl			;57d0
	ld hl,0d104h		;57d1   ; 0xD104 cuantos pasos le quedan al fundido
	sub (hl)			;57d4   ; lo que falta para el final
	pop hl			;57d5
	jr c,funde_sube_57DC		;57d6
	cp c			;57d8
	jr c,funde_sube_57DC		;57d9
	ld c,a			;57db
funde_sube_57DC:
	ld a,c			;57dc
	pop bc			;57dd
	or c			;57de   ; juntos otra vez
	ld (hl),a			;57df
	inc hl			;57e0
	inc de			;57e1
	djnz funde_sube_579B		;57e2
	ld a,(0d104h)		;57e4   ; un paso menos
	sub 001h		;57e7
	ld (0d104h),a		;57e9   ; 0xD104 cuantos pasos le quedan al fundido
	ret			;57ec
funde_acerca:		; Un paso, cada color uno mas cerca del suyo
	ld b,020h		;57ed
funde_acerca_57EF:
	ld a,(hl)			;57ef
	srl a		;57f0
	srl a		;57f2
	srl a		;57f4
	srl a		;57f6
	ld c,a			;57f8
	ld a,(de)			;57f9
	srl a		;57fa
	srl a		;57fc
	srl a		;57fe
	srl a		;5800
	cp c			;5802   ; ¿ya es el suyo?
	jr z,funde_acerca_580F		;5803
	ld a,c			;5805
	jr nc,funde_acerca_580C		;5806
	sub 001h		;5808   ; uno menos
	jr funde_acerca_580E		;580a
funde_acerca_580C:
	add a,001h		;580c   ; uno mas
funde_acerca_580E:
	ld c,a			;580e
funde_acerca_580F:
	sla c		;580f
	sla c		;5811
	sla c		;5813
	sla c		;5815
	push bc			;5817
	ld a,(hl)			;5818
	and 00fh		;5819   ; el azul
	ld c,a			;581b
	ld a,(de)			;581c
	and 00fh		;581d
	cp c			;581f   ; ¿ya es el suyo?
	jr z,funde_acerca_582C		;5820
	ld a,c			;5822
	jr nc,funde_acerca_5829		;5823
	sub 001h		;5825   ; uno menos
	jr funde_acerca_582B		;5827
funde_acerca_5829:
	add a,001h		;5829   ; uno mas
funde_acerca_582B:
	ld c,a			;582b
funde_acerca_582C:
	ld a,c			;582c
	pop bc			;582d
	or c			;582e
	ld (hl),a			;582f
	inc hl			;5830
	inc de			;5831
	djnz funde_acerca_57EF		;5832
	ld a,(0d104h)		;5834   ; 0xD104 cuantos pasos le quedan al fundido
	sub 001h		;5837
	ld (0d104h),a		;5839   ; 0xD104 cuantos pasos le quedan al fundido
	ret			;583c
aparece:		; De negro a los colores de la partida
	ld hl,06142h		;583d   ; 0x6142 Todo negro
	ld de,0d105h		;5840   ; 0xD105 los 16 colores que se ven
	ld bc,00020h		;5843
	ldir		;5846
	ld a,007h		;5848   ; siete pasos
	ld (0d104h),a		;584a   ; 0xD104 cuantos pasos le quedan al fundido
aparece_584D:
	ld hl,0d105h		;584d   ; 0xD105 los 16 colores que se ven
	ld de,06102h		;5850   ; 0x6102 Los 16 colores de la partida
	call funde_sube		;5853   ; funde_sube: Un paso de los colores, de menos a mas
	jr c,aparece_586B		;5856   ; ¿ya esta?
	ld hl,0d795h		;5858   ; 0xD795 las banderas de la partida
	set 0,(hl)		;585b
	call espera_cuadro		;585d   ; cuatro cuadros por paso
	call espera_cuadro		;5860   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5863   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5866   ; espera_cuadro: Espera un cuadro
	jr aparece_584D		;5869
aparece_586B:
	ld hl,0d795h		;586b   ; 0xD795 las banderas de la partida
	set 0,(hl)		;586e
	call espera_cuadro		;5870   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5873   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5876   ; espera_cuadro: Espera un cuadro
	jp espera_cuadro		;5879   ; espera_cuadro: Espera un cuadro
funde_a:		; De lo que haya a los colores HL
	ld (058f7h),hl		;587c   ; 0x58F7 A que colores se va
	ld a,007h		;587f
	ld (0d104h),a		;5881   ; 0xD104 cuantos pasos le quedan al fundido
funde_a_5884:
	ld hl,0d105h		;5884   ; 0xD105 los 16 colores que se ven
	ld de,(058f7h)		;5887   ; 0x58F7 A que colores se va
	call funde_acerca		;588b   ; funde_acerca: Un paso, cada color uno mas cerca del suyo
	jr c,funde_a_58A3		;588e
	ld hl,0d795h		;5890   ; 0xD795 las banderas de la partida
	set 0,(hl)		;5893
	call espera_cuadro		;5895   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5898   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;589b   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;589e   ; espera_cuadro: Espera un cuadro
	jr funde_a_5884		;58a1
funde_a_58A3:
	ld hl,0d795h		;58a3   ; 0xD795 las banderas de la partida
	set 0,(hl)		;58a6
	call espera_cuadro		;58a8   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;58ab   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;58ae   ; espera_cuadro: Espera un cuadro
	jp espera_cuadro		;58b1   ; espera_cuadro: Espera un cuadro
aparece_con:		; De negro a los colores HL
	ld (058f7h),hl		;58b4   ; 0x58F7 A que colores se va
	ld hl,06142h		;58b7   ; 0x6142 Todo negro
	ld de,0d105h		;58ba   ; 0xD105 los 16 colores que se ven
	ld bc,00020h		;58bd
	ldir		;58c0
	ld a,007h		;58c2
	ld (0d104h),a		;58c4   ; 0xD104 cuantos pasos le quedan al fundido
aparece_con_58C7:
	ld hl,0d105h		;58c7   ; 0xD105 los 16 colores que se ven
	ld de,(058f7h)		;58ca   ; 0x58F7 A que colores se va
	call funde_sube		;58ce   ; funde_sube: Un paso de los colores, de menos a mas
	jr c,aparece_con_58E6		;58d1
	ld hl,0d795h		;58d3   ; 0xD795 las banderas de la partida
	set 0,(hl)		;58d6
	call espera_cuadro		;58d8   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;58db   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;58de   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;58e1   ; espera_cuadro: Espera un cuadro
	jr aparece_con_58C7		;58e4
aparece_con_58E6:
	ld hl,0d795h		;58e6   ; 0xD795 las banderas de la partida
	set 0,(hl)		;58e9
	call espera_cuadro		;58eb   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;58ee   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;58f1   ; espera_cuadro: Espera un cuadro
	jp espera_cuadro		;58f4   ; espera_cuadro: Espera un cuadro

; ----------------------------------------------------------------------
; DATOS colores_destino: A que colores se va
;   0x58f7..0x58f9  (2 bytes)
DATA_colores_destino:
	defb 000h,000h	; 58f7

; ======================================================================
; CODIGO 0x58f9..0x5a50  (343 bytes)
; ======================================================================


desaparece:		; A negro
	ld a,007h		;58f9
	ld (0d104h),a		;58fb   ; 0xD104 cuantos pasos le quedan al fundido
desaparece_58FE:
	ld hl,0d105h		;58fe   ; 0xD105 los 16 colores que se ven
	ld de,06142h		;5901   ; 0x6142 Todo negro
	call funde_acerca		;5904   ; funde_acerca: Un paso, cada color uno mas cerca del suyo
	jr c,desaparece_591C		;5907
	ld hl,0d795h		;5909   ; 0xD795 las banderas de la partida
	set 0,(hl)		;590c
	call espera_cuadro		;590e   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5911   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5914   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5917   ; espera_cuadro: Espera un cuadro
	jr desaparece_58FE		;591a
desaparece_591C:
	ld hl,0d795h		;591c   ; 0xD795 las banderas de la partida
	set 0,(hl)		;591f
	call espera_cuadro		;5921   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5924   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5927   ; espera_cuadro: Espera un cuadro
	jp espera_cuadro		;592a   ; espera_cuadro: Espera un cuadro
funde_a_2:		; Lo mismo que 587C
	ld (058f7h),hl		;592d   ; 0x58F7 A que colores se va
	ld a,007h		;5930
	ld (0d104h),a		;5932   ; 0xD104 cuantos pasos le quedan al fundido
funde_a_2_5935:
	ld hl,0d105h		;5935   ; 0xD105 los 16 colores que se ven
	ld de,(058f7h)		;5938   ; 0x58F7 A que colores se va
	call funde_acerca		;593c   ; funde_acerca: Un paso, cada color uno mas cerca del suyo
	jr c,funde_a_2_5954		;593f
	ld hl,0d795h		;5941   ; 0xD795 las banderas de la partida
	set 0,(hl)		;5944
	call espera_cuadro		;5946   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;5949   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;594c   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;594f   ; espera_cuadro: Espera un cuadro
	jr funde_a_2_5935		;5952
funde_a_2_5954:
	ld hl,0d795h		;5954   ; 0xD795 las banderas de la partida
	set 0,(hl)		;5957
	call espera_cuadro		;5959   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;595c   ; espera_cuadro: Espera un cuadro
	call espera_cuadro		;595f   ; espera_cuadro: Espera un cuadro
	jp espera_cuadro		;5962   ; espera_cuadro: Espera un cuadro
descomprime:		; Una pantalla comprimida que esta en la VRAM, a la pantalla
	push hl			;5965
	call abre_pantalla		;5966   ; abre_pantalla: Empieza a mandar la pantalla entera, byte a byte
	pop hl			;5969
	call vram_lee_alta		;596a   ; vram_lee_alta: Para leer de los 64 KB de arriba
	ld d,c			;596d
	ld e,c			;596e
	inc e			;596f
	inc e			;5970
	inc e			;5971   ; el puerto de leer esta uno antes
descomprime_5972:
	ld c,d			;5972
	in a,(c)		;5973
	or a			;5975
	jp z,descomprime_fin		;5976   ; 0: se acabo
	bit 7,a		;5979   ; con el bit 7, un byte repetido
	jr nz,descomprime_5988		;597b
	ld b,a			;597d
descomprime_597E:
	ld c,d			;597e
	in a,(c)		;597f
	ld c,e			;5981
	out (c),a		;5982
	djnz descomprime_597E		;5984   ; tantos bytes tal cual
	jr descomprime_5972		;5986
descomprime_5988:
	and 07fh		;5988   ; cuantas veces
	ld b,a			;598a
	ld c,d			;598b
	in a,(c)		;598c   ; el byte que se repite
	ld c,e			;598e
descomprime_598F:
	out (c),a		;598f
	djnz descomprime_598F		;5991
	jr descomprime_5972		;5993
descomprime_fin:		; Para la orden del VDP
	di			;5995   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;5996   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;5999
	inc c			;599a
	xor a			;599b
	out (c),a		;599c
	ld a,0aeh		;599e
	out (c),a		;59a0
	ei			;59a2
	ret			;59a3
vram_escribe_2:		; Otra copia de vram_escribe. Nadie la llama
	di			;59a4   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;59a5   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;59a8
	inc c			;59a9
	ld a,h			;59aa
	rlca			;59ab
	rlca			;59ac
	and 003h		;59ad
	out (c),a		;59af
	ld a,08eh		;59b1   ; R#14: los bits altos de la direccion
	out (c),a		;59b3
	nop			;59b5
	out (c),l		;59b6
	ld a,h			;59b8
	and 03fh		;59b9
	or 040h		;59bb
	out (c),a		;59bd
	dec c			;59bf
	ei			;59c0
	ret			;59c1
abre_pantalla:		; Empieza a mandar la pantalla entera, byte a byte
	call espera_vdp		;59c2   ; espera_vdp: Espera a que el VDP acabe
	di			;59c5   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;59c6   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;59c9
	inc c			;59ca
	ld a,024h		;59cb
	out (c),a		;59cd
	ld a,091h		;59cf   ; R#17: por que registro se empieza
	out (c),a		;59d1   ; R#17: a partir de que registro
	inc c			;59d3
	inc c			;59d4
	xor a			;59d5
	out (c),a		;59d6   ; a X
	xor a			;59d8
	out (c),a		;59d9   ; X, lo alto
	xor a			;59db
	out (c),a		;59dc   ; a Y
	xor a			;59de
	out (c),a		;59df   ; a que pagina
	xor a			;59e1
	out (c),a		;59e2   ; el ancho
	xor a			;59e4
	out (c),a		;59e5   ; el ancho, lo alto
	xor a			;59e7
	out (c),a		;59e8   ; el alto
	xor a			;59ea
	out (c),a		;59eb   ; el alto, lo alto
	xor a			;59ed
	out (c),a		;59ee   ; el color
	xor a			;59f0
	out (c),a		;59f1   ; en que sentido
	ld a,0f0h		;59f3
	out (c),a		;59f5   ; y la orden: el VDP empieza
	ld a,(0c017h)		;59f7   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;59fa
	inc c			;59fb
	ld a,0ach		;59fc
	out (c),a		;59fe
	ld a,091h		;5a00   ; R#17: por que registro se empieza
	out (c),a		;5a02
	ret			;5a04
cartel_ronda:		; El cartel "ROUND nn"; pasada la ultima, los nombres
	ld b,029h		;5a05   ; 40 rondas en el disco
	ld a,(0d795h)		;5a07   ; 0xD795 las banderas de la partida
	bit 7,a		;5a0a
	jr z,cartel_ronda_5A10		;5a0c
	ld b,015h		;5a0e   ; 20 del usuario
cartel_ronda_5A10:
	ld a,(0d791h)		;5a10   ; 0xD791 la ronda
	cp b			;5a13   ; ¿era la ultima?
	jr nz,cartel_ronda_5A1E		;5a14
	ld a,003h		;5a16
	ld (0d790h),a		;5a18   ; 0xD790 en que parte esta el juego
	jp parte		;5a1b   ; parte: Salta a la parte del juego que diga D790
cartel_ronda_5A1E:
	call limpia		;5a1e   ; limpia: La pantalla entera, con el espacio
	ld hl,05a50h		;5a21   ; "ROUND"
	ld de,00c09h		;5a24
	ld bc,00601h		;5a27
	call pon_rotulo		;5a2a   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	ld de,01309h		;5a2d
	ld a,(0d792h)		;5a30   ; 0xD792 la ronda, para escribirla
	call pon_numero		;5a33   ; pon_numero: Escribe un numero de dos cifras
	call aparece		;5a36   ; aparece: De negro a los colores de la partida
	ld a,014h		;5a39   ; el de la ronda nueva
	call 0012dh		;5a3b   ; DMSYS: tocar un sonido
	ld b,032h		;5a3e   ; 50 cuadros
cartel_ronda_5A40:
	call espera_cuadro		;5a40   ; espera_cuadro: Espera un cuadro
	djnz cartel_ronda_5A40		;5a43
	call desaparece		;5a45   ; desaparece: A negro
	ld a,002h		;5a48
	ld (0d790h),a		;5a4a   ; 0xD790 en que parte esta el juego
	jp parte		;5a4d   ; parte: Salta a la parte del juego que diga D790

; ----------------------------------------------------------------------
; DATOS round: "ROUND "
;   0x5a50..0x5a56  (6 bytes)
DATA_round:
	defb 052h,04fh,055h,04eh,044h,020h	; 5a50

; ======================================================================
; CODIGO 0x5a56..0x5c77  (545 bytes)
; ======================================================================


portada:		; La portada y su menu
	xor a			;5a56
	ld (0d795h),a		;5a57   ; 0xD795 las banderas de la partida
	call limpia		;5a5a   ; limpia: La pantalla entera, con el espacio
	call 08009h		;5a5d   ; la portada
	ld hl,05c77h		;5a60   ; la ventana de START GAME y EDIT GAME
	ld de,0090dh		;5a63
	ld bc,00e04h		;5a66
	call pon_rotulo		;5a69   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	ld a,001h		;5a6c   ; la musica de la portada
	call 0012dh		;5a6e   ; DMSYS: tocar un sonido
	ld hl,06182h		;5a71   ; los colores de la portada
	call aparece_con		;5a74   ; aparece_con: De negro a los colores HL
	jr menu_principal_5A85		;5a77
menu_principal:		; START GAME o EDIT GAME
	ld hl,05c77h		;5a79   ; 0x5C77 La ventana del menu, con su marco
	ld de,0090dh		;5a7c
	ld bc,00e04h		;5a7f
	call pon_rotulo		;5a82   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
menu_principal_5A85:
	ld a,(0d795h)		;5a85   ; 0xD795 las banderas de la partida
	and 008h		;5a88   ; en que renglon esta la marca
	sra a		;5a8a
	sra a		;5a8c
	ld e,a			;5a8e
	ld d,000h		;5a8f
	ld hl,05cafh		;5a91   ; "=>" o su hueco
	add hl,de			;5a94
	ld de,00a0eh		;5a95
	ld bc,00102h		;5a98
	call pon_rotulo		;5a9b   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	call lee_teclas		;5a9e   ; lee_teclas: Las teclas, y cuales acaban de apretarse
	ld a,(0d125h)		;5aa1   ; 0xD125 las teclas recien apretadas, a 0
	cpl			;5aa4
	ld b,a			;5aa5
	and 030h		;5aa6   ; ¿algun boton?
	jr nz,menu_rondas		;5aa8   ; menu_rondas: INTERNAL o USER DATA
	ld hl,0d795h		;5aaa   ; 0xD795 las banderas de la partida
	ld a,b			;5aad
	bit 0,a		;5aae
	jr z,menu_principal_5AB4		;5ab0
	res 3,(hl)		;5ab2
menu_principal_5AB4:
	bit 1,a		;5ab4
	jr z,menu_principal_5ABA		;5ab6
	set 3,(hl)		;5ab8
menu_principal_5ABA:
	call espera_cuadro		;5aba   ; espera_cuadro: Espera un cuadro
	jr menu_principal_5A85		;5abd
menu_rondas:		; INTERNAL o USER DATA
	ld hl,0d795h		;5abf   ; 0xD795 las banderas de la partida
	bit 3,(hl)		;5ac2   ; EDIT GAME
	jp nz,a_elegir_gato_5B8E		;5ac4
menu_rondas_5AC7:
	ld hl,05cb3h		;5ac7   ; "INTERNAL / USER DATA"
	ld de,00a0eh		;5aca
	ld bc,00c02h		;5acd
	call pon_rotulo		;5ad0   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
menu_rondas_5AD3:
	ld a,(0d795h)		;5ad3   ; 0xD795 las banderas de la partida
	and 008h		;5ad6
	sra a		;5ad8
	sra a		;5ada
	ld e,a			;5adc
	ld d,000h		;5add
	ld hl,05cafh		;5adf   ; 0x5CAF La marca del menu, "=>" en un renglon o en el otro
	add hl,de			;5ae2
	ld de,00a0eh		;5ae3
	ld bc,00102h		;5ae6
	call pon_rotulo		;5ae9   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	call lee_teclas		;5aec   ; lee_teclas: Las teclas, y cuales acaban de apretarse
	ld a,(0d125h)		;5aef   ; 0xD125 las teclas recien apretadas, a 0
	cpl			;5af2
	ld b,a			;5af3
	and 030h		;5af4
	jr nz,menu_elegido		;5af6   ; menu_elegido: Las rondas del disco o las del usuario
	ld hl,0d795h		;5af8   ; 0xD795 las banderas de la partida
	ld a,b			;5afb
	bit 0,a		;5afc
	jr z,menu_rondas_5B02		;5afe
	res 3,(hl)		;5b00
menu_rondas_5B02:
	bit 1,a		;5b02
	jr z,menu_rondas_5B08		;5b04
	set 3,(hl)		;5b06
menu_rondas_5B08:
	call mira_esc		;5b08   ; ESC, atras
	jp z,menu_principal		;5b0b   ; menu_principal: START GAME o EDIT GAME
	call espera_cuadro		;5b0e   ; espera_cuadro: Espera un cuadro
	jr menu_rondas_5AD3		;5b11
menu_elegido:		; Las rondas del disco o las del usuario
	ld hl,0d795h		;5b13   ; 0xD795 las banderas de la partida
	res 7,(hl)		;5b16
	bit 3,(hl)		;5b18
	jp z,menu_ronda		;5b1a   ; menu_ronda: Por que ronda se empieza: de la 1 a la mas alta a la que se ha llegado
	set 7,(hl)		;5b1d   ; las del usuario
	ld hl,05ccbh		;5b1f   ; "NOW LOADING"
	ld de,00a0eh		;5b22
	ld bc,00c02h		;5b25
	call pon_rotulo		;5b28   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	call 00124h		;5b2b   ; DMSYS: callar la musica
	call quita_interrupcion		;5b2e   ; quita_interrupcion: Deja el gancho que habia: para leer el disco
	call 08006h		;5b31   ; lee NYAN.DAT
	call pon_interrupcion		;5b34   ; pon_interrupcion: El gancho de cada cuadro, a la interrupcion del juego
	jr nc,menu_elegido_5B54		;5b37
	ld hl,05ce3h		;5b39   ; "LOAD ERROR"
	ld de,00a0eh		;5b3c
	ld bc,00c02h		;5b3f
	call pon_rotulo		;5b42   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	ld b,0f0h		;5b45   ; cuatro segundos
menu_elegido_5B47:
	call espera_cuadro		;5b47   ; espera_cuadro: Espera un cuadro
	djnz menu_elegido_5B47		;5b4a
	ld hl,0d795h		;5b4c   ; 0xD795 las banderas de la partida
	res 3,(hl)		;5b4f
	jp menu_rondas_5AC7		;5b51
menu_elegido_5B54:
	ld hl,05cfbh		;5b54   ; "LOAD COMPLETED"
	ld de,00a0eh		;5b57
	ld bc,00c02h		;5b5a
	call pon_rotulo		;5b5d   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
menu_elegido_5B60:
	call espera_teclas		;5b60   ; espera_teclas: Un cuadro, y ¿ha apretado para seguir?
	jr nz,menu_elegido_5B60		;5b63
menu_elegido_5B65:
	call quita_interrupcion		;5b65   ; quita_interrupcion: Deja el gancho que habia: para leer el disco
	call mira_disco		;5b68   ; mira_disco: ¿Es el disco del juego? Mira la etiqueta "DS #NYAN"
	jr c,menu_elegido_5B73		;5b6b
	call pon_interrupcion		;5b6d   ; pon_interrupcion: El gancho de cada cuadro, a la interrupcion del juego
	jp menu_ronda_usuario		;5b70   ; menu_ronda_usuario: Con las del usuario, cualquiera de las 20
menu_elegido_5B73:
	call pon_interrupcion		;5b73   ; pon_interrupcion: El gancho de cada cuadro, a la interrupcion del juego
	ld hl,05d2bh		;5b76   ; "SET GAMEDISK / PUSH SPACE"
	ld de,00a0eh		;5b79
	ld bc,00c02h		;5b7c
	call pon_rotulo		;5b7f   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
menu_elegido_5B82:
	call espera_teclas		;5b82   ; espera_teclas: Un cuadro, y ¿ha apretado para seguir?
	jr nz,menu_elegido_5B82		;5b85
	jp menu_elegido_5B65		;5b87
a_elegir_gato:		; A elegir gato
	ld a,006h		;5b8a
	jr a_elegir_gato_5B90		;5b8c
a_elegir_gato_5B8E:
	ld a,004h		;5b8e
a_elegir_gato_5B90:
	ld (0d790h),a		;5b90   ; 0xD790 en que parte esta el juego
	ld a,028h		;5b93
	ld bc,00980h		;5b95   ; la musica se va apagando
	call 00127h		;5b98   ; DMSYS: que la musica se vaya apagando
	call desaparece		;5b9b   ; desaparece: A negro
	call 00124h		;5b9e   ; DMSYS: callar la musica
	jp parte		;5ba1   ; parte: Salta a la parte del juego que diga D790
menu_ronda:		; Por que ronda se empieza: de la 1 a la mas alta a la que se ha llegado
	ld a,(0d796h)		;5ba4   ; 0xD796 hasta que ronda se ha llegado
	cp 001h		;5ba7   ; si solo se ha pasado la primera, no pregunta
	jr z,a_elegir_gato		;5ba9   ; a_elegir_gato: A elegir gato
	ld hl,05d13h		;5bab   ; "SELECT ROUND"
	ld de,00a0eh		;5bae
	ld bc,00c02h		;5bb1
	call pon_rotulo		;5bb4   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
menu_ronda_5BB7:
	ld de,0100fh		;5bb7
	ld a,(0d792h)		;5bba   ; 0xD792 la ronda, para escribirla
	call pon_numero		;5bbd   ; pon_numero: Escribe un numero de dos cifras
	call mira_esc		;5bc0   ; mira_esc: ¿ESC?
	jp z,menu_principal		;5bc3   ; menu_principal: START GAME o EDIT GAME
	call lee_teclas		;5bc6   ; lee_teclas: Las teclas, y cuales acaban de apretarse
	call 0011bh		;5bc9   ; DMSYS: que la direccion se repita
	ld a,(0c025h)		;5bcc   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 001h		;5bcf   ; izquierda: una menos
	jr nz,menu_ronda_5BE6		;5bd1
	ld a,(0d792h)		;5bd3   ; 0xD792 la ronda, para escribirla
	cp 002h		;5bd6
	jr c,menu_ronda_5C03		;5bd8
	sub 001h		;5bda
	daa			;5bdc
	ld (0d792h),a		;5bdd   ; 0xD792 la ronda, para escribirla
	ld hl,0d791h		;5be0   ; 0xD791 la ronda
	dec (hl)			;5be3
	jr menu_ronda_5C03		;5be4
menu_ronda_5BE6:
	cp 007h		;5be6   ; derecha: una mas
	jr nz,menu_ronda_5C03		;5be8
	ld a,(0d796h)		;5bea   ; 0xD796 hasta que ronda se ha llegado
	ld b,a			;5bed
	ld a,(0d791h)		;5bee   ; 0xD791 la ronda
	cp b			;5bf1
	jr z,menu_ronda_5C03		;5bf2   ; no se pasa de donde se ha llegado
	jr nc,menu_ronda_5C03		;5bf4
	ld hl,0d791h		;5bf6   ; 0xD791 la ronda
	inc (hl)			;5bf9
	ld a,(0d792h)		;5bfa   ; 0xD792 la ronda, para escribirla
	add a,001h		;5bfd
	daa			;5bff
	ld (0d792h),a		;5c00   ; 0xD792 la ronda, para escribirla
menu_ronda_5C03:
	ld a,(0d125h)		;5c03   ; 0xD125 las teclas recien apretadas, a 0
	bit 5,a		;5c06   ; ¿la barra, Z o el boton 2?
	jp z,a_elegir_gato		;5c08   ; a_elegir_gato: A elegir gato
	call espera_cuadro		;5c0b   ; espera_cuadro: Espera un cuadro
	jp menu_ronda_5BB7		;5c0e
menu_ronda_usuario:		; Con las del usuario, cualquiera de las 20
	ld hl,00101h		;5c11
	ld (0d791h),hl		;5c14   ; 0xD791 la ronda
	ld hl,05d13h		;5c17   ; "SELECT ROUND"
	ld de,00a0eh		;5c1a
	ld bc,00c02h		;5c1d
	call pon_rotulo		;5c20   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
menu_ronda_usuario_5C23:
	ld de,0100fh		;5c23
	ld a,(0d792h)		;5c26   ; 0xD792 la ronda, para escribirla
	call pon_numero		;5c29   ; pon_numero: Escribe un numero de dos cifras
	call mira_esc		;5c2c   ; mira_esc: ¿ESC?
	jp z,menu_principal		;5c2f   ; menu_principal: START GAME o EDIT GAME
	call lee_teclas		;5c32   ; lee_teclas: Las teclas, y cuales acaban de apretarse
	call 0011bh		;5c35   ; DMSYS: que la direccion se repita
	ld a,(0c025h)		;5c38   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 001h		;5c3b   ; ¿izquierda?
	jr nz,menu_ronda_usuario_5C52		;5c3d
	ld a,(0d792h)		;5c3f   ; 0xD792 la ronda, para escribirla
	cp 002h		;5c42
	jr c,menu_ronda_usuario_5C69		;5c44
	sub 001h		;5c46
	daa			;5c48
	ld (0d792h),a		;5c49   ; 0xD792 la ronda, para escribirla
	ld hl,0d791h		;5c4c   ; 0xD791 la ronda
	dec (hl)			;5c4f
	jr menu_ronda_usuario_5C69		;5c50
menu_ronda_usuario_5C52:
	cp 007h		;5c52
	jr nz,menu_ronda_usuario_5C69		;5c54
	ld a,(0d792h)		;5c56   ; 0xD792 la ronda, para escribirla
	cp 020h		;5c59   ; la 20 es la ultima
	jr z,menu_ronda_usuario_5C69		;5c5b
	jr nc,menu_ronda_usuario_5C69		;5c5d
	add a,001h		;5c5f
	daa			;5c61
	ld (0d792h),a		;5c62   ; 0xD792 la ronda, para escribirla
	ld hl,0d791h		;5c65   ; 0xD791 la ronda
	inc (hl)			;5c68
menu_ronda_usuario_5C69:
	ld a,(0d125h)		;5c69   ; 0xD125 las teclas recien apretadas, a 0
	bit 5,a		;5c6c   ; ¿la barra, Z o el boton 2?
	jp z,a_elegir_gato		;5c6e   ; a_elegir_gato: A elegir gato
	call espera_cuadro		;5c71   ; espera_cuadro: Espera un cuadro
	jp menu_ronda_usuario_5C23		;5c74

; ----------------------------------------------------------------------
; DATOS ventana: La ventana del menu, con su marco: "START GAME" y "EDIT
;   GAME", 14 x 4 casillas
;   0x5c77..0x5caf  (56 bytes)
DATA_ventana:
	defb 025h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,026h	; 5c77  %............&
	defb 016h,01dh,053h,054h,041h,052h,054h,020h,047h,041h,04dh,045h,020h,016h	; 5c85  ..START GAME .
	defb 016h,020h,045h,044h,049h,054h,020h,020h,047h,041h,04dh,045h,020h,016h	; 5c93  . EDIT  GAME .
	defb 027h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,028h	; 5ca1  '............(

; ----------------------------------------------------------------------
; DATOS marcas: La marca del menu, "=>" en un renglon o en el otro
;   0x5caf..0x5cb3  (4 bytes)
DATA_marcas:
	defb 01dh,020h	; 5caf
	defb 020h,01dh	; 5cb1

; ----------------------------------------------------------------------
; DATOS r_internal: "INTERNAL / USER DATA"
;   0x5cb3..0x5ccb  (24 bytes)
DATA_r_internal:
	defb 01dh,049h,04eh,054h,045h,052h,04eh,041h,04ch,020h,020h,020h	; 5cb3  .INTERNAL   
	defb 020h,055h,053h,045h,052h,020h,044h,041h,054h,041h,020h,020h	; 5cbf   USER DATA  

; ----------------------------------------------------------------------
; DATOS r_cargando: "NOW LOADING"
;   0x5ccb..0x5ce3  (24 bytes)
DATA_r_cargando:
	defb 020h,020h,04eh,04fh,057h,020h,020h,020h,020h,020h,020h,020h	; 5ccb    NOW       
	defb 020h,020h,020h,04ch,04fh,041h,044h,049h,04eh,047h,020h,020h	; 5cd7     LOADING  

; ----------------------------------------------------------------------
; DATOS r_error: "LOAD ERROR"
;   0x5ce3..0x5cfb  (24 bytes)
DATA_r_error:
	defb 020h,020h,04ch,04fh,041h,044h,020h,020h,020h,020h,020h,020h	; 5ce3    LOAD      
	defb 020h,020h,020h,020h,045h,052h,052h,04fh,052h,05ch,020h,020h	; 5cef      ERROR\  

; ----------------------------------------------------------------------
; DATOS r_cargado: "LOAD COMPLETED"
;   0x5cfb..0x5d13  (24 bytes)
DATA_r_cargado:
	defb 020h,04ch,04fh,041h,044h,020h,020h,020h,020h,020h,020h,020h	; 5cfb   LOAD       
	defb 020h,020h,043h,04fh,04dh,050h,04ch,045h,054h,045h,044h,020h	; 5d07    COMPLETED 

; ----------------------------------------------------------------------
; DATOS r_elige_ronda: "SELECT ROUND"
;   0x5d13..0x5d2b  (24 bytes)
DATA_r_elige_ronda:
	defb 053h,045h,04ch,045h,043h,054h,020h,052h,04fh,055h,04eh,044h	; 5d13  SELECT ROUND
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5d1f              

; ----------------------------------------------------------------------
; DATOS r_disco: "SET GAMEDISK PUSH SPACE"
;   0x5d2b..0x5d43  (24 bytes)
DATA_r_disco:
	defb 053h,045h,054h,020h,047h,041h,04dh,045h,044h,049h,053h,04bh	; 5d2b  SET GAMEDISK
	defb 020h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,020h	; 5d37   PUSH SPACE 

; ======================================================================
; CODIGO 0x5d43..0x5f08  (453 bytes)
; ======================================================================


mira_esc:		; ¿ESC?
	ld a,007h		;5d43
	call fila_teclado		;5d45   ; fila_teclado: Lee la fila A del teclado
	bit 2,a		;5d48   ; ESC
	ret			;5d4a
elige_gato:		; Los ocho gatos
	ld hl,08000h		;5d4b   ; la pantalla de elegir, en 0x18000 de la VRAM
	call descomprime		;5d4e   ; descomprime: Una pantalla comprimida que esta en la VRAM, a la pantalla
	call pon_marca		;5d51   ; pon_marca: Los dos dibujos de la marca de elegir
	ld hl,061a2h		;5d54   ; 0x61A2 Los de elegir gato
	call aparece_con		;5d57   ; aparece_con: De negro a los colores HL
	ld hl,05058h		;5d5a
	ld (0d000h),hl		;5d5d   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
	xor a			;5d60
	ld (0d004h),a		;5d61   ; 0xD004 la X de la marca
	ld (0d006h),a		;5d64   ; 0xD006 la Y de la marca
	ld (0d103h),a		;5d67   ; 0xD103 cuantos sprites van en este cuadro
	ld ix,0d000h		;5d6a   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
elige_gato_5D6E:
	call lee_teclas		;5d6e   ; lee_teclas: Las teclas, y cuales acaban de apretarse
	call tareas		;5d71   ; tareas: Llama a las ocho tareas: el gato y los tornos
	ld a,(0d103h)		;5d74   ; 0xD103 cuantos sprites van en este cuadro
	add a,a			;5d77
	add a,a			;5d78
	ld e,a			;5d79
	ld d,000h		;5d7a
	ld hl,0d700h		;5d7c   ; 0xD700 los sprites: Y, X y dibujo
	add hl,de			;5d7f
	ld (hl),0d8h		;5d80
	call espera_cuadro		;5d82   ; espera_cuadro: Espera un cuadro
	ld a,(0d125h)		;5d85   ; 0xD125 las teclas recien apretadas, a 0
	bit 5,a		;5d88   ; ¿la barra, Z o el boton 2?
	jr nz,elige_gato_5D6E		;5d8a
	call carga_gatos		;5d8c   ; carga_gatos: El modulo 26: los otros gatos
	ld a,(0d797h)		;5d8f   ; 0xD797 que gato va: de la 0 a la 7
	add a,a			;5d92   ; seis bytes por gato
	ld b,a			;5d93
	add a,a			;5d94
	add a,b			;5d95
	ld e,a			;5d96
	ld d,000h		;5d97
	ld hl,06202h		;5d99   ; donde estan sus dibujos y sus dos colores
	add hl,de			;5d9c
	ld e,(hl)			;5d9d
	inc hl			;5d9e
	ld d,(hl)			;5d9f
	inc hl			;5da0
	push hl			;5da1
	ld hl,06232h		;5da2   ; 0x6232 Los 54 dibujos de los sprites, de 16 x 16
	ex de,hl			;5da5
	ld bc,006c0h		;5da6   ; 1728 bytes: 54 dibujos
	ldir		;5da9
	pop hl			;5dab
	push hl			;5dac
	ld de,06116h		;5dad   ; en los tres juegos de colores
	ld bc,00004h		;5db0
	ldir		;5db3
	pop hl			;5db5
	push hl			;5db6
	ld de,06136h		;5db7
	ld bc,00004h		;5dba
	ldir		;5dbd
	pop hl			;5dbf
	ld de,06176h		;5dc0
	ld bc,00004h		;5dc3
	ldir		;5dc6
	call carga_menu		;5dc8   ; carga_menu: El modulo 22: la portada y el editor
	call desaparece		;5dcb   ; desaparece: A negro
	call pon_dibujos		;5dce   ; pon_dibujos: Los dibujos de los sprites: 54, y lo demas a cero
	ld a,0d8h		;5dd1
	ld (0d700h),a		;5dd3   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;5dd6
	ld (0d103h),a		;5dd8   ; 0xD103 cuantos sprites van en este cuadro
	call espera_cuadro		;5ddb   ; espera_cuadro: Espera un cuadro
	ld a,001h		;5dde
	ld (0d790h),a		;5de0   ; 0xD790 en que parte esta el juego
	jp parte		;5de3   ; parte: Salta a la parte del juego que diga D790
al_editor:		; Al editor
	call quita_interrupcion		;5de6   ; quita_interrupcion: Deja el gancho que habia: para leer el disco
	call 08002h		;5de9   ; deberia ser 0x8003: cae en el ultimo byte del jp de antes, un `add a,c`, y sigue igual
	call 08000h		;5dec   ; el editor
	jp a_la_portada		;5def   ; a_la_portada: Volver a la portada
nombres:		; Los nombres, al acabar la ultima ronda
	xor a			;5df2
	ld b,a			;5df3
	ld hl,0d000h		;5df4   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
nombres_5DF7:
	ld (hl),a			;5df7
	inc hl			;5df8
	djnz nombres_5DF7		;5df9
	ld a,(0d795h)		;5dfb   ; 0xD795 las banderas de la partida
	and 0c0h		;5dfe
	ld (0d795h),a		;5e00   ; 0xD795 las banderas de la partida
	call limpia		;5e03   ; limpia: La pantalla entera, con el espacio
	call carga_gatos		;5e06   ; carga_gatos: El modulo 26: los otros gatos
	ld a,003h		;5e09   ; la musica de los nombres
	call 0012dh		;5e0b   ; DMSYS: tocar un sonido
	ld hl,05f08h		;5e0e   ; el guion de los nombres
nombres_5E11:
	ld a,(hl)			;5e11
	inc hl			;5e12
	bit 7,a		;5e13   ; con el bit 7, un gato
	jp nz,nombres_gato		;5e15   ; nombres_gato: Una orden del guion: que gato corre
	ld d,a			;5e18
	ld e,(hl)			;5e19
	inc hl			;5e1a
	ld b,(hl)			;5e1b
	inc hl			;5e1c
	ld c,(hl)			;5e1d
	inc hl			;5e1e
	ld a,(hl)			;5e1f
	inc hl			;5e20
	push af			;5e21
	call pon_rotulo		;5e22   ; pon_rotulo: Un rotulo: HL las letras, DE el sitio y BC lo que mide
	push hl			;5e25
	ld hl,061c2h		;5e26   ; los colores
	call funde_a		;5e29   ; funde_a: De lo que haya a los colores HL
	pop hl			;5e2c
	pop af			;5e2d
	or a			;5e2e   ; cuanto se queda; 0, para siempre
	ld b,a			;5e2f
	jr z,nombres_5E7C		;5e30
	push hl			;5e32
nombres_5E33:
	push bc			;5e33
	call tareas		;5e34   ; tareas: Llama a las ocho tareas: el gato y los tornos
	ld a,(0d103h)		;5e37   ; 0xD103 cuantos sprites van en este cuadro
	add a,a			;5e3a
	add a,a			;5e3b
	ld e,a			;5e3c
	ld d,000h		;5e3d
	ld hl,0d700h		;5e3f   ; 0xD700 los sprites: Y, X y dibujo
	add hl,de			;5e42
	ld (hl),0d8h		;5e43
	call espera_cuadro		;5e45   ; espera_cuadro: Espera un cuadro
	call tareas		;5e48   ; tareas: Llama a las ocho tareas: el gato y los tornos
	ld a,(0d103h)		;5e4b   ; 0xD103 cuantos sprites van en este cuadro
	add a,a			;5e4e
	add a,a			;5e4f
	ld e,a			;5e50
	ld d,000h		;5e51
	ld hl,0d700h		;5e53   ; 0xD700 los sprites: Y, X y dibujo
	add hl,de			;5e56
	ld (hl),0d8h		;5e57
	call espera_cuadro		;5e59   ; espera_cuadro: Espera un cuadro
	pop bc			;5e5c
	djnz nombres_5E33		;5e5d
	ld a,0d8h		;5e5f
	ld (0d700h),a		;5e61   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;5e64
	ld (0d103h),a		;5e66   ; 0xD103 cuantos sprites van en este cuadro
	ld hl,061e2h		;5e69   ; y desaparecen
	call funde_a_2		;5e6c   ; funde_a_2: Lo mismo que 587C
	call limpia		;5e6f   ; limpia: La pantalla entera, con el espacio
	pop hl			;5e72
	ld b,03ch		;5e73   ; un segundo entre nombre y nombre
nombres_5E75:
	call espera_cuadro		;5e75   ; espera_cuadro: Espera un cuadro
	djnz nombres_5E75		;5e78
	jr nombres_5E11		;5e7a
nombres_5E7C:
	call tareas		;5e7c   ; tareas: Llama a las ocho tareas: el gato y los tornos
	ld a,(0d103h)		;5e7f   ; 0xD103 cuantos sprites van en este cuadro
	add a,a			;5e82
	add a,a			;5e83
	ld e,a			;5e84
	ld d,000h		;5e85
	ld hl,0d700h		;5e87   ; 0xD700 los sprites: Y, X y dibujo
	add hl,de			;5e8a
	ld (hl),0d8h		;5e8b
	call espera_teclas		;5e8d   ; espera_teclas: Un cuadro, y ¿ha apretado para seguir?
	jr nz,nombres_5E7C		;5e90   ; en el ultimo, hasta que se apriete
	ld a,028h		;5e92
	ld bc,00980h		;5e94
	call 00127h		;5e97   ; DMSYS: que la musica se vaya apagando
	call desaparece		;5e9a   ; desaparece: A negro
	ld a,0d8h		;5e9d
	ld (0d700h),a		;5e9f   ; 0xD700 los sprites: Y, X y dibujo
	ld a,001h		;5ea2
	ld (0d103h),a		;5ea4   ; 0xD103 cuantos sprites van en este cuadro
	call espera_cuadro		;5ea7   ; espera_cuadro: Espera un cuadro
	call carga_menu		;5eaa   ; carga_menu: El modulo 22: la portada y el editor
	ld a,000h		;5ead
	ld (0d790h),a		;5eaf   ; 0xD790 en que parte esta el juego
	jp parte		;5eb2   ; parte: Salta a la parte del juego que diga D790
nombres_gato:		; Una orden del guion: que gato corre
	push hl			;5eb5
	push af			;5eb6
	and 00fh		;5eb7
	call pon_gato		;5eb9   ; pon_gato: Los dibujos y los colores del gato A
	pop af			;5ebc
	bit 4,a		;5ebd   ; bit 4: el que se para
	jr nz,nombres_gato_5EC6		;5ebf
	ld hl,0511eh		;5ec1
	jr nombres_gato_5EC9		;5ec4
nombres_gato_5EC6:
	ld hl,05160h		;5ec6
nombres_gato_5EC9:
	ld (0d000h),hl		;5ec9   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
	ld a,028h		;5ecc   ; la fila 40
	ld (0d006h),a		;5ece   ; 0xD006 la Y de la marca
	xor a			;5ed1
	ld (0d004h),a		;5ed2   ; 0xD004 la X de la marca
	ld (0d012h),a		;5ed5   ; 0xD012 el dibujo del gato
	ld (0d014h),a		;5ed8   ; 0xD014 la cuenta del dibujo
	ld ix,0d000h		;5edb   ; 0xD000 la ficha del gato; detras, las de los tornos: 8 tareas de 32 bytes
	pop hl			;5edf
	jp nombres_5E11		;5ee0
pon_gato:		; Los dibujos y los colores del gato A
	add a,a			;5ee3
	ld b,a			;5ee4
	add a,a			;5ee5
	add a,b			;5ee6
	ld e,a			;5ee7
	ld d,000h		;5ee8
	ld hl,06202h		;5eea   ; seis bytes por gato
	add hl,de			;5eed
	ld e,(hl)			;5eee
	inc hl			;5eef
	ld d,(hl)			;5ef0
	inc hl			;5ef1
	push hl			;5ef2
	ld hl,06232h		;5ef3   ; 0x6232 Los 54 dibujos de los sprites, de 16 x 16
	ex de,hl			;5ef6
	ld bc,006c0h		;5ef7   ; 1728 bytes
	ldir		;5efa
	pop hl			;5efc
	ld de,061d6h		;5efd   ; en los colores de los nombres
	ld bc,00004h		;5f00
	ldir		;5f03
	jp pon_dibujos		;5f05   ; pon_dibujos: Los dibujos de los sprites: 54, y lo demas a cero

; ----------------------------------------------------------------------
; DATOS guion_nombres: El guion de los nombres: que gato corre, sitio, medida,
;   cuanto se queda y el rotulo
;   0x5f08..0x60b2  (426 bytes)
DATA_guion_nombres:
	defb 00dh,008h,005h,001h,064h,053h,054h,041h,046h,046h,086h,009h,008h,00fh,003h,078h	; 5f08  ....dSTAFF.....x
	defb 044h,049h,052h,045h,043h,054h,04fh,052h,020h,020h,020h,020h,020h,020h,020h,020h	; 5f18  DIRECTOR        
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5f28                  
	defb 050h,041h,043h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,085h,009h,008h	; 5f38  PAC          ...
	defb 00ch,003h,078h,050h,052h,04fh,047h,052h,041h,04dh,04dh,045h,052h,020h,020h,020h	; 5f48  ..xPROGRAMMER   
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,052h,059h,055h	; 5f58               RYU
	defb 020h,04fh,048h,04dh,04fh,052h,049h,084h,009h,008h,010h,003h,078h,047h,052h,041h	; 5f68   OHMORI.....xGRA
	defb 050h,048h,049h,043h,020h,044h,045h,053h,049h,047h,04eh,045h,052h,020h,020h,020h	; 5f78  PHIC DESIGNER   
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,050h	; 5f88                 P
	defb 041h,043h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,083h,009h,008h	; 5f98  AC           ...
	defb 00eh,003h,078h,053h,04fh,055h,04eh,044h,020h,043h,04fh,04dh,050h,04fh,053h,045h	; 5fa8  ..xSOUND COMPOSE
	defb 052h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5fb8  R               
	defb 020h,04dh,041h,054h,053h,020h,020h,020h,020h,020h,020h,020h,020h,082h,008h,008h	; 5fc8   MATS        ...
	defb 012h,006h,078h,053h,050h,045h,043h,049h,041h,04ch,020h,054h,048h,041h,04eh,04bh	; 5fd8  ..xSPECIAL THANK
	defb 053h,020h,054h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5fe8  S TO            
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,057h,041h,04eh,049h,020h,054h	; 5ff8            WANI T
	defb 041h,057h,041h,052h,041h,059h,041h,04dh,041h,020h,020h,020h,048h,045h,058h,020h	; 6008  AWARAYAMA   HEX 
	defb 020h,04bh,041h,04dh,049h,059h,041h,020h,020h,020h,020h,020h,020h,020h,04dh,041h	; 6018   KAMIYA       MA
	defb 043h,048h,041h,04dh,049h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6028  CHAMI           
	defb 053h,048h,049h,04eh,04fh,020h,050h,020h,020h,020h,020h,020h,020h,020h,020h,081h	; 6038  SHINO P        .
	defb 009h,008h,00dh,003h,078h,050h,052h,04fh,044h,055h,043h,045h,052h,020h,020h,020h	; 6048  ....xPRODUCER   
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6058                  
	defb 020h,04dh,04fh,04fh,020h,04eh,049h,049h,054h,041h,04eh,049h,090h,009h,008h,00eh	; 6068   MOO NIITANI....
	defb 004h,000h,020h,050h,052h,045h,053h,045h,04eh,054h,045h,044h,020h,042h,059h,020h	; 6078  .. PRESENTED BY 
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6088                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,060h	; 6098                 `
	defb 061h,062h,063h,064h,065h,066h,067h,020h,020h,020h	; 60a8  abcdefg   

; ----------------------------------------------------------------------
; DATOS color_gato: El color 10 en las 16 lineas: el cuerpo
;   0x60b2..0x60c2  (16 bytes)
DATA_color_gato:
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; 60b2  ................

; ----------------------------------------------------------------------
; DATOS color_gato_2: El color 1, sumado al otro sprite: el contorno
;   0x60c2..0x60d2  (16 bytes)
DATA_color_gato_2:
	defb 041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h,041h	; 60c2  AAAAAAAAAAAAAAAA

; ----------------------------------------------------------------------
; DATOS color_torno: El color 14: los brazos que giran
;   0x60d2..0x60e2  (16 bytes)
DATA_color_torno:
	defb 00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 60d2  ................

; ----------------------------------------------------------------------
; DATOS color_marca: El color de la marca de elegir gato: cambia en cada
;   cuadro
;   0x60e2..0x60f2  (16 bytes)
DATA_color_marca:
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 60e2  ................

; ----------------------------------------------------------------------
; DATOS color_gato_3: El color 3, sumado al otro sprite
;   0x60f2..0x6102  (16 bytes)
DATA_color_gato_3:
	defb 043h,043h,043h,043h,043h,043h,043h,043h,043h,043h,043h,043h,043h,043h,043h,043h	; 60f2  CCCCCCCCCCCCCCCC

; ----------------------------------------------------------------------
; DATOS colores: Los 16 colores de la partida
;   0x6102..0x6122  (32 bytes)
DATA_colores:
	defw 00770h,00000h,00000h,00206h,00770h,00000h,00770h,00206h	; 6102
	defw 00274h,00474h,00570h,00775h,00206h,00333h,00555h,00777h	; 6112

; ----------------------------------------------------------------------
; DATOS colores_2: Los mismos con los ovillos y la salida cambiados: van por
;   turnos
;   0x6122..0x6142  (32 bytes)
DATA_colores_2:
	defw 00770h,00000h,00206h,00000h,00000h,00770h,00206h,00770h	; 6122
	defw 00274h,00474h,00570h,00775h,00206h,00333h,00555h,00777h	; 6132

; ----------------------------------------------------------------------
; DATOS colores_negro: Todo negro
;   0x6142..0x6162  (32 bytes)
DATA_colores_negro:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 6142
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 6152

; ----------------------------------------------------------------------
; DATOS colores_acabada: Al acabar una ronda, solo quedan los del gato
;   0x6162..0x6182  (32 bytes)
DATA_colores_acabada:
	defw 00000h,00000h,00111h,00333h,00222h,00444h,00222h,00666h	; 6162
	defw 00111h,00444h,00570h,00775h,00666h,00333h,00555h,00777h	; 6172

; ----------------------------------------------------------------------
; DATOS colores_portada: Los de la portada
;   0x6182..0x61a2  (32 bytes)
DATA_colores_portada:
	defw 00000h,00000h,00647h,00417h,00306h,00004h,00770h,00206h	; 6182
	defw 00274h,00472h,00770h,00775h,00002h,00333h,00475h,00777h	; 6192

; ----------------------------------------------------------------------
; DATOS colores_elegir: Los de elegir gato
;   0x61a2..0x61c2  (32 bytes)
DATA_colores_elegir:
	defw 00000h,00000h,00352h,00674h,00117h,00666h,00232h,00627h	; 61a2
	defw 00171h,00573h,00674h,00663h,00411h,00265h,00444h,00777h	; 61b2

; ----------------------------------------------------------------------
; DATOS colores_nombres: Los de los nombres
;   0x61c2..0x61e2  (32 bytes)
DATA_colores_nombres:
	defw 00770h,00206h,00000h,00000h,00770h,00000h,00770h,00206h	; 61c2
	defw 00274h,00474h,00570h,00775h,00206h,00333h,00555h,00777h	; 61d2

; ----------------------------------------------------------------------
; DATOS colores_fondo: Todos del color del fondo
;   0x61e2..0x6202  (32 bytes)
DATA_colores_fondo:
	defw 00206h,00206h,00206h,00206h,00206h,00206h,00206h,00206h	; 61e2
	defw 00206h,00206h,00206h,00206h,00206h,00206h,00206h,00206h	; 61f2

; ----------------------------------------------------------------------
; DATOS gatos: Los ocho gatos: donde estan sus dibujos y sus dos colores
;   0x6202..0x6232  (48 bytes)
DATA_gatos:
	defw 08000h,00570h,00775h	; 6202
	defw 09000h,00070h,00777h	; 6208
	defw 09800h,00573h,00777h	; 620e
	defw 08000h,00777h,00777h	; 6214
	defw 0a800h,00333h,00666h	; 621a
	defw 08000h,00444h,00444h	; 6220
	defw 0a000h,00232h,00777h	; 6226
	defw 08800h,00070h,00777h	; 622c

; ----------------------------------------------------------------------
; DATOS dibujos: Los 54 dibujos de los sprites, de 16 x 16: andar, saltar,
;   sentarse, correr
;   0x6232..0x68f2  (1728 bytes)
DATA_dibujos:
	defb 000h,000h,041h,041h,041h,041h,05dh,07fh,07fh,07fh,03fh,03fh,037h,060h,075h,000h	; 6232  ..AAAA]...??7`u.
	defb 000h,010h,098h,0d8h,0fch,0eah,0eah,0feh,0feh,07ch,080h,0f0h,0e0h,070h,0b0h,000h	; 6242  .........|...p..
	defb 001h,041h,0e2h,0a3h,0e3h,0bfh,0f6h,0a8h,0a8h,0a8h,061h,04fh,05fh,0bfh,08ah,07fh	; 6252  .A........aO_...
	defb 010h,0a8h,064h,024h,082h,015h,015h,001h,001h,082h,07ch,038h,010h,088h,048h,0b0h	; 6262  ..d$......|8..H.
	defb 000h,000h,001h,041h,041h,041h,05dh,07fh,07fh,07fh,03fh,01fh,037h,038h,000h,000h	; 6272  ...AAA]...?.78..
	defb 000h,010h,098h,0d8h,0fch,0eah,0eah,0feh,0feh,0bch,0c0h,0f0h,0d8h,0d8h,0e0h,000h	; 6282  ................
	defb 001h,001h,042h,0e3h,0a3h,0ffh,0b6h,0e8h,0a8h,0a8h,061h,063h,04fh,047h,03fh,00eh	; 6292  ..B.......acOG?.
	defb 010h,0a8h,064h,024h,082h,015h,015h,001h,001h,042h,03ch,018h,024h,024h,018h,0e0h	; 62a2  ..d$.....B<.$$..
	defb 000h,000h,041h,041h,041h,041h,05dh,07fh,07fh,07fh,03fh,03eh,036h,019h,01dh,000h	; 62b2  ..AAAA]...?>6...
	defb 000h,010h,098h,0d8h,0fch,0eah,0eah,0feh,0feh,0bch,0c0h,0f8h,0dch,08eh,086h,000h	; 62c2  ................
	defb 001h,041h,0e2h,0a3h,0e3h,0bfh,0f6h,0a8h,0a8h,0a8h,060h,04fh,05fh,02eh,022h,01fh	; 62d2  .A........`O_.".
	defb 010h,0a8h,064h,024h,082h,015h,015h,001h,001h,042h,03ch,01ch,032h,071h,049h,0c6h	; 62e2  ..d$.....B<.2qI.
	defb 000h,000h,001h,041h,041h,041h,05dh,07fh,07fh,07fh,03fh,03ah,018h,030h,038h,000h	; 62f2  ...AAA]...?:.08.
	defb 000h,010h,098h,0d8h,0fch,0eah,0eah,0feh,0feh,0bch,0c0h,0f0h,060h,068h,018h,000h	; 6302  ............`h..
	defb 001h,001h,042h,0e3h,0a3h,0ffh,0b6h,0e8h,0a8h,0a8h,040h,04fh,02fh,05fh,046h,078h	; 6312  ..B.......@O/_Fx
	defb 010h,0a8h,064h,024h,082h,015h,015h,001h,001h,042h,03ch,018h,098h,094h,0e4h,038h	; 6322  ..d$.....B<....8
	defb 000h,008h,019h,01bh,03fh,057h,057h,07fh,07fh,03eh,001h,00fh,007h,00eh,00dh,000h	; 6332  ....?WW..>......
	defb 000h,000h,082h,082h,082h,082h,0bah,0feh,0feh,0feh,0fch,0fch,0ech,006h,0aeh,000h	; 6342  ................
	defb 008h,015h,026h,024h,041h,0a8h,0a8h,080h,080h,041h,03eh,01ch,008h,011h,012h,00dh	; 6352  ..&$A....A>.....
	defb 080h,082h,047h,0c5h,0c7h,0fdh,06fh,015h,015h,015h,086h,0f2h,0fah,0fdh,051h,0feh	; 6362  ..G...o.......Q.
	defb 000h,008h,019h,01bh,03fh,057h,057h,07fh,07fh,03dh,003h,00fh,01bh,01bh,007h,000h	; 6372  ....?WW..=......
	defb 000h,000h,080h,082h,082h,082h,0bah,0feh,0feh,0feh,0fch,0f8h,0ech,01ch,000h,000h	; 6382  ................
	defb 008h,015h,026h,024h,041h,0a8h,0a8h,080h,080h,042h,03ch,018h,024h,024h,018h,007h	; 6392  ..&$A....B<.$$..
	defb 080h,080h,042h,0c7h,0c5h,0ffh,06dh,017h,015h,015h,086h,0c6h,0f2h,0e2h,0fch,070h	; 63a2  ..B...m........p
	defb 000h,008h,019h,01bh,03fh,057h,057h,07fh,07fh,03dh,003h,01fh,03bh,071h,061h,000h	; 63b2  ....?WW..=..;qa.
	defb 000h,000h,082h,082h,082h,082h,0bah,0feh,0feh,0feh,0fch,07ch,06ch,098h,0b8h,000h	; 63c2  ...........|l...
	defb 008h,015h,026h,024h,041h,0a8h,0a8h,080h,080h,042h,03ch,038h,04ch,08eh,092h,063h	; 63d2  ..&$A....B<8L..c
	defb 080h,082h,047h,0c5h,0c7h,0fdh,06fh,015h,015h,015h,006h,0f2h,0fah,074h,044h,0f8h	; 63e2  ..G...o......tD.
	defb 000h,008h,019h,01bh,03fh,057h,057h,07fh,07fh,03dh,003h,00fh,006h,016h,018h,000h	; 63f2  ....?WW..=......
	defb 000h,000h,080h,082h,082h,082h,0bah,0feh,0feh,0feh,0fch,05ch,018h,00ch,01ch,000h	; 6402  ...........\....
	defb 008h,015h,026h,024h,041h,0a8h,0a8h,080h,080h,042h,03ch,018h,019h,029h,027h,01ch	; 6412  ..&$A....B<..)'.
	defb 080h,080h,042h,0c7h,0c5h,0ffh,06dh,017h,015h,015h,002h,0f2h,0f4h,0fah,062h,01eh	; 6422  ..B...m.......b.
	defb 000h,000h,007h,003h,041h,043h,06fh,03fh,03fh,03fh,03fh,07fh,07ch,040h,040h,000h	; 6432  ....ACo????.|@@.
	defb 000h,070h,0e8h,0e8h,0f6h,0eeh,0dch,0f8h,0f0h,0e0h,0c0h,000h,000h,000h,000h,000h	; 6442  .p..............
	defb 000h,007h,00eh,047h,0e7h,0aeh,0d6h,055h,054h,054h,042h,0b9h,093h,0bch,0a0h,0c0h	; 6452  ...G...UTTB.....
	defb 0f0h,088h,014h,016h,009h,013h,026h,00ch,098h,030h,0e0h,0c0h,000h,000h,000h,000h	; 6462  ......&..0......
	defb 000h,000h,003h,009h,01ah,01bh,03bh,037h,077h,074h,077h,07bh,06ch,030h,03fh,000h	; 6472  ......;7wtw{l0?.
	defb 000h,000h,000h,060h,070h,078h,0f8h,0fch,0fch,09eh,0fah,0f6h,00eh,07ch,070h,000h	; 6482  ...`px.......|p.
	defb 000h,003h,00fh,016h,035h,036h,056h,058h,0d8h,0dbh,0c8h,0a4h,093h,04fh,040h,03fh	; 6492  ....56VX.....O@?
	defb 000h,080h,0e0h,090h,0c8h,0e4h,004h,002h,003h,061h,005h,009h,0f1h,082h,08ch,0f0h	; 64a2  .........a......
	defb 000h,00eh,017h,017h,06fh,077h,03bh,01fh,00fh,007h,003h,000h,000h,000h,000h,000h	; 64b2  ....ow;.........
	defb 000h,000h,0e0h,0c0h,082h,0c2h,0f6h,0fch,0fch,0fch,0fch,0feh,03eh,002h,002h,000h	; 64c2  ............>...
	defb 00fh,011h,028h,068h,090h,0c8h,064h,030h,019h,00ch,007h,003h,000h,000h,000h,000h	; 64d2  ..(h..d0........
	defb 000h,0e0h,070h,0e2h,0e7h,075h,06bh,0aah,02ah,02ah,042h,09dh,0c9h,03dh,005h,003h	; 64e2  ..p..uk.**B..=..
	defb 000h,000h,000h,006h,00eh,01eh,01fh,03fh,03fh,079h,05fh,06fh,070h,03eh,00eh,000h	; 64f2  .......??y_op>..
	defb 000h,000h,0c0h,090h,058h,0d8h,0dch,0ech,0eeh,02eh,0eeh,0deh,036h,00ch,0fch,000h	; 6502  ....X.......6...
	defb 000h,001h,007h,009h,013h,027h,020h,040h,0c0h,086h,0a0h,090h,08fh,041h,031h,00fh	; 6512  .....' @.....A1.
	defb 000h,0c0h,0f0h,068h,0ach,06ch,06ah,01ah,01bh,0dbh,013h,025h,0c9h,0f2h,002h,0fch	; 6522  ...h.lj....%....
	defb 000h,000h,000h,020h,043h,043h,043h,05dh,03fh,03fh,03fh,03fh,03fh,067h,071h,000h	; 6532  ... CCC]?????gq.
	defb 000h,000h,000h,030h,038h,0e8h,0eah,0feh,0feh,0feh,0bch,0c0h,030h,080h,0e8h,000h	; 6542  ...08.......0...
	defb 000h,000h,020h,077h,0a5h,0e5h,0bdh,0e6h,0c8h,0c8h,0c8h,041h,04fh,09fh,08eh,0f7h	; 6552  .. w.......AO...
	defb 000h,040h,070h,048h,0c4h,096h,015h,001h,001h,001h,042h,03ch,0f8h,078h,014h,0f8h	; 6562  .@pH......B<.x..
	defb 000h,000h,000h,00ch,01ch,017h,057h,07fh,07fh,07fh,03dh,003h,00ch,001h,017h,000h	; 6572  ......W...=.....
	defb 000h,000h,000h,004h,0c2h,0c2h,0c2h,0bah,0fch,0fch,0fch,0fch,0fch,0e6h,08eh,000h	; 6582  ................
	defb 000h,002h,00eh,012h,023h,069h,0a8h,080h,080h,080h,042h,03ch,01fh,01eh,028h,01fh	; 6592  ....#i....B<..(.
	defb 000h,000h,004h,0eeh,0a5h,0a7h,0bdh,067h,013h,013h,013h,082h,0f2h,0f9h,071h,0cfh	; 65a2  .......g......q.
	defb 000h,000h,041h,041h,041h,041h,05dh,07fh,07fh,07fh,03fh,03fh,077h,060h,000h,000h	; 65b2  ..AAAA]...??w`..
	defb 000h,010h,098h,0d8h,0fch,0eah,0eah,0feh,0feh,0bch,0c0h,0ech,0f6h,036h,000h,000h	; 65c2  .............6..
	defb 001h,041h,0e2h,0a3h,0e3h,0bfh,0f6h,0a8h,0a8h,0a8h,061h,04fh,09fh,0bfh,06ch,000h	; 65d2  .A........aO..l.
	defb 010h,0a8h,064h,024h,082h,015h,015h,001h,001h,042h,03ch,032h,009h,0c9h,036h,000h	; 65e2  ..d$.....B<2..6.
	defb 000h,008h,019h,01bh,03fh,057h,057h,07fh,07fh,03dh,003h,037h,06fh,06ch,000h,000h	; 65f2  ....?WW..=.7ol..
	defb 000h,000h,082h,082h,082h,082h,0bah,0feh,0feh,0feh,0fch,0fch,0eeh,006h,000h,000h	; 6602  ................
	defb 008h,015h,026h,024h,041h,0a8h,0a8h,080h,080h,042h,03ch,04ch,090h,093h,06ch,000h	; 6612  ..&$A....B<L..l.
	defb 080h,082h,047h,0c5h,0c7h,0fdh,06fh,015h,015h,015h,086h,0f2h,0f9h,0fdh,036h,000h	; 6622  ..G...o.......6.
	defb 000h,020h,020h,020h,02eh,01eh,03dh,03fh,03fh,03fh,01fh,039h,022h,033h,000h,000h	; 6632  .   ..=???.9"3..
	defb 000h,000h,048h,0ech,0fch,0feh,0feh,0eah,0eah,0feh,07ch,080h,0d8h,06ch,06ch,000h	; 6642  ..H.......|..ll.
	defb 020h,070h,050h,07fh,057h,069h,056h,068h,068h,068h,027h,05eh,07dh,05ch,033h,000h	; 6652   pP.WiVhhh'^}\3.
	defb 000h,048h,0b4h,092h,0c2h,081h,001h,015h,015h,001h,082h,07ch,074h,0bah,092h,0ech	; 6662  .H.........|t...
	defb 000h,000h,012h,037h,03fh,07fh,07fh,057h,057h,07fh,03eh,001h,01bh,036h,036h,000h	; 6672  ...7?..WW.>..66.
	defb 000h,004h,004h,004h,074h,078h,0bch,0fch,0fch,0fch,0f8h,09ch,044h,0cch,000h,000h	; 6682  ....tx......D...
	defb 000h,012h,02dh,049h,043h,081h,080h,0a8h,0a8h,080h,041h,03eh,02eh,05dh,049h,037h	; 6692  ..-IC.....A>.]I7
	defb 004h,00eh,00ah,0feh,0eah,096h,06ah,016h,016h,016h,0e4h,07ah,0beh,03ah,0cch,000h	; 66a2  ......j....z.:..
	defb 000h,000h,000h,040h,043h,043h,041h,05ah,03bh,03dh,03bh,03bh,03eh,01eh,019h,000h	; 66b2  ...@CCAZ;=;;>...
	defb 000h,000h,000h,030h,038h,0fch,0feh,0c8h,07eh,0beh,03ch,040h,030h,080h,0e8h,000h	; 66c2  ...08...~.<@0...
	defb 000h,000h,040h,0e7h,0a5h,0e5h,0bfh,0efh,0d5h,0d2h,05ch,055h,04fh,027h,026h,01fh	; 66d2  ..@.......\UO'&.
	defb 000h,040h,070h,048h,0c4h,082h,001h,037h,081h,0c1h,0c2h,0bch,0f8h,078h,014h,0f8h	; 66e2  .@pH...7.....x..
	defb 000h,000h,000h,040h,043h,043h,043h,05bh,03eh,030h,036h,03fh,03dh,01ch,019h,000h	; 66f2  ...@CCC[>06?=...
	defb 000h,000h,000h,030h,038h,0fch,0feh,048h,0beh,0beh,0bch,080h,0b0h,000h,0e8h,000h	; 6702  ...08..H........
	defb 000h,000h,040h,0e7h,0a5h,0e5h,0bdh,0ech,0d1h,0dfh,059h,051h,04eh,027h,026h,01fh	; 6712  ..@.......YQN'&.
	defb 000h,040h,070h,048h,0c4h,082h,001h,0b7h,0c1h,0c1h,0c2h,0fch,0f8h,0f8h,014h,0f8h	; 6722  .@pH............
	defb 000h,000h,000h,00ch,01ch,03fh,07fh,013h,07eh,07dh,03ch,002h,00ch,001h,017h,000h	; 6732  .....?..~}<.....
	defb 000h,000h,000h,002h,0c2h,0c2h,082h,05ah,0dch,0bch,0dch,0dch,07ch,078h,098h,000h	; 6742  .......Z....|x..
	defb 000h,002h,00eh,012h,023h,041h,080h,0ech,081h,083h,043h,03dh,01fh,01eh,028h,01fh	; 6752  ....#A....C=..(.
	defb 000h,000h,002h,0e7h,0a5h,0a7h,0fdh,0f7h,0abh,04bh,03ah,0aah,0f2h,0e4h,064h,0f8h	; 6762  .........K:...d.
	defb 000h,000h,000h,00ch,01ch,03fh,07fh,012h,07dh,07dh,03dh,001h,00dh,000h,017h,000h	; 6772  .....?..}}=.....
	defb 000h,000h,000h,002h,0c2h,0c2h,0c2h,0dah,07ch,00ch,06ch,0fch,0bch,038h,098h,000h	; 6782  ........|.l..8..
	defb 000h,002h,00eh,012h,023h,041h,080h,0edh,083h,083h,043h,03fh,01fh,01fh,028h,01fh	; 6792  ....#A....C?..(.
	defb 000h,000h,002h,0e7h,0a5h,0a7h,0bdh,037h,08bh,0fbh,09ah,08ah,072h,0e4h,064h,0f8h	; 67a2  .......7....r.d.
	defb 000h,000h,011h,011h,011h,001h,01dh,03fh,03fh,03eh,03fh,03fh,034h,019h,019h,000h	; 67b2  .......??>??4...
	defb 000h,088h,0dch,0dch,0fch,0d6h,0d6h,0feh,0feh,0fch,000h,0f8h,0e0h,060h,0b0h,000h	; 67c2  .............`..
	defb 001h,011h,03bh,02bh,03bh,03eh,036h,068h,068h,069h,07fh,05fh,05fh,026h,026h,01fh	; 67d2  ..;+;>6hhi.__&&.
	defb 088h,054h,022h,022h,002h,029h,029h,001h,000h,002h,0fch,024h,018h,090h,048h,0b0h	; 67e2  .T"".))....$..H.
	defb 000h,004h,00eh,00eh,00fh,01dh,01dh,01fh,00fh,007h,008h,00fh,00fh,006h,006h,000h	; 67f2  ................
	defb 000h,020h,070h,070h,0f0h,0b8h,0b8h,0f8h,0f0h,0e0h,010h,0f0h,0f0h,060h,060h,000h	; 6802  . pp.........``.
	defb 00ch,00ah,019h,019h,010h,022h,022h,020h,010h,018h,017h,018h,019h,009h,009h,00eh	; 6812  ....."" ........
	defb 030h,050h,098h,098h,008h,044h,044h,004h,008h,018h,0e8h,018h,098h,090h,090h,070h	; 6822  0P...DD........p
	defb 000h,011h,03bh,03bh,03fh,06bh,06bh,07fh,07fh,03fh,000h,01fh,007h,006h,00dh,000h	; 6832  ..;;?kk..?......
	defb 000h,000h,088h,088h,088h,080h,0b8h,0fch,0fch,07ch,0fch,0fch,02ch,098h,098h,000h	; 6842  .........|..,...
	defb 011h,02ah,044h,044h,040h,094h,094h,080h,000h,040h,03fh,024h,018h,009h,012h,00dh	; 6852  .*DD@....@?$....
	defb 080h,088h,0dch,0d4h,0dch,07ch,06ch,016h,016h,096h,0feh,0fah,0fah,064h,064h,0f8h	; 6862  .....|l......dd.
	defb 000h,000h,041h,041h,041h,041h,05dh,07fh,07fh,07fh,03fh,03fh,037h,060h,075h,000h	; 6872  ..AAAA]...??7`u.
	defb 000h,010h,098h,0d8h,0fch,0c8h,0feh,0f2h,0f2h,072h,0bch,0c0h,0e0h,070h,0b0h,000h	; 6882  .........r...p..
	defb 001h,041h,0e2h,0a3h,0e3h,0bfh,0f6h,0a8h,0a8h,0a8h,061h,04fh,05fh,0bfh,08ah,07fh	; 6892  .A........aO_...
	defb 010h,0a8h,064h,024h,082h,037h,001h,00dh,00dh,08dh,042h,03ch,010h,088h,048h,0b0h	; 68a2  ..d$.7....B<..H.
	defb 000h,008h,019h,01bh,03fh,013h,07fh,04fh,04fh,04eh,03dh,003h,007h,00eh,00dh,000h	; 68b2  ....?..OON=.....
	defb 000h,000h,082h,082h,082h,082h,0bah,0feh,0feh,0feh,0fch,0fch,0ech,006h,0aeh,000h	; 68c2  ................
	defb 008h,015h,026h,024h,041h,0ech,080h,0b0h,0b0h,0b1h,042h,03ch,008h,011h,012h,00dh	; 68d2  ..&$A.....B<....
	defb 080h,082h,047h,0c5h,0c7h,0fdh,06fh,015h,015h,015h,086h,0f2h,0fah,0fdh,051h,0feh	; 68e2  ..G...o.......Q.

; ----------------------------------------------------------------------
; DATOS giro_derecha_abajo: El brazo que gira entre la derecha y abajo: tres
;   posturas de dos dibujos
;   0x68f2..0x69b2  (192 bytes)
DATA_giro_derecha_abajo:
	defb 000h,001h,003h,00fh,007h,007h,007h,003h,003h,001h,001h,001h,000h,000h,000h,000h	; 68f2  ................
	defb 000h,000h,000h,080h,080h,080h,0c0h,0c0h,0e0h,0e0h,0e0h,0f0h,0f0h,0f0h,060h,000h	; 6902  ..............`.
	defb 000h,000h,002h,012h,01bh,00bh,009h,005h,004h,002h,002h,002h,001h,001h,000h,000h	; 6912  ................
	defb 000h,080h,080h,040h,040h,040h,020h,0a0h,090h,0d0h,0d0h,048h,068h,028h,090h,060h	; 6922  ...@@@ ....Hh(.`
	defb 000h,000h,018h,03ch,03eh,01fh,00fh,007h,003h,001h,000h,000h,000h,000h,000h,000h	; 6932  ...<>...........
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0f0h,0f8h,07ch,03ch,018h,000h,000h	; 6942  ...........|<...
	defb 000h,008h,014h,03ah,05dh,02eh,017h,00bh,005h,002h,001h,000h,000h,000h,000h,000h	; 6952  ...:]...........
	defb 000h,000h,000h,000h,000h,080h,040h,0a0h,0d0h,0e8h,074h,0bah,05ah,024h,018h,000h	; 6962  ......@...t.Z$..
	defb 000h,000h,000h,000h,010h,01eh,03fh,07fh,01fh,003h,000h,000h,000h,000h,000h,000h	; 6972  ......?.........
	defb 000h,000h,000h,000h,000h,000h,080h,0f0h,0fch,0feh,0feh,01ch,000h,000h,000h,000h	; 6982  ................
	defb 000h,000h,000h,018h,00eh,001h,03ch,00fh,061h,01ch,003h,000h,000h,000h,000h,000h	; 6992  ......<.a.......
	defb 000h,000h,000h,000h,000h,080h,070h,00ch,0e2h,079h,00dh,0e2h,01ch,000h,000h,000h	; 69a2  ......p..y......

; ----------------------------------------------------------------------
; DATOS giro_abajo_izquierda: Entre abajo y la izquierda
;   0x69b2..0x6a72  (192 bytes)
DATA_giro_abajo_izquierda:
	defb 000h,000h,000h,000h,000h,000h,001h,00fh,03fh,07fh,07fh,038h,000h,000h,000h,000h	; 69b2  ........?..8....
	defb 000h,000h,000h,000h,008h,078h,0fch,0feh,0f8h,0c0h,000h,000h,000h,000h,000h,000h	; 69c2  .....x..........
	defb 000h,000h,000h,000h,000h,001h,00eh,030h,047h,09eh,0b0h,047h,038h,000h,000h,000h	; 69d2  .......0G..G8...
	defb 000h,000h,000h,018h,070h,080h,03ch,0f0h,086h,038h,0c0h,000h,000h,000h,000h,000h	; 69e2  ....p.<..8......
	defb 000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03eh,03ch,018h,000h,000h	; 69f2  ...........><...
	defb 000h,000h,018h,03ch,07ch,0f8h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; 6a02  ...<|...........
	defb 000h,000h,000h,000h,000h,001h,002h,005h,00bh,017h,02eh,05dh,05ah,024h,018h,000h	; 6a12  ...........]Z$..
	defb 000h,010h,028h,05ch,0bah,074h,0e8h,0d0h,0a0h,040h,080h,000h,000h,000h,000h,000h	; 6a22  ..(\.t...@......
	defb 000h,000h,000h,001h,001h,001h,003h,003h,007h,007h,007h,00fh,00fh,00fh,006h,000h	; 6a32  ................
	defb 000h,080h,0c0h,0f0h,0e0h,0e0h,0e0h,0c0h,0c0h,080h,080h,080h,000h,000h,000h,000h	; 6a42  ................
	defb 000h,001h,001h,002h,002h,002h,004h,005h,009h,00bh,00bh,012h,016h,014h,009h,006h	; 6a52  ................
	defb 000h,000h,040h,048h,0d8h,0d0h,090h,0a0h,020h,040h,040h,040h,080h,080h,000h,000h	; 6a62  ..@H.... @@@....

; ----------------------------------------------------------------------
; DATOS giro_arriba_derecha: Entre arriba y la derecha
;   0x6a72..0x6b32  (192 bytes)
DATA_giro_arriba_derecha:
	defb 000h,000h,000h,000h,001h,001h,001h,003h,003h,007h,007h,007h,00fh,003h,001h,000h	; 6a72  ................
	defb 000h,060h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0c0h,0c0h,080h,080h,080h,000h,000h,000h	; 6a82  .`..............
	defb 000h,000h,001h,001h,002h,002h,002h,004h,005h,009h,00bh,01bh,012h,002h,000h,000h	; 6a92  ................
	defb 060h,090h,028h,068h,048h,0d0h,0d0h,090h,0a0h,020h,040h,040h,040h,080h,080h,000h	; 6aa2  `.(hH.... @@@...
	defb 000h,000h,000h,000h,000h,000h,001h,003h,007h,00fh,01fh,03eh,03ch,018h,000h,000h	; 6ab2  ...........><...
	defb 000h,000h,018h,03ch,07ch,0f8h,0f0h,0e0h,0c0h,080h,000h,000h,000h,000h,000h,000h	; 6ac2  ...<|...........
	defb 000h,000h,000h,000h,000h,001h,002h,005h,00bh,017h,02eh,05dh,03ah,014h,008h,000h	; 6ad2  ...........]:...
	defb 000h,018h,024h,05ah,0bah,074h,0e8h,0d0h,0a0h,040h,080h,000h,000h,000h,000h,000h	; 6ae2  ..$Z.t...@......
	defb 000h,000h,000h,000h,000h,000h,003h,01fh,07fh,03fh,01eh,010h,000h,000h,000h,000h	; 6af2  .........?......
	defb 000h,000h,000h,000h,01ch,0feh,0feh,0fch,0f0h,080h,000h,000h,000h,000h,000h,000h	; 6b02  ................
	defb 000h,000h,000h,000h,000h,003h,01ch,061h,00fh,03ch,001h,00eh,018h,000h,000h,000h	; 6b12  .......a.<......
	defb 000h,000h,000h,01ch,0e2h,00dh,079h,0e2h,00ch,070h,080h,000h,000h,000h,000h,000h	; 6b22  ......y..p......

; ----------------------------------------------------------------------
; DATOS giro_izquierda_arriba: Entre la izquierda y arriba
;   0x6b32..0x6bf2  (192 bytes)
DATA_giro_izquierda_arriba:
	defb 000h,000h,000h,000h,038h,07fh,07fh,03fh,00fh,001h,000h,000h,000h,000h,000h,000h	; 6b32  ....8..?........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0f8h,0feh,0fch,078h,008h,000h,000h,000h,000h	; 6b42  ..........x.....
	defb 000h,000h,000h,038h,047h,0b0h,09eh,047h,030h,00eh,001h,000h,000h,000h,000h,000h	; 6b52  ...8G..G0.......
	defb 000h,000h,000h,000h,000h,0c0h,038h,086h,0f0h,03ch,080h,070h,018h,000h,000h,000h	; 6b62  ......8..<.p....
	defb 000h,000h,018h,03ch,03eh,01fh,00fh,007h,003h,001h,000h,000h,000h,000h,000h,000h	; 6b72  ...<>...........
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0f0h,0f8h,07ch,03ch,018h,000h,000h	; 6b82  ...........|<...
	defb 000h,018h,024h,05ah,05dh,02eh,017h,00bh,005h,002h,001h,000h,000h,000h,000h,000h	; 6b92  ..$Z]...........
	defb 000h,000h,000h,000h,000h,080h,040h,0a0h,0d0h,0e8h,074h,0bah,05ch,028h,010h,000h	; 6ba2  ......@...t.\(..
	defb 000h,006h,00fh,00fh,00fh,007h,007h,007h,003h,003h,001h,001h,001h,000h,000h,000h	; 6bb2  ................
	defb 000h,000h,000h,000h,080h,080h,080h,0c0h,0c0h,0e0h,0e0h,0e0h,0f0h,0c0h,080h,000h	; 6bc2  ................
	defb 006h,009h,014h,016h,012h,00bh,00bh,009h,005h,004h,002h,002h,002h,001h,001h,000h	; 6bd2  ................
	defb 000h,000h,080h,080h,040h,040h,040h,020h,0a0h,090h,0d0h,0d8h,048h,040h,000h,000h	; 6be2  ....@@@ ....H@..

; ----------------------------------------------------------------------
; DATOS dibujo_marca: La esquina y el lado de la marca de elegir gato
;   0x6bf2..0x6c32  (64 bytes)
DATA_dibujo_marca:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 6bf2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c02  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 6c12  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 6c22  ................

; ----------------------------------------------------------------------
; DATOS sitios_marca: Donde va cada uno de sus 16 sprites
;   0x6c32..0x6c52  (32 bytes)
DATA_sitios_marca:
	defb 008h,010h	; 6c32
	defb 008h,020h	; 6c34
	defb 008h,030h	; 6c36
	defb 008h,040h	; 6c38
	defb 008h,050h	; 6c3a
	defb 038h,010h	; 6c3c
	defb 038h,020h	; 6c3e
	defb 038h,030h	; 6c40
	defb 038h,040h	; 6c42
	defb 038h,050h	; 6c44
	defb 010h,009h	; 6c46
	defb 020h,009h	; 6c48
	defb 030h,009h	; 6c4a
	defb 010h,058h	; 6c4c
	defb 020h,058h	; 6c4e
	defb 030h,058h	; 6c50

; ----------------------------------------------------------------------
; DATOS casillas_brazos: Las dos casillas de cada brazo quieto: derecha,
;   abajo, izquierda y arriba
;   0x6c52..0x6c5a  (8 bytes)
DATA_casillas_brazos:
	defb 006h,007h	; 6c52
	defb 003h,004h	; 6c54
	defb 006h,005h	; 6c56
	defb 003h,002h	; 6c58

; ----------------------------------------------------------------------
; DATOS titulo_partida: La fila de arriba: "*NYAN PUZZLE  ROUND 00  )00"
;   0x6c5a..0x6c7a  (32 bytes)
DATA_titulo_partida:
	defb 020h,020h,02ah,04eh,059h,041h,04eh,020h,050h,055h,05ah,05ah,04ch,045h,01dh,020h,020h,052h,04fh,055h,04eh,044h,020h,030h,030h,020h,020h,029h,030h,030h,020h,020h	; 6c5a    *NYAN PUZZLE.  ROUND 00  )00  

; ----------------------------------------------------------------------
; DATOS tablas_musica: Donde esta cada tabla: sonidos, envolventes, vibratos,
;   tambores e instrumentos
;   0x6c7a..0x6c8e  (20 bytes)
DATA_tablas_musica:
	defw 06e06h,06e97h,06e30h,00000h,06d76h	; 6c7a
	defw 06dbeh,00000h,00000h,06cb6h,06c8eh	; 6c84

; ----------------------------------------------------------------------
; DATOS instrumentos: Los instrumentos de FM: registros de los operadores
;   0x6c8e..0x6d76  (232 bytes)
DATA_instrumentos:
	defb 016h,020h,017h,050h,018h,0c0h,026h,005h	; 6c8e  . .P..&.
	defb 027h,005h,028h,001h,0a6h,080h,0a7h,060h	; 6c96  '.(....`
	defb 0a8h,013h,0b6h,000h,0b7h,000h,0b8h,010h	; 6c9e  ........
	defb 002h,03fh,0f8h,046h,00eh,03fh,0f8h,046h	; 6ca6  .?.F.?.F
	defb 00fh,03fh,0f8h,047h,008h,03fh,0f8h,046h	; 6cae  .?.G.?.F
	defb 000h,03fh,0f8h,046h,000h,03fh,0f8h,045h	; 6cb6  .?.F.?.E
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h	; 6cbe  a!.G.Q$.
	defb 003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 6cc6  .A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h	; 6cce  ..d.....
	defb 071h,071h,024h,005h,05ch,043h,018h,026h	; 6cd6  qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h	; 6cde  "!...c..
	defb 031h,033h,008h,002h,07ah,052h,03fh,01ah	; 6ce6  13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h	; 6cee  a!..sr..
	defb 023h,021h,065h,047h,0fah,061h,008h,006h	; 6cf6  #!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h	; 6cfe  aa.Fer..
	defb 061h,061h,04ch,007h,0e5h,094h,030h,016h	; 6d06  aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h	; 6d0e  ..HA....
	defb 0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 6d16  ..&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h	; 6d1e  QPJ....3
	defb 011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 6d26  .......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h	; 6d2e  aE....\.
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 6d36  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 6d3e  ........
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 6d46  ........
	defb 020h,030h,00ch,045h,0d6h,0f0h,0fdh,008h	; 6d4e   0.E....
	defb 027h,022h,01fh,006h,0ffh,030h,000h,005h	; 6d56  '"...0..
	defb 021h,021h,014h,007h,093h,079h,02fh,01fh	; 6d5e  !!...y/.
	defb 023h,021h,013h,006h,0f1h,0f0h,020h,00fh	; 6d66  #!.... .
	defb 021h,021h,015h,007h,0d3h,082h,030h,069h	; 6d6e  !!....0i

; ----------------------------------------------------------------------
; DATOS tambores_psg: Los ocho tambores del PSG
;   0x6d76..0x6dbe  (72 bytes)
DATA_tambores_psg:
	defb 000h,002h,000h,044h,019h,000h,000h,000h,000h	; 6d76  ...D.....
	defb 00eh,000h,04fh,000h,000h,000h,000h,000h,003h	; 6d7f  ..O......
	defb 000h,044h,046h,000h,000h,000h,000h,004h,000h	; 6d88  .DF......
	defb 04fh,049h,000h,000h,000h,000h,00eh,000h,044h	; 6d91  OI......D
	defb 000h,000h,000h,000h,000h,013h,001h,040h,010h	; 6d9a  .......@.
	defb 000h,000h,000h,000h,00bh,000h,040h,000h,000h	; 6da3  ......@..
	defb 000h,000h,000h,00bh,000h,040h,025h,000h,000h	; 6dac  .....@%..
	defb 000h,000h,015h,000h,040h,025h,000h,000h,000h	; 6db5  ....@%...

; ----------------------------------------------------------------------
; DATOS tambores_fm: Los ocho del FM
;   0x6dbe..0x6e06  (72 bytes)
DATA_tambores_fm:
	defb 005h,000h,000h,041h,019h,000h,000h,000h,005h	; 6dbe  ...A.....
	defb 000h,000h,040h,019h,000h,000h,000h,005h,000h	; 6dc7  ..@......
	defb 000h,042h,019h,000h,000h,000h,005h,000h,000h	; 6dd0  .B.......
	defb 043h,019h,000h,000h,000h,005h,000h,000h,044h	; 6dd9  C.......D
	defb 019h,000h,000h,000h,000h,013h,001h,040h,010h	; 6de2  .......@.
	defb 000h,000h,000h,000h,00bh,000h,040h,025h,000h	; 6deb  ......@%.
	defb 000h,000h,000h,00bh,000h,041h,025h,000h,000h	; 6df4  .....A%..
	defb 000h,000h,014h,000h,041h,025h,000h,000h,000h	; 6dfd  ....A%...

; ----------------------------------------------------------------------
; DATOS sonidos: Donde empieza cada sonido, del 0 al 21
;   0x6e06..0x6e32  (44 bytes)
DATA_sonidos:
	defw 070fdh,07114h,0729dh,0761bh,07d80h,07e6fh,07e6fh,07e6fh,07e6fh,07e6fh,07e6fh	; 6e06
	defw 07e6fh,07e6fh,07e6fh,07e6fh,07e6fh,07ebfh,07ed1h,07eedh,07f03h,07f13h,07e6fh	; 6e1c

; ----------------------------------------------------------------------
; DATOS vibratos: Donde empieza cada vibrato
;   0x6e32..0x6e3c  (10 bytes)
DATA_vibratos:
	defw 06e3ch,06e49h,06e67h,06e75h,06e45h	; 6e32

; ----------------------------------------------------------------------
; DATOS vibratos_datos: Sus pasos
;   0x6e3c..0x6e99  (93 bytes)
DATA_vibratos_datos:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,0fdh,002h,001h,000h,000h,000h,000h	; 6e3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; 6e5c  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,081h,00ch,020h,0f4h,0f8h,0fch,0feh,0feh,0feh	; 6e6c  ......... ......
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,0ffh	; 6e7c  ................
	defb 0feh,000h,000h,000h,003h,003h,000h,000h,0fdh,0fdh,000h,081h,00ah	; 6e8c  .............

; ----------------------------------------------------------------------
; DATOS envolventes: Donde empieza cada envolvente
;   0x6e99..0x6ec3  (42 bytes)
DATA_envolventes:
	defw 06ec3h,06ef1h,06efch,06f05h,06f2dh,06f3ch,06f60h	; 6e99
	defw 06f8bh,06f98h,06fd3h,06fe0h,06fe3h,0702eh,07039h	; 6ea7
	defw 07050h,070b9h,070cfh,070dch,070e4h,070ebh,070f0h	; 6eb5

; ----------------------------------------------------------------------
; DATOS envolventes_datos: El volumen, cuadro a cuadro
;   0x6ec3..0x70fd  (570 bytes)
DATA_envolventes_datos:
	defb 000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 6ec3  ................
	defb 00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah	; 6ed3  ................
	defb 00ah,009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh	; 6ee3  ................
	defb 00dh,00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h	; 6ef3  ................
	defb 000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh	; 6f03  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h	; 6f13  ................
	defb 006h,006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh	; 6f23  ................
	defb 00dh,00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh	; 6f33  ................
	defb 00dh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h	; 6f43  ................
	defb 008h,008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh	; 6f53  ................
	defb 00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah	; 6f63  ................
	defb 009h,009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h	; 6f73  ................
	defb 005h,004h,004h,003h,002h,001h,000h,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh	; 6f83  ................
	defb 00dh,00ch,00bh,00ah,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh	; 6f93  ................
	defb 00dh,00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah	; 6fa3  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,007h,007h,007h	; 6fb3  ................
	defb 007h,007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h,002h,000h,080h	; 6fc3  ................
	defb 00ah,00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h	; 6fd3  ................
	defb 000h,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh	; 6fe3  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h	; 6ff3  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,000h,009h,009h,009h,009h	; 7003  ................
	defb 009h,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,005h	; 7013  ................
	defb 004h,004h,004h,003h,003h,002h,002h,001h,001h,000h,080h,00fh,00fh,00fh,00eh,00eh	; 7023  ................
	defb 00dh,00ch,00bh,00ah,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh	; 7033  ................
	defb 00bh,00bh,00ah,00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,000h,00fh,00fh	; 7043  ................
	defb 00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh	; 7053  ................
	defb 00ah,00ah,00ah,000h,00bh,00bh,00ah,00ah,009h,009h,008h,008h,008h,007h,007h,007h	; 7063  ................
	defb 007h,007h,007h,007h,007h,006h,006h,006h,000h,009h,009h,009h,009h,009h,009h,009h	; 7073  ................
	defb 009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,000h,007h,007h,006h,006h,005h	; 7083  ................
	defb 005h,005h,004h,004h,004h,004h,004h,003h,003h,003h,003h,003h,003h,002h,002h,002h	; 7093  ................
	defb 002h,000h,005h,005h,004h,004h,003h,003h,003h,003h,003h,002h,002h,002h,002h,002h	; 70a3  ................
	defb 001h,001h,001h,001h,000h,080h,00fh,00fh,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh	; 70b3  ................
	defb 00eh,00eh,00dh,00dh,00dh,00dh,00dh,00dh,00ch,00ch,00ch,080h,00fh,00fh,00fh,00fh	; 70c3  ................
	defb 00eh,00eh,00eh,00eh,00dh,00dh,00dh,00dh,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch	; 70d3  ................
	defb 080h,00fh,00ch,00ah,008h,006h,000h,080h,00fh,00fh,00fh,00eh,080h,00fh,00ch,00ch	; 70e3  ................
	defb 00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,000h,080h	; 70f3  ..........

; ----------------------------------------------------------------------
; DATOS son_00: Sonido 0: silencio
;   0x70fd..0x7114  (23 bytes)
DATA_son_00:
	defb 001h,00dh,001h,00fh,000h,000h,000h,000h,000h,008h,071h,0a6h,0a3h,00ch,094h,0c3h	; 70fd  ..........q.....
	defb 038h,0e3h,030h,038h,030h,0e4h,082h	; 710d

; ----------------------------------------------------------------------
; DATOS son_01: Musica 1: la portada
;   0x7114..0x729d  (393 bytes)
DATA_son_01:
	defb 086h,05fh,071h,000h,001h,00ch,007h,004h,00ch,066h,000h,088h,071h,004h,000h,001h	; 7114  ._q......f..q...
	defb 001h,00ch,004h,000h,000h,066h,001h,088h,071h,00dh,000h,002h,001h,00ch,002h,000h	; 7124  .....f..q.......
	defb 00ch,066h,002h,0ddh,071h,003h,000h,003h,001h,00ch,000h,000h,000h,066h,003h,042h	; 7134  .f..q........f.B
	defb 072h,00eh,000h,004h,001h,00ch,002h,000h,000h,066h,004h,042h,072h,00bh,000h,005h	; 7144  r........f.Br...
	defb 001h,00dh,000h,000h,000h,066h,005h,06ah,072h,001h,001h,004h,000h,001h,00ch,009h	; 7154  .....f.jr.......
	defb 004h,005h,066h,000h,088h,071h,001h,001h,00ch,002h,001h,005h,066h,001h,0ddh,071h	; 7164  ..f..q......f..q
	defb 002h,001h,00ch,010h,000h,005h,066h,002h,042h,072h,003h,00eh,00bh,004h,000h,000h	; 7174  ......f.Br......
	defb 066h,001h,06ah,072h,035h,0e3h,033h,0e1h,035h,0e3h,033h,0e1h,035h,0e3h,031h,0e5h	; 7184  f.jr5.3.5.3.5.1.
	defb 035h,0e3h,033h,0e1h,035h,0e3h,033h,0e1h,035h,0e3h,031h,0e5h,036h,0e3h,000h,0e1h	; 7194  5.3.5.3.5.1.6...
	defb 038h,0e3h,000h,0e1h,036h,0e3h,000h,0e1h,035h,000h,033h,0deh,027h,036h,0e3h,035h	; 71a4  8...6...5.3.'6.5
	defb 0e1h,036h,0e3h,035h,0e1h,036h,0e3h,033h,0e5h,036h,0e3h,035h,0e1h,036h,0e3h,035h	; 71b4  .6.5.6.3.6.5.6.5
	defb 0e1h,036h,0e3h,033h,0e5h,035h,0e3h,000h,0e1h,033h,0e3h,000h,0e1h,031h,0e3h,000h	; 71c4  .6.3.5...3...1..
	defb 0e1h,035h,000h,033h,0deh,027h,080h,088h,071h,025h,0e3h,02ch,0eah,02ch,0e1h,025h	; 71d4  .5.3.'..q%.,.,.%
	defb 0e3h,02ch,0eah,02ch,0e1h,025h,0e3h,02ch,0eah,02ch,0e1h,025h,0e3h,02ch,0eah,02ch	; 71e4  .,.,.%.,.,.%.,.,
	defb 0e1h,02ah,0eah,029h,027h,029h,0e3h,02ah,0deh,009h,02ah,0e1h,022h,0e3h,022h,0e1h	; 71f4  .*.)').*..*.".".
	defb 024h,0eah,025h,024h,0e3h,02ah,0eah,02ah,0e1h,024h,0e3h,02ah,0eah,02ah,0e1h,024h	; 7204  $.%$.*.*.$.*.*.$
	defb 0e3h,02ah,0eah,02ah,0e1h,024h,0e3h,02ah,0eah,02ah,0e1h,029h,0e3h,029h,0e1h,027h	; 7214  .*.*.$.*.*.).).'
	defb 0e3h,027h,0e1h,025h,0e3h,025h,0e1h,029h,0e3h,029h,0e1h,027h,0e3h,01bh,0e1h,020h	; 7224  .'.%.%.).).'... 
	defb 0e3h,020h,0e1h,022h,0e3h,022h,0e1h,024h,0e3h,024h,0e1h,080h,0ddh,071h,019h,0eah	; 7234  . .".".$.$...q..
	defb 014h,016h,018h,019h,014h,016h,018h,01eh,01dh,01bh,019h,01bh,014h,016h,018h,01eh	; 7244  ................
	defb 01dh,016h,018h,01eh,01dh,016h,018h,020h,01eh,01dh,01bh,000h,014h,0e3h,014h,0e1h	; 7254  ....... ........
	defb 016h,0eah,018h,080h,042h,072h,0c3h,0eah,0c2h,0e3h,0c2h,0e1h,0c3h,0eah,0c2h,0e3h	; 7264  ....Br..........
	defb 0c0h,0e1h,0c3h,0eah,0c2h,0e3h,0c2h,0e1h,0c3h,0eah,0c2h,0e3h,0c2h,0e1h,0c3h,0eah	; 7274  ................
	defb 0c2h,0e3h,0c0h,0e1h,0c3h,0eah,0c2h,0e3h,0c2h,0e1h,0c3h,0eah,0c2h,0e3h,0c2h,0e1h	; 7284  ................
	defb 0c3h,0eah,0c0h,0e3h,0c0h,0e1h,080h,06ah,072h	; 7294  .......jr

; ----------------------------------------------------------------------
; DATOS son_02: Musica 2: la partida
;   0x729d..0x761b  (894 bytes)
DATA_son_02:
	defb 086h,0e8h,072h,000h,001h,00dh,000h,002h,00ch,066h,000h,013h,073h,00ch,000h,001h	; 729d  ..r......f..s...
	defb 001h,00ch,004h,000h,000h,066h,001h,013h,073h,00dh,000h,002h,001h,00dh,007h,000h	; 72ad  .....f..s.......
	defb 00ch,066h,002h,0fch,073h,00ch,000h,003h,001h,00ch,000h,000h,000h,066h,003h,0e3h	; 72bd  .f..s........f..
	defb 074h,00eh,000h,004h,001h,00ch,002h,000h,000h,066h,004h,0e3h,074h,00bh,000h,005h	; 72cd  t........f..t...
	defb 001h,00dh,000h,000h,000h,066h,005h,048h,075h,001h,001h,004h,000h,001h,00ch,009h	; 72dd  .....f.Hu.......
	defb 001h,005h,066h,000h,013h,073h,001h,001h,009h,009h,001h,005h,066h,001h,011h,073h	; 72ed  ..f..s......f..s
	defb 002h,001h,00ch,010h,000h,005h,066h,002h,0e3h,074h,003h,00eh,00bh,004h,000h,000h	; 72fd  ......f..t......
	defb 066h,001h,048h,075h,000h,0e3h,031h,0e3h,029h,0e1h,030h,0e3h,029h,0e1h,02eh,0e3h	; 730d  f.Hu..1.).0.)...
	defb 029h,0e1h,02ch,0e3h,029h,0e1h,02ah,0e3h,02ah,0e1h,000h,0e3h,02ch,0deh,015h,000h	; 731d  ).,.).*.*...,...
	defb 0e3h,029h,000h,0e1h,029h,029h,000h,0e3h,027h,0e1h,000h,0e3h,029h,0e1h,000h,0e3h	; 732d  .)..))..'...)...
	defb 029h,0e1h,000h,025h,000h,0e5h,000h,0e3h,000h,02ah,000h,0e1h,02ah,02ah,000h,0e3h	; 733d  )..%.....*..**..
	defb 029h,0e1h,000h,0e3h,02ah,000h,0e1h,000h,0e3h,02ch,000h,0e5h,000h,0e1h,000h,0e3h	; 734d  )...*....,......
	defb 029h,000h,0e1h,029h,029h,000h,0e3h,027h,0e1h,000h,0e3h,029h,0e1h,000h,0e3h,029h	; 735d  )..))..'...)...)
	defb 0e1h,000h,025h,000h,0e5h,000h,0e3h,02ah,0e1h,000h,0e3h,029h,0e1h,000h,0e3h,027h	; 736d  ..%....*...)...'
	defb 0e1h,000h,0e3h,029h,0e1h,000h,0e3h,0a7h,000h,0a3h,00ah,000h,038h,0e1h,000h,0e3h	; 737d  ...)........8...
	defb 038h,0e1h,038h,0e3h,000h,0e5h,0a7h,000h,0a3h,004h,000h,0e3h,035h,000h,0e1h,035h	; 738d  8.8.........5..5
	defb 035h,000h,0e3h,033h,0e1h,000h,0e3h,035h,0e1h,000h,033h,000h,0e3h,031h,0e1h,000h	; 739d  5..3...5..3..1..
	defb 0e5h,000h,0e3h,036h,000h,0e1h,035h,0e3h,000h,0e1h,033h,0e3h,000h,0e1h,031h,0e3h	; 73ad  ...6..5...3...1.
	defb 000h,0e1h,030h,000h,0e3h,031h,0e1h,000h,033h,000h,0e5h,000h,0e3h,000h,035h,000h	; 73bd  ..0..1..3.....5.
	defb 0e1h,035h,035h,000h,0e3h,033h,0e1h,000h,0e3h,035h,0e1h,000h,033h,000h,0e3h,031h	; 73cd  .55..3...5..3..1
	defb 0e1h,000h,0e5h,000h,0e3h,030h,031h,0e1h,033h,0eah,033h,0e3h,035h,0e1h,036h,0eah	; 73dd  .....01.3.3.5.6.
	defb 000h,0e1h,038h,0e3h,03ah,03ch,0deh,015h,0a7h,000h,0a3h,00ch,080h,02ch,073h,035h	; 73ed  ..8.:<.......,s5
	defb 0e3h,000h,0e1h,033h,0e3h,000h,0e1h,031h,0e3h,000h,0e1h,030h,0e3h,000h,0e1h,02eh	; 73fd  ...3...1...0....
	defb 0e3h,02eh,0e1h,000h,0e3h,030h,0deh,015h,000h,0e3h,000h,0e3h,029h,000h,0e1h,029h	; 740d  .....0......)..)
	defb 029h,000h,0e3h,027h,0e1h,000h,0e3h,029h,0e1h,000h,0e3h,029h,0e1h,000h,025h,000h	; 741d  )..'...)...)..%.
	defb 0e5h,000h,0e3h,000h,02ah,000h,0e1h,02ah,02ah,000h,0e3h,029h,0e1h,000h,0e3h,02ah	; 742d  ....*..**..)...*
	defb 000h,0e1h,000h,0e3h,02ch,000h,0e5h,000h,0e1h,000h,0e3h,029h,000h,0e1h,029h,029h	; 743d  ....,......)..))
	defb 000h,0e3h,027h,0e1h,000h,0e3h,029h,0e1h,000h,0e3h,029h,0e1h,000h,025h,000h,0e5h	; 744d  ..'...)...)..%..
	defb 000h,0e3h,02ah,0e1h,000h,0e3h,029h,0e1h,000h,0e3h,027h,0e1h,000h,0e3h,029h,0e1h	; 745d  ..*...)...'...).
	defb 000h,0e3h,037h,0e1h,000h,0e3h,037h,0e1h,037h,0e3h,000h,0e5h,000h,0e1h,000h,0a3h	; 746d  ..7...7.7.......
	defb 00ah,000h,0e3h,035h,000h,0e1h,035h,035h,000h,0e3h,0a3h,004h,033h,0e1h,000h,0e3h	; 747d  ...5..55....3...
	defb 035h,0e1h,000h,033h,000h,0e3h,031h,0e1h,000h,0e5h,000h,0e3h,036h,000h,0e1h,035h	; 748d  5..3..1.....6..5
	defb 0e3h,000h,0e1h,033h,0e3h,000h,0e1h,031h,0e3h,000h,0e1h,030h,000h,0e3h,031h,0e1h	; 749d  ...3...1...0..1.
	defb 000h,033h,000h,0e5h,000h,0e3h,000h,035h,000h,0e1h,035h,035h,000h,0e3h,033h,0e1h	; 74ad  .3.....5..55..3.
	defb 000h,0e3h,035h,0e1h,000h,033h,000h,0e3h,031h,0e1h,000h,0e5h,000h,0e3h,030h,031h	; 74bd  ..5..3..1.....01
	defb 0e1h,033h,0eah,033h,0e3h,035h,0e1h,036h,0eah,000h,0e1h,038h,0e3h,03ah,03ch,0deh	; 74cd  .3.3.5.6...8.:<.
	defb 015h,0a3h,00ch,080h,017h,074h,019h,0eah,018h,016h,014h,012h,0e3h,012h,0e1h,000h	; 74dd  .....t..........
	defb 0e3h,014h,0deh,015h,019h,0eah,014h,016h,018h,016h,011h,012h,014h,01bh,016h,018h	; 74ed  ................
	defb 019h,018h,014h,016h,018h,019h,014h,016h,018h,016h,011h,012h,014h,000h,0e3h,01bh	; 74fd  ................
	defb 0eah,01bh,0e1h,01bh,0eah,019h,014h,0deh,00fh,014h,0e1h,016h,0eah,018h,019h,014h	; 750d  ................
	defb 016h,018h,016h,011h,012h,014h,01bh,016h,018h,019h,018h,014h,016h,018h,019h,014h	; 751d  ................
	defb 016h,018h,016h,011h,012h,014h,000h,01bh,0e3h,000h,0eah,000h,0e1h,01bh,0e3h,000h	; 752d  ................
	defb 0e1h,000h,01bh,0e3h,019h,018h,0deh,015h,080h,0f1h,074h,000h,0edh,0c0h,0dfh,0c0h	; 753d  ..........t.....
	defb 0c0h,0deh,004h,0c0h,0e1h,000h,0e3h,0c3h,0e5h,0c0h,0e1h,000h,0c0h,0c3h,0eah,0c2h	; 754d  ................
	defb 0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h	; 755d  ................
	defb 0eah,0c2h,0e1h,000h,0c0h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h	; 756d  ................
	defb 0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c0h,0e1h,0c0h,0c0h,0c3h,0eah,0c2h	; 757d  ................
	defb 0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h	; 758d  ................
	defb 0eah,0c0h,0e1h,000h,0c0h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h	; 759d  ................
	defb 0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c0h,0c3h,0eah,0c2h	; 75ad  ................
	defb 0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h	; 75bd  ................
	defb 0eah,0c2h,0e1h,000h,0c0h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h	; 75cd  ................
	defb 0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c0h,0c3h,0eah,0c2h	; 75dd  ................
	defb 0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h,0eah,0c2h,0e1h,000h,0c2h,0c3h	; 75ed  ................
	defb 0eah,0c2h,0e1h,000h,0c2h,000h,0eah,0c0h,0e3h,000h,0eah,000h,0e1h,0c0h,0e3h,000h	; 75fd  ................
	defb 0e1h,000h,0c0h,0e3h,0c0h,0c3h,0e5h,0c0h,0e1h,000h,0c0h,080h,05ah,075h	; 760d  ............Zu

; ----------------------------------------------------------------------
; DATOS son_03: Musica 3: los nombres
;   0x761b..0x7d80  (1893 bytes)
DATA_son_03:
	defb 087h,072h,076h,000h,001h,00ch,000h,002h,000h,077h,000h,09fh,076h,00eh,000h,001h	; 761b  .rv......w..v...
	defb 001h,00bh,004h,002h,000h,077h,001h,09fh,076h,00dh,000h,002h,001h,00bh,007h,001h	; 762b  .....w..v.......
	defb 000h,077h,002h,09bh,076h,00eh,000h,003h,001h,00dh,000h,000h,00ch,077h,003h,070h	; 763b  .w..v........w.p
	defb 077h,00ch,000h,004h,001h,00ch,009h,000h,000h,077h,004h,084h,078h,00eh,000h,005h	; 764b  w........w..x...
	defb 001h,00ch,002h,000h,000h,077h,005h,084h,078h,00bh,000h,006h,001h,00dh,000h,000h	; 765b  .....w..x.......
	defb 000h,077h,006h,000h,07ah,001h,001h,004h,000h,001h,00ch,009h,000h,003h,077h,000h	; 766b  .w..z.........w.
	defb 09fh,076h,001h,001h,00ah,009h,000h,003h,077h,001h,070h,077h,002h,001h,00dh,004h	; 767b  .v......w.pw....
	defb 000h,003h,077h,002h,084h,078h,003h,00eh,00bh,004h,000h,000h,077h,001h,0c0h,07bh	; 768b  ..w..x......w..{
	defb 000h,0e2h,097h,004h,038h,0e0h,03ah,038h,03ah,038h,03ah,038h,03ah,038h,03ah,038h	; 769b  ....8.:8:8:8:8:8
	defb 03ah,038h,03ah,038h,03ah,038h,03ah,038h,03ah,038h,03ah,038h,03ah,038h,0e3h,000h	; 76ab  :8:8:8:8:8:8:8..
	defb 038h,0edh,03dh,0e2h,03ch,03ah,038h,036h,035h,033h,031h,030h,02eh,02ch,02ah,029h	; 76bb  8.=.<:865310.,*)
	defb 027h,025h,024h,022h,020h,01eh,01dh,01bh,019h,018h,016h,08dh,010h,003h,033h,0ebh	; 76cb  '%$" .........3.
	defb 031h,0e3h,031h,0deh,01eh,02eh,0e3h,030h,031h,033h,035h,0e5h,036h,0e3h,035h,0ebh	; 76db  1.1....0135.6.5.
	defb 033h,035h,0e5h,033h,0e9h,033h,0ebh,031h,0e3h,031h,0deh,01eh,02eh,0e3h,030h,031h	; 76eb  35.3.3.1.1....01
	defb 033h,035h,0e5h,036h,0e3h,033h,0deh,060h,000h,0e3h,038h,000h,038h,038h,0e4h,036h	; 76fb  35.6.3.`..8.88.6
	defb 035h,036h,0ebh,035h,0e3h,035h,0e7h,000h,0e3h,036h,000h,036h,036h,0e4h,035h,033h	; 770b  56.5.5...6.66.53
	defb 035h,0ebh,033h,0e3h,033h,0e7h,000h,0e3h,038h,000h,038h,038h,0e4h,036h,035h,036h	; 771b  5.3.3...8.88.656
	defb 0ebh,035h,0e3h,035h,0e7h,03ah,038h,0e5h,036h,038h,0e9h,036h,0e7h,035h,0e5h,036h	; 772b  .5.5.:8.68.6.5.6
	defb 038h,0e3h,036h,0e5h,035h,0e7h,000h,0e3h,000h,033h,033h,033h,033h,0e4h,035h,036h	; 773b  8.6.5....3333.56
	defb 035h,0ebh,033h,0e3h,033h,0e7h,035h,0ebh,035h,0e3h,038h,0e5h,031h,033h,035h,036h	; 774b  5.3.3.5.5.8.1356
	defb 03ah,000h,0e3h,033h,033h,033h,033h,035h,0e5h,033h,0e3h,031h,0e5h,000h,03dh,000h	; 775b  :..33335.3.1..=.
	defb 081h,010h,0d9h,076h,082h,037h,0e0h,039h,037h,039h,037h,039h,037h,039h,037h,039h	; 776b  ...v.7.979797979
	defb 037h,039h,037h,039h,037h,039h,037h,039h,037h,039h,037h,039h,037h,039h,037h,0e3h	; 777b  797979797979797.
	defb 000h,037h,0edh,08ah,0ffh,083h,001h,000h,0e2h,03dh,03ch,03ah,038h,036h,035h,033h	; 778b  .7.......=<:8653
	defb 031h,030h,02eh,02ch,02ah,029h,027h,025h,024h,022h,020h,01eh,01dh,01bh,019h,018h	; 779b  10.,*)'%$" .....
	defb 08ah,001h,083h,000h,08dh,010h,003h,027h,0deh,01eh,025h,0e5h,024h,0e3h,025h,022h	; 77ab  .......'..%.$.%"
	defb 024h,025h,027h,029h,0e5h,02ah,0e3h,029h,0ebh,02ah,029h,0e5h,027h,0e3h,020h,022h	; 77bb  $%').*.).*).'. "
	defb 024h,025h,027h,029h,02ah,027h,0deh,01eh,025h,0e5h,024h,0e3h,025h,02ch,02ah,029h	; 77cb  $%')*'..%.$.%,*)
	defb 02ah,029h,027h,025h,027h,0deh,01eh,029h,0e5h,02ah,0e3h,027h,0e7h,038h,0e0h,03ah	; 77db  *)'%'..).*.'.8.:
	defb 08ah,0ffh,03ch,038h,08ah,0ffh,03ah,03ch,08ah,0ffh,038h,03ah,08ah,0ffh,03ch,038h	; 77eb  ..<8..:<..8:..<8
	defb 08ah,0ffh,03ah,03ch,08ah,005h,000h,0e3h,035h,000h,035h,035h,0e4h,033h,031h,033h	; 77fb  ..:<....5.55.313
	defb 0ebh,031h,0e3h,031h,0e7h,000h,0e3h,025h,027h,029h,02ah,0e4h,029h,027h,029h,0ebh	; 780b  .1.1...%')*.)').
	defb 027h,0e3h,027h,0e7h,000h,0e3h,035h,000h,035h,035h,0e4h,033h,031h,033h,0ebh,031h	; 781b  '.'...5.55.313.1
	defb 0e3h,031h,0e7h,036h,035h,0e5h,033h,02ch,0e1h,02eh,030h,031h,02eh,030h,031h,033h	; 782b  .1.65.3,..01.013
	defb 030h,031h,033h,035h,031h,033h,035h,036h,08ch,033h,0e7h,031h,0e5h,033h,035h,0e3h	; 783b  01351356.3.1.35.
	defb 033h,0e5h,031h,025h,0e3h,027h,029h,02ah,0e7h,027h,029h,0ebh,027h,0deh,01eh,029h	; 784b  3.1%.')*.').'..)
	defb 0e5h,02ch,031h,02ch,027h,0e1h,029h,02ah,000h,029h,02ah,02ch,000h,02ah,02ch,02eh	; 785b  .,1,'.)*.)*,.*,.
	defb 000h,02ch,02eh,030h,000h,000h,0e9h,000h,0e3h,033h,031h,030h,03ah,0e0h,03bh,03ch	; 786b  .,.0.....310:.;<
	defb 0deh,008h,000h,0e5h,081h,010h,0b2h,077h,082h,019h,0eah,020h,0e1h,020h,0e3h,014h	; 787b  .......w... . ..
	defb 019h,0eah,020h,0e1h,020h,0e3h,014h,019h,0eah,020h,0e1h,020h,0e3h,014h,019h,0eah	; 788b  .. . .... . ....
	defb 020h,0e1h,020h,0e3h,014h,019h,0eah,020h,0e1h,020h,0e3h,014h,019h,0eah,020h,0e1h	; 789b   . .... . .... .
	defb 020h,0e3h,014h,019h,0e1h,019h,020h,014h,020h,01eh,019h,020h,019h,019h,022h,019h	; 78ab   ..... . .. ..".
	defb 01eh,020h,019h,019h,08dh,010h,003h,019h,0eah,020h,0e1h,020h,0e3h,014h,019h,0eah	; 78bb  . ....... . ....
	defb 020h,0e1h,020h,0e3h,014h,016h,0eah,01dh,0e1h,01dh,0e3h,011h,016h,0eah,01dh,0e1h	; 78cb   . .............
	defb 01dh,0e3h,011h,01bh,0eah,01bh,0e1h,022h,0e3h,016h,01bh,0eah,01bh,0e1h,022h,0e3h	; 78db  ......."......".
	defb 016h,018h,0eah,018h,0e1h,020h,0e3h,014h,020h,01eh,01dh,01bh,019h,0eah,020h,0e1h	; 78eb  ..... .. ..... .
	defb 020h,0e3h,014h,019h,0eah,020h,0e1h,020h,0e3h,014h,016h,0eah,01dh,0e1h,01dh,0e3h	; 78fb   .... . ........
	defb 011h,016h,0eah,01dh,0e1h,01dh,0e3h,011h,01bh,0eah,01bh,0e1h,022h,0e3h,016h,01bh	; 790b  ............"...
	defb 0eah,01bh,0e1h,022h,0e3h,016h,018h,0eah,018h,0e1h,020h,0e3h,014h,020h,01eh,01dh	; 791b  ..."...... .. ..
	defb 01bh,019h,0eah,020h,0e1h,020h,0e3h,014h,019h,0eah,020h,0e1h,020h,0e3h,014h,016h	; 792b  ... . .... . ...
	defb 0eah,01dh,0e1h,01dh,0e3h,011h,016h,0eah,01dh,0e1h,01dh,0e3h,011h,01bh,0eah,01bh	; 793b  ................
	defb 0e1h,022h,0e3h,016h,01bh,0eah,01bh,0e1h,022h,0e3h,016h,018h,0eah,018h,0e1h,020h	; 794b  ."......"...... 
	defb 0e3h,014h,020h,01eh,01dh,01bh,019h,0eah,020h,0e1h,020h,0e3h,014h,019h,0eah,020h	; 795b  .. ..... . .... 
	defb 0e1h,020h,0e3h,014h,016h,0eah,01dh,0e1h,01dh,0e3h,011h,016h,0eah,01dh,0e1h,01dh	; 796b  . ..............
	defb 0e3h,011h,01bh,0eah,01bh,0e1h,022h,0e3h,016h,01bh,0eah,01bh,0e1h,022h,0e3h,016h	; 797b  ......"......"..
	defb 018h,0eah,018h,0e1h,020h,0e3h,014h,020h,01eh,01dh,01bh,01dh,0eah,01dh,0e1h,020h	; 798b  .... .. ....... 
	defb 0e3h,014h,01dh,0eah,01dh,0e1h,020h,0e3h,014h,019h,0eah,019h,0e1h,01dh,0e3h,011h	; 799b  ...... .........
	defb 019h,0eah,019h,0e1h,01dh,0e3h,011h,01bh,0eah,01bh,0e1h,01eh,0e3h,016h,01bh,0eah	; 79ab  ................
	defb 01bh,0e1h,01eh,0e3h,016h,018h,0eah,018h,0e1h,01bh,0e3h,014h,018h,0eah,018h,0e1h	; 79bb  ................
	defb 01bh,0e3h,014h,01dh,0eah,01dh,0e1h,020h,0e3h,014h,01dh,0eah,01dh,0e1h,020h,0e3h	; 79cb  ....... ...... .
	defb 014h,01bh,0eah,01bh,0e1h,01eh,0e3h,014h,01bh,0eah,01bh,0e1h,01eh,0e3h,014h,020h	; 79db  ............... 
	defb 0e9h,019h,0e1h,019h,020h,014h,020h,01eh,019h,020h,019h,019h,022h,019h,019h,0e5h	; 79eb  .... . .. .."...
	defb 081h,010h,0c2h,078h,082h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h	; 79fb  ...x............
	defb 0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h	; 7a0b  ................
	defb 0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h	; 7a1b  ................
	defb 0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c0h,0c0h,0e1h	; 7a2b  ................
	defb 0c0h,0c1h,0c1h,0c0h,0e3h,08dh,010h,003h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7a3b  ................
	defb 0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7a4b  ................
	defb 0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7a5b  ................
	defb 0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7a6b  ................
	defb 0c1h,0eah,0c2h,0e1h,0c0h,0c0h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7a7b  ................
	defb 0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7a8b  ................
	defb 0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7a9b  ................
	defb 0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h,0c1h,0eah,0c2h,0e1h,0c2h,0c2h,0c0h,0e3h	; 7aab  ................
	defb 0c0h,0c0h,0e1h,0c0h,0c1h,0c1h,0c0h,0e3h,0c2h,0e1h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h	; 7abb  ................
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h	; 7acb  ................
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c0h,0c0h,0e3h,0c2h,0e1h,0c2h,0c2h,0c2h,0c0h,0c2h	; 7adb  ................
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h	; 7aeb  ................
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c0h,0c0h,0e3h,0c2h,0e1h,0c2h,0c2h,0c2h,0c0h	; 7afb  ................
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h	; 7b0b  ................
	defb 0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c0h,0c0h,0e3h,0c2h,0e1h,0c2h,0c2h,0c2h	; 7b1b  ................
	defb 0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; 7b2b  ................
	defb 0c0h,0c2h,0c0h,0e3h,0c0h,0c0h,0e1h,0c0h,0c1h,0c1h,0c0h,0e3h,0c2h,0e1h,0c2h,0c2h	; 7b3b  ................
	defb 0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; 7b4b  ................
	defb 0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; 7b5b  ................
	defb 0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; 7b6b  ................
	defb 0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; 7b7b  ................
	defb 0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c2h,0c2h,0c2h	; 7b8b  ................
	defb 0c2h,0c0h,0c2h,0c0h,0e3h,0c0h,0c0h,0e1h,0c0h,0c1h,0c1h,0c0h,0e3h,0c0h,0e5h,000h	; 7b9b  ................
	defb 0edh,0c2h,0e1h,0c2h,0c2h,0c2h,0c0h,0c2h,0c2h,0c2h,0c1h,0c0h,0c0h,0c0h,0c0h,0e5h	; 7bab  ................
	defb 081h,010h,043h,07ah,082h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h	; 7bbb  ..Cz............
	defb 0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h	; 7bcb  ................
	defb 0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h	; 7bdb  ................
	defb 0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c0h,0c0h,0e1h	; 7beb  ................
	defb 0c0h,0c1h,0c1h,0c0h,0e3h,08dh,010h,003h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7bfb  ................
	defb 0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7c0b  ................
	defb 0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7c1b  ................
	defb 0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7c2b  ................
	defb 0c1h,0eah,000h,0e1h,0c0h,0c0h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7c3b  ................
	defb 0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7c4b  ................
	defb 0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7c5b  ................
	defb 0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h,0c1h,0eah,000h,0e1h,000h,000h,0c0h,0e3h	; 7c6b  ................
	defb 0c0h,0c0h,0e1h,0c0h,0c1h,0c1h,0c0h,0e3h,000h,0e1h,000h,000h,000h,0c0h,000h,000h	; 7c7b  ................
	defb 000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h	; 7c8b  ................
	defb 000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0e3h,000h,0e1h,000h,000h,000h,0c0h,000h	; 7c9b  ................
	defb 000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h	; 7cab  ................
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0e3h,000h,0e1h,000h,000h,000h,0c0h	; 7cbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h	; 7ccb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0e3h,000h,0e1h,000h,000h,000h	; 7cdb  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 7ceb  ................
	defb 0c0h,000h,0c0h,0e3h,0c0h,0c0h,0e1h,0c0h,0c1h,0c1h,0c0h,0e3h,000h,0e1h,000h,000h	; 7cfb  ................
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h	; 7d0b  ................
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h	; 7d1b  ................
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h	; 7d2b  ................
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h	; 7d3b  ................
	defb 000h,0c0h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h	; 7d4b  ................
	defb 000h,0c0h,000h,0c0h,0e3h,0c0h,0c0h,0e1h,0c0h,0c1h,0c1h,0c0h,0e3h,0c0h,0e5h,000h	; 7d5b  ................
	defb 0edh,000h,0e1h,000h,000h,000h,0c0h,000h,000h,000h,0c1h,0c0h,0c0h,0c0h,0c0h,0e5h	; 7d6b  ................
	defb 081h,010h,003h,07ch,082h	; 7d7b

; ----------------------------------------------------------------------
; DATOS son_04: Musica 4: ronda acabada
;   0x7d80..0x7e6f  (239 bytes)
DATA_son_04:
	defb 086h,0cbh,07dh,000h,001h,00dh,000h,002h,018h,077h,000h,0eah,07dh,00bh,000h,001h	; 7d80  ..}......w..}...
	defb 001h,00ch,000h,001h,018h,077h,001h,0eah,07dh,00ch,000h,002h,001h,00dh,009h,000h	; 7d90  .....w..}.......
	defb 018h,077h,002h,0ffh,07dh,00bh,000h,003h,001h,00dh,009h,000h,000h,077h,003h,046h	; 7da0  .w..}........w.F
	defb 07eh,00eh,000h,004h,001h,00dh,002h,000h,000h,077h,004h,046h,07eh,00bh,000h,005h	; 7db0  ~........w.F~...
	defb 001h,00dh,000h,000h,018h,077h,005h,05ah,07eh,00ah,000h,003h,000h,001h,00ch,002h	; 7dc0  .....w.Z~.......
	defb 000h,018h,077h,000h,0eah,07dh,001h,001h,00ch,002h,000h,018h,077h,001h,0ffh,07dh	; 7dd0  ..w..}......w..}
	defb 002h,001h,00ch,002h,000h,018h,077h,002h,046h,07eh,028h,0e1h,000h,026h,000h,01fh	; 7de0  ......w.F~(..&..
	defb 0e3h,000h,02bh,000h,02ah,000h,02ah,000h,02bh,000h,026h,000h,02bh,000h,082h,000h	; 7df0  ..+.*.*.+.&.+...
	defb 0e3h,000h,000h,0e5h,023h,0e3h,000h,024h,000h,024h,000h,023h,000h,017h,000h,01fh	; 7e00  ....#..$.$.#....
	defb 0e0h,026h,02bh,000h,0e1h,08ah,0ffh,01fh,0e0h,026h,0a3h,00ch,02bh,000h,0e1h,08ah	; 7e10  .&+......&..+...
	defb 0ffh,01fh,0e0h,026h,02bh,000h,0e1h,08ah,0ffh,01fh,0e0h,026h,02bh,000h,0e1h,08ah	; 7e20  ...&+......&+...
	defb 0ffh,01fh,0e0h,026h,02bh,000h,0e1h,08ah,0ffh,01fh,0e0h,026h,02bh,000h,0e1h,08ah	; 7e30  ...&+......&+...
	defb 0ffh,01fh,0e0h,026h,02bh,082h,01ch,0e1h,000h,01ah,000h,013h,0e3h,000h,01fh,000h	; 7e40  ...&+...........
	defb 012h,000h,01eh,000h,01fh,000h,01ah,000h,013h,082h,028h,0e1h,000h,026h,000h,01fh	; 7e50  ..........(..&..
	defb 0e3h,000h,02bh,000h,02ah,000h,02ah,000h,02bh,000h,026h,000h,02bh,000h,082h	; 7e60  ..+.*.*.+.&.+..

; ----------------------------------------------------------------------
; DATOS son_21: Ruido 21: ya no quedan ovillos. Los numeros 5 a 15, que nadie
;   pide, apuntan aqui
;   0x7e6f..0x7ebf  (80 bytes)
DATA_son_21:
	defb 084h,08eh,07eh,008h,000h,009h,000h,008h,061h,00eh,000h,000h,000h,080h,004h,0a7h	; 7e6f  ..~.....a.......
	defb 07eh,00bh,000h,009h,041h,00ch,000h,000h,000h,080h,005h,0b3h,07eh,00bh,000h,004h	; 7e7f  ~...A.......~...
	defb 008h,000h,009h,000h,008h,061h,00dh,004h,000h,0f4h,080h,000h,0a7h,07eh,009h,041h	; 7e8f  .....a.......~.A
	defb 00dh,009h,000h,0f4h,080h,002h,0b3h,07eh,038h,0e4h,038h,0e2h,03ch,03ah,038h,03ch	; 7e9f  .......~8.8.<:8<
	defb 041h,03fh,0e6h,082h,035h,0e4h,035h,0e2h,035h,036h,036h,038h,038h,03ch,0e6h,082h	; 7eaf  A?..5.5.56688<..

; ----------------------------------------------------------------------
; DATOS son_16: Ruido 16: saltar
;   0x7ebf..0x7ed1  (18 bytes)
DATA_son_16:
	defb 001h,008h,001h,00ch,000h,000h,000h,000h,001h,0cah,07eh,094h,083h,03dh,0e3h,03dh	; 7ebf  ..........~..=.=
	defb 0e5h,082h	; 7ecf

; ----------------------------------------------------------------------
; DATOS son_17: Ruido 17: coger un ovillo
;   0x7ed1..0x7eed  (28 bytes)
DATA_son_17:
	defb 001h,008h,003h,00eh,000h,000h,000h,000h,001h,0dch,07eh,08fh,00dh,093h,088h,039h	; 7ed1  ..........~....9
	defb 094h,083h,03dh,0e0h,08fh,009h,089h,003h,095h,0e1h,07eh,082h	; 7ee1  ..=.......~.

; ----------------------------------------------------------------------
; DATOS son_18: Ruido 18: el torno
;   0x7eed..0x7f03  (22 bytes)
DATA_son_18:
	defb 001h,008h,001h,00eh,000h,000h,000h,000h,001h,0f8h,07eh,08dh,010h,012h,00dh,0dfh	; 7eed  ..........~.....
	defb 019h,081h,010h,0fbh,07eh,082h	; 7efd

; ----------------------------------------------------------------------
; DATOS son_19: Ruido 19: la marca, y ronda acabada
;   0x7f03..0x7f13  (16 bytes)
DATA_son_19:
	defb 001h,008h,001h,00ch,000h,000h,000h,000h,001h,00eh,07fh,055h,0dfh,05eh,0e0h,082h	; 7f03  ...........U.^..

; ----------------------------------------------------------------------
; DATOS son_20: Ruido 20: la ronda nueva
;   0x7f13..0x7f2e  (27 bytes)
DATA_son_20:
	defb 001h,008h,001h,00dh,004h,000h,000h,000h,001h,01eh,07fh,093h,085h,02bh,03dh,0e0h	; 7f13  .............+=.
	defb 041h,044h,04bh,048h,044h,04dh,052h,095h,021h,07fh,082h	; 7f23  ADKHDMR.!..

; ----------------------------------------------------------------------
; DATOS ceros: Ceros hasta el final del modulo
;   0x7f2e..0x8000  (210 bytes)
DATA_ceros:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f2e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f3e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f4e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f5e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f6e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f7e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f8e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f9e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fbe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fde  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fee  ................
	defb 000h,000h	; 7ffe

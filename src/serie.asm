; ==========================================================================
; Nyanpi - el menu de los trece juegos de la serie Sum (modulo 43): en este disco nadie lo carga (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x41ba  (442 bytes)
; ======================================================================


entrada_serie:		; Prepara la pantalla y toca la musica 1 de DMSYS
	ld a,004h		;4000   ; la pantalla 4 de DMSYS
	call 00136h		;4002   ; DMSYS: el modo de pantalla
	ld hl,04568h		;4005   ; los colores
	ld de,045a8h		;4008   ; 0x45A8 los colores de ahora
	ld bc,00040h		;400b
	ldir		;400e
	ld hl,045c8h		;4010   ; 0x45C8 los colores a los que se funde
	call 00112h		;4013   ; DMSYS: los 16 colores de golpe
	ld d,0ffh		;4016   ; 0xFF: para siempre
	ld a,001h		;4018   ; la musica 1
	call 0012dh		;401a   ; DMSYS: tocar un sonido
	ld a,008h		;401d   ; sin esperas entre letras
	ld (0c028h),a		;401f   ; 0xC028 lo deprisa que sale el texto
	ld a,0ffh		;4022
	ld (0c011h),a		;4024   ; 0xC011 el color del texto
	ld hl,08000h		;4027   ; la segunda pagina
editor:		; El editor de rondas
	call vram_escribe		;402a   ; vram_escribe: La direccion de la VRAM donde se escribe
	ld hl,046bfh		;402d   ; la lamina con los 13 juegos
	call desempaqueta		;4030   ; desempaqueta: Datos comprimidos, a la VRAM
	ld hl,00000h		;4033   ; los dibujos de la mano y de las herramientas
	ld de,00000h		;4036   ; los dibujos de los sprites, en 0x7800
	ld bc,000c0h		;4039   ; 256 x 192 puntos
	call copia_bloque		;403c   ; copia_bloque: Copia un bloque de la VRAM a otra parte
	xor a			;403f
	ld (0c023h),a		;4040   ; 0xC023 el modulo que esta puesto
	ld a,0c9h		;4043   ; un `ret`: nada en cada paso del fundido
	ld (0c04bh),a		;4045   ; 0xC04B el gancho de cada paso de un fundido
	ld hl,045c8h		;4048   ; 0x45C8 los colores a los que se funde
	ld de,045a8h		;404b   ; de los de ahora a los suyos
	ld b,07fh		;404e   ; la mitad de rapido que se puede
	call 00139h		;4050   ; DMSYS: fundido de unos colores a otros
	call serie_recuadro		;4053   ; el recuadro del primero
serie_bucle:		; Espera a que se elija
	ei			;4056   ; con interrupciones
	halt			;4057   ; hasta el cuadro siguiente
	call 00118h		;4058   ; DMSYS: leer el teclado y los mandos
	call 0011bh		;405b   ; DMSYS: que la direccion se repita
	ld a,(0c024h)		;405e   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;4061   ; la barra
	jp nz,serie_mueve		;4063   ; serie_mueve: ¿Se mueve la marca?
	ld a,020h		;4066   ; la musica se va apagando
	ld bc,00980h		;4068
	call 00127h		;406b   ; DMSYS: que la musica se vaya apagando
	ld a,(0c023h)		;406e   ; 0xC023 el modulo que esta puesto
	add a,a			;4071   ; el color de cada juego
	ld e,a			;4072
	ld d,000h		;4073
	ld hl,042abh		;4075   ; que brazos tiene cada una
	add hl,de			;4078
	ld a,(hl)			;4079
	ld (045cah),a		;407a   ; 0x45CA el color 1 del juego elegido
	inc hl			;407d
	ld a,(hl)			;407e
	ld (045cbh),a		;407f   ; 0x45CB el color 1, el verde
	ld hl,045a8h		;4082   ; 0x45A8 los colores de ahora
	ld de,045c8h		;4085   ; 0x45C8 los colores a los que se funde
	ld b,0ffh		;4088   ; lo mas despacio que se puede
	call 00139h		;408a   ; DMSYS: fundido de unos colores a otros
	call 00124h		;408d   ; DMSYS: callar la musica
	call serie_cambia_disco		;4090   ; serie_cambia_disco: Mira que disco hace falta y espera a que se ponga
	ld a,(0c023h)		;4093   ; 0xC023 el modulo que esta puesto
	ld e,a			;4096
	ld d,000h		;4097
	ld hl,045e8h		;4099   ; 0x45E8 Que hacer con cada juego: del 80h en adelante, RUN
	add hl,de			;409c   ; que se hace con cada juego
	ld a,(hl)			;409d
	ld (0c023h),a		;409e   ; 0xC023 el modulo que esta puesto
	cp 080h		;40a1   ; por debajo de 80h, un disco
	jp c,serie_disco		;40a3   ; serie_disco: Un disco con su propio arranque: lee su sector y salta
	bit 6,a		;40a6   ; ¿un .COM?
	jr nz,serie_com		;40a8   ; serie_com: Un programa .COM: lo carga y lo ejecuta como si estuviera MSX-DOS
serie_basic:		; Un juego en BASIC: escribe RUN "fichero" y arranca el BASIC
	sub 080h		;40aa   ; el nombre del fichero
	add a,a			;40ac
	ld e,a			;40ad
	ld d,000h		;40ae
	ld hl,045f5h		;40b0   ; 0x45F5 Donde esta cada nombre
	add hl,de			;40b3
	ld a,(hl)			;40b4
	inc hl			;40b5
	ld h,(hl)			;40b6
	ld l,a			;40b7
	ld de,00081h		;40b8   ; a la linea de ordenes
	ld b,000h		;40bb
serie_basic_40BD:
	ld a,(hl)			;40bd   ; una letra
	or a			;40be
	jr z,serie_basic_40C7		;40bf
	ld (de),a			;40c1   ; a la linea de ordenes
	inc b			;40c2
	inc hl			;40c3
	inc de			;40c4
	jr serie_basic_40BD		;40c5
serie_basic_40C7:
	ex de,hl			;40c7
	ld (hl),00dh		;40c8   ; y un retorno
	ld a,b			;40ca
	ld (00080h),a		;40cb   ; 0x0080 la linea de ordenes: su largo
	ld a,001h		;40ce   ; como si no hubiera ROM de arranque
	ld (0fbb1h),a		;40d0   ; 0xFBB1 si esta puesta la ROM del BASIC
	jp 0014bh		;40d3   ; DMSYS: dejar el sistema y arrancar el BASIC
serie_com:		; Un programa .COM: lo carga y lo ejecuta como si estuviera MSX-DOS
	ld hl,0455bh		;40d6   ; "        COM": el principio de un FCB
	ld de,0c800h		;40d9   ; 0xC800 el FCB: la ficha del fichero
	ld bc,0000dh		;40dc
	ldir		;40df   ; la ficha del fichero
	sub 0c0h		;40e1
	add a,a			;40e3
	ld e,a			;40e4
	ld d,000h		;40e5
	ld hl,0460fh		;40e7   ; 0x460F MOUSE, MOON, SUM, CAR, SUM3, SSR, SUMSIO, HARADER, AHODEMO, SUM64, SM, DARUMA y OPEN, todos .BAS
	add hl,de			;40ea
	ld a,(hl)			;40eb
	inc hl			;40ec
	ld h,(hl)			;40ed
	ld l,a			;40ee
	ld de,0c801h		;40ef   ; 0xC801 el nombre del fichero
serie_com_40F2:
	ld a,(hl)			;40f2   ; el nombre
	or a			;40f3
	jr z,serie_com_40FB		;40f4
	ld (de),a			;40f6
	inc hl			;40f7
	inc de			;40f8
	jr serie_com_40F2		;40f9
serie_com_40FB:
	ld c,01bh		;40fb
	ld e,000h		;40fd
	call 0f37dh		;40ff   ; el BDOS: el disco
	ld c,01ah		;4102   ; BDOS 1Ah: donde leer
	ld de,08000h		;4104
	call 0f37dh		;4107   ; donde leer
	ld c,00fh		;410a   ; BDOS 0Fh: abrir un fichero
	ld de,0c800h		;410c   ; 0xC800 el FCB: la ficha del fichero
	call 0f37dh		;410f   ; abre el fichero
	ld hl,entrada_serie		;4112   ; 16 KB
	ld (0c80eh),hl		;4115   ; 0xC80E el FCB: lo que mide cada registro
	ld hl,00000h		;4118
	ld (0c80ch),hl		;411b   ; 0xC80C el FCB: por donde se va
	ld (0c821h),hl		;411e   ; 0xC821 el FCB: que registro
	ld (0c823h),hl		;4121   ; 0xC823 el FCB: que registro, lo alto
	ld c,027h		;4124
	ld de,0c800h		;4126   ; 0xC800 el FCB: la ficha del fichero
	ld hl,00001h		;4129
	call 0f37dh		;412c   ; lo lee
	call 00154h		;412f   ; DMSYS: dejar la maquina como estaba
	ld hl,com_salto		;4132
	ld de,0d000h		;4135
	ld bc,0000eh		;4138
	ldir		;413b
	ld a,0c3h		;413d   ; un `jp` en 0x0005, la entrada de MSX-DOS
	ld (00005h),a		;413f   ; 0x0005 la entrada del BDOS, como en MSX-DOS
	ld hl,0d600h		;4142
	ld (00006h),hl		;4145   ; 0x0006 hasta donde llega la memoria
	ld hl,com_bdos		;4148
	ld de,0d600h		;414b
	ld bc,00064h		;414e
	ldir		;4151
	ld a,(0c017h)		;4153   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;4156
	inc c			;4157
	ld a,(0ffe7h)		;4158   ; 0xFFE7 copia de R#8
	and 0fdh		;415b   ; sprites encendidos
	ld (0ffe7h),a		;415d   ; 0xFFE7 copia de R#8
	out (c),a		;4160
	ld a,088h		;4162   ; R#8: sprites si o no
	out (c),a		;4164
	di			;4166
	ld sp,0d600h		;4167
	jp 0d000h		;416a
com_salto:		; Se copia a 0xD000: baja el programa a 0x0100 y salta
	ld hl,08000h		;416d
	ld de,00100h		;4170
	ld bc,entrada_serie		;4173
	ldir		;4176
	jp 00100h		;4178
com_bdos:		; Se copia a 0xD600 y hace de BDOS para el programa
	push af			;417b
	ld a,c			;417c
	cp 00fh		;417d   ; de la 0Fh a la 17h, y de la 21h a la 29h, llevan un FCB
	jr c,com_bdos_418D		;417f
	cp 018h		;4181
	jr c,com_bdos_pasa_4191		;4183
	cp 021h		;4185
	jr c,com_bdos_418D		;4187
	cp 02ah		;4189
	jr c,com_bdos_pasa_4191		;418b
com_bdos_418D:
	pop af			;418d
com_bdos_pasa:		; Lo demas, al BDOS de verdad
	jp 0f37dh		;418e   ; el BDOS: el disco
com_bdos_pasa_4191:
	cp 012h		;4191
	jr z,com_bdos_418D		;4193
	pop af			;4195
com_bdos_fcb:		; Las que llevan un FCB, con el FCB copiado arriba
	push de			;4196
	push hl			;4197
	push bc			;4198
	ex de,hl			;4199
	ld de,0d63fh		;419a   ; 0xD63F el FCB, apartado
	ld bc,00025h		;419d
	ldir		;41a0
	pop bc			;41a2
	pop hl			;41a3
	ld de,0d63fh		;41a4   ; 0xD63F el FCB, apartado
	call 0f37dh		;41a7   ; el BDOS de verdad
	pop de			;41aa
	push hl			;41ab
	push de			;41ac
	push bc			;41ad
	ld hl,0d63fh		;41ae   ; 0xD63F el FCB, apartado
	ld bc,00025h		;41b1
	ldir		;41b4
	pop bc			;41b6
	pop de			;41b7
	pop hl			;41b8
	ret			;41b9

; ----------------------------------------------------------------------
; DATOS fcb_corrido: Sitio para el FCB: va detras de com_bdos
;   0x41ba..0x41df  (37 bytes)
DATA_fcb_corrido:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ca  ................
	defb 000h,000h,000h,000h,000h	; 41da

; ======================================================================
; CODIGO 0x41df..0x42ab  (204 bytes)
; ======================================================================


serie_disco:		; Un disco con su propio arranque: lee su sector y salta
	bit 6,a		;41df
	jr z,mira_f1		;41e1   ; mira_f1: Con F1 apretada, sin musica de FM
	and 03fh		;41e3   ; el numero de disco
	add a,a			;41e5   ; 32 casillas por fila
	add a,a			;41e6
	ld l,a			;41e7
	ld h,000h		;41e8   ; por 32
	add hl,hl			;41ea
	add hl,hl			;41eb
	add hl,hl			;41ec
	push hl			;41ed
	ld de,0c000h		;41ee
	ld c,01ah		;41f1   ; BDOS 1Ah: donde leer
	call 0f37dh		;41f3   ; el BDOS: el disco
	pop de			;41f6
	ld hl,00100h		;41f7
	ld c,02fh		;41fa   ; BDOS 2Fh: leer sectores
	call 0f37dh		;41fc   ; el BDOS: el disco
	call 00154h		;41ff   ; DMSYS: dejar la maquina como estaba
serie_modulo:		; Otro modulo de DMSYS
	ld hl,bdos_corrido		;4202
	ld de,0d800h		;4205
	ld bc,00011h		;4208
	ldir		;420b
	ld hl,(0f37eh)		;420d   ; 0xF37E a donde salta el BDOS
	ld (0d80fh),hl		;4210   ; donde estaba el BDOS
	ld hl,0d800h		;4213
	ld (0f37eh),hl		;4216   ; 0xF37E a donde salta el BDOS
	di			;4219   ; como hace la ROM: con acarreo
	scf			;421a
	jp 0c01eh		;421b
bdos_corrido:		; Se copia a 0xD800: suma 32 a cada sector que se pida
	push af			;421e
	ld a,c			;421f
	cp 02fh		;4220   ; ¿leer sectores?
	jr nz,bdos_corrido_422B		;4222
	push hl			;4224
	ld hl,00020h		;4225   ; 32 sectores mas alla
	add hl,de			;4228
	ex de,hl			;4229
	pop hl			;422a
bdos_corrido_422B:
	pop af			;422b
	jp 0f37dh		;422c   ; el BDOS: el disco
mira_f1:		; Con F1 apretada, sin musica de FM
	ld a,(0fcc1h)		;422f   ; 0xFCC1 EXPTBL: que ranuras estan divididas
	push af			;4232
	pop iy		;4233
	ld ix,00141h		;4235
	ld a,006h		;4239   ; la fila 6
	call 0c042h		;423b
	bit 4,a		;423e   ; el bit 4
	jp nz,00151h		;4240   ; DMSYS: volver a cargar el modulo que sigue
	xor a			;4243   ; como si no hubiera FM
	ld (0c014h),a		;4244   ; 0xC014 que chip de sonido hay
	jp 00151h		;4247   ; DMSYS: volver a cargar el modulo que sigue
serie_mueve:		; ¿Se mueve la marca?
	ld a,(0c025h)		;424a   ; 0xC025 la direccion: 1 izquierda, 3 abajo, 4 quieto, 5 arriba, 7 derecha
	cp 001h		;424d   ; ¿arriba?
	jr z,serie_atras		;424f   ; serie_atras: El juego de antes
	cp 007h		;4251   ; ¿derecha?
	jr z,serie_mueve_4260		;4253
	cp 003h		;4255   ; ¿abajo?
	jr z,serie_mueve_4260		;4257
	cp 005h		;4259
	jr z,serie_atras		;425b   ; serie_atras: El juego de antes
	jp serie_bucle		;425d   ; serie_bucle: Espera a que se elija
serie_mueve_4260:
	call serie_recuadro		;4260   ; serie_recuadro: Un recuadro alrededor del juego elegido: lo pinta o lo quita
	ld a,(0c023h)		;4263   ; 0xC023 el modulo que esta puesto
	inc a			;4266
	cp 00dh		;4267   ; trece juegos
	jr c,serie_mueve_426C		;4269
	xor a			;426b
serie_mueve_426C:
	ld (0c023h),a		;426c   ; 0xC023 el modulo que esta puesto
	call serie_color		;426f   ; serie_color: La marca, con el color del juego elegido
	call serie_recuadro		;4272   ; serie_recuadro: Un recuadro alrededor del juego elegido: lo pinta o lo quita
	jp serie_bucle		;4275   ; serie_bucle: Espera a que se elija
serie_atras:		; El juego de antes
	call serie_recuadro		;4278   ; serie_recuadro: Un recuadro alrededor del juego elegido: lo pinta o lo quita
	ld a,(0c023h)		;427b   ; 0xC023 el modulo que esta puesto
	dec a			;427e
	cp 0ffh		;427f
	jr nz,serie_atras_4285		;4281
	ld a,00ch		;4283
serie_atras_4285:
	ld (0c023h),a		;4285   ; 0xC023 el modulo que esta puesto
	call serie_color		;4288   ; serie_color: La marca, con el color del juego elegido
	call serie_recuadro		;428b   ; serie_recuadro: Un recuadro alrededor del juego elegido: lo pinta o lo quita
	jp serie_bucle		;428e   ; serie_bucle: Espera a que se elija
serie_color:		; La marca, con el color del juego elegido
	ld a,(0c023h)		;4291   ; 0xC023 el modulo que esta puesto
	add a,a			;4294
	ld e,a			;4295
	ld d,000h		;4296
	ld hl,042abh		;4298   ; 0x42AB El color de la marca en cada juego, dos bytes
	add hl,de			;429b
	ld a,(hl)			;429c
	ld (045aah),a		;429d   ; 0x45AA el color 1: el de la marca
	inc hl			;42a0
	ld a,(hl)			;42a1
	ld (045abh),a		;42a2   ; 0x45AB el color 1, el verde
	ld hl,045a8h		;42a5   ; 0x45A8 los colores de ahora
	jp 00112h		;42a8   ; DMSYS: los 16 colores de golpe

; ----------------------------------------------------------------------
; DATOS colores_juegos: El color de la marca en cada juego, dos bytes: solo
;   hay nueve, y para los cuatro ultimos lee los bytes del programa que sigue
;   0x42ab..0x42bd  (18 bytes)
DATA_colores_juegos:
	defb 070h,000h	; 42ab
	defb 007h,000h	; 42ad
	defb 000h,007h	; 42af
	defb 077h,000h	; 42b1
	defb 070h,007h	; 42b3
	defb 007h,007h	; 42b5
	defb 047h,004h	; 42b7
	defb 074h,004h	; 42b9
	defb 044h,007h	; 42bb

; ======================================================================
; CODIGO 0x42bd..0x4332  (117 bytes)
; ======================================================================


serie_cambia_disco:		; Mira que disco hace falta y espera a que se ponga
	ld a,(0c023h)		;42bd   ; 0xC023 el modulo que esta puesto
	cp 00ah		;42c0   ; los diez primeros, en el disco 2
	jr nc,serie_disco_1		;42c2   ; serie_disco_1: Los tres ultimos juegos estan en el disco 1
	call lee_arranque		;42c4   ; lee_arranque: Lee el sector 0 del disco
	jr nz,serie_pide_disco_42E5		;42c7
	ld hl,04332h		;42c9   ; "DS #SUMS"
	call mira_marca		;42cc   ; mira_marca: Compara su etiqueta
	jr c,serie_pide_disco_42E5		;42cf
	ret			;42d1
serie_disco_1:		; Los tres ultimos juegos estan en el disco 1
	call lee_arranque		;42d2   ; lee_arranque: Lee el sector 0 del disco
	jr nz,serie_pide_disco		;42d5   ; serie_pide_disco: Ensenia que disco hay que poner
	ld hl,0433ah		;42d7   ; "DS #NYAN"
	call mira_marca		;42da   ; mira_marca: Compara su etiqueta
	jr c,serie_pide_disco		;42dd   ; serie_pide_disco: Ensenia que disco hay que poner
	ret			;42df
serie_pide_disco:		; Ensenia que disco hay que poner
	ld hl,00013h		;42e0   ; el dibujo del disco 1
	jr serie_pide_disco_42E8		;42e3
serie_pide_disco_42E5:
	ld hl,000d8h		;42e5   ; o el del disco 2
serie_pide_disco_42E8:
	ld de,00000h		;42e8
	ld bc,00020h		;42eb
	call copia_bloque		;42ee   ; copia_bloque: Copia un bloque de la VRAM a otra parte
serie_pide_disco_42F1:
	ei			;42f1   ; con interrupciones
	halt			;42f2   ; hasta el cuadro siguiente
	call 00118h		;42f3   ; DMSYS: leer el teclado y los mandos
	ld a,(0c024h)		;42f6   ; 0xC024 las teclas y los botones, sin apretar a 1
	bit 4,a		;42f9   ; hasta que se apriete
	jr nz,serie_pide_disco_42F1		;42fb
	ld hl,00000h		;42fd
	ld de,00000h		;4300
	ld bc,00020h		;4303
	call copia_bloque		;4306   ; copia_bloque: Copia un bloque de la VRAM a otra parte
	jp serie_cambia_disco		;4309   ; serie_cambia_disco: Mira que disco hace falta y espera a que se ponga
lee_arranque:		; Lee el sector 0 del disco
	ld c,01ah		;430c   ; BDOS 1Ah: donde leer
	ld de,0b000h		;430e
	call 0f37dh		;4311   ; el BDOS: el disco
	ld de,00000h		;4314
	ld hl,00100h		;4317   ; un sector
	ld c,02fh		;431a   ; BDOS 2Fh: leer sectores
	call 0f37dh		;431c   ; el BDOS: el disco
	or a			;431f
	ret			;4320
mira_marca:		; Compara su etiqueta
	ld de,0b003h		;4321   ; 0xB003 la etiqueta del disco que hay puesto
	ld b,008h		;4324
mira_marca_4326:
	ld a,(de)			;4326
	cp (hl)			;4327   ; ¿la misma letra?
	jr nz,mira_marca_4330		;4328
	inc hl			;432a
	inc de			;432b
	djnz mira_marca_4326		;432c
	or a			;432e
	ret			;432f
mira_marca_4330:
	scf			;4330
	ret			;4331

; ----------------------------------------------------------------------
; DATOS etiqueta_2: "DS #SUMS"
;   0x4332..0x433a  (8 bytes)
DATA_etiqueta_2:
	defb 044h,053h,020h,023h,053h,055h,04dh,053h	; 4332  DS #SUMS

; ----------------------------------------------------------------------
; DATOS etiqueta_1: "DS #NYAN"
;   0x433a..0x4342  (8 bytes)
DATA_etiqueta_1:
	defb 044h,053h,020h,023h,04eh,059h,041h,04eh	; 433a  DS #NYAN

; ======================================================================
; CODIGO 0x4342..0x455b  (537 bytes)
; ======================================================================


serie_recuadro:		; Un recuadro alrededor del juego elegido: lo pinta o lo quita
	ld a,(0c023h)		;4342   ; 0xC023 el modulo que esta puesto
	ld b,a			;4345
	add a,a			;4346   ; cuatro bytes por recuadro
	add a,a			;4347
	ld e,a			;4348
	ld d,000h		;4349
	ld ix,0468bh		;434b   ; 0x468B El recuadro de cada juego, en casillas: columna, fila, ancho y alto
	add ix,de		;434f
	di			;4351
	call espera_vdp		;4352   ; espera_vdp: Espera a que el VDP acabe
	ld a,(0c017h)		;4355   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;4358
	inc c			;4359
	ld a,024h		;435a
	out (c),a		;435c
	ld a,091h		;435e   ; R#17: por que registro se empieza
	out (c),a		;4360   ; R#17: a partir de que registro
	inc c			;4362
	inc c			;4363
	ld a,(ix+000h)		;4364   ; ocho puntos por casilla
	add a,a			;4367
	add a,a			;4368
	add a,a			;4369
	out (c),a		;436a   ; a X
	xor a			;436c
	out (c),a		;436d   ; X, lo alto
	ld a,(ix+001h)		;436f   ; la fila
	add a,a			;4372
	add a,a			;4373
	add a,a			;4374
	out (c),a		;4375   ; a Y
	xor a			;4377
	out (c),a		;4378   ; a que pagina
	ld a,(ix+002h)		;437a   ; lo que mide de ancho
	add a,a			;437d
	add a,a			;437e
	add a,a			;437f
	dec a			;4380   ; un punto menos: el borde
	out (c),a		;4381   ; el ancho
	xor a			;4383
	out (c),a		;4384   ; el ancho, lo alto
	ld a,(ix+003h)		;4386   ; lo que mide de alto
	add a,a			;4389
	add a,a			;438a
	add a,a			;438b
	dec a			;438c
	out (c),a		;438d   ; el alto
	xor a			;438f
	out (c),a		;4390   ; el alto, lo alto
	ld a,001h		;4392   ; color 1
	out (c),a		;4394   ; el color
	xor a			;4396
	out (c),a		;4397   ; en que sentido
	ld b,083h		;4399   ; 83h: linea o recuadro con XOR
	out (c),b		;439b   ; y la orden: el VDP empieza
	ei			;439d
	jp espera_vdp		;439e   ; espera_vdp: Espera a que el VDP acabe
pinta_bloque:		; Escribe letras seguidas. Nadie la llama
	ld c,l			;43a1
	xor a			;43a2   ; desde la letra 0
pinta_bloque_43A3:
	ld b,e			;43a3
pinta_bloque_43A4:
	push af			;43a4
	push de			;43a5
	push bc			;43a6
	push hl			;43a7
	call 00145h		;43a8   ; DMSYS: escribir una letra en un sitio
	pop hl			;43ab
	ld a,004h		;43ac   ; cuatro puntos a la derecha
	add a,l			;43ae
	ld l,a			;43af
	pop bc			;43b0
	pop de			;43b1
	pop af			;43b2
	inc a			;43b3   ; la letra siguiente
	djnz pinta_bloque_43A4		;43b4
	ld l,c			;43b6
	ex af,af'			;43b7
	ld a,008h		;43b8   ; ocho puntos mas abajo
	add a,h			;43ba
	ld h,a			;43bb
	ex af,af'			;43bc
	dec d			;43bd
	jr nz,pinta_bloque_43A3		;43be
	ret			;43c0
espera_vdp:		; Espera a que el VDP acabe
	call lee_estado		;43c1   ; lee_estado: El registro de estado 2
	and 001h		;43c4   ; el bit 0: sigue ocupado
	jr nz,espera_vdp		;43c6   ; espera_vdp: Espera a que el VDP acabe
	ret			;43c8
lee_estado:		; El registro de estado 2
	di			;43c9   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;43ca   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;43cd
	inc c			;43ce
	ld a,002h		;43cf   ; R#2: ¿sigue ocupado?
	out (c),a		;43d1
	ld a,08fh		;43d3   ; R#15: que estado se lee
	out (c),a		;43d5
	ld a,(0c017h)		;43d7   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;43da
	inc c			;43db
	in a,(c)		;43dc
	ld b,000h		;43de   ; y se deja como estaba
	out (c),b		;43e0
	ld b,08fh		;43e2
	out (c),b		;43e4
	ei			;43e6
	ret			;43e7
desempaqueta:		; Datos comprimidos, a la VRAM
	ld a,(hl)			;43e8
	inc hl			;43e9
	or a			;43ea
	ret z			;43eb
	bit 7,a		;43ec
	jr nz,desempaqueta_43F5		;43ee
	ld b,a			;43f0
	otir		;43f1
	jr desempaqueta		;43f3   ; desempaqueta: Datos comprimidos, a la VRAM
desempaqueta_43F5:
	and 07fh		;43f5   ; cuantas veces
	ld b,a			;43f7
	ld a,(hl)			;43f8
	inc hl			;43f9
desempaqueta_43FA:
	out (c),a		;43fa
	djnz desempaqueta_43FA		;43fc
	jr desempaqueta		;43fe   ; desempaqueta: Datos comprimidos, a la VRAM
vram_escribe:		; La direccion de la VRAM donde se escribe
	di			;4400   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;4401   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;4404
	inc c			;4405
	ld a,h			;4406
	rlca			;4407
	rlca			;4408
	and 003h		;4409   ; la direccion, bits 14 y 15
	out (c),a		;440b
	ld a,08eh		;440d   ; R#14: los bits altos
	out (c),a		;440f
	nop			;4411
	out (c),l		;4412
	ld a,h			;4414
	and 03fh		;4415   ; 0x40: para escribir
	or 040h		;4417
	out (c),a		;4419
	dec c			;441b
	ei			;441c
	ret			;441d
copia_bloque:		; Copia un bloque de la VRAM a otra parte
	push bc			;441e
	call espera_vdp		;441f   ; espera_vdp: Espera a que el VDP acabe
	di			;4422   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;4423   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;4426
	inc c			;4427
	ld a,020h		;4428   ; desde el registro 32
	out (c),a		;442a
	ld a,091h		;442c   ; R#17: desde el registro 32
	out (c),a		;442e   ; R#17: a partir de que registro
	inc c			;4430
	inc c			;4431   ; desde el registro 32
	out (c),h		;4432   ; copiar desde X
	xor a			;4434
	out (c),a		;4435   ; X, lo alto
	xor a			;4437
	out (c),l		;4438   ; desde Y
	inc a			;443a
	out (c),a		;443b   ; de que pagina
	xor a			;443d
	out (c),d		;443e   ; a X
	xor a			;4440
	out (c),a		;4441   ; X, lo alto
	xor a			;4443
	out (c),e		;4444   ; a Y
	xor a			;4446
	out (c),a		;4447   ; a que pagina
	pop de			;4449
	out (c),d		;444a   ; el ancho
	xor a			;444c
	out (c),a		;444d   ; el ancho, lo alto
	xor a			;444f
	out (c),e		;4450   ; el alto
	xor a			;4452
	out (c),a		;4453   ; el alto, lo alto
	xor a			;4455
	out (c),a		;4456   ; el color
	out (c),a		;4458   ; en que sentido
	ld a,0d0h		;445a   ; D0h: copiar
	out (c),a		;445c   ; D0h: copiar
	ei			;445e
	ret			;445f
rellena_bloque:		; Rellena un bloque de un color. Nadie la llama
	push bc			;4460
	call espera_vdp		;4461   ; espera_vdp: Espera a que el VDP acabe
	di			;4464   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;4465   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;4468
	inc c			;4469
	ld a,024h		;446a
	out (c),a		;446c
	ld a,091h		;446e   ; R#17: desde el registro 36
	out (c),a		;4470   ; R#17: a partir de que registro
	inc c			;4472
	inc c			;4473
	out (c),l		;4474   ; a X
	xor a			;4476
	out (c),a		;4477   ; X, lo alto
	xor a			;4479
	out (c),h		;447a   ; a Y
	xor a			;447c
	out (c),a		;447d   ; a que pagina
	xor a			;447f
	out (c),e		;4480   ; el ancho
	xor a			;4482
	out (c),a		;4483   ; el ancho, lo alto
	xor a			;4485
	out (c),d		;4486   ; el alto
	xor a			;4488
	out (c),a		;4489   ; el alto, lo alto
	pop de			;448b
	out (c),d		;448c   ; el color
	xor a			;448e
	out (c),a		;448f   ; en que sentido
	ld a,0c0h		;4491   ; C0h: rellenar
	out (c),a		;4493   ; y la orden: el VDP empieza
	ei			;4495
	jp espera_vdp		;4496   ; espera_vdp: Espera a que el VDP acabe
abre_recuadro:		; El recuadro del juego elegido llena la pantalla linea a linea. Nadie la llama
	call espera_vdp		;4499   ; espera_vdp: Espera a que el VDP acabe
	di			;449c   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;449d   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;44a0
	inc c			;44a1
	ld a,024h		;44a2
	out (c),a		;44a4
	ld a,091h		;44a6   ; R#17: por que registro se empieza
	out (c),a		;44a8
	inc c			;44aa
	inc c			;44ab
	xor a			;44ac
	out (c),a		;44ad
	xor a			;44af
	out (c),a		;44b0
	xor a			;44b2
	out (c),a		;44b3
	inc a			;44b5
	out (c),a		;44b6
	xor a			;44b8
	out (c),a		;44b9
	xor a			;44bb
	out (c),a		;44bc
	ld a,0c0h		;44be   ; C0h: rellenar
	out (c),a		;44c0
	xor a			;44c2
	out (c),a		;44c3
	xor a			;44c5
	out (c),a		;44c6
	xor a			;44c8
	out (c),a		;44c9
	ld a,0c0h		;44cb
	out (c),a		;44cd
	ei			;44cf
	ld a,(0c023h)		;44d0   ; 0xC023 el modulo que esta puesto
	ld b,a			;44d3   ; seis bytes por juego: otra tabla, que ya no esta
	add a,a			;44d4
	add a,b			;44d5
	add a,a			;44d6
	ld e,a			;44d7
	ld d,000h		;44d8
	ld ix,04685h		;44da
	add ix,de		;44de
	ld a,(ix+000h)		;44e0   ; la columna del recuadro
	add a,a			;44e3
	add a,a			;44e4
	add a,a			;44e5
	ld h,a			;44e6
	ld a,(ix+001h)		;44e7   ; la fila
	add a,a			;44ea
	add a,a			;44eb
	add a,a			;44ec
	ld l,a			;44ed
	ld d,050h		;44ee
	ld a,(ix+003h)		;44f0   ; lo que mide de alto
	add a,a			;44f3
	add a,a			;44f4
	add a,a			;44f5
	ld e,a			;44f6
	call espera_vdp		;44f7   ; espera_vdp: Espera a que el VDP acabe
	di			;44fa   ; que nada se cuele entre las dos escrituras al VDP
	ld a,(0c017h)		;44fb   ; 0xC017 el puerto de escribir en el VDP
	ld c,a			;44fe
	inc c			;44ff
	ld a,020h		;4500
	out (c),a		;4502
	ld a,091h		;4504   ; R#17: por que registro se empieza
	out (c),a		;4506
	inc c			;4508
	inc c			;4509
	out (c),h		;450a
	xor a			;450c
	out (c),a		;450d
	xor a			;450f
	out (c),l		;4510
	xor a			;4512
	out (c),a		;4513
	xor a			;4515
	out (c),h		;4516
	xor a			;4518
	out (c),a		;4519
	xor a			;451b
	out (c),l		;451c
	inc a			;451e
	out (c),a		;451f
	out (c),d		;4521
	xor a			;4523
	out (c),a		;4524
	xor a			;4526
	out (c),e		;4527
	xor a			;4529
	out (c),a		;452a
	xor a			;452c
	out (c),a		;452d
	out (c),a		;452f
	ld a,0d0h		;4531   ; D0h: copiar
	out (c),a		;4533
	ei			;4535
	ld b,060h		;4536   ; 96 lineas desde arriba y 96 desde abajo
abre_recuadro_4538:
	push bc			;4538
	ld a,b			;4539
	dec a			;453a
	add a,b			;453b
	push af			;453c
	ld h,000h		;453d
	ld l,a			;453f
	ld bc,00001h		;4540
	ld d,h			;4543
	ld e,a			;4544
	call copia_bloque		;4545   ; copia_bloque: Copia un bloque de la VRAM a otra parte
	pop bc			;4548
	ld a,0bfh		;4549   ; 191 menos la linea
	sub b			;454b
	ld h,000h		;454c
	ld l,a			;454e
	ld bc,00001h		;454f
	ld d,h			;4552
	ld e,a			;4553
	call copia_bloque		;4554   ; copia_bloque: Copia un bloque de la VRAM a otra parte
	pop bc			;4557
	djnz abre_recuadro_4538		;4558
	ret			;455a

; ----------------------------------------------------------------------
; DATOS fcb_com: "        COM": el principio de un FCB
;   0x455b..0x4568  (13 bytes)
DATA_fcb_com:
	defb 000h,020h,020h,020h,020h,020h,020h,020h,020h,043h,04fh,04dh,000h	; 455b  .        COM.

; ----------------------------------------------------------------------
; DATOS colores_serie: Los colores de la lamina
;   0x4568..0x4588  (32 bytes)
DATA_colores_serie:
	defw 00000h,00000h,00777h,00733h,00117h,00327h,00151h,00627h	; 4568
	defw 00171h,00373h,00661h,00663h,00777h,00474h,00575h,00777h	; 4578

; ----------------------------------------------------------------------
; DATOS colores_serie_negro: Todo negro
;   0x4588..0x45a8  (32 bytes)
DATA_colores_serie_negro:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 4588
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00777h	; 4598

; ----------------------------------------------------------------------
; DATOS colores_ahora: Los que se ven
;   0x45a8..0x45c8  (32 bytes)
DATA_colores_ahora:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 45a8
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 45b8

; ----------------------------------------------------------------------
; DATOS colores_destino_s: A los que se funde
;   0x45c8..0x45e8  (32 bytes)
DATA_colores_destino_s:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 45c8
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 45d8

; ----------------------------------------------------------------------
; DATOS que_hacer: Que hacer con cada juego: del 80h en adelante, RUN
;   0x45e8..0x45f5  (13 bytes)
DATA_que_hacer:
	defb 080h,081h,082h,083h,084h,085h,086h,087h,088h,089h,08ah,08bh,08ch	; 45e8  .............

; ----------------------------------------------------------------------
; DATOS nombres_donde: Donde esta cada nombre
;   0x45f5..0x460f  (26 bytes)
DATA_nombres_donde:
	defw 0460fh,04619h,04622h,0462ah,04632h,0463bh,04643h,0464eh,0465ah,04666h,04670h,04677h,04682h	; 45f5

; ----------------------------------------------------------------------
; DATOS nombres_basic: MOUSE, MOON, SUM, CAR, SUM3, SSR, SUMSIO, HARADER,
;   AHODEMO, SUM64, SM, DARUMA y OPEN, todos .BAS
;   0x460f..0x468b  (124 bytes)
DATA_nombres_basic:
	defb 04dh,04fh,055h,053h,045h,02eh,042h,041h,053h,000h,04dh,04fh,04fh,04eh,02eh,042h	; 460f  MOUSE.BAS.MOON.B
	defb 041h,053h,000h,053h,055h,04dh,02eh,042h,041h,053h,000h,043h,041h,052h,02eh,042h	; 461f  AS.SUM.BAS.CAR.B
	defb 041h,053h,000h,053h,055h,04dh,033h,02eh,042h,041h,053h,000h,053h,053h,052h,02eh	; 462f  AS.SUM3.BAS.SSR.
	defb 042h,041h,053h,000h,053h,055h,04dh,053h,049h,04fh,02eh,042h,041h,053h,000h,048h	; 463f  BAS.SUMSIO.BAS.H
	defb 041h,052h,041h,044h,045h,052h,02eh,042h,041h,053h,000h,041h,048h,04fh,044h,045h	; 464f  ARADER.BAS.AHODE
	defb 04dh,04fh,02eh,042h,041h,053h,000h,053h,055h,04dh,036h,034h,02eh,042h,041h,053h	; 465f  MO.BAS.SUM64.BAS
	defb 000h,053h,04dh,02eh,042h,041h,053h,000h,044h,041h,052h,055h,04dh,041h,02eh,042h	; 466f  .SM.BAS.DARUMA.B
	defb 041h,053h,000h,04fh,050h,045h,04eh,02eh,042h,041h,053h,000h	; 467f  AS.OPEN.BAS.

; ----------------------------------------------------------------------
; DATOS recuadros: El recuadro de cada juego, en casillas: columna, fila,
;   ancho y alto
;   0x468b..0x46bf  (52 bytes)
DATA_recuadros:
	defb 002h,004h,005h,005h	; 468b
	defb 007h,004h,005h,005h	; 468f
	defb 00ch,004h,00ah,005h	; 4693
	defb 016h,004h,00ah,005h	; 4697
	defb 002h,009h,00ah,005h	; 469b
	defb 00ch,009h,00ah,005h	; 469f
	defb 016h,009h,00ah,005h	; 46a3
	defb 002h,00eh,00ah,005h	; 46a7
	defb 00ch,00eh,00ah,005h	; 46ab
	defb 016h,00eh,00ah,005h	; 46af
	defb 002h,013h,00ah,005h	; 46b3
	defb 00ch,013h,00ah,005h	; 46b7
	defb 016h,013h,00ah,005h	; 46bb

; ----------------------------------------------------------------------
; DATOS lamina: La lamina de los trece juegos, comprimida: 256 x 184 puntos
;   0x46bf..0x6d14  (9813 bytes)
DATA_lamina:
	defb 08ah,000h,004h,008h,088h,088h,080h,092h,000h,003h,008h,088h,080h,09dh,000h,006h,0a0h,000h,000h,00ah,000h,0a0h,084h,000h,004h,0aah,000h,000h,0aah,086h,000h,003h	; 46bf  ................................
	defb 0a0h,000h,00ah,084h,0aah,001h,0a0h,0adh,000h,001h,008h,084h,088h,001h,080h,090h,000h,001h,008h,083h,088h,001h,080h,09bh,000h,007h,00ah,0a0h,000h,000h,00ah,000h	; 46df  ................................
	defb 0aah,084h,000h,004h,0aah,000h,000h,0aah,085h,000h,002h,00ah,0a0h,0b4h,000h,006h,088h,080h,000h,000h,088h,088h,090h,000h,082h,088h,003h,000h,088h,088h,09bh,000h	; 46ff  ................................
	defb 007h,00ah,0a0h,000h,000h,0aah,000h,00ah,083h,000h,001h,00ah,086h,0aah,083h,000h,001h,0aah,0b5h,000h,002h,088h,080h,083h,000h,001h,088h,08fh,000h,002h,008h,088h	; 471f  ................................
	defb 083h,000h,002h,088h,080h,09ah,000h,001h,0aah,083h,000h,00bh,0a0h,000h,00ah,0a0h,000h,000h,0aah,0aah,000h,00ah,0a0h,084h,000h,005h,00ah,0aah,00ah,000h,00ah,084h	; 473f  ................................
	defb 0aah,001h,0a0h,0ach,000h,002h,008h,088h,084h,000h,001h,088h,08fh,000h,001h,088h,084h,000h,002h,008h,080h,099h,000h,00ch,00ah,0aah,00ah,000h,00ah,0a0h,000h,000h	; 475f  ................................
	defb 0aah,000h,00ah,0a0h,085h,0aah,001h,0a0h,083h,000h,009h,00ah,0aah,000h,00ah,0a0h,000h,000h,00ah,0a0h,0ach,000h,002h,008h,088h,094h,000h,001h,088h,084h,000h,002h	; 477f  ................................
	defb 008h,088h,09ah,000h,00fh,00ah,0aah,000h,0aah,000h,00ah,000h,00ah,0a0h,000h,000h,0aah,000h,00ah,0a0h,086h,000h,008h,0aah,000h,00ah,0a0h,000h,000h,00ah,0a0h,0ach	; 479f  ................................
	defb 000h,003h,008h,088h,080h,093h,000h,001h,080h,0a0h,000h,002h,00ah,0a0h,083h,000h,001h,00ah,085h,000h,085h,0aah,001h,0a0h,083h,000h,004h,00ah,0a0h,000h,00ah,084h	; 47bf  ................................
	defb 0aah,001h,0a0h,0adh,000h,082h,088h,092h,000h,002h,008h,080h,0a0h,000h,001h,00ah,084h,000h,002h,0aah,00ah,084h,000h,004h,0aah,000h,00ah,0a0h,085h,000h,005h,0aah	; 47df  ................................
	defb 000h,000h,00ah,0a0h,0b1h,000h,001h,008h,083h,088h,001h,080h,08fh,000h,002h,008h,080h,09fh,000h,003h,00ah,0a0h,00ah,083h,000h,003h,0a0h,00ah,0a0h,083h,000h,086h	; 47ff  ................................
	defb 0aah,082h,000h,006h,00ah,0a0h,000h,0a0h,00ah,0a0h,0b3h,000h,084h,088h,010h,000h,008h,080h,000h,000h,088h,008h,080h,088h,088h,008h,088h,080h,000h,008h,080h,088h	; 481f  ................................
	defb 000h,083h,088h,00ch,000h,088h,008h,088h,080h,088h,088h,000h,000h,008h,088h,080h,083h,000h,002h,088h,080h,083h,000h,083h,0aah,006h,0a0h,000h,0aah,00ah,0aah,0aah	; 483f  ................................
	defb 085h,000h,002h,0aah,0a0h,084h,000h,083h,0aah,002h,0a0h,00ah,085h,0aah,0b1h,000h,082h,088h,007h,000h,008h,080h,000h,000h,088h,008h,086h,088h,005h,000h,008h,080h	; 485f  ................................
	defb 000h,000h,084h,088h,002h,080h,000h,083h,088h,001h,080h,086h,088h,002h,080h,008h,083h,088h,002h,080h,000h,083h,088h,001h,080h,083h,000h,003h,00ah,0a0h,0a0h,083h	; 487f  ................................
	defb 0aah,004h,000h,00ah,0a0h,000h,087h,0aah,00dh,0a0h,000h,000h,00ah,0a0h,00ah,0aah,0aah,00ah,0a0h,0aah,00ah,0a0h,085h,000h,001h,007h,0abh,000h,013h,088h,080h,008h	; 489f  ................................
	defb 080h,000h,000h,088h,000h,088h,080h,088h,088h,008h,088h,000h,008h,080h,000h,000h,084h,088h,001h,080h,083h,000h,013h,008h,080h,008h,088h,008h,088h,080h,088h,080h	; 48bf  ................................
	defb 008h,088h,000h,088h,080h,008h,088h,080h,008h,088h,083h,000h,002h,00ah,0a0h,083h,000h,004h,00ah,000h,000h,0a0h,084h,000h,082h,0aah,085h,000h,00ah,00ah,0a0h,000h	; 48df  ................................
	defb 0aah,0aah,00ah,0a0h,0aah,00ah,0a0h,085h,000h,082h,007h,082h,077h,004h,070h,000h,000h,007h,0a4h,000h,011h,088h,080h,008h,080h,000h,000h,088h,000h,088h,000h,008h	; 48ff  ............w.p.................
	defb 080h,000h,088h,000h,008h,080h,084h,000h,00fh,008h,088h,000h,000h,008h,088h,088h,080h,008h,080h,000h,088h,000h,008h,080h,085h,088h,003h,008h,088h,088h,084h,000h	; 491f  ................................
	defb 082h,00ah,007h,0aah,000h,00ah,000h,00ah,0a0h,00ah,084h,000h,004h,00ah,0aah,0aah,0a0h,083h,000h,082h,00ah,002h,0aah,000h,086h,0aah,001h,0a0h,085h,000h,002h,070h	; 493f  ...............................p
	defb 007h,085h,000h,001h,007h,09eh,000h,001h,088h,085h,000h,011h,088h,080h,008h,080h,000h,000h,088h,000h,088h,000h,008h,080h,000h,088h,000h,008h,080h,084h,000h,004h	; 495f  ................................
	defb 008h,088h,000h,008h,083h,088h,008h,080h,008h,080h,000h,088h,000h,008h,080h,085h,088h,011h,000h,008h,088h,088h,080h,000h,000h,00ah,00ah,0aah,00ah,00ah,0a0h,000h	; 497f  ................................
	defb 0aah,00ah,0a0h,083h,000h,084h,0aah,083h,000h,082h,00ah,009h,0aah,000h,0aah,0aah,00ah,0a0h,0aah,00ah,0a0h,084h,000h,003h,007h,070h,007h,085h,000h,005h,007h,000h	; 499f  .........................p......
	defb 007h,077h,077h,09ah,000h,002h,088h,080h,083h,000h,012h,008h,088h,080h,008h,080h,000h,000h,088h,000h,088h,000h,008h,080h,000h,088h,000h,000h,088h,084h,000h,010h	; 49bf  .ww.............................
	defb 008h,080h,000h,088h,080h,000h,008h,080h,008h,080h,000h,088h,000h,008h,080h,088h,086h,000h,00bh,008h,088h,088h,000h,000h,0aah,00ah,0aah,00ah,000h,0a0h,083h,000h	; 49df  ................................
	defb 016h,0a0h,000h,000h,00ah,0aah,00ah,0a0h,0aah,0a0h,000h,000h,0aah,00ah,0aah,000h,0aah,0aah,00ah,0a0h,0aah,00ah,0a0h,083h,000h,00ah,007h,077h,070h,007h,077h,077h	; 49ff  ...........................wp.ww
	defb 070h,000h,077h,007h,086h,000h,002h,077h,070h,096h,000h,018h,008h,088h,080h,000h,008h,088h,088h,000h,000h,088h,000h,008h,088h,000h,088h,000h,008h,080h,000h,088h	; 4a1f  p.w....wp.......................
	defb 000h,000h,088h,088h,083h,000h,021h,088h,080h,000h,088h,080h,000h,088h,080h,008h,080h,000h,088h,000h,008h,080h,088h,080h,000h,008h,088h,008h,080h,000h,008h,088h	; 4a3f  ......!.........................
	defb 000h,000h,0a0h,00ah,0a0h,0aah,000h,0aah,083h,000h,016h,00ah,000h,000h,0aah,0a0h,00ah,0a0h,00ah,0aah,000h,000h,0a0h,00ah,0a0h,00ah,0a0h,0aah,00ah,0a0h,0aah,00ah	; 4a5f  ................................
	defb 0a0h,085h,000h,008h,070h,007h,000h,000h,070h,000h,007h,077h,087h,000h,002h,070h,000h,083h,077h,092h,000h,001h,008h,085h,088h,003h,080h,000h,000h,084h,088h,00ah	; 4a7f  ....p...p..w...p..w.............
	defb 080h,088h,000h,008h,080h,000h,088h,000h,000h,008h,085h,088h,003h,080h,000h,008h,084h,088h,008h,008h,080h,000h,088h,000h,008h,080h,008h,083h,088h,002h,080h,008h	; 4a9f  ................................
	defb 084h,088h,083h,000h,01eh,00ah,0aah,0a0h,000h,00ah,0aah,0a0h,000h,00ah,000h,0aah,0aah,000h,00ah,0a0h,000h,00ah,0a0h,000h,000h,00ah,0a0h,00ah,000h,0aah,00ah,0a0h	; 4abf  ................................
	defb 0aah,00ah,0a0h,085h,000h,082h,070h,007h,007h,000h,070h,000h,000h,077h,070h,086h,000h,001h,070h,098h,000h,083h,088h,001h,080h,083h,000h,00bh,008h,088h,088h,008h	; 4adf  ......p...p..wp...p.............
	defb 080h,088h,000h,008h,080h,000h,088h,083h,000h,001h,008h,083h,088h,015h,008h,080h,000h,000h,088h,088h,008h,088h,008h,080h,000h,088h,000h,008h,080h,000h,008h,088h	; 4aff  ................................
	defb 088h,000h,000h,083h,088h,084h,000h,002h,00ah,0a0h,084h,000h,084h,0aah,014h,0a0h,000h,000h,00ah,0a0h,000h,000h,0aah,0a0h,000h,00ah,0a0h,0a0h,000h,0aah,00ah,0a0h	; 4b1f  ................................
	defb 0a0h,0aah,0a0h,085h,000h,082h,070h,007h,007h,077h,000h,000h,007h,070h,077h,086h,000h,001h,070h,0f0h,000h,009h,077h,000h,077h,007h,070h,000h,077h,000h,007h,084h	; 4b3f  ......p..w...pw...p...w.w.p.w...
	defb 077h,003h,007h,077h,077h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0a3h	; 4b5f  w..ww...........................
	defb 000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h	; 4b7f  ................................
	defb 0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h	; 4b9f  ................................
	defb 0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h	; 4bbf  ................................
	defb 0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,092h,0eeh,082h,0e0h,08ah,0eeh,082h,0e0h,087h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h	; 4bdf  ................................
	defb 0e0h,092h,0eeh,082h,0e0h,08ah,0eeh,082h,0e0h,087h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h	; 4bff  ................................
	defb 000h,084h,0eeh,083h,000h,003h,00eh,0eeh,0e0h,089h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,086h,0eeh,002h,0e0h,00eh,085h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,084h,0eeh	; 4c1f  ................................
	defb 003h,0e0h,000h,000h,085h,0eeh,001h,0e0h,083h,0eeh,001h,0e0h,083h,0eeh,003h,0e0h,000h,000h,084h,0eeh,004h,00eh,0eeh,0eeh,00eh,088h,0eeh,001h,0e0h,088h,000h,087h	; 4c3f  ................................
	defb 0eeh,001h,00eh,083h,000h,004h,00eh,0e0h,000h,000h,084h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,087h,0eeh,003h,0e0h,0eeh,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h	; 4c5f  ................................
	defb 088h,0eeh,005h,0e0h,000h,000h,0eeh,0e0h,083h,0eeh,001h,0e0h,08ah,0eeh,004h,00eh,0eeh,00eh,0e0h,088h,0eeh,001h,0e0h,088h,000h,087h,0eeh,082h,00eh,082h,0eeh,004h	; 4c7f  ................................
	defb 00eh,0eeh,0eeh,0e0h,084h,0eeh,001h,0e0h,085h,0eeh,001h,00eh,089h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,084h,0eeh,083h,000h,00dh,00eh,0eeh,0eeh	; 4c9f  ................................
	defb 0e0h,0eeh,0e0h,000h,0eeh,0eeh,0e0h,000h,0eeh,0eeh,083h,000h,008h,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,00eh,0e0h,088h,0eeh,001h,0e0h,088h,000h,084h,0eeh,00bh,0e0h,0eeh	; 4cbf  ................................
	defb 0e0h,0eeh,00eh,0eeh,0eeh,00eh,0eeh,0eeh,00eh,084h,0eeh,001h,0e0h,085h,0eeh,082h,00eh,001h,0eeh,083h,000h,001h,00eh,083h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,0a7h	; 4cdf  ................................
	defb 0eeh,001h,0e0h,085h,0eeh,001h,0e0h,084h,0eeh,009h,00eh,0eeh,0e0h,0eeh,000h,0eeh,0e0h,0eeh,000h,084h,0eeh,009h,00eh,0eeh,0e0h,00eh,0eeh,0e0h,0eeh,0e0h,0eeh,083h	; 4cff  ................................
	defb 000h,001h,00eh,083h,0eeh,001h,0e0h,088h,000h,085h,0eeh,002h,000h,00eh,083h,0eeh,001h,0e0h,083h,0eeh,001h,00eh,084h,0eeh,001h,0e0h,084h,0eeh,003h,0e0h,0eeh,0e0h	; 4d1f  ................................
	defb 088h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,084h,0eeh,003h,00eh,0eeh,0e0h,083h,0eeh,001h,0e0h,086h,0eeh,009h,00eh,000h,000h	; 4d3f  ................................
	defb 0eeh,0eeh,0e0h,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,088h,000h,085h,0eeh,001h,0e0h,084h,0eeh,005h,00eh,0eeh,0eeh,0e0h,0e0h,084h,0eeh,001h,0e0h,084h,0eeh,003h,0e0h	; 4d5f  ................................
	defb 0eeh,000h,087h,0eeh,001h,0e0h,084h,0eeh,001h,0e0h,0a5h,0eeh,003h,00eh,0eeh,0e0h,085h,0eeh,001h,0e0h,083h,0eeh,082h,0e0h,002h,0eeh,0e0h,083h,0eeh,001h,0e0h,085h	; 4d7f  ................................
	defb 0eeh,00ah,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh,00eh,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,088h,000h,086h,0eeh,00ah,00eh,0eeh,0eeh,000h,0eeh,0eeh,000h,00eh,0eeh,00eh,083h	; 4d9f  ................................
	defb 0eeh,001h,0e0h,084h,0eeh,082h,000h,002h,0eeh,00eh,084h,0eeh,003h,0e0h,000h,00eh,084h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,08ch,0eeh	; 4dbf  ................................
	defb 001h,0e0h,085h,000h,00ah,00eh,0eeh,000h,000h,00eh,0eeh,0e0h,0e0h,0eeh,0e0h,084h,0eeh,009h,0e0h,00eh,0eeh,0eeh,000h,00eh,0eeh,00eh,0e0h,083h,0eeh,001h,0e0h,083h	; 4ddf  ................................
	defb 0eeh,00ch,0e0h,000h,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,00eh,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh	; 4dff  ................................
	defb 001h,0e0h,085h,0eeh,001h,0e0h,087h,0eeh,082h,000h,083h,0eeh,001h,0e0h,085h,0eeh,00ah,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0e0h,0a7h,0eeh,001h,0e0h,088h	; 4e1f  ................................
	defb 000h,093h,0eeh,001h,0e0h,093h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,086h,0eeh,007h,000h,0e0h,0eeh,000h,0eeh,0eeh,0e0h,085h,000h,00ah	; 4e3f  ................................
	defb 00eh,0eeh,00eh,0eeh,00eh,0e0h,0eeh,0eeh,0e0h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh,001h,0e0h,085h,0eeh	; 4e5f  ................................
	defb 001h,00eh,085h,0eeh,008h,0e0h,0eeh,0e0h,0eeh,0eeh,00eh,0eeh,0e0h,085h,0eeh,00ah,00eh,0eeh,00eh,0e0h,0eeh,00eh,000h,000h,00eh,000h,0a7h,0eeh,001h,0e0h,088h,000h	; 4e7f  ................................
	defb 093h,0eeh,001h,0e0h,093h,0eeh,082h,0e0h,086h,000h,084h,0eeh,001h,00eh,085h,0eeh,008h,00eh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0e0h,085h,000h,004h,00eh,0eeh,00eh,0e0h	; 4e9f  ................................
	defb 083h,0eeh,003h,00eh,0eeh,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh,001h,0e0h,085h,0eeh,001h,00eh,085h,0eeh	; 4ebf  ................................
	defb 006h,00eh,0eeh,0e0h,0eeh,0eeh,0e0h,089h,0eeh,082h,00eh,083h,0eeh,003h,00eh,0eeh,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,003h,0e0h,0eeh	; 4edf  ................................
	defb 0e0h,083h,0eeh,001h,0e0h,084h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh,009h,0e0h,0eeh,0eeh,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,085h,000h,082h,0eeh,004h,00eh,0e0h,0eeh,0e0h	; 4eff  ................................
	defb 083h,000h,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,084h,0eeh,082h,0e0h,08dh,0eeh,001h,0e0h,091h,0eeh,083h,0e0h,002h,0eeh,0e0h,083h,0eeh,001h,0e0h,084h,0eeh,010h	; 4f1f  ................................
	defb 0e0h,0eeh,0eeh,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,00eh,083h,0eeh,00bh,0e0h,0eeh,0eeh,00eh,0eeh,00eh,0e0h,0eeh,00eh,0e0h,0e0h,0a7h,0eeh	; 4f3f  ................................
	defb 001h,0e0h,088h,000h,084h,0eeh,082h,0e0h,08dh,0eeh,001h,0e0h,091h,0eeh,083h,0e0h,002h,0eeh,0e0h,083h,0eeh,001h,0e0h,084h,0eeh,00fh,00eh,0eeh,0eeh,0e0h,0eeh,0eeh	; 4f5f  ................................
	defb 0e0h,0eeh,0eeh,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,085h,000h,082h,0eeh,008h,00eh,0eeh,00eh,0e0h,0eeh,00eh,0e0h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h	; 4f7f  ................................
	defb 093h,0eeh,001h,0e0h,085h,0eeh,001h,00eh,084h,0eeh,009h,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0e0h,083h,0eeh,004h,00eh,0eeh,0eeh,00eh,083h,0eeh,007h,0e0h,0eeh	; 4f9f  ................................
	defb 0eeh,00eh,0eeh,00eh,0e0h,083h,000h,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,083h,0eeh,001h,00eh,087h,0eeh,001h,0e0h,087h,0eeh,00bh,0e0h,0eeh,000h,000h,0eeh,000h	; 4fbf  ................................
	defb 0eeh,0eeh,0e0h,000h,000h,083h,0eeh,007h,000h,0eeh,0eeh,0e0h,000h,00eh,0e0h,085h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,083h,0eeh,006h,0e0h,00eh,0eeh,0eeh,00eh,0e0h	; 4fdf  ................................
	defb 083h,0eeh,004h,00eh,0eeh,0eeh,00eh,083h,0eeh,00bh,0e0h,0eeh,0eeh,00eh,0eeh,00eh,0eeh,0e0h,0e0h,0eeh,0e0h,090h,0eeh,006h,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,091h,0eeh	; 4fff  ................................
	defb 001h,0e0h,088h,000h,083h,0eeh,001h,00eh,087h,0eeh,009h,0e0h,0eeh,0eeh,0e0h,000h,000h,0eeh,0eeh,0e0h,086h,0eeh,001h,00eh,088h,0eeh,005h,00eh,0e0h,0eeh,00eh,0e0h	; 501f  ................................
	defb 084h,0eeh,001h,0e0h,084h,0eeh,00dh,0e0h,0eeh,0eeh,000h,00eh,00eh,0eeh,0eeh,0e0h,00eh,0eeh,0eeh,000h,083h,0eeh,085h,000h,082h,0eeh,008h,00eh,000h,0eeh,0eeh,0e0h	; 503f  ................................
	defb 0e0h,0eeh,0e0h,090h,0eeh,006h,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,091h,0eeh,001h,0e0h,088h,000h,082h,0eeh,004h,0e0h,000h,000h,00eh,085h,0eeh,001h,00eh,084h,0eeh,00bh	; 505f  ................................
	defb 0e0h,0eeh,0eeh,0e0h,0e0h,000h,000h,00eh,0eeh,0eeh,00eh,083h,000h,00ah,00eh,0eeh,000h,0eeh,0eeh,00eh,00eh,0eeh,00eh,0e0h,083h,0eeh,002h,0e0h,00eh,083h,0eeh,001h	; 507f  ................................
	defb 0e0h,083h,000h,082h,0eeh,001h,0e0h,084h,0eeh,002h,0e0h,000h,084h,0eeh,001h,00eh,083h,0eeh,004h,0e0h,0eeh,0eeh,00eh,083h,0eeh,004h,00eh,0eeh,00eh,0e0h,090h,0eeh	; 509f  ................................
	defb 083h,000h,003h,00eh,0eeh,00eh,091h,0eeh,001h,0e0h,088h,000h,082h,0eeh,004h,00eh,0eeh,00eh,0eeh,083h,000h,004h,00eh,0eeh,00eh,00eh,083h,0eeh,004h,00eh,0eeh,0eeh	; 50bf  ................................
	defb 0e0h,083h,0eeh,009h,00eh,0eeh,0eeh,00eh,0eeh,0e0h,0eeh,0eeh,0e0h,083h,0eeh,009h,00eh,0eeh,0eeh,00eh,0e0h,0eeh,0eeh,000h,00eh,08ah,0eeh,001h,0e0h,08ah,0eeh,001h	; 50df  ................................
	defb 00eh,083h,0eeh,00bh,0e0h,0eeh,0eeh,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0e0h,090h,0eeh,007h,0e0h,0eeh,0e0h,0eeh,0eeh,00eh,00eh,090h,0eeh,001h,0e0h,088h,000h,084h	; 50ff  ................................
	defb 0eeh,001h,00eh,085h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh,004h,00eh,0eeh,0eeh,0e0h,083h,0eeh,009h,00eh,0eeh,0eeh,00eh,0eeh,0e0h,0eeh,0e0h,000h,083h,0eeh,005h,00eh	; 511f  ................................
	defb 0eeh,0e0h,0eeh,0e0h,099h,0eeh,085h,000h,082h,0eeh,004h,00eh,0eeh,0eeh,00eh,083h,0eeh,001h,000h,092h,0eeh,005h,0e0h,0eeh,0e0h,0eeh,0e0h,090h,0eeh,001h,0e0h,088h	; 513f  ................................
	defb 000h,084h,0eeh,001h,00eh,085h,0eeh,01eh,0e0h,0eeh,000h,0eeh,0eeh,0e0h,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh	; 515f  ................................
	defb 0e0h,0eeh,0eeh,00eh,0eeh,0e0h,0a7h,0eeh,001h,0e0h,092h,0eeh,005h,00eh,0eeh,0e0h,0eeh,000h,090h,0eeh,001h,0e0h,088h,000h,083h,0eeh,001h,000h,086h,0eeh,082h,000h	; 517f  ................................
	defb 01ch,0eeh,00eh,000h,00eh,0eeh,00eh,0eeh,0e0h,0e0h,000h,00eh,0eeh,000h,00eh,0eeh,0e0h,00eh,0eeh,0eeh,0e0h,0eeh,000h,00eh,0eeh,000h,0eeh,0eeh,0e0h,0a7h,0eeh,001h	; 519f  ................................
	defb 0e0h,090h,0eeh,008h,0e0h,000h,0eeh,0eeh,000h,000h,0eeh,00eh,08fh,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh	; 51bf  ................................
	defb 001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh	; 51df  ................................
	defb 001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh	; 51ff  ................................
	defb 001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh	; 521f  ................................
	defb 001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,093h,0eeh,001h,0e0h,093h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h	; 523f  ................................
	defb 0ffh,000h,089h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h	; 525f  ................................
	defb 0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h	; 527f  ................................
	defb 0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,088h,0eeh,082h,0e0h,09dh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,088h,0eeh,082h,0e0h	; 529f  ................................
	defb 09dh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,088h,0eeh,003h,00eh	; 52bf  ................................
	defb 0eeh,0e0h,084h,0eeh,082h,00eh,001h,0eeh,083h,000h,001h,00eh,085h,0eeh,001h,0e0h,08bh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,089h,0eeh,001h,00eh,083h,0eeh,001h,00eh	; 52df  ................................
	defb 083h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,087h,0eeh,001h,0e0h,089h,0eeh,001h,0e0h,088h,000h,087h,0eeh,004h,00eh,0e0h,0eeh,0e0h,084h,0eeh,082h,00eh,005h,0eeh,00eh	; 52ff  ................................
	defb 0eeh,0eeh,00eh,084h,0eeh,083h,000h,001h,00eh,089h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,0eeh,00fh,0e0h,000h,00eh,00eh,0eeh,0e0h,0eeh,0eeh,0e0h,000h,0e0h,0eeh	; 531f  ................................
	defb 0e0h,000h,000h,086h,0eeh,001h,0e0h,089h,0eeh,001h,0e0h,088h,000h,087h,0eeh,005h,00eh,0e0h,0eeh,0e0h,000h,083h,0eeh,082h,00eh,005h,0eeh,00eh,0eeh,0eeh,00eh,085h	; 533f  ................................
	defb 0eeh,003h,0e0h,0eeh,00eh,089h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,089h,0eeh,011h,00eh,0eeh,00eh,0e0h,000h,000h,0eeh,0eeh,00eh,0eeh,00eh,0eeh,0e0h,0eeh,0eeh,0e0h	; 535f  ................................
	defb 0e0h,083h,0eeh,001h,00eh,089h,0eeh,001h,0e0h,088h,000h,086h,0eeh,009h,0e0h,0eeh,0e0h,0eeh,0e0h,0eeh,000h,0eeh,0eeh,083h,00eh,083h,0eeh,001h,00eh,083h,000h,005h	; 537f  ................................
	defb 00eh,0eeh,00eh,0eeh,00eh,083h,000h,001h,00eh,085h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,089h,0eeh,082h,000h,083h,0eeh,004h,00eh,0eeh,000h,00eh,083h,0eeh,082h,000h	; 539f  ................................
	defb 003h,0eeh,0e0h,0e0h,083h,0eeh,001h,00eh,089h,0eeh,001h,0e0h,088h,000h,086h,0eeh,005h,0e0h,0eeh,0eeh,00eh,0e0h,084h,0eeh,083h,00eh,083h,0eeh,001h,00eh,085h,0eeh	; 53bf  ................................
	defb 003h,00eh,0eeh,00eh,089h,0eeh,001h,0e0h,08ch,0eeh,001h,00eh,083h,0eeh,006h,0e0h,0eeh,00eh,0e0h,0eeh,0e0h,086h,0eeh,001h,0e0h,08ah,0eeh,001h,0e0h,088h,0eeh,016h	; 53df  ................................
	defb 0e0h,00eh,0eeh,00eh,0eeh,0eeh,0e0h,0eeh,00eh,00eh,0eeh,00eh,0e0h,0eeh,0eeh,00eh,000h,000h,00eh,0eeh,0e0h,000h,089h,0eeh,001h,0e0h,088h,000h,086h,0eeh,005h,00eh	; 53ff  ................................
	defb 0eeh,0eeh,00eh,0e0h,083h,0eeh,007h,0e0h,0eeh,00eh,00eh,0eeh,0eeh,0e0h,085h,0eeh,004h,0e0h,0eeh,0eeh,00eh,089h,0eeh,001h,0e0h,08ch,0eeh,001h,00eh,084h,0eeh,082h	; 541f  ................................
	defb 00eh,004h,0e0h,0eeh,0e0h,0e0h,085h,0eeh,001h,0e0h,08ah,0eeh,001h,0e0h,088h,0eeh,082h,00eh,003h,0eeh,00eh,0e0h,083h,0eeh,004h,000h,00eh,0eeh,00eh,083h,0eeh,009h	; 543f  ................................
	defb 00eh,0e0h,0eeh,00eh,0eeh,0e0h,0eeh,00eh,00eh,087h,0eeh,001h,0e0h,088h,000h,086h,0eeh,005h,00eh,0eeh,0eeh,00eh,0e0h,083h,0eeh,007h,00eh,0eeh,000h,0eeh,0e0h,000h	; 545f  ................................
	defb 00eh,085h,0eeh,004h,00eh,0eeh,0e0h,00eh,089h,0eeh,001h,0e0h,08ch,0eeh,001h,00eh,084h,0eeh,083h,00eh,00ch,0eeh,0e0h,0eeh,00eh,0e0h,000h,000h,0eeh,0e0h,000h,000h	; 547f  ................................
	defb 00eh,087h,0eeh,001h,0e0h,088h,0eeh,011h,0e0h,00eh,000h,0eeh,0eeh,000h,00eh,0eeh,0eeh,000h,000h,0eeh,0eeh,0e0h,000h,0eeh,0e0h,083h,0eeh,003h,00eh,0eeh,000h,088h	; 549f  ................................
	defb 0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08ch,0eeh,001h,00eh,088h,0eeh,003h,0e0h,0eeh,0eeh,083h,0e0h,005h,0eeh,00eh,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,0a7h	; 54bf  ................................
	defb 0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08ch,0eeh,001h,00eh,083h,0eeh,001h,0e0h,083h,000h,004h,0eeh,0e0h,000h,000h,083h,0e0h,004h,0eeh,00eh,0eeh,0e0h,088h	; 54df  ................................
	defb 0eeh,001h,0e0h,089h,0eeh,004h,00eh,0eeh,0eeh,00eh,08dh,0eeh,004h,00eh,0eeh,0eeh,0e0h,089h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08ah,0eeh,00eh,00eh,0eeh	; 54ff  ................................
	defb 00eh,0eeh,00eh,0eeh,0e0h,0eeh,00eh,0e0h,0e0h,000h,0eeh,0eeh,085h,0e0h,002h,0eeh,0e0h,088h,0eeh,001h,0e0h,089h,0eeh,008h,0e0h,0eeh,0eeh,00eh,0eeh,000h,000h,0eeh	; 551f  ................................
	defb 086h,000h,007h,00eh,0e0h,0eeh,00eh,0eeh,0eeh,0e0h,089h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08ah,0eeh,00eh,00eh,0eeh,00eh,0eeh,00eh,0eeh,0e0h,0eeh,00eh	; 553f  ................................
	defb 0e0h,0eeh,0e0h,0eeh,00eh,083h,0e0h,082h,0eeh,082h,00eh,088h,0eeh,001h,0e0h,08ah,0eeh,006h,00eh,000h,000h,00eh,00eh,0e0h,084h,0eeh,001h,00eh,084h,0eeh,082h,00eh	; 555f  ................................
	defb 001h,0e0h,084h,000h,087h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,089h,0eeh,008h,0e0h,0eeh,0eeh,00eh,0eeh,0e0h,0eeh,0e0h,083h,000h,00ah,0eeh,0e0h,0eeh,00eh	; 557f  ................................
	defb 0e0h,000h,000h,0eeh,0eeh,0e0h,089h,0eeh,001h,0e0h,08ch,0eeh,004h,00eh,0eeh,00eh,0e0h,084h,0eeh,001h,00eh,084h,0eeh,003h,0e0h,0eeh,0e0h,083h,0eeh,001h,0e0h,087h	; 559f  ................................
	defb 0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,089h,0eeh,00fh,0e0h,0eeh,0eeh,00eh,0eeh,0e0h,0eeh,0e0h,0eeh,00eh,0e0h,0eeh,0e0h,0eeh,00eh,083h,0e0h,082h,0eeh,082h	; 55bf  ................................
	defb 00eh,088h,0eeh,001h,0e0h,088h,0eeh,008h,0e0h,0eeh,0eeh,000h,000h,00eh,00eh,0e0h,084h,0eeh,001h,00eh,084h,0eeh,003h,000h,0eeh,0e0h,083h,0eeh,001h,0e0h,087h,0eeh	; 55df  ................................
	defb 001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,089h,0eeh,00fh,00eh,0eeh,0eeh,00eh,0eeh,0eeh,00eh,0e0h,0eeh,00eh,0e0h,0eeh,0e0h,0eeh,00eh,083h,0e0h,004h,0eeh,0e0h,0eeh	; 55ff  ................................
	defb 0e0h,088h,0eeh,001h,0e0h,089h,0eeh,007h,00eh,0eeh,00eh,0eeh,00eh,000h,000h,084h,0eeh,001h,00eh,083h,0eeh,003h,0e0h,0eeh,00eh,083h,0eeh,001h,0e0h,088h,0eeh,001h	; 561f  ................................
	defb 0e0h,088h,000h,0a7h,0eeh,001h,0e0h,088h,0eeh,001h,0e0h,083h,0eeh,005h,00eh,0eeh,0eeh,0e0h,0e0h,083h,000h,004h,0eeh,0e0h,0e0h,0eeh,083h,0e0h,001h,0eeh,083h,000h	; 563f  ................................
	defb 001h,00eh,087h,0eeh,001h,0e0h,089h,0eeh,007h,0e0h,0eeh,00eh,0eeh,00eh,00eh,0e0h,084h,0eeh,001h,00eh,085h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,088h,0eeh,001h,0e0h	; 565f  ................................
	defb 088h,000h,0a7h,0eeh,001h,0e0h,08ch,0eeh,001h,00eh,085h,0eeh,006h,00eh,0eeh,0eeh,0e0h,0e0h,0eeh,084h,0e0h,004h,00eh,0eeh,0eeh,000h,087h,0eeh,001h,0e0h,08bh,0eeh	; 567f  ................................
	defb 082h,000h,082h,00eh,001h,0e0h,084h,0eeh,001h,00eh,085h,0eeh,082h,0e0h,084h,000h,087h,0eeh,001h,0e0h,088h,000h,090h,0eeh,006h,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,091h	; 569f  ................................
	defb 0eeh,001h,0e0h,08ch,0eeh,001h,00eh,085h,0eeh,001h,00eh,083h,0eeh,00ah,00eh,0eeh,0e0h,000h,000h,0eeh,00eh,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,08bh,0eeh,006h,00eh	; 56bf  ................................
	defb 0eeh,00eh,00eh,0e0h,0e0h,087h,000h,082h,0eeh,001h,000h,083h,0eeh,001h,0e0h,088h,0eeh,001h,0e0h,088h,000h,090h,0eeh,006h,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,091h,0eeh	; 56df  ................................
	defb 001h,0e0h,08ch,0eeh,001h,00eh,083h,0eeh,001h,0e0h,083h,000h,082h,0eeh,002h,00eh,0e0h,084h,0eeh,004h,00eh,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,08ah,0eeh,082h,00eh	; 56ff  ................................
	defb 004h,0eeh,00eh,000h,000h,084h,0eeh,001h,00eh,084h,0eeh,082h,0e0h,083h,0eeh,001h,0e0h,088h,0eeh,001h,0e0h,088h,000h,090h,0eeh,083h,000h,003h,00eh,0eeh,00eh,091h	; 571f  ................................
	defb 0eeh,001h,0e0h,08ch,0eeh,001h,00eh,085h,0eeh,006h,00eh,0eeh,0eeh,000h,0e0h,0e0h,084h,0eeh,004h,00eh,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,08ah,0eeh,006h,00eh,000h	; 573f  ................................
	defb 000h,00eh,00eh,0e0h,084h,0eeh,001h,00eh,084h,0eeh,006h,00eh,0e0h,0eeh,00eh,0eeh,0e0h,088h,0eeh,001h,0e0h,088h,000h,090h,0eeh,007h,0e0h,0eeh,0e0h,0eeh,0eeh,00eh	; 575f  ................................
	defb 00eh,090h,0eeh,001h,0e0h,08bh,0eeh,002h,000h,00eh,085h,0eeh,006h,00eh,0eeh,000h,0eeh,0eeh,000h,084h,0eeh,083h,000h,001h,00eh,087h,0eeh,001h,0e0h,089h,0eeh,007h	; 577f  ................................
	defb 0e0h,0eeh,0eeh,00eh,0eeh,00eh,0e0h,084h,0eeh,001h,00eh,083h,0eeh,007h,0e0h,0eeh,0e0h,0eeh,0e0h,0eeh,0e0h,088h,0eeh,001h,0e0h,088h,000h,092h,0eeh,005h,0e0h,0eeh	; 579f  ................................
	defb 0e0h,0eeh,0e0h,090h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,089h,0eeh,007h,0e0h,0eeh,0eeh,00eh,0eeh,00eh,0e0h,084h,0eeh,001h,00eh,085h,0eeh,005h,0e0h,0eeh,0e0h,0eeh	; 57bf  ................................
	defb 0e0h,088h,0eeh,001h,0e0h,088h,000h,092h,0eeh,005h,00eh,0eeh,0e0h,0eeh,000h,090h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,089h,0eeh,007h,00eh,0eeh,000h,000h,00eh,00eh	; 57df  ................................
	defb 0e0h,084h,0eeh,001h,00eh,085h,0eeh,005h,0e0h,0eeh,0eeh,00eh,0e0h,088h,0eeh,001h,0e0h,088h,000h,090h,0eeh,008h,0e0h,000h,0eeh,0eeh,000h,000h,0eeh,00eh,08fh,0eeh	; 57ff  ................................
	defb 001h,0e0h,0a7h,0eeh,001h,0e0h,089h,0eeh,007h,00eh,0eeh,0eeh,00eh,0e0h,0eeh,0e0h,084h,0eeh,001h,00eh,085h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,088h,0eeh,001h,0e0h	; 581f  ................................
	defb 088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,0eeh,001h,0e0h,083h,0eeh,004h,00eh,0e0h,0eeh,000h,084h,0eeh,001h,00eh,083h,0eeh,002h,0e0h,000h,083h,0eeh	; 583f  ................................
	defb 002h,0e0h,000h,088h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h	; 585f  ................................
	defb 0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h	; 587f  ................................
	defb 000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h	; 589f  ................................
	defb 0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0ffh,000h,089h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h	; 58bf  ................................
	defb 0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,086h,0eeh,001h,0e0h,0a0h,0eeh,001h,0e0h,098h,0eeh,001h,00eh,08eh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,086h	; 58df  ................................
	defb 0eeh,002h,0e0h,0eeh,084h,000h,001h,0e0h,087h,000h,093h,0eeh,001h,0e0h,098h,0eeh,001h,00eh,084h,0eeh,083h,000h,004h,0e0h,000h,000h,00eh,083h,0eeh,001h,0e0h,0a7h	; 58ff  ................................
	defb 0eeh,001h,0e0h,088h,000h,086h,0eeh,003h,00eh,0eeh,00eh,086h,0eeh,001h,0e0h,097h,0eeh,001h,0e0h,098h,0eeh,001h,00eh,084h,0eeh,007h,00eh,0eeh,0e0h,0e0h,0eeh,0eeh	; 591f  ................................
	defb 00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,086h,0eeh,003h,00eh,0eeh,00eh,086h,0eeh,001h,0e0h,097h,0eeh,001h,0e0h,097h,0eeh,082h,0e0h,084h,0eeh,083h	; 593f  ................................
	defb 000h,004h,0e0h,000h,000h,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,085h,0eeh,004h,0e0h,0eeh,0eeh,00eh,086h,0eeh,001h,00eh,097h,0eeh,001h,0e0h,097h	; 595f  ................................
	defb 0eeh,082h,0e0h,084h,0eeh,007h,00eh,0eeh,0e0h,0e0h,0eeh,0eeh,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,085h,0eeh,003h,0e0h,0eeh,0eeh,083h,000h,002h	; 597f  ................................
	defb 00eh,0eeh,086h,000h,001h,00eh,08ah,0eeh,082h,0e0h,087h,0eeh,001h,0e0h,097h,0eeh,082h,0e0h,084h,0eeh,083h,000h,004h,0e0h,000h,000h,00eh,083h,0eeh,001h,0e0h,0a7h	; 599f  ................................
	defb 0eeh,001h,0e0h,088h,000h,085h,0eeh,082h,00eh,00dh,0eeh,00eh,0eeh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,08ah,0eeh,082h,0e0h,087h,0eeh,001h,0e0h,097h	; 59bf  ................................
	defb 0eeh,003h,00eh,0eeh,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,084h,0eeh,010h,0e0h,0eeh,00eh,0eeh,00eh,00eh	; 59df  ................................
	defb 0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,093h,0eeh,001h,0e0h,097h,0eeh,003h,00eh,0eeh,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,083h,0eeh,001h,0e0h	; 59ff  ................................
	defb 0a7h,0eeh,001h,0e0h,088h,000h,086h,0eeh,01ah,00eh,0eeh,00eh,00eh,0eeh,00eh,0eeh,00eh,0eeh,000h,000h,00eh,0eeh,00eh,0eeh,0eeh,00eh,0eeh,0e0h,000h,000h,0eeh,0eeh	; 5a1f  ................................
	defb 000h,000h,00eh,087h,0eeh,001h,0e0h,084h,0eeh,007h,0e0h,000h,0eeh,0eeh,0e0h,0eeh,0e0h,084h,0eeh,004h,00eh,0eeh,00eh,00eh,084h,0eeh,003h,00eh,0eeh,00eh,083h,0eeh	; 5a3f  ................................
	defb 002h,00eh,0e0h,083h,000h,002h,0eeh,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,086h,0eeh,011h,00eh,0eeh,00eh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh	; 5a5f  ................................
	defb 00eh,0eeh,00eh,0eeh,00eh,0e0h,085h,0eeh,004h,0e0h,0eeh,0eeh,00eh,087h,0eeh,001h,0e0h,086h,0eeh,005h,000h,00eh,0e0h,0eeh,0e0h,084h,0eeh,004h,00eh,0eeh,00eh,00eh	; 5a7f  ................................
	defb 083h,0eeh,004h,0e0h,0eeh,0eeh,0e0h,083h,0eeh,007h,00eh,0e0h,0eeh,0eeh,0e0h,0eeh,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,086h,0eeh,012h,00eh,0eeh	; 5a9f  ................................
	defb 00eh,0e0h,0e0h,0eeh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0e0h,0eeh,083h,000h,083h,00eh,002h,0eeh,00eh,087h,0eeh,001h,0e0h,085h,0eeh,003h,000h,0eeh	; 5abf  ................................
	defb 0eeh,083h,000h,008h,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,00eh,00eh,083h,0eeh,004h,0e0h,0eeh,0eeh,0e0h,083h,0eeh,007h,00eh,0e0h,0eeh,0eeh,0e0h,0eeh,00eh,083h,0eeh,001h	; 5adf  ................................
	defb 0e0h,0a7h,0eeh,001h,0e0h,088h,000h,086h,0eeh,011h,00eh,0eeh,00eh,0e0h,0e0h,0eeh,0eeh,00eh,0eeh,000h,000h,00eh,0eeh,00eh,0e0h,0eeh,0e0h,084h,0eeh,005h,00eh,0eeh	; 5aff  ................................
	defb 0e0h,0e0h,0eeh,083h,000h,001h,00eh,083h,0eeh,001h,0e0h,086h,0eeh,00bh,000h,0eeh,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,00eh,0eeh,0eeh,083h,00eh,082h,0eeh,001h,00eh,083h	; 5b1f  ................................
	defb 0eeh,005h,00eh,0eeh,0eeh,00eh,0e0h,083h,000h,002h,0eeh,00eh,083h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,086h,0eeh,082h,000h	; 5b3f  ................................
	defb 001h,00eh,087h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,088h,000h,086h,0eeh,012h,00eh,0e0h,0eeh,0eeh,00eh,0eeh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0e0h,0eeh,0eeh	; 5b5f  ................................
	defb 00eh,083h,0eeh,004h,00eh,0eeh,0eeh,000h,088h,0eeh,001h,0e0h,08ah,0eeh,004h,0e0h,0eeh,000h,000h,083h,0eeh,083h,00eh,082h,0eeh,001h,00eh,083h,0eeh,00ah,00eh,0eeh	; 5b7f  ................................
	defb 0eeh,00eh,0e0h,0eeh,0eeh,0e0h,0eeh,00eh,083h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,085h,0eeh,004h,0e0h,0eeh,0eeh,0e0h,087h	; 5b9f  ................................
	defb 0eeh,001h,000h,085h,0eeh,001h,0e0h,088h,000h,086h,0eeh,015h,00eh,0e0h,0eeh,0e0h,0e0h,0eeh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,00eh,0eeh,0eeh,00eh,0eeh,0eeh	; 5bbf  ................................
	defb 0e0h,083h,0eeh,001h,00eh,088h,0eeh,001h,0e0h,084h,0eeh,002h,0e0h,000h,084h,0eeh,00ch,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,00eh,00eh,0eeh,0e0h,084h,0eeh,00ah	; 5bdf  ................................
	defb 0e0h,0eeh,0eeh,00eh,0e0h,0eeh,0eeh,0e0h,0eeh,00eh,083h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,085h,0eeh,001h,00eh,083h,0eeh	; 5bff  ................................
	defb 001h,00eh,085h,0eeh,082h,0e0h,085h,0eeh,001h,0e0h,088h,000h,086h,0eeh,018h,00eh,0e0h,0eeh,0e0h,0e0h,0eeh,0eeh,00eh,0eeh,00eh,0eeh,00eh,0eeh,00eh,00eh,0eeh,0eeh	; 5c1f  ................................
	defb 00eh,0e0h,000h,00eh,0eeh,0eeh,000h,089h,0eeh,001h,0e0h,086h,0eeh,004h,000h,00eh,0e0h,000h,083h,0eeh,009h,0e0h,0eeh,0eeh,00eh,0eeh,000h,0eeh,0eeh,00eh,085h,0eeh	; 5c3f  ................................
	defb 004h,00eh,0eeh,00eh,0e0h,083h,000h,002h,0eeh,00eh,083h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,089h,0eeh	; 5c5f  ................................
	defb 002h,00eh,0e0h,085h,0eeh,001h,0e0h,088h,000h,086h,0eeh,082h,00eh,005h,0e0h,00eh,0eeh,000h,0eeh,086h,000h,001h,00eh,093h,0eeh,001h,0e0h,094h,0eeh,001h,0e0h,086h	; 5c7f  ................................
	defb 0eeh,003h,0e0h,0eeh,00eh,084h,0eeh,002h,0e0h,00eh,083h,0eeh,001h,0e0h,085h,0eeh,086h,000h,001h,00eh,083h,0eeh,001h,0e0h,085h,0eeh,004h,0e0h,0eeh,0e0h,000h,087h	; 5c9f  ................................
	defb 0eeh,002h,00eh,0e0h,085h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,001h,0e0h,085h,0eeh	; 5cbf  ................................
	defb 082h,0e0h,003h,00eh,0eeh,000h,085h,0eeh,003h,0e0h,0eeh,0e0h,085h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh	; 5cdf  ................................
	defb 001h,00eh,084h,0eeh,003h,00eh,0eeh,00eh,083h,0eeh,002h,0e0h,00eh,083h,0eeh,001h,00eh,084h,0eeh,003h,00eh,0eeh,0e0h,085h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h	; 5cff  ................................
	defb 0e0h,0a7h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,003h,00eh,0eeh,0e0h,083h,0eeh,001h,0e0h,084h,0eeh,001h,00eh,083h,0eeh,004h,0e0h,0eeh	; 5d1f  ................................
	defb 0eeh,0e0h,085h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,086h,0eeh,001h,00eh,083h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,083h,0eeh,004h,00eh	; 5d3f  ................................
	defb 0eeh,0eeh,0e0h,084h,0eeh,001h,0e0h,083h,0eeh,004h,00eh,0eeh,0eeh,0e0h,085h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,089h,0eeh,001h,0e0h	; 5d5f  ................................
	defb 084h,0eeh,001h,0e0h,083h,0eeh,004h,00eh,0eeh,0eeh,0e0h,084h,0eeh,004h,0e0h,0eeh,0eeh,0e0h,083h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,001h,00eh	; 5d7f  ................................
	defb 083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,08eh,0eeh,001h,0e0h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,08eh,0eeh,001h,0e0h,089h,0eeh,001h,0e0h	; 5d9f  ................................
	defb 084h,0eeh,001h,00eh,083h,0eeh,001h,000h,083h,0eeh,001h,00eh,083h,0eeh,004h,00eh,0eeh,0eeh,0e0h,085h,000h,084h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,001h,00eh,083h	; 5dbf  ................................
	defb 0eeh,001h,00eh,085h,0eeh,001h,00eh,08eh,0eeh,001h,0e0h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,08eh,0eeh,001h,0e0h,089h,0eeh,001h,00eh,084h	; 5ddf  ................................
	defb 0eeh,005h,00eh,0eeh,0e0h,000h,0e0h,083h,0eeh,001h,00eh,083h,0eeh,001h,00eh,086h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,001h,00eh,083h,0eeh,001h	; 5dff  ................................
	defb 00eh,085h,0eeh,001h,00eh,08eh,0eeh,001h,0e0h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,085h,0eeh,001h,00eh,08eh,0eeh,001h,0e0h,088h,0eeh,001h,000h,084h,0eeh,083h	; 5e1f  ................................
	defb 000h,00ah,00eh,0eeh,0eeh,00eh,0eeh,0eeh,0e0h,00eh,0eeh,000h,087h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh	; 5e3f  ................................
	defb 001h,0e0h,08fh,0eeh,001h,0e0h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,001h,0e0h,08fh,0eeh,001h,0e0h,086h,0eeh,002h,0e0h,000h,08bh,0eeh,001h,00eh,083h	; 5e5f  ................................
	defb 0eeh,002h,0e0h,000h,088h,0eeh,001h,0e0h,085h,0eeh,001h,0e0h,088h,000h,08dh,0eeh,086h,000h,001h,00eh,083h,0eeh,001h,0e0h,08fh,0eeh,001h,0e0h,08dh,0eeh,086h,000h	; 5e7f  ................................
	defb 001h,00eh,083h,0eeh,001h,0e0h,08fh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,001h,0e0h,08fh,0eeh,001h,0e0h	; 5e9f  ................................
	defb 08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,001h,0e0h,08fh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh	; 5ebf  ................................
	defb 003h,00eh,0eeh,00eh,08dh,0eeh,001h,0e0h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,003h,00eh,0eeh,00eh,08dh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h	; 5edf  ................................
	defb 08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,003h,00eh,0eeh,0e0h,08dh,0eeh,001h,0e0h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,084h,0eeh,003h,00eh,0eeh,0e0h	; 5eff  ................................
	defb 08dh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,001h,00eh,083h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,083h,0eeh,001h,00eh,08ch,0eeh,001h,0e0h,08eh,0eeh	; 5f1f  ................................
	defb 001h,00eh,083h,0eeh,001h,00eh,083h,0eeh,001h,0e0h,083h,0eeh,001h,00eh,08ch,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,091h,0eeh,001h,0e0h,084h,0eeh,001h,0e0h	; 5f3f  ................................
	defb 083h,0eeh,001h,00eh,08ch,0eeh,001h,0e0h,091h,0eeh,001h,0e0h,084h,0eeh,001h,0e0h,083h,0eeh,001h,00eh,08ch,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,091h,0eeh	; 5f5f  ................................
	defb 001h,0e0h,084h,0eeh,001h,00eh,083h,0eeh,001h,000h,08ch,0eeh,001h,0e0h,091h,0eeh,001h,0e0h,084h,0eeh,001h,00eh,083h,0eeh,001h,000h,08ch,0eeh,001h,0e0h,0a7h,0eeh	; 5f7f  ................................
	defb 001h,0e0h,088h,000h,091h,0eeh,001h,00eh,084h,0eeh,005h,00eh,0eeh,0e0h,000h,0e0h,08ch,0eeh,001h,0e0h,091h,0eeh,001h,00eh,084h,0eeh,005h,00eh,0eeh,0e0h,000h,0e0h	; 5f9f  ................................
	defb 08ch,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,090h,0eeh,001h,000h,084h,0eeh,083h,000h,004h,00eh,0eeh,0eeh,00eh,08bh,0eeh,001h,0e0h,090h,0eeh,001h,000h,084h	; 5fbf  ................................
	defb 0eeh,083h,000h,004h,00eh,0eeh,0eeh,00eh,08bh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,08eh,0eeh,002h,0e0h,000h,08bh,0eeh,001h,00eh,08bh,0eeh,001h,0e0h,08eh	; 5fdf  ................................
	defb 0eeh,002h,0e0h,000h,08bh,0eeh,001h,00eh,08bh,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h	; 5fff  ................................
	defb 0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0ffh,000h,089h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh	; 601f  ................................
	defb 001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh	; 603f  ................................
	defb 001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,09ah,0eeh	; 605f  ................................
	defb 082h,0e0h,08bh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,09ah,0eeh,082h,0e0h,08bh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh	; 607f  ................................
	defb 001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08eh,0eeh,003h,0e0h,000h,000h,085h,0eeh,001h,0e0h,090h,0eeh,001h,0e0h,08ch,0eeh,006h,0e0h,0eeh,0e0h	; 609f  ................................
	defb 0eeh,0eeh,0e0h,086h,0eeh,003h,0e0h,0eeh,0e0h,08ch,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,092h,0eeh,005h,0e0h,000h,000h,0eeh,0e0h,090h,0eeh,001h,0e0h,08ch	; 60bf  ................................
	defb 0eeh,006h,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,086h,0eeh,003h,0e0h,0eeh,0e0h,08ch,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08eh,0eeh,083h,000h,007h,00eh,0eeh,0eeh	; 60df  ................................
	defb 0e0h,0eeh,0e0h,000h,08fh,0eeh,001h,0e0h,08ch,0eeh,083h,000h,003h,00eh,0eeh,00eh,086h,0eeh,083h,000h,001h,00eh,08bh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h	; 60ff  ................................
	defb 091h,0eeh,008h,00eh,0eeh,0eeh,00eh,0eeh,0e0h,0eeh,000h,08eh,0eeh,001h,0e0h,08ch,0eeh,00fh,0e0h,0eeh,0e0h,0eeh,0eeh,00eh,00eh,0eeh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh	; 611f  ................................
	defb 0e0h,08ch,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,091h,0eeh,006h,00eh,0eeh,0eeh,00eh,0eeh,0e0h,090h,0eeh,001h,0e0h,08eh,0eeh,005h,0e0h,0eeh,0e0h,0eeh,0e0h	; 613f  ................................
	defb 087h,0eeh,001h,0e0h,08ch,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,090h,0eeh,007h,0e0h,0eeh,0eeh,0e0h,0e0h,0eeh,0e0h,090h,0eeh,001h,0e0h,08eh,0eeh,005h,00eh	; 615f  ................................
	defb 0eeh,0e0h,0eeh,000h,087h,0eeh,001h,00eh,08ch,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08eh,0eeh,009h,0e0h,000h,00eh,0eeh,000h,00eh,0eeh,00eh,0e0h,090h,0eeh	; 617f  ................................
	defb 001h,0e0h,08ch,0eeh,008h,0e0h,000h,0eeh,0eeh,000h,000h,0eeh,00eh,084h,0eeh,002h,0e0h,000h,08dh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h	; 619f  ................................
	defb 0a7h,0eeh,001h,0e0h,088h,000h,084h,0eeh,008h,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0eeh,083h,000h,009h,00eh,0eeh,0eeh,0e0h,0eeh,0e0h,00eh,0eeh,0eeh,083h,000h,005h	; 61bf  ................................
	defb 00eh,0e0h,000h,000h,0eeh,083h,000h,001h,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,084h,0eeh,006h,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h	; 61df  ................................
	defb 085h,0eeh,015h,00eh,0e0h,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,00eh,000h,0eeh,0e0h,00eh,000h,0eeh,0e0h,00eh,000h,0eeh,0e0h,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h	; 61ff  ................................
	defb 0a7h,0eeh,001h,0e0h,088h,000h,084h,0eeh,083h,000h,003h,00eh,0eeh,00eh,085h,0eeh,004h,00eh,0e0h,0eeh,0e0h,084h,0eeh,00dh,00eh,0eeh,0eeh,0e0h,00eh,000h,0eeh,0e0h	; 621f  ................................
	defb 00eh,0eeh,0eeh,0e0h,00eh,083h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,084h,0eeh,00fh,0e0h,0eeh,0e0h,0eeh,0eeh,00eh,00eh,0eeh,0e0h,0eeh	; 623f  ................................
	defb 0e0h,0eeh,0e0h,0eeh,0e0h,084h,0eeh,00ch,00eh,0eeh,0eeh,000h,0eeh,000h,0eeh,0e0h,00eh,0eeh,0eeh,000h,084h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h	; 625f  ................................
	defb 088h,000h,086h,0eeh,009h,0e0h,0eeh,0e0h,0eeh,0e0h,0eeh,0eeh,000h,00eh,083h,0eeh,001h,0e0h,084h,0eeh,00ch,00eh,0eeh,0e0h,00eh,0eeh,000h,0eeh,0e0h,00eh,0eeh,0e0h	; 627f  ................................
	defb 00eh,084h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,086h,0eeh,008h,00eh,0eeh,0e0h,0eeh,000h,0eeh,0eeh,0e0h,084h,0eeh,001h,00eh,083h,0eeh	; 629f  ................................
	defb 00dh,0e0h,0eeh,0eeh,0e0h,00eh,0eeh,000h,0eeh,0e0h,00eh,0eeh,0e0h,00eh,084h,0eeh,001h,0e0h,08ah,0eeh,082h,0e0h,08ah,0eeh,082h,0e0h,082h,0eeh,082h,0e0h,08bh,0eeh	; 62bf  ................................
	defb 001h,0e0h,09ah,0eeh,082h,0e0h,08bh,0eeh,001h,0e0h,088h,000h,084h,0eeh,01fh,0e0h,000h,0eeh,0eeh,000h,000h,0eeh,00eh,0eeh,0eeh,00eh,0eeh,0eeh,000h,0eeh,0eeh,0e0h	; 62df  ................................
	defb 000h,00eh,0eeh,0eeh,0e0h,00eh,0eeh,0e0h,000h,000h,0eeh,0eeh,0e0h,00eh,084h,0eeh,001h,0e0h,08ah,0eeh,082h,0e0h,08ah,0eeh,082h,0e0h,082h,0eeh,082h,0e0h,08bh,0eeh	; 62ff  ................................
	defb 001h,0e0h,09ah,0eeh,082h,0e0h,08bh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,089h,0eeh	; 631f  ................................
	defb 082h,000h,005h,00eh,0eeh,00eh,00eh,0eeh,083h,000h,006h,00eh,0eeh,00eh,0eeh,0eeh,0e0h,083h,0eeh,002h,0e0h,00eh,089h,0eeh,001h,0e0h,088h,0eeh,083h,000h,001h,00eh	; 633f  ................................
	defb 08eh,0eeh,001h,00eh,08ch,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,088h,0eeh,007h,0e0h,0eeh,0eeh,00eh,0eeh,00eh,00eh,084h,0eeh,006h,00eh,0eeh,00eh,0eeh,0eeh	; 635f  ................................
	defb 0e0h,084h,0eeh,003h,0e0h,0eeh,00eh,087h,0eeh,001h,0e0h,08bh,0eeh,001h,00eh,088h,0eeh,007h,0e0h,000h,000h,0eeh,0eeh,00eh,0e0h,08ch,0eeh,001h,0e0h,088h,000h,0a7h	; 637f  ................................
	defb 0eeh,001h,0e0h,088h,0eeh,082h,00eh,005h,0eeh,00eh,0eeh,00eh,00eh,084h,0eeh,007h,00eh,0e0h,000h,000h,00eh,0e0h,000h,085h,0eeh,001h,00eh,087h,0eeh,001h,0e0h,08bh	; 639f  ................................
	defb 0eeh,003h,00eh,0eeh,0e0h,087h,0eeh,001h,0e0h,083h,0eeh,002h,00eh,0e0h,08ch,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,089h,0eeh,082h,0e0h,082h,0eeh,083h,00eh	; 63bf  ................................
	defb 00bh,0e0h,0eeh,0e0h,0eeh,00eh,0eeh,00eh,0eeh,0e0h,0eeh,000h,084h,0eeh,001h,00eh,087h,0eeh,001h,0e0h,08ah,0eeh,006h,0e0h,0eeh,000h,000h,00eh,0eeh,083h,000h,009h	; 63df  ................................
	defb 00eh,0eeh,0e0h,0eeh,0eeh,0e0h,0eeh,0e0h,0eeh,083h,000h,001h,00eh,087h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08ah,0eeh,003h,000h,0eeh,0eeh,083h,00eh,003h	; 63ff  ................................
	defb 0eeh,000h,00eh,083h,0eeh,003h,00eh,0eeh,0e0h,086h,0eeh,001h,00eh,087h,0eeh,001h,0e0h,08ah,0eeh,004h,0e0h,0eeh,0eeh,000h,087h,0eeh,007h,0e0h,0eeh,0eeh,0e0h,0eeh	; 641f  ................................
	defb 0eeh,00eh,08bh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,08ah,0eeh,008h,00eh,0eeh,0e0h,0eeh,00eh,00eh,0eeh,0e0h,084h,0eeh,003h,00eh,0eeh,0e0h,085h,0eeh,001h	; 643f  ................................
	defb 0e0h,088h,0eeh,001h,0e0h,08ah,0eeh,004h,00eh,0eeh,0e0h,0e0h,087h,0eeh,007h,0e0h,0eeh,0eeh,00eh,0eeh,0eeh,00eh,08bh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h	; 645f  ................................
	defb 089h,0eeh,006h,000h,0eeh,0eeh,00eh,0eeh,000h,083h,0eeh,007h,00eh,0eeh,0eeh,000h,0eeh,0eeh,0e0h,083h,0eeh,003h,0e0h,000h,00eh,088h,0eeh,001h,0e0h,088h,0eeh,006h	; 647f  ................................
	defb 0e0h,000h,0eeh,0eeh,00eh,0e0h,086h,0eeh,083h,000h,082h,00eh,082h,0eeh,001h,00eh,08bh,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh	; 649f  ................................
	defb 001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h	; 64bf  ................................
	defb 0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h	; 64df  ................................
	defb 0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h,088h,000h,0a7h,0eeh,001h,0e0h,0a7h,0eeh,001h,0e0h	; 64ff  ................................
	defb 0a7h,0eeh,001h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,09fh,000h,002h,00fh,0f0h,0a9h,000h,004h,00fh,0ffh	; 651f  ................................
	defb 0ffh,0f0h,0d2h,000h,001h,0ffh,093h,000h,001h,0ffh,087h,000h,002h,00fh,0f0h,085h,000h,002h,00fh,0ffh,087h,000h,002h,00fh,0f0h,084h,000h,001h,0ffh,08eh,000h,088h	; 653f  ................................
	defb 0ffh,082h,000h,002h,00fh,0ffh,0ach,000h,001h,00fh,085h,0ffh,001h,0f0h,08ah,000h,085h,0ffh,001h,0f0h,084h,000h,001h,0ffh,087h,000h,002h,0ffh,0f0h,086h,000h,003h	; 655f  ................................
	defb 0ffh,00fh,0f0h,085h,000h,002h,00fh,0f0h,084h,000h,002h,00fh,0f0h,089h,000h,083h,0ffh,001h,0f0h,083h,000h,001h,0ffh,087h,000h,002h,00fh,0f0h,083h,000h,002h,00fh	; 657f  ................................
	defb 0f0h,0ach,000h,001h,0ffh,08eh,000h,002h,00fh,0f0h,084h,000h,084h,0ffh,083h,000h,003h,00fh,0ffh,0f0h,083h,000h,005h,00fh,0f0h,000h,0ffh,0ffh,086h,000h,002h,00fh	; 659f  ................................
	defb 0f0h,084h,000h,00eh,00fh,0f0h,000h,00fh,0ffh,000h,000h,00fh,0f0h,00fh,0ffh,0f0h,0ffh,0f0h,084h,000h,001h,0ffh,087h,000h,007h,00fh,0f0h,000h,0ffh,000h,000h,0ffh	; 65bf  ................................
	defb 083h,000h,001h,0ffh,0afh,000h,001h,0ffh,087h,000h,002h,00fh,0f0h,083h,000h,005h,00fh,0f0h,000h,000h,0ffh,084h,000h,002h,00fh,0f0h,084h,000h,083h,0ffh,087h,000h	; 65df  ................................
	defb 002h,00fh,0f0h,084h,000h,00dh,00fh,0ffh,00fh,0ffh,00fh,0f0h,000h,000h,0ffh,0ffh,000h,00fh,0f0h,085h,000h,001h,0ffh,085h,000h,009h,0ffh,000h,000h,0ffh,0ffh,0f0h	; 65ff  ................................
	defb 000h,000h,0ffh,083h,000h,002h,00fh,0f0h,0aeh,000h,001h,0ffh,087h,000h,001h,0ffh,084h,000h,005h,00fh,0f0h,000h,000h,0ffh,084h,000h,002h,00fh,0f0h,085h,000h,005h	; 661f  ................................
	defb 0ffh,000h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,083h,000h,082h,0ffh,005h,0f0h,0ffh,000h,00fh,0f0h,085h,000h,001h,0ffh,086h,000h,082h,0ffh,084h,000h,001h,00fh	; 663f  ................................
	defb 083h,0ffh,083h,000h,002h,00fh,0f0h,084h,000h,001h,0ffh,0a1h,000h,087h,0ffh,085h,000h,002h,00fh,0f0h,087h,000h,001h,0ffh,084h,000h,001h,0ffh,083h,000h,001h,0ffh	; 665f  ................................
	defb 084h,000h,002h,00fh,0f0h,084h,000h,006h,00fh,0f0h,0ffh,0f0h,000h,0ffh,084h,000h,002h,00fh,0f0h,083h,000h,007h,00fh,0ffh,0ffh,0f0h,000h,00fh,0f0h,084h,000h,002h	; 667f  ................................
	defb 00fh,0f0h,086h,000h,003h,0ffh,00fh,0ffh,086h,000h,001h,0ffh,083h,000h,002h,00fh,0f0h,084h,000h,001h,0ffh,0a4h,000h,001h,0ffh,088h,000h,002h,00fh,0f0h,086h,000h	; 669f  ................................
	defb 002h,00fh,0f0h,083h,000h,006h,0ffh,0f0h,000h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,084h,000h,006h,00fh,0ffh,0f0h,0ffh,0ffh,0f0h,084h,000h,082h,0ffh,084h,000h	; 66bf  ................................
	defb 006h,00fh,0ffh,000h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,086h,000h,004h,0ffh,000h,00fh,0f0h,085h,000h,006h,00fh,0f0h,000h,000h,00fh,0f0h,084h,000h,002h,00fh	; 66df  ................................
	defb 0f0h,0a3h,000h,001h,0ffh,088h,000h,001h,0ffh,087h,000h,002h,00fh,0f0h,087h,000h,002h,00fh,0f0h,084h,000h,002h,00fh,0f0h,084h,000h,005h,0ffh,000h,000h,0ffh,0f0h	; 66ff  ................................
	defb 085h,000h,082h,0ffh,084h,000h,005h,0ffh,0f0h,000h,000h,0ffh,085h,000h,001h,0ffh,087h,000h,004h,0ffh,000h,000h,0ffh,085h,000h,006h,00fh,0f0h,000h,000h,00fh,0f0h	; 671f  ................................
	defb 084h,000h,002h,00fh,0f0h,0a3h,000h,001h,0ffh,087h,000h,002h,0ffh,0f0h,087h,000h,001h,0ffh,088h,000h,001h,0ffh,085h,000h,002h,00fh,0f0h,083h,000h,005h,00fh,0f0h	; 673f  ................................
	defb 000h,0ffh,0ffh,085h,000h,004h,00fh,0f0h,00fh,0f0h,083h,000h,005h,0ffh,0f0h,000h,000h,0ffh,085h,000h,001h,0ffh,087h,000h,007h,0ffh,000h,000h,00fh,0f0h,000h,00fh	; 675f  ................................
	defb 084h,0ffh,082h,000h,008h,00fh,0f0h,00fh,0f0h,000h,0ffh,0ffh,0f0h,0a3h,000h,001h,0ffh,086h,000h,082h,0ffh,001h,0f0h,086h,000h,003h,00fh,0ffh,0f0h,087h,000h,001h	; 677f  ................................
	defb 0ffh,085h,000h,002h,00fh,0f0h,085h,000h,003h,00fh,0f0h,0ffh,085h,000h,00ch,00fh,0f0h,00fh,0f0h,000h,000h,00fh,0ffh,0f0h,000h,000h,0ffh,085h,000h,001h,0ffh,087h	; 679f  ................................
	defb 000h,001h,0ffh,085h,000h,001h,0ffh,083h,000h,006h,0ffh,000h,000h,00fh,0f0h,0ffh,083h,000h,002h,0ffh,0f0h,0a2h,000h,002h,00fh,0f0h,084h,000h,005h,00fh,0ffh,0f0h	; 67bf  ................................
	defb 00fh,0f0h,086h,000h,003h,0ffh,000h,0ffh,086h,000h,002h,00fh,0f0h,085h,000h,002h,00fh,0f0h,085h,000h,003h,0ffh,000h,0ffh,085h,000h,00eh,0ffh,000h,000h,0ffh,000h	; 67df  ................................
	defb 000h,0ffh,00fh,0f0h,000h,000h,0ffh,000h,0ffh,083h,000h,001h,0ffh,087h,000h,001h,0ffh,085h,000h,001h,0ffh,087h,000h,082h,0ffh,083h,000h,005h,00fh,0f0h,000h,0ffh	; 67ff  ................................
	defb 0ffh,09fh,000h,002h,00fh,0f0h,087h,000h,002h,00fh,0f0h,085h,000h,005h,00fh,0f0h,000h,00fh,0f0h,085h,000h,001h,0ffh,086h,000h,002h,00fh,0f0h,085h,000h,001h,0ffh	; 681f  ................................
	defb 086h,000h,00fh,00fh,0f0h,000h,000h,00fh,0f0h,000h,000h,00fh,0f0h,000h,000h,0ffh,00fh,0f0h,083h,000h,002h,00fh,0f0h,086h,000h,001h,0ffh,085h,000h,001h,0ffh,087h	; 683f  ................................
	defb 000h,002h,0ffh,0f0h,085h,000h,004h,00fh,0f0h,00fh,0f0h,09eh,000h,001h,0ffh,088h,000h,002h,00fh,0f0h,084h,000h,002h,00fh,0ffh,083h,000h,001h,0ffh,084h,000h,002h	; 685f  ................................
	defb 0ffh,0f0h,086h,000h,002h,00fh,0f0h,085h,000h,008h,0ffh,000h,000h,00fh,0f0h,000h,000h,0ffh,084h,000h,009h,0ffh,000h,000h,0ffh,0f0h,000h,000h,00fh,0ffh,085h,000h	; 687f  ................................
	defb 083h,0ffh,084h,000h,001h,0ffh,085h,000h,002h,00fh,0ffh,086h,000h,002h,00fh,0ffh,085h,000h,004h,00fh,0f0h,00fh,0f0h,09ch,000h,003h,00fh,0ffh,0f0h,088h,000h,002h	; 689f  ................................
	defb 00fh,0f0h,083h,000h,002h,00fh,0ffh,084h,000h,006h,00fh,0f0h,000h,00fh,0ffh,0f0h,087h,000h,082h,0ffh,085h,000h,001h,00fh,083h,0ffh,082h,000h,002h,00fh,0f0h,084h	; 68bf  ................................
	defb 000h,005h,00fh,0f0h,000h,00fh,0f0h,090h,000h,001h,0ffh,086h,000h,004h,00fh,0ffh,0ffh,0f0h,08ah,000h,004h,00fh,0f0h,00fh,0f0h,0cch,000h,001h,0ffh,086h,000h,001h	; 68df  ................................
	defb 0ffh,093h,000h,001h,0ffh,095h,000h,082h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0abh,000h,002h,00fh,0f0h,0a9h,000h	; 68ff  ................................
	defb 004h,00fh,0ffh,0ffh,0f0h,0d2h,000h,001h,0ffh,093h,000h,001h,0ffh,086h,000h,004h,00fh,0ffh,0ffh,0f0h,084h,000h,002h,00fh,0ffh,087h,000h,002h,00fh,0f0h,084h,000h	; 691f  ................................
	defb 001h,0ffh,08eh,000h,088h,0ffh,082h,000h,002h,00fh,0ffh,0ach,000h,001h,00fh,085h,0ffh,001h,0f0h,08ah,000h,085h,0ffh,001h,0f0h,084h,000h,001h,0ffh,085h,000h,006h	; 693f  ................................
	defb 00fh,0ffh,000h,000h,0ffh,0f0h,084h,000h,003h,0ffh,00fh,0f0h,085h,000h,002h,00fh,0f0h,084h,000h,002h,00fh,0f0h,089h,000h,083h,0ffh,001h,0f0h,083h,000h,001h,0ffh	; 695f  ................................
	defb 087h,000h,002h,00fh,0f0h,083h,000h,002h,00fh,0f0h,0ach,000h,001h,0ffh,08eh,000h,002h,00fh,0f0h,084h,000h,084h,0ffh,082h,000h,001h,0ffh,084h,000h,007h,0ffh,000h	; 697f  ................................
	defb 00fh,0f0h,000h,0ffh,0ffh,086h,000h,002h,00fh,0f0h,084h,000h,00eh,00fh,0f0h,000h,00fh,0ffh,000h,000h,00fh,0f0h,00fh,0ffh,0f0h,0ffh,0f0h,084h,000h,001h,0ffh,087h	; 699f  ................................
	defb 000h,007h,00fh,0f0h,000h,0ffh,000h,000h,0ffh,083h,000h,001h,0ffh,0afh,000h,001h,0ffh,087h,000h,002h,00fh,0f0h,083h,000h,008h,00fh,0f0h,000h,000h,0ffh,000h,000h	; 69bf  ................................
	defb 0ffh,084h,000h,003h,0ffh,000h,000h,083h,0ffh,087h,000h,002h,00fh,0f0h,084h,000h,00dh,00fh,0ffh,00fh,0ffh,00fh,0f0h,000h,000h,0ffh,0ffh,000h,00fh,0f0h,085h,000h	; 69df  ................................
	defb 001h,0ffh,085h,000h,009h,0ffh,000h,000h,0ffh,0ffh,0f0h,000h,000h,0ffh,083h,000h,002h,00fh,0f0h,0aeh,000h,001h,0ffh,087h,000h,001h,0ffh,084h,000h,008h,00fh,0f0h	; 69ff  ................................
	defb 000h,000h,0ffh,000h,000h,0ffh,084h,000h,001h,0ffh,083h,000h,005h,0ffh,000h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,083h,000h,082h,0ffh,005h,0f0h,0ffh,000h,00fh	; 6a1f  ................................
	defb 0f0h,085h,000h,001h,0ffh,086h,000h,082h,0ffh,084h,000h,001h,00fh,083h,0ffh,083h,000h,002h,00fh,0f0h,084h,000h,001h,0ffh,0a1h,000h,087h,0ffh,085h,000h,002h,00fh	; 6a3f  ................................
	defb 0f0h,087h,000h,001h,0ffh,084h,000h,001h,0ffh,083h,000h,001h,0ffh,087h,000h,009h,0ffh,000h,000h,00fh,0f0h,0ffh,0f0h,000h,0ffh,084h,000h,002h,00fh,0f0h,083h,000h	; 6a5f  ................................
	defb 007h,00fh,0ffh,0ffh,0f0h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,086h,000h,003h,0ffh,00fh,0ffh,086h,000h,001h,0ffh,083h,000h,002h,00fh,0f0h,084h,000h,001h,0ffh	; 6a7f  ................................
	defb 0a4h,000h,001h,0ffh,088h,000h,002h,00fh,0f0h,086h,000h,002h,00fh,0f0h,083h,000h,006h,0ffh,0f0h,000h,000h,00fh,0f0h,086h,000h,00ah,0ffh,0f0h,000h,000h,00fh,0ffh	; 6a9f  ................................
	defb 0f0h,0ffh,0ffh,0f0h,084h,000h,082h,0ffh,084h,000h,006h,00fh,0ffh,000h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,086h,000h,004h,0ffh,000h,00fh,0f0h,085h,000h,006h	; 6abf  ................................
	defb 00fh,0f0h,000h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,0a3h,000h,001h,0ffh,088h,000h,001h,0ffh,087h,000h,002h,00fh,0f0h,087h,000h,002h,00fh,0f0h,084h,000h,003h	; 6adf  ................................
	defb 00fh,0ffh,0f0h,083h,000h,005h,0ffh,000h,000h,0ffh,0f0h,085h,000h,082h,0ffh,084h,000h,005h,0ffh,0f0h,000h,000h,0ffh,085h,000h,001h,0ffh,087h,000h,004h,0ffh,000h	; 6aff  ................................
	defb 000h,0ffh,085h,000h,006h,00fh,0f0h,000h,000h,00fh,0f0h,084h,000h,002h,00fh,0f0h,0a3h,000h,001h,0ffh,087h,000h,002h,0ffh,0f0h,087h,000h,001h,0ffh,088h,000h,001h	; 6b1f  ................................
	defb 0ffh,084h,000h,002h,00fh,0ffh,084h,000h,005h,00fh,0f0h,000h,0ffh,0ffh,085h,000h,004h,00fh,0f0h,00fh,0f0h,083h,000h,005h,0ffh,0f0h,000h,000h,0ffh,085h,000h,001h	; 6b3f  ................................
	defb 0ffh,087h,000h,007h,0ffh,000h,000h,00fh,0f0h,000h,00fh,084h,0ffh,082h,000h,008h,00fh,0f0h,00fh,0f0h,000h,0ffh,0ffh,0f0h,0a3h,000h,001h,0ffh,086h,000h,082h,0ffh	; 6b5f  ................................
	defb 001h,0f0h,086h,000h,003h,00fh,0ffh,0f0h,087h,000h,001h,0ffh,084h,000h,001h,0ffh,087h,000h,003h,00fh,0f0h,0ffh,085h,000h,00ch,00fh,0f0h,00fh,0f0h,000h,000h,00fh	; 6b7f  ................................
	defb 0ffh,0f0h,000h,000h,0ffh,085h,000h,001h,0ffh,087h,000h,001h,0ffh,085h,000h,001h,0ffh,083h,000h,006h,0ffh,000h,000h,00fh,0f0h,0ffh,083h,000h,002h,0ffh,0f0h,0a2h	; 6b9f  ................................
	defb 000h,002h,00fh,0f0h,084h,000h,005h,00fh,0ffh,0f0h,00fh,0f0h,086h,000h,003h,0ffh,000h,0ffh,086h,000h,002h,00fh,0f0h,083h,000h,002h,00fh,0f0h,087h,000h,003h,0ffh	; 6bbf  ................................
	defb 000h,0ffh,085h,000h,00eh,0ffh,000h,000h,0ffh,000h,000h,0ffh,00fh,0f0h,000h,000h,0ffh,000h,0ffh,083h,000h,001h,0ffh,087h,000h,001h,0ffh,085h,000h,001h,0ffh,087h	; 6bdf  ................................
	defb 000h,082h,0ffh,083h,000h,005h,00fh,0f0h,000h,0ffh,0ffh,09fh,000h,002h,00fh,0f0h,087h,000h,002h,00fh,0f0h,085h,000h,005h,00fh,0f0h,000h,00fh,0f0h,085h,000h,001h	; 6bff  ................................
	defb 0ffh,084h,000h,002h,00fh,0f0h,087h,000h,001h,0ffh,086h,000h,00fh,00fh,0f0h,000h,000h,00fh,0f0h,000h,000h,00fh,0f0h,000h,000h,0ffh,00fh,0f0h,083h,000h,002h,00fh	; 6c1f  ................................
	defb 0f0h,086h,000h,001h,0ffh,085h,000h,001h,0ffh,087h,000h,002h,0ffh,0f0h,085h,000h,004h,00fh,0f0h,00fh,0f0h,09eh,000h,001h,0ffh,088h,000h,002h,00fh,0f0h,084h,000h	; 6c3f  ................................
	defb 002h,00fh,0ffh,083h,000h,001h,0ffh,084h,000h,002h,0ffh,0f0h,084h,000h,001h,0ffh,088h,000h,008h,0ffh,000h,000h,00fh,0f0h,000h,000h,0ffh,084h,000h,009h,0ffh,000h	; 6c5f  ................................
	defb 000h,0ffh,0f0h,000h,000h,00fh,0ffh,085h,000h,083h,0ffh,084h,000h,001h,0ffh,085h,000h,002h,00fh,0ffh,086h,000h,002h,00fh,0ffh,085h,000h,004h,00fh,0f0h,00fh,0f0h	; 6c7f  ................................
	defb 09ch,000h,003h,00fh,0ffh,0f0h,088h,000h,002h,00fh,0f0h,083h,000h,002h,00fh,0ffh,084h,000h,006h,00fh,0f0h,000h,00fh,0ffh,0f0h,085h,000h,086h,0ffh,083h,000h,001h	; 6c9f  ................................
	defb 00fh,083h,0ffh,082h,000h,002h,00fh,0f0h,084h,000h,005h,00fh,0f0h,000h,00fh,0f0h,090h,000h,001h,0ffh,086h,000h,004h,00fh,0ffh,0ffh,0f0h,08ah,000h,004h,00fh,0f0h	; 6cbf  ................................
	defb 00fh,0f0h,0cch,000h,001h,0ffh,086h,000h,001h,0ffh,093h,000h,001h,0ffh,095h,000h,082h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6cdf  ................................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,09dh,000h,000h	; 6cff  .....................

; ----------------------------------------------------------------------
; DATOS restos_serie: Lo que hubiera en la memoria: casi todo ceros
;   0x6d14..0x6e00  (236 bytes)
DATA_restos_serie:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h	; 6d34  ................
	defb 0c6h,035h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d44  .5..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6da4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6db4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6dd4  ................
	defb 000h,000h,00ah,000h,0c7h,035h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6de4  .....5..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6df4  ............

# ¿Sabrías hacer un programa que muestre una animación en el display de 7 segmentos en la que
# sólo hay un único segmento encendido cada vez, que va recorriendo el perímetro en sentido horario?
# Primero se enciende el segmento a, luego el b, luego el c... y finalmente el f (el g no se enciende nunca).
# Se repite en un bucle infinito. Usa sólo las instrucciones que conocemos hasta el momento


	.eqv E1 0
	.eqv E2 4
	.eqv E3 8
	.eqv E4 0xC
	.eqv E5 0x10
	.eqv E6 0x14

	
	.eqv DIG1 0x01
	.eqv DIG2 0x02
	.eqv DIG3 0x04
	.eqv DIG4 0x08
	.eqv DIG5 0x10
	.eqv DIG6 0x20

	
	.eqv DISPLAY 0xFFFF0010
	
	.data
tabla:	.word DIG1, DIG2, DIG3, DIG4, DIG5, DIG6
	
	.text
	
	# En la memoria esta la informacion para dibujar numeros
	la x5, tabla
	
	# A parte inicializamos la direccion del display de 7 segmentos
	li x8, DISPLAY
	
	# Cargamos los datos de la memora en diferentes registros
	lw x10, E1(x5)
	lw x11, E2(x5)
	lw x12, E3(x5)
	lw x13, E4(x5)
	lw x14, E5(x5)
	lw x15, E6(x5)

	
	#Enviamos los datos de la memorua a la direccion del display
	#En el display no estamos usando diferentes posiciones, por eso queda como 0()
bucle:
	sw x10, 0(x8)
	sw x11, 0(x8)
	sw x12, 0(x8)
	sw x13, 0(x8)
	sw x14, 0(x8)
	sw x15, 0(x8)

	
	b bucle

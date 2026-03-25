# Escribe un programa que saque por el display de 7 segmentos derecho una cuenta atrás: 9, 8, 7....0 
# al llegar a 0 volverá otra vez mostrar el 9 y repetir la cuenta atrás indefinidamente (bucle infinito). 
# Simula tu programa sin poner breakpoints, pero a baja velocidad, para que puedas ver la cuenta en acción

.eqv E1 0
	.eqv E2 4
	.eqv E3 8
	.eqv E4 0xC
	.eqv E5 0x10
	.eqv E6 0x14
	.eqv E7 0x18
	.eqv E8 0x1C
	.eqv E9 0x20
	.eqv E10 0x24

	
	.eqv DIG1 0x06
	.eqv DIG2 0x5B
	.eqv DIG3 0x4F
	.eqv DIG4 0x66
	.eqv DIG5 0x6D
	.eqv DIG6 0x7D
	.eqv DIG7 0x07
	.eqv DIG8 0x7F
	.eqv DIG9 0x6F
	.eqv DIG0 0x3F

	
	.eqv DISPLAY 0xFFFF0010
	
	.data
tabla:	.word DIG1, DIG2, DIG3, DIG4, DIG5, DIG6, DIG7, DIG8, DIG9, DIG0
	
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
	lw x16, E7(x5)
	lw x17, E8(x5)
	lw x18, E9(x5)
	lw x19, E10(x5)
	
bucle:
	#Enviamos los datos de la memorua a la direccion del display
	#En el display no estamos usando diferentes posiciones, por eso queda como 0()
	sw x18, 0(x8)
	sw x17, 0(x8)
	sw x16, 0(x8)
	sw x15, 0(x8)
	sw x14, 0(x8)
	sw x13, 0(x8)
	sw x12, 0(x8)
	sw x11, 0(x8)
	sw x10, 0(x8)
	sw x19, 0(x8)
	
	
	b bucle
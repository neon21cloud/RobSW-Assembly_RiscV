# Escribe un programa, similar al del ejercicio 2, donde se defina una tabla con 4 palabras,
# accesible mediante los identificadores E1, E2, E3 y E4. 
# Esta tabla deberá estar inicializada con los valores que hacen aparecer los dígitos 1,2,3 y 4 
# en el display de 7 segmentos (calculados en el ejericico anterior). 
# El valor de estos dígitos estará definido también con identificadores: DIG1, DIG2, DIG3 y DIG4

# El programa leerá cada uno de estos valores de la tabla y los enviará al display, 
# uno detrás de otro, de forma que al simularlo paso a paso veremos los dígitos 1,2,3 y 4



	.eqv E1 0
	.eqv E2 4
	.eqv E3 8
	.eqv E4 0xC
	
	.eqv DIG1 0x06
	.eqv DIG2 0x5B
	.eqv DIG3 0x4F
	.eqv DIG4 0x66
	
	.eqv DISPLAY 0xFFFF0010
	
	.data
tabla:	.word DIG1, DIG2, DIG3, DIG4
	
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
	
	#Enviamos los datos de la memorua a la direccion del display
	#En el display no estamos usando diferentes posiciones, por eso queda como 0()
	sw x10, 0(x8)
	sw x11, 0(x8)
	sw x12, 0(x8)
	sw x13, 0(x8)
	
	
	#-- Terminar
	li a7, 10
	ecall
	
	
	
	
	
	
	
	
	
# -- Cadena introducida por el usuario
# -- Cadena definida en tiempo de ejecución

	
	.eqv PRINTSTRING 4
	.eqv READSTRING 8
	.eqv ESPACIO 18
	.eqv EXIT 10
	
	.data
	
	#Por no ser una cadena constante, no usamos .string
	#Pero podemos reservar un maximo espacio - un numero de bytes - para alamcenar la cadena
	
CAD1:	.space ESPACIO
CAD2:	.string "Introduzca su nombre de usuario:"


	.text
	
	# Pedir nombre al usuario
	la a0, CAD2			#Direccion
	li a7, PRINTSTRING		#Llamada al sistema
	ecall
	
	# ¿Como lees la cadena que han introducido otros?
	# Readstring lee parametros de la consola y lo introduce en el espacio reservado de memoria, 
	# separado por \n (enter)
	la a0, CAD1
	li a1, ESPACIO
	li a7, READSTRING
	ecall
	
	# Imprimir su nombre
	la a0, CAD1
	li a7, PRINTSTRING
	ecall
	
	
	# Terminar
	li a7, EXIT
	ecall
	
	

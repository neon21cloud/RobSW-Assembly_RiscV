#-- ejemplo de lectura, modificacion y escritura de una variable de memoria


#-------------------------------------------------------------------------------------
	.data
	
v1:	.word 0xCAFEBACA
	
#-------------------------------------------------------------------------------------	
	.text
	
#-------------------------------------------------------------------------------------
	
	# Acceder a la variable:
	#-- Se mete en un registro la dirección de memoria de esa variable
	#-- (Usar etiquetas si no está claro cual es)
	
	#Meter direccion de variable en x5 
	#-- (con la etiqueta sería la x6, v1 (load address)
	
	li x6, 0x10010000 
	
	# Esta pseudo intrucción se divide en dos instrucciones.
	# Como el valor de la dirección es de 32 bits, el codigo maquina resultante es de 32 bits tambien
	# No hay espacio para la instrucción que la va a asignar
	# la instrucción lui 20MSB la divide y la addi 12LSB la asigna
	
#-------------------------------------------------------------------------------------
	
	#Leer la variable (Cargar Palabra (Load Word))
	
	lw x5, 0(x6)

#-------------------------------------------------------------------------------------

	#Manipulación intermedia (incremento en uno)
	
	addi x5, x5, 1

#-------------------------------------------------------------------------------------	
	
	#Almacenar x5 (palabra ahora cambiada) en la variabe (Store Word)
	
	sw x5, 0(x6)

#-------------------------------------------------------------------------------------

	# Terminar
	
	li a7, 10
	ecall
	
	
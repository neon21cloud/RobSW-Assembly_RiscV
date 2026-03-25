# Escribe un programa que recorra el segmento de datos (con bucle infinito) leyendo cada palabra e imprimiéndola 
# en la consola. Inicializar el segmento de datos con los valores 1,2,3,4,5,6,7,8,9 y 10. 
# Se debe usar el caracter de salto de línea para separar los valores impresos en la consola.
# Para probar el programa baja la velocidad a 29 instrucciones/segundo o bien utiliza un Breakpoint.

	#-- Rellenando la memoria con los valores 1,2,3,4,5...
	
	
	.eqv SYCALLPRINTINT 1
	.eqv SYCALLPRINTCHAR 11

	.data
	


a:	.word 1
	.word 2
	.word 3
	.word 4
	.word 5
	.word 6
	.word 7
	.word 8
	.word 9
	.word 10


	.text
	
	# Puntero de acceso a memoria
	la t0, a
	
bucle:
	
	#-- Cargo la info del puntero en t1
	lw t1, 0(t0)
		
	#-- Servicio de impresión de un entero
	mv a0, t1
	li a7, SYCALLPRINTINT
	ecall
	
	#-- Ahora salto de linea
	li a0, '\n'
	li a7, SYCALLPRINTCHAR
	ecall
	
	#Aumentamos el registro donde esta la dirección de memoria
	#de 4 en 4 porque sabemos que las instrucciones están alineadas
	addi t0, t0, 4
	
	b bucle
	


	


	

	
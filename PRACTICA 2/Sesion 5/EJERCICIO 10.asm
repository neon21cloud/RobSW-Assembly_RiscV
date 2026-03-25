# Modifica el programa del ejercicio 7 para que se impriman los valores del segmento de datos en hexadecimal
# usando el servicio PrintHex. 
# Incializa el segmento de datos con las palabras: 10,11,12,13,14,15,127,255,0x00FABADA, 0xCAFEBACA


	.eqv SYCALLPRINTCHAR 11
	.eqv SYCALLPRINTHEX 34

	.data
	


a:	.word 10
	.word 11
	.word 12
	.word 13
	.word 14
	.word 15
	.word 127
	.word 255
	.word 0x00FABADA
	.word 0xCAFEBACA


	.text
	
	# Puntero de acceso a memoria
	la t0, a
	
bucle:
	
	#-- Cargo la info del puntero en t1
	lw t1, 0(t0)
		
	#-- Servicio de impresión de un entero
	mv a0, t1
	li a7, SYCALLPRINTHEX
	ecall
	
	#-- Ahora salto de linea
	li a0, '\n'
	li a7, SYCALLPRINTCHAR
	ecall
	
	#Aumentamos el registro donde esta la dirección de memoria
	#de 4 en 4 porque sabemos que las instrucciones están alineadas
	addi t0, t0, 4
	
	b bucle


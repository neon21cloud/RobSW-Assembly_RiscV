# -- Lectura de l a primera fila del teclado hexadecimal

	.eqv EXIT 10
	.eqv BASE 0xFFFF0010
	.text


	li t0, BASE
	
bucle:	
	# -- Selecciona fila 1
	li t1, 1 # -- El fabricante dice que para ir a la fila uno pongas un 1
	sb t1, 2(t0) # El teclado esta en la dirección 0xFFFF0012
	
	# -- Lee la tecla
	lb t2, 4(t0) # La salida del teclado esta en la dirección 0xFFFF0014


b bucle



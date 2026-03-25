# Escribe un programa que genere este patrón de acceso a memoria en el visualizar de memoria :smiley:

	.data	
check:

	.text
	
	la x5, check
	
	# NO usamos lw porque no es necesario, no estamos devolviendo un valor a la dirección de check
	li x10, 1 
	
	
	# Cada cuadrado es una palabra, y en cada línea hay 16 palabras: 16 * 4 = 64 bytes.
	# En hexadecimal se vería así	
	
	sw x10, 0x48(x5)
	sw x10, 0x50(x5)
	sw x10, 0x88(x5)
	sw x10, 0x90(x5)
	
	sw x10, 0x104(x5)
	sw x10, 0x114(x5)
	
	sw x10, 0x148(x5)
	sw x10, 0x14C(x5)
	sw x10, 0x150(x5)
	
	
	li a7, 10
	ecall
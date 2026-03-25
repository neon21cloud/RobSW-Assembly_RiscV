# Escribe un programa para leer un caracter usando el servicio ReadChar.
# El programa se ejecuta en un bucle infinito. Lee el carácter, lo incrementa en una unidad ,
# lo imprime en la consola (es un cifrado muy simple) e imprime un salto de línea.


	.eqv SYCALLPRINTCHAR 11
	.eqv SYCALLREADCHAR 12

	.text 
	

bucle:	
	li a7, SYCALLREADCHAR
	ecall
	# char en a0
		
	addi a0, a0, 1
	#char incrementado
	
	li a7, SYCALLPRINTCHAR
	ecall
	#char impreso

	#-- Imprimir un salto de linea
	li a0, 10 #'\n'
	li a7, SYCALLPRINTCHAR
	ecall
		

	b bucle
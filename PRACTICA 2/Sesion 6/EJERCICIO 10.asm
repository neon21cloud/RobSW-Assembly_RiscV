# Escribe un programa para leer el código de cualquiera de las teclas de la primera fila del teclado hexadecimal. 
# Este código se debe escribir en el puerto de salida del display de 7 segmentos izquierdo.

	
	.include "Servicios.asm"
	
	.text


	li t0, BASE
	
bucle:	
	# -- Selecciona fila 1
	li t1, 1 # -- El fabricante dice que para ir a la fila uno pongas un 1
	sb t1, 2(t0) # El teclado esta en la dirección 0xFFFF0012
	
	# -- Lee la tecla
	lb t2, 4(t0) # La salida del teclado esta en la dirección 0xFFFF0014

	# -- Mostrar el byte
	sb t2, 1(t0)
	
b bucle

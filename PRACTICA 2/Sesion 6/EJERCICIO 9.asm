# Escribir un programa que defina dos contadores, uno inicializado a 0 y otro inicializado a 1. 
# Los valores de estos contadores se escribirán en los puertos de salida del display derecho y el izquierdo,
# respectivamente (recordar que son bytes). Luego se incrementan los contadores y se repite en un bucle infinito.

	.include "Servicios.asm"
	
	
	.text

	li t0, 0
	li t1, 1
	
	li t2, BASE
	
bucle:
	
	# -- Display derecho
	sb t0, 0(t2)
	
	# -- Display izquierdo
	sb t1, 1(t2)
	
	#-- estoy inicializado, ahora avanzo
	addi t0, t0, 1
	addi t1, t1, 1
	

	b bucle

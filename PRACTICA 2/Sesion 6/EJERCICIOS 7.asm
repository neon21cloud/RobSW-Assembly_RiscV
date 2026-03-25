#Escribir un programa para hacer un cifrado simple de la cadena definida en tiempo de compilación "Hola\n". 
#Primero se imprime el mensaje original: "Hola".
#A continuación se incrementan los 4 caracteres en una unidad 1 (sin hacer bucles, porque todavía no sabemos).
#Finalmente se imprime la cadena resultante, que ya está cifrada. En la consola deberá aparecer:



	.include "Servicios.asm"
	
	.data
CAD:	.string "Hola\n"

	.text
	
	#-- Imprimir la cadena original
	la a0, CAD
	li a7, PRINT_STRING
	ecall
	
	#-- Guardamos en un registro temporal el caracter que queremos introducir
	#-- Le hacemos un store en la posicion en el que lo queremos meter
	lb t0, 0(a0)
	addi t0, t0, 1
	sb t0, 0(a0)
	
	lb t0, 1(a0)
	addi t0, t0, 1
	sb t0, 1(a0)
	
	lb t0, 2(a0)
	addi t0, t0, 1
	sb t0, 2(a0)
	
	lb t0, 3(a0)
	addi t0, t0, 1
	sb t0, 3(a0)
	
	
	#-- Imprimir la cadena modificada
	la a0, CAD
	li a7, PRINT_STRING
	ecall
		
	
	li, a7, EXIT
	ecall
	
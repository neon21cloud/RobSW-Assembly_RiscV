# Escribe un programa en el que se defina la cadena "Hola\n" en tiempo de compilación. 
# El programa la imprimirá en la consola.
# A continuación accederá a memoria y cambiará el carácter 'a' por una 'i', e imprimirá la nueva cadena.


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
	li t0, 'i'
	sb t0,	3(a0)
	
	#-- Imprimir la cadena modificada
	la a0, CAD
	li a7, PRINT_STRING
	ecall
	
	
	li, a7, EXIT
	ecall

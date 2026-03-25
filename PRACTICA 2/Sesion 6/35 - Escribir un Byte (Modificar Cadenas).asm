# -- Las cadenas no dejan de ser secuencias de bytes en la memoria asi que
# -- tenemos que aprender a leerlos y a modificar bytes en la memoria (load byte y store byte; lb y sb)


	.eqv EXIT 10
	.eqv PRINTSTRING 4

	.data
CAD:	.string "Hola\n"

	.text

	#-- Imprimir la cadena original
	la a0, CAD
	li a7, PRINTSTRING
	ecall

	#-- Guardamos en un registro temporal el caracter que queremos introducir
	#-- Le hacemos un store en la posicion en el que lo queremos meter
	li t0, 'B'
	sb t0,	0(a0)
	
	#-- Imprimir la cadena modificada
	la a0, CAD
	li a7, PRINTSTRING
	ecall
	
	
	li, a7, EXIT
	ecall

# -- Las cadenas no dejan de ser secuencias de bytes en la memoria asi que
# -- tenemos que aprender a leerlos y a modificar bytes en la memoria (load byte y store byte; lb y sb)


	.eqv EXIT 10
	.eqv PRINTCHAR 11

	.data
CAD:	.string "Hola\n"

	.text

	#-- Leer el primer caracter de la cadena
	#-- load byte de t0 en su primera posicion, load word guarda una palabra entera (4 bytes)
	la, t0, CAD
	lb, t1, 0(t0)
	
	
	#-- Imprimir el primer caracter de la cadena
	mv a0, t1
	li a7, PRINTCHAR
	ecall
	
	
	li, a7, EXIT
	ecall

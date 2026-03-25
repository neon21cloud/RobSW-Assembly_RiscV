# -- .include se pone a la altura de donde pondrias .eqv (en este caso)
# -- .include "Servicios.asm"
# -- El fichero que quieras incluir tiene que estar en la misma carpeta que el que estés creando.	
	
	.eqv PRINT_INT 1
	.eqv READ_INT 5
	.eqv PRINT_CHAR 11
	.eqv READ_CHAR 12
	.eqv PRINT_STRING 4
	.eqv READ_STRING 8
	.eqv PRINT_INTHEX 34
	.eqv EXIT 10
	
	.eqv BASE 0xFFFF0010 # -- Direccion de memorua más baja donde está el display derecho
# Escribe un programa que saque un mensaje pidiendo al usuario que entre un texto: "Introduce un texto: ", 
# el usuario lo introduce y se almacena en una cadena en memoria.
# A continuación se escribe el mensaje "Esto es lo que has escrito: ".
# En la siguiente línea debe aparecer el texto introducido por el usuario

	.include "Servicios.asm"
	.eqv ESPACIO 72
	.data
	

CAD1:	.string "Introduce un texto: "
CAD2: 	.string "Esto es lo que has escrito: "

LINE:	.space ESPACIO
	
	.text
	
	#Cadena1
	la a0, CAD1
	li a7, PRINT_STRING
	ecall
	
	#Lectura y almacen de lo escrito
	la a0, LINE
	li a1, ESPACIO
	li a7, READ_STRING
	ecall
	
	#Cadena2
	la a0, CAD2
	li a7, PRINT_STRING
	ecall
	
	#Devolución de lo escrito
	la a0, LINE
	li a7, PRINT_STRING
	ecall
	
	#Fin
	li, a7, EXIT
	ecall
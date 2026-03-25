# Escribe un programa que realice la suma de dos números enteros que se piden al
# usuario. El programa imprimirá el mensaje correspondiente en cada momento, informando al usuario de lo que debe hacer:
# "Introduce primer numero", "Introduce el segundo numero", y "La suma es: "

	.include "Servicios.asm"
	.data

CAD1:	.string "Introduce primer numero: "
CAD2: 	.string "Introduce el segundo numero: "
CAD3:	.string "La suma es: "
	
	.text
	
	# Muestro el mensaje, leo el numero y almaceno en un temporal 
	
	la a0, CAD1
	li a7, PRINT_STRING
	ecall
	
	li a7, READ_INT
	ecall
	mv t1, a0


	# Muestro el segundo mensaje, leo el numero y almaceno en un temporal 
	
	la a0, CAD2
	li a7, PRINT_STRING
	ecall

	li a7, READ_INT
	ecall
	mv t2, a0
	
	
	# Muestro el tercer mensaje, sumo los numeros y muestro el resultado 
	
	la a0, CAD3
	li a7, PRINT_STRING
	ecall
	
	add t3, t1, t2
	
	mv a0, t3
	li a7, PRINT_INT
	ecall
	
	
	#Termino					
	li a7,10
	ecall
# Escribe un programa que defina las dos cadenas siguientes: "Hola\n" y "Adios\n" en tiempo de compilación,
# y que las imprima por la consola, de manera independiente (primero una cadena y luego la otra)

	.include "Servicios.asm"
	.data
	

CAD1:	.string "Hola\n" 
CAD2: 	.string "Adios\n"

	
	.text
	
	#Cargamos en a0 la direccion de la cadena a imprimir
	la a0, CAD1
	#llamar al permiso print string del sistema operativo
	li a7, PRINT_STRING
	ecall
	

	#Cargamos en a0 la direccion de la cadena a imprimir
	la a0, CAD2
	#llamar al permiso print string del sistema operativo
	li a7, PRINT_STRING
	ecall
	
						
	li a7,10
	ecall
# -- Definir cadenas de caractéres
# -- Se almacena en .data


	.eqv EXIT 10
	.eqv PRINTSTRING 4
	.data
	
	#Su directiva es string u .asciz
	#Define una cadena de caracteres que termina con un \0 (Para seoarar una cedena de otra)
	
CAD1:	.string "Estoy en clase boys" 
 	.string "Aun me quedan 3095234 practicas"

	# -- Las cadenas constantes estan definidas en tiempo de compilacion, antes de ejecutar el programa
	
	
	.text
	
	#Cargamos en a0 la direccion de la cadena a imprimir
	la a0, CAD1
	#llamar al permiso print string del sistema operativo
	li a7, PRINTSTRING
	ecall
	
	
	li a7,10
	ecall
	

# -- Llegados a este punto ya entendemos por completo el primer programa que vimos: Hola Mundo

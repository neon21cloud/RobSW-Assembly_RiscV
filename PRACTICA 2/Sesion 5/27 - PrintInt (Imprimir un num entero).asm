#-- Imprimir un numero entero en la consola	
	
	
	
	
	.eqv SYSCALLEXIT 10
	.eqv SYCALLPRINTINT 1


	.text 
	
	#-- Servicio de impresión de un entero
	li a0, 200
	li a7, SYCALLPRINTINT
	ecall
	
	
	
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
# Escribe un programa que realice la suma de dos números enteros introducidos por el teclado.
# Se introducen los dos números y se muestra el resultado de la suma en la consola.
# Intenta usar buenas prácticas de programación.
# Activa los diálogos emergentes para la introducción de datos

# Prueba el programa ejecutándolo desde la línea de comandos directamente




	.eqv SYSCALLEXIT 10
	.eqv SYCALLREADINT 5
	.eqv SYCALLPRINTINT 1


	.text 
	
	#-- Pedir un numero al usuario
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	mv t0, a0
	
	
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	mv t1, a0
	
	
	add t2, t0, t1


	#-- Servicio de impresión de un entero
	mv a0, t2
	li a7, SYCALLPRINTINT
	ecall	

		
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
	
	
	
	
	
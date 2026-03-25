#-- Ejemplo de escritura de un valor en el puerto de salida de los LEDS


	# CONSTANTES
	# (NO son necesarias paro mejoran la legibilidad del programa)
	
	.eqv VALOR 0xAA
	.eqv DIRECCIONLED 0xFFFF0000
		

	.text
	
	
	#-- El puerto de salida está en la posición 0xFFFF0000
	# x5 tiene esa dirección
	li x5, DIRECCIONLED
	
	#-- No usamos lw porque no estamos cargando nada de .data
	#x6 tiene ese valor
	li x6, VALOR
	
	#-- Almacenar el valor de x6 en la dirección de datos de x5
	sw x6, 0(x5)
	
	
	li a7, 10
	ecall
	

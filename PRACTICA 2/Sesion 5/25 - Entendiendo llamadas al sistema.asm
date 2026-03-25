#-- Plantilla de nuestro programae estandar
#-- Ejemplo del servicio exit



	#-- Código del sevicio exit del sistema operativo
	
	.eqv SYSCALLEXIT 10


	.text #PUNTO DE ENTRADA
	
	
	#-- El programa realiza su tarea
	  
	#-- Terminamos y devolvemos el control al sistema operativo
	
	
	li a7, SYSCALLEXIT #PUNTO DE SALIDA
	ecall
# Escribe un programa que pida al usuario cuatro valores enteros y los deposite consecutivamente en el segmento de datos. 
# Luego los debe leer de memoria e imprimirlos en la consola. Tras cada número se debe sacar una coma "," por la consola.
# Todavía no sabemos hacer bucles, así que las escrituras y las lecturas se hacen para las 4 posiciones de memoria,
# una detrás de otra

# Para probarlo, bajar la velocidad a 29 instrucciones por segundo.
# De esta forma podrás ver de manera interactiva cómo se van situando los valores en sus posiciones de memoria 
# correspondientes


	.eqv SYSCALLEXIT 10
	.eqv SYCALLREADINT 5
	.eqv SYCALLPRINTINT 1
	.eqv SYCALLPRINTCHAR 11
	
	.eqv E1 0
	.eqv E2 4
	.eqv E3 8
	.eqv E4 0xC

	.eqv COMA 44 #coma en ascii
	
	# COMO HABLA DE VARIABLES NECESITAMOS ACCESO A LA MEMORIA
	
	.data
a:	.word 0


	.text
	
	
	la t0, a #t0 = direccion de 'a'

	#-----------------------------------------------
	
	
	#-- Pedir un numero al usuario
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	#-- Lo muevo a t1 y lo almaceno en la direccion de memoria
	mv t1, a0
	sw t1, E1(t0)
	
	#-- Lo a a0 y lo imprimo
	mv a0, t1
	li a7, SYCALLPRINTINT
	ecall
	
	#-- Ahora imprimo una coma
	li a0, COMA
	li a7, SYCALLPRINTCHAR
	ecall
	
	
	
	
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	mv t1, a0
	sw t1, E2(t0)
	
	mv a0, t1
	li a7, SYCALLPRINTINT
	ecall
	
	li a0, COMA
	li a7, SYCALLPRINTCHAR
	ecall
	
	
	
	
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	mv t1, a0
	sw t1, E3(t0)
	
	mv a0, t1
	li a7, SYCALLPRINTINT
	ecall
	
	li a0, COMA
	li a7, SYCALLPRINTCHAR
	ecall
	
	
	
	
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	mv t1, a0
	sw t1, E4(t0)
		
	mv a0, t1
	li a7, SYCALLPRINTINT
	ecall
	
	
	
	
	#-----------------------------------------------
				
		
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
	
	
	
	#-----------------------------------------------

	#otra manera de hacerlo es no imprimirlos nada mas recibirlos,
	#y luego volver a descargar todo de la memoria y ya imprimirlo
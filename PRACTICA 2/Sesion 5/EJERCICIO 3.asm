# Modifica el programa anterior para que los valores leidos se almacenen primero en las variables a y b. 
# Después se debe realizar la suma leyendo estas variables
# depositar el resultado en la variable f y finalmente imprimirlo por la cosola. 


# Usa como único puntero para acceder a las tres variables el registro s0. 
# Ejecutar el programa y comprobar que las variables contienen los valores correctos,
# y que la suma es la que aparece en la consola.


	.eqv SYSCALLEXIT 10
	.eqv SYCALLREADINT 5
	.eqv SYCALLPRINTINT 1
	
	.eqv E1 0
	.eqv E2 4
	.eqv E3 8

	# COMO HABLA DE VARIABLES NECESITAMOS ACCESO A LA MEMORIA
	
	.data
a:	.word 0
b:	.word 0
f:	.word 0
	
	.text 
	.text
	
	
	la t0, a #t0 = direccion de 'a'
	
	lw t1, E1(t0) #a = t1 = 0
	lw t2, E2(t0) #b = t2 = 0
	lw t3, E3(t0) #f = t3 = 0
	#-----------------------------------------------
	
	
	#-- Pedir un numero al usuario
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	mv t1, a0
	
	
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	
	mv t2, a0
	
	
	add t3, t1, t2
	#-----------------------------------------------
	
	
	#--Cargo todo en la memoria
	sw t1, E1(t0)
	sw t2, E2(t0)
	sw t3, E3(t0)
	#-----------------------------------------------
	
	
	#-- Servicio de impresión de un entero
	mv a0, t3
	li a7, SYCALLPRINTINT
	ecall
	#-----------------------------------------------
				
		
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
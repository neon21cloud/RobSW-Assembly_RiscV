# Escribe un programa para pedir al usuario las 3 variables a,b y c, y calcular la expresión 
# f = (2*a - b) + c - 1 (es la misma expresión del ejercicio 1). 
# El resultado se imprime en la consola. No hace falta almacenar a,b, y f en memoria.
# Usar registros temporales



	.eqv SYSCALLEXIT 10
	.eqv SYCALLREADINT 5
	.eqv SYCALLPRINTINT 1


	.text 
	
	#-- Pedir numeros al usuario
	li a7, SYCALLREADINT
	ecall
	
	mv t0, a0
	
	
	li a7, SYCALLREADINT
	ecall
	
	mv t1, a0
	
	li a7, SYCALLREADINT
	ecall
	
	mv t2, a0


	#-- f = (2*a - b) + c - 1	
	add t3, t0, t0
	sub t4, t3, t1
	addi t5, t2, -1
	add t6, t4, t5
	
	
	#-- Servicio de impresión de un entero
	mv a0, t6
	li a7, SYCALLPRINTINT
	ecall	

		
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
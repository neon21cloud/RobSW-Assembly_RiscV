# Escribe el programa del cálculo de la secuencia de Fibonacci , que ya has hecho en otros ejericicios,
# pero usando los registros con nombres ABI e imprimiendo cada término por la consola,
# separados por el carácter ','.
# No hay que imprimir los dos términos iniciales de fibonacci


	.eqv SYCALLPRINTINT 1
	.eqv SYCALLPRINTCHAR 11
	
	.eqv E1 0
	.eqv E2 4
	.eqv E3 8
 	.eqv COMA 44 #coma en ascii
	
	
	.data
	
	#-- Valores iniciales de la secuencia de fibonacci
fib0:	.word 0
fib1: 	.word 1


	.text
	
	la t0, fib0
	
	lw t4, E1(t0)  
	lw t5, E2(t0)

	
	#--Si quisiera imprimir los dos primeros terminos lo haria aqui
	
	
bucle:
	#-- Obtener el siguiente termino de Fibonacci
	add t6, t4, t5  
	
	#-- Almacenarlo en la memoria
	sw t6, E3(t0)
	
	#-- Servicio de impresión de un entero
	mv a0, t6
	li a7, SYCALLPRINTINT
	ecall
	
	#-- Ahora imprimo una coma
	li a0, COMA
	li a7, SYCALLPRINTCHAR
	ecall
	
	
	#-- Incrementar el puntero t0 para apuntar a la siguiente palabra
	addi t0, t0, 4
	
	#-- Actulizar los terminos anteriores de fibonacci
	mv t4, t5
	mv t5, t6
	
	b bucle
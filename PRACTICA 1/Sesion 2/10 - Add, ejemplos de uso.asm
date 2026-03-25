#-- Ejemplos de uso de la instrucción add

	.text
	
	#-- inicializamos registros
	addi x3, x0, 3
	addi x4, x0, 4
	
	#-- vamos a sumar dos registros
	#.. a x5 vamos a poner el resultado de poner x3 y x4
	add x5, x3, x4
	
	#-- vamos a hacer una transferencia
	#-- x5 = x6
	add x6, x5, x0
	
	#-- vamos a incrementar x6 la cantidad indicada por el registro x3
	add x6, x6, x3
	
	#-- vamos a multiplicar por 2; una suma de algo por si mismo
	add x7, x6, x6
	
	#-- tambien puedes multiplicar por dos un registro y dejarlo en el mismo
	add x7, x7, x7
	
	
	
	
	
	
	
	
	
	
	
	li a7, 10
	ecall
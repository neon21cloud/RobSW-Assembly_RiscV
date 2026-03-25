#-- Escribe un programa que implemente f = (a + b + c) - [(d - a) + (e + 3) - 30]
#-- Con a=2, b=4, c=6, d=8, e=10

	.text
	
	# inicializamos
	
	addi x1, x0, 2
	addi x2, x0, 4
	addi x3, x0, 6
	addi x4, x0, 8
	addi x5, x0, 10
	
	
	#expresión general 
	
	# (a + b + c) guardado en x6
	add x6, x1, x2
	add x6, x6, x3
	
	# (d - a) guardado en x7
	sub x7, x4, x1 
	
	# (e + 3) guardado en x8
	addi x8, x5, 3
	
	# [(d - a) + (e + 3) - 30] guardado en x9
	add x9, x7, x8
	addi x9, x9, -30
	
	# (a + b + c) - [(d - a) + (e + 3) - 30] guardado en x10
	sub x10, x6, x9
	
	
	# Terminamos
	
	li a7, 10
	ecall
	
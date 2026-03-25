
	.text

	# inicia x3 a 10	
	addi x3, x0, 10
	addi x5, x0, 5
a:
	# resta 1 a x3 
	addi x3,x3,-1
	
	# bgt es como un bucle limitado
	# repetir hasta que x3 valga lo asignado a Rs 
	# recuerda Rd, Rs, Valor (Rd = Rs + Valor)
	bgt x3,x5, a
	
	
	# terminar	
	li a7, 10
	ecall

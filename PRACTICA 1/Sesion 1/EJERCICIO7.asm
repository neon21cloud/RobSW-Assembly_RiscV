.text
	
	# inicializa valores
	addi x17, x0, 10
	addi x12, x0, 8
	addi x7, x0, 0
a:
	# resta 1 al registro 17
	# cuando el registro 17 llegue a 0, terminar
	# mientras, a x7 le sumas el valor que tenga x12
	beq x17,x0,fin
	add x7, x7, x12
	addi x17, x17, -1
	
	b a
	
fin:
	li a7, 10
	ecall

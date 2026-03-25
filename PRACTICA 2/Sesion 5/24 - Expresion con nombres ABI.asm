#-- Implementar una expresion matematica
#.. f = (a - b) + (c + 5)

#-- Probar por ejemplo para a = 1, b = 2  y c = 3

	.text
	
	li t0, 1
	li t1, 2
	li t2, 3
	
	sub t3, t0, t1
	addi t4, t2, 5
	sub t5, t3, t4
	
	
	li a7, 10
	ecall

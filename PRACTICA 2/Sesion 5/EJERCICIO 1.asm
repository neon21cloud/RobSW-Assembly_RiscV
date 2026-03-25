# Escribe un programa para calcular la expresión f = (2*a - b) + c - 1.
# Utiliza los registros con sus nombres de la ABI de RISC-V. 
# Evalúa la expresión para a = 10, b = 20 y c = 30, y comprueba que el resultado es correcto



	.eqv SYSCALLEXIT 10
	
	.text
	
	li t0, 10
	li t1, 20
	li t2, 30
	
	
	add t3, t0, t0
	sub t4, t3, t1
	addi t5, t2, -1
	add t6, t4, t5
	
	
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
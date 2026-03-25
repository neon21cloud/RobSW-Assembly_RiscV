# el registro x3 tome los valores 0,1,2,3,4,5...,
# el x4 0,3,6,9,12,15...
# y el x5 0,5,10,15,20,25.... indefinidamente.


.text

	addi x3, x0, 0
	addi x4, x0, 0
	addi x5, x0, 0

bucle:

	#-- estoy inicializado, ahora avanzo
	addi x3, x3, 1
	addi x4, x4, 3
	addi x5, x5, 5

	b bucle
	
	li a7, 10
	ecall
	
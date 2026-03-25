#  el programa del contador 
# para que se incremente el registro x5 de dos en dos.


	.text


	addi x5, x0, 0

bucle:

	#-- estoy inicializado, ahora avanzo
	addi x5, x5, 2

	b bucle
	
	li a7, 10
	ecall
 
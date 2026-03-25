#-- Programa contador
#-- El registro x5 se incremeta indefinidamente
#-- En el registro x6 se suma de dos en dos


	.text
	
	#-- Inicializar el registro x5 y x6 a 0
	addi x5, x0, 0
	addi x6, x0, 0
	
bucle:	

	#-- Incrementar el registro x5 en una unidad
	#-- x5 = x5 + 1
	#-- x6 = x6 + 2
	addi x5, x5, 1  
	addi x6, x6, 2
	
	#-- Repetir indefinidamente		
	b bucle
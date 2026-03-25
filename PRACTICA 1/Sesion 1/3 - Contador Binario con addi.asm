# -- Programa contador
# -- Usaos como contador el registro por ejemplo x5
# -- x5 se incrementa indefinidamente

	.text
	
	#-- x5 = 0
	addi x5, x0, 0

bucle:	
	#-- x5 = x5 + 1
	addi x5, x5, 1
	
	#-- Repetir la instrucción indefinidamente
	#-- b significa branch, es un salto
	b bucle
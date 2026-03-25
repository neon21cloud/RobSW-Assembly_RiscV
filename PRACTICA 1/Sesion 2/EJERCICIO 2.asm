#-- Programa para calcular la suma de los números enteros: 1+2+3+4+5+...

	.text

	addi x5, x0, 0
	addi x6, x0, 0
	
bucle:
	#-- Incrementar contador principal
	addi x5, x5, 2   #-- x5 = x5 + 2
	
	#-- Obtener termino i-simo
	add x6, x6, x5  #-- x6 = x6 + x5
	
	b bucle
	
	
#-- Tiene 5 instrucciones en código máquina
#-- ocupa 20 bytes (5*4)


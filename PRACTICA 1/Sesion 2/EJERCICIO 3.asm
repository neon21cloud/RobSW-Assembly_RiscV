#-- Calcular la sucesion de fibonacci y guardarla en el registro x7
#-- f_{n}=f_{{n-1}}+f_{{n-2}}
#-- n = 0, 1, 1, 2, 3, 5, 8, 13, 21, ...


	.text
	
	addi x5, x0, 0 # n1 = 0 = a
	addi x6, x0, 1 # n2 = 1 = b

	

	# Codigo para calcular la expresion generica

	
bucle:	
	add x7, x5, x6 #-- suma = n1 + n2    -----   (a + b) en x7
	add x5, x6, x0 #-- n1 = n2           -----   (a = b) 
	add x6, x7, x0 #-- n2 = suma         -----   (b = x7)

	b bucle
	

#-- Tiene 6 instrucciones en código máquina
#-- Ocupa 24 Bytes

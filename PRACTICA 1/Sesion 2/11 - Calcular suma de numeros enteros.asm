#-- Calcular suma de numeros enteros 1 + 2 + 3 + ...
#-- Usamos el registro x5 como contador
#-- Dejamos el resultado en x6
#-- En cada vuelta de bucle dejamos el valor de de x5 a la suma acumulada en x6

	.text
	
	# inicializamos a cero
	addi x5, x0, 0
	addi x6, x0, 0
	
	# bucle principal

bucle:
	# x5 = x5 + 1
	addi x5, x5, 1
	
	# Calcular suma acumulada
	# x6 = x6 + x5
	add x6, x6, x5
	
	# Repetir bucle
	b bucle
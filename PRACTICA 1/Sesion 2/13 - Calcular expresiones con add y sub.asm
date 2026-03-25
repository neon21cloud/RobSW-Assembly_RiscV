#-- Ahora ya podemos crear expresiones con add y sub
#-- Sin embargo no funciona igual que una expresión de alto nive.
#-- Hay que ir paso a paso

#-- En un compilador, esto es lo que ocurre cuando le metes una expresión de alto nivel

#-- partes de la expresion que quieres calcular
#-- asignas a cara variable un registro

#-- f = (a+b) - c + d + 50
#-- a=1; b=2; c=3; d=4

	.text
	
	addi x5, x0, 1 #-- a 
	addi x6, x0, 2 #-- b
	addi x7, x0, 3 #-- c
	addi x8, x0, 4 #-- d
	
	
	# Codigo para calcular la expresion generica
	
	add x9, x5, x6 #-- (a + b) en x9
	sub x9, x9, x7 #-- (a + b) - c y lo dejamos en x9
	add x9, x9, x8 #-- (a + b) - c + d y lo dejamos en x9
	addi x10, x9, 50 #-- (a + b) - c + d +50 y lo metemos en x10
	
	# Terminamos
	
	li a7, 10
	ecall
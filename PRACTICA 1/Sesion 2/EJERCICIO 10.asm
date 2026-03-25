# -- Escribe un programa en ensamblador que calcule esta expresión:
# -- f = (d - c) + 15 - (a + b)

#-- a = 1, 2, 3, 4, 5....
#-- b = 2, 3, 4, 5, 6 ....
#-- c = 3, 4, 5, 6, 7 ....
#-- d = 4, 5, 6, 7, 8 ....

# Así, en la primera iteración se calcula f para los valores: 
# a=1, b=2, c=3, d=4. En la siguiente para a=2, b=3, c=4, d=5...

# ¿Cuánto vale la expresión en la iteración 10?


	.text
	
	addi x5, x0, 1
	addi x6, x0, 2
	addi x7, x0, 3
	addi x8, x0, 4
	
bucle:
 	#-- Expresión general
 	
 	# (d-c) 
 	sub x9, x8, x7
 	
 	# (a+b)
 	add x10, x5, x6
 	
 	# (d-c) + 15
 	addi x9, x9, 15 
 	
 	# (d-c) + 15 -(a+b)
 	sub x11, x9, x10
 	
 	
 	#-- a=b; b=c; c=d; d incrementa en 1
 	add x5, x6, x0
 	add x6, x7, x0
 	add x7, x8, x0
 	addi x8, x8, 1
 	
 	
 	b bucle 
 	   
# Escribe un programa que defina la variable contador cuyo valor inicial esté dado por el identificador INICIO.
# Dentro de un bucle infinito se incrementará esta varible en la cantidad indicada por el identificador INC. 
# Para comprobar su funcionamiento usa los valores de INICIO = 100 e INC=10. 
# No olvides colocar un Breakpoint en el bucle infinito, o bien ejecutarlo paso a paso

	
	.eqv INICIO 100
	.eqv INC 10
	
	.data
	
contador: 
	 .word INICIO
	
	
	.text
	
	la x5, contador
	
	lw x6, 0(x5)
	
bucle:	addi x6, x6, INC

	sw x6, 0(x5)
	
	b bucle
#-- De nuevo nuestro programa contador, pero ahora con muchas etiquetas


	.text

	
	#-- Inicializar el registro x5 y x6 a 0	
inicio:
hola:
	addi x5, x0, 0
	
etiqueta1:
	addi x6, x0, 0
	
	
	
	#-- Incrementar x5 en 1 y x6 en 2
bucle:	
	addi x5, x5, 1  
	
etiqueta2:
	addi x6, x6, 2
	
	
	
	#-- Repetir indefinidamente		
	b bucle
	
fin:


#-- Cada etiqueta se corresponde con una instrucción (symbol table)
#-- Podemos utilizar todas las etiquetas que queramos, otra cosa es que las usemos o no
#-- Podemos poner varias etiquetas para la misma instrucción; ambas hacen referencia a la misma instrucción
#-- En este caso solo se utiliza la etiqueta bucle
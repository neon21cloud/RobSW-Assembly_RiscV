#-- En nuestro programa contador
#-- Vamos a ver que hace una etiqueta

	.text
	
	addi x5, x0, 0
	
bucle:	

	#-- La etiqueta no es ninguna instrucción
	#-- Identificador con el nombre que queramos seguido de dos puntos
	#-- La etiqueta indica la dirección de la siguiente instrución
	#-- Las etiquetas son simpre direcciones de memoria
	#-- El programa ensamblador realiza esta traduccion

	addi x5, x5, 1  
	
	#-- Repetir indefinidamente		
	b bucle
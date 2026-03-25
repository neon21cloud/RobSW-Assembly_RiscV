#-- Ejemplo de uso del segmento de datos
#-- Almacenar palabras en el segmento de datos

	.data
	
	#Igual que .text te dice que lo que viene a continuacion son instrucciones
	#que se depositan en el segmento de codigo,
	
	#.data dice que lo que viene a continuacion son variables
	#que se depositan en el segmento de datos
	

a:	.word 0xBEBECAFE, 1, 2
b:	.word 0xFACEB00C, 0xABCDEF01
c:



	.text

codigo:	
	li a7, 10
	ecall
#¿Cual es el tamaño total en bytes de los datos almacenados en el segmento de datos? 9 = 5 (4 + \0) + 4

#¿Cuántas palabras del segmento de datos se están usando?
#En total los datos ocupan 3 palabras, aunque de la última sólo se usa un bytes

#¿Cuales son los bytes almacenados?
#'1','2','3','4','\0',0xAA,0xBB,0xCC, 0xDD

#Ejecuta el programa. ¿Qué ocurre?


#Soluciona el error, pero sólo modificando el segmento de datos
#A partir del código original, soluciona el error pero sólo modificando el segmento de código	
	
	.data
	
	.string "1234"
	
	# .align 2
v1:	.byte 0xAA
	.byte 0xBB
	.byte 0xCC
	.byte 0xDD
	
	.text
	
	la t0, v1
	lw t1, 0(t0)
	
	li a7,10
	ecall
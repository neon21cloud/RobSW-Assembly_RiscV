# Analiza el siguiente programa	
	
	.data
	
a:
b:
	.word 1,2,3,4
c:
	.word 10
	.word 20
d:	.word 30
e:

	.text
	
	li a7, 10
	ecall 
	
	
# ¿Cuántas palabras hay almacenadas en el segmento de datos? 7
# ¿Cuántos bytes ocupa el segmento de datos? 7 * 4 = 28
# ¿Cuántos bytes ocupa el programa? 2 * 4 = 8
# Escribe en una tabla las direcciones de las etiquetas:
# ¿Qué palabra hay almacenada en la dirección 0x10010014? 20

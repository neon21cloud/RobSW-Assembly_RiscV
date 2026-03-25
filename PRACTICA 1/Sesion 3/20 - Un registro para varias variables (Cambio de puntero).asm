#-- Suma de dos variabels
#-- El resultado se deposita en memoria

#-- v3 = v1 + v2

	.data
	
v1:	.word 1
v2:	.word 2
v3:	.word 0 

	
	.text
	
	#-- Mismo ejemplo que el anterior pero esta vez usaremos un registro para todo
	la x5, v1
	
	#-- Como sabemos que las variables están alineadas y que son contiguas, podemos cambiar el puntero
	lw x10, 0(x5)
	lw x11, 4(x5)
	
	add x12, x10, x11
	
	#-- Lo mismo hacemos para depositar el resultado
	sw x12, 0(x5)
	
	#-- De esta manera el mismo programa es más corto (menos instrucciones) por lo tanto más óptimo
	
	li a7, 10
	ecall
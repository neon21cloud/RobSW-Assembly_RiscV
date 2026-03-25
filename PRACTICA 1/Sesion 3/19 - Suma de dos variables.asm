#-- Suma de dos variabels
#-- El resultado se deposita en memoria

#-- v3 = v1 + v2

	.data
	
v1:	.word 1
v2:	.word 2
v3:	.word 0 

	
	.text
	
	la x5, v1
	la x6, v2
	la x7, v3
	
	lw x10, 0(x5)
	lw x11, 0(x6)
	
	add x12, x10, x11
	
	sw x12, 0(x7)
	
	li a7, 10
	ecall
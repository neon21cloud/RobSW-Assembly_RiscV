#Escribe un programa (expresion.s) que calcule la siguiente expresión: f = (a + b + c) - (d - 3). 
#Implementa la expresión tal cual, sin hacer simplificaciones y respetando la prioridad de los paréntesis
#Las variables a,b,c,d y f están en la memoria, inicializadas con los valores -5, 2, 30, 5 y 0 respectivamente.
#El resultado final se debe depositar en la variable f

#Ensámblalo y comprueba que el valor calculado en la variable f es correcto

#¿Cuántos bytes ocupa el programa? 13 * 4 = 52 Bytes

#¿En qué dirección de memoria está almacenada la variable f 0x10010010


	.data
a:	.word -5
b:	.word 2
c:	.word 30
d:	.word 5
f:	.word 0
	
	.text
	
	la x5, a
	
	lw x10, 0(x5)
	lw x11, 4(x5)
	lw x12, 8(x5)
	lw x13, 12(x5)
	lw x14, 16(x5)
	
	
	add x15, x10, x11 # (a+b)
	add x16, x15, x12 # (a+b+c)
	addi x17, x13, -3 # (d-3)
	sub x14, x16, x17 # (a + b + c) - (d - 3) = f
	
	
	sw x14, 16(x5)
	
	
	li a7, 10
	ecall



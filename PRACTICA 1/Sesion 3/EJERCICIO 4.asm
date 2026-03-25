#Escribe un programa en ensamblador (vardir.s) que defina 4 variables: a,b,c y d inicializadas a 0. 
#Debe cargar en los registros x5,x6,x7 y x8 las direcciones 
#de cada una de ellas usando 4 pseudoinstrucciones la

#Ensambla el programa. Abre la tabla de símbolos y comprueba que 
#en los registros x5-x8 se han cargado las direcciones de las variables a-d respectivamente

#¿Cuántos bytes ocupa el programa? 10 * 4 = 40


	.data
a:	.word 0
b:	.word 0
c:	.word 0
d:	.word 0
	
	
	.text
	
	la x5, a
	la x6, b
	la x7, c
	la x8, d
	
	
	li a7, 10
	ecall
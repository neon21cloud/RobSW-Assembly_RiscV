#-- Programa hola mundo en RISC-V, lenguaje ensamblador
#-- Esto son comentarios
#-- \n es un salto de linea
	.data
str:	.asciz "Ou mama \n"
	
	.text
	
main:	
	
	la a0, str
	li a7, 4   
	ecall
	
	li a7, 10
	ecall
	
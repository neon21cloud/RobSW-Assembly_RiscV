# Modifica el programa del ejercicio 4 para que el valor del contador se envíe a la dirección 0xFFFF0010 
# donde se encuentra el Display de 7 segmentos. Haz que el valor inicial sea de 0, y el incremento de 1.
# Lanza el display en el simulador y conéctalo. 
# Simula el programa (no olvides el Breakpoint o bien bajar la velocidad de la ejecución).
 
# Observa lo que aparece en el display.
# ¿Qué valores del contador hace que aparezcan dígitos o letras reconocibles en el display?
# (hay 128 combinaciones posibles, 2 elevado a 7, sin tener en cuenta el punto)


	.eqv INICIO 0
	.eqv INC 1
	.eqv SEG 0xFFFF0010
	
	.data
	
contador: 
	 .word INICIO
	
	
	.text
	
	# Asignar registro al LED
	li x7, SEG
	
	# Caragar contador
	la x5, contador
	
	lw x6, 0(x5)
	
	
bucle:	addi x6, x6, INC

	#enviar a 0xFFFF0000
	sw x6, 0(x7)
	
	b bucle
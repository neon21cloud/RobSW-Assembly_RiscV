# Modifica el programa del contador del ejercicio 1 para que en vez de almacenar
# la cuenta en la variale contador, se envíe por el puerto de salida de la dirección 0xFFFF0000. 
# Símulalo, coloca un Breakpoint en el bucle principal, y 
# comprueba que en esa dirección se van almacenando los valores de contador

# Si este programa se ejecutase en el RISC-V real se vería la cuenta en binario en los LEDs 
# (Bueno, en realidad habría que añadir una pausa para ralentizar el micro, pero ya veremos cómo se hace)



	.eqv INICIO 100
	.eqv INC 10
	.eqv LED 0xFFFF0000
	
	.data
	
contador: 
	 .word INICIO
	
	
	.text
	
	# Asignar registro al LED
	li x7, LED
	
	# Caragar contador
	la x5, contador
	
	lw x6, 0(x5)
	
	
bucle:	addi x6, x6, INC

	#enviar a 0xFFFF0000
	sw x6, 0(x7)
	
	b bucle
	
	
	
# Escribe un programa (fibonacci.s) que calcule la sucesión de Fibonacci.
# En las variables fib0 y fib1 se deben almacenar los valores iniciales: 0 y 1 
# y a partir de ellos se calculan el resto de los términos de la sucesión, 
# que se irán almacenando en palabras consecutivas de la memoria

# El cálculo se realiza indefinidamente, usando un bucle infinito. 
# Para probarlo coloca un Breakpoint y ejecuta el programa manualmente para comprobar que 
# en la memoria aparecen los términos de la sucesión

# Quita el breakpoint y dale a ejecutar... (Deja configurada el simulador para funcionar a la máxima velocidad).
# Espera unos 10 segundos. ¿Qué sucede? ¿Sabrías explicar qué ha pasado?
# Da error una vez se llena la memoria


	.data
	
	#-- Valores iniciales de la secuencia de fibonacci
fib0:	.word 0
fib1: 	.word 1


	.text
	
	la x5, fib0
	
	lw x10, 0(x5)  
	lw x11, 4(x5)
	
	#-- x5 es el puntero hacia el siguiente termino de fibonacci en memoria 
	# addi x5, x5, 8 ****
	
bucle:
	#-- Obtener el siguiente termino de Fibonacci
	add x12, x10, x11  
	
	#-- Almacenarlo en la memoria, en la direccion apuntada por x5 
	#sw x12, 0(x5) ****
	sw x12, 8(x5)
	
	#-- Incrementar el puntero x5 para apuntar a la siguiente palabra
	addi x5, x5, 4
	
	#-- Actulizar los terminos anteriores de fibonacci
	mv x10, x11
	mv x11, x12
	
	b bucle
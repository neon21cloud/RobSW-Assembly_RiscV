# Escribe un programa que muestre por el display de 7-segmentos derecho el dígito 3. 
# Utiliza un identificador para este valor que hace aparecer un 3. 
# Obtén los valores para que aparezca uno 1, 2 y 4


	.eqv DISPLAY 0xFFFF0010
	.eqv VALOR 0x4F  #3 -- 1: 0x06 ; -- 2: 0x5B ; -- 4: 0x66
	
	
	.text
	
	li x5, DISPLAY
	
	li x6, VALOR
	
	sw x6 0(x5)
	
	# Si queremos implementarlo en una FPGA real, como no tienemos SO
	# Creamos un bucle infinito (No es necesario para este simulador)
	
stop:	b stop


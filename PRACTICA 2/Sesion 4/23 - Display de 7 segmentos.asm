#-- Ejemplo de manejo del dispay de 7 segmentos (derecho)
#-- Leyendo el manual vemos que la dirección de mapeo es oxFFFF0010


	.eqv DISPLAY 0xFFFF0010
	.eqv VALOR 0xFF  #Lamp Test: Encendemos todo para ver si hay algo fundido
	
	
	.text
	
	li x5, DISPLAY
	
	li x6, VALOR
	
	sw x6 0(x5)
	
	# Si queremos implementarlo en una FPGA real, como no tienemos SO
	# Creamos un bucle infinito (No es necesario para este simulador)
	
stop:	b stop
	
	
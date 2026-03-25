# Necesitamos crear un programa que acceda a esas posiciones 1, 4,5 y 8 del segmento de datos, y sólo a esas, 
# escribiendo el valor 0xAA5555AA en ellas

	.data
	
check:

	.text
	
	la x5, check
	
	# NO usamos lw porque no es necesario, no estamos devolviendo un valor a la dirección de check
	li x10, 0xAA5555AA  
	
	sw x10, 0(x5)
	sw x10, 12(x5)
	sw x10, 16(x5)
	sw x10, 28(x5)
	
	
	
	li a7, 10
	ecall

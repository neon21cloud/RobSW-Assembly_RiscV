# -- Uso de los fdos displays
# -- Sacar el numero 73 por ellos

	.eqv EXIT 10
	.eqv BASE 0xFFFF0010 # -- Direccion de memorua más baja donde está el display derecho
	.eqv TRES 0x4F 
	.eqv SIETE 0x07
	
	.text
	# -- t0 es un puntero hacia la dirección base
	li t0, BASE
	
	# -- Display derecho
	li t1, TRES
	sb t1, 0(t0)
	
	# -- Display izquierdo
	li t1, SIETE
	sb t1, 1(t0)
	
	
	li a7, EXIT
	ecall
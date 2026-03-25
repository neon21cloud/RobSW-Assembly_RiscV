# ¿Que expresión obtienes del siguiente programa?
.text
	
	addi x5, x0, 3  # a
	addi x6, x0, 5  # b
	addi x7, x0, 7  # c
	addi x8, x0, 9  # d
	
	# cálculo de la expresión
	
	sub x9, x7, x8  # c-d
	add x6, x6, x6  # b+b
	add x6, x6, x6  # 2b+b+b 
	sub x9, x6, x9  # 4b- (c-d) 
	add x5, x5, x5  # a+a 
	add x5, x5, x9  # [2a + 4b- (c-d)]
	addi x10, x5, 15 # f = [2a + 4b- (c-d)] + 15

	#-- Terminar
	li a7, 10
	ecall 
	
	
#Se prueba para los valores inicializados arriba
#El resultado es 43
#0x00400015 tiene el valor 03, ya que RISC-V se basa en Little Endian
#El programa ocupa 13*4 = 5 52 Bytes de memoria
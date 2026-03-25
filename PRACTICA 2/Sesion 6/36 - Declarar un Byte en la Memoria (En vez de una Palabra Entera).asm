#-- En vez de .string usas .byte
	
	
	.data
	
CAD:	.byte 0xAA, 0xFB
	# .byte 0x00
	.byte 0xDD	
	
	
	.text
	
	#-- Imprimir la cadena 
	la a0, CAD
	li a7, 4
	ecall
	
	li, a7, 10
	ecall
	
	
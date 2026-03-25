# -- Alineaciónd e los diferentes tipos de estrucuras de datos en las posiciones de memoria
	
	.eqv EXIT 10
	
	.data
	
a:	.word 0xBEBECAFE
b:	.half 0xCACA
c:	.byte 0xAA

	
	.align 2
d:	.byte 1
	.byte 2
	.byte 3
	.byte 4
	
		
	.text
	
	la t0, d
	lw t1, 0(t0)
	addi t1, t1, 1
	sw  t1, 0(t0)

	
	
	
	
	li a7, EXIT
	ecall
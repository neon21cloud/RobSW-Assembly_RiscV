#-- ¿Qué dirección le corresponde a cada etiqueta en este programa?. Completa la tabla

	.text 
	
ini:				#0x00400000
a:				#0x00400000
	addi x5, x5, 3  
	addi x6, x6, 5  
	addi x7, x7, 7 
b:				#0x0040000c
	addi x8, x8, 9  
		
	sub x9, x7, x8   
	add x6, x6, x6  
	add x6, x6, x6
c:   				#0x0040001c
	sub x9, x6, x9  
	add x5, x5, x5  
	add x5, x5, x9
d:				#0x00400028
	addi x10, x5, 15 
	
	li a7, 10
fin:	ecall			#0x00400030
last:				#0x00400034
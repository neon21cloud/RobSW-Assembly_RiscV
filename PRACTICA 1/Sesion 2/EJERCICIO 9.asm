#-- Sabiendo que la etiqueta b tiene el valor 0x00502020. 
#-- ¿Cual es el valor del resto de etiquetas de este fragmento de programa?


b:				#0x00502020
	addi x8, x8, 9  	#...20
		
	sub x9, x7, x8   	#...24
	add x6, x6, x6  	#...28
	add x6, x6, x6		#...2c
c:   				#0x00502030
	sub x9, x6, x9  	#...30
	add x5, x5, x5  	#...34
	add x5, x5, x9		#...38
d:   				#0x0050203c
	addi x10, x5, 15 	#...3c
	
	li a7, 10		#...40
fin:	ecall			#0x00502044
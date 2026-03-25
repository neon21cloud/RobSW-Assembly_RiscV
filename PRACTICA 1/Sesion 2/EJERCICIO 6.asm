#-- ¿Cual es el código máquina de las siguientes instrucciones?
#--   addi x0, x0, 0
#--   addi x0, x0, 0xFA

	.text
P1:	
	addi x0, x0, 0       # 0x00000013
	addi x0, x0, 0xFA    # 0x0fa00013
	
P2:	
	#-- ¿Cuál crees que sería el código máquina de la instrucción addi x0, x0, 0xBB?
	addi x0, x0, 0xBB    # 0x0bb00013
	
P3:	
	#-- Obtén el código máquina de estas instrucciones. 
	#-- Escríbelas en binario y marca los bits que sean diferentes en ambas

	addi x0, x1, 0	     # 0x00008013 El bit diferente es el 15 
	addi x0, x2, 0	     # 0x00010013 El bit diferente es el 16
	
	# -- 0x00008013 --> 0000 0000 0000 0000 1000 0000 0001 0011
	# -- 0x00010013 --> 0000 0000 0000 0001 0000 0000 0001 0011
	
	# -- se lee en esta dirección <----------------------------
	
P4:	
	#-- Repite el punto anterior pero con estas dos instrucciones.
	#-- ¿Qué bits son diferentes?. ¿Podrías deducir en qué bits de la instrucción 
	#-- en código máquina se codifica el número de registro?
	
	addi x0, x0, 0       # 0x00000013 Los bits diferente es el 7-11
	addi x31, x0, 0      # 0x00000f93 Los bits diferente es el 7-11
	
	# -- 0x00000013 --> 0000 0000 0000 0000 0000 0000 0001 0011
	# -- 0x00000F93 --> 0000 0000 0000 0000 0000 1111 1001 0011
	
	# El registro x0 tiene los 5 bits 7-11 a 0
	# El registro x31 tiene los 5 bits 7-11 a 1
	
	
	
	
	
	
	
	
	
	
	
	


	.eqv SYSCALLEXIT 10
	.eqv SYCALLPRINTCHAR 11


	.text 
	
	#-- Imprimir un caracter ascii
	#-- en codigo ascii el 65 es la A mayuscula
	li a0, 65 #'A'
	li a7, SYCALLPRINTCHAR
	ecall
	
	#-- Imprimir un salto de linea
	li a0, 10 #'\n'
	li a7, SYCALLPRINTCHAR
	ecall
		
	#-- Imprimir la B
	li a0, 66 #'B'
	li a7, SYCALLPRINTCHAR
	ecall
	
	#-- El codigo ascii puedes encontrarlo en internet o el terminal con el comando ascii
	#-- Pero para evitarlo, podemos poner los caracteres entre comillas y el ensamblador se encarga del resto
	
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
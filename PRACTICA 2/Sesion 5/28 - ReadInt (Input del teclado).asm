	

	
	.eqv SYSCALLEXIT 10
	.eqv SYCALLREADINT 5


	.text 
	
	#-- Pedir un numero al usuario
	li a7, SYCALLREADINT
	ecall
	#-- Se que el número devuelto se almacena en a0
	#-- El cursor en la pantalla parpadeante indica que el sistema espara un input
	
	
	#-- Servicio de terminar
	li a7, SYSCALLEXIT
	ecall
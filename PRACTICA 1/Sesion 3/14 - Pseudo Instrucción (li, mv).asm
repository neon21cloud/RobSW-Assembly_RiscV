#-- Prueba de las pseudo instrucciones

	.text
	
	#Inicia x5
	#-- addi x5, x0, 30
	#-- Realmente lo que estás haciendo no es cargar, sino una suma de una valor a un registro
	#-- -- x5 = x0 + 30, pero como x0 siempre es 0 entonces x5 = 30
	
	#-- En su lugar podemos utilizar la PSEUDO INSTRUCCION Load Immediate 
	#-- No es una instrucción como tal porque esta es convertida por el ensamblador
	#-- a un addi que el RISC-V pueda entender (instrucción real)
	
	li x5, 30
	
	#Transfiere a x6
	#-- add x6, x5, x0
	#-- De nuevo esta no esta transfiriendo, está haciendo una suma de registros con uno que es siempre 0
	#-- -- x6 = x5 + x0; x6 = x5
	
	# Su pPSEUDO INSTRUCCION es Move
	
	mv x6, x5
	
	#Terminar
	li a7, 10
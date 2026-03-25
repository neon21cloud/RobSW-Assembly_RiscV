# Escribe un programa que almacene, en tiempo de compilación,
# las siguientes tres cadenas en el segmento de datos: "Cadena 1", "Cadena 2" y "Cadena 3"

# ¿Cual es el contenido de la segunda palabra del segmento de datos, en ASCII?
#	1 an


# ¿Cuántos bytes del segmento de datos se están usando?
# Cada cadena tiene en total 9 bytes, y como hay 3 cadenas, nos sale un total de 9 * 3 = 27 bytes
# Hay 6 palabras completas (6 * 4 = 24 bytes) más 3 bytes de la ultima palabra. Que hacen un total de 27 bytes


	.data

 	.string "Cadena 1" 
 	.string "Cadena 2"
	.string "Cadena 3"
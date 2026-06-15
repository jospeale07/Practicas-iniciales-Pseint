Algoritmo RelojDeArena
	Definir num, d1, d2, d3, d4 Como Entero
	
	Escribir "Por favor, ingresa un número de 4 cifras:"
	Leer num
	
	// Validamos que el número tenga exactamente 4 cifras
	Si num < 1000 O num > 9999 Entonces
		Escribir "Error: El número debe tener 4 dígitos."
	Sino
		// 1. Extraer cada dígito matemáticamente
		d1 <- Trunc(num / 1000) MOD 10
		d2 <- Trunc(num / 100) MOD 10
		d3 <- Trunc(num / 10) MOD 10
		d4 <- num MOD 10
		
		// 2. Mostrar el reloj de arena con el formato solicitado
		Escribir d1, " ", d2, " ", d3, " ", d4 // Primera línea
		Escribir "  ", d2, " ", d3            // Segunda línea
		Escribir "    ", d3                  // Tercera línea
		Escribir "  ", d2, " ", d3            // Cuarta línea (igual a 2da)
		Escribir d1, " ", d2, " ", d3, " ", d4 // Quinta línea (igual a 1ra)
	FinSi
	
FinAlgoritmo

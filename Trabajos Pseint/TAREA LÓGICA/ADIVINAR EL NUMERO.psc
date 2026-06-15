Algoritmo AdivinaElNumero
    Definir secreto, intento, contador Como Entero
    secreto <- Azar(100) + 1
    contador <- 7
    
    Escribir "He pensado un número entre 1 y 100. Tienes 7 intentos."
    Si secreto mod 2 = 0 Entonces 
		Escribir "Pista: El número es PAR." 
	Sino 
		Escribir "Pista: El número es IMPAR." 
	FinSi
		
		Mientras contador > 0 Hacer
			Escribir "Intentos restantes: ", contador, ". Ingresa tu número:"
			Leer intento
			Si intento = secreto Entonces
				Escribir "¡Felicidades! Ganaste."
				contador <- 0
			Sino
				Si intento < secreto Entonces 
					Escribir "Más alto..." 
				Sino 
					Escribir "Más bajo..." 
				FinSi
					contador <- contador - 1
			FinSi
		FinMientras
			Si intento <> secreto Entonces 
				Escribir "Perdiste. El número era: ", secreto
			FinSi
FinAlgoritmo
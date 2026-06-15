Algoritmo Conversión_Temperatura
	
	Definir C , F Como Real
	
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	Escribir "[]                                                                                                  []"
	Escribir "[]                                       ¡Bienvenido/a!                                             []"
	Escribir "[]                                                                                                  []"
	Escribir "[]   Con este programa podrás hacer la conversión de grados Celsius (°C) a grados Fahrenheit (°F)   []"
	Escribir "[]                                                                                                  []"
	Escribir "[]            La fórmula utilizada para realizar este proceso es °F = ( °C * (9/5) ) + 32           []"
	Escribir "[]                                                                                                  []"
	Escribir "[]                             Pulsa cualquier tecla para continuar                                 []"
	Escribir "[]                                                                                                  []"
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	
	Esperar Tecla
	Limpiar Pantalla
	Escribir "---------------------------------------------------------------"
	Escribir "¿Qué valor de grados Celsius (°C) deseas convertir?"
	Escribir ""
	Leer C
	Escribir "---------------------------------------------------------------"
	
	F <- (C*(9/5))+32
	
	Escribir "La temperatura de " , C , "°C resulta ser " , F , "°F."  
	Escribir "---------------------------------------------------------------"
	

	Si F > 77 Entonces
		Escribir "Se encuentra por encima de la temperatura ambiente (68°F)"
		Escribir "Es un día caluroso."
		Escribir "---------------------------------------------------------------"
	SiNo
		Escribir "La temperatura es agradable"
		Escribir "¡Disfruta de tu día!"
		Escribir "---------------------------------------------------------------"
	Fin Si
		
	
FinAlgoritmo

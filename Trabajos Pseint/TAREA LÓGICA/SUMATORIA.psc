Algoritmo Sumatoria
	Definir a , b , c Como Real
	Definir i Como Entero
	
	Escribir "¡Bienvenido/a!"
	Escribir "Este es un ejercicio de sumatoria (Utiliza solo números)"
	Escribir ""
	Escribir "Ingresa un valor para la variable (a)"
	Leer a
	Escribir "---------------------------------------"
	Escribir "Ingresa un valor para la variable (b)"
	Leer b
	Escribir "---------------------------------------"
	Limpiar Pantalla
	Escribir "Calculando..."
	Escribir ""
	Escribir '['Sin Saltar
	Para i<-1 Hasta 20 Hacer
		
		Escribir Sin Saltar "="
		// Controla la velocidad de la animación (0.1 o 0.2 segundos)
		Esperar 100 Milisegundos
	FinPara
	Escribir ']'
	
	c <- a+b
	Escribir ""
	Escribir "El resultado es: " , c
	Escribir ""
	Escribir "¡Felicidades, has realizado una sumatoria!"
FinAlgoritmo

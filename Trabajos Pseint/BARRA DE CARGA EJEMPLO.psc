Algoritmo BarraDeCargaEstetica
	Definir i Como Entero
	Limpiar Pantalla
	Escribir 'Iniciando sistema, por favor espere...'
	Escribir ''
	// Dibujamos el borde de la barra
	Escribir '['Sin Saltar
	Para i<-1 Hasta 20 Hacer
		// El caracter 219 en ASCII es un bloque sólido (?)
		// Si no te funciona, puedes usar "#" o "="
		Escribir Sin Saltar ""
		// Controla la velocidad de la animación (0.1 o 0.2 segundos)
		Esperar 100 Milisegundos
	FinPara
	Escribir ']'
	Escribir ''
	Escribir '¡Carga completada con éxito!'
	Esperar 1 Segundos
FinAlgoritmo

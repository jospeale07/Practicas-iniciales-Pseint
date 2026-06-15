Algoritmo ProductoNotableSencillo
	Definir a, b, resultado Como Real
	
	Escribir "Calculadora de (a + b)^2"
	Escribir "Ingrese el valor de a:"
	Leer a
	Escribir "Ingrese el valor de b:"
	Leer b
	
	// Aplicamos la regla: cuadrado del primero + doble del primero por el segundo + cuadrado del segundo
	resultado = (a^2) + (2 * a * b) + (b^2)
	
	Escribir "El resultado del producto notable es: ", resultado
FinAlgoritmo
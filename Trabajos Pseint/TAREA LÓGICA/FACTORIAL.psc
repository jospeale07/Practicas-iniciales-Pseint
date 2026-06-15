Algoritmo Número_Factorial
	
	Definir N Como Real
	
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	Escribir "[]                                                                                                  []"
	Escribir "[]                                       ¡Bienvenido/a!                                             []"
	Escribir "[]                                                                                                  []"
	Escribir "[]      Con este programa podrás calcular el factorial (n!) de los números enteros positivos        []"
	Escribir "[]                                                                                                  []"
	Escribir "[]            El concepto que lo describe es: n! = n * (n - 1) * (n - 2) * ..... * 1                []"
	Escribir "[]                                                                                                  []"
	Escribir "[]                             Pulsa cualquier tecla para continuar                                 []"
	Escribir "[]                                                                                                  []"
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	
	
	Esperar Tecla
	Limpiar Pantalla
	Escribir "---------------------------------------------------------------------------------------------"
    Escribir 'Ingresa un número entero que no sea negativo:'
    Leer N
    Escribir "---------------------------------------------------------------------------------------------"
    // Validación de enteros y negativos
    Si N <> Trunc(N) O N < 0 Entonces
        Escribir "No se puede calcular el factorial (n!) de " , N , ", el número debe ser un entero positivo o cero."
		Escribir "---------------------------------------------------------------------------------------------"
    SiNo
        Si N > 20 Entonces 
            Escribir "Calculando..."
			
			Escribir '['Sin Saltar
			Para i<-1 Hasta 20 Hacer
				
				Escribir Sin Saltar "="
				// Controla la velocidad de la animación (0.1 o 0.2 segundos)
				Esperar 100 Milisegundos
			FinPara
			Escribir ']'
			Escribir "---------------------------------------------------------------------------------------------"
			
            Escribir "El resultado es demasiado grande para procesar."
			Escribir "Ingresa otro número."
			Escribir "---------------------------------------------------------------------------------------------"
        SiNo
			
			Escribir "Calculando..."
			
			Escribir '['Sin Saltar
			Para i<-1 Hasta 20 Hacer
				
				Escribir Sin Saltar "="
				// Controla la velocidad de la animación (0.1 o 0.2 segundos)
				Esperar 100 Milisegundos
			FinPara
			Escribir ']'
			Escribir "---------------------------------------------------------------------------------------------"
			
            r <- 1
            f <- 1
            Mientras f <= N Hacer
                r <- r * f
                f <- f + 1
            FinMientras
            Escribir 'El factorial de ', N, ' es: ', r
			Escribir "---------------------------------------------------------------------------------------------"
        FinSi
    FinSi
FinAlgoritmo

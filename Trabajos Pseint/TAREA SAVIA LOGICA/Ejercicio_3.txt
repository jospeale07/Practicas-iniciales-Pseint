Algoritmo Ejercicio_3
	
	//ID Estudiante: (ej: 27373538) - COMPLETO
	
	//Nombre completo: (ej: José Alejandro Pacheco Perdomo)
	
	//Fecha de nacimiento: (03/03/2000)
	
	//Código de materia: (ej: PAIRASIA05) 
	
	//Número de teléfono: (4241324063, 10 dígitos)

    Definir i , j , temp , TotalSuma , n , año , factorial , k Como Entero
    Definir fact Como Real 
    
	Dimension año[4], factorial[4]
	
	n<-4
	
    año[1] <- 2
    año[2] <- 0
    año[3] <- 0
    año[4] <- 0
    
	Escribir "El año es: " Sin Saltar
	Para i<-1 Hasta n Hacer
		Escribir Sin Saltar año[i]
	FinPara
	
	
    TotalSuma <- 0
    
	
    Para i <- 1 Hasta n Hacer
        fact <- 1
		
        Para k <- 1 Hasta año[i] Hacer
            fact <- fact * k
        FinPara
        
        factorial[i] <- fact
        TotalSuma <- TotalSuma + fact
    FinPara
    Escribir ""
	Escribir "-------------------------------------------"
	Escribir "El factorial es: " Sin Saltar
	Para i<-1 Hasta n Hacer
		Escribir Sin Saltar factorial[i]
	FinPara
	
	
    Para i <- 1 Hasta n-1 Hacer
        Para j <- 1 Hasta n-i Hacer
            Si factorial[j] < factorial[j+1] Entonces
				
                temp <- factorial[j]
                factorial[j] <- factorial[j+1]
                factorial[j+1] <- temp
            FinSi
        FinPara
    FinPara
    Escribir ""
	
    Escribir "-------------------------------------------"
    Escribir "Factorial ordenado de mayor a menor:"
	
	Para i<-1 Hasta n Hacer
		Escribir Sin Saltar " | " , factorial[i] , " | "
	FinPara
	
	Escribir ""
    Escribir "-------------------------------------------"
    Escribir "La suma total de todos los factoriales es: ", TotalSuma
    
FinAlgoritmo
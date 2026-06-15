Algoritmo Ejercicio_4
	
	//ID Estudiante: (ej: 27373538) - COMPLETO
	
	//Nombre completo: (ej: José Alejandro Pacheco Perdomo)
	
	//Fecha de nacimiento: (03/03/2000)
	
	//Código de materia: (ej: PAIRASIA05) 
	
	//Número de teléfono: (4241324063, 10 dígitos)

	
    Definir i , j , divisores , n Como Entero
    Definir Primo Como Logico
    
	Dimension id[8], Cifrado[8]
	
	n<-8
	
    id[1] <- 2
    id[2] <- 7
    id[3] <- 3
    id[4] <- 7
    id[5] <- 3
    id[6] <- 5
	id[7] <- 3
	id[8] <- 8
	
    Para i <- 1 Hasta n Hacer
		
        Cifrado[i] <- (id[i] * i) MOD 10
    FinPara
    
	Escribir "-------------------------------------------"

    Escribir "Vector Original: " Sin Saltar
    Para i <- 1 Hasta n Hacer
        Escribir id[i], " " Sin Saltar
    FinPara
    Escribir ""
	Escribir "-------------------------------------------"

    Escribir "Vector Cifrado:  " Sin Saltar
    Para i <- 1 Hasta n Hacer
        Escribir Cifrado[i], " " Sin Saltar
    FinPara
    Escribir ""
    Escribir "-------------------------------------------"
    
	
    Primo <- Falso
    Para i <- 1 Hasta 5 Hacer
        divisores <- 0
		
		
        Si Cifrado[i] > 1 Entonces
            Para j <- 1 Hasta Cifrado[i] Hacer
                Si Cifrado[i] MOD j = 0 Entonces
                    divisores <- divisores + 1
                FinSi
            FinPara
            
            Si divisores = 2 Entonces
                Escribir "El número ", Cifrado[i], " es primo."
                Primo <- Verdadero
				Escribir "-------------------------------------------"

            FinSi
        FinSi
    FinPara
    
    Si NO Primo Entonces
        Escribir "No se encontraron números primos en el vector cifrado."
		Escribir "-------------------------------------------"

    FinSi
    
FinAlgoritmo
Algoritmo Ejercicio_2
	
	//ID Estudiante: (ej: 27373538) - COMPLETO
	
	//Nombre completo: (ej: José Alejandro Pacheco Perdomo)
	
	//Fecha de nacimiento: (03/03/2000)
	
	//Código de materia: (ej: PAIRASIA05) 
	
	//Número de teléfono: (4241324063, 10 dígitos)
	
	
    Definir i , valorSuma , num Como Entero
	
	Dimension Nombre[5] , Apellido[5] , Suma[5]
	
    n<- 5
    
    //Nombre: aleja ( 1 , 12 , 5 , 10 , 1 )
	//Apellido: pache ( 17 , 1 , 3 , 8 , 5 )
	
    Nombre[1] <- 1  
    Nombre[2] <- 12  
    Nombre[3] <- 5 
    Nombre[4] <- 10 
    Nombre[5] <- 1 
    
    Apellido[1] <- 17 
    Apellido[2] <- 1  
    Apellido[3] <- 3 
    Apellido[4] <- 8  
    Apellido[5] <- 5 
    
	
	Para i<-1 Hasta n Hacer
		Escribir Sin Saltar " " , Nombre[i]
	FinPara
	Escribir ""
	Para i<-1 Hasta n Hacer
		Escribir Sin Saltar " " , Apellido[i]
	FinPara
	
	Escribir ""
    Escribir "Vector Suma Resultante:"
    Para i <- 1 Hasta 5 Hacer
        TotalSuma <- Nombre[i] + Apellido[i]
        
        Si TotalSuma > 26 Entonces
            TotalSuma <- TotalSuma - 26
        FinSi
        
        Suma[i] <- TotalSuma
        Escribir Sin Saltar Suma[i], " "
    FinPara
    Escribir ""
    
    Escribir "El código secreto es: Q-M-H-Q-F"
    
FinAlgoritmo

Algoritmo Ejercicio_1
	
	
//ID Estudiante: (ej: 27373538) - COMPLETO
		
//Nombre completo: (ej: José Alejandro Pacheco Perdomo)
			
//Fecha de nacimiento: (03/03/2000)
			
//Código de materia: (ej: PAIRASIA05) 
				
//Número de teléfono: (4241324063, 10 dígitos)
	
	Definir n , arr , i , temp , sumapares Como Entero
	
	n<-13
	
	Dimensionar arr[n]
	
	arr[1]<-4
	arr[2]<-2
	arr[3]<-4
	arr[4]<-1
	arr[5]<-3
	arr[6]<-2
	arr[7]<-4
	arr[8]<-0
	arr[9]<-6
	arr[10]<-3
	arr[11]<-4
	arr[12]<-2
	arr[13]<-4
	
	Escribir Sin Saltar "["
	Para i<-1 Hasta n Hacer
		Escribir Sin Saltar arr[i] 
		
		
	FinPara
	Escribir "]"
	
	Para i<-1 Hasta trunc(n/2) Hacer
		temp <- arr[i]
		arr[i] <- arr[n-i+1]
		arr[n-i+1] <- temp
		
	FinPara
	Escribir ""
	Escribir Sin Saltar "["
	Para i<-1 Hasta n Hacer
		Escribir Sin Saltar arr[i]
	FinPara
	
	Escribir "]"
	
	sumapares<-0
	Para i<-2 Hasta n Con Paso 2 Hacer
		sumapares<-sumapares+arr[i]
	FinPara
	
	Escribir ""
	Escribir "La suma de los pares es: " , sumapares
FinAlgoritmo

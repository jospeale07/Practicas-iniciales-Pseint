Algoritmo suma_pares
	//eje 4) suma de numeros pares hasta n
	definir n, suma, i como entero;
	Escribir "ingrese un numero";
	leer n;
	i=0;
	Repetir
        Escribir "Suma: ", suma, " + ", i; 
        suma = suma + i;                 
        i = i + 2;                        
    Hasta Que i > n
	
	escribir "la suma total de numeros pares es:", suma;
	
FinAlgoritmo

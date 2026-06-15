Algoritmo Entero_Positivo
    Definir num, temporal, digito, totalDigitos Como Entero
    Definir pares, impares, primos, perfectos Como Entero
    
    Escribir "Introduce un número entero positivo:"
    Leer num
    
    temporal <- abs(num) 
    totalDigitos <- 0
    pares <- 0
    impares <- 0
    primos <- 0
    perfectos <- 0
    
    Si temporal = 0 Entonces
        totalDigitos <- 1
        pares <- 1
    Sino
        Mientras temporal > 0 Hacer
            digito <- temporal % 10
            totalDigitos <- totalDigitos + 1
            
            Si digito % 2 = 0 Entonces
                pares <- pares + 1
            Sino
                impares <- impares + 1
            FinSi
            
            Si digito = 2 o digito = 3 o digito = 5 o digito = 7 Entonces
                primos <- primos + 1
            FinSi
            
            Si digito = 6 Entonces
                perfectos <- perfectos + 1
            FinSi
            
            temporal <- trunc(temporal / 10)
        FinMientras
    FinSi
    
    Escribir "--- Resultados ---"
	Escribir "---------------------------------------------------------------"
    Escribir "Total de dígitos: ", totalDigitos
	Escribir "---------------------------------------------------------------"
    Escribir "Pares: ", pares, " (", (pares/totalDigitos)*100, "%)"
	Escribir "---------------------------------------------------------------"
    Escribir "Impares: ", impares, " (", (impares/totalDigitos)*100, "%)"
	Escribir "---------------------------------------------------------------"
    Escribir "Primos: ", primos, " (", (primos/totalDigitos)*100, "%)"
	Escribir "---------------------------------------------------------------"
    Escribir "Perfectos: ", perfectos, " (", (perfectos/totalDigitos)*100, "%)"
	Escribir "---------------------------------------------------------------"
    
FinAlgoritmo

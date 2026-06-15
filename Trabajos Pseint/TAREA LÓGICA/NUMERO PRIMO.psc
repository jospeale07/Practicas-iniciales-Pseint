Algoritmo Numero_Primo
    Definir N, i, contador Como Entero
    
    Escribir "Ingresa un número entero positivo para confirmar si es primo o no:"
	Escribir ""
    Leer num
    Escribir ""
    contador <- 0
    
    // Un número primo solo es divisible por 1 y por sí mismo
    Para i <- 1 Hasta num Hacer
        Si num MOD i = 0 Entonces
            contador <- contador + 1
        FinSi
    FinPara
    
    // Si al final el contador es 2, significa que es primo
    Si contador = 2 Entonces
        Escribir num, " es un número PRIMO."
    Sino
        Escribir num, " NO es un número primo."
    FinSi
FinAlgoritmo

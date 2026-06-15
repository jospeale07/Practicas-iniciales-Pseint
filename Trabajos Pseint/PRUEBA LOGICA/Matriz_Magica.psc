Algoritmo Matriz_Magica
    Definir matriz, i, j, sumaReferencia, sumaActual Como Entero
    Definir esMagica Como Logico
    Dimension matriz[3,3]
    
    Para i <- 1 Hasta 3 Hacer
        Para j <- 1 Hasta 3 Hacer
            Escribir "Ingrese valor para posicion [", i, ",", j, "]:"
            Leer matriz[i,j]
        FinPara
    FinPara
    
    esMagica <- Verdadero
    sumaReferencia <- matriz[1,1] + matriz[1,2] + matriz[1,3]
    Escribir "----------------------------------------------------------------------------------------------------------------"
    Para i <- 1 Hasta 3 Hacer
        sumaActual <- matriz[i,1] + matriz[i,2] + matriz[i,3]
        Si sumaActual <> sumaReferencia Entonces
            Escribir "Diferencia en Fila ", i, ": suma ", sumaActual, " (esperado ", sumaReferencia, ")"
            esMagica <- Falso
        FinSi
    FinPara
    Escribir "----------------------------------------------------------------------------------------------------------------"
    Para j <- 1 Hasta 3 Hacer
        sumaActual <- matriz[1,j] + matriz[2,j] + matriz[3,j]
        Si sumaActual <> sumaReferencia Entonces
            Escribir "Diferencia en Columna ", j, ": suma ", sumaActual, " (esperado ", sumaReferencia, ")"
            esMagica <- Falso
        FinSi
    FinPara
    Escribir "----------------------------------------------------------------------------------------------------------------"
    sumaActual <- matriz[1,1] + matriz[2,2] + matriz[3,3]
    Si sumaActual <> sumaReferencia Entonces
        Escribir "Diferencia en Diagonal Principal: suma ", sumaActual, " (esperado ", sumaReferencia, ")"
        esMagica <- Falso
    FinSi
    
    sumaActual <- matriz[1,3] + matriz[2,2] + matriz[3,1]
    Si sumaActual <> sumaReferencia Entonces
        Escribir "Diferencia en Diagonal Secundaria: suma ", sumaActual, " (esperado ", sumaReferencia, ")"
        esMagica <- Falso
    FinSi
    Escribir "----------------------------------------------------------------------------------------------------------------"
    Si esMagica Entonces
        Escribir "¡La matriz es MAGICA! Todas las sumas dan: ", sumaReferencia
    Sino
        Escribir "La matriz NO es mágica."
    FinSi
    Escribir "----------------------------------------------------------------------------------------------------------------"
FinAlgoritmo

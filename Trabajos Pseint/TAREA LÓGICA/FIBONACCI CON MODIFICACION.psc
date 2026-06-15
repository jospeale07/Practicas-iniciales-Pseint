Algoritmo FibonacciVariante
    Definir n, a, b, temp, i Como Entero
    Escribir "Ingrese N términos:"
    Leer n
    a <- 1; b <- 1
    Para i <- 1 Hasta n Hacer
        Si i <= 2 Entonces
            Escribir a
        Sino
            temp <- a + b + i
            Escribir temp
            a <- b
            b <- temp
        FinSi
    FinPara
FinAlgoritmo
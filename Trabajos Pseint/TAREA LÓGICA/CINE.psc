Algoritmo GestionCine
    Dimension nombres[20], ventas[20]
    // (Aquí iría el llenado de los 20 datos, simplificamos con N para el ejemplo)
    Para i <- 1 Hasta 20 Hacer
        Escribir "Nombre de película ", i, ":"
        Leer nombres[i]
        Escribir "Boletos vendidos:"
        Leer ventas[i]
    FinPara
	
    // Método de Inserción (Ventas de Mayor a Menor)
    Para i <- 2 Hasta 20 Hacer
        v_actual <- ventas[i]
        n_actual <- nombres[i]
        j <- i - 1
        Mientras j > 0 Y ventas[j] < v_actual Hacer
            ventas[j+1] <- ventas[j]
            nombres[j+1] <- nombres[j]
            j <- j - 1
        FinMientras
        ventas[j+1] <- v_actual
        nombres[j+1] <- n_actual
    FinPara
	
    // Búsqueda Lineal
    Escribir "Buscar película por nombre:"
    Leer busqueda
    encontrado <- Falso
    Para i <- 1 Hasta 20 Hacer
        Si nombres[i] = busqueda Entonces
            Escribir "Película: ", nombres[i]
            Escribir "Ranking: ", i, " de 20"
            Escribir "Ventas: ", ventas[i]
            encontrado <- Verdadero
        FinSi
    FinPara
    Si encontrado = Falso Entonces 
		Escribir "No se encontró la película." 
	FinSi
	
FinAlgoritmo
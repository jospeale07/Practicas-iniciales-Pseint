Algoritmo PrepararVariosCafes
    Definir respuesta, continuar Como Caracter
    Definir contador Como Entero
    contador <- 0
    
    Repetir
        Escribir "--- Iniciando preparación de la taza #", contador + 1, " ---"
        
        Escribir "¿Tienes los ingredientes listos? (si/no)"
        Leer respuesta
        
        Si respuesta = "si" Entonces
            Escribir "1. Hirviendo agua..."
            Escribir "2. Filtrando el café..."
            Escribir "¡Taza preparada con éxito!"
            contador <- contador + 1
        Sino
            Escribir "No se puede preparar el café sin ingredientes."
        FinSi
        
        Escribir "¿Deseas preparar otra taza de café? (si/no)"
        Leer continuar
        
    Hasta Que continuar = "no"
    
    Escribir "Proceso finalizado. Preparaste un total de ", contador, " tazas."
    Escribir "¡Hasta la próxima!"
FinAlgoritmo

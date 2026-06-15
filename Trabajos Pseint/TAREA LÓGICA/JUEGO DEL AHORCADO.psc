Algoritmo JuegoAhorcado
    Definir palabraSecret, palabraGuiones, letra Como Cadena
    Definir i, intentos, aciertos Como Entero
    Definir encontro Como Logico
    
    palabraSecret <- "agua" // Puedes cambiar la palabra aquí
    intentos <- 6
    aciertos <- 0
    
    // Crear una cadena con guiones del mismo largo que la palabra
    palabraGuiones <- ""
    Para i <- 1 Hasta Longitud(palabraSecret) Hacer
        palabraGuiones <- palabraGuiones + "_"
    FinPara
    
    Mientras intentos > 0 Y aciertos < Longitud(palabraSecret) Hacer
        Limpiar Pantalla
        Escribir "--- JUEGO DEL AHORCADO ---"
        Escribir "Palabra: ", palabraGuiones
        Escribir "Intentos restantes: ", intentos
        Escribir Sin Saltar "Ingresa una letra: "
        Leer letra
        letra <- Mayusculas(letra)
        
        encontro <- Falso
        Para i <- 1 Hasta Longitud(palabraSecret) Hacer
            Si Subcadena(palabraSecret, i, i) = letra Entonces
                // Si la letra ya estaba, no cuenta como nuevo acierto
                Si Subcadena(palabraGuiones, i, i) = "_" Entonces
                    // Reemplazar el guion por la letra
                    palabraGuiones <- Concatenar(Subcadena(palabraGuiones, 1, i-1), Concatenar(letra, Subcadena(palabraGuiones, i+1, Longitud(palabraGuiones))))
                    aciertos <- aciertos + 1
                    encontro <- Verdadero
                Sino
                    encontro <- Verdadero // Ya estaba descubierta
                FinSi
            FinSi
        FinPara
        
        Si encontro = Falso Entonces
            intentos <- intentos - 1
            Escribir "¡Error! La letra no está."
            Esperar 1 Segundo
        FinSi
    FinMientras
    
    Limpiar Pantalla
    Si aciertos = Longitud(palabraSecret) Entonces
        Escribir "¡FELICIDADES! Ganaste. La palabra era: ", palabraSecret
    Sino
        Escribir "GAME OVER. Te quedaste sin intentos."
        Escribir "La palabra era: ", palabraSecret
    FinSi
FinAlgoritmo

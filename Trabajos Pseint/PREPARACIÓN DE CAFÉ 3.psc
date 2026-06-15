Algoritmo PrepararCafe
    Definir tieneAgua, tieneCafe Como Logico
    Definir respuesta Como Caracter
    
    Escribir "--- Simulador de Preparación de Café ---"
    
    // Verificación de ingredientes
    Escribir "¿Tienes agua disponible? (si/no)"
    Leer respuesta
    tieneAgua <- (respuesta = "si")
    
    Escribir "¿Tienes café molido? (si/no)"
    Leer respuesta
    tieneCafe <- (respuesta = "si")
    
    Si tieneAgua Y tieneCafe Entonces
        Escribir "1. Poniendo a hervir el agua..."
        Escribir "2. Colocando el filtro y el café en la cafetera..."
        Escribir "3. Agregando el agua caliente..."
        Escribir "4. Esperando que el café se filtre..."
        Escribir "¡El café está listo!"
        
        Escribir "¿Deseas agregar azúcar? (si/no)"
        Leer respuesta
        Si respuesta = "si" Entonces
            Escribir "Agregando azúcar y revolviendo. ¡Disfruta!"
        Sino
            Escribir "Café negro servido. ¡Disfruta!"
        FinSi
    Sino
        Escribir "Error: No puedes preparar café sin los ingredientes básicos."
    FinSi
    
FinAlgoritmo

SubProceso fechaFormateada <- ObtenerFechaActual
    Definir hoy, d, m, a Como Entero
    hoy <- FECHAACTUAL() 
    
    a <- trunc(hoy / 10000)        
    m <- trunc(hoy / 100) MOD 100  
    d <- hoy MOD 100               
    
    fechaFormateada <- Concatenar(ConvertirATexto(d), "/")
    fechaFormateada <- Concatenar(fechaFormateada, ConvertirATexto(m))
    fechaFormateada <- Concatenar(fechaFormateada, "/")
    fechaFormateada <- Concatenar(fechaFormateada, ConvertirATexto(a))
FinSubProceso

Algoritmo EjemploFecha
    // Aquí también quitamos los paréntesis
    Escribir "La fecha de hoy es: ", ObtenerFechaActual
FinAlgoritmo

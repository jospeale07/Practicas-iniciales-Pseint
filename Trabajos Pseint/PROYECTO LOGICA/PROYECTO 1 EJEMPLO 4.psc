Algoritmo Sistema_KFC_Final_Proyect
    // 1. DEFINICIÓN DE ESTRUCTURAS GLOBALES
    Dimension menu[4,3]       
    Dimension carrito[10]    
    Dimension colaCocina[20] 
    
    Definir tope, frente, final, opcion Como Entero
    // Variables para los datos del cliente
    Definir nombreCliente, apellidoCliente, cedulaCliente Como Caracter
    
    tope <- 0    
    frente <- 1  
	final <- 0     

// 2. CARGA DE DATOS EN MATRIZ
menu[1,1] <- "Combo 1 (1pza pollo)" ; menu[1,2] <- "5" ; menu[1,3] <- "20"
menu[2,1] <- "Combo 2 (2pzas pollo)"; menu[2,2] <- "8" ; menu[2,3] <- "15"
menu[3,1] <- "Combo 3 (3pzas pollo)"; menu[3,2] <- "10"; menu[3,3] <- "12"
menu[4,1] <- "Combo Familiar (8pzs)"; menu[4,2] <- "25"; menu[4,3] <- "5"

// 3. REGISTRO INICIAL DEL USUARIO
Limpiar Pantalla
Escribir "////////////////////////////////////////////////////"
Escribir "///       REGISTRO DE CLIENTE - KFC              ///"
Escribir "////////////////////////////////////////////////////"
Escribir "Ingrese su Nombre:"
Leer nombreCliente
Escribir "Ingrese su Apellido:"
Leer apellidoCliente
Escribir "Ingrese su Cédula:"
Leer cedulaCliente

Repetir
	Limpiar Pantalla
	Escribir "////////////////////////////////////////////////////"
	Escribir "///          BIENVENIDO/A: ", nombreCliente, " ", apellidoCliente , "          ///"
	Escribir "////////////////////////////////////////////////////"
	Escribir "1. Realizar Pedido (Gestionar Pila y Carrito)"
	Escribir "2. Buscar Combo en el Menú (Búsqueda)"
	Escribir "3. Ver Próximo Pedido en Cocina (Gestionar Cola)"
	Escribir "0. Salir del Sistema"
	Escribir "----------------------------------------------------"
	Leer opcion
	
	Segun opcion Hacer
		1:
			// Pasamos los datos del cliente al subproceso de pedido
			GestionarPedido(menu, carrito, tope, colaCocina, final, nombreCliente, apellidoCliente, cedulaCliente)
		2:
			BuscarCombo(menu)
		3:
			DespacharCocina(colaCocina, frente, final)
		0:
			Escribir "Cerrando sistema... ¡Buen provecho!"
	FinSegun
Hasta Que opcion = 0
FinAlgoritmo

// --- SUBPROCESOS ---

SubProceso GestionarPedido(menu Por Referencia, carrito Por Referencia, tope Por Referencia, colaCocina Por Referencia, final Por Referencia, nom, ape, ci)
    Definir sel, subOpcion, i Como Entero
    Definir stockAct Como Entero
    
    Repetir
        Limpiar Pantalla
        Escribir "CLIENTE: ", nom, " ", ape, " | CI: ", ci
        Escribir "----------------------------------------------------"
        Escribir "          --- MENÚ Y STOCK DISPONIBLE ---"
        Para i <- 1 Hasta 4 Hacer
            Escribir "| ", i, ". ", menu[i,1], " | $", menu[i,2], " | Stock: ", menu[i,3]
        FinPara
        Escribir "----------------------------------------------------"
        Escribir "Items en carrito: ", tope
        Escribir "1. Agregar Combo"
        Escribir "2. Quitar último"
        Escribir "3. PAGAR Y GENERAR FACTURA"
        Escribir "0. Volver"
        Leer subOpcion
        
        Segun subOpcion Hacer
            1:
                Escribir "Seleccione el número del combo (1-4):"
                Leer sel
                Si sel >= 1 Y sel <= 4 Entonces
                    stockAct <- ConvertirANumero(menu[sel,3])
                    Si stockAct > 0 Entonces
                        tope <- tope + 1
                        carrito[tope] <- menu[sel,1]
                        menu[sel,3] <- ConvertirATexto(stockAct - 1)
                        Escribir ">>> Añadido."
                    SiNo
                        Escribir "XXX PRODUCTO AGOTADO."
                    FinSi
                FinSi
                Esperar 1 Segundo
            2:
                Si tope > 0 Entonces
                    Para i <- 1 Hasta 4 Hacer
                        Si carrito[tope] = menu[i,1] Entonces
                            stockAct <- ConvertirANumero(menu[i,3])
                            menu[i,3] <- ConvertirATexto(stockAct + 1)
                        FinSi
                    FinPara
                    tope <- tope - 1
                    Escribir "Eliminado."
                SiNo
                    Escribir "Carrito vacío."
                FinSi
                Esperar 1 Segundo
            3:
                Si tope > 0 Entonces
                    // Ordenamos antes de mostrar factura
                    OrdenarCarrito(carrito, tope)
                    // Llamamos a la factura con los datos del cliente
                    GenerarFactura(carrito, tope, menu, nom, ape, ci)
                    
				final <- final + 1
				colaCocina[final] <- nom + " " + ape
				tope <- 0 
				subOpcion <- 0
			SiNo
				Escribir "Carrito vacío."
				Esperar 1 Segundo
			FinSi
	FinSegun
Hasta Que subOpcion = 0
FinSubProceso

SubProceso OrdenarCarrito(carrito Por Referencia, tope)
    Definir i, j Como Entero
    Definir aux Como Caracter
    Si tope > 1 Entonces
        Para i <- 1 Hasta tope - 1 Hacer
            Para j <- 1 Hasta tope - i Hacer
                Si carrito[j] > carrito[j+1] Entonces
                    aux <- carrito[j]; carrito[j] <- carrito[j+1]; carrito[j+1] <- aux
                FinSi
            FinPara
        FinPara
    FinSi
FinSubProceso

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


SubProceso GenerarFactura(carrito, tope, menu, nom, ape, ci)
    Definir total, pItem Como Real
    total <- 0
    Limpiar Pantalla
    Escribir "////////////////////////////////////////////////////"
    Escribir "///           FACTURA FISCAL - KFC               ///"
    Escribir "////////////////////////////////////////////////////"
    Escribir " CLIENTE: ", nom, " ", ape
    Escribir " CÉDULA:  ", ci
	Escribir " FECHA:   ", ObtenerFechaActual
    Escribir "----------------------------------------------------"
    Para i <- 1 Hasta tope Hacer
        Para j <- 1 Hasta 4 Hacer
            Si carrito[i] = menu[j,1] Entonces
                pItem <- ConvertirANumero(menu[j,2])
                Escribir "- 1x ", carrito[i], " ..... $", pItem
                total <- total + pItem
            FinSi
        FinPara
    FinPara
    Escribir "----------------------------------------------------"
    Escribir " SUBTOTAL:                            $", total
    Escribir " IVA (16%):                           $", total * 0.16
    Escribir " TOTAL A PAGAR:                       $", total * 1.16
    Escribir "////////////////////////////////////////////////////"
    Escribir "Presione una tecla para finalizar..."
    Esperar Tecla
FinSubProceso

SubProceso BuscarCombo(menu)
    Definir b Como Caracter
    Escribir "Nombre a buscar:"
    Leer b
    Para i <- 1 Hasta 4 Hacer
        Si menu[i,1] = b Entonces
            Escribir "Encontrado: ", menu[i,1], " - $", menu[i,2], " (Stock: ", menu[i,3], ")"
        FinSi
    FinPara
    Esperar Tecla
FinSubProceso

SubProceso DespacharCocina(cola, frente Por Referencia, final)
    Limpiar Pantalla
    Si frente <= final Entonces
        Escribir ">>> PEDIDO LISTO PARA: ", cola[frente]
        Escribir "1. Entregado | 0. Volver"
        Leer acc
        Si acc = 1 Entonces
            frente <- frente + 1
        FinSi
    SiNo
        Escribir "No hay pedidos."
    FinSi
    Esperar Tecla
FinSubProceso
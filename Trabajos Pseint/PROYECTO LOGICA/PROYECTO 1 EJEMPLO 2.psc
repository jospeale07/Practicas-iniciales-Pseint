Algoritmo Sistema_KFC_Simulacion
    // 1. DEFINICIÓN DE ESTRUCTURAS GLOBALES
    Dimension menu[4,3] // Matriz de productos (Nombre, Precio, Stock)
    Dimension carrito[10] // Pila para el carrito de compras
    Dimension colaCocina[20] // Cola para pedidos pagados
    
    Definir tope, frente, final, opcion Como Entero
    Definir nombreCliente Como Caracter
    
    // Inicialización de punteros
    tope <- 0    // Puntero de la PILA
    frente <- 1  // Puntero inicial de la COLA
	final <- 0     // Puntero final de la COLA
	
	// 2. CARGA DE DATOS EN LA MATRIZ (Base de Datos)
	menu[1,1] <- "Combo 1 (1pza pollo)" ; menu[1,2] <- "5" ; menu[1,3] <- "20"
	menu[2,1] <- "Combo 2 (2pzas pollo)"; menu[2,2] <- "8" ; menu[2,3] <- "15"
	menu[3,1] <- "Combo 3 (3pzas pollo)"; menu[3,2] <- "10"; menu[3,3] <- "12"
	menu[4,1] <- "Combo Familiar (8pzs)"; menu[4,2] <- "25"; menu[4,3] <- "5"
	
	Repetir
		Limpiar Pantalla
		Escribir "////////////////////////////////////////////////////"
		Escribir "///      SISTEMA DE AUTOSERVICIO - KFC           ///"
		Escribir "////////////////////////////////////////////////////"
		Escribir "1. Ver Menú y Ordenar (PILA)"
		Escribir "2. Ordenar Menú por Precio (BURBUJA)"
		Escribir "3. Buscar Producto (BÚSQUEDA)"
		Escribir "4. Ver Próximo Pedido en Cocina (COLA)"
		Escribir "0. Salir del Sistema"
		Escribir "----------------------------------------------------"
		Leer opcion
		
		Segun opcion Hacer
			1:
				GestionarPedido(menu, carrito, tope, colaCocina, final)
			2:
				OrdenarMenuPorPrecio(menu)
			3:
				BuscarCombo(menu)
			4:
				DespacharCocina(colaCocina, frente, final)
			0:
				Escribir "Cerrando sistema... ¡Buen provecho!"
		FinSegun
	Hasta Que opcion = 0
FinAlgoritmo

// --- SUBPROCESOS ---

SubProceso MostrarEsteticaMenu(menu)
    Escribir "          --- MENÚ DISPONIBLE ---"
    Para i <- 1 Hasta 4 Hacer
        Escribir "| ", i, ". ", menu[i,1], " | $", menu[i,2], " | Stock: ", menu[i,3]
    FinPara
    Escribir "----------------------------------------------------"
FinSubProceso

SubProceso GestionarPedido(menu, carrito Por Referencia, tope Por Referencia, colaCocina Por Referencia, final Por Referencia)
    Definir sel, subOpcion Como Entero
    Definir nombreC Como Caracter
    Repetir
        Limpiar Pantalla
        MostrarEsteticaMenu(menu)
        Escribir "Items en carrito: ", tope
        Escribir "1. Agregar Combo (PUSH)"
        Escribir "2. Quitar último (POP)"
        Escribir "3. Pagar y enviar a Cocina"
        Escribir "0. Volver"
        Leer subOpcion
        
        Segun subOpcion Hacer
			1:
                Escribir "Seleccione el número del combo:"
                Leer sel
                Si sel >= 1 Y sel <= 4 Entonces
                    // PASO 1: Validar si hay stock en la columna 3 de la matriz
                    stockActual <- ConvertirANumero(menu[sel,3])
                    
                    Si stockActual > 0 Entonces
                        // PASO 2: Operación PUSH y Descuento de Stock
                        tope <- tope + 1
                        carrito[tope] <- menu[sel,1]
                        
                        // Actualizamos la matriz restando 1 al stock
                        stockActual <- stockActual - 1
                        menu[sel,3] <- ConvertirATexto(stockActual)
                        
                        Escribir ">>> ¡Agregado! Quedan ", stockActual, " unidades."
                    SiNo
                        // PASO 3: Bloqueo por falta de producto
                        Escribir "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
                        Escribir "X  LO SENTIMOS: PRODUCTO AGOTADO        X"
                        Escribir "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX"
                    FinSi
                SiNo
                    Escribir "Opción de combo inválida."
                FinSi
                Esperar 1 Segundo
			2:
                Si tope > 0 Entonces
                    // Antes de borrar, devolvemos el stock a la matriz
                    Para i <- 1 Hasta 4 Hacer
                        Si carrito[tope] = menu[i,1] Entonces
                            stockRecup <- ConvertirANumero(menu[i,3]) + 1
                            menu[i,3] <- ConvertirATexto(stockRecup)
                        FinSi
                    FinPara
                    
                    Escribir "Eliminando de la pila: ", carrito[tope]
                    tope <- tope - 1
                SiNo
                    Escribir "Carrito vacío."
                FinSi
                Esperar 1 Segundo
            3:
                Si tope > 0 Entonces
                    Escribir "Ingrese su nombre para el pedido:"
                    Leer nombreC
                    GenerarFactura(carrito, tope, menu)
                    // ENVIAR A COLA
					final <- final + 1
					colaCocina[final] <- nombreC
					tope <- 0 // Limpiamos el carrito (Pila) tras pagar
					subOpcion <- 0
				SiNo
					Escribir "Debe agregar algo al carrito primero."
					Esperar 1 Segundo
				FinSi
		FinSegun
	Hasta Que subOpcion = 0
FinSubProceso

SubProceso OrdenarMenuPorPrecio(menu Por Referencia)
    Definir i, j Como Entero
    Definir aux1, aux2, aux3 Como Caracter
    Para i <- 1 Hasta 3 Hacer
        Para j <- 1 Hasta 4 - i Hacer
            Si ConvertirANumero(menu[j,2]) > ConvertirANumero(menu[j+1,2]) Entonces
                // Intercambio completo de la fila de la matriz
                aux1 <- menu[j,1]; menu[j,1] <- menu[j+1,1]; menu[j+1,1] <- aux1
                aux2 <- menu[j,2]; menu[j,2] <- menu[j+1,2]; menu[j+1,2] <- aux2
                aux3 <- menu[j,3]; menu[j,3] <- menu[j+1,3]; menu[j+1,3] <- aux3
            FinSi
        FinPara
    FinPara
    Escribir "¡Menú ordenado de menor a mayor precio!"
    Esperar Tecla
FinSubProceso

SubProceso BuscarCombo(menu)
    Definir b Como Caracter
    Escribir "Nombre del producto a buscar:"
    Leer b
    Para i <- 1 Hasta 4 Hacer
        Si menu[i,1] = b Entonces
            Escribir "Encontrado: ", menu[i,1], " - Precio: $", menu[i,2]
        FinSi
    FinPara
    Esperar Tecla
FinSubProceso

SubProceso GenerarFactura(carrito, tope, menu)
    Definir total Como Real
    total <- 0
    Limpiar Pantalla
    Escribir "---------- TICKET DE VENTA ----------"
    Para i <- 1 Hasta tope Hacer
        Para j <- 1 Hasta 4 Hacer
            Si carrito[i] = menu[j,1] Entonces
                Escribir "- ", carrito[i], " ($", menu[j,2], ")"
                total <- total + ConvertirANumero(menu[j,2])
            FinSi
        FinPara
    FinPara
    Escribir "TOTAL A PAGAR (IVA Inc): $", total * 1.16
    Escribir "-------------------------------------"
    Esperar 2 Segundos
FinSubProceso

SubProceso DespacharCocina(cola, frente Por Referencia, final)
    Si frente <= final Entonces
        Escribir ">>> SIGUIENTE PEDIDO LISTO: ", cola[frente]
        frente <- frente + 1
    SiNo
        Escribir "No hay pedidos en espera."
    FinSi
    Esperar Tecla
FinSubProceso
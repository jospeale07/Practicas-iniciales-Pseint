Algoritmo Sistema_KFC_Final_Proyect
    // 1. DEFINICIÓN DE ESTRUCTURAS GLOBALES
    Dimension menu[4,3]       // Matriz: [Nombre, Precio, Stock]
    Dimension carrito[10]    // Arreglo para la PILA (Carrito)
    Dimension colaCocina[20] // Arreglo para la COLA (Cocina)
    
    Definir tope, frente, final, opcion Como Entero
    Definir nombreCliente Como Caracter
    
    // Inicialización de punteros de estructuras
    tope <- 0    // Indica el nivel de la PILA
    frente <- 1  // Indica el inicio de la COLA
final <- 0     // Indica el final de la COLA

// 2. CARGA DE DATOS (Base de Datos en Matriz)
// Usamos texto para el stock y precio, luego convertiremos
menu[1,1] <- "Combo 1 (1pza pollo)" ; menu[1,2] <- "5" ; menu[1,3] <- "20"
menu[2,1] <- "Combo 2 (2pzas pollo)"; menu[2,2] <- "8" ; menu[2,3] <- "15"
menu[3,1] <- "Combo 3 (3pzas pollo)"; menu[3,2] <- "10"; menu[3,3] <- "12"
menu[4,1] <- "Combo Familiar (8pzs)"; menu[4,2] <- "25"; menu[4,3] <- "5"

Repetir
	Limpiar Pantalla
	Escribir "////////////////////////////////////////////////////"
	Escribir "///      SISTEMA DE AUTOSERVICIO - KFC           ///"
	Escribir "////////////////////////////////////////////////////"
	Escribir "1. Realizar Pedido (Gestionar Pila y Carrito)"
	Escribir "2. Buscar Combo en el Menú (Búsqueda)"
	Escribir "3. Ver Próximo Pedido en Cocina (Gestionar Cola)"
	Escribir "0. Salir del Sistema"
	Escribir "----------------------------------------------------"
	Leer opcion
	
	Segun opcion Hacer
		1:
			GestionarPedido(menu, carrito, tope, colaCocina, final)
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

SubProceso MostrarEsteticaMenu(menu)
    Escribir "          --- MENÚ Y STOCK DISPONIBLE ---"
    Para i <- 1 Hasta 4 Hacer
        Escribir "| ", i, ". ", menu[i,1], " | $", menu[i,2], " | Stock: ", menu[i,3]
    FinPara
    Escribir "----------------------------------------------------"
FinSubProceso

SubProceso GestionarPedido(menu Por Referencia, carrito Por Referencia, tope Por Referencia, colaCocina Por Referencia, final Por Referencia)
    Definir sel, subOpcion, i Como Entero
    Definir nombreC Como Caracter
    Definir stockAct Como Entero
    
    Repetir
        Limpiar Pantalla
        MostrarEsteticaMenu(menu)
        Escribir "Items en carrito: ", tope
        Escribir "1. Agregar Combo (PUSH + Descuento Stock)"
        Escribir "2. Quitar último (POP + Devolución Stock)"
        Escribir "3. Pagar y enviar a Cocina (ORDENAR CARRITO)"
        Escribir "0. Volver al menú principal"
        Leer subOpcion
        
        Segun subOpcion Hacer
            1:
                Escribir "Seleccione el número del combo (1-4):"
                Leer sel
                Si sel >= 1 Y sel <= 4 Entonces
                    stockAct <- ConvertirANumero(menu[sel,3])
                    Si stockAct > 0 Entonces
                        // PUSH
                        tope <- tope + 1
                        carrito[tope] <- menu[sel,1]
                        // Descontar Stock en Matriz
                        menu[sel,3] <- ConvertirATexto(stockAct - 1)
                        Escribir ">>> Producto añadido al carrito."
                    SiNo
                        Escribir "XXX ERROR: Producto agotado en inventario."
                    FinSi
                FinSi
                Esperar 1 Segundo
            2:
                Si tope > 0 Entonces
                    // Recuperar Stock antes de borrar de la pila
                    Para i <- 1 Hasta 4 Hacer
                        Si carrito[tope] = menu[i,1] Entonces
                            stockAct <- ConvertirANumero(menu[i,3])
                            menu[i,3] <- ConvertirATexto(stockAct + 1)
                        FinSi
                    FinPara
                    // POP
                    Escribir "Eliminando: ", carrito[tope]
                    tope <- tope - 1
                SiNo
                    Escribir "El carrito está vacío."
                FinSi
                Esperar 1 Segundo
            3:
                Si tope > 0 Entonces
                    // ORDENAR CARRITO ANTES DE FACTURAR (Burbuja)
                    OrdenarCarrito(carrito, tope)
                    
                    Escribir "Nombre del cliente para el ticket:"
                    Leer nombreC
                    GenerarFactura(carrito, tope, menu)
                    
                    // ENVIAR A COLA DE ESPERA
				final <- final + 1
				colaCocina[final] <- nombreC
				tope <- 0 // Se vacía la pila tras la compra
				subOpcion <- 0
			SiNo
				Escribir "Agregue productos antes de pagar."
				Esperar 1 Segundo
			FinSi
	FinSegun
Hasta Que subOpcion = 0
FinSubProceso

SubProceso OrdenarCarrito(carrito Por Referencia, tope)
    Definir i, j Como Entero
    Definir aux Como Caracter
    // Algoritmo de burbuja sobre la Pila (Arreglo dinámico)
    Si tope > 1 Entonces
        Para i <- 1 Hasta tope - 1 Hacer
            Para j <- 1 Hasta tope - i Hacer
                Si carrito[j] > carrito[j+1] Entonces
                    aux <- carrito[j]
                    carrito[j] <- carrito[j+1]
                    carrito[j+1] <- aux
                FinSi
            FinPara
        FinPara
    FinSi
FinSubProceso

SubProceso BuscarCombo(menu)
    Definir b Como Caracter
    Limpiar Pantalla
    Escribir "Escriba el nombre exacto del combo a buscar:"
    Leer b
    Para i <- 1 Hasta 4 Hacer
        Si menu[i,1] = b Entonces
            Escribir "--- RESULTADO ENCONTRADO ---"
            Escribir "Nombre: ", menu[i,1]
            Escribir "Precio: $", menu[i,2]
            Escribir "Stock actual: ", menu[i,3]
        FinSi
    FinPara
    Escribir "Presione una tecla para continuar..."
    Esperar Tecla
FinSubProceso

SubProceso GenerarFactura(carrito, tope, menu)
    Definir total, pItem Como Real
    total <- 0
    Limpiar Pantalla
    Escribir "////////////////////////////////////////////////////"
    Escribir "///           TICKET DE VENTA (ORDENADO)         ///"
    Escribir "////////////////////////////////////////////////////"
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
    Escribir " TOTAL A PAGAR (IVA Inc): $", total * 1.16
    Escribir "////////////////////////////////////////////////////"
    Esperar 2 Segundos
FinSubProceso

SubProceso DespacharCocina(cola, frente Por Referencia, final)
    Limpiar Pantalla
    Escribir "--- GESTIÓN DE PEDIDOS EN COZINA (FIFO) ---"
    Si frente <= final Entonces
        Escribir ">>> PROXIMO PEDIDO A ENTREGAR: ", cola[frente]
        Escribir "1. Marcar como ENTREGADO"
        Escribir "0. Volver"
        Leer acc
        Si acc = 1 Entonces
            Escribir "Pedido de ", cola[frente], " entregado con éxito."
            frente <- frente + 1 // Avanza el frente de la cola
        FinSi
    SiNo
        Escribir "No hay pedidos pendientes por ahora."
    FinSi
    Esperar Tecla
FinSubProceso
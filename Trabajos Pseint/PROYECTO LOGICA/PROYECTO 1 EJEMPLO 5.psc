Algoritmo Sistema_KFC_Final_Proyect
	// 1. DEFINICIÓN DE ESTRUCTURAS GLOBALES
	Dimension menu[4,3]       
	Dimension carrito[10]    
	
	Definir tope, opcion, nroPedido Como Entero
	Definir nombreCliente, apellidoCliente, cedulaCliente Como Caracter
	Definir salirSistema Como Logico
	
	salirSistema <- Falso
	nroPedido <- 0
	
	// 2. CARGA DE DATOS EN MATRIZ (Menú fijo)
	menu[1,1] <- "Combo 1 (1pza pollo)" ; menu[1,2] <- "5" ; menu[1,3] <- "20"
	menu[2,1] <- "Combo 2 (2pzas pollo)"; menu[2,2] <- "8" ; menu[2,3] <- "15"
	menu[3,1] <- "Combo 3 (3pzas pollo)"; menu[3,2] <- "10"; menu[3,3] <- "12"
	menu[4,1] <- "Combo Familiar (8pzs)"; menu[4,2] <- "25"; menu[4,3] <- "5"
	
	// BUCLE PRINCIPAL (Para nuevos clientes)
	Mientras salirSistema = Falso Hacer
		tope <- 0 // Reiniciamos el carrito para el nuevo cliente
		
		Limpiar Pantalla
		Escribir "////////////////////////////////////////////////////"
		Escribir "///       BIENVENIDO A AUTOSERVICIO KFC          ///"
		Escribir "////////////////////////////////////////////////////"
		Escribir "0. SALIR DEL SISTEMA (Mantenimiento)"
		Escribir "Cualquier otra tecla para INICIAR ORDEN"
		Leer opcion
		
		Si opcion = 0 Entonces
			salirSistema <- Verdadero
		SiNo
			nroPedido <- nroPedido + 1
			// REGISTRO DEL CLIENTE
			Limpiar Pantalla
			Escribir "--- REGISTRO DE CLIENTE ---"
			Escribir "Nombre:"
			Leer nombreCliente
			Escribir "Apellido:"
			Leer apellidoCliente
			Escribir "Cédula:"
			Leer cedulaCliente
			
			// Ciclo de compra para el cliente actual
			GestionarPedido(menu, carrito, tope, nombreCliente, apellidoCliente, cedulaCliente, nroPedido)
		FinSi
	FinMientras
	
	Escribir "Sistema cerrado. ¡Hasta luego!"
FinAlgoritmo

// --- SUBPROCESOS ---

SubProceso GestionarPedido(menu Por Referencia, carrito Por Referencia, tope Por Referencia, nom, ape, ci, nro)
	Definir sel, subOpcion, i Como Entero
	Definir stockAct Como Entero
	Definir compraFinalizada Como Logico
	compraFinalizada <- Falso
	
	Repetir
		Limpiar Pantalla
		Escribir "CLIENTE: ", nom, " ", ape, " | PEDIDO NRO: #", nro
		Escribir "----------------------------------------------------"
		Escribir "          --- MENÚ Y STOCK DISPONIBLE ---"
		Para i <- 1 Hasta 4 Hacer
			Escribir "| ", i, ". ", menu[i,1], " | $", menu[i,2], " | Stock: ", menu[i,3]
		FinPara
		Escribir "----------------------------------------------------"
		Escribir "1. Agregar Combo al Carrito"
		Escribir "2. VER CARRITO / GESTIONAR PEDIDO (", tope, " items)"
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
						Escribir ">>> Añadido con éxito."
					SiNo
						Escribir "XXX PRODUCTO AGOTADO."
					FinSi
				FinSi
				Esperar 1 Segundo
			2:
				// Llamamos al subproceso para ver y editar el carrito
				VisualizarCarrito(menu, carrito, tope, nom, ape, ci, nro, compraFinalizada)
		FinSegun
	Hasta Que compraFinalizada = Verdadero
FinSubProceso

SubProceso VisualizarCarrito(menu Por Referencia, carrito Por Referencia, tope Por Referencia, nom, ape, ci, nro, finalizar Por Referencia)
	Definir opcionCarrito, i, j, eliminar Como Entero
	
	Repetir
		Limpiar Pantalla
		Escribir "--- TU CARRITO ACTUAL (#", nro, ") ---"
		Si tope = 0 Entonces
			Escribir "[ Carrito Vacío ]"
		SiNo
			Para i <- 1 Hasta tope Hacer
				Escribir i, ". ", carrito[i]
			FinPara
		FinSi
		Escribir "--------------------------------------"
		Escribir "1. Quitar un producto (COLA)"
		Escribir "2. PAGAR Y GENERAR FACTURA"
		Escribir "0. Seguir comprando"
		Leer opcionCarrito
		
		Segun opcionCarrito Hacer
			1:
				Si tope > 0 Entonces
					Escribir "Ingrese el número del producto a eliminar:"
					Leer eliminar
					Si eliminar >= 1 Y eliminar <= tope Entonces
						// Devolver Stock
						Para i <- 1 Hasta 4 Hacer
							Si carrito[eliminar] = menu[i,1] Entonces
								menu[i,3] <- ConvertirATexto(ConvertirANumero(menu[i,3]) + 1)
							FinSi
						FinPara
						
						// LÓGICA DE COLA: Reordenar para cerrar el hueco
						Escribir "Eliminando: ", carrito[eliminar]
						Para i <- eliminar Hasta tope - 1 Hacer
							carrito[i] <- carrito[i+1]
						FinPara
						tope <- tope - 1
					FinSi
				SiNo
					Escribir "No hay productos para eliminar."
				FinSi
				Esperar 1 Segundo
			2:
				Si tope > 0 Entonces
					OrdenarCarrito(carrito, tope)
					GenerarFactura(carrito, tope, menu, nom, ape, ci, nro)
					finalizar <- Verdadero // Esto cierra la sesión del cliente actual
					opcionCarrito <- 0
				SiNo
					Escribir "Debe agregar productos para pagar."
					Esperar 1 Segundo
				FinSi
			0:
				// Solo vuelve al menú de selección de combos
		FinSegun
	Hasta Que opcionCarrito = 0 O finalizar = Verdadero
FinSubProceso

SubProceso GenerarFactura(carrito, tope, menu, nom, ape, ci, nro)
	Definir total, pItem Como Real
	total <- 0
	Limpiar Pantalla
	Escribir "////////////////////////////////////////////////////"
	Escribir "///           FACTURA FISCAL - KFC               ///"
	Escribir "////////////////////////////////////////////////////"
	Escribir " CLIENTE: ", nom, " ", ape
	Escribir " CÉDULA:  ", ci
	Escribir " FECHA:   ", ObtenerFechaActual
	Escribir " PEDIDO:  #", nro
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
	Escribir " TOTAL A PAGAR: $", total * 1.16
	Escribir "////////////////////////////////////////////////////"
	Escribir ""
	Escribir "¡DISFRUTE SU PEDIDO!"
	Escribir "GRACIAS POR SU COMPRA"
	Escribir ""
	Escribir "Presione una tecla para continuar..."
	Esperar Tecla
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
	fechaFormateada <- ConvertirATexto(d) + "/" + ConvertirATexto(m) + "/" + ConvertirATexto(a)
FinSubProceso
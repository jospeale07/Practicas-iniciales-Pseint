Algoritmo Autoservicio_Moras_Proyecto
	// CAPACIDAD DEL CARRITO:
	// Aumentamos el tamaño a 100 para contar con flexibilidad.
	Dimension menu[4,3], carrito[100] 
	Definir tope, opcion, nroPedido , i Como Entero
	Definir nombreCliente, apellidoCliente, cedulaCliente Como Caracter
	Definir salirSistema Como Logico
	
	salirSistema <- Falso
	nroPedido <- 0
	
	//------------------------------------------------------
	//###################### DATOS #########################
	//------------------------------------------------------
	//                  NOMBRE DEL LOCAL 
	//
	//             Mora's Desserts & Snacks   
	//------------------------------------------------------
	//                    INVENTARIO
	//
    // * Pizzelles (5 unidades) 1$
    // * Mini pizzelles (20 unidades) 1$
    // * Gelatina de flor encapsulada (1 unidad) 1.5$
    // * Galletas con chispas de chocolate (10 unidades) 2$
	//------------------------------------------------------
	
	// Matriz menu[i,j] para manejar los datos de inventario.
	// Las filas (i) representan cantidad de items.
	// Las columnas (j) representan: nombre, precio y stock.
	
	menu[1,1] <- "Pizzelles (5 unidades)" ; menu[1,2] <- "1" ; menu[1,3] <- "20"
	menu[2,1] <- "Mini Pizzelles (20 unidades)"; menu[2,2] <- "1" ; menu[2,3] <- "15"
	menu[3,1] <- "Gelatina de flor encapsulada (1 unidad)"; menu[3,2] <- "1.5"; menu[3,3] <- "12"
	menu[4,1] <- "Galletas con chispas de chocolate (10 unidades)"; menu[4,2] <- "2"; menu[4,3] <- "5"
	
	//-----------------------------------------------------------------------------------------------------------------
	
	//INICIO DE PROGRAMA (portada)
	// Se ejecuta a través de un MIENTRAS para poder repetir las veces
	// que sea necesario hasta que se le indique al programa que se cierre.
	// La variable lógica "salirSistema" se mantiene en Falso para ejecutar el sistema.
	
	Mientras salirSistema = Falso Hacer
		tope <- 0 
		Limpiar Pantalla
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "===================================================="
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "[][]                                            [][]"
		Escribir "[][]           Bienvenido/a a Mora´s            [][]"
		Escribir "[][]             Desserts & Snacks              [][]"
		Escribir "[][]                                            [][]"
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "===================================================="
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "[][]                                            [][]"
		Escribir "[][]          Un lugar donde la magia           [][]"
		Escribir "[][]       y el dulce sabor de los sueños       [][]"
		Escribir "[][]             se hacen realidad              [][]"
		Escribir "[][]                                            [][]"
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "===================================================="
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir ""
		
		//-----------------------------------------------------------------------------------------------------------------
		
		//Código para generar una estructura visual semejante a una barra de carga.
		
		Escribir "----------------------------------------------------"
		Escribir "|"Sin Saltar
		Para i<-1 Hasta 50 Hacer // Paso para definir la longitud de la barra (se repetirá las n veces que se le asigne).
			Escribir Sin Saltar "=" // Puedes usar "#" o "=", será el carácter que se repetirá. 
			Esperar 100 Milisegundos // Control de la velocidad para la animación (100 milisegundos = 0.1 segundos).
		FinPara
		Escribir "|"
		Escribir "----------------------------------------------------"
		Esperar 2 segundo
		
		//-----------------------------------------------------------------------------------------------------------------
		
		Limpiar Pantalla
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "===================================================="
		Escribir "                                            "
		Escribir "             --- Escoge una opción ---      "
		Escribir "                                            "
		Escribir "              1. INICIAR NUEVA ORDEN        "
		Escribir " "
		Escribir "              0. SALIR DEL SISTEMA          "
		Escribir "                                            "
		Escribir "                 Opción: " Sin Saltar 
		Leer opcion
		Escribir ""
		Escribir "===================================================="
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Esperar 1 segundo
		
		Si opcion = 0 Entonces
			salirSistema <- Verdadero
		SiNo
			nroPedido <- nroPedido + 1
			Limpiar Pantalla
			Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
			Escribir "===================================================="
			Escribir "[][]        --- REGISTRO DE CLIENTE ---         [][]"
			Escribir "===================================================="
			Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
			Escribir "===================================================="
			Escribir "Nombre: " Sin Saltar; Leer nombreCliente
			Escribir "===================================================="
			Escribir "Apellido: " Sin Saltar; Leer apellidoCliente
			Escribir "===================================================="
			Escribir "Cédula: " Sin Saltar; Leer cedulaCliente
			Escribir "===================================================="
			Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][]"
			Esperar 1.5 segundo
			GestionarPedido(menu, carrito, tope, nombreCliente, apellidoCliente, cedulaCliente, nroPedido)
		FinSi
	FinMientras
FinAlgoritmo

//---------------------------------------------------------------------------------------------------------------------------------
//#################################################### LOGICA DEL SISTEMA #########################################################
//---------------------------------------------------------------------------------------------------------------------------------

//                                                           Modularidad

//                               Se trabaja con "Subprocesos" para contar con algoritmos independientes       
//                               que, en caso de hacer algún cambio, facilita identificar en que parte
//                               quisiéramos hacerlo o por si ocurre un error, poder corregirlo.

//---------------------------------------------------------------------------------------------------------------------------------

//                                                         Sincronización  

//                               Utilizamos el mecanismo "Por Referencia" para enlazar directamente las
//                               variables originales guardadas en la memoria del sistema que los 
//                               subprocesos manejarán, y que a su vez, modificarán. 

//---------------------------------------------------------------------------------------------------------------------------------

//                                                          Ordenamiento

//                               Aplicamos el método de "Burbuja" para asegurar que los datos se mantengan
//                               correctos y garantice una integridad visual de la información mostrada
//                               al usuario (cliente). 

//---------------------------------------------------------------------------------------------------------------------------------

// Subproceso: GestionarPedido.
// Momento en el código donde el usuario (cliente) ve reflejado parte de sus datos (nombre y apellido) y el número de orden.
// También ocurre una cuarta interacción donde podrá observar los datos mostrados por la matriz menu[i,j], además de, 
// decidir si agrega un producto a su carrito (memoria) o procede a revisarlo.

SubProceso GestionarPedido(menu Por Referencia, carrito Por Referencia, tope Por Referencia, nom, ape, ci, nro)
	Definir sel, subOpcion, i, stockAct Como Entero
	Definir compraFinalizada Como Logico
	compraFinalizada <- Falso
	
	Repetir
		Limpiar Pantalla
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "===================================================================================="
		Escribir ""
		Escribir "        --- CLIENTE: ", nom, " ", ape, " ---        --- PEDIDO NRO: #", nro , " ---"
		Escribir ""
		Escribir "===================================================================================="
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "===================================================================================="
		Escribir ""
		Escribir "                        --- MENÚ Y STOCK DISPONIBLE ---"
		Escribir ""
		Para i <- 1 Hasta 4 Hacer
			Escribir "        ", i, ". ", menu[i,1], " - $", menu[i,2], " - Stock: ", menu[i,3]
			Escribir ""
		FinPara
		Escribir "===================================================================================="
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "===================================================================================="
		Escribir ""
		Escribir "                           --- Escoge una opción ---"
		Escribir ""
		Escribir "                1. Agregar dulce al carrito."
		Escribir ""
		Escribir "                2. Ver carrito. (", tope, " items)"
		Escribir ""
		Escribir "                   Opción: " Sin Saltar
		Leer subOpcion
		Escribir ""
		Escribir "===================================================================================="
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Esperar 1.5 segundo 
		
		Segun subOpcion Hacer
			1:
				// Validación de límite de arreglo (100)
				Si tope < 100 Entonces
					Escribir ""
					Escribir "                   --- Seleccione el número del dulce (1-4) ---"
					Escribir ""
					Escribir "                    Dulce: " Sin Saltar
					Leer sel
					Escribir ""
					Si sel >= 1 Y sel <= 4 Entonces
						stockAct <- ConvertirANumero(menu[sel,3])
						Si stockAct > 0 Entonces
							tope <- tope + 1
							carrito[tope] <- menu[sel,1]
							menu[sel,3] <- ConvertirATexto(stockAct - 1)
							Escribir ""
							Escribir "                            >>> AÑADIDO CON EXITO <<<"      
							Escribir ""
							Escribir "===================================================================================="
							Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
							Esperar 1.5 segundo 
						SiNo
							Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
							Escribir "===================================================================================="
							Escribir ""
							Escribir "                            >>> PRODUCTO AGOTADO <<<"
							Escribir ""
							Escribir "===================================================================================="
							Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
						FinSi
					FinSi
				SiNo
					Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
					Escribir "===================================================================================="
					Escribir ""
					Escribir "                   >>> CARRITO LLENO. POR FAVOR PROCEDA AL PAGO <<<"
					Escribir ""
					Escribir "===================================================================================="
					Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
				FinSi
				Esperar 1 Segundo
			2:
				VisualizarCarrito(menu, carrito, tope, nom, ape, ci, nro, compraFinalizada) // En esta opción, el sistema salta al siguiente subproceso "VisualizarCarrito".
		FinSegun
	Hasta Que compraFinalizada = Verdadero
FinSubProceso

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

// Subproceso: VisualizarCarrito.
// En esta parte, el usuario (cliente) podrá leer y comprobar los productos cargados a su carrito (memoria), al mismo tiempo,
// podrá editar dicha información si desea, eliminando el producto que seleccione y le indique al sistema. Por otro lado,
// puede regresar a la selección anterior, permitiéndole seguir comprando o finalizar su pedido escogiendo la opción de
// "Pagar y generar factura" para pasar a la última sección que sería el subproceso "GenerarFactura".

SubProceso VisualizarCarrito(menu Por Referencia, carrito Por Referencia, tope Por Referencia, nom, ape, ci, nro, finalizar Por Referencia)
    Definir opcionCarrito, i, j, eliminar Como Entero
    
    Repetir
        Limpiar Pantalla
		Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
		Escribir "=========================================================================="
		Escribir "" 
        Escribir "                       --- TU CARRITO (#", nro, ") ---"
		Escribir ""
        
        // 1. ¡SOLUCIÓN AL ESPACIO VACÍO Y ERROR DE RANGO!.
        // Solo intentamos mostrar si el tope es mayor a 0 para evitar errores.
        Si tope <= 0 Entonces
            Escribir "                    >>> EL CARRITO ESTA VACIO <<<"
			Escribir ""
            tope <- 0 // Reset de seguridad.
        SiNo
            Para i <- 1 Hasta tope Hacer
                Escribir "              ", i, ". ", carrito[i] // Proceso que muestra el producto (dato) seleccionado y guardado en el carrito (memoria).
				Escribir ""
			FinPara
		FinSi
				Escribir "=========================================================================="
				Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
				Escribir "=========================================================================="
				Escribir ""
				Escribir "                     --- Escoge una opción ---"
				Escribir ""
				Escribir "              1. Eliminar un dulce."
				Escribir ""
				Escribir "              2. Pagar y generar factura."
				Escribir ""
				Escribir "              0. Seguir comprando."
				Escribir ""
				Escribir "                 Opción: " Sin Saltar
				Leer opcionCarrito
				
				Segun opcionCarrito Hacer
					1:
						Si tope > 0 Entonces
							Escribir ""
							Escribir "=========================================================================="
							Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
							Escribir "=========================================================================="
							Escribir ""
							Escribir "    --- Ingrese el número que ve en pantalla para eliminar (1 a ", tope, ") ---"
							Escribir ""
							Escribir "                 Dulce a eliminar: " Sin Saltar
							Leer eliminar
							
							Si eliminar >= 1 Y eliminar <= tope Entonces
								// Devolvemos stock al menú.
								Para j <- 1 Hasta 4 Hacer
									Si carrito[eliminar] = menu[j,1] Entonces
										menu[j,3] <- ConvertirATexto(ConvertirANumero(menu[j,3]) + 1)
									FinSi
								FinPara
								
								// 2. ¡COMPRESIÓN REAL (SIN DEJAR PRODUCTOS FANTASMAS)!.
								// Solo corremos los elementos si hay algo más arriba.
								Si eliminar < tope Entonces
									Para i <- eliminar Hasta tope - 1 Hacer
										carrito[i] <- carrito[i+1]
									FinPara
								FinSi
								
								// Limpiamos el último espacio y bajamos el tope.
								carrito[tope] <- "" 
								tope <- tope - 1
								
								Escribir ""
								Escribir ""
								Escribir "                   >>> DULCE ELIMINADO CON EXITO <<<"
								Escribir ""
								Escribir "=========================================================================="
								Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
							SiNo
								Escribir ""
								Escribir ""
								Escribir "                        >>> NUMERO INVALIDO <<<"
								Escribir ""
								Escribir "=========================================================================="
								Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
							FinSi
						SiNo
							Escribir ""
							Escribir "                  >>> NO HAY DULCES PARA ELIMINAR <<<"
							Escribir ""
							Escribir "=========================================================================="
							Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
						FinSi
						Esperar 1 Segundo
						
					2:
						// 3. ¡SOLUCIÓN A FACTURA $0!
						// Solo factura si hay productos reales (tope > 0).
						Si tope > 0 Entonces
							OrdenarCarrito(carrito, tope)
							GenerarFactura(carrito, tope, menu, nom, ape, ci, nro)
							finalizar <- Verdadero
							opcionCarrito <- 0
						SiNo
							Escribir ""
							Escribir "                >>> NO PUEDE PAGAR UN CARRITO VACIO <<<"
							Escribir ""
							Escribir "=========================================================================="
							Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
							Esperar 2 Segundos
						FinSi
				FinSegun
	Hasta Que opcionCarrito = 0 O finalizar = Verdadero
FinSubProceso

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

// Subproceso: GenerarFactura.
// El sistema procede a generar un visual ordenado con los datos personales suministrados por el usuario (cliente) que son nombre, apellido y cédula.
// También muestra la fecha del día, esta es generada por el subproceso "ObtenerFechaActual". E incluye, los productos (datos) que el usuario (cliente)
// escogió y comprobó en el carrito (memoria) junto con el precio indicado al que se le aplicarán procedimientos matemáticos como suma y multiplicación.
// Con estos procedimientos se genera un valor de impuestos (IVA) y el monto totalizado que será mostrado en pantalla para concluir la compra. 


SubProceso GenerarFactura(carrito, tope, menu, nom, ape, ci, nro)
	Definir total, pItem Como Real
	total <- 0
	Limpiar Pantalla
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	Escribir "========================================================================"
	Escribir "[][]                    FACTURA FISCAL - MORA´S                     [][]"
	Escribir "========================================================================"
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	Escribir ""
	Escribir "     > CLIENTE: ", nom, " ", ape
	Escribir "     > CÉDULA:  ", ci
	Escribir "     > FECHA:   ", ObtenerFechaActual
	Escribir "     > PEDIDO:  #", nro
	Escribir ""
	Escribir "========================================================================"
	Escribir ""
	Para i <- 1 Hasta tope Hacer
		Para j <- 1 Hasta 4 Hacer
			Si carrito[i] = menu[j,1] Entonces
				pItem <- ConvertirANumero(menu[j,2])
				Escribir "     > 1x ", carrito[i], " ..... $", pItem
				total <- total + pItem
			FinSi
		FinPara
	FinPara
	Escribir ""
	Escribir "========================================================================"
	Escribir "     > SUBTOTAL: $", total
	Escribir "     > IVA: $", total*0.16
	Escribir "========================================================================"
	Escribir "     > TOTAL A PAGAR: $", total * 1.16
	Escribir "========================================================================"
	Escribir ""
	Escribir "                       ¡DISFRUTE SU PEDIDO!"
	Escribir "                       GRACIAS POR SU COMPRA"
	Escribir ""
	Escribir "========================================================================"
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	Escribir "========================================================================"
	Escribir ""
	Escribir "              >>> PRESIONE UNA TECLA PARA CONTINNUAR <<<" // Terminado este subproceso, el sistema regresa al código original,
	Escribir ""                                                         // iniciando nuevamente todo el procedimiento.
	Escribir "========================================================================"
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	Esperar Tecla
FinSubProceso

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

// Subproceso: OrdenarCarrito
// Con este código, aplicando el método "Burbuja", se puede mantener una estructura de datos visuales ordenados
// para mostrarle al usuario (cliente) una factura fácil de entender.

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

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

// Subproceso: ObtenerFechaActual
// Con este código es posible generar automáticamente la fecha del día y darle el estilo visual que el programador de desee.

SubProceso fechaFormateada <- ObtenerFechaActual
	Definir hoy, d, m, a Como Entero
	hoy <- FECHAACTUAL() 
	a <- trunc(hoy / 10000)        
	m <- trunc(hoy / 100) MOD 100  
	d <- hoy MOD 100               
	fechaFormateada <- ConvertirATexto(d) + "/" + ConvertirATexto(m) + "/" + ConvertirATexto(a)
FinSubProceso

//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
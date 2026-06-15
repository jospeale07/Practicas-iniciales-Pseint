Algoritmo Pollera_Finalizado
	// Definiciones de variables
	Definir Opcion, Metodo_Pago, Tipo_Servicio Como Entero
	Definir Total_Compra Como Real 
	
	Total_Compra <- 0 
	
	Repetir
		Limpiar Pantalla
		Escribir "*****************************************************"
		Escribir "/// BIENVENIDO/A A TU POLLERA POR EXCELENCIA ///"
		Escribir "*****************************************************"
		Escribir ""
		Escribir "¿Qué deseas ordenar el dia de hoy? Total actual: $", Total_Compra
		Escribir ""
		
		Escribir " Combo 1: 1 pza pollo, papas fritas y bebida | $5"
		Escribir " Combo 2: 2 pzas pollo, papas fritas y bebida | $8"
		Escribir " Combo 3: 3 pzas pollo, papas fritas, ensalada y bebida | $10"
		Escribir " 0. Salir y Pagar"
		Escribir "-----------------------------------------------------"
		Escribir Sin Saltar "Ingresa el número de tu opción: "
		Leer Opcion
		
		Segun Opcion Hacer
			1:
				Total_Compra <- Total_Compra + 5
				Esperar Tecla
			2:
				Total_Compra <- Total_Compra + 8
				Esperar Tecla
			3:
				Total_Compra <- Total_Compra + 10
				Esperar Tecla
			0:
				Esperar 1 Segundos
			De Otro Modo:
				Escribir "Opción no válida. Intenta de nuevo."
				Esperar Tecla
		Fin Segun
		
	Hasta Que Opcion = 0
	
	// --- SECCIÓN DE TIPO DE SERVICIO ---
	Limpiar Pantalla
	Escribir "*****************************************************"
	Escribir ">>> TIPO DE SERVICIO <<<"
	Escribir "1. Comer aqui"
	Escribir "2. Para llevar (costo extra $1.50)"
	Escribir Sin Saltar "Seleccione tipo de servicio: "
	Leer Tipo_Servicio
	
	Si Tipo_Servicio = 2 Entonces
		Total_Compra <- Total_Compra + 1.50 // Agregamos el costo de delivery
		Escribir "Se ha agregado $1.50 por servicio a domicilio."
	SiNo
		Escribir "Servicio: Comer aquí."
	FinSi
	Esperar Tecla
	
	// --- SECCIÓN DE PAGOS --- (La moví un poco para mejor flujo)
	Limpiar Pantalla
	Escribir "*****************************************************"
	Escribir ">>> GESTIONAR PAGO <<<"
	Escribir "Total a pagar: $", Total_Compra // Muestra el total actualizado
	Escribir "-----------------------------------------------------"
	Escribir "1. Pagar en Efectivo"
	Escribir "2. Pagar con Tarjeta"
	Escribir Sin Saltar "Seleccione método de pago: "
	Leer Metodo_Pago
	
	// ... (Lógica de pago anterior) ...
	Segun Metodo_Pago Hacer
		1: Esperar 2 Segundos
		2: Esperar 3 Segundos
		De Otro Modo: Esperar 2 Segundos
	Fin Segun
	
	// --- RECIBO FINAL ---
	Limpiar Pantalla
	Escribir "*****************************************************"
	Escribir ">>> RECIBO FINAL <<<"
	Escribir "Total pagado: $", Total_Compra
	Escribir "Metodo: "
	
	Si Metodo_Pago = 1 Entonces 
		Escribir  "Efectivo" 
	Sino 
		Escribir  "Tarjeta" 
	FinSi
	
		Escribir "Servicio: "
		
	Si Tipo_Servicio = 1 Entonces 
		Escribir "Comer Aqui" 
	Sino 
		Escribir "Para Llevar" 
	FinSi
		
			Escribir "Gracias por tu compra. ¡Vuelve pronto!"
			Escribir "*****************************************************"
			
FinAlgoritmo


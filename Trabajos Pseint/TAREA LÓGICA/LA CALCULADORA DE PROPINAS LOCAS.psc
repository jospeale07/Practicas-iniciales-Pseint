Algoritmo CalculadoraPropinasLocas
	Definir valorComida, porcentajePropina, numPersonas Como Real
	Definir impuesto, totalConImpuesto, valorPropina, totalGeneral, valorPorPersona Como Real
	
	// 1. Entrada de datos
	Escribir "Ingrese el valor de la comida:"
	Leer valorComida
	Escribir "Ingrese el porcentaje de propina (ejemplo: 10):"
	Leer porcentajePropina
	Escribir "Ingrese el número de personas:"
	Leer numPersonas
	
	// 2. Determinar el impuesto según el rango (Condicionales)
	Si valorComida > 50000 Entonces
		impuesto <- valorComida * 0.19
	Sino
		Si valorComida >= 20000 Entonces
			impuesto <- valorComida * 0.16
		Sino
			impuesto <- valorComida * 0.10
		FinSi
	FinSi
	
	// 3. Cálculos en cascada
	totalConImpuesto <- valorComida + impuesto
	valorPropina <- totalConImpuesto * (porcentajePropina / 100)
	totalGeneral <- totalConImpuesto + valorPropina
	valorPorPersona <- totalGeneral / numPersonas
	
	// 4. Salida de resultados
	Escribir "--- RESUMEN DE LA CUENTA ---"
	Escribir "Subtotal Comida: $", valorComida
	Escribir "Impuesto aplicado: $", impuesto
	Escribir "Total con Impuesto: $", totalConImpuesto
	Escribir "Propina (sobre total + IVA): $", valorPropina
	Escribir "----------------------------"
	Escribir "TOTAL GENERAL: $", totalGeneral
	Escribir "Valor por cada persona: $", valorPorPersona
	
FinAlgoritmo

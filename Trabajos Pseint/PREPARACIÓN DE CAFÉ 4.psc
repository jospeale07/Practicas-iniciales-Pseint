Algoritmo PreparaciondeCafe
	
	Definir Ingredientes como logico
	Definir respuesta Como Caracter
	
	Escribir "Bienvenido/a al curso de la preparación de café"

	//Verificación de Ingredientes
	Escribir "¿Cuáles son los ingredientes?"
	Escribir "1. 3 Cucharadas de Café molido"
	Escribir "2. 2 Cucharadas de Azúcar"
	Escribir "3. 1/2 Taza de Leche"
	Escribir "4. 1 Taza de Agua"
	
	Escribir "Con estas cantidades puedes elaborar 1 Taza de Café. Para elaborar más, multiplica por cantidad deseada."
	
	Escribir "¿Tienes todos los ingredientes? (si/no)"
	Leer respuesta 
	Ingredientes<- (respuesta="si")
	
	Si respuesta = "no" Entonces
				Escribir "¿Te falta el café o el agua? (si/no)"
				Leer respuesta
				Si respuesta = "si" Entonces
					Escribir "Entonces no puedes seguir con la preparación a menos que tengas café y agua."
					
				SiNo
					Escribir "Omite el ingrediente faltante y sigue con la preparación."
					Escribir "La preparación"
					
					Escribir "1. Hervimos el agua..."
					Escribir "2. Preparamos la cafetera..."
					Escribir "3. Agregamos el café molido al filtro de la cafetera..."
					Escribir "4. Agregamos el agua caliente..."
					Escribir "5. Esperamos a que el café se filtre..."
					Escribir "¡El café está listo!"
					Escribir "6. Agregamos la leche a temperatura ambiente..."
					Escribir "7. Agregamos el azúcar y revolvemos suavemente..."
					Escribir "¡Ya está listo para servir en una taza, disfrútalo!"
					
				FinSi
				
			SiNo
		    Escribir "La preparación"
			Escribir "1. Hervimos el agua..."
			Escribir "2. Preparamos la cafetera..."
			Escribir "3. Agregamos el café molido al filtro de la cafetera..."
			Escribir "4. Agregamos el agua caliente..."
			Escribir "5. Esperamos a que el café se filtre..."
			Escribir "¡El café está listo!"
			Escribir "6. Agregamos la leche a temperatura ambiente..."
			Escribir "7. Agregamos el azúcar y revolvemos suavemente..."
			Escribir "¡Ya está listo para servir en una taza, disfrútalo!"
			
		
	Fin Si
	
	
FinAlgoritmo

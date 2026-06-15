Algoritmo PrepararCafe
	
	Definir Cafe , Agua , Leche , Azucar como logico
	Definir Cucharada_de_Azucar , Taza_de_Leche Como Entero
	Definir respuesta Como Caracter
	
	Escribir "Bienvenido/a al curso de preparación de Café"
	
	//Verificar los ingredientes
	Escribir "¿Tienes café molido disponible?"
	Escribir "Responde utilizando Si o No"
	Leer respuesta
	Cafe<-(respuesta = "Si")
	
	Escribir "¿Tienes agua disponible?"
	Escribir "Responde utilizando Si o No"
	Leer respuesta
	Agua<-(respuesta = "Si")
	
	Escribir "¿Tienes azúcar disponible?"
	Escribir "Responde utilizando Si o No"
	Leer respuesta
	Azucar<-(respuesta = "Si")
	
	Escribir "¿Tienes leche disponible?"
	Escribir "Responde utilizando Si o No"
	Leer respuesta
	Leche<-(respuesta = "Si")
	
	Si Cafe Y Agua Entonces
		Escribir "1. Hervimos el agua..."
		Escribir "2. Preparamos la cafetera..."
		Escribir "3. Agregamos el café molido al filtro de la cafetera..."
		Escribir "4. Agregamos el agua caliente..."
		Escribir "5. Esperamos a que el café se filtre..."
		Escribir "¡El café está listo!"
		
		
		Escribir "¿Deseas agregarle azucar?"
		Escribir "Responde usando Si o No"
		Leer respuesta
		Si respuesta = "Si" Entonces
			Escribir "¿Cuántas cucharadas?"
			Leer Cucharada_de_Azucar
			Escribir "Revolvemos..."
		    Escribir "¡Listo!"
		SiNo
			Escribir "Servimos el café sin azucar"
		Fin Si
		
		Escribir "¿Deseas agregarle leche?"
		Escribir "Responde usando Si o No"
		Leer respuesta
		Si respuesta = "Si" Entonces
			Escribir "¿Cuántas tazas?"
			Leer Taza_de_Leche
			Escribir "Revolvemos..."
		    Escribir "¡Listo!"
			Escribir "¡Disfruta tu café!"
		SiNo
			Escribir "Servimos el café sin leche"
			Escribir "¡Disfruta tu café!"
		Fin Si
		
	SiNo
		Escribir "Al no contar con Café molido o Agua, no se puede preparar un café."
		Escribir "Consigue los ingredientes y vuelve a intentarlo."
	Fin Si
	
FinAlgoritmo

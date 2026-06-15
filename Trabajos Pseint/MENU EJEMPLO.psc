Algoritmo MenuEstetico
	Definir opcion Como Entero
	
	Repetir
		// Limpia el texto anterior para mantener la estética
		Limpiar Pantalla 
		
		// Encabezado estilizado con caracteres ASCII
		Escribir "******************************************"
		Escribir "*       SISTEMA DE GESTION PROFESIONAL   *"
		Escribir "******************************************"
		Escribir ""
		Escribir " [1] Ver Perfil de Usuario"
		Escribir " [2] Configuración del Sistema"
		Escribir " [3] Creditos"
		Escribir " [0] Salir"
		Escribir ""
		Escribir "------------------------------------------"
		Escribir Sin Saltar " Seleccione una opción: "
		Leer opcion
		
		Segun opcion Hacer
			1:
				Limpiar Pantalla
				Escribir ">>> PERFIL DE USUARIO <<<"
				Escribir "Nombre: Programador PSeInt"
				Escribir "Nivel: Estético"
				Escribir ""
				Escribir "Presione una tecla para volver..."
				Esperar Tecla
			2:
				Limpiar Pantalla
				Escribir ">>> CONFIGURACION <<<"
				Escribir "Optimizando recursos..."
				Esperar 1 Segundos // Pausa dramática para simular carga
				Escribir "Listo!"
				Esperar Tecla
			3:
				Limpiar Pantalla
				Escribir "Desarrollado con mucha dedicacion."
				Escribir "Codigo ASCII: ", ConvertirACaracter (0169), " 2024" // Muestra el símbolo de copyright
				Esperar Tecla
			0:
				Escribir "Saliendo del programa..."
				Esperar 1 Segundos
			De Otro Modo:
				Escribir "Opción inválida. Intente de nuevo."
				Esperar 1 Segundos
		Fin Segun
		
	Hasta Que opcion = 0
	
	Escribir "¡Gracias por usar el programa!"
FinAlgoritmo


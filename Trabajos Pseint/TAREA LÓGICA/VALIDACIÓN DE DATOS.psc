Algoritmo Validacion_de_Datos
	
	Definir contraseña , usuario , us_correcto , con_correcta Como Cadena
	Definir intentos , maximos_intentos Como Entero
	Definir valido Como Logico
	
	intentos<-1
	maximos_intentos<-3
	valido<-Falso
	us_correcto<-"jospa107"
	con_correcta<-"12345678"
	
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	Escribir "[]                                                                      []"
	Escribir "[]                           ¡Bienvenido/a!                             []"
	Escribir "[]                                                                      []"
	Escribir "[]            Para acceder a tu cuenta, introduce el usuario            []"
	Escribir "[]                y la contraseña de mínimo 8 caracteres.               []"
	Escribir "[]                                                                      []"
	Escribir "[]                           ¡Advertencia!                              []"
	Escribir "[]                  Con tres (3) intentos se bloquea.                   []"
	Escribir "[]                                                                      []"
	Escribir "[][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][][]"
	
	Escribir ""
	Escribir ""
	
	Mientras valido=Falso Y intentos <= maximos_intentos Hacer
		Escribir "--------------------------------------------------------------------------"
		Escribir "|                           Intento #" , intentos , " de " , maximos_intentos , "."
		Escribir "|"
		Escribir "|       * Usuario: " Sin Saltar
		Leer usuario
		Escribir "|"
		Escribir "|       * Contraseña: " Sin Saltar
		Leer contraseña 
		Escribir "--------------------------------------------------------------------------"
		Si	usuario==us_correcto Y contraseña==con_correcta Entonces
			Escribir "|                          ¡Acceso concedido!"
			Escribir "|                    Disfruta tu experiencia " , usuario
			valido<-Verdadero
			Escribir "--------------------------------------------------------------------------"
		SiNo
			Si usuario<>us_correcto Entonces
				Escribir "|                         El usuario no es válido"
				Escribir "--------------------------------------------------------------------------"
			FinSi
		
			Si Longitud(contraseña)<8 Entonces
				
				Escribir "|                          ¡Error!"
				Escribir "|        La contraseña debe tener al menos 8 caracteres."
				Escribir "--------------------------------------------------------------------------"
			SiNo
				Si contraseña<>con_correcta Entonces
					Escribir "|                             La contraseña no es válida"
					Escribir "--------------------------------------------------------------------------"
				FinSi
			FinSi
			
				intentos <- intentos + 1
				
				Si valido=Falso Y intentos <= maximos_intentos Entonces
					Escribir "|                        Presione una tecla para reintentar..."
					Escribir "--------------------------------------------------------------------------"
					Esperar Tecla
					Borrar Pantalla
				FinSi
		FinSi
	Fin Mientras
	
	Si valido=Falso Entonces
		Escribir "|                             ¡Acceso bloqueado!"
		Escribir "|                   Has superado el número máximo de intentos."
		Escribir "--------------------------------------------------------------------------"
	Fin Si
	
	
	
FinAlgoritmo

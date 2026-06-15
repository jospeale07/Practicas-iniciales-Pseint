Algoritmo Par_o_Impar
	
	Definir dato Como Entero
	
	Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	Escribir ":::                           ¡Bienvenido/a!                                  :::"
	Escribir ":::                                                                           :::"
	Escribir ":::  El número que ingreses será evaluado y se confirmará si es par o impar.  :::"
	Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	Escribir ""
	Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	Escribir Sin Saltar ":::  Número entero: "
	Leer dato 
	Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	Escribir ""
	Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	Si dato MOD 2 = 0 Entonces
		Escribir ":::  El número " , dato , " que indicaste, entra en la clasificación matemática par      :::"
		Escribir ":::          al ser divisible por 2 y obtener un resto igual a 0.             :::"
		Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	SiNo
		Escribir ":::  El número " , dato , " que indicaste, entra en la clasificación matemática impar    :::"
		Escribir ":::          al no ser divisible por 2 y obtener un resto diferente de 0.     :::"
		Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	Fin Si
	
	
FinAlgoritmo

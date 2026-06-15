Algoritmo Tabla_de_Multiplicar
	Definir N , i Como Entero
	Definir nombre Como Caracter
	
	Escribir "///////////////////////////////////////////////////////////////"
	Escribir "Ingresa tu nombre"
	Leer nombre
	Escribir "///////////////////////////////////////////////////////////////"
	Escribir "Ingresa el número del que deseas saber su tabla de multiplicar."
	Leer N
	Escribir "///////////////////////////////////////////////////////////////"
	Esperar 1.5 Segundos
	
	Limpiar Pantalla
	Escribir "//////////////////////////////////////////"
	Escribir "///     Escogiste la tabla del " , N ".      ///"
	Escribir "//////////////////////////////////////////"
	Escribir ""
	Para i<-1 Hasta 10 Hacer
		Escribir "--------------"
		Escribir "| " N , " x " , i , " = " , N*i " |"
		Escribir "--------------"
	Fin Para
	Escribir ""
	Escribir "////////////////////////////////////////////"
	Escribir "///         ¡Felicidades " , nombre "!           ///"
	Escribir "///   Has aprendido la tabla del " , N , ".      ///"
	Escribir "////////////////////////////////////////////"
	
FinAlgoritmo

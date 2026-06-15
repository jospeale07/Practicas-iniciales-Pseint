//########################################################
//# Nombre del Programa: Sucesión de Fibonacci           #
//# Autor: José A. Pacheco Perdomo                       #
//# Version: 1.0                                         #
//# Descripcion: Sucesión de 'n' cantidad de números     #
//#	             sumando los dos anteriores.             #
//########################################################

Algoritmo suseción_fibonacci
	
	Definir primerNumero, segundoNumero, secuencia, n, menu Como Entero
	
	//Inicialización de variables
	primerNumero = 0
	segundoNumero = 1
	secuencia = primerNumero + segundoNumero
	n = nulo
	menu = nulo
	
	//Programación del proceso
	Repetir
	Escribir '°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°'
	Escribir 'BIENVENIDO/A	 A LA SECUENCIA DE FIBONACCI'
	Escribir '°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°'
	Escribir 'Para iniciar la secuencia, deberá escribir un número entre el 1 y el 10 que indicarán la cantidad de números a mostrar'
	Escribir '°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°'
	Escribir 'Para finalizar escriba 11'
	Leer menu
	Limpiar Pantalla
	
	Si n >= 0 Y n < 11 Entonces
		Escribir 'Coloque un primer número'
		leer n
		Limpiar Pantalla
	FinSi
	
	Segun menu Hacer
		1:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		2:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		3:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		4:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		5:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		6:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		7:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		8:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		9:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		10:
			Para i=1 Hasta n Hacer
				Escribir primerNumero
				secuencia = primerNumero+segundoNumero
				primerNumero = segundoNumero
				segundoNumero = secuencia
			FinPara 
		11:
			Escribir '°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°'
			Escribir 'Saliendo del Programa, gracias por usarlo'
			Escribir '°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°°'
		De Otro Modo:
			Escribir 'Coloca un número entre 1 y 11'
	Fin Segun
	
	Escribir 'Presiona una tecla para continuar'
	Esperar Tecla 
	Limpiar Pantalla
	
	Hasta Que menu == 11
FinAlgoritmo

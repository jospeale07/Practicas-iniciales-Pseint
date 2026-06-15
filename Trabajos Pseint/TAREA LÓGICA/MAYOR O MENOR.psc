Algoritmo Mayor_o_Menor
	Definir a , b , numero_mayor Como Real
	
	Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	Escribir ":::                           ¡Bienvenido/a!                                  :::"
	Escribir ":::                                                                           :::"
	Escribir ":::  Ingresa dos números para confirmar cual de ellos es el de mayor valor.   :::"
	Escribir ":::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::"
	
	Escribir ""
	Escribir "---------------------------------------------------------------------------------"
	Escribir "Primer número:"
	Leer a
	Escribir "---------------------------------------------------------------------------------"
	Escribir "Segundo número:"
	Leer b
	Escribir "---------------------------------------------------------------------------------"
	
	Si a > b Entonces
		numero_mayor <- a
		Escribir "El número mayor resultó ser: " , numero_mayor
		Escribir "---------------------------------------------------------------------------------"
	SiNo
		numero_mayor <- b
		Escribir "El número mayor resultó ser: " , numero_mayor
		Escribir "---------------------------------------------------------------------------------"
	Fin Si
	
FinAlgoritmo

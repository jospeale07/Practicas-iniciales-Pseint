Algoritmo Promedio_Notas
	Definir nombre Como Caracter
	Definir cantidad , i , promedio , dato , acumulado Como Real
	
	Escribir "---------------------------------------------------------------------------"
	Escribir "¡Bienvenido/a!"
	Escribir "Ingresa tu nombre"
	Leer nombre
	Escribir "---------------------------------------------------------------------------"
	Escribir nombre ,", ingresa la cantidad de notas que tienes para evaluar tu promedio:"
	Leer cantidad
	
	acumulado<-0
	Escribir "---------------------------------------------------------------------------"
	Para i<-1 Hasta cantidad Hacer
		Escribir "Ingresa tu nota ",i,":"
		Leer dato
		acumulado<-acumulado+dato
	FinPara
	
	promedio<-acumulado/cantidad
	Limpiar Pantalla
	Escribir "-----------------------------------------------------------------"
	Escribir "El promedio es: ",promedio
	Escribir "-----------------------------------------------------------------"
	
	Si promedio >= 3.0 Entonces
		Escribir "¡Felicidades " , nombre , "!"
		Escribir "Has aprobado tu materia"
		Escribir "-----------------------------------------------------------------"
	SiNo
		Escribir "¡Has reprobado " , nombre , "!"
		Escribir "Vuelve a intentarlo el próximo semestre"
		Escribir "-----------------------------------------------------------------"
	Fin Si
	
FinAlgoritmo
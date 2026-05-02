Funcion opcion1(seleccion_carro, tiempo, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas)
	
	Escribir "CARRO"
	Escribir "Tarifa por hora Q10.00"
	calculo(seleccion_carro, tiempo, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas)	
	
	contadorfinal[seleccion_carro] <- contadorfinal[seleccion_carro] + 1
	contador[seleccion_carro] <- contador[seleccion_carro] + 1
	
FinFuncion

Funcion opcion2(seleccion_carro, tiempo, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas)
	Escribir "Moto"
	Escribir "Tarifa por hora Q5.00"
	calculo(seleccion_carro, tiempo, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas)	
	contadorfinal[seleccion_carro] <- contadorfinal[seleccion_carro] + 1
	contador[seleccion_carro] <- contador[seleccion_carro] + 1
	
FinFuncion

Funcion calculo(seleccion_carro, tiempo, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas)
	Definir horas, subtotal, descuento, total, hora1, hora2 Como Real
	descuento <- 0
	Repetir
		Escribir "Ingrese el tiempo que estuvo en horas:"
		Leer horas
		
		Si horas <= 0 Entonces
			Escribir "Error: las horas deben ser mayor a 0"
		FinSi
	Hasta Que horas > 0
	

	suma_horas[1] <- suma_horas[1] + horas
	
	Si horas > max_horas[1] Entonces
		max_horas[1] <- horas
	FinSi
	
	Si seleccion_carro = 1 Entonces
		subtotal <- horas * 10
		tiempo[seleccion_carro, contador[seleccion_carro]] <- horas
		Si horas >= 4 Entonces
			descuento <- subtotal * 0.10
			descuento_diez[seleccion_carro] <- descuento_diez[seleccion_carro] + 1
		FinSi
		
		total <- subtotal - descuento
		cobro_turno[seleccion_carro] <- cobro_turno[seleccion_carro] + total
		
		Escribir "Subtotal: Q", subtotal
		Escribir "Descuento: Q", descuento
		Escribir "Monto total a pagar: Q", total
		Escribir "=============================="
		Escribir " "
	FinSi
	
	Si seleccion_carro = 2 Entonces
		subtotal <- horas * 5
		tiempo[seleccion_carro, contador[seleccion_carro]] <- horas
		Si horas >= 4 Entonces
			descuento <- subtotal * 0.10
			descuento_diez[seleccion_carro] <- descuento_diez[seleccion_carro] + 1
		FinSi
		
		total <- subtotal - descuento
		cobro_turno[seleccion_carro] <- cobro_turno[seleccion_carro] + total
		
		Escribir "Subtotal: Q", subtotal
		Escribir "Descuento: Q", descuento
		Escribir "Monto total a pagar: Q", total
		Escribir "=============================="
		Escribir " "
	FinSi
	
FinFuncion

Algoritmo SISTEMA_COBRO
	Definir seleccion_carro, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas Como Entero
	Definir opcion, operante Como Cadena
	Definir tiempo Como Real
	Definir promedio Como Real
	Dimension tiempo[2, 15], cobro_turno[2], descuento_diez[2]
	Dimension contador[2]
	Dimension contadorfinal[2]
	Dimension suma_horas[1]
	Dimension max_horas[1]
	
	contador[1] <- 1
	contador[2] <- 1
	contadorfinal[1] <- 0
	contadorfinal[2] <- 0
	cobro_turno[1] <- 0
	cobro_turno[2] <- 0
	descuento_diez[1] <- 0
	descuento_diez[2] <- 0
	suma_horas[1] <- 0
	max_horas[1] <- 0
	
	Escribir "Ingrese el nombre del operante en turno:"
	Leer operante
	
	Repetir
		Escribir ""
		Escribir "Bienvenido al sistema de cobro: ->", operante
		Escribir ""
		Escribir "Por favor ingrese el tipo de vehiculo a cobrarle:"
		Escribir "1. Carro"
		Escribir "2. Moto"
		Leer seleccion_carro
		
		Segun seleccion_carro Hacer
			1:
				opcion1(seleccion_carro, tiempo, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas)
			2:
				opcion2(seleccion_carro, tiempo, contador, cobro_turno, descuento_diez, contadorfinal, suma_horas, max_horas)
			De Otro Modo:
				Escribir "Error: no existe esa opcion"
		FinSegun
		
		Si seleccion_carro = 1 | seleccion_carro = 2 Entonces
		Escribir ""
		Escribir "¿Desea seguir cobrando?"
		Leer opcion
		
		FinSi

		Limpiar Pantalla
	Hasta Que opcion = "no"
	
	Si (contadorfinal[1] + contadorfinal[2]) > 0 Entonces
		promedio <- suma_horas[1] / (contadorfinal[1] + contadorfinal[2])
	SiNo
		promedio <- 0
	FinSi
	
	Escribir "======================================"
	Escribir "     REPORTE DE CIERRE DE TURNO"
	Escribir "======================================"
	Escribir "Vas a salir!! te damos tu informe antes de que te vallas"
	Escribir ""
	Escribir "--- CANTIDADES ---"
	Escribir "Total de motos: ", contadorfinal[2]
	Escribir "Total de carros: ", contadorfinal[1]
	Escribir "Total de vehiculos: ", contadorfinal[1] + contadorfinal[2]
	Escribir ""
	Escribir "--- FINANZAS ---"
	Escribir "Total de dinero despues de descuento: Q", (cobro_turno[1] + cobro_turno[2])
	Escribir ""
	Escribir "--- ESTADISTICAS ---"
	Escribir "Total de vehiculos con descuento: ", (descuento_diez[1] + descuento_diez[2])
	Escribir "Promedio de horas en parqueo: ", promedio, " horas"
	Escribir "Mayor estadia registrada: ", max_horas[1], " horas"
	Escribir "======================================"
	
FinAlgoritmo
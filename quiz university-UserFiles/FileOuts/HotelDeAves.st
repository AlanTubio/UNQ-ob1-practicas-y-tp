!classDefinition: #TestDeHotelDeAves category: #HotelDeAves!
TestCase subclass: #TestDeHotelDeAves
	instanceVariableNames: 'falco vultur pepita'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'HotelDeAves'!

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:58:22'!
setUp
	
	falco := Halcon conNombre: 'Falco' YDeEdad: 5 YDePeso: 1000 * gram. 
	vultur := Condor conNombre: 'Vultur' YDeEdad: 7 YDePeso: 15000 * gram. 
	pepita := Golondrina conNombre: 'Pepita' YDeEdad: 15 YDePeso: 25 * gram. ! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:20:47'!
test001_verificarQueElHotelDeAvesInicialmenteEsVacio

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	
	Assert that: hotelDeAves tamanio isEqualTo: 0.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:20:32'!
test002_verificarQueSeAgregaPepitaAlHotel

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	hotelDeAves checkIn: pepita.
	
	Assert that: hotelDeAves tamanio isEqualTo: 1.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:20:09'!
test003_verificarQueNoSeAgrega2VecesAlMismoAve

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: pepita.
	
	Assert that: hotelDeAves tamanio isEqualTo: 1.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:20:59'!
test004_verificarQuePepitaEstaEnElHotel

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	hotelDeAves checkIn: pepita.
	
	Assert isTrue: (hotelDeAves seEncuentra: pepita).! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:21:25'!
test005_verificarQueNoEstaPepitaCuandoNoHayNadieEnElHotel

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	
	Assert isFalse: (hotelDeAves seEncuentra: pepita).! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:21:33'!
test006_verificarQuePepitaHaceCheckOut

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	hotelDeAves checkIn: pepita.
	hotelDeAves checkOut: pepita .
	
	Assert isFalse: (hotelDeAves seEncuentra: pepita).! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:28:13'!
test007_verificarQueLanzaErrorCuandoHaceCheckOutUnAveQueNoSeEncuentraEnElHotel

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	
	Assert 
	should:[hotelDeAves checkOut: pepita]
	signal: Error
	withDescription: hotelDeAves mensajeDeErrorCuandoNoSeEncuentraElAve.	! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:38:08'!
test008_verificarQuePepitaEsElUnicoConEdadMayorA10

 	| hotelDeAves mayoresA10 |
    	
	hotelDeAves := HotelDeAve new.	
	
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	mayoresA10 := Set new.
	mayoresA10 add: pepita.
	
	Assert that: (hotelDeAves mayoresDeEdadA: 10) isEqualTo: mayoresA10.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:39:40'!
test009_verificarQueDevuelveUnaListaVaciaCuandoNoEncuentraANadieMayoresA10

 	| hotelDeAves mayoresA10 |
    	
	hotelDeAves := HotelDeAve new.	
	
	mayoresA10 := Set new.
	
	Assert that: (hotelDeAves mayoresDeEdadA: 10) isEqualTo: mayoresA10.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:43:07'!
test010_verificarQueLaMensajeraEsFalco

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	Assert that: (hotelDeAves mensajera) isEqualTo: falco.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:57:58'!
test011_verificarQueElPesoTotalDeTodasLasAvesDelHotelEs16025gramos

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	Assert that: (hotelDeAves pesoTotal) isEqualTo: 16025 * gram.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:00:43'!
test012_verificarQueElPesoTotalDeTodasLasAvesDelHotelEs0gramosCuandoNoHayNadieEnElHotel

 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
	
	Assert that: (hotelDeAves pesoTotal) isEqualTo: 0 * gram.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:05:22'!
test013_verificarQueFigurenLosNombresDeTodasLasAvesDelHotel

 	| hotelDeAves nombres |
    	
	hotelDeAves := HotelDeAve new.	
			
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	nombres := Set new.
	nombres add: pepita nombre.
	nombres add: vultur nombre.
	nombres add: falco nombre.
	
	Assert that: (hotelDeAves nombresDeLosHuespedes) isEqualTo: nombres.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:13:58'!
test014_verificarQueNoTodasLasAvesTieneUnaDietaInsectivora
 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
			
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	Assert isFalse: hotelDeAves todosSonInsectivoras.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:16:21'!
test015_verificarQueTodasLasAvesTieneUnaDietaInsectivora
 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
			
	hotelDeAves checkIn: pepita.
	
	Assert isTrue: hotelDeAves todosSonInsectivoras.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:19:14'!
test016_verificarSiHayAlgunAnimalInsectivoro
 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
			
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	Assert isTrue: hotelDeAves hayAlgunInsectivoro.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:41:36'!
test017_verificarSiTodasLasAvesEstanDebiles
 	| hotelDeAves |
    	
	hotelDeAves := HotelDeAve new.	
			
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	Assert isTrue: hotelDeAves hayAvesDebilitados.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:40:28'!
test018_verificarSiAlimentaATodasLasAvesQueEstanDebil
 	| hotelDeAves aves |
    	
	hotelDeAves := HotelDeAve new.	
			
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	aves := Set new.
	aves add: pepita.
	aves add: vultur.
	aves add: falco.
	
	hotelDeAves alimentarAvesDebilitados.
	
	Assert isFalse: hotelDeAves hayAvesDebilitados.! !

!TestDeHotelDeAves methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 14:09:29'!
test019_verificarSiTodosLosAvesTienenCodigoDePaz
 	| hotelDeAves codigo |
    	
	hotelDeAves := HotelDeAve new.	
			
	hotelDeAves checkIn: pepita.
	hotelDeAves checkIn: vultur.
	hotelDeAves checkIn: falco.
	
	codigo := Dictionary new.
		
	Assert that: hotelDeAves codigoDePaz isEqualTo: codigo.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'TestDeHotelDeAves class' category: #HotelDeAves!
TestDeHotelDeAves class
	instanceVariableNames: 'pepita'!


!classDefinition: #HotelDeAve category: #HotelDeAves!
Object subclass: #HotelDeAve
	instanceVariableNames: 'aves codigoDePaz codigo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'HotelDeAves'!

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:37:08'!
alimentarAvesDebilitados
	self avesDebilitados do: [: unAve | unAve comer: 10 * gram].! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:33:41'!
avesDebilitados
	^aves select: [: unAve | unAve estaDebil]! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 14:03:11'!
checkIn: unAve 
	aves add: unAve.
	codigoDePaz at: (codigo +1) put: unAve.! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:30:07'!
checkOut: unAve 
	self verificarSiSeEncuentra: unAve.
	aves remove: unAve.! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 14:05:44'!
codigoDePaz
	
	^codigoDePaz .! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:52:59'!
elMasJoven

	^ aves detectMin: [: unAve | unAve edad]! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:20:17'!
hayAlgunInsectivoro
	^ aves anySatisfy: [: unAve | unAve esInsectivoro].! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:41:04'!
hayAvesDebilitados
	^aves anySatisfy: [:unAve | unAve estaDebil]! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 14:03:33'!
initialize
	
	aves := Set new.
	codigoDePaz := Dictionary new.
	codigo := 0.

	! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:36:47'!
mayoresDeEdadA: unaEdad 
	
	^ aves select:[: unAve | unAve edad >= unaEdad].! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:29:14'!
mensajeDeErrorCuandoNoSeEncuentraElAve

	^ 'El ave no se encuentra en el hotel'! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:52:59'!
mensajera
	^aves detect: [: unAve | unAve velocidadPromedio >= (80 * kilometer / hour)] ifNone: (self elMasJoven).! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:07:09'!
nombresDeLosHuespedes
	^aves collect: [: unAve | unAve nombre].! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:01:00'!
pesoTotal
	^aves sum:[: unAve | unAve peso] ifEmpty: 0 * gram.! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:09:20'!
seEncuentra: unAve
	^aves includes: unAve.! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:47:41'!
tamanio
	^aves size.! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:15:52'!
todosSonInsectivoras
	^aves allSatisfy: [: unAve | unAve esInsectivoro].! !

!HotelDeAve methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:30:07'!
verificarSiSeEncuentra: unAve

	^ (self seEncuentra: unAve) ifFalse: [self error: self mensajeDeErrorCuandoNoSeEncuentraElAve]! !

!classDefinition: #HormigueroTest category: #'practica2 - ej4 Hormiguero'!
TestCase subclass: #HormigueroTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/10/2024 03:39:06'!
test001_elHormigueroInicialmenteEsVacio

 	| hormiguero |
    	
	hormiguero := Hormiguero new.	
	
	Assert that: hormiguero tamanio isEqualTo: 0.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:47:13'!
test002_agregarUnaHormigaAlHormiguero

	|hormiguero unaHormiga|
	hormiguero := Hormiguero new.
	unaHormiga := Obrera new.

	hormiguero agregar: unaHormiga.
	   

     	Assert that: hormiguero tamanio isEqualTo: 1.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:59:25'!
test003_laHormigaVaHaciaLaUbicacionDelAlimento

 	|unaHormiga hojitas|
    	
	unaHormiga := Obrera new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
	
	unaHormiga irHacia: hojitas.
		
	Assert that: unaHormiga ubicacionActual isEqualTo: hojitas posicion. ! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:59:39'!
test004_laHormigaRecolectaComidaDeHojitasPorPrimeraVez

 	|unaHormiga hojitas|
    	
	unaHormiga := Obrera new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
	
	Assert that: unaHormiga cargaDeComidaActual isEqualTo: 0	 * gram.
	Assert that: hojitas gramos isEqualTo: 5 * gram.
	
	unaHormiga recolectarComidaDe: hojitas.
	
	Assert that: unaHormiga cargaDeComidaActual isEqualTo: 5 * gram.
	Assert that: hojitas gramos isEqualTo: 0 * gram.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:59:50'!
test005_laHormigaRecolectaComidaDeHojitas2vecesYVaTenerUnaCargaDe5gramosYLaHojita0Gramos

 	|unaHormiga hojitas|
    	
	unaHormiga := Obrera new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
	
	unaHormiga recolectarComidaDe: hojitas.
	unaHormiga recolectarComidaDe: hojitas.
	
	Assert that: unaHormiga cargaDeComidaActual isEqualTo: 5 * gram.
	Assert that: hojitas gramos isEqualTo: 0 * gram.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:00:08'!
test006_cantidadDeHormigasQueEstanAlLimiteEnElHormigueroSon2

 	|unaHormiga segundaHormiga tercerHormiga migajasDePan segundaMigajasDePan hojitas hormiguero |
    	
	hormiguero := Hormiguero new.
	unaHormiga := Obrera new.
	segundaHormiga := Obrera new.
	tercerHormiga := Obrera new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
	migajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0).
	segundaMigajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0).
		
	hormiguero agregar: 	unaHormiga.
	hormiguero agregar: 	segundaHormiga.
	hormiguero agregar: 	tercerHormiga.
	
	unaHormiga recolectarComidaDe: hojitas.
	segundaHormiga recolectarComidaDe: migajasDePan.
	tercerHormiga recolectarComidaDe: segundaMigajasDePan.	

	Assert that: hormiguero cantidadDeHormigasEnLimiteDeCarga isEqualTo: 2.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/10/2024 08:21:43'!
test007_cantidadDeHormigasQueEstanAlLimiteEnElHormigueroSon0CuandoNoHayNingunHormigaEnElHormiguero

 	|hormiguero|
    	
	hormiguero := Hormiguero new.

	Assert that: hormiguero cantidadDeHormigasEnLimiteDeCarga isEqualTo: 0.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:00:33'!
test008_cantidadDeGramosCargadoPorLasHormigasEsDe25Gramos

 	|unaHormiga segundaHormiga tercerHormiga migajasDePan segundaMigajasDePan hojitas hormiguero |
    	
	hormiguero := Hormiguero new.
	unaHormiga := Obrera new.
	segundaHormiga := Obrera new.
	tercerHormiga := Obrera new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
	migajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0)..
	segundaMigajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0).
		
	hormiguero agregar: 	unaHormiga.
	hormiguero agregar: 	segundaHormiga.
	hormiguero agregar: 	tercerHormiga.
	
	unaHormiga recolectarComidaDe: hojitas.
	segundaHormiga recolectarComidaDe: migajasDePan.
	tercerHormiga recolectarComidaDe: segundaMigajasDePan.	

	Assert that: hormiguero cantidadDeGramosCargadosPorLasHormigas isEqualTo: 25 * gram.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/10/2024 08:59:05'!
test009_cantidadDeGramosCargadoPorLasHormigasEsDe0GramosCuandoNoHayNingunHormiga

 	|hormiguero |
    	
	hormiguero := Hormiguero new.

	Assert that: hormiguero cantidadDeGramosCargadosPorLasHormigas isEqualTo: 0 * gram.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:00:42'!
test010_depositarYLiberarTodaLaComidaCargadaDeLasHormigasEnElHormiguero

 	|unaHormiga segundaHormiga tercerHormiga migajasDePan segundaMigajasDePan hojitas hormiguero |
    	
	hormiguero := Hormiguero new.
	unaHormiga := Obrera new.
	segundaHormiga := Obrera new.
	tercerHormiga := Obrera new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
	migajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0).
	segundaMigajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0).
		
	hormiguero agregar: 	unaHormiga.
	hormiguero agregar: 	segundaHormiga.
	hormiguero agregar: 	tercerHormiga.
	
	unaHormiga recolectarComidaDe: hojitas.
	segundaHormiga recolectarComidaDe: migajasDePan.
	tercerHormiga recolectarComidaDe: segundaMigajasDePan.	
	
	hormiguero depositarTodaLaCargaDeAlimento.

	Assert that: hormiguero cantidadDeGramosCargadosPorLasHormigas isEqualTo: 0 * gram.! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:00:51'!
test011_cantidadDeAlimentoTotalRecolectadoEsDe25Gramos

 	|unaHormiga segundaHormiga tercerHormiga migajasDePan segundaMigajasDePan hojitas hormiguero |
    	
	hormiguero := Hormiguero new.
	unaHormiga := Obrera new.
	segundaHormiga := Obrera new.
	tercerHormiga := Obrera new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
	migajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0).
	segundaMigajasDePan := MigajasDePan enPosicion: (Point x: 1 y: 0).
		
	hormiguero agregar: 	unaHormiga.
	hormiguero agregar: 	segundaHormiga.
	hormiguero agregar: 	tercerHormiga.
	
	unaHormiga recolectarComidaDe: hojitas.
	segundaHormiga recolectarComidaDe: migajasDePan.
	tercerHormiga recolectarComidaDe: segundaMigajasDePan.	
	
	hormiguero depositarTodaLaCargaDeAlimento.

	Assert that: hormiguero cantidadDeGramosCargadosPorLasHormigas isEqualTo: 0 * gram.
	Assert that: hormiguero cantidadDeGramosTotalRecolectado isEqualTo: 25 * gram.
! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/10/2024 09:02:52'!
test012_cantidadDeAlimentoTotalRecolectadoEsDe0GramosSiNoHayNingunaHormigaEnElHormiguero

 	|hormiguero |
    	
	hormiguero := Hormiguero new.
	
	hormiguero depositarTodaLaCargaDeAlimento.

	Assert that: hormiguero cantidadDeGramosCargadosPorLasHormigas isEqualTo: 0 * gram.
	Assert that: hormiguero cantidadDeGramosTotalRecolectado isEqualTo: 0 * gram.
! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:01:00'!
test013_zanganoDepositaTodaLaCargaEnElDepositoYElDepositoQueda0Gramos

 	|unaHormiga hojitas hormiguero |
    	
	hormiguero := Hormiguero new.
	unaHormiga := Zángano new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
		
	hormiguero agregar: 	unaHormiga.
	
	unaHormiga recolectarComidaDe: hojitas.	
	
	hormiguero depositarTodaLaCargaDeAlimento.

	Assert that: hormiguero cantidadDeGramosCargadosPorLasHormigas isEqualTo: 10 * gram.
	Assert that: hormiguero deposito isEqualTo: 0 * gram.
! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:01:08'!
test014_cantidadTotalDeAlimentoRecolectadoEsDe10GramosSiEsSoloZangano

 	|unaHormiga hojitas hormiguero |
    	
	hormiguero := Hormiguero new.
	unaHormiga := Zángano new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
		
	hormiguero agregar: 	unaHormiga.
	
	unaHormiga recolectarComidaDe: hojitas.	
	
	hormiguero depositarTodaLaCargaDeAlimento.

	Assert that: hormiguero cantidadDeGramosTotalRecolectado isEqualTo: 10 * gram.
	Assert that: hormiguero deposito isEqualTo: 0 * gram.
! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:01:13'!
test015_cantidadDeGramosCargadosPorLasHormigasEsDe10GramosSiEsSoloZangano

 	|unaHormiga hojitas hormiguero |
    	
	hormiguero := Hormiguero new.
	unaHormiga := Zángano new.	
	hojitas := Hojitas enPosicion: (Point x: 1 y: 0).
		
	hormiguero agregar: 	unaHormiga.
	
	unaHormiga recolectarComidaDe: hojitas.	
	
	hormiguero depositarTodaLaCargaDeAlimento.

	Assert that: hormiguero cantidadDeGramosCargadosPorLasHormigas isEqualTo: 10 * gram.
	Assert that: hormiguero deposito isEqualTo: 0 * gram.
! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 11:42:23'!
test016_soldadoAtacaCon20PuntosDeAtaque

 	|soldado|
    	
	soldado := Soldado new.	
	
	Assert that: soldado ataque isEqualTo: 20.
! !

!HormigueroTest methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:10:41'!
test017_todasLasHormigasDefiendenYHacen30PuntosDeAtaque

 	|soldado zangano hormiga hormiguero|
    	
	soldado := Soldado new.	
	zangano := Zángano new.	
	hormiga := Obrera new.	
	hormiguero := Hormiguero new.
	
	hormiguero agregar: soldado.
	hormiguero agregar: hormiga.
	hormiguero agregar: zangano.
	
	Assert that: hormiguero puntosDeAtaqueTotal isEqualTo: 30.
! !


!classDefinition: #Alimento category: #'practica2 - ej4 Hormiguero'!
Object subclass: #Alimento
	instanceVariableNames: 'gramos posicion'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!Alimento methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:56:05'!
gramos

	^gramos.! !

!Alimento methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:57:55'!
initializeConPosicion: puntoDePosicion
	
	posicion := puntoDePosicion.! !

!Alimento methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:56:12'!
posicion
	^posicion.! !

!Alimento methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:56:18'!
sacarGramos: gramosASacar
	
	gramos := gramos - gramosASacar.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Alimento class' category: #'practica2 - ej4 Hormiguero'!
Alimento class
	instanceVariableNames: ''!

!Alimento class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:57:32'!
enPosicion: puntoDePosicion
	
	^self new initializeConPosicion: puntoDePosicion.! !


!classDefinition: #CuadraditoDeAzúcar category: #'practica2 - ej4 Hormiguero'!
Alimento subclass: #CuadraditoDeAzúcar
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!CuadraditoDeAzúcar methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:58:04'!
initialize

	gramos := 1 * gram. 
! !


!classDefinition: #Hojitas category: #'practica2 - ej4 Hormiguero'!
Alimento subclass: #Hojitas
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!Hojitas methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:58:09'!
initialize

	gramos := 5 * gram. 
! !


!classDefinition: #MigajasDePan category: #'practica2 - ej4 Hormiguero'!
Alimento subclass: #MigajasDePan
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!MigajasDePan methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:58:13'!
initialize

	gramos := 10 * gram. 
! !


!classDefinition: #Hormiga category: #'practica2 - ej4 Hormiguero'!
Object subclass: #Hormiga
	instanceVariableNames: 'ubicacionActual cargaDeComidaActual puntosDeAtaque'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:49:18'!
ataque
	^puntosDeAtaque.! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:50:42'!
cargaDeComidaActual
	^cargaDeComidaActual.! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:49:43'!
cargaMaximaDeGramos

	^ 10 * gram! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:51:23'!
depositarLaCargaEnElHormiguero: hormiguero
	self subclassResponsibility.! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:37:34'!
initialize
	
	cargaDeComidaActual := 0 * gram. 
	ubicacionActual := Point x: 0 y: 0. ! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:04:05'!
initializeEnUbicacion: puntoDePosicion
	
	ubicacionActual := puntoDePosicion.! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:51:47'!
irHacia: unaUbicacion
	
	ubicacionActual := unaUbicacion posicion.! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:52:23'!
recolectarComidaDe: unAlimento 
	
	self subclassResponsibility .! !

!Hormiga methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:52:36'!
ubicacionActual
	
	^ubicacionActual! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Hormiga class' category: #'practica2 - ej4 Hormiguero'!
Hormiga class
	instanceVariableNames: ''!

!Hormiga class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:04:05'!
nacidoEn: puntoDePosicion
	
	^self new initializeEnUbicacion: puntoDePosicion.! !


!classDefinition: #Obrera category: #'practica2 - ej4 Hormiguero'!
Hormiga subclass: #Obrera
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!Obrera methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 11:26:59'!
depositarLaCargaEnElHormiguero: hormiguero
	
	self irHacia: hormiguero.
	hormiguero depositarLaCargaDeAlimentoEnElDeposito: cargaDeComidaActual. 
	cargaDeComidaActual := 0 * gram.
	! !

!Obrera methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:37:45'!
initialize
	super initialize.
	puntosDeAtaque := 10.! !

!Obrera methodsFor: 'as yet unclassified' stamp: 'Alan 5/10/2024 09:16:57'!
recolectarComidaDe: unAlimento 
	|gramosACargar|
	self irHacia: unAlimento.
	gramosACargar := ((cargaDeComidaActual - self cargaMaximaDeGramos)abs) min: (unAlimento gramos).
	cargaDeComidaActual := cargaDeComidaActual + gramosACargar.
	unAlimento sacarGramos: gramosACargar.
	
	! !


!classDefinition: #Soldado category: #'practica2 - ej4 Hormiguero'!
Hormiga subclass: #Soldado
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!Soldado methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 10:57:01'!
depositarLaCargaEnElHormiguero: unaUbicacion
	
	self irHacia: unaUbicacion.! !

!Soldado methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:37:53'!
initialize

	super initialize.
	puntosDeAtaque := 20.! !

!Soldado methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 10:56:25'!
recolectarComidaDe: unAlimento 

	self irHacia: unAlimento.
	! !


!classDefinition: #Zángano category: #'practica2 - ej4 Hormiguero'!
Hormiga subclass: #Zángano
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!Zángano methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 11:02:03'!
cargaDeComidaActual
	
	^self cargaMaximaDeGramos.! !

!Zángano methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 10:54:31'!
depositarLaCargaEnElHormiguero: unaUbicacion
! !

!Zángano methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:38:00'!
initialize

	super initialize.
	puntosDeAtaque := 0.! !

!Zángano methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 10:53:13'!
irHacia: unaUbicacion
	! !

!Zángano methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 10:52:49'!
recolectarComidaDe: unAlimento 
	
	
	! !


!classDefinition: #Hormiguero category: #'practica2 - ej4 Hormiguero'!
Object subclass: #Hormiguero
	instanceVariableNames: 'posicion deposito hormigas'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej4 Hormiguero'!

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:48:16'!
agregar: unaHormiga 
	
	hormigas add: unaHormiga.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:19:08'!
cantidadDeGramosCargadosPorLasHormigas
	
	^hormigas sum: [:hormiga | hormiga cargaDeComidaActual] ifEmpty: 0 * gram.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'Alan 5/10/2024 08:48:37'!
cantidadDeGramosTotalRecolectado
	
	^deposito + self cantidadDeGramosCargadosPorLasHormigas.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:19:13'!
cantidadDeHormigasEnLimiteDeCarga
	
	^(hormigas select: [:hormiga | (hormiga cargaDeComidaActual) = (hormiga cargaMaximaDeGramos)]) size.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 11:26:19'!
depositarLaCargaDeAlimentoEnElDeposito: gramosDeAlimento
	
	^deposito := deposito + gramosDeAlimento. ! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:19:18'!
depositarTodaLaCargaDeAlimento

	hormigas do: [:hormiga | hormiga depositarLaCargaEnElHormiguero: self]. ! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'Alan 5/13/2024 11:23:53'!
deposito.
	^deposito! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:18:58'!
initialize
	
	hormigas := Bag new.
	posicion := Point x: 0 y: 0.
	deposito := 0 * gram.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:23:36'!
initializeEnPosicion: puntoDePosicion
	
	posicion := puntoDePosicion.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'Alan 5/10/2024 07:23:08'!
posicion
	^posicion.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:19:27'!
puntosDeAtaqueTotal
	
	^hormigas sum: [:hormiga | hormiga ataque ] ifEmpty: 0.! !

!Hormiguero methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:19:32'!
tamanio
	
	^hormigas size.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Hormiguero class' category: #'practica2 - ej4 Hormiguero'!
Hormiguero class
	instanceVariableNames: ''!

!Hormiguero class methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:23:36'!
enPosicion: puntoDePosicion
	
	^self new initializeEnPosicion: puntoDePosicion.! !

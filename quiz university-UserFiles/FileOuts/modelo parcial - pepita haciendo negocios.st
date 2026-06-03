!classDefinition: #TestNegocioDePepita category: #'modelo parcial - pepita haciendo negocios'!
TestCase subclass: #TestNegocioDePepita
	instanceVariableNames: 'buenosAires rosario pepita unViaje viajeEstandar viajeDeOnda viajeCharter cordoba'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'modelo parcial - pepita haciendo negocios'!

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:50:06'!
setUp

	buenosAires := Ruta9 conKilometrajeEn: 0 * kilometer conTasaDeEmbarqueDe: 10 * peso.
	rosario := Ruta9 conKilometrajeEn: 100 * kilometer conTasaDeEmbarqueDe: 50 * peso.
	cordoba := Ruta9 conKilometrajeEn: 500 * kilometer conTasaDeEmbarqueDe: 20 * peso.
	pepita := Golondrina conInicioEn: buenosAires.
	
	unViaje := Viaje new.
	viajeEstandar := ViajeEstandar new.
	viajeDeOnda := ViajeDeOnda new.
	viajeCharter := ViajeCharter new.! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 20:44:55'!
test001_pepitaIniciaEnUnaUbicacion

	Assert that: pepita ubicacion isEqualTo: buenosAires ! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 20:49:29'!
test002_seVerificaCuantosViajeRealizoPepita

	Assert that: pepita cantidadDeViajesRealizados isEqualTo: 0 ! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 00:11:12'!
test003_seVerificaQuePepitaVuelaAUnDestinoDeManeraEstandar
	
	
	
	pepita viajaA: rosario conTipoDeViaje: viajeEstandar.
	Assert that: pepita viajesRealizados isEqualTo: {viajeEstandar}asOrderedCollection 
	! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 00:10:44'!
test004_seVerificaQuePepitaVuelaAUnDestinoDeManeraEstandarEntoncesCobra200pesos
	
	pepita viajaA: rosario conTipoDeViaje: viajeEstandar.
	
	
	Assert that: pepita costoDelUltimoViaje isEqualTo: 200 * peso
	! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 01:09:33'!
test005_seVerificaQuePepitaVuelaDeOndaAUnDestino
	
	pepita viajaA: buenosAires conTipoDeViaje: viajeDeOnda.
	
	
	Assert that: pepita costoDelUltimoViaje isEqualTo: 0 * peso
	! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 01:45:44'!
test006_seVerificaQuePepitaVuelaEnModoCharterAUnDestinoEntoncesCobra250pesos
	
	pepita viajaA: rosario conTipoDeViaje: viajeCharter.
	
	
	Assert that: pepita costoDelUltimoViaje isEqualTo: 250 * peso
	! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:45:11'!
test007_seVerificaSiEsViajeDePlacer
	
	pepita viajaA: rosario conTipoDeViaje: viajeEstandar.
	pepita viajaA: rosario conTipoDeViaje: viajeCharter .
	
	
	Assert isTrue: viajeEstandar esViajeDePlacer 
	! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:44:23'!
test008_seVerificaSiSeHizoAlMenos1ViajeDePlacer
	
	pepita viajaA: rosario conTipoDeViaje: viajeEstandar.
	pepita viajaA: rosario conTipoDeViaje: viajeCharter .
	
	
	Assert isTrue: pepita realizoViajeDePlacer
	! !

!TestNegocioDePepita methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:50:10'!
test009_seVerificaLasGananciasDeTodosLosViajes

	pepita viajaA: rosario conTipoDeViaje: viajeEstandar.
	pepita viajaA: buenosAires conTipoDeViaje: viajeCharter .
	
	
	Assert that: pepita gananciasTotales isEqualTo: 410 * peso
	! !


!classDefinition: #Golondrina category: #'modelo parcial - pepita haciendo negocios'!
Object subclass: #Golondrina
	instanceVariableNames: 'ubicacion viajesRealizados'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'modelo parcial - pepita haciendo negocios'!

!Golondrina methodsFor: 'initialization' stamp: 'gb 5/24/2024 23:12:02'!
initializeConInicioEn: unaUbicacion 
	
	ubicacion := unaUbicacion.
	viajesRealizados := OrderedCollection new.! !


!Golondrina methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 20:48:26'!
cantidadDeViajesRealizados
	
	^(self viajesRealizados)size! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 00:10:05'!
costoDelUltimoViaje
	
		^((viajesRealizados last)precio)! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:47:49'!
gananciasTotales
	
	^viajesRealizados sum: [:viaje | viaje precio]! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:43:04'!
realizoViajeDePlacer
	
	^(viajesRealizados select: [:viaje | viaje esViajeDePlacer]) notEmpty.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 20:46:38'!
ubicacion
	
	^ubicacion! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 23:08:06'!
viajaA: unaUbicacion conTipoDeViaje: unTipoDeViaje 
	

	viajesRealizados add: (unTipoDeViaje viajeHasta: unaUbicacion desde: self ubicacion).
	ubicacion := unaUbicacion.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 20:49:14'!
viajesRealizados
	
	^viajesRealizados! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Golondrina class' category: #'modelo parcial - pepita haciendo negocios'!
Golondrina class
	instanceVariableNames: ''!

!Golondrina class methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 20:46:15'!
conInicioEn: unaUbicacion 
	
	^self new initializeConInicioEn: unaUbicacion ! !


!classDefinition: #Ruta9 category: #'modelo parcial - pepita haciendo negocios'!
Object subclass: #Ruta9
	instanceVariableNames: 'kilometraje tasaDeEmbarque'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'modelo parcial - pepita haciendo negocios'!

!Ruta9 methodsFor: 'initialization' stamp: 'gb 5/25/2024 01:45:27'!
initializeConKilometrajeEn: unKilometraje conTasaDeEmbarqueDe: unaTazaDeEmbarque
	
	kilometraje := unKilometraje.
	tasaDeEmbarque := unaTazaDeEmbarque.! !


!Ruta9 methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 22:20:48'!
kilometraje

	^kilometraje ! !

!Ruta9 methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 01:45:22'!
tasaDeEmbarque

	^tasaDeEmbarque.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Ruta9 class' category: #'modelo parcial - pepita haciendo negocios'!
Ruta9 class
	instanceVariableNames: ''!

!Ruta9 class methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 01:46:03'!
conKilometrajeEn: unKilometraje conTasaDeEmbarqueDe: unaTazaDeEmbarque
	
	^self new initializeConKilometrajeEn: unKilometraje conTasaDeEmbarqueDe: unaTazaDeEmbarque! !


!classDefinition: #Viaje category: #'modelo parcial - pepita haciendo negocios'!
Object subclass: #Viaje
	instanceVariableNames: 'origen destino precio'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'modelo parcial - pepita haciendo negocios'!

!Viaje methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:35:50'!
esViajeDePlacer

	^((self kilometrosDesde: origen hasta: destino)/kilometer mod: 2) = 0! !

!Viaje methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 22:31:44'!
precio
	
	^precio! !

!Viaje methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 01:08:49'!
precioDesde: ubicacionOrigen hasta: ubicacionDestino 
	
	^100 * peso + (self precioPorViajeDesde: ubicacionOrigen hasta: ubicacionDestino) ! !

!Viaje methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 00:19:13'!
precioPorViajeDesde: ubicacionOrigen hasta: ubicacionDestino

	^ (self kilometrosDesde: ubicacionDestino hasta: ubicacionOrigen) / kilometer  * peso! !

!Viaje methodsFor: 'as yet unclassified' stamp: 'gb 5/24/2024 22:18:05'!
viajeHasta: ubicacionDestino desde: ubicacionOrigen 
	
	origen := ubicacionOrigen.
	destino := ubicacionDestino.
	precio := self precioDesde: ubicacionOrigen hasta: ubicacionDestino.! !


!Viaje methodsFor: 'nil' stamp: 'gb 5/25/2024 00:18:52'!
kilometrosDesde: ubicacionDestino hasta: ubicacionOrigen


	^ (( ((ubicacionDestino kilometraje)) - ((ubicacionOrigen kilometraje)) )abs)! !


!classDefinition: #ViajeCharter category: #'modelo parcial - pepita haciendo negocios'!
Viaje subclass: #ViajeCharter
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'modelo parcial - pepita haciendo negocios'!

!ViajeCharter methodsFor: 'as yet unclassified' stamp: 'gb 5/26/2024 17:36:54'!
esViajeDePlacer

	^false! !

!ViajeCharter methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 01:47:08'!
precioDesde: ubicacionOrigen hasta: ubicacionDestino 
	
	^(super precioDesde: ubicacionOrigen hasta: ubicacionDestino)  + (ubicacionDestino tasaDeEmbarque)! !


!classDefinition: #ViajeDeOnda category: #'modelo parcial - pepita haciendo negocios'!
Viaje subclass: #ViajeDeOnda
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'modelo parcial - pepita haciendo negocios'!

!ViajeDeOnda methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 01:07:45'!
precioDesde: ubicacionOrigen hasta: ubicacionDestino 
	
	^((self kilometrosDesde: ubicacionOrigen hasta: ubicacionDestino) < (50 * kilometer)) ifTrue: [0 * peso]  ifFalse: [super precioDesde: ubicacionOrigen hasta: ubicacionDestino]! !


!classDefinition: #ViajeEstandar category: #'modelo parcial - pepita haciendo negocios'!
Viaje subclass: #ViajeEstandar
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'modelo parcial - pepita haciendo negocios'!

!ViajeEstandar methodsFor: 'as yet unclassified' stamp: 'gb 5/25/2024 00:57:51'!
precioDesde: ubicacionOrigen hasta: ubicacionDestino 
	
	^100 * peso + (self precioPorViajeDesde: ubicacionOrigen hasta: ubicacionDestino) ! !

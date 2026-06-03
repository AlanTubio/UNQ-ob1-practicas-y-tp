!classDefinition: #CondorTest category: 'Practica2 - Aves Hotel'!
TestCase subclass: #CondorTest
	instanceVariableNames: 'velocidadPromedio vultur'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica2 - Aves Hotel'!

!CondorTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:06:37'!
setUp

		vultur _ Condor conEdad:10 * year yPeso: 10000 * gram.! !

!CondorTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 22:11:48'!
test01_unCondorGastaMasEnergiaAlVolar

	vultur volar: 10.

	Assert that: vultur energia isEqualTo: 10.! !

!CondorTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:48:10'!
test02_unCondorNOEsInsectivoro



	Assert isFalse: vultur esInsectivoro! !

!CondorTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:13:38'!
test03_unCondorEsCarnivoro



	Assert isTrue: vultur esCarnivoro! !


!classDefinition: #GolondrinaTest category: 'Practica2 - Aves Hotel'!
TestCase subclass: #GolondrinaTest
	instanceVariableNames: 'pepita'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica2 - Aves Hotel'!

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:03:13'!
setUp
	
	pepita _ Golondrina conEdad:  10 * year yPeso: 35 * gram
	! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/20/2018 17:13:51'!
test01_seTieneUnaGolondrinaRecienNacida

	
	Assert that: pepita energia isEqualTo: 45 "joules".! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:51:03'!
test02_seTieneUnaGolondrinaRecienNacidaYEstaCome10GramosSuEnergiaEsDe85Joules

	pepita comer: 10 * gram.

	Assert that: pepita energia isEqualTo: 85 "joules".! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:51:29'!
test03_seTieneUnaGolondrinaEstaVuela1KilometroSuEnergiaDisminuyeEn11SuEnergiaActual
	
	pepita  volar: 1 * kilometer .
	Assert that: pepita energia isEqualTo: 34! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:51:39'!
test04_seTieneUnaGolondrinaSePideVolarMasKilometrosDeLosQuePuede



	Assert isFalse: (pepita puedeVolar: 100 * kilometer ).! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:51:46'!
test05_seTieneUnaGolondrinaSePideVolarMenosKilometrosDeLosQuePuede



	Assert isTrue: (pepita puedeVolar: 1 * kilometer ).! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:50:14'!
test06_unaGolondrinaRecienNacidaEstaDebil



	Assert isTrue: (pepita estaDebil)! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:48:06'!
test07_lasGolondrinasSonInsectivoras

	
	Assert isTrue: pepita esInsectivoro! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:50:48'!
test08_unaGolondrinaDespuesDeComerMuchoEstaEuforica

	pepita comer: 100 * gram.
	
	Assert isTrue: pepita estaEuforica.
! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:57:24'!
test09_unaGolondrinaSabeSiEsMasViejaQueUnaEdadMenorAElla


	
	Assert isTrue: (pepita esMasViejoQue: 1 * year).
! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/21/2018 23:57:17'!
test10_unaGolondrinaSabeSiEsMasViejaQueUnaEdadMayorAElla


	
	Assert isFalse: (pepita esMasViejoQue: 20 * year).
! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:14:37'!
test11_UnaGolondrinaNoEsCarnivora

	Assert isFalse: pepita esCarnivoro .! !


!classDefinition: #HalconTest category: 'Practica2 - Aves Hotel'!
TestCase subclass: #HalconTest
	instanceVariableNames: 'vultur falco'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica2 - Aves Hotel'!

!HalconTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:09:59'!
setUp

	falco _ Halcon conEdad: 5 * year yPeso: 3000 * gram.! !

!HalconTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:11:24'!
test01_unHalconRecienNacidoEstaEuforico
	
	
	
	Assert isTrue: falco estaEuforica ! !

!HalconTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:12:23'!
test02_unHalconTieneVelocidadPromedioDe100KilometrosPorHora

	Assert that: falco  velocidadPromedio isEqualTo: (100 * kilometer / hour )! !

!HalconTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:12:16'!
test03_unHalconNOEsInsectivoro



	Assert isFalse: falco esInsectivoro! !

!HalconTest methodsFor: 'as yet unclassified' stamp: 'gt 9/22/2018 00:14:07'!
test04_unHalconEsCarnivoro



	Assert isTrue: falco esCarnivoro! !


!classDefinition: #Ave category: 'Practica2 - Aves Hotel'!
Object subclass: #Ave
	instanceVariableNames: 'nombre energia edad peso'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica2 - Aves Hotel'!

!Ave methodsFor: 'accessing' stamp: 'gt 9/21/2018 22:05:43'!
edad
	
	^edad! !

!Ave methodsFor: 'accessing' stamp: 'gt 9/21/2018 22:05:46'!
energia
	^ energia.! !

!Ave methodsFor: 'accessing' stamp: 'gt 9/21/2018 22:06:00'!
nombre
	
	^nombre! !

!Ave methodsFor: 'accessing' stamp: 'gt 9/21/2018 22:49:48'!
peso
	^ peso.! !

!Ave methodsFor: 'accessing' stamp: 'gt 9/22/2018 00:04:47'!
velocidadPromedio

	self subclassResponsibility .! !


!Ave methodsFor: 'private' stamp: 'gt 9/21/2018 23:53:25'!
costeEnergeticoPorVolar: unosKilometros

	^ unosKilometros amount + ( self levantarVuelo)! !

!Ave methodsFor: 'private' stamp: 'gt 9/21/2018 22:05:56'!
levantarVuelo
	^10 "costo fijo"! !


!Ave methodsFor: 'accion' stamp: 'gt 9/21/2018 23:52:19'!
comer: unosGramos

	energia _ energia + (unosGramos * 4 ) amount .! !

!Ave methodsFor: 'accion' stamp: 'gt 9/21/2018 22:06:11'!
volar: unosKilometros

	energia _ energia - (self costeEnergeticoPorVolar:unosKilometros ).! !


!Ave methodsFor: 'initialize - private' stamp: 'gt 9/22/2018 00:04:23'!
conEdad: unaEdad yPeso: unPeso
	
	edad _ unaEdad .
	peso _ unPeso.! !

!Ave methodsFor: 'initialize - private' stamp: 'gt 9/21/2018 22:10:42'!
initialize

	self subclassResponsibility .! !


!Ave methodsFor: 'testing' stamp: 'gt 9/22/2018 00:14:58'!
esCarnivoro
	self subclassResponsibility! !

!Ave methodsFor: 'testing' stamp: 'gt 9/21/2018 23:47:44'!
esInsectivoro
	self subclassResponsibility .! !

!Ave methodsFor: 'testing' stamp: 'gt 9/21/2018 22:43:26'!
esMasViejoQue:unaEdad

	^ unaEdad  < edad 
	! !

!Ave methodsFor: 'testing' stamp: 'gt 9/21/2018 22:05:54'!
estaDebil
	^ energia <= 45.! !

!Ave methodsFor: 'testing' stamp: 'gt 9/21/2018 23:54:38'!
estaEuforica
	^ energia >= 100! !

!Ave methodsFor: 'testing' stamp: 'gt 9/21/2018 22:06:05'!
puedeVolar: unosKilometros

	^ (self costeEnergeticoPorVolar: unosKilometros )<= energia.
	! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Ave class' category: 'Practica2 - Aves Hotel'!
Ave class
	instanceVariableNames: ''!

!Ave class methodsFor: 'initialization' stamp: 'gt 9/22/2018 00:03:53'!
conEdad: unaEdad yPeso: unPeso
	^ self new conEdad: unaEdad yPeso: unPeso! !


!classDefinition: #Condor category: 'Practica2 - Aves Hotel'!
Ave subclass: #Condor
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica2 - Aves Hotel'!

!Condor methodsFor: 'private' stamp: 'gt 9/21/2018 23:53:35'!
comer: unosGramos

	energia _ energia + (unosGramos * 8 ) amount.! !

!Condor methodsFor: 'private' stamp: 'gt 9/21/2018 23:53:40'!
costeEnergeticoPorVolar: unosKilometros

	^ (unosKilometros * 2 ) amount  + ( self levantarVuelo)! !

!Condor methodsFor: 'private' stamp: 'gt 9/21/2018 23:47:52'!
esInsectivoro

	^ false.! !

!Condor methodsFor: 'private' stamp: 'gt 9/21/2018 22:08:19'!
initialize

	energia _ 50" joules".! !

!Condor methodsFor: 'private' stamp: 'gt 9/21/2018 22:10:12'!
levantarVuelo

	^ 20 " costo fijo "! !

!Condor methodsFor: 'private' stamp: 'gt 9/22/2018 00:08:31'!
velocidadPromedio 

	^ (55 * kilometer  / hour ) ! !


!Condor methodsFor: 'testing' stamp: 'gt 9/22/2018 00:13:27'!
esCarnivoro
	^ true.! !


!classDefinition: #Golondrina category: 'Practica2 - Aves Hotel'!
Ave subclass: #Golondrina
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica2 - Aves Hotel'!

!Golondrina methodsFor: 'testing' stamp: 'gt 9/22/2018 00:14:44'!
esCarnivoro
	^ false.! !

!Golondrina methodsFor: 'testing' stamp: 'gt 9/21/2018 23:47:58'!
esInsectivoro 

	^ true.! !

!Golondrina methodsFor: 'testing' stamp: 'gt 9/21/2018 22:10:49'!
initialize 

energia _ 45 "joules".! !

!Golondrina methodsFor: 'testing' stamp: 'gt 9/21/2018 22:10:25'!
levantarVuelo
	^10 "costo fijo"! !

!Golondrina methodsFor: 'testing' stamp: 'gt 9/22/2018 00:08:34'!
velocidadPromedio 

	^ (35 * kilometer  / hour ) ! !


!classDefinition: #Halcon category: 'Practica2 - Aves Hotel'!
Ave subclass: #Halcon
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica2 - Aves Hotel'!

!Halcon methodsFor: 'initialize - private' stamp: 'gt 9/22/2018 00:10:25'!
initialize
	
	energia _ 100 "joules".! !


!Halcon methodsFor: 'accessing' stamp: 'gt 9/22/2018 00:10:45'!
velocidadPromedio
	^ 100 * kilometer / hour .! !


!Halcon methodsFor: 'testing' stamp: 'gt 9/22/2018 00:14:04'!
esCarnivoro
	^ true! !

!Halcon methodsFor: 'testing' stamp: 'gt 9/22/2018 00:12:06'!
esInsectivoro
	^ false.! !

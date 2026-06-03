!classDefinition: #GolondrinaTest category: #'Ejercicio Golondrina'!
TestCase subclass: #GolondrinaTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Ejercicio Golondrina'!

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2024 15:48:20'!
test01_unaGolondrinaNaceCon45JoulesDeEnergia

	| unaGolondrina |
	unaGolondrina := Golondrina new.

	Assert that: unaGolondrina energia isEqualTo: 45 * joule.! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2024 15:51:36'!
test02_unaGolondrinaCuandoComeAumentaSuEnergia

	| unaGolondrina |
	unaGolondrina := Golondrina new.
	
	unaGolondrina comer: 1 * gram.

	Assert that: unaGolondrina energia isEqualTo: 49 * joule.! !


!classDefinition: #Golondrina category: #'Ejercicio Golondrina'!
Object subclass: #Golondrina
	instanceVariableNames: 'energia'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Ejercicio Golondrina'!

!Golondrina methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2024 16:03:45'!
comer: unaCantidadDeGramos

	energia := energia + (self energiarPorAdquirirTasComer: unaCantidadDeGramos).! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2024 15:54:09'!
energia
	^ energia.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2024 16:03:38'!
energiarPorAdquirirTasComer: unaCantidadDeGramos

	^ unaCantidadDeGramos / gram * 4 * joule! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2024 15:55:23'!
initialize

	energia := 45 * joule.! !

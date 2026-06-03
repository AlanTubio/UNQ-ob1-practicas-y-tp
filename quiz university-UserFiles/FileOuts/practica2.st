!classDefinition: #GolondrinaTest category: #practica2!
TestCase subclass: #GolondrinaTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2'!

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 16:25:35'!
test01_unaGolondrinaNaceCon45JoulesDeEnergia

	| unaGolondrina |
	unaGolondrina := Golondrina new.

	Assert that: unaGolondrina energia isEqualTo: 45 * joule.! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 16:34:51'!
test02_unaGolondrinaCuandoComeAumentaSuEnergia

	| unaGolondrina |
	unaGolondrina := Golondrina new.
	
	unaGolondrina comer: 1 * gram.

	Assert that: unaGolondrina energia isEqualTo: 49 * joule.! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 17:01:28'!
test03_unaGolondrinaCuandoVuelaConsumeEnergia

	| unaGolondrina |
	unaGolondrina := Golondrina new.
	
	unaGolondrina volar: 1 * kilometer .

	Assert that: unaGolondrina energia isEqualTo: 34 * joule.! !

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 17:40:40'!
test04_unaGolondrinaCuandoVuelaNoTieneSuficienteEnergiaYTiraError

	| unaGolondrina |
	unaGolondrina := Golondrina new.

	Assert 
		should:[unaGolondrina volar: 40 * kilometer]
		signal: Error
		withDescription: unaGolondrina mensajeDeErrorCuandoEsEnergiaInsuficiente.	! !


!classDefinition: #Golondrina category: #practica2!
Object subclass: #Golondrina
	instanceVariableNames: 'energia'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2'!

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 16:37:15'!
comer: unaCantidadDeGramos
	
	| energiaAdquiridaPorComer |
	energiaAdquiridaPorComer  := (unaCantidadDeGramos / gram) * 4 * joule.
	
	energia := energia + energiaAdquiridaPorComer.
	! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 17:29:35'!
costoEnergeticoFijoPorVolar

	^ 10 * joule.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 17:29:38'!
costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros

	^ (unaDistanciaEnKilometros / kilometer) * joule.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 16:34:16'!
energia
	
	^energia.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 16:59:56'!
energiaAConsumirPorVolar: unaDistanciaEnKilometros

	^ (self costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros) + (self costoEnergeticoFijoPorVolar)! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 16:28:19'!
initialize
	energia := 45 * joule.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 17:30:38'!
mensajeDeErrorCuandoEsEnergiaInsuficiente

	^ 'energia insuficiente'.! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 17:44:45'!
validarQueHaySuficienteEnergiaParaVolar: unaDistanciaEnKilometros

	^ self energia  < (self energiaAConsumirPorVolar: unaDistanciaEnKilometros) ifTrue:[	self error: self mensajeDeErrorCuandoEsEnergiaInsuficiente]! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 17:43:13'!
volar: unaDistanciaEnKilometros 
	self validarQueHaySuficienteEnergiaParaVolar: unaDistanciaEnKilometros.
	energia := energia - (self energiaAConsumirPorVolar: unaDistanciaEnKilometros)
	! !

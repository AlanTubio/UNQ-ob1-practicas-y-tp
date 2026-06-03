!classDefinition: #abby category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #abby
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'abby class' category: #'Practica 1 - Pepita'!
abby class
	instanceVariableNames: ''!

!abby class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:47:44'!
rutina: unGolondrina
	
	unGolondrina volar:  3 * kilometer.
	unGolondrina comer: 50 * gram.


	
	! !


!classDefinition: #buenosAires category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #buenosAires
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'buenosAires class' category: #'Practica 1 - Pepita'!
buenosAires class
	instanceVariableNames: ''!

!buenosAires class methodsFor: '-- all --' stamp: 'A 3/27/2024 17:05:46'!
kilometraje
	^0*kilometer.! !


!classDefinition: #cordoba category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #cordoba
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'cordoba class' category: #'Practica 1 - Pepita'!
cordoba class
	instanceVariableNames: ''!

!cordoba class methodsFor: 'as yet unclassified' stamp: 'A 3/27/2024 17:07:26'!
kilometraje
	^800*kilometer.! !


!classDefinition: #debil category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #debil
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'debil class' category: #'Practica 1 - Pepita'!
debil class
	instanceVariableNames: ''!

!debil class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:42:48'!
para: unaGolondrina
	^unaGolondrina estaDebil.! !

!debil class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:45:38'!
realizarDeseoPara: unaGolondrina
	unaGolondrina realizarDeseoCuandoEstaDebil.! !


!classDefinition: #dionisia category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #dionisia
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'dionisia class' category: #'Practica 1 - Pepita'!
dionisia class
	instanceVariableNames: 'lugar energia entrenadorAsignado'!

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:48:53'!
asignarEntrenador: unEntrenador
	entrenadorAsignado := unEntrenador .
	! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:25:47'!
comer: unaCantidadDeGramos
	
	| energiaAdquiridaPorComer |
	energiaAdquiridaPorComer  := (unaCantidadDeGramos / gram) * 2* joule.
	
	energia := energia + energiaAdquiridaPorComer
	! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros

	^ (unaDistanciaEnKilometros / kilometer) * joule.! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:44'!
costoFijoEnergeticoPorVolar
	^25 * joule.! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
distanciaHacia: unLugar

	^ (lugar kilometraje - unLugar)abs! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
energia
	^ energia! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
energiaAConsumirPorVolar: unaDistanciaEnKilometros

	^ (self costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros) + (self costoFijoEnergeticoPorVolar)! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:49:10'!
entrenador
	^entrenadorAsignado.! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:49:15'!
entrenar
	entrenadorAsignado rutina: self.! !

!dionisia class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	lugar := buenosAires.
	energia := (SimpleMeasure basicNew instVarAt: 1 put: 6445; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	entrenadorAsignado := nil.! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
lugarActual
	
	^lugar.! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
nacer
	energia := 45 * joule.
	lugar := buenosAires.! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
puedeIrA: unLugar
	
	^ (self energiaAConsumirPorVolar: (self distanciaHacia: unLugar kilometraje)) < energia.
	
	! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
volar: unaDistanciaEnKilometros
	
	energia := energia - (self energiaAConsumirPorVolar: unaDistanciaEnKilometros).
	! !

!dionisia class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:50'!
volarHacia: unLugar  

	self volar: (self distanciaHacia: unLugar kilometraje).
	lugar := unLugar.! !


!dionisia class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	lugar := buenosAires.
	energia := (SimpleMeasure basicNew instVarAt: 1 put: 6445; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	entrenadorAsignado := nil.! !


!classDefinition: #estadoDeAnimo category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #estadoDeAnimo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'estadoDeAnimo class' category: #'Practica 1 - Pepita'!
estadoDeAnimo class
	instanceVariableNames: ''!

!estadoDeAnimo class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:57:01'!
para: unaGolondrina
	^{ tranquilo . debil . euforica } detect: [:estadoDeAnimo | estadoDeAnimo para: unaGolondrina]! !


!classDefinition: #euforica category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #euforica
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'euforica class' category: #'Practica 1 - Pepita'!
euforica class
	instanceVariableNames: ''!

!euforica class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:41:46'!
para: unaGolondrina
	^unaGolondrina estaEuforica .! !

!euforica class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:44:24'!
realizarDeseoPara: unaGolondrina
	unaGolondrina realizarDeseoCuandoEstaEuforica.
	! !


!classDefinition: #pepita category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #pepita
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'pepita class' category: #'Practica 1 - Pepita'!
pepita class
	instanceVariableNames: 'energia lugar entrenadorAsignado'!

!pepita class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:39:10'!
asignarEntrenador: unEntrenador
	entrenadorAsignado := unEntrenador .! !

!pepita class methodsFor: '-- all --' stamp: 'A 3/27/2024 15:11:30'!
comer: unaCantidadDeGramos
	
	| energiaAdquiridaPorComer |
	energiaAdquiridaPorComer  := (unaCantidadDeGramos / gram) * 4 * joule.
	
	energia := energia + energiaAdquiridaPorComer
	! !

!pepita class methodsFor: '-- all --' stamp: 'A 3/27/2024 17:18:19'!
costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros

	^ (unaDistanciaEnKilometros / kilometer) * joule.! !

!pepita class methodsFor: '-- all --' stamp: 'A 3/27/2024 15:31:45'!
costoFijoEnergeticoPorVolar
	^10 * joule.! !

!pepita class methodsFor: '-- all --' stamp: 'Alan 3/27/2024 20:16:59'!
distanciaHacia: unLugar

	^ (lugar kilometraje - unLugar)abs! !

!pepita class methodsFor: '-- all --' stamp: 'A 3/27/2024 14:58:21'!
energia
	^ energia! !

!pepita class methodsFor: '-- all --' stamp: 'A 3/27/2024 15:40:09'!
energiaAConsumirPorVolar: unaDistanciaEnKilometros

	^ (self costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros) + (self costoFijoEnergeticoPorVolar)! !

!pepita class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:38:56'!
entrenador
	^entrenadorAsignado.! !

!pepita class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:46:45'!
entrenar
	entrenadorAsignado rutina: self.! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/10/2024 16:12:57'!
estaDebil
	^energia / joule < 50.! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/10/2024 16:12:40'!
estaEuforica
	^energia / joule > 500.! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/10/2024 16:12:57'!
estaTranquilo
	^(self estaEuforica not) & (self estaDebil not).! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:28:05'!
estadoDeAnimo
	 ^estadoDeAnimo para: self.! !

!pepita class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	energia := (SimpleMeasure basicNew instVarAt: 1 put: 2045; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	lugar := buenosAires.
	entrenadorAsignado := simon.! !

!pepita class methodsFor: '-- all --' stamp: 'A 3/27/2024 16:34:48'!
lugarActual
	
	^lugar.! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/10/2024 16:34:50'!
lugarDeOrigen

	^ buenosAires! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/10/2024 17:09:39'!
nacer
	energia := 45 * joule.
	lugar := self lugarDeOrigen.! !

!pepita class methodsFor: '-- all --' stamp: 'Alan 3/27/2024 20:16:59'!
puedeIrA: unLugar
	
	^ (self energiaAConsumirPorVolar: (self distanciaHacia: unLugar kilometraje)) < energia.
	
	! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:45:15'!
realizarDeseo
	self estadoDeAnimo realizarDeseoPara: self.
	 ! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/24/2024 14:53:44'!
realizarDeseoCuandoEstaDebil
	self comer: 500 * gram.
	 ! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:02:26'!
realizarDeseoCuandoEstaEuforica
	self volar: 5 * kilometer.
	 ! !

!pepita class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:02:39'!
realizarDeseoCuandoEstaTranquilo
	
	 ! !

!pepita class methodsFor: '-- all --' stamp: 'A 3/27/2024 15:42:14'!
volar: unaDistanciaEnKilometros
	
	energia := energia - (self energiaAConsumirPorVolar: unaDistanciaEnKilometros).
	! !

!pepita class methodsFor: '-- all --' stamp: 'Alan 3/27/2024 20:16:59'!
volarHacia: unLugar  

	self volar: (self distanciaHacia: unLugar kilometraje).
	lugar := unLugar.! !


!pepita class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	energia := (SimpleMeasure basicNew instVarAt: 1 put: 2045; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	lugar := buenosAires.
	entrenadorAsignado := simon.! !


!classDefinition: #roque category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #roque
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'roque class' category: #'Practica 1 - Pepita'!
roque class
	instanceVariableNames: 'energia lugar'!

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:42:31'!
comer: unaCantidadDeGramos
	
	| energiaAdquiridaPorComer |
	energiaAdquiridaPorComer  := (unaCantidadDeGramos / gram) * 4 * joule.
	
	energia := energia + (energiaAdquiridaPorComer * 2).
 	! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:16'!
costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros

	^ (unaDistanciaEnKilometros / kilometer) * joule.! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:42:55'!
costoFijoEnergeticoPorVolar
	^20 * joule.! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:16'!
distanciaHacia: unLugar

	^ (lugar kilometraje - unLugar)abs! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:16'!
energia
	^ energia! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:16'!
energiaAConsumirPorVolar: unaDistanciaEnKilometros

	^ (self costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros) + (self costoFijoEnergeticoPorVolar)! !

!roque class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	energia := (SimpleMeasure basicNew instVarAt: 1 put: 6445; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	lugar := buenosAires.! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:16'!
lugarActual
	
	^lugar.! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:17'!
nacer
	energia := 45 * joule.
	lugar := buenosAires.! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:17'!
puedeIrA: unLugar
	
	^ (self energiaAConsumirPorVolar: (self distanciaHacia: unLugar kilometraje)) < energia.
	
	! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:17'!
volar: unaDistanciaEnKilometros
	
	energia := energia - (self energiaAConsumirPorVolar: unaDistanciaEnKilometros).
	! !

!roque class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:17'!
volarHacia: unLugar  

	self volar: (self distanciaHacia: unLugar kilometraje).
	lugar := unLugar.! !


!roque class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	energia := (SimpleMeasure basicNew instVarAt: 1 put: 6445; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	lugar := buenosAires.! !


!classDefinition: #rosario category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #rosario
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'rosario class' category: #'Practica 1 - Pepita'!
rosario class
	instanceVariableNames: ''!

!rosario class methodsFor: '-- all --' stamp: 'A 3/27/2024 17:07:16'!
kilometraje
	^300*kilometer.! !


!classDefinition: #simon category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #simon
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'simon class' category: #'Practica 1 - Pepita'!
simon class
	instanceVariableNames: ''!

!simon class methodsFor: 'as yet unclassified' stamp: 'Alan 3/31/2024 02:45:55'!
rutina: unGolondrina
	
	unGolondrina volar:  50 * kilometer.
	unGolondrina comer: 500 * gram.
	unGolondrina volar:  50 * kilometer.

	
	! !


!classDefinition: #susana category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #susana
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'susana class' category: #'Practica 1 - Pepita'!
susana class
	instanceVariableNames: 'lugar energia entrenadorAsignado'!

!susana class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:49:46'!
asignarEntrenador: unEntrenador
	entrenadorAsignado := unEntrenador .
	
	! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:23:59'!
comer: unaCantidadDeGramos
	
	| energiaAdquiridaPorComer |
	energiaAdquiridaPorComer  := (unaCantidadDeGramos / gram) * 4 * joule.
	
	energia := energia + energiaAdquiridaPorComer
	! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros

	^ (unaDistanciaEnKilometros / kilometer) * joule.! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
costoFijoEnergeticoPorVolar
	^10 * joule.! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
distanciaHacia: unLugar

	^ (lugar kilometraje - unLugar)abs! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
energia
	^ energia! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:36:02'!
energiaAConsumirPorVolar: unaDistanciaEnKilometros

	^ (self costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros)! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:49:54'!
entrenador
	^entrenadorAsignado.
	! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:49:59'!
entrenar
	entrenadorAsignado rutina: self.
	! !

!susana class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	lugar := buenosAires.
	energia := (SimpleMeasure basicNew instVarAt: 1 put: 43; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	entrenadorAsignado := nil.! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
lugarActual
	
	^lugar.! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
nacer
	energia := 45 * joule.
	lugar := buenosAires.! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
puedeIrA: unLugar
	
	^ (self energiaAConsumirPorVolar: (self distanciaHacia: unLugar kilometraje)) < energia.
	
	! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:36:59'!
volar: unaDistanciaEnKilometros
	
	energia := energia - (self energiaAConsumirPorVolar: (unaDistanciaEnKilometros/2)).
	! !

!susana class methodsFor: '-- all --' stamp: 'Alan 3/29/2024 04:24:00'!
volarHacia: unLugar  

	self volar: (self distanciaHacia: unLugar kilometraje).
	lugar := unLugar.! !


!susana class methodsFor: '--** private fileout/in **--' stamp: 'A 4/24/2024 16:54:35'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	lugar := buenosAires.
	energia := (SimpleMeasure basicNew instVarAt: 1 put: 43; instVarAt: 2 put: (DividedUnit basicNew instVarAt: 1 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'meter'; instVarAt: 2 put: 'meters'; instVarAt: 3 put: 'm'; yourself); add: (ProportionalDerivedUnit basicNew instVarAt: 1 put: 'kilogram'; instVarAt: 2 put: 'kilograms'; instVarAt: 3 put: 'kg'; instVarAt: 4 put: (BaseUnit basicNew instVarAt: 1 put: 'gram'; instVarAt: 2 put: 'grams'; instVarAt: 3 put: 'g'; yourself); instVarAt: 5 put: 1000; yourself); yourself); yourself); instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'second'; instVarAt: 2 put: 'seconds'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); yourself).
	entrenadorAsignado := nil.! !


!classDefinition: #tranquilo category: #'Practica 1 - Pepita'!
DenotativeObject subclass: #tranquilo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Pepita'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'tranquilo class' category: #'Practica 1 - Pepita'!
tranquilo class
	instanceVariableNames: ''!

!tranquilo class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:43:43'!
para: unaGolondrina
	^unaGolondrina estaTranquilo.! !

!tranquilo class methodsFor: '-- all --' stamp: 'A 4/24/2024 15:45:57'!
realizarDeseoPara: unaGolondrina
	unaGolondrina realizarDeseoCuandoEstaTranquilo.! !

dionisia initializeAfterFileIn!
pepita initializeAfterFileIn!
roque initializeAfterFileIn!
susana initializeAfterFileIn!
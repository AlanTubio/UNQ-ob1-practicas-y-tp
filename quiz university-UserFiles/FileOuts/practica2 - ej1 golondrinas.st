!classDefinition: #GolondrinaTest category: #'practica2 - ej1 golondrinas'!
TestCase subclass: #GolondrinaTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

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

!GolondrinaTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:28:05'!
test05_unaGolondrinaEstaDebil

	| unaGolondrina |
	unaGolondrina := Golondrina new.
	
	unaGolondrina volar: 1 * kilometer .

	Assert isTrue: unaGolondrina estaDebil .! !


!classDefinition: #Ave category: #'practica2 - ej1 golondrinas'!
Object subclass: #Ave
	instanceVariableNames: 'energia velocidadPromedio nombre edad peso'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:25:46'!
comer: unaCantidadDeGramos
	
	| energiaAdquiridaPorComer |
	energiaAdquiridaPorComer  := (unaCantidadDeGramos / gram) * (self costoEnergeticoDeGanancia).
	
	energia := energia + energiaAdquiridaPorComer.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:26:11'!
costoEnergeticoDeGanancia
	^4 * joule.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:24:23'!
costoEnergeticoFijoPorVolar

	^ 10 * joule.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:25:39'!
costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros

	^ (unaDistanciaEnKilometros / kilometer) * joule.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:19:26'!
edad

	^edad! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:19:50'!
energia
	
	^energia.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:25:15'!
energiaAConsumirPorVolar: unaDistanciaEnKilometros

	^ (self costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros) + (self costoEnergeticoFijoPorVolar)! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:21:33'!
esCarnivoro
	self subclassResponsibility.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:21:49'!
esInsectivoro
	self subclassResponsibility.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 20:28:31'!
estaDebil
	^energia / joule < 50.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:57:04'!
estaEuforica
	^energia / joule > 500.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:57:10'!
estaTranquilo
	^(self estaEuforica not) & (self estaDebil not).! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:47:33'!
estadoDeAnimo
	 ^EstadoDeAnimo para: self.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:07:20'!
initialize
	energia := 45 * joule.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:23:08'!
initializeConNombre: unNombre YDeEdad: unaEdad 

	nombre := unNombre.
	edad := unaEdad.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:42:43'!
initializeConNombre: unNombre YDeEdad: unaEdad YDePeso: unaCantidadDeGramos
	
	nombre:= unNombre.
	edad := unaEdad .
	peso:= unaCantidadDeGramos.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:17:01'!
mensajeDeErrorCuandoEsEnergiaInsuficiente

	^ 'energia insuficiente'.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:19:16'!
nombre

	^nombre! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 19:40:27'!
peso
	
	^peso.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:57:38'!
realizarDeseo
	self estadoDeAnimo realizarDeseoPara: self.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:57:16'!
realizarDeseoCuandoEstaDebil
	self comer: 500 * gram.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:57:23'!
realizarDeseoCuandoEstaEuforica
	self volar: 5 * kilometer.! !

!Ave methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:57:33'!
realizarDeseoCuandoEstaTranquilo! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:16:44'!
validarQueHaySuficienteEnergiaParaVolar: unaDistanciaEnKilometros

	^ self energia  < (self energiaAConsumirPorVolar: unaDistanciaEnKilometros) ifTrue:[	self error: self mensajeDeErrorCuandoEsEnergiaInsuficiente]! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:13:54'!
velocidadPromedio
	^velocidadPromedio .! !

!Ave methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:13:43'!
volar: unaDistanciaEnKilometros 
	self validarQueHaySuficienteEnergiaParaVolar: unaDistanciaEnKilometros.
	energia := energia - (self energiaAConsumirPorVolar: unaDistanciaEnKilometros)! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Ave class' category: #'practica2 - ej1 golondrinas'!
Ave class
	instanceVariableNames: ''!

!Ave class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:41:53'!
conNombre: unNombre YDeEdad: unaEdad YDePeso: unaCantidadDeGramos
	^self new initializeConNombre: unNombre YDeEdad: unaEdad YDePeso: unaCantidadDeGramos.! !

!Ave class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:22:52'!
conNombre: unNombre YdeEdad: unaEdad
	^self new initializeConNombre: unNombre YDeEdad: unaEdad.! !


!classDefinition: #Condor category: #'practica2 - ej1 golondrinas'!
Ave subclass: #Condor
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

!Condor methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:12:48'!
costoEnergeticoDeGanancia

	^ 8 * joule! !

!Condor methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 21:42:38'!
costoEnergeticoFijoPorVolar

	^ 20 * joule.! !

!Condor methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 21:44:08'!
costoEnergeticoVariablePorVolar: unaDistanciaEnKilometros

	^ (unaDistanciaEnKilometros / kilometer) * 2 * joule.! !

!Condor methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:09:44'!
esCarnivoro
	^true.! !

!Condor methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:31:37'!
esInsectivoro
	^false.! !

!Condor methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:40:53'!
initialize
	super initialize.
	velocidadPromedio := 55 * kilometer / hour.

! !



!classDefinition: #Golondrina category: #'practica2 - ej1 golondrinas'!
Ave subclass: #Golondrina
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

!Golondrina methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:32:23'!
esCarnivoro
	^false.
! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:32:36'!
esInsectivoro
	^true.
! !

!Golondrina methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:10:35'!
initialize
	super initialize.
	velocidadPromedio := 35 * kilometer / hour.
! !


!classDefinition: #Halcon category: #'practica2 - ej1 golondrinas'!
Ave subclass: #Halcon
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

!Halcon methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:21:47'!
costoEnergeticoDeGanancia

	^ 2 * joule! !

!Halcon methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:32:43'!
esCarnivoro
	^true.! !

!Halcon methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:32:52'!
esInsectivoro
	^false.! !

!Halcon methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 17:10:47'!
initialize
	super initialize.
	velocidadPromedio := 100 * kilometer / hour.
! !


!classDefinition: #Debil category: #'practica2 - ej1 golondrinas'!
Object subclass: #Debil
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

!Debil methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:58:01'!
para: unAve
	^unAve estaDebil.! !

!Debil methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:58:22'!
realizarDeseoPara: unAve
	unAve realizarDeseoCuandoEstaDebil.! !


!classDefinition: #EstadoDeAnimo category: #'practica2 - ej1 golondrinas'!
Object subclass: #EstadoDeAnimo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EstadoDeAnimo class' category: #'practica2 - ej1 golondrinas'!
EstadoDeAnimo class
	instanceVariableNames: ''!

!EstadoDeAnimo class methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:56:25'!
para: unAve
	^ {Tranquilo new. Debil new. Euforica new} detect: [:estadoDeAnimo | estadoDeAnimo para: unAve].! !


!classDefinition: #Euforica category: #'practica2 - ej1 golondrinas'!
Object subclass: #Euforica
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

!Euforica methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:59:38'!
para: unAve
	^unAve estaEuforica .! !

!Euforica methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:59:42'!
realizarDeseoPara: unAve
	unAve realizarDeseoCuandoEstaEuforica.! !


!classDefinition: #Tranquilo category: #'practica2 - ej1 golondrinas'!
Object subclass: #Tranquilo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 golondrinas'!

!Tranquilo methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:59:29'!
para: unAve
	^unAve estaTranquilo.! !

!Tranquilo methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:59:25'!
realizarDeseoPara: unAve
	unAve realizarDeseoCuandoEstaTranquilo.! !

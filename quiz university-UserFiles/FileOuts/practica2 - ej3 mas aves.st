!classDefinition: #TestMasAves category: #'practica2 - ej3 mas aves'!
TestCase subclass: #TestMasAves
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej3 mas aves'!

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 21:50:22'!
test001_aveCondorTiene45jouleDeEnergiaAlNacer

	| unaGolondrinaCondor |
	unaGolondrinaCondor := Condor new.
	Assert that: unaGolondrinaCondor energia isEqualTo: 45 * joule.! !

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 21:50:45'!
test002_aveHalconTiene45jouleDeEnergiaAlNacer

	| unaGolondrinaHalcon |
	unaGolondrinaHalcon := Halcon new.
	Assert that: unaGolondrinaHalcon energia isEqualTo: 45 * joule.! !

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 21:52:32'!
test003_aveCondorAlComer5gTieneEnergia85Joules

	| unaGolondrinaCondor |
	unaGolondrinaCondor := Condor new.
	
	unaGolondrinaCondor comer: 5 * gram.
	
	Assert that: unaGolondrinaCondor energia isEqualTo: 85 * joule.! !

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 21:53:46'!
test004_aveHalconAlComer5gTieneEnergia55Joules

	| unaGolondrinaHalcon |
	unaGolondrinaHalcon := Halcon new.
	
	unaGolondrinaHalcon comer: 5 * gram.
	
	Assert that: unaGolondrinaHalcon energia isEqualTo: 55 * joule.! !

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 21:57:35'!
test005_aveCondorAlVolar5kmTiene15JoulesDeEnergia

	| unaGolondrinaCondor |
	unaGolondrinaCondor := Condor new.
	
	unaGolondrinaCondor volar: 5 * kilometer.
	
	Assert that: unaGolondrinaCondor energia isEqualTo: 15 * joule.! !

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 22:05:16'!
test006_aveCondorSuVelocidadPromedioEsDe55kmPorHora

	| unaGolondrinaCondor |
	unaGolondrinaCondor := Condor new.
	
	Assert that: unaGolondrinaCondor velocidadPromedio isEqualTo: 55 * kilometer / hour.! !

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'Alan 5/8/2024 23:05:22'!
test007_aveCondorTieneNombreGonzaloYEdad23

	| unaGolondrinaCondor |
	unaGolondrinaCondor := Condor conNombre: 'Gonzalo' YdeEdad: 23.
	
	Assert that: unaGolondrinaCondor nombre isEqualTo: 'Gonzalo'.
	Assert that: unaGolondrinaCondor edad isEqualTo: 23.! !

!TestMasAves methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 15:18:10'!
test008_aveCondorEsCarnivoro

	| unaGolondrinaCondor |
	unaGolondrinaCondor := Condor conNombre: 'Gonzalo' YdeEdad: 23.
	
	Assert isTrue: unaGolondrinaCondor esCarnivoro.
! !

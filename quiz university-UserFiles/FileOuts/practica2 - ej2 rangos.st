!classDefinition: #RangoTest category: #'practica2 - ej2 rangos'!
TestCase subclass: #RangoTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej2 rangos'!

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:28:14'!
test001_elRangoEsDe1Al10
	
	| unRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 * peso deTipo: cerrado YconLimiteInferior: 1 * peso deTipo: cerrado.
	
	Assert that: unRango limiteSuperior isEqualTo: 10 * peso.
	Assert that: unRango limiteInferior isEqualTo: 1* peso.! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:12:57'!
test002_elRangoDe1Al10IncluyeAl5
	
	| unRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.

	
	Assert isTrue: (unRango incluyeA: 5).
! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:13:04'!
test003_elRangoDe1Al10NoIncluyeAl11
	
	| unRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.
	
	Assert isFalse: (unRango incluyeA: 11).
! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:16:43'!
test004_elRangoDe1Al10EsCerrado
	
	| unRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.
	
	Assert isTrue: (unRango incluyeA: 10).
! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:12:38'!
test005_elRangoDe1Al10EsAbierto
	
	| unRango abierto |
	
	abierto := Abierto new.
	unRango := Rango conLimiteSuperior: 10 deTipo: abierto YconLimiteInferior: 1 deTipo: abierto.
	
	Assert isFalse: (unRango incluyeA: 10).
	Assert isFalse: (unRango incluyeA: 1).
! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:10:46'!
test006_elRangoDe1Al10TieneTamanio9
	
	| unRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.

	Assert that: (unRango tamanio) isEqualTo: 9.
! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:28:09'!
test007_elRangoDe1Al10CerradoEstaIncluidoEnOtroRangoDe1Al15Cerrado
	
	| unRango otroRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.

	otroRango := Rango conLimiteSuperior: 15 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.

	Assert isTrue: (unRango estaIncluidoEn: otroRango).! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:51:06'!
test008_elRangoDe1Al10NoEstaIncluidoEnOtroRangoDe3Al5
	
	| unRango otroRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.
	otroRango := Rango conLimiteSuperior: 5 deTipo: cerrado YconLimiteInferior: 3 deTipo: cerrado.
	
	Assert isFalse: (unRango estaIncluidoEn: otroRango).
! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:52:42'!
test009_elRangoDe1Al10IntersecaConOtroRangoDe3Al5
	
	| unRango otroRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.
	otroRango := Rango conLimiteSuperior: 5 deTipo: cerrado YconLimiteInferior: 3 deTipo: cerrado.
	
	Assert isTrue: (unRango intersecaCon: otroRango).
! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:53:05'!
test010_elRangoDe1Al10NoIntersecaConOtroRangoDe11Al15
	
	| unRango otroRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.
	otroRango := Rango conLimiteSuperior: 15 deTipo: cerrado YconLimiteInferior: 11 deTipo: cerrado.

	Assert isFalse: (unRango intersecaCon: otroRango).! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:28:38'!
test011_elRangoDe1Al10CerradoEstaIncluidoEnOtroRangoDe1Al10Cerrado
	
	| unRango otroRango cerrado |
	
	cerrado := Cerrado new.
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.

	otroRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.

	Assert isTrue: (unRango estaIncluidoEn: otroRango).! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:48:26'!
test012_elRangoDe1Al10AbiertoEstaIncluidoEnOtroRangoDe1Al10Abierto
	
	| unRango otroRango abierto |
	
	abierto := Abierto new.
	unRango := Rango conLimiteSuperior: 10 deTipo: abierto YconLimiteInferior: 1 deTipo: abierto.

	otroRango := Rango conLimiteSuperior: 10 deTipo: abierto YconLimiteInferior: 1 deTipo: abierto.

	Assert isTrue: (unRango estaIncluidoEn: otroRango).! !

!RangoTest methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:50:18'!
test013_elRangoDe1Al10CerradoNoEstaIncluidoEnOtroRangoDe1Al10Abierto
	
	| unRango otroRango abierto cerrado |
	
	abierto := Abierto new.
	cerrado := Cerrado new.
	
	unRango := Rango conLimiteSuperior: 10 deTipo: cerrado YconLimiteInferior: 1 deTipo: cerrado.

	otroRango := Rango conLimiteSuperior: 10 deTipo: abierto YconLimiteInferior: 1 deTipo: abierto.

	Assert isFalse: (unRango estaIncluidoEn: otroRango).! !


!classDefinition: #Abierto category: #'practica2 - ej2 rangos'!
Object subclass: #Abierto
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej2 rangos'!

!Abierto methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:00:22'!
limiteInferior: limiteInferior incluyeA: unNumero

	^(limiteInferior limiteInferiorAsignado) < unNumero. ! !

!Abierto methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:02:55'!
limiteSuperior: limiteSuperior incluyeA: unNumero

	^(limiteSuperior limiteSuperiorAsignado) > unNumero. ! !


!classDefinition: #Cerrado category: #'practica2 - ej2 rangos'!
Object subclass: #Cerrado
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej2 rangos'!

!Cerrado methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:03:39'!
limiteInferior: limiteInferior incluyeA: unNumero

	^(limiteInferior limiteInferiorAsignado) <= unNumero. ! !

!Cerrado methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:03:53'!
limiteSuperior: limiteSuperior incluyeA: unNumero

	^(limiteSuperior limiteSuperiorAsignado) >= unNumero. ! !


!classDefinition: #LimiteInferior category: #'practica2 - ej2 rangos'!
Object subclass: #LimiteInferior
	instanceVariableNames: 'limiteInferior tipoDeLimite'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej2 rangos'!

!LimiteInferior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:00:49'!
incluyeA: unNumero

	^tipoDeLimite limiteInferior: self incluyeA: unNumero.! !

!LimiteInferior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:30:26'!
initializeConLimiteInferior: rangoInferior deTipo: tipoDeLimiteInferior
	
	limiteInferior := rangoInferior.
	tipoDeLimite := tipoDeLimiteInferior.! !

!LimiteInferior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:59:50'!
limiteInferiorAsignado
	
	^limiteInferior .! !

!LimiteInferior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:00:07'!
tipoDeLimiteAsignado
	^tipoDeLimite .! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'LimiteInferior class' category: #'practica2 - ej2 rangos'!
LimiteInferior class
	instanceVariableNames: ''!

!LimiteInferior class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:29:40'!
deLimite: rangoInferior   deTipo:  tipoDeLimiteInferior

	^self new initializeConLimiteInferior: rangoInferior deTipo: tipoDeLimiteInferior.! !


!classDefinition: #LimteSuperior category: #'practica2 - ej2 rangos'!
Object subclass: #LimteSuperior
	instanceVariableNames: 'limiteSuperior tipoDeLimite'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej2 rangos'!

!LimteSuperior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:05:17'!
incluyeA: unNumero

	^tipoDeLimite limiteSuperior: self incluyeA: unNumero.! !

!LimteSuperior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:27:38'!
initializeConLimiteSuperior: rangoSuperior deTipo: tipoDeLimiteSuperior 

	limiteSuperior := rangoSuperior.
	tipoDeLimite := tipoDeLimiteSuperior .! !

!LimteSuperior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:01:16'!
limiteSuperiorAsignado
	
	^limiteSuperior .! !

!LimteSuperior methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:01:23'!
tipoDeLimiteAsignado
	^tipoDeLimite .! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'LimteSuperior class' category: #'practica2 - ej2 rangos'!
LimteSuperior class
	instanceVariableNames: ''!

!LimteSuperior class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:26:35'!
deLimite: rangoSuperior DeTipo: tipoDeLimiteSuperior
	
	^self new initializeConLimiteSuperior: rangoSuperior deTipo: tipoDeLimiteSuperior .! !


!classDefinition: #Rango category: #'practica2 - ej2 rangos'!
Object subclass: #Rango
	instanceVariableNames: 'limiteInferior limiteSuperior'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej2 rangos'!

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 4/30/2024 05:44:06'!
asignarLimiteInferior: unNumero
	
	limiteInferior := unNumero.! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 4/30/2024 05:43:42'!
asignarLimiteSuperior: unNumero
	
	limiteSuperior := unNumero.! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:48:10'!
esIdenticoA: unRango

	^ (unRango limiteInferior = self limiteInferior) and: (unRango limiteSuperior = self limiteSuperior) and: (unRango tipoDeLimiteInferior = self tipoDeLimiteInferior) and: (unRango tipoDeLimiteSuperior = self tipoDeLimiteSuperior ).! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:41:41'!
estaIncluidoEn: unRango
	
	^((unRango incluyeA: limiteInferior limiteInferiorAsignado) and: (unRango incluyeA: limiteSuperior limiteSuperiorAsignado)) or: (self esIdenticoA: unRango).
	
! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:48:42'!
incluyeA: unNumero
	
	^(limiteInferior incluyeA: unNumero) & (limiteSuperior incluyeA: unNumero)! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 4/30/2024 07:28:23'!
initialize
	
! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 4/30/2024 07:35:18'!
intersecaCon: unRango
	
	^(self incluyeA: unRango limiteInferior) or: (self incluyeA: unRango limiteSuperior).
! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:11:24'!
limiteInferior
	
	^limiteInferior limiteInferiorAsignado .! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:11:32'!
limiteSuperior
	
	^limiteSuperior limiteSuperiorAsignado.! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:10:27'!
tamanio
	
	^((limiteSuperior limiteSuperiorAsignado) - (limiteInferior limiteInferiorAsignado ))abs.! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:46:21'!
tipoDeLimiteInferior
	
	^limiteInferior tipoDeLimiteAsignado.! !

!Rango methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 16:46:40'!
tipoDeLimiteSuperior
	
	^limiteSuperior tipoDeLimiteAsignado.! !


!Rango methodsFor: 'initialization' stamp: 'Alan 5/13/2024 12:46:29'!
initializeConLimiteSuperior: rangoSuperior YconLimiteInferior: rangoInferior 
	limiteSuperior := rangoSuperior.
	limiteInferior := rangoInferior.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Rango class' category: #'practica2 - ej2 rangos'!
Rango class
	instanceVariableNames: ''!

!Rango class methodsFor: 'as yet unclassified' stamp: 'Alan 5/3/2024 03:11:49'!
conLimiteSuperior: rangoSuperior YconLimiteInferior: rangoInferior 
	
	^self new initializeConLimiteSuperior: rangoSuperior YconLimiteInferior: rangoInferior.! !

!Rango class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:24:44'!
conLimiteSuperior: rangoSuperior deTipo: tipoDeLimiteSuperior YconLimiteInferior: rangoInferior deTipo: tipoDeLimiteInferior
	
	^self new initializeConLimiteSuperior: (LimteSuperior deLimite: rangoSuperior DeTipo: tipoDeLimiteSuperior) YconLimiteInferior: (LimiteInferior deLimite: rangoInferior   deTipo:  tipoDeLimiteInferior).! !

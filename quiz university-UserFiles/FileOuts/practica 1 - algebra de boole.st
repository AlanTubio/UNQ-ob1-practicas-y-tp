!classDefinition: #falso category: #'practica 1 - algebra de boole'!
DenotativeObject subclass: #falso
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - algebra de boole'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'falso class' category: #'practica 1 - algebra de boole'!
falso class
	instanceVariableNames: ''!

!falso class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:39:24'!
conjuncion: unBooleano
	^self.! !

!falso class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:32:51'!
diyuncion: unBooleano
	^unBooleano .	! !

!falso class methodsFor: 'as yet unclassified' stamp: 'Alan 4/3/2024 19:30:31'!
igualdad: unBooleano
	
	^unBooleano negacion.! !

!falso class methodsFor: 'as yet unclassified' stamp: 'Alan 4/3/2024 19:31:09'!
implicacion: unBooleano
	
	^verdadero.! !

!falso class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:38:56'!
negacion
	
	^verdadero. ! !


!classDefinition: #verdadero category: #'practica 1 - algebra de boole'!
DenotativeObject subclass: #verdadero
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - algebra de boole'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'verdadero class' category: #'practica 1 - algebra de boole'!
verdadero class
	instanceVariableNames: ''!

!verdadero class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:21:21'!
conjuncion: unBooleano
	^unBooleano.! !

!verdadero class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:40:00'!
diyuncion: unBooleano
	^verdadero.	! !

!verdadero class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:29:34'!
igualdad: unBooleano
	
	^unBooleano.! !

!verdadero class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:29:13'!
implicacion: unBooleano
	
	^unBooleano.! !

!verdadero class methodsFor: 'as yet unclassified' stamp: 'A 4/3/2024 16:40:07'!
negacion
	
	^falso.! !

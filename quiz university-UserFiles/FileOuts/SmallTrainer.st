!classDefinition: #TestAtleta category: #SmallTrainer!
TestCase subclass: #TestAtleta
	instanceVariableNames: 'gimnacio'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:11:30'!
setUp
	
	gimnacio := Gimnacio conMembresia: 500 * peso.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 21:29:20'!
test001_alCrearAlAtletaTieneComoEnergiaInicial100Joules
	
	| ciudadano |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	
	Assert that: (ciudadano energia) isEqualTo: 100 * joule.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:07:55'!
test002_asignarUnaRutinaAlAtleta
	
	| ciudadano musculatura rutinas unGimnacio |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	unGimnacio := Gimnacio conMembresia: 500 * peso.
	
	ciudadano inscribirseEn: unGimnacio.
	
	ciudadano asignarRutina: musculatura.
	
	rutinas := Bag new.
	rutinas add: musculatura.
	
	Assert that: (ciudadano rutinasAsignadas) isEqualTo: rutinas.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:08:10'!
test003_elCosteTotalDeLasRutinasDelAtletaEsDe1000pesosCuandoSeAnotaParaMusculatura
	
	| ciudadano musculatura unGimnacio |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	unGimnacio := Gimnacio conMembresia: 500 * peso.
	
	ciudadano inscribirseEn: unGimnacio.
	ciudadano asignarRutina: musculatura.
	
	Assert that: (ciudadano costeTotalDeLasRutinas) isEqualTo: 1000 * peso.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:10:05'!
test004_elCosteDeLaMembresiaParaCiudadanoEs500Peso
	
	| ciudadano musculatura |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	
	ciudadano inscribirseEn: gimnacio.
	ciudadano asignarRutina: musculatura .
	
	Assert that: (ciudadano costeMembresiaPara: gimnacio) isEqualTo: 500 * peso.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:12:40'!
test005_cuotaMensualDelCiudadanoEsDe1500pesosCuandoSeAnotaParaMusculatura
	
	| ciudadano musculatura |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	
	ciudadano inscribirseEn: gimnacio.
	ciudadano asignarRutina: musculatura .
	
	Assert that: (ciudadano cuotaMensual) isEqualTo: 1500 * peso.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:13:08'!
test006_cuotaMensualDelSuperHeroeEsDe1675pesosCuandoSeAnotaParaMusculatura
	
	| superHeroe musculatura |
	superHeroe := SuperHeroe conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	
	superHeroe inscribirseEn: gimnacio.	
	superHeroe asignarRutina: musculatura .
	
	Assert that: (superHeroe cuotaMensual) isEqualTo: 1775 * peso.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:10:39'!
test007_ciudadanoCon100jouleDeEnergiaNoEstaSobreCargadoSiSeAnotaParaMusculatura
	
	| ciudadano musculatura |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	ciudadano inscribirseEn: gimnacio .	
	
	ciudadano asignarRutina: musculatura .
	
	Assert isFalse: ciudadano estaSobrecargado.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:10:51'!
test008_ciudadanoCon100jouleDeEnergiaEstaSobreCargadoSiSeAnotaParaCrossfit
	
	| ciudadano crossfit |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	crossfit := SuperRutina conEsfuerzo: 150 * joule  yConPrecio: 1500 * peso.
	ciudadano inscribirseEn: gimnacio .	
	
	ciudadano asignarRutina: crossfit .
	
	Assert isTrue: ciudadano estaSobrecargado.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:11:02'!
test009_elCosteTotalDeLasRutinasDelAtletaEsDe2500pesosCuandoSeAnotaParaMusculaturaYCrossfit
	
	| ciudadano crossfit musculatura |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	crossfit := SuperRutina conEsfuerzo: 150 * joule  yConPrecio: 1500 * peso.
	
	ciudadano inscribirseEn: gimnacio .	
	ciudadano asignarRutina: musculatura.
	ciudadano asignarRutina: crossfit.
	
	Assert that: (ciudadano costeTotalDeLasRutinas) isEqualTo: 2500 * peso.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:01:21'!
test010_inscribirseEnUnGimnacio
	
	| ciudadano unGimnacio |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	unGimnacio := Gimnacio conMembresia: 500 * peso.
	
	ciudadano inscribirseEn: unGimnacio.
	
	Assert that: (ciudadano gimnacioInscripto) isEqualTo: unGimnacio.! !

!TestAtleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:07:06'!
test011_noPuedeInscribirseEnUnaRutinaCuandoNoEstaInsciptoEnUnGimnacio
	
	| ciudadano musculatura |
	ciudadano := Ciudadano conEnergia: 100 * joule.
	musculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	
	Assert 
	should:[ciudadano asignarRutina: musculatura]
	signal: Error
	withDescription: ciudadano mensajeDeErrorCuandoNoEstaInscripto.	! !


!classDefinition: #TestGimnacio category: #SmallTrainer!
TestCase subclass: #TestGimnacio
	instanceVariableNames: 'ciudadano superHeroe rutinaDeAerobico rutinaDeArtesMarciales rutinaDeCrossfit rutinaDeMusculatura'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:38:13'!
setUp
 	
	ciudadano := Ciudadano conEnergia: 100 * joule.
	superHeroe := SuperHeroe conEnergia: 100 * joule.
	rutinaDeMusculatura := RutinaConvencional conEsfuerzo: 50 * joule yConPrecio: 1000 * peso.
	rutinaDeCrossfit := SuperRutina conEsfuerzo: 150 * joule  yConPrecio: 1500 * peso.
	rutinaDeAerobico := RutinaConvencional conEsfuerzo: 50 * joule  yConPrecio: 800 * peso.
	rutinaDeArtesMarciales := SuperRutina conEsfuerzo: 120 * joule  yConPrecio: 2000 * peso.


	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:25:55'!
test001_elGimnacioInicialmenteNoHayInscriptos

 	| gimnacio |
	gimnacio := Gimnacio conMembresia: 500 * peso.
	
	Assert that: gimnacio cantidadDeInscriptos isEqualTo: 0.
	
	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:26:04'!
test002_inscribirUnAtletaAlGimnacio

 	| gimnacio |
	gimnacio := Gimnacio conMembresia: 500 * peso.
	gimnacio agregar: ciudadano.
	
	Assert that: gimnacio cantidadDeInscriptos isEqualTo: 1.
	
	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:40:21'!
test003_elTotalRecaudadoDelGimnacioEs1500pesosSiSoloSeInscribioUnCiudadanoQueSeAnotoEnMusculatura

 	| gimnacio |
	gimnacio := Gimnacio conMembresia: 500 * peso.
	ciudadano inscribirseEn: gimnacio.
	ciudadano asignarRutina: rutinaDeMusculatura .
	
	Assert that: gimnacio totalRecaudado isEqualTo: 1500 * peso.
	
	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:26:11'!
test004_elTotalRecaudadoDelGimnacioEs0pesosSiNoHayNadieInscripto

 	| gimnacio |
	gimnacio := Gimnacio conMembresia: 500 * peso.
	
	Assert that: gimnacio totalRecaudado isEqualTo: 0 * peso.
	
	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:41:50'!
test005_elFuturoHeroeEsCiudadano

 	| gimnacio otroCiudadano |
	gimnacio := Gimnacio conMembresia: 500 * peso.
	otroCiudadano := Ciudadano conEnergia: 100 * joule.
	superHeroe inscribirseEn: gimnacio.
	ciudadano inscribirseEn: gimnacio.
	otroCiudadano inscribirseEn: gimnacio.

	ciudadano asignarRutina: rutinaDeArtesMarciales.
	otroCiudadano asignarRutina: rutinaDeMusculatura .	
	superHeroe asignarRutina: rutinaDeArtesMarciales .
	superHeroe asignarRutina: rutinaDeMusculatura .
	
	Assert that: gimnacio futuroHeroe isEqualTo: ciudadano.
	
	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:26:20'!
test006_mensajeDeErrorCuandoBuscaElFuturoHeroePeroNoHayNingunCiudadano

 	| gimnacio |
	gimnacio := Gimnacio conMembresia: 500 * peso.
	
	Assert 
	should:[gimnacio futuroHeroe]
	signal: Error
	withDescription: gimnacio mensajeDeErrorCuandoNoHayNingunCiudadano .	
	
	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/24/2024 18:45:29'!
test007_superHeroeVagoEsElUnicoVagoneta

 	| gimnacio otroCiudadano superHeroeVago vagoneta|
	gimnacio := Gimnacio conMembresia: 500 * peso.
	otroCiudadano := Ciudadano conEnergia: 100 * joule.
	superHeroeVago := SuperHeroe conEnergia: 100 * joule.
	superHeroe inscribirseEn: gimnacio .
	ciudadano inscribirseEn: gimnacio .
	otroCiudadano inscribirseEn: gimnacio .
	superHeroeVago inscribirseEn: gimnacio .

	ciudadano asignarRutina: rutinaDeArtesMarciales.
	otroCiudadano asignarRutina: rutinaDeMusculatura .	
	superHeroe asignarRutina: rutinaDeArtesMarciales .
	superHeroe asignarRutina: rutinaDeMusculatura .
	superHeroe asignarRutina: rutinaDeAerobico.
	superHeroeVago asignarRutina: rutinaDeAerobico .
	
	vagoneta := Set new.
	vagoneta add: superHeroeVago.
		
	Assert that: gimnacio losVagonetas isEqualTo: vagoneta.
	
	
! !

!TestGimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:42:29'!
test008_laGanaciaPorLosCiudadanosEsDe4000pesosYPorLosSuperHeroesEsDe4475pesos

 	| gimnacio otroCiudadano |
	gimnacio := Gimnacio conMembresia: 500 * peso.
	otroCiudadano := Ciudadano conEnergia: 100 * joule.
	superHeroe inscribirseEn: gimnacio.
	ciudadano inscribirseEn: gimnacio.
	otroCiudadano inscribirseEn: gimnacio.

	ciudadano asignarRutina: rutinaDeArtesMarciales.
	otroCiudadano asignarRutina: rutinaDeMusculatura .	
	superHeroe asignarRutina: rutinaDeArtesMarciales .
	superHeroe asignarRutina: rutinaDeMusculatura .
	superHeroe asignarRutina: rutinaDeAerobico.
		
	Assert that: gimnacio gananciaPorLosCiudadanos isEqualTo: 4000 * peso .
	Assert that: gimnacio gananciaPorLosSuperHeroe isEqualTo: 4455 * peso .
	
	
! !


!classDefinition: #Atleta category: #SmallTrainer!
Object subclass: #Atleta
	instanceVariableNames: 'energia rutinasAsignadas gimnacioInscripto'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/24/2024 18:40:23'!
asignarRutina: unaRutina
	self validarQueElAtletaEstaInscriptoEnUnGimnacio.
	rutinasAsignadas add: unaRutina.
! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:47:25'!
cantidadDeRutina

	^ rutinasAsignadas size! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:56:17'!
costeExtraDeMembresiaPara: unGimnacio
	
	self subclassResponsibility .
! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:29:54'!
costeMembresiaPara: unGimnacio
	
	^ unGimnacio membresiaPara: self.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 16:17:01'!
costeTotalDeLasRutinas

	^ rutinasAsignadas sum:[: unaRutina | unaRutina costePara: self] ifEmpty: 0 * peso! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 15:55:58'!
costoDeDineroExtraParaRutina: unaRutina
	
	self subclassResponsibility.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/24/2024 18:40:53'!
cuotaMensual
	self validarQueElAtletaEstaInscriptoEnUnGimnacio .
	^ self costeTotalDeLasRutinas + (self costeMembresiaPara: gimnacioInscripto).! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 21:30:36'!
energia
	^energia! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:01:44'!
esCiudadano
	^self subclassResponsibility.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:02:14'!
esSuperHeroe
	^self subclassResponsibility.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:41:21'!
esfuerzoParaRutina: unaRutina
	
	self subclassResponsibility .
! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 16:23:57'!
esfuerzoTotalPorLasRutinas
	
	^rutinasAsignadas sum:[: unaRutina | unaRutina esfuerzoPara: self] ifEmpty: 0.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 15:28:34'!
estaSobrecargado
	
	^(self esfuerzoTotalPorLasRutinas) >= energia.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/24/2024 18:41:22'!
gimnacioInscripto
	self validarQueElAtletaEstaInscriptoEnUnGimnacio .
	^ gimnacioInscripto.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:31:34'!
initialize
	rutinasAsignadas := Bag new.


! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:05:46'!
inscribirseEn: unGimnacio 
	unGimnacio agregar: self.
	gimnacioInscripto := unGimnacio.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:03:52'!
mensajeDeErrorCuandoNoEstaInscripto

	^ 'El atleta no esta inscripto al gimnacio'! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 21:52:55'!
rutinasAsignadas
	
	^rutinasAsignadas! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:47:25'!
tieneMenosDe2Rutinas
	^self cantidadDeRutina <= 2.! !

!Atleta methodsFor: 'as yet unclassified' stamp: 'Alan 5/24/2024 18:40:23'!
validarQueElAtletaEstaInscriptoEnUnGimnacio

	^ gimnacioInscripto ifNil: [	self error: self mensajeDeErrorCuandoNoEstaInscripto]! !


!Atleta methodsFor: 'initialization' stamp: 'Alan 5/16/2024 21:31:04'!
initializeConEnergia: unaCantidadDeEnergia 
	energia := unaCantidadDeEnergia.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Atleta class' category: #SmallTrainer!
Atleta class
	instanceVariableNames: ''!

!Atleta class methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 21:30:13'!
conEnergia: unaCantidadDeEnergia 
	^self new initializeConEnergia: unaCantidadDeEnergia.! !


!classDefinition: #Ciudadano category: #SmallTrainer!
Atleta subclass: #Ciudadano
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!Ciudadano methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:57:13'!
costeExtraDeMembresiaPara: unGimnacio
	
	^unGimnacio costeExtraDeMembresiaPorSerCiudadano.

	
	! !

!Ciudadano methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 16:53:31'!
costoDeDineroExtraParaRutina: unaRutina
	
	^unaRutina costoExtraPorSerCiudadano.! !

!Ciudadano methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:00:21'!
esCiudadano
	^true.! !

!Ciudadano methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:02:30'!
esSuperHeroe
	^false.! !

!Ciudadano methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 16:53:26'!
esfuerzoParaRutina: unaRutina
	
	^unaRutina esfuerzoPorSerCiudadano.! !


!classDefinition: #SuperHeroe category: #SmallTrainer!
Atleta subclass: #SuperHeroe
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!SuperHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:57:35'!
costeExtraDeMembresiaPara: unGimnacio
	
	^unGimnacio costeExtraDeMembresiaPorSerSuperHeroe.! !

!SuperHeroe methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 16:53:39'!
costoDeDineroExtraParaRutina: unaRutina
	
	^unaRutina costoExtraPorSerSuperHeroe.! !

!SuperHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:00:45'!
esCiudadano
	^false.! !

!SuperHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:02:39'!
esSuperHeroe
	^true.! !

!SuperHeroe methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 16:53:43'!
esfuerzoParaRutina: unaRutina
	
	^unaRutina esfuerzoPorSerSuperHeroe.! !


!classDefinition: #Gimnacio category: #SmallTrainer!
Object subclass: #Gimnacio
	instanceVariableNames: 'atletas membresiaBase'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/19/2024 06:57:56'!
agregar: unAtleta
	atletas add: unAtleta.
	! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:08:46'!
atletasQueSonCiudadanos

	^ atletas select:[: unAtleta | unAtleta esCiudadano].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:11:54'!
atletasQueSonSuperHeroe

	^ atletas select:[: unAtleta | unAtleta esSuperHeroe].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 21:44:00'!
cantidadDeInscriptos
	^atletas size.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:58:55'!
costeExtraDeMembresiaPorSerCiudadano
	
	^0.
	! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:59:50'!
costeExtraDeMembresiaPorSerSuperHeroe
	
	^membresiaBase * 0.35.
	! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:33:34'!
futuroHeroe
	self validarQueHayaAlmenosUnCiudadano.
	^(self atletasQueSonCiudadanos) detectMax: [: unCiudadano | unCiudadano cuotaMensual].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 14:34:19'!
gananciaPorLosCiudadanos
	^self atletasQueSonCiudadanos sum:[: unCiudadano | unCiudadano cuotaMensual] ifEmpty: [0 * peso].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 20:26:44'!
gananciaPorLosSuperHeroe
	^self atletasQueSonSuperHeroe sum:[: unSuperHeroe | unSuperHeroe cuotaMensual] ifEmpty: [0 * peso].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:35:29'!
hayAlgunCiudadano

	^ atletas anySatisfy: [: unAtleta | unAtleta esCiudadano]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:02:47'!
initialize
	
	atletas := Set new.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:45:06'!
losVagonetas
	
	^self atletasQueSonSuperHeroe select:[: unSuperHeroe | unSuperHeroe tieneMenosDe2Rutinas].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:12:19'!
membresiaPara: unAtleta
	
	^membresiaBase + (unAtleta costeExtraDeMembresiaPara: self).
	! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:27:13'!
mensajeDeErrorCuandoNoHayNingunCiudadano

	^ 'No esta inscripto ningun ciudadano'! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 12:24:38'!
totalRecaudado
	^atletas sum:[: unAtleta | unAtleta cuotaMensual] ifEmpty: 0 * peso.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'Alan 5/20/2024 13:37:05'!
validarQueHayaAlmenosUnCiudadano
	
	^ self hayAlgunCiudadano ifFalse: [	self error: self mensajeDeErrorCuandoNoHayNingunCiudadano].! !


!Gimnacio methodsFor: 'initialization' stamp: 'Alan 5/22/2024 22:03:16'!
initializeConMembresia: precioDeMembresia 
	
	membresiaBase := precioDeMembresia.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Gimnacio class' category: #SmallTrainer!
Gimnacio class
	instanceVariableNames: ''!

!Gimnacio class methodsFor: 'as yet unclassified' stamp: 'Alan 5/22/2024 22:03:31'!
conMembresia: precioDeMembresia 
	^self new initializeConMembresia: precioDeMembresia.! !


!classDefinition: #Rutina category: #SmallTrainer!
Object subclass: #Rutina
	instanceVariableNames: 'esfuerzo precio'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:54:19'!
costePara: unAtleta

	self subclassResponsibility .! !

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:36:43'!
costeParaCiudadano
	^precio.! !

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:21:41'!
costoExtraPorSerCiudadano
	
	^0 * peso.! !

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:21:41'!
costoExtraPorSerSuperHeroe
	
	^(self costeParaCiudadano * 0.10).! !

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:21:41'!
esfuerzoPara: unAtleta
	
	^unAtleta esfuerzoParaRutina: self.! !

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:55:11'!
esfuerzoPorSerCiudadano

	self subclassResponsibility.! !

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:55:29'!
esfuerzoPorSerSuperHeroe
	
	self subclassResponsibility .! !

!Rutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:24:54'!
initializeConEsfuerzo: unaCantidadDeJoule yConPrecio: unMontoDeDinero 

	esfuerzo := unaCantidadDeJoule.
	precio := unMontoDeDinero.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Rutina class' category: #SmallTrainer!
Rutina class
	instanceVariableNames: ''!

!Rutina class methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:25:10'!
conEsfuerzo: unaCantidadDeJoule yConPrecio: unMontoDeDinero 
	^self new initializeConEsfuerzo: unaCantidadDeJoule yConPrecio: unMontoDeDinero.! !


!classDefinition: #RutinaConvencional category: #SmallTrainer!
Rutina subclass: #RutinaConvencional
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!RutinaConvencional methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:54:49'!
costePara: unAtleta
	
	^self costeParaCiudadano + (unAtleta costoDeDineroExtraParaRutina: self).! !

!RutinaConvencional methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:55:17'!
esfuerzoPorSerCiudadano

	^esfuerzo.! !

!RutinaConvencional methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:55:33'!
esfuerzoPorSerSuperHeroe
	
	^(self esfuerzoPorSerCiudadano ) / 2.! !


!classDefinition: #SuperRutina category: #SmallTrainer!
Rutina subclass: #SuperRutina
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'SmallTrainer'!

!SuperRutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 16:32:29'!
costePara: unAtleta

	^self costeParaCiudadano - (unAtleta costoDeDineroExtraParaRutina: self).! !

!SuperRutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:45:34'!
esfuerzoPorSerCiudadano

	^(self esfuerzoPorSerSuperHeroe ) * 2.! !

!SuperRutina methodsFor: 'as yet unclassified' stamp: 'A 5/22/2024 17:45:26'!
esfuerzoPorSerSuperHeroe
	
	^esfuerzo .! !

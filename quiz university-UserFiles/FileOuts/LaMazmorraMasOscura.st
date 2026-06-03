!classDefinition: #TestAberraciones category: #LaMazmorraMasOscura!
TestCase subclass: #TestAberraciones
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!TestAberraciones methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:14:49'!
test001_crearAUnAberracionCon500PuntosDeSaludY25PuntosDeAtaque
	
	| unAberracion |
	unAberracion := Aberracion conPuntosDeVida: 500.
	
	
	Assert that: unAberracion vida isEqualTo: 500. 
	Assert that: unAberracion ataque isEqualTo: 25. 
! !

!TestAberraciones methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:24:18'!
test002_crearAUnCriminalCon500PuntosDeSaludY25PuntosDeAtaque
	
	| unAberracion |
	unAberracion := Criminal conPuntosDeVida: 500.
	
	
	Assert that: unAberracion vida isEqualTo: 500. 
	Assert that: unAberracion ataque isEqualTo: 25. 
! !

!TestAberraciones methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:25:28'!
test003_crearAUnHorrorCon500PuntosDeSaludY50PuntosDeAtaque
	
	| unAberracion |
	unAberracion := Horror conPuntosDeVida: 500.
	
	
	Assert that: unAberracion vida isEqualTo: 500. 
	Assert that: unAberracion ataque isEqualTo: 50. 
! !

!TestAberraciones methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:34:43'!
test004_crearAUnMuertoVivienteCon500PuntosDeSaludY25PuntosDeAtaque
	
	| unAberracion |
	unAberracion := MuertoViviente conPuntosDeVida: 500.
	
	
	Assert that: unAberracion vida isEqualTo: 500. 
	Assert that: unAberracion ataque isEqualTo: 25. 
! !

!TestAberraciones methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:35:43'!
test005_crearAUnCultistaCon500PuntosDeSaludY25PuntosDeAtaque
	
	| unAberracion |
	unAberracion := Cultista conPuntosDeVida: 500.
	
	
	Assert that: unAberracion vida isEqualTo: 500. 
	Assert that: unAberracion ataque isEqualTo: 25. 
! !

!TestAberraciones methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 20:15:45'!
test006_unAberracionEstaAbatido
	
	| unAberracion |
	unAberracion := Cultista conPuntosDeVida: 0.
	
	
	Assert isTrue: unAberracion estaAbatido.
! !


!classDefinition: #TestEscuadron category: #LaMazmorraMasOscura!
TestCase subclass: #TestEscuadron
	instanceVariableNames: 'heroe hechicero guerrero criminal cultista horror muertoViviente'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:42:09'!
setUp
	
	heroe := Heroe conAtaque: 100.
	hechicero := Hechicero conAtaque: 100.
	guerrero := Guerrero conAtaque: 100.
	criminal := Criminal conPuntosDeVida: 500.
	cultista := Cultista conPuntosDeVida: 500.
	horror := Horror conPuntosDeVida: 500.
	muertoViviente := MuertoViviente conPuntosDeVida: 500.
	
	
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 05:12:52'!
test000_alCrearEscuadronTiene0IntegrantesInicialmente
	
	| escuadron |
	escuadron := Escuadron new.	
		
	Assert that: escuadron cantidadDeIntegrantes isEqualTo: 0. 
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 19:57:19'!
test001_reclutarUnHeroeAlEscuadron
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: heroe. 
		
	Assert that: escuadron cantidadDeIntegrantes isEqualTo: 1. 
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:46:29'!
test002_reclutarUnHeroeAlEscuadronYNoSePuedeReclutar2VecesAlMismo
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: heroe. 
	escuadron reclutarA: heroe. 
		
	Assert that: escuadron cantidadDeIntegrantes isEqualTo: 1. 
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:40:17'!
test003_noSePuedeMezclarIntegrantesDeHeroeConAberracion
	
	| escuadronDeHeroes |
	escuadronDeHeroes := Escuadron new.	
	escuadronDeHeroes reclutarA: heroe. 
			
	Assert 
	should:[escuadronDeHeroes reclutarA: criminal]
	signal: Error
	withDescription: escuadronDeHeroes mensajeDeErrorCuandoSeMezclaIntegrante .	
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:50:11'!
test004_noSePuedeMezclarIntegrantesDeHeroeConAberracion
	
	| escuadronDeHeroes |
	escuadronDeHeroes := Escuadron new.	
	escuadronDeHeroes reclutarA: criminal. 
			
	Assert 
	should:[escuadronDeHeroes reclutarA: guerrero]
	signal: Error
	withDescription: escuadronDeHeroes mensajeDeErrorCuandoSeMezclaIntegrante .	
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:27:21'!
test005_alReclutar2HeroesLosIntegrantesSon2
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: hechicero. 
	escuadron reclutarA: guerrero . 
		
	Assert that: escuadron cantidadDeIntegrantes isEqualTo: 2. 
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test006_losAbatidosSonGuerreroYHechicero
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: hechicero. 
	escuadron reclutarA: guerrero . 
	horror atacaA: hechicero.
	horror atacaA: hechicero.
	horror atacaA: guerrero.
	horror atacaA: guerrero.

	Assert isTrue: (escuadron estanTodosAbatidos: (escuadron losAbatidos)). 
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:19:45'!
test007_totalDePoderDeAtaqueSon200EntreHechiceroYGuerrero
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: hechicero. 
	escuadron reclutarA: guerrero . 

	Assert that: escuadron poderDeAtaqueTotal isEqualTo: 200.
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:20:43'!
test008_totalDePoderDeAtaqueSon75EntreHorrorYCriminal
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: horror. 
	escuadron reclutarA: criminal . 

	Assert that: escuadron poderDeAtaqueTotal isEqualTo: 75.
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:31:47'!
test009_elEscuadronTieneALaUltimaEsperanza
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: guerrero. 
	escuadron reclutarA: hechicero .
	hechicero asignarVida: 0.

	Assert isTrue: escuadron tieneALaUltimaEsperanza.
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:27:13'!
test010_elEscuadronNoTieneALaUltimaEsperanza
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: horror. 
	escuadron reclutarA: muertoViviente .
 

	Assert isFalse: escuadron tieneALaUltimaEsperanza.
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:32:41'!
test011_elEscuadronNoTieneALaUltimaEsperanza
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: guerrero. 
	escuadron reclutarA: hechicero .
	hechicero asignarVida: 0.
	guerrero asignarVida: 0.

	Assert isFalse: escuadron tieneALaUltimaEsperanza.
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:33:37'!
test012_elEscuadronNoTieneALaUltimaEsperanza
	
	| escuadron |
	escuadron := Escuadron new.	
	escuadron reclutarA: guerrero. 
	escuadron reclutarA: hechicero .

	Assert isFalse: escuadron tieneALaUltimaEsperanza.
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 05:44:42'!
test013_primerIntegranteListoParaLaAccionNoEstaAbatido
	
	| escuadron elIntegranteNoAbatido |
	escuadron := Escuadron new.	
	escuadron reclutarA: guerrero. 
	escuadron reclutarA: hechicero .
	elIntegranteNoAbatido := (escuadron integranteListoParaLaAccion).

	Assert isTrue: (elIntegranteNoAbatido estaAbatido not).
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 05:44:56'!
test014_primerIntegranteListoParaLaAccionNoEstaAbatido
	
	| escuadron elIntegranteNoAbatido |
	escuadron := Escuadron new.	
	escuadron reclutarA: horror. 
	escuadron reclutarA: criminal .
	elIntegranteNoAbatido := (escuadron integranteListoParaLaAccion).

	Assert isTrue: (elIntegranteNoAbatido estaAbatido not).
! !

!TestEscuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 05:18:24'!
test015_combateEntre2Escuadrones
	
	| escuadronDeAberracion escuadronDeHeroe |
	escuadronDeHeroe := Escuadron new.	
	escuadronDeAberracion := Escuadron new.	
	escuadronDeHeroe reclutarA: guerrero. 
	escuadronDeHeroe reclutarA: hechicero .
	escuadronDeAberracion reclutarA: horror. 
	escuadronDeHeroe combateContra: escuadronDeAberracion.

	Assert that: (escuadronDeHeroe integranteListoParaLaAccion vida) isEqualTo: 50. 
	Assert that: (escuadronDeAberracion integranteListoParaLaAccion vida) isEqualTo: 450. 
	

! !


!classDefinition: #TestHeroe category: #LaMazmorraMasOscura!
TestCase subclass: #TestHeroe
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:18:58'!
test001_crearAUnHeroeCon100PuntosDeSaludY100PuntosDeAtaque
	
	| unHeroe |
	unHeroe := Heroe conAtaque: 100.
	
	
	Assert that: unHeroe vida isEqualTo: 100. 
	Assert that: unHeroe ataque isEqualTo: 100. 
! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:22:21'!
test002_crearAUnGuerreroCon100PuntosDeSaludY100PuntosDeAtaque
	
	| unHeroe |
	unHeroe := Guerrero conAtaque: 100.
	
	
	Assert that: unHeroe vida isEqualTo: 100. 
	Assert that: unHeroe ataque isEqualTo: 100. 
! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 20:10:42'!
test003_crearAUnHechiceroCon100PuntosDeSaludY100PuntosDeAtaque
	
	| unHeroe |
	unHeroe := Hechicero conAtaque: 100.
	
	
	Assert that: unHeroe vida isEqualTo: 100. 
	Assert that: unHeroe ataque isEqualTo: 100. 

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 20:10:29'!
test004_unHeroeNoEstaAbatido
	
	| unHeroe |
	unHeroe := Hechicero conAtaque: 100.
	
	
	Assert isFalse: unHeroe estaAbatido.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test005_unHeroeAtacaAUnaAberracionYSuVidaBajaA400
	
	| unHeroe unAberracion |
	unHeroe := Hechicero conAtaque: 100.
	unAberracion := Criminal conPuntosDeVida: 500.
	unHeroe atacaA: unAberracion.
	
	Assert that: unAberracion vida isEqualTo: 400.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test006_unAtacanteAbatidoNoPuedeAtacar
	
	| unHeroe unAberracion |
	unHeroe := Hechicero conAtaque: 100.
	unAberracion := Criminal conPuntosDeVida: 100.
	unHeroe atacaA: unAberracion.
	
	Assert 
	should:[unAberracion atacaA: unHeroe]
	signal: Error
	withDescription: unAberracion mensajeDeErrorCuandoEstaAbatido.	

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:52'!
test007_unGuerreroAtacaAUnHorrorYSuVidaBajaA450
	
	| guerrero horror |
	guerrero := Guerrero conAtaque: 100.
	horror := Horror conPuntosDeVida: 500.
	guerrero atacaA: horror.
	
	Assert that: horror vida isEqualTo: 450.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test008_unGuerreroAtacaAUnMuertoVivienteYSuVidaBajaA425
	
	| guerrero muertoViviente |
	guerrero := Guerrero conAtaque: 100.
	muertoViviente := MuertoViviente conPuntosDeVida: 500.
	guerrero atacaA: muertoViviente.
	
	Assert that: muertoViviente vida isEqualTo: 425.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:52'!
test009_unGuerreroAtacaAUnCultistaYSuVidaBajaA350
	
	| guerrero cultista |
	guerrero := Guerrero conAtaque: 100.
	cultista := Cultista conPuntosDeVida: 500.
	guerrero atacaA: cultista.
	
	Assert that: cultista vida isEqualTo: 350.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:52'!
test010_unHechiceroAtacaAUnCultistaYSuVidaBajaA425
	
	| hechicero cultista |
	hechicero := Hechicero conAtaque: 100.
	cultista := Cultista conPuntosDeVida: 500.
	hechicero atacaA: cultista.
	
	Assert that: cultista vida isEqualTo: 425.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test011_unHechiceroAtacaAUnHorrorYSuVidaBajaA450
	
	| hechicero horror |
	hechicero := Hechicero conAtaque: 100.
	horror := Horror conPuntosDeVida: 500.
	hechicero atacaA: horror.
	
	Assert that: horror vida isEqualTo: 450.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:52'!
test012_unHechiceroAtacaAUnMuertoVivienteYSuVidaBajaA350
	
	| hechicero muertoViviente |
	hechicero := Hechicero conAtaque: 100.
	muertoViviente := MuertoViviente conPuntosDeVida: 500.
	hechicero atacaA: muertoViviente.
	
	Assert that: muertoViviente vida isEqualTo: 350.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test013_unCriminalAtacaAUnGuerreroYSuVidaBajaA85
	
	| guerrero unAberracion |
	guerrero := Guerrero conAtaque: 100.
	unAberracion := Criminal conPuntosDeVida: 500.
	unAberracion atacaA: guerrero.
	
	Assert that: guerrero vida isEqualTo: 75.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test014_unCultistaAtacaAUnGuerreroYSuVidaBajaA85
	
	| guerrero unAberracion |
	guerrero := Guerrero conAtaque: 100.
	unAberracion := Cultista conPuntosDeVida: 500.
	unAberracion atacaA: guerrero.
	
	Assert that: guerrero vida isEqualTo: 75.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:52'!
test015_unMuertoVivienteAtacaAUnGuerreroYSuVidaBajaA85
	
	| guerrero unAberracion |
	guerrero := Guerrero conAtaque: 100.
	unAberracion := MuertoViviente conPuntosDeVida: 500.
	unAberracion atacaA: guerrero.
	
	Assert that: guerrero vida isEqualTo: 75.

! !

!TestHeroe methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:49:51'!
test016_unHorrorAtacaAUnGuerreroYSuVidaBajaA50
	
	| guerrero unAberracion |
	guerrero := Guerrero conAtaque: 100.
	unAberracion := Horror conPuntosDeVida: 500.
	unAberracion atacaA: guerrero.
	
	Assert that: guerrero vida isEqualTo: 50.

! !


!classDefinition: #Escuadron category: #LaMazmorraMasOscura!
Object subclass: #Escuadron
	instanceVariableNames: 'personajes'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 20:00:21'!
cantidadDeIntegrantes
	
	^personajes size.! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 05:09:22'!
combateContra: unEscuadron 
	| atacante defensor |
	atacante := (self integranteListoParaLaAccion).
	defensor := (unEscuadron integranteListoParaLaAccion).
	atacante atacaA: defensor.
	defensor atacaA: atacante. ! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:07:34'!
esAliado: unPersonajeAReclutar

	^ personajes anySatisfy: [: unPersonaje | self esAliado: unPersonaje y: unPersonajeAReclutar]! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:21:45'!
esAliado: unPersonaje y: unPersonajeAReclutar

	^ (unPersonaje esHeroe) = (unPersonajeAReclutar esHeroe).! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:09:00'!
estanTodosAbatidos: listaDePersonajes 
	
	^listaDePersonajes allSatisfy: [: unPersonaje | unPersonaje estaAbatido ]! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/23/2024 20:00:00'!
initialize
	
	personajes := Set new.! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:37:51'!
integranteListoParaLaAccion
	
	^personajes detect:[: unPersonaje | unPersonaje estaAbatido not] ifNone: [self error: self mensajeDeErrorCuandoNoSeEncuentraNingunIntegranteListoParaLaAccion].! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:26:44'!
integrantes
	
	^personajes .! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:30:49'!
losAbatidos
	^personajes select:[: unPersonaje | unPersonaje estaAbatido]! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:15:57'!
losQueNoEstanAbatidos
	
	^personajes select:[: unPersonaje | unPersonaje estaAbatido not].! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:37:51'!
mensajeDeErrorCuandoNoSeEncuentraNingunIntegranteListoParaLaAccion

	^ 'No se encontro ningun integrante listo para la accion'! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:52:24'!
mensajeDeErrorCuandoSeMezclaIntegrante
	^'No se pueden mezclar integrantes'.! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:16:58'!
poderDeAtaqueTotal
	
	^(self losQueNoEstanAbatidos) sum:[: unPersonaje | unPersonaje ataque] ifEmpty: 0.! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:31:29'!
quedaUnoConVida

	^ self losQueNoEstanAbatidos size = 1! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:04:15'!
reclutarA: unPersonajeAReclutar 
	self validarQueNoSeMezclenIntegrantes: unPersonajeAReclutar.
	personajes add: unPersonajeAReclutar.! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:31:00'!
sonTodosHeroes

	^ personajes allSatisfy: [: unPersonaje | (unPersonaje esHeroe)]! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:31:29'!
tieneALaUltimaEsperanza
	
	^self sonTodosHeroes and: self quedaUnoConVida! !

!Escuadron methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:47:49'!
validarQueNoSeMezclenIntegrantes: unPersonajeAReclutar

	^((personajes isEmpty) or: (self esAliado: unPersonajeAReclutar)) ifFalse: [self error: self mensajeDeErrorCuandoSeMezclaIntegrante].
! !


!classDefinition: #Personaje category: #LaMazmorraMasOscura!
Object subclass: #Personaje
	instanceVariableNames: 'puntoDeVida puntoDeAtaque'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:24:52'!
asignarVida: puntosDeVida
	
	puntoDeVida := puntosDeVida. ! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 17:50:12'!
atacaA: unPersonaje 
	self validarQueUnPersonajeNoEstaAbatido.
	unPersonaje esAtacadoPor: self.! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:14:04'!
ataque
	
	^puntoDeAtaque .! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 00:04:03'!
danioRecibidoPor: unPersonaje

	self subclassResponsibility .! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:18:19'!
esAberracion
	
	self subclassResponsibility .! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 00:03:47'!
esAtacadoPor: unPersonaje 
	puntoDeVida := (puntoDeVida - ((self danioRecibidoPor: unPersonaje))) max: 0.! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:18:11'!
esHeroe
	
	self subclassResponsibility .! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 20:11:26'!
estaAbatido
	^puntoDeVida <= 0.! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:15:25'!
initialize
	
	self subclassResponsibility .! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 20:28:41'!
mensajeDeErrorCuandoEstaAbatido
	^'El atacante no puede atacar por que esta abatido'.! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 04:26:31'!
tieneUnoDeVida
	^puntoDeVida = 1.! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 17:50:11'!
validarQueUnPersonajeNoEstaAbatido

	^ self estaAbatido ifTrue: [self error: self mensajeDeErrorCuandoEstaAbatido]! !

!Personaje methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 19:14:12'!
vida
	
	^puntoDeVida .! !


!classDefinition: #Aberracion category: #LaMazmorraMasOscura!
Personaje subclass: #Aberracion
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Aberracion methodsFor: 'initialization' stamp: 'Alan 5/28/2024 03:05:36'!
danioRecibidoPor: unHeroe

	^ (unHeroe ataque) * (self resistenciaObtenidaContra: unHeroe) * (self debilRecibidoContra: unHeroe).! !

!Aberracion methodsFor: 'initialization' stamp: 'Alan 5/28/2024 03:05:59'!
debilRecibidoContra: unHeroe
	
	self subclassResponsibility .! !

!Aberracion methodsFor: 'initialization' stamp: 'Alan 5/27/2024 19:18:49'!
esAberracion
	
	^true
! !

!Aberracion methodsFor: 'initialization' stamp: 'Alan 5/27/2024 19:18:38'!
esHeroe
	
	^false
! !

!Aberracion methodsFor: 'initialization' stamp: 'Alan 5/27/2024 18:15:43'!
initialize
	
	puntoDeAtaque := 25.! !

!Aberracion methodsFor: 'initialization' stamp: 'Alan 5/27/2024 18:15:12'!
initializeConVida: vida 
	
	puntoDeVida := vida.
! !

!Aberracion methodsFor: 'initialization' stamp: 'Alan 5/28/2024 03:06:07'!
resistenciaObtenidaContra: unHeroe
	
	self subclassResponsibility.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Aberracion class' category: #LaMazmorraMasOscura!
Aberracion class
	instanceVariableNames: ''!

!Aberracion class methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:15:23'!
conPuntosDeVida: vida 
	^self new initializeConVida: vida .! !


!classDefinition: #Criminal category: #LaMazmorraMasOscura!
Aberracion subclass: #Criminal
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Criminal methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:03:55'!
debilRecibidoContra: unHeroe
	
	^1.! !

!Criminal methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:04:01'!
resistenciaObtenidaContra: unHeroe
	
	^1.! !


!classDefinition: #Cultista category: #LaMazmorraMasOscura!
Aberracion subclass: #Cultista
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Cultista methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:00:23'!
debilRecibidoContra: unHeroe
	
	^unHeroe debilPara: self.! !

!Cultista methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:01:32'!
debilRecibidoContraGuerrero
	
	^1 + 0.50.! !

!Cultista methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:01:39'!
debilRecibidoContraHechicero
	
	^1.! !

!Cultista methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:00:05'!
resistenciaObtenidaContra: unHeroe
	
	^unHeroe resistenciaPara: self.! !

!Cultista methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:01:49'!
resistenciaObtenidaContraGuerrero
	
	^1.! !

!Cultista methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:01:56'!
resistenciaObtenidaContraHechicero
	
	^1 - 0.25.! !


!classDefinition: #Horror category: #LaMazmorraMasOscura!
Aberracion subclass: #Horror
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Horror methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:10:20'!
danioRecibidoPor: unHeroe

	^ (super danioRecibidoPor: unHeroe) div: 2.! !

!Horror methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:03:42'!
debilRecibidoContra: unHeroe
	
	^1.! !

!Horror methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:33:44'!
initialize
	
	super initialize .
	puntoDeAtaque := (puntoDeAtaque * 2).! !

!Horror methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:03:37'!
resistenciaObtenidaContra: unHeroe
	
	^1.! !


!classDefinition: #MuertoViviente category: #LaMazmorraMasOscura!
Aberracion subclass: #MuertoViviente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!MuertoViviente methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:04:18'!
debilRecibidoContra: unHeroe
	
	^unHeroe debilPara: self.! !

!MuertoViviente methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:02:58'!
debilRecibidoContraGuerrero
	
	^1.! !

!MuertoViviente methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:02:52'!
debilRecibidoContraHechicero
	
	^1 + 0.50.! !

!MuertoViviente methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:04:32'!
resistenciaObtenidaContra: unHeroe
	
	^unHeroe resistenciaPara: self.! !

!MuertoViviente methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:02:38'!
resistenciaObtenidaContraGuerrero
	
	^1 - 0.25.! !

!MuertoViviente methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:02:45'!
resistenciaObtenidaContraHechicero
	
	^1.! !


!classDefinition: #Heroe category: #LaMazmorraMasOscura!
Personaje subclass: #Heroe
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Heroe methodsFor: 'initialization' stamp: 'Alan 5/28/2024 02:59:18'!
danioRecibidoPor: unAberracion

	^ (unAberracion ataque).
! !

!Heroe methodsFor: 'initialization' stamp: 'Alan 5/28/2024 02:48:39'!
debilPara: unAberracion
	
	self subclassResponsibility .! !

!Heroe methodsFor: 'initialization' stamp: 'Alan 5/27/2024 19:18:59'!
esAberracion
	
	^false
! !

!Heroe methodsFor: 'initialization' stamp: 'Alan 5/27/2024 19:19:10'!
esHeroe
	
	^true
! !

!Heroe methodsFor: 'initialization' stamp: 'Alan 5/27/2024 18:17:47'!
initialize

	puntoDeVida := 100.! !

!Heroe methodsFor: 'initialization' stamp: 'Alan 5/27/2024 18:17:35'!
initializeConAtaque: puntosDeAtaque 

	puntoDeAtaque := puntosDeAtaque.! !

!Heroe methodsFor: 'initialization' stamp: 'Alan 5/28/2024 02:10:41'!
resistenciaPara: unPersonaje
	
	self subclassResponsibility .! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Heroe class' category: #LaMazmorraMasOscura!
Heroe class
	instanceVariableNames: ''!

!Heroe class methodsFor: 'as yet unclassified' stamp: 'Alan 5/27/2024 18:18:19'!
conAtaque: ataque 
	^self new initializeConAtaque: ataque.! !


!classDefinition: #Guerrero category: #LaMazmorraMasOscura!
Heroe subclass: #Guerrero
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Guerrero methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:00:32'!
debilPara: unAberracion
	
	^unAberracion debilRecibidoContraGuerrero.! !

!Guerrero methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:02:16'!
resistenciaPara: unAberracion
	
	^unAberracion resistenciaObtenidaContraGuerrero.! !


!classDefinition: #Hechicero category: #LaMazmorraMasOscura!
Heroe subclass: #Hechicero
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'LaMazmorraMasOscura'!

!Hechicero methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:02:22'!
debilPara: unAberracion
	
	^unAberracion debilRecibidoContraHechicero.! !

!Hechicero methodsFor: 'as yet unclassified' stamp: 'Alan 5/28/2024 03:02:26'!
resistenciaPara: unAberracion
	
	^unAberracion resistenciaObtenidaContraHechicero.! !

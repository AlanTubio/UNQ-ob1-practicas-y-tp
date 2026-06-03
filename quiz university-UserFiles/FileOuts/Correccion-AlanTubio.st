!classDefinition: #TestDeGimnacio category: 'Correccion-AlanTubio'!
TestCase subclass: #TestDeGimnacio
	instanceVariableNames: 'personalDeUnq estudiante futbol acto baile'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:06:04'!
setUp
	
	personalDeUnq := PersonalDeLaUniversidad conNumeroDeLegajo: 1.
	estudiante := Estudiante conNumeroDeLegajo: 2.
	futbol := Deporte new.
	acto := Evento new.
	baile := Recreativo new.! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:37:36'!
test001_alCrearElGimnacioNoPoseeSociosRegistradosYPosee2CanchasDesocupadas
	
	| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	
	
	Assert that: gimnacio sociosRegistrados isEqualTo: 0.
	Assert that: gimnacio cantidadDeCanchasDesocupadas isEqualTo: 2.! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:41:11'!
test002_alRegistrarUnSocioAlGimnacioLosSociosRegistradosEs1
	
| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	gimnacio registrarA: estudiante.
	
	Assert that: gimnacio sociosRegistrados isEqualTo: 1.! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 14:46:40'!
test003_levantarExcepcionSiYaHayUnsocioIgualRegistrado
	
	| gimnacio |
	gimnacio := Gimnacio new.
	gimnacio registrarA: estudiante.
	
	Assert 
	should:[gimnacio registrarA: estudiante.]
	signal: Error
	withDescription: gimnacio mensajeDeErrorCuandoYaEstaRegistrado.	! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:06:19'!
test004_cantidadDesociosQueSonEstudiantesEs1
	
	| gimnacio |
	gimnacio := Gimnacio new.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	
	Assert that: gimnacio cantidadDeSociosQueSonEstudiantes isEqualTo: 1.
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:06:44'!
test005_cantidadDesociosQueSonPersonalDeUniversidadEs1
	
	| gimnacio |
	gimnacio := Gimnacio new.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	
	Assert that: gimnacio cantidadDeSociosQueSonPersonalDeUniversidad isEqualTo: 1.
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:48:49'!
test006_alquilarUnaCanchaParaUnSocio
	
| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.	
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCanchaPara: futbol a: estudiante.
	
	Assert that: gimnacio cantidadDeCanchasDesocupadas isEqualTo: 1.
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:41:38'!
test007_lanzaErrorCuandoUnEstudianteEstaVetaYQuiereAlquilarUnaCancha
	
	| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio vetarA: estudiante.
	
	Assert 
	should:[	gimnacio alquilarCanchaPara: futbol a: estudiante.]
	signal: Error
	withDescription: gimnacio mensajeDeErrorCuandoUnSocioEstaVetado .	
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:41:54'!
test008_lanzaErrorCuandoNoHayCanchasDesocupadas
	
	| gimnacio cancha1 cancha2 otroEstudiante |
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	otroEstudiante := Estudiante conNumeroDeLegajo: 3.

	gimnacio registrarA: otroEstudiante .
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCanchaPara: futbol a: otroEstudiante.
	gimnacio alquilarCanchaPara: futbol a: personalDeUnq.
	
	Assert 
	should:[	gimnacio alquilarCanchaPara: futbol a: estudiante.]
	signal: Error
	withDescription: gimnacio mensajeDeErrorCuandoNoHayCanchasDesocupadas.	
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:51:57'!
test009_desocuparUnaCancha "El nombre del test no corresponde con lo que sucede, yo esperaria que se pruebe desocupar una cancha."
	
	| gimnacio cancha1 cancha2 otroEstudiante |
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	otroEstudiante := Estudiante conNumeroDeLegajo: 3.

	gimnacio registrarA: otroEstudiante .
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCanchaPara: futbol a: otroEstudiante.
		
	Assert that: gimnacio cantidadDeCanchasDesocupadas isEqualTo: 1.

	
	 
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:42:07'!
test010_alquilarUnaCanchaParaEstudianteParaFutbolSaleGratis
	
| gimnacio cancha1 cancha2 otroEstudiante |
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	otroEstudiante := Estudiante conNumeroDeLegajo: 3.
	cancha1 := Cancha new. 
	
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCancha: cancha1 para: futbol a: estudiante .
	
	Assert that: gimnacio ganancia isEqualTo: 0 

	
	 
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:42:13'!
test011_alquilarUnaCanchaParaPersonalDeUnqParaFutbolSaleGratis
	
	| gimnacio cancha1 cancha2 otroEstudiante |
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	otroEstudiante := Estudiante conNumeroDeLegajo: 3.

	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCanchaPara: futbol a: personalDeUnq .
	
	Assert that: gimnacio ganancia isEqualTo: 1000 * peso. 

	
	 
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:42:18'!
test012_seRealizo2vecesDeporteEnElGimnacio
	
	| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCanchaPara: futbol a: personalDeUnq .
	gimnacio alquilarCanchaPara: futbol a: estudiante .
	
	Assert that: gimnacio cantidadDeVecesQueSeRealizoDeporte isEqualTo: 2. 

	
	 
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:42:23'!
test013_noEsBuenoParaElNoDeportista
	
| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCanchaPara: futbol a: personalDeUnq .
	gimnacio alquilarCanchaPara: futbol a: estudiante .
	
	Assert isFalse: gimnacio esBuenoParaElNoDeportista. 

	
	 
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:45:05'!
test014_gananciaDeUnaCancha
	
	| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCancha: cancha1 para: futbol a: personalDeUnq .
	gimnacio alquilarCancha: cancha2 para: futbol a: estudiante.
	
	Assert that: cancha1 ganancia isEqualTo: 1000 * peso. 
	Assert that: cancha2 ganancia isEqualTo: 0 * peso. 

	
	 
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:50:38'!
test015_sacarRestriccionAUnSocio
	
	| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio vetarA: estudiante.
	gimnacio sacarRestriccionA: estudiante.
	
	Assert isTrue: (gimnacio noEstaRetringido: estudiante). 


	
	 
! !

!TestDeGimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:56:18'!
test016_actividadMasRealizadaEnElGymEsDeporte
	
	| gimnacio cancha1 cancha2|
	cancha1 := Cancha new.
		cancha2 := Cancha new.

	gimnacio := Gimnacio conCancha: cancha1 yCancha: cancha2.
	gimnacio registrarA: estudiante.
	gimnacio registrarA: personalDeUnq.
	gimnacio alquilarCancha: cancha1 para: futbol a: personalDeUnq .
	gimnacio alquilarCancha: cancha2 para: futbol a: estudiante.

	
	Assert that: (gimnacio actividadMasRealizadaEnElGimnacio) isEqualTo: futbol.


	
	 
! !


!classDefinition: #TestSocio category: 'Correccion-AlanTubio'!
TestCase subclass: #TestSocio
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!TestSocio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 14:34:53'!
test001_alCrearAlSocioTieneComoNumeroDeLegajo1
	
	| unSocio |
	unSocio := Socio conNumeroDeLegajo: 1.
	
	Assert that: unSocio numeroDeLegajo isEqualTo: 1. 
	
	
	! !

!TestSocio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:54:01'!
test002_registrarseEnElGimnacio
	
	| estudiante futbol gimnacio |
	gimnacio := Gimnacio new.
	futbol := Deporte new.
	estudiante := Estudiante conNumeroDeLegajo: 1.
	estudiante registrarseEn: gimnacio.
	
	Assert that: estudiante gimnacioRegistrado isEqualTo: gimnacio. 
	
	
	! !

!TestSocio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:09:07'!
test003_alquilarUnaCanchaParaFutbol
	
	| estudiante futbol gimnacio |
	gimnacio := Gimnacio new.
	futbol := Deporte new.
	estudiante := Estudiante conNumeroDeLegajo: 1.
	estudiante registrarseEn: gimnacio.
	estudiante alquilarUnaCanchaPara: futbol.
	
	Assert that: gimnacio cantidadDeCanchasDesocupadas isEqualTo: 1. 
	
	
	! !


!classDefinition: #Actividad category: 'Correccion-AlanTubio'!
Object subclass: #Actividad
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Actividad methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:19:40'!
esDeporte
	self subclassResponsibility .! !

!Actividad methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:56:55'!
precioPara: unSocio
	
	^unSocio precioDe: self.! !

!Actividad methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:52:02'!
precioParaEstudiante
	
	self subclassResponsibility .! !

!Actividad methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:52:23'!
precioParaPersonalDeLaUniversidad
	
	self subclassResponsibility .! !


!classDefinition: #Deporte category: 'Correccion-AlanTubio'!
Actividad subclass: #Deporte
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Deporte methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:20:04'!
esDeporte
	
	^true.! !

!Deporte methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:53:14'!
precioParaEstudiante
	
	^0 * peso.! !

!Deporte methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:54:22'!
precioParaPersonalDeLaUniversidad
	
	^1000 * peso.! !


!classDefinition: #Evento category: 'Correccion-AlanTubio'!
Actividad subclass: #Evento
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Evento methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:20:11'!
esDeporte
	
	^false.! !

!Evento methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:53:31'!
precioParaEstudiante
	
	^0 * peso.! !

!Evento methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:54:38'!
precioParaPersonalDeLaUniversidad
	
	^2000 * peso.! !


!classDefinition: #Recreativo category: 'Correccion-AlanTubio'!
Actividad subclass: #Recreativo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Recreativo methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:20:17'!
esDeporte
	
	^false.! !

!Recreativo methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:53:57'!
precioParaEstudiante
	
	^2000 * peso.! !

!Recreativo methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:54:47'!
precioParaPersonalDeLaUniversidad
	
	^3000 * peso.! !


!classDefinition: #Cancha category: 'Correccion-AlanTubio'!
Object subclass: #Cancha
	instanceVariableNames: 'ocupado ganancia actividadesRealizadas actividadActual'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Cancha methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:19:22'!
cantidadDeDeporteQueSeRealizo
	
	^self deportesRealizados size.! !

!Cancha methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:19:18'!
deportesRealizados

	^ actividadesRealizadas select:[: unaActividadRealizada | unaActividadRealizada esDeporte]! !

!Cancha methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:06:54'!
desocuparCancha
	
	ocupado := false.! !

!Cancha methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:05:48'!
estaOcupado
	
	^ocupado.! !

!Cancha methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:02:24'!
ganancia
	^ganancia! !

!Cancha methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:57:15'!
initialize
	
	ocupado := false.
	ganancia := 0 * peso.
	actividadesRealizadas := Bag new.
	"actividadActual es nil"! !

!Cancha methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:50:35'!
ocuparCanchaPara: unaActividad a: unSocio
	
	ocupado := true.
	"No es necesario calcular la ganancia en el momento"
	ganancia := ganancia + (unaActividad precioPara: unSocio). 
	actividadesRealizadas add: unaActividad.
	actividadActual := unaActividad.! !

!Cancha methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:24:45'!
seRealizoDeporte
	
	^actividadesRealizadas anySatisfy: [: unaActividadRealizada | unaActividadRealizada esDeporte].! !


!classDefinition: #Correccion category: 'Correccion-AlanTubio'!
Object subclass: #Correccion
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Correccion methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 17:04:35'!
readMe


	"
	En lineas generales es un buen examen: 
	* double dispatch está bien implementado
	* Colecciones está bien implementado en general.
	* La jerarquías están bien planteadas!! 
	* El código es bastante fácil de navegar	
	
	Ojo con los errores ortográficos!! es GimnaSio. y también con los nombres!! Hay que pulir eso!! 
	
	Tenes 2 mensajes para alquilar una ancha, deberias usar 1
	
	No se realizaron los siguientes puntos: { 8 . 9 } y no hay nada del deudor Leve (10)
	
	Para los vetados, podrías haber usado en 1 sola colección de socios y que el socio sepa si que clase de deudor es, el Socio tiene el colaborador interno pero no lo usa.
	
	Para calcular la ganancia de una cancha usaste un acumulador, podrías guardar en una coleccion los 'Alquileres' (que tendrían al socio y la actividad) y luego sumarizar todo.
	
	
	"! !


!classDefinition: #Gimnacio category: 'Correccion-AlanTubio'!
Object subclass: #Gimnacio
	instanceVariableNames: 'socios cancha1 cancha2 canchas vetados'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:54:13'!
actividadMasRealizadaEnElGimnacio
	self shouldBeImplemented. ":("! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:35:34'!
alquilarCancha: unaCancha para: unaActividad a: unSocio 
	
	self validarQueEstaRegistrado: unSocio.
	self validarQueHayCanchasDesocupadas.
	self validarQueElSocioNoEstaVetado: unSocio.
	
	unaCancha ocuparCanchaPara: unaActividad a: unSocio.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:06:47'!
alquilarCanchaPara: unaActividad a: unSocio 
	
	| canchaDesocupada |
	self validarQueEstaRegistrado: unSocio.
	self validarQueHayCanchasDesocupadas.
	self validarQueElSocioNoEstaVetado: unSocio.
	canchaDesocupada := (self unaCanchaDesocupada).
	canchaDesocupada ocuparCanchaPara: unaActividad a: unSocio.
	
	
	! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:16:17'!
canchasDesocupadas

	^ canchas select:[: unaCancha | unaCancha estaOcupado not]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:10:23'!
cantidadDeCanchasDesocupadas
	^self canchasDesocupadas size.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:06:01'!
cantidadDeSociosQueSonEstudiantes
	^self sociosQueSonEstudiantes size.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:07:42'!
cantidadDeSociosQueSonPersonalDeUniversidad
	^self sociosQueSonPersonalDeLaUniversidad size.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:17:13'!
cantidadDeVecesQueSeRealizoDeporte
	
	^canchas sum:[: unaCancha | unaCancha cantidadDeDeporteQueSeRealizo].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:27:43'!
esBuenoParaElNoDeportista
	^canchas anySatisfy:[: unaCancha | unaCancha seRealizoDeporte not].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:47:56'!
estaRegistrado: unSocio
	"Hay otro caso a considerar y es si existe un socio registrado que tenga el mismo legajo "
	^ socios includes: unSocio! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:28:19'!
estaVetado: unSocio

	^ vetados includes: unSocio! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:01:49'!
ganancia
	
	^canchas sum:[:unaCancha | unaCancha ganancia].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:55:57'!
gananciaDeCancha1 "No se usa"
	
	^cancha1 ganancia.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:55:55'!
gananciaDeCancha2 "No se usa"
	^cancha2 ganancia.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:08:22'!
hayCanchasDesocupadas

	^ canchas anySatisfy: [: unaCancha | unaCancha estaOcupado not].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:36:30'!
mensajeDeErrorCuandoNoEstaRegistrado

	^ 'No esta registrado'! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:39:13'!
mensajeDeErrorCuandoNoHayCanchasDesocupadas

	^ 'Cancha no disponible para alquilar'! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:47:10'!
mensajeDeErrorCuandoUnSocioEstaVetado

	^ 'No se puede alquilar a socios vetados'! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 14:56:31'!
mensajeDeErrorCuandoYaEstaRegistrado
	^'Socio ya registrado'! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:33:35'!
mensajeDeErrorCuandoYaEstaVetado

	^ 'ya esta vetado'! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:53:54'!
noEstaRetringido: unSocio "noTieneVetadoA: unSocio"
	^(vetados includes: unSocio) not.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 14:51:50'!
registrarA: unSocio 
	self validarQueNoEstaRegistrado: unSocio.
	socios add: unSocio.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:53:29'!
sacarRestriccionA: unSocio 
	"que sucede si no se encuentra el socio?"
	vetados remove: unSocio .! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:05:57'!
sociosQueSonEstudiantes

	^ socios select:[: unSocio | unSocio esEstudiante]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:07:37'!
sociosQueSonPersonalDeLaUniversidad

	^ socios select:[: unSocio | unSocio esPersonalDeLaUniversidad]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 16:46:54'!
sociosRegistrados "cantidadDeSociosRegistrados"
	
	^socios size.! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:17:53'!
unaCanchaDesocupada

	^ canchas detect: [:unaCancha | unaCancha estaOcupado not]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:28:19'!
validarQueElSocioNoEstaVetado: unSocio

	^ (self estaVetado: unSocio) ifTrue:[self error: self mensajeDeErrorCuandoUnSocioEstaVetado]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:36:57'!
validarQueEstaRegistrado: unSocio

	^ (self estaRegistrado: unSocio) ifFalse:[self error: self mensajeDeErrorCuandoNoEstaRegistrado]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:39:56'!
validarQueHayCanchasDesocupadas

	^ self hayCanchasDesocupadas ifFalse:[self error: self mensajeDeErrorCuandoNoHayCanchasDesocupadas]! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 14:55:58'!
validarQueNoEstaRegistrado: unSocio

	^ (self estaRegistrado: unSocio) ifTrue: [self error: self mensajeDeErrorCuandoYaEstaRegistrado].! !

!Gimnacio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:33:58'!
vetarA: unSocio 
	self validarQueEstaRegistrado: unSocio.
	(self estaVetado: unSocio) ifTrue:[self error: self mensajeDeErrorCuandoYaEstaVetado].
	vetados add: unSocio.! !


!Gimnacio methodsFor: 'initialization' stamp: 'GET 6/1/2024 16:58:23'!
initialize
	
	socios := Set new.
	vetados := Set new. "Faltarían los deudores leves"
	canchas := Set new.

! !

!Gimnacio methodsFor: 'initialization' stamp: 'a 5/29/2024 17:40:15'!
initializeCon: unaCancha yCon: otraCancha 
	cancha1 := unaCancha.
	cancha2 := otraCancha.
	canchas add: cancha1. 
	canchas add: cancha2.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Gimnacio class' category: 'Correccion-AlanTubio'!
Gimnacio class
	instanceVariableNames: ''!

!Gimnacio class methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:38:10'!
conCancha: cancha1 yCancha: cancha2 
	^self new initializeCon: cancha1 yCon: cancha2.! !


!classDefinition: #Socio category: 'Correccion-AlanTubio'!
Object subclass: #Socio
	instanceVariableNames: 'numeroDeLegajo gimnacioRegistrado vetado'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Socio methodsFor: 'initialization' stamp: 'a 5/29/2024 14:33:23'!
initializeConNumeroDeLegajo: unNumeroDeLegajo 

	numeroDeLegajo := unNumeroDeLegajo.! !


!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:57:55'!
alquilarUnaCanchaPara: unaActividad 
	gimnacioRegistrado alquilarCanchaPara: unaActividad a: self.! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 17:10:30'!
desocuparCancha
	self shouldBeImplemented.! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:01:56'!
esEstudiante
	self subclassResponsibility .! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:02:08'!
esPersonalDeLaUniversidad
	self subclassResponsibility .! !

!Socio methodsFor: 'as yet unclassified' stamp: 'GET 6/1/2024 17:04:51'!
estaVetado "No se usa"
	
	^vetado.! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:54:49'!
gimnacioRegistrado
	
	^gimnacioRegistrado.! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:26:00'!
initialize
	
	vetado := false.! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 14:34:45'!
numeroDeLegajo
	^numeroDeLegajo! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:56:04'!
precioDe: unaActividad
	
	self subclassResponsibility .! !

!Socio methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:55:10'!
registrarseEn: unGimnacio 
	unGimnacio registrarA: self.
	gimnacioRegistrado := unGimnacio .! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Socio class' category: 'Correccion-AlanTubio'!
Socio class
	instanceVariableNames: ''!

!Socio class methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 14:34:27'!
conNumeroDeLegajo: unNumeroDeLegajo
	^self new initializeConNumeroDeLegajo: unNumeroDeLegajo.! !


!classDefinition: #Estudiante category: 'Correccion-AlanTubio'!
Socio subclass: #Estudiante
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!Estudiante methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:03:16'!
esEstudiante
	^true.! !

!Estudiante methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:03:00'!
esPersonalDeLaUniversidad
	^false.! !

!Estudiante methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:56:29'!
precioDe: unaActividad
	
	^unaActividad  precioParaEstudiante .! !


!classDefinition: #PersonalDeLaUniversidad category: 'Correccion-AlanTubio'!
Socio subclass: #PersonalDeLaUniversidad
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Correccion-AlanTubio'!

!PersonalDeLaUniversidad methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:02:27'!
esEstudiante
	^false.! !

!PersonalDeLaUniversidad methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 15:03:08'!
esPersonalDeLaUniversidad
	^true.! !

!PersonalDeLaUniversidad methodsFor: 'as yet unclassified' stamp: 'a 5/29/2024 16:56:41'!
precioDe: unaActividad
	
	^unaActividad  precioParaPersonalDeLaUniversidad .! !

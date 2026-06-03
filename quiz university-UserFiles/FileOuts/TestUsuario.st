'From Cuis6.3 [latest update: #6169] on 1 July 2024 at 10:44:14 pm'!
!classDefinition: #TestUsuario category: #'Mini-MiUNQ'!
TestCase subclass: #TestUsuario
	instanceVariableNames: 'miniMiUnq nombreDeUsuarioRoot contraseniaRoot usuarioRoot'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:34:42'!
setUp
	
	nombreDeUsuarioRoot := 'root'.
	contraseniaRoot := 'root'.
	usuarioRoot := Root conNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.
	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot.
 ! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:44:02'!
test001_alCrearUnUsuarioInicialmenteNoEstaLogueadoNiRegistrado
	
	| unUsuario contrasenia nombreDeUsuario |
	nombreDeUsuario := 'lautaro'.
	contrasenia := '123'.
	unUsuario := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	
	Assert that: unUsuario nombreDeUsuario isEqualTo: nombreDeUsuario.
	Assert that: unUsuario contrasenia isEqualTo: contrasenia.
	Assert isFalse: (miniMiUnq estaLogueado: unUsuario).
	Assert isFalse: (miniMiUnq estaRegistradoLaCuenta: unUsuario).


	

	
! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/19/2024 22:46:35'!
test002_darDeAltaUnaCuentaDeUsuario
	
	| contrasenia nombreDeUsuario unaCuentaDeUsuario |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unaCuentaDeUsuario := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	
	usuarioRoot iniciarSesionEn: miniMiUnq.		
	usuarioRoot darDeAltaA: unaCuentaDeUsuario en: miniMiUnq.
	
	Assert that: miniMiUnq cantidadDeUsuarios isEqualTo: 2.
	
	
! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:44:30'!
test003_validarQueElUsuarioQueDaDeAltaAUnUsuarioNuevoSeaUsuarioAdminORoot
	
	| contrasenia nombreDeUsuario unaCuentaDeUsuario otraCuentaDeUsuario |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unaCuentaDeUsuario := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	otraCuentaDeUsuario := Comun conNombreDeUsuario: 'munne' yConContrasenia: '123'.
	
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unaCuentaDeUsuario en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: (unaCuentaDeUsuario nombreDeUsuario) yConContrasenia: (unaCuentaDeUsuario contrasenia).
	
	Assert
		should: [unaCuentaDeUsuario darDeAltaA: otraCuentaDeUsuario en: miniMiUnq] 
		signal: Error 
		withDescription: unaCuentaDeUsuario mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:45:08'!
test004_darDeBajaUnaCuentaDeUsuario
	
	| contrasenia nombreDeUsuario unaCuentaDeUsuario |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unaCuentaDeUsuario := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unaCuentaDeUsuario en: miniMiUnq.
	usuarioRoot darDeBajaA: unaCuentaDeUsuario en: miniMiUnq.
		
	Assert that: miniMiUnq cantidadDeUsuarios isEqualTo: 1.
! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:45:27'!
test005_validarQueElUsuarioQueDaDeBajaAUnUsuarioNuevoSeaUsuarioRoot
	
	| contrasenia nombreDeUsuario unaCuentaDeUsuario otraCuentaDeUsuario |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unaCuentaDeUsuario := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	otraCuentaDeUsuario := Comun conNombreDeUsuario: 'munne' yConContrasenia: '123' .
	
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unaCuentaDeUsuario en: miniMiUnq.
	usuarioRoot darDeAltaA: otraCuentaDeUsuario en: miniMiUnq.

	miniMiUnq iniciarSesionConNombreDeUsuario: (unaCuentaDeUsuario nombreDeUsuario) yConContrasenia: (unaCuentaDeUsuario contrasenia).
	
	Assert
		should: [unaCuentaDeUsuario darDeBajaA: otraCuentaDeUsuario en: miniMiUnq] 
		signal: Error 
		withDescription: unaCuentaDeUsuario mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 14:39:12'!
test006_validarQueUnAdministradorNoPuedaDarDeBajaAOtroAdministrador
	
	| contrasenia nombreDeUsuario unaCuentaDeUsuario otraCuentaDeUsuario |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unaCuentaDeUsuario := Administrador conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	otraCuentaDeUsuario := Administrador conNombreDeUsuario: 'munne' yConContrasenia: '123' .
	
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unaCuentaDeUsuario en: miniMiUnq.

	miniMiUnq iniciarSesionConNombreDeUsuario: (unaCuentaDeUsuario nombreDeUsuario) yConContrasenia: (unaCuentaDeUsuario contrasenia).
	
	Assert
		should: [unaCuentaDeUsuario darDeBajaA: otraCuentaDeUsuario en: miniMiUnq] 
		signal: Error 
		withDescription: unaCuentaDeUsuario mensajeDeErrorCuandoUnAdministradorQuiereDarDeBajaAOtroAdministrador.
	
	
! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:16:59'!
test007_modificarUnaCuentaDeUsuario
	
	| contrasenia nombreDeUsuario unaCuentaDeUsuario |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unaCuentaDeUsuario := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unaCuentaDeUsuario en: miniMiUnq.
	
	usuarioRoot modificarA: unaCuentaDeUsuario conNombreDeUsuario: 'lauta' yConContrasenia: '1234' en: miniMiUnq.
	
	Assert that: unaCuentaDeUsuario nombreDeUsuario isEqualTo: 'lauta'.
	Assert that: unaCuentaDeUsuario contrasenia isEqualTo: '1234'.

	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 13:09:34'!
test008_validarQueUnAdministradorNoPuedaModificarDatosDeOtroAdministradorORoot
	
	| contrasenia nombreDeUsuario unAdministrador |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unAdministrador := Administrador conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unAdministrador en: miniMiUnq.
		miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		

	
	Assert
		should: [unAdministrador modificarA: usuarioRoot conNombreDeUsuario: 'lauta' yConContrasenia: '1234' en: miniMiUnq.] 
		signal: Error 
		withDescription: unAdministrador mensajeDeErrorCuandoUnAdministradorQuiereModificarLosDatosDeUnAdministrador .
	

	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:49:05'!
test009_validarQueUnUsuarioComunNoPuedaModificarDatos
	
	| contrasenia nombreDeUsuario unUsuario |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuario := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuario en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	Assert
		should: [unUsuario modificarA: usuarioRoot conNombreDeUsuario: 'lauta' yConContrasenia: '1234' en: miniMiUnq.] 
		signal: Error 
		withDescription: unUsuario mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	

	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 13:11:31'!
test010_validarQueElUsuarioEsteLogueadoAlModificarAUnUsuario
	
	| contrasenia nombreDeUsuario  unAdministrador |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unAdministrador := Administrador conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unAdministrador en: miniMiUnq.
	
	Assert
		should: [unAdministrador modificarA: usuarioRoot conNombreDeUsuario: 'lauta' yConContrasenia: '1234' en: miniMiUnq.] 
		signal: Error 
		withDescription: unAdministrador mensajeDeErrorCuandoNoEstaLogueado.
	

	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 07:36:53'!
test011_alIniciarSesionComienzaEnElDirectorioRaizQueContieneUnaCarpetaParaAlmacenarContenidosQueCompartenOtrosUsuarios
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.
	Assert that: unUsuarioComun nombreDelDirectorioActual isEqualTo: 'Directorio Raiz'.
	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:04'!
test012_crearUnaCarpetaEnElDirectorioActual
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 2.
	Assert isTrue: (unUsuarioComun elDirectorioActualContieneA: 'primerCarpeta').
	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:03'!
test013_irAUnaCarpetaDelDirectorioActual
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
	unUsuarioComun irALaCarpeta: 'primerCarpeta' .
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 0.

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:01'!
test014_validarQueLanzeUnErrorCuandoNoSeEncuentraLaCarpetaBuscada
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
	
	Assert
	should: [	unUsuarioComun irALaCarpeta: 'nombreIncorrecto' .] 
	signal: Error 
	withDescription: unUsuarioComun directorioActual mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual.

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:16'!
test015_irAlAnteriorCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
	unUsuarioComun irALaCarpeta: 'primerCarpeta' .
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
	
	unUsuarioComun irAlAnteriorCarpetaEn.
	unUsuarioComun irALaCarpeta: 'primerCarpeta' .

	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:16'!
test016_validarQueNoHayUnAnteriorCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
	unUsuarioComun irALaCarpeta: 'primerCarpeta' .
	
	unUsuarioComun irAlAnteriorCarpetaEn.
	
		Assert
		should: [unUsuarioComun irAlAnteriorCarpetaEn.] 
		signal: Error 
		withDescription: unUsuarioComun mensajeDeErrorCuandoNoHayUnaCarpetaPrevia .

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:40:12'!
test017_editarNombreDeLaCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreModificada |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	nombreModificada:= 'carpetaModificado'.
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
	unUsuarioComun editarNombreDelContenido: 'primerCarpeta' como: nombreModificada .
	
	Assert isTrue: (unUsuarioComun elDirectorioActualContieneA: nombreModificada).
	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:40:33'!
test018_borrarUnaCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreDeLaCarpeta |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeLaCarpeta := 'primerCarpeta'.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun eliminarElContenidoLlamado: nombreDeLaCarpeta ..
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.
	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:16'!
test019_validarQueLaCarpetaEsteVacioAlBorrarUnaCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreDeLaCarpeta |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeLaCarpeta := 'primerCarpeta'.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun irALaCarpeta: nombreDeLaCarpeta .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun irAlAnteriorCarpetaEn.
	
		Assert
		should: [	unUsuarioComun eliminarElContenidoLlamado: nombreDeLaCarpeta .] 
		signal: Error 
		withDescription: unUsuarioComun mensajeDeErrorCuandoLaCarpetaNoEstaVacia .

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:15:49'!
test020_crearUnArchivoDeTexto
	
	| nombreDelArchivoDeTexto unArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun |
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	
	nombreDelArchivoDeTexto := 'txt'.
	unArchivoDeTexto := ArchivoDeTexto conNombre: nombreDelArchivoDeTexto delUsuario: unUsuarioComun.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	Assert that: unArchivoDeTexto nombreDelContenido isEqualTo: nombreDelArchivoDeTexto.
	Assert that: unArchivoDeTexto texto isEqualTo: ''. 


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:01'!
test021_validarQueNoSeRepitaNombreDeLosContenidosEnUnMismoDirectorio
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .
		
		Assert
		should: [	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' .] 
		signal: Error 
		withDescription: unUsuarioComun directorioActual mensajeDeErrorCuandoSeRepiteNombreDeLosContenidos .


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:37:57'!
test022_crearUnArchivoDeTextoEnMiniMiUnq
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
		
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 2.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:37:57'!
test023_validarQueNoSeRepitaNombreAlGuardarUnArchivo
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto . 
	
	Assert
		should: [	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .] 
		signal: Error 
		withDescription: unUsuarioComun directorioActual mensajeDeErrorCuandoSeRepiteNombreDeLosContenidos .


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:40:12'!
test024_modificarNombreDeUnArchivoDeTextoEnMiniMiUnq
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun nombreDelArchivoModificado |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto . 
	
	nombreDelArchivoModificado := 'archivoModificado'.
	unUsuarioComun editarNombreDelContenido: nombreDelArchivoDeTexto como: nombreDelArchivoModificado .
	
	Assert isTrue: (unUsuarioComun elDirectorioActualContieneA: nombreDelArchivoModificado).


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:51'!
test025_modificarContenidoDeUnArchivoDeTextoEnMiniMiUnq
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto . 

	unUsuarioComun editarElTextoDe: nombreDelArchivoDeTexto como: 'aaaa' .
	
	Assert that: (unUsuarioComun visualizarElTextoDelArchivoDeTextoLlamado: nombreDelArchivoDeTexto en: miniMiUnq) isEqualTo: 'aaaa'.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:40:33'!
test026_eliminarUnContenidoEnMiniMiUnq
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto . 

	unUsuarioComun eliminarElContenidoLlamado: nombreDelArchivoDeTexto .
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:03'!
test027_validarQueEsteElContenidoAEliminarEnElDirectorioActual
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreDeLaCarpeta |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeLaCarpeta := 'primerCarpeta'.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun irALaCarpeta: nombreDeLaCarpeta .
	
		Assert
		should: [	unUsuarioComun eliminarElContenidoLlamado: nombreDeLaCarpeta .] 
		signal: Error 
		withDescription: (unUsuarioComun directorioActual) mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual.

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:50'!
test028_validarQueEsteElArchivoAModificarEnElDirectorioActual
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	
	Assert
		should: [	unUsuarioComun editarElTextoDe: nombreDelArchivoDeTexto como: 'aaaa' .] 
		signal: Error 
		withDescription: (unUsuarioComun directorioActual) mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:01'!
test029_compartirUnContenidoConOtroUsuario
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	Assert isTrue: (unUsuarioComun2do elDirectorioActualContieneA: nombreDelArchivoDeTexto). 
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test030_otorgarPrivilegioDeLecturaAUnUsuario
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.

	Assert isTrue: (unUsuarioComun2do tienePrivilegioDe: privilegioDeLectura paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq).
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test031_otorgarPrivilegioDeEscrituraAUnUsuario
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	unUsuarioComun otorgarPermisoDe: privilegioDeEscritura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	Assert isTrue: (unUsuarioComun2do tienePrivilegioDe: privilegioDeEscritura paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq).
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:03'!
test032_otorgarPrivilegioDeBorradoAUnUsuario
	
	| contenidoDeTexto nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeBorrado |
	
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeBorrado := Borrado new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	unUsuarioComun otorgarPermisoDe: privilegioDeBorrado alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	Assert isTrue: (unUsuarioComun2do tienePrivilegioDe: privilegioDeBorrado paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq).
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test033_validarQueNoPuedaNavegarEnElDirectorioUnUsuarioQueNoTienePermisosDeLectura
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
	
	unUsuarioComun irALaCarpeta: nombreDeLaCarpeta .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	Assert
		should: [	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:01'!
test034_validarQueNoPuedaListarLosContenidosDelDirectorioUnUsuarioQueNoTienePermisosDeLectura
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do contenidosDelDirectorioActual] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:01'!
test035_validarQueNoPuedaContarLosContenidosDelDirectorioUnUsuarioQueNoTienePermisosDeLectura
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
 	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do cantidadDeContenidoEnElDirectorioActual] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test036_validarQueNoPuedaVisualizarElTextoDeUnArchivoDeTextoUnUsuarioQueNoTienePermisosDeLectura
	
	| nombreDelArchivoDeTexto contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura unTexto |
	
	nombreDelArchivoDeTexto := 'txt'.
	unTexto := 'un texto'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	Assert
		should: [unUsuarioComun2do visualizarElTextoDelArchivoDeTextoLlamado: nombreDelArchivoDeTexto en: miniMiUnq .] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:01'!
test037_validarQueNoPuedaCrearArchivoDeTextoUnUsuarioQueNoTienePermisosDeEscritura
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura privilegioDeLectura |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
	
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.

	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	Assert
		should: [	unUsuarioComun2do crearUnArchivoDeTextoConNombre: nombreDeLaCarpeta ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:03'!
test038_validarQueNoPuedaCrearCarpetaUnUsuarioQueNoTienePermisosDeEscritura
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura privilegioDeLectura |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	Assert
		should: [	unUsuarioComun2do crearUnaCarpetaConNombre:  nombreDeLaCarpeta ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:03'!
test039_validarQueNoPuedaModificarElNombreDelContenidoUnUsuarioQueNoTienePermisosDeEscritura
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .		
	
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	Assert
		should: [	unUsuarioComun2do editarNombreDelContenido: nombreDeLaCarpeta como: 'a' ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test040_validarQueNoPuedaModificarElTextoDeUnContenidoUnUsuarioQueNoTienePermisosDeEscritura
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura nombreDelArchivoDeTexto |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	Assert
		should: [unUsuarioComun2do editarElTextoDe: nombreDelArchivoDeTexto como: 'txt' ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test041_validarQueNoPuedaBorrarElContenidoUnUsuarioQueNoTienePermisosDeBorrado
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeEscritura nombreDelArchivoDeTexto |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeEscritura := Escritura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	
	Assert
		should: [unUsuarioComun2do eliminarElContenidoLlamado: nombreDelArchivoDeTexto ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:19:12'!
test042_cerrarSesionEnMiniMiUnq
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun |
	
	nombreDeLaCarpeta := 'txt'.
	
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	unUsuarioComun iniciarSesionEn: miniMiUnq.
	unUsuarioComun cerrarSesionEn: miniMiUnq .	
	
	Assert isFalse: (miniMiUnq estaLogueado: unUsuarioComun).
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:50'!
test043_filtrarArchivosDeTextoPorElContenidoDeTextoEnElDirectorioActual
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun  contenidoDeTexto nombreDelArchivoDeTexto archivosFiltradosPorTexto archivoDeTextoAFiltrar |
	
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.	
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	unUsuarioComun iniciarSesionEn: miniMiUnq.
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	archivosFiltradosPorTexto :=unUsuarioComun filtrarArchivosDeTextoEnElDirectorioActualPorElTexto:contenidoDeTexto .
	
	Assert isTrue: ((archivosFiltradosPorTexto)includes: (archivoDeTextoAFiltrar )).
	Assert that:(archivosFiltradosPorTexto) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:51'!
test044_filtrarArchivosDeTextoPorLaFechaDeCreacionEnElDirectorioActual
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun  contenidoDeTexto nombreDelArchivoDeTexto archivosFiltradosPorFecha archivoDeTextoAFiltrar |
	
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.	
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	unUsuarioComun iniciarSesionEn: miniMiUnq.
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	archivosFiltradosPorFecha:=unUsuarioComun filtrarArchivosDeTextoEnElDirectorioActualPorLaFechaDeCreacion: FixedGregorianDate today.
	
	Assert isTrue: ((archivosFiltradosPorFecha) includes: (archivoDeTextoAFiltrar)).
	Assert that:(archivosFiltradosPorFecha) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:50'!
test045_filtrarArchivosDeTextoQuePertenezcaAUnUsuarioEnEspecificoEnElDirectorioActual
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun  contenidoDeTexto nombreDelArchivoDeTexto archivoDeTextoAFiltrar archivosFiltradosQuePertenecenAUnUsuarioEspecifico unUsuarioComun2 contrasenia2 nombreDeUsuario2 privilegioDeLectura |
	
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2 := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2 en: miniMiUnq.
	unUsuarioComun iniciarSesionEn: miniMiUnq.
	unUsuarioComun2 iniciarSesionEn: miniMiUnq.
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	archivosFiltradosQuePertenecenAUnUsuarioEspecifico:= unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegio: privilegioDeLectura en: miniMiUnq.
	
	Assert isTrue: ((archivosFiltradosQuePertenecenAUnUsuarioEspecifico) includes: (archivoDeTextoAFiltrar)).
	Assert that:(archivosFiltradosQuePertenecenAUnUsuarioEspecifico) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:39:50'!
test046_filtrarArchivosDeTextoPorElContenidoDelTextoYPorFechaDeCreacionYPorElUsuarioAlQueLePerteneceEnElDirectorioActual
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun  contenidoDeTexto nombreDelArchivoDeTexto archivoDeTextoAFiltrar archivosFiltradosQuePertenecenAUnUsuarioEspecifico unUsuarioComun2 contrasenia2 nombreDeUsuario2 privilegioDeLectura unaFecha |
	
	unaFecha := FixedGregorianDate today.
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2 := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2 en: miniMiUnq.
	unUsuarioComun iniciarSesionEn: miniMiUnq.
	unUsuarioComun2 iniciarSesionEn: miniMiUnq.
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.

	archivosFiltradosQuePertenecenAUnUsuarioEspecifico:= unUsuarioComun filtrarArchivosDeTextoEnElDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegio: privilegioDeLectura conTextoEspecifico: contenidoDeTexto conFechaDeCreacion: unaFecha en: miniMiUnq  .
	
	Assert isTrue: ((archivosFiltradosQuePertenecenAUnUsuarioEspecifico) includes: (archivoDeTextoAFiltrar)).
	Assert that:(archivosFiltradosQuePertenecenAUnUsuarioEspecifico) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test047_validarQueNoPuedaFiltrarArchivosDeTextoPorElContenidoDeTextoUnUsuarioQueNoTienePermisoDeLectura
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura archivoDeTextoAFiltrar contenidoDeTexto nombreDelArchivoDeTexto |
	
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoEnElDirectorioActualPorElTexto: contenidoDeTexto]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:01'!
test048_validarQueNoPuedaFiltrarArchivosDeTextoPorLaFechaDeCreacionUnUsuarioQueNoTienePermisoDeLectura
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura archivoDeTextoAFiltrar contenidoDeTexto nombreDelArchivoDeTexto |
	
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoEnElDirectorioActualPorLaFechaDeCreacion: contenidoDeTexto]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:02'!
test049_validarQueNoPuedaFiltrarArchivosDeTextoQueLePertenezcaAUsuarioEspecificoOtroUsuarioQueNoTienePermisoDeLectura
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura archivoDeTextoAFiltrar contenidoDeTexto nombreDelArchivoDeTexto |
	
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario conPrivilegio: privilegioDeLectura en: miniMiUnq ]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 22:41:03'!
test050_validarQueNoPuedaFiltrarArchivosDeTextoUnUsuarioQueNoTienePermisoDeLectura
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura archivoDeTextoAFiltrar contenidoDeTexto nombreDelArchivoDeTexto unaFecha |
	
	unaFecha := FixedGregorianDate today.
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeUsuario2 := 'munne'.
	contrasenia2 := '1234'.
	unUsuarioComun2do := Comun conNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.
	privilegioDeLectura := Lectura new.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	usuarioRoot darDeAltaA: unUsuarioComun2do en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario2 yConContrasenia: contrasenia2.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta .
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto .
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' .
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta .
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun archivoDeTextoLlamado: nombreDelArchivoDeTexto .
	
	
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoEnElDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegio: privilegioDeLectura conTextoEspecifico: contenidoDeTexto conFechaDeCreacion:  unaFecha en: miniMiUnq ]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

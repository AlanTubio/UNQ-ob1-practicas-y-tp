!classDefinition: #TestMiniMiUnq category: #'Mini-MiUNQ'!
TestCase subclass: #TestMiniMiUnq
	instanceVariableNames: 'nombreDeUsuario contrasenia unaCuentaComun'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:48:22'!
setUp
	
	nombreDeUsuario := 'lauta'.
	contrasenia := '123'.
	
	unaCuentaComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:46:46'!
test001_alCrearElSistemaMiniMiUnqSeCreaConLaCuentaRoot
	
	| miniMiUnq usuarioRoot  |
	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .
	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot.
	
	Assert that: miniMiUnq cantidadDeUsuarios isEqualTo: 1.
	Assert isTrue: (miniMiUnq estaRegistradoLaCuenta: usuarioRoot).! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:47:34'!
test002_iniciarSesionComoRoot

	| miniMiUnq usuarioRoot  |

	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .
	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot.
	miniMiUnq iniciarSesionConNombreDeUsuario: 'root' yConContrasenia: 'root'.	
	
	Assert isTrue: (miniMiUnq estaLogueado: usuarioRoot) .! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:47:39'!
test003_validarQueElNombreDeUsuarioSeaCorrectaAlIniciarSesion
	
	| nombreDeUsuarioNoRegistrada miniMiUnq usuarioRoot |

	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .
	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot.
	nombreDeUsuarioNoRegistrada := 'anonimo'.
		
	Assert 
	should:[	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioNoRegistrada yConContrasenia: '123']
	signal: Error
	withDescription: miniMiUnq mensajeDeErrorCuandoElNombreDeUsuarioEsIncorrecta.	! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:47:48'!
test004_validarQueLaContraseniaDeUsuarioSeaCorrectaAlIniciarSesion
	
	| miniMiUnq usuarioRoot  contraseniaIncorrecta| 
	
	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .

	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot.
	contraseniaIncorrecta := 'anonimo'.
		
	Assert 
	should:[miniMiUnq iniciarSesionConNombreDeUsuario: 'root' yConContrasenia: contraseniaIncorrecta ]
	signal: Error
	withDescription: miniMiUnq mensajeDeErrorCuandoLaContraseniaEsIncorrecta.! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:47:54'!
test005_validarQueElNombreDeUsuarioNoEsteEnUsoAlRegistrarUnaCuenta
	
	| miniMiUnq usuarioRoot | 
	
	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .

	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot. 
	
	miniMiUnq registrarAlUsuario: unaCuentaComun.
		
	Assert 
	should:[miniMiUnq registrarAlUsuario: unaCuentaComun.]
	signal: Error
	withDescription: miniMiUnq mensajeDeErrorCuandoElNombreDeUsuarioYaEstaEnUso.! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:48:01'!
test006_validarQueElUsuarioEsteRegistradoAlBorrarEseUsuario
	
	| miniMiUnq usuarioRoot | 
	
	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .

	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot. 
		
	Assert 
	should:[miniMiUnq eliminarAlUsuario: unaCuentaComun.]
	signal: Error
	withDescription: miniMiUnq mensajeDeErrorCuandoLaCuentaNoEstaRegistrada .! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:02:14'!
test007_validarQueNoSePuedaEliminarUnaCuentaRoot
	
	| miniMiUnq usuarioRoot | 
	
	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .

	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot. 
		
	Assert 
	should:[miniMiUnq eliminarAlUsuario: usuarioRoot.]
	signal: Error
	withDescription: miniMiUnq mensajeDeErrorCuandoSeQuiereEliminarUnaCuentaRoot .! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:05:31'!
test008_validarQueNoSePuedaRegistrarMasDeUnaCuentaRoot
	
	| miniMiUnq usuarioRoot otroUsuarioRoot | 
	
	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .
	otroUsuarioRoot := Root conNombreDeUsuario: 'root2' yConContrasenia: 'root' .

	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot. 
		
	Assert 
	should:[miniMiUnq registrarAlUsuario: otroUsuarioRoot.]
	signal: Error
	withDescription: miniMiUnq mensajeDeErrorCuandoYaExisteUnUsuarioRoot .! !

!TestMiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:32:21'!
test009_validarQueElUsuarioAModificarEsteRegistrado
	
	| miniMiUnq usuarioRoot | 
	
	usuarioRoot := Root conNombreDeUsuario: 'root' yConContrasenia: 'root' .

	miniMiUnq := MiniMiUnq conUsuario: usuarioRoot. 
		
	Assert 
	should:[miniMiUnq modificarAlUsuario: unaCuentaComun conNombreDeUsuario: 'a' yConContrasenia: 'a'.]
	signal: Error
	withDescription: miniMiUnq mensajeDeErrorCuandoLaCuentaNoEstaRegistrada .! !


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

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/3/2024 15:24:13'!
test011_alIniciarSesionComienzaEnElDirectorioRaizQueContieneUnaCarpetaParaAlmacenarContenidosQueCompartenOtrosUsuarios
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	
	unUsuarioComun iniciarSesionEn: miniMiUnq.
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.
	Assert that: unUsuarioComun nombreDelDirectorioActual isEqualTo: 'Directorio Raiz'.
	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 20:30:29'!
test012_crearUnaCarpetaEnElDirectorioActual
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 2.
	Assert isTrue: (unUsuarioComun elDirectorioActualContieneA: 'primerCarpeta').
	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 19:07:40'!
test013_irAUnaCarpetaDelDirectorioActual
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
	unUsuarioComun irALaCarpeta: 'primerCarpeta' en: miniMiUnq .
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 0.

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 09:04:51'!
test014_validarQueLanzeUnErrorCuandoNoSeEncuentraLaCarpetaBuscada
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
	
	Assert
	should: [	unUsuarioComun irALaCarpeta: 'nombreIncorrecto' en: miniMiUnq.] 
	signal: Error 
	withDescription: unUsuarioComun directorioActual mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual.

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 19:16:32'!
test015_irAlAnteriorCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
	unUsuarioComun irALaCarpeta: 'primerCarpeta' en: miniMiUnq.
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
	
	unUsuarioComun irAlAnteriorCarpetaEn: miniMiUnq.
	unUsuarioComun irALaCarpeta: 'primerCarpeta' en: miniMiUnq.

	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 19:16:07'!
test016_validarQueNoHayUnAnteriorCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
	unUsuarioComun irALaCarpeta: 'primerCarpeta' en: miniMiUnq.
	
	unUsuarioComun irAlAnteriorCarpetaEn: miniMiUnq.
	
		Assert
		should: [unUsuarioComun irAlAnteriorCarpetaEn: miniMiUnq.] 
		signal: Error 
		withDescription: unUsuarioComun mensajeDeErrorCuandoNoHayUnaCarpetaPrevia .

	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 09:55:58'!
test017_editarNombreDeLaCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreModificada |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	nombreModificada:= 'carpetaModificado'.
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
	unUsuarioComun editarNombreDelContenido: 'primerCarpeta' como: nombreModificada en: miniMiUnq.
	
	Assert isTrue: (unUsuarioComun elDirectorioActualContieneA: nombreModificada).
	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:53:35'!
test018_borrarUnaCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreDeLaCarpeta |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeLaCarpeta := 'primerCarpeta'.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun eliminarElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq..
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.
	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:53:35'!
test019_validarQueLaCarpetaEsteVacioAlBorrarUnaCarpeta
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreDeLaCarpeta |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeLaCarpeta := 'primerCarpeta'.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun irAlAnteriorCarpetaEn: miniMiUnq.
	
		Assert
		should: [	unUsuarioComun eliminarElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.] 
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

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 10:16:47'!
test021_validarQueNoSeRepitaNombreDeLosContenidosEnUnMismoDirectorio
	
	| contrasenia nombreDeUsuario  unUsuarioComun |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.
		
		Assert
		should: [	unUsuarioComun crearUnaCarpetaConNombre: 'primerCarpeta' en: miniMiUnq.] 
		signal: Error 
		withDescription: unUsuarioComun directorioActual mensajeDeErrorCuandoSeRepiteNombreDeLosContenidos .


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:13:55'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 2.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:13:55'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq. 
	
	Assert
		should: [	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.] 
		signal: Error 
		withDescription: unUsuarioComun directorioActual mensajeDeErrorCuandoSeRepiteNombreDeLosContenidos .


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:13:55'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq. 
	
	nombreDelArchivoModificado := 'archivoModificado'.
	unUsuarioComun editarNombreDelContenido: nombreDelArchivoDeTexto como: nombreDelArchivoModificado en: miniMiUnq.
	
	Assert isTrue: (unUsuarioComun elDirectorioActualContieneA: nombreDelArchivoModificado).


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:13:56'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq. 

	unUsuarioComun editarElTextoDe: nombreDelArchivoDeTexto como: 'aaaa' en: miniMiUnq.
	
	Assert that: (unUsuarioComun visualizarElTextoDelArchivoDeTextoLlamado: nombreDelArchivoDeTexto en: miniMiUnq) isEqualTo: 'aaaa'.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:53:35'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq. 

	unUsuarioComun eliminarElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	Assert that: unUsuarioComun cantidadDeContenidoEnElDirectorioActual isEqualTo: 1.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:53:35'!
test027_validarQueEsteElContenidoAEliminarEnElDirectorioActual
	
	| contrasenia nombreDeUsuario  unUsuarioComun nombreDeLaCarpeta |
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.
	nombreDeLaCarpeta := 'primerCarpeta'.
		
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.		
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
		Assert
		should: [	unUsuarioComun eliminarElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.] 
		signal: Error 
		withDescription: (unUsuarioComun directorioActual) mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual.

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 08:31:02'!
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
		should: [	unUsuarioComun editarElTextoDe: nombreDelArchivoDeTexto como: 'aaaa' en: miniMiUnq.] 
		signal: Error 
		withDescription: (unUsuarioComun directorioActual) mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual.


	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:45:27'!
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	Assert isTrue: (unUsuarioComun2do elDirectorioActualContieneA: nombreDelArchivoDeTexto). 
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:20:40'!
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.

	Assert isTrue: (unUsuarioComun2do tienePrivilegioDe: privilegioDeLectura paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq).
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:20:40'!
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	unUsuarioComun otorgarPermisoDe: privilegioDeEscritura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	Assert isTrue: (unUsuarioComun2do tienePrivilegioDe: privilegioDeEscritura paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq).
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:20:40'!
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	unUsuarioComun otorgarPermisoDe: privilegioDeBorrado alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	Assert isTrue: (unUsuarioComun2do tienePrivilegioDe: privilegioDeBorrado paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq).
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 22:14:35'!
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
	
	unUsuarioComun irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 22:14:00'!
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do contenidosDelDirectorioActual] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 22:15:36'!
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
	
 	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do cantidadDeContenidoEnElDirectorioActual] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:13:55'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq .
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	Assert
		should: [unUsuarioComun2do visualizarElTextoDelArchivoDeTextoLlamado: nombreDelArchivoDeTexto en: miniMiUnq .] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
	
	
	

	

	


	


	

! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 22:19:14'!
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
	
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.

	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do crearUnArchivoDeTextoConNombre: nombreDeLaCarpeta en: miniMiUnq] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 22:19:58'!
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do crearUnaCarpetaConNombre:  nombreDeLaCarpeta en: miniMiUnq] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 22:21:38'!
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .		
	
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	Assert
		should: [	unUsuarioComun2do editarNombreDelContenido: nombreDeLaCarpeta como: 'a' en: miniMiUnq ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:29:54'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq .
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	Assert
		should: [unUsuarioComun2do editarElTextoDe: nombreDelArchivoDeTexto como: 'txt' en: miniMiUnq ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:55:45'!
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
	
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq .
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	
	Assert
		should: [unUsuarioComun2do eliminarElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq ] 
		signal: Error 
		withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 07:07:17'!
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
	
	Assert isTrue: (miniMiUnq estaLogueado: unUsuarioComun) not.
		
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:02:37'!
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	
	archivoDeTextoAFiltrar := unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
		
	archivosFiltradosPorTexto := unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: contenidoDeTexto.
		
	Assert isTrue: ((archivosFiltradosPorTexto)includes: (archivoDeTextoAFiltrar )).
	Assert that:(archivosFiltradosPorTexto) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/3/2024 15:21:11'!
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	
	archivosFiltradosPorFecha:=unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualConLaFechaDeCreacionEn: FixedGregorianDate today.
	
	
	Assert isTrue: ((archivosFiltradosPorFecha) includes: (archivoDeTextoAFiltrar)).
	Assert that:(archivosFiltradosPorFecha) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/3/2024 15:21:24'!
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	
	archivosFiltradosQuePertenecenAUnUsuarioEspecifico:= unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegio: privilegioDeLectura en: miniMiUnq .
	
	
	Assert isTrue: ((archivosFiltradosQuePertenecenAUnUsuarioEspecifico) includes: (archivoDeTextoAFiltrar)).
	Assert that:(archivosFiltradosQuePertenecenAUnUsuarioEspecifico) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/3/2024 15:21:34'!
test046_filtrarArchivosDeTextoPorElContenidoDelTextoYLaFechaDeCreacionYPorElUsuarioAlQuePertenece
	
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	
	archivosFiltradosQuePertenecenAUnUsuarioEspecifico:= unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegioDe: privilegioDeLectura queIncluyaElTexto: contenidoDeTexto conFechaDeCreacionEn: unaFecha en: miniMiUnq  .
	
	
	Assert isTrue: ((archivosFiltradosQuePertenecenAUnUsuarioEspecifico) includes: (archivoDeTextoAFiltrar)).
	Assert that:(archivosFiltradosQuePertenecenAUnUsuarioEspecifico) size  isEqualTo: 1.
	
	
		
		! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:01:59'!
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: contenidoDeTexto]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/3/2024 15:21:11'!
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualConLaFechaDeCreacionEn: contenidoDeTexto]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/3/2024 15:26:09'!
test049_validarQueNoPuedaFiltrarArchivosDeTextoQuePertenezcaAUnUsuarioSiNoTienePermisoDeLectura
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario conPrivilegio: privilegioDeLectura en: miniMiUnq ]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/3/2024 15:21:34'!
test050_validarQueNoPuedaFiltrarArchivosDeTextoPorElContenidoDelTextoYLaFechaDeCreacionYPorElUsuarioAlQuePerteneceUnUsuarioQueNoTienePermisoDeLectura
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegioDe: privilegioDeLectura queIncluyaElTexto: contenidoDeTexto conFechaDeCreacionEn:  unaFecha en: miniMiUnq ]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:01:57'!
test051_filtrarArchivoDeTextoPorFechaDeCreacionYContenidoDeTexto
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun  contenidoDeTexto nombreDelArchivoDeTexto archivosFiltradosPorTexto archivoDeTextoAFiltrar unaFecha |
	
	unaFecha:= FixedGregorianDate today.
	nombreDeLaCarpeta := 'carpeta'.
	nombreDelArchivoDeTexto := 'txt'.
	contenidoDeTexto := 'aaa'.
	nombreDeUsuario := 'lauti'.
	contrasenia := '123'.
	unUsuarioComun := Comun conNombreDeUsuario: nombreDeUsuario yConContrasenia: contrasenia.	
	miniMiUnq iniciarSesionConNombreDeUsuario: nombreDeUsuarioRoot yConContrasenia: contraseniaRoot.		
	usuarioRoot darDeAltaA: unUsuarioComun en: miniMiUnq.
	
	unUsuarioComun iniciarSesionEn: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	
	archivoDeTextoAFiltrar := unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
		
	archivosFiltradosPorTexto := unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: contenidoDeTexto conFechaDeCreacionEn: unaFecha.
		
	Assert isTrue: ((archivosFiltradosPorTexto)includes: (archivoDeTextoAFiltrar )).
	Assert that:(archivosFiltradosPorTexto) size  isEqualTo: 1.
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:04:27'!
test052_filtrarArchivoDeTextoPorFechaDeCreacionYQuePertenezcaAUnUsuarioEspecifico
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun  contenidoDeTexto nombreDelArchivoDeTexto archivoDeTextoAFiltrar archivosFiltradosQuePertenecenAUnUsuarioEspecifico unUsuarioComun2 contrasenia2 nombreDeUsuario2 privilegioDeLectura unaFecha |
	
	unaFecha:= FixedGregorianDate today.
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	archivoDeTextoAFiltrar:=unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	
	archivosFiltradosQuePertenecenAUnUsuarioEspecifico:= unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegio: privilegioDeLectura yConFechaDeCreacion: unaFecha en: miniMiUnq .
	
	
	Assert isTrue: ((archivosFiltradosQuePertenecenAUnUsuarioEspecifico) includes: (archivoDeTextoAFiltrar)).
	Assert that:(archivosFiltradosQuePertenecenAUnUsuarioEspecifico) size  isEqualTo: 1.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:21:19'!
test053_filtrarArchivoDeTextoContenidoDelTextoYQuePertenezcaAUnUsuarioEspecifico
	
	| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun  contenidoDeTexto nombreDelArchivoDeTexto archivosFiltradosPorTexto archivoDeTextoAFiltrar contrasenia2 nombreDeUsuario2 privilegioDeLectura unUsuarioComun2 |
	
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
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun compartirElContenidoLlamado: nombreDelArchivoDeTexto alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq.
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDelArchivoDeTexto en: miniMiUnq.
	
	
	archivoDeTextoAFiltrar := unUsuarioComun contenidoLlamado: nombreDelArchivoDeTexto .
		
	archivosFiltradosPorTexto := unUsuarioComun filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: contenidoDeTexto yQuePertenezcaAlUsuario: nombreDeUsuario2 conElPrivilegio: privilegioDeLectura en: miniMiUnq.
		
	Assert isTrue: ((archivosFiltradosPorTexto)includes: (archivoDeTextoAFiltrar )).
	Assert that:(archivosFiltradosPorTexto) size  isEqualTo: 1.
	
	
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:32:59'!
test054_validarQueNoPuedeFiltrarArchivosDeTextoPorFechaDeCreacionYContenidoDeTextoSinPermisoDeLectura
| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura contenidoDeTexto nombreDelArchivoDeTexto unaFecha |
	
	unaFecha:= FixedGregorianDate today.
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: contenidoDeTexto conFechaDeCreacionEn: unaFecha]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:32:36'!
test055_validarQueNoPuedeFiltrarArchivosDeTextoPorFechaDeCreacionYQuePertenezcaAUnUsuarioEspecificoSinPermisoDeLectura
| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura contenidoDeTexto nombreDelArchivoDeTexto unaFecha |
	
	unaFecha:= FixedGregorianDate today.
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: nombreDeUsuario2 conPrivilegio: privilegioDeLectura yConFechaDeCreacion: unaFecha en: miniMiUnq]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
		
	! !

!TestUsuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:32:44'!
test056_validarQueNoPuedeFiltrarArchivosDeTextoPorContenidoDelTextoYQuePertenezcaAUnUsuarioEspecificoSinPermisoDeLectura
| nombreDeLaCarpeta contrasenia nombreDeUsuario unUsuarioComun contrasenia2 nombreDeUsuario2 unUsuarioComun2do privilegioDeLectura contenidoDeTexto nombreDelArchivoDeTexto |
	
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
	
	unUsuarioComun crearUnaCarpetaConNombre: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: miniMiUnq.
	unUsuarioComun  editarElTextoDe: nombreDelArchivoDeTexto como: contenidoDeTexto en: miniMiUnq .
	unUsuarioComun otorgarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	unUsuarioComun compartirElContenidoLlamado: nombreDeLaCarpeta alUsuarioLlamado: nombreDeUsuario2 en: miniMiUnq .
		
	unUsuarioComun2do irALaCarpeta: 'Compartidos' en: miniMiUnq.
	unUsuarioComun2do irALaCarpeta: nombreDeLaCarpeta en: miniMiUnq.
	
	unUsuarioComun quitarPermisoDe: privilegioDeLectura alUsuarioLlamado: nombreDeUsuario2 paraElContenidoLlamado: nombreDeLaCarpeta en: miniMiUnq.
	
	Assert should: [unUsuarioComun2do filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: contenidoDeTexto yQuePertenezcaAlUsuario: nombreDeUsuario2 conElPrivilegio: privilegioDeLectura en: miniMiUnq]
	signal: Error
	withDescription: unUsuarioComun2do mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea.
	
		
	! !


!classDefinition: #Buscador category: #'Mini-MiUNQ'!
Object subclass: #Buscador
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Buscador methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:17:47'!
archivosDeTexto: archivosDeTexto queContengaElTexto: unTexto 
	
	^archivosDeTexto select:[: unArchivo | unArchivo contieneElTexto: unTexto].! !

!Buscador methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:35:43'!
archivosDeTexto: archivosDeTexto quePertenezcaAlUsuario: unUsuario queTengaPrivilegioDe: unPrivilegio 
	
	^archivosDeTexto select:[:unArchivo | unArchivo tienePrivilegioDe: unPrivilegio ElUsuario: unUsuario].! !

!Buscador methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:25:20'!
archivosDeTexto: archivosDeTexto queSeCreoEn: unaFecha 
	
	^ archivosDeTexto select:[: unArchivo | unArchivo seCreoEn: unaFecha]! !


!classDefinition: #Contenido category: #'Mini-MiUNQ'!
Object subclass: #Contenido
	instanceVariableNames: 'nombreDelContenido privilegioDeLectura privilegioDeEscritura privilegioDeBorrado fechaDeCreacion'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 21:11:02'!
esArchivoDeTexto
	self subclassResponsibility .! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 22:06:37'!
esDirectorio
	self subclassResponsibility .! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'lm 7/1/2024 20:27:53'!
fechaDeCreacion
	
	^fechaDeCreacion! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:24:02'!
initialize
	
	privilegioDeLectura := Lectura new.
	privilegioDeBorrado := Borrado new.
	privilegioDeEscritura := Escritura new.
	fechaDeCreacion := FixedGregorianDate today.
! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:09:16'!
initializeConNombre: nombreParaElDirectorio delUsuario: unUsuario 
	
	nombreDelContenido := nombreParaElDirectorio.
	self registrarComoUsuarioConPrivilegioDeBorradoAlUsuario: unUsuario. 
	self registrarComoUsuarioConPrivilegioDeEscrituraAlUsuario: unUsuario. 
	self registrarComoUsuarioConPrivilegioDeLecturaAlUsuario: unUsuario. ! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 20:40:33'!
modificarNombreComo: nombreNuevoParaElContenido
	
	nombreDelContenido := nombreNuevoParaElContenido .! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 20:40:24'!
nombreDelContenido
	
	^nombreDelContenido ! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:26:15'!
quitarPrivilegioDe: unPrivilegio alUsuario: usuarioAQuitarElPermiso 
	
	unPrivilegio quitarPrivilegioAlUsuario: usuarioAQuitarElPermiso paraElContenido: self.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'lm 7/1/2024 21:43:58'!
quitarPrivilegioDeBorradoAlUsuario: usuarioAQuitarElPermiso 
	
	privilegioDeBorrado quitarDeUsuariosConPrivilegioA: usuarioAQuitarElPermiso .! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'lm 7/1/2024 21:43:48'!
quitarPrivilegioDeEscrituraAlUsuario: usuarioAQuitarElPermiso 
	
	privilegioDeEscritura quitarDeUsuariosConPrivilegioA: usuarioAQuitarElPermiso .! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:32:20'!
quitarPrivilegioDeLecturaAlUsuario: usuarioAQuitarElPermiso 
	
	privilegioDeLectura quitarDeUsuariosConPrivilegioA: usuarioAQuitarElPermiso .! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:18:04'!
registrarComoUsuarioConPrivilegioDe: unPrivilegio alUsuario: usuarioACompartirElContenido 
	
	unPrivilegio otorgarPrivilegioAlUsuario: usuarioACompartirElContenido paraElContenido: self.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:19:39'!
registrarComoUsuarioConPrivilegioDeBorradoAlUsuario: usuarioACompartirElContenido 
	
	privilegioDeBorrado agregarComoUsuariosConPrivilegioA: usuarioACompartirElContenido.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:20:36'!
registrarComoUsuarioConPrivilegioDeEscrituraAlUsuario: usuarioACompartirElContenido 
	
	privilegioDeEscritura agregarComoUsuariosConPrivilegioA: usuarioACompartirElContenido.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:20:49'!
registrarComoUsuarioConPrivilegioDeLecturaAlUsuario: usuarioACompartirElContenido 
	
	privilegioDeLectura agregarComoUsuariosConPrivilegioA: usuarioACompartirElContenido.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:27:56'!
tienePrivilegioDe: unPrivilegio ElUsuario: unUsuario 
	
	^unPrivilegio tienePrivilegioElUsuario: unUsuario paraElContenido: self.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 15:55:28'!
tienePrivilegioDeBorradoElUsuario: unUsuario
	
	^privilegioDeBorrado esUsuarioConPrivilegio: unUsuario.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 15:55:53'!
tienePrivilegioDeEscrituraElUsuario: unUsuario
	
	^privilegioDeEscritura esUsuarioConPrivilegio: unUsuario.! !

!Contenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 15:54:18'!
tienePrivilegioDeLecturaElUsuario: unUsuario
	
	^privilegioDeLectura esUsuarioConPrivilegio: unUsuario.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Contenido class' category: #'Mini-MiUNQ'!
Contenido class
	instanceVariableNames: ''!

!Contenido class methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:05:09'!
conNombre: nombreParaElDirectorio delUsuario: unUsuario 

	^self new initializeConNombre: nombreParaElDirectorio delUsuario: unUsuario ! !


!classDefinition: #ArchivoDeTexto category: #'Mini-MiUNQ'!
Contenido subclass: #ArchivoDeTexto
	instanceVariableNames: 'contenidoDeTexto'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!ArchivoDeTexto methodsFor: 'initialization' stamp: 'Alan 6/28/2024 18:07:45'!
initialize
	super initialize .
	contenidoDeTexto := ''.
! !


!ArchivoDeTexto methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:17:36'!
contieneElTexto: unTexto
	
	^self texto includesSubString: unTexto.! !

!ArchivoDeTexto methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 21:13:04'!
editarTextoComo: unTexto 
	contenidoDeTexto := unTexto .! !

!ArchivoDeTexto methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 21:10:42'!
esArchivoDeTexto
	^true.! !

!ArchivoDeTexto methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 22:06:47'!
esDirectorio
	^false.! !

!ArchivoDeTexto methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:25:11'!
seCreoEn: unaFecha
	
	^fechaDeCreacion = unaFecha.! !

!ArchivoDeTexto methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 18:37:44'!
texto
	^contenidoDeTexto .! !


!classDefinition: #Directorio category: #'Mini-MiUNQ'!
Contenido subclass: #Directorio
	instanceVariableNames: 'contenidos'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 10:13:01'!
agregarElContenido: unContenido 
	
	self validarQueNoSeRepitaNombresDeLosContenidosEnUnMismoDirectorio: unContenido nombreDelContenido.
	contenidos add: unContenido.! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:35:37'!
archivoDeTextoConNombre: unNombreDeArchivo 
	
	| todosLosArchivosDelDirectorio |
	todosLosArchivosDelDirectorio := self todosLosArchivosDeTexto .
	^self contenidoConNombre: unNombreDeArchivo enLosContenidos: todosLosArchivosDelDirectorio.! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 08:28:25'!
cantidadDeContenidos
	^ contenidos size.! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 16:44:31'!
carpetaConNombre: unNombreDeLaCarpeta 
	
	| todasLasCarpetasDelDirectorio |
	todasLasCarpetasDelDirectorio := self todosLosDirectorios.
	^self contenidoConNombre: unNombreDeLaCarpeta enLosContenidos: todasLasCarpetasDelDirectorio.! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 16:46:10'!
contenidoConNombre: unNombreDeContenido

	^self contenidoConNombre: unNombreDeContenido enLosContenidos: contenidos .	
! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 16:10:29'!
contenidoConNombre: unNombreDelContenido enLosContenidos: unaColeccionDeContenido
	
	^unaColeccionDeContenido detect:[: unContenido | (unContenido nombreDelContenido) = unNombreDelContenido] ifNone: [self error: self mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual].! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 14:00:36'!
contenidos
	
	^contenidos .! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 09:50:36'!
elDirectorioContieneAlContenidoLlamado: nombreDeUnContenido 
	
	^self todosLosNombresDeLosContenidosDelDirectorio includes: nombreDeUnContenido .! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 09:15:09'!
eliminarElContenido: unContenido 
	
	contenidos remove: unContenido .! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 21:11:08'!
esArchivoDeTexto
	^false.! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 22:06:54'!
esDirectorio
	^true.! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:49:16'!
hayContenido
	^contenidos notEmpty.! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:23:29'!
initialize
	
	super initialize.
	contenidos := Bag new.
! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 08:31:02'!
mensajeDeErrorCuandoNoSeEncontroElContenidoBuscadoEnElDirectorioActual

	^ 'No se encontro el contenido buscado en el directorio actual'! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 10:14:20'!
mensajeDeErrorCuandoSeRepiteNombreDeLosContenidos

	^ 'Ya existe un contenido con ese nombre'! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 16:01:55'!
todosLosArchivosDeTexto
	
	^contenidos select: [: unContenido | unContenido esArchivoDeTexto].! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 16:09:07'!
todosLosDirectorios
	
	^ contenidos select: [: unContenido | unContenido esDirectorio].! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 17:54:59'!
todosLosNombresDeLosContenidosDelDirectorio
	
	^ contenidos collect:[: unContenido | unContenido nombreDelContenido].! !

!Directorio methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 10:13:49'!
validarQueNoSeRepitaNombresDeLosContenidosEnUnMismoDirectorio: unNombreDelContenido

	^ (contenidos anySatisfy: [: unContenido | unContenido nombreDelContenido = unNombreDelContenido]) ifTrue: [self error: self mensajeDeErrorCuandoSeRepiteNombreDeLosContenidos]! !


!Directorio methodsFor: 'initialization' stamp: 'Alan 6/27/2024 20:18:21'!
initializeConNombre: nombreParaElDirectorio delUsuario: unUsuario 

	nombreDelContenido := nombreParaElDirectorio.
	self registrarComoUsuarioConPrivilegioDeBorradoAlUsuario: unUsuario. 
	self registrarComoUsuarioConPrivilegioDeEscrituraAlUsuario: unUsuario. 
	self registrarComoUsuarioConPrivilegioDeLecturaAlUsuario: unUsuario. ! !


!classDefinition: #MiniMiUnq category: #'Mini-MiUNQ'!
Object subclass: #MiniMiUnq
	instanceVariableNames: 'usuarios usuariosLogueados'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 10:35:45'!
cantidadDeUsuarios
	^ usuarios size.! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 07:07:04'!
cerrarSesionDelUsuario: unUsuario 
	
	usuariosLogueados remove: unUsuario.! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:00:27'!
eliminarAlUsuario: unaCuentaDeUsuario 
	self validarQueLaCuentaEstaRegistrada: unaCuentaDeUsuario.
	self validarQueLaCuentaAEliminarNoSeaRoot: unaCuentaDeUsuario.
	usuarios remove: unaCuentaDeUsuario.! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 09:52:49'!
estaLogueado: unUsuario 
	
	^usuariosLogueados includes: unUsuario .! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 14:22:07'!
estaRegistradoElNombreDeUsuario: nombreDeUsuario 
	^self todosLosNombresDeUsuarios includes: nombreDeUsuario! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 10:35:45'!
estaRegistradoLaCuenta: unaCuentaDeUsuario

	^ usuarios includes: unaCuentaDeUsuario! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 07:02:17'!
iniciarSesionConNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia 
	| cuentaDeUsuarioAIniciarLaSesion |
	self validarQueElNombreDeUsuarioSeaCorrecta: unNombreDeUsuario.
	cuentaDeUsuarioAIniciarLaSesion := (self usuarioConNombreDeUsuario: unNombreDeUsuario).
	self validarQueLaContraseniaDelUsuario: cuentaDeUsuarioAIniciarLaSesion es: unaContrasenia.
	self registrarAlUsuarioQueInicioSesion: cuentaDeUsuarioAIniciarLaSesion.! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 10:35:46'!
initialize
	
	usuarios := Set new.
	usuariosLogueados := Set new.


	! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 5/30/2024 20:54:20'!
laContraseniaDelUsuario: cuentaDeUsuarioAIniciarLaSesion esIgualA: unaContrasenia

	^ cuentaDeUsuarioAIniciarLaSesion contrasenia = unaContrasenia! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 14:13:37'!
mensajeDeErrorCuandoElNombreDeUsuarioEsIncorrecta

	^ 'El nombre de usuario es incorrecto'! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 5/30/2024 17:13:29'!
mensajeDeErrorCuandoElNombreDeUsuarioYaEstaEnUso

	^ 'El nombre de usuario ya esta en uso'! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 5/30/2024 19:22:08'!
mensajeDeErrorCuandoLaContraseniaEsIncorrecta

	^ 'La contrasenia ingresada es incorrecta'! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 14:26:17'!
mensajeDeErrorCuandoLaCuentaNoEstaRegistrada

	^ 'La cuenta no existe'! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:02:01'!
mensajeDeErrorCuandoSeQuiereEliminarUnaCuentaRoot

	^ 'No se puede eliminar al usuario root'! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:33:17'!
modificarAlUsuario: unaCuentaDeUsuario conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia 
	self validarQueLaCuentaEstaRegistrada: unaCuentaDeUsuario .
	unaCuentaDeUsuario initializeConNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia.! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 07:02:17'!
registrarAlUsuarioQueInicioSesion: cuentaDeUsuarioAIniciarLaSesion

	^ usuariosLogueados add: cuentaDeUsuarioAIniciarLaSesion! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 10:35:46'!
todosLosNombresDeUsuarios

	^ usuarios collect:[: unaCuentaDeUsuario | unaCuentaDeUsuario nombreDeUsuario]! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 19:50:13'!
usuarioConNombreDeUsuario: unNombreDeUsuario

	^ usuarios detect: [: unaCuentaDeUsuario | unaCuentaDeUsuario nombreDeUsuario = unNombreDeUsuario] ifNone:[self error:(self mensajeDeErrorCuandoElNombreDeUsuarioEsIncorrecta)].! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 14:22:07'!
validarQueElNombreDeUsuarioNoEsteEnUso: nombreDeUsuario

	^ (self estaRegistradoElNombreDeUsuario: (nombreDeUsuario)) ifTrue: [self error: self mensajeDeErrorCuandoElNombreDeUsuarioYaEstaEnUso]! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 14:22:07'!
validarQueElNombreDeUsuarioSeaCorrecta: unNombreDeUsuario

	^ (self estaRegistradoElNombreDeUsuario: unNombreDeUsuario) ifFalse:[self error: self mensajeDeErrorCuandoElNombreDeUsuarioEsIncorrecta]! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 5/30/2024 20:53:42'!
validarQueLaContraseniaDelUsuario: cuentaDeUsuarioAIniciarLaSesion es: unaContrasenia

	^ (self laContraseniaDelUsuario: cuentaDeUsuarioAIniciarLaSesion esIgualA: unaContrasenia) ifFalse:[self error: self mensajeDeErrorCuandoLaContraseniaEsIncorrecta]! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:02:01'!
validarQueLaCuentaAEliminarNoSeaRoot: unaCuentaDeUsuario

	^ unaCuentaDeUsuario esRoot ifTrue:[ self error: self mensajeDeErrorCuandoSeQuiereEliminarUnaCuentaRoot]! !

!MiniMiUnq methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 14:26:43'!
validarQueLaCuentaEstaRegistrada: unaCuentaDeUsuario

	^ (self estaRegistradoLaCuenta: unaCuentaDeUsuario) ifFalse: [self error: self mensajeDeErrorCuandoLaCuentaNoEstaRegistrada]! !


!MiniMiUnq methodsFor: 'initialization' stamp: 'Alan 6/10/2024 11:42:32'!
existeAlgunUsuarioRoot

	^ usuarios anySatisfy: [:unUsuario | unUsuario esRoot].! !

!MiniMiUnq methodsFor: 'initialization' stamp: 'Alan 6/10/2024 10:48:38'!
initializeConUsuarioRoot: usuarioRoot 

	self registrarAlUsuario: usuarioRoot.! !

!MiniMiUnq methodsFor: 'initialization' stamp: 'Alan 6/10/2024 11:31:56'!
mensajeDeErrorCuandoYaExisteUnUsuarioRoot

	^ 'Solo puede haber un usuario root'! !

!MiniMiUnq methodsFor: 'initialization' stamp: 'Alan 6/10/2024 12:56:33'!
registrarAlUsuario: unaCuentaDeUsuario
	self validarQueElNombreDeUsuarioNoEsteEnUso: unaCuentaDeUsuario nombreDeUsuario .
	self validarQueNoSeRegistreMasDeUnRoot: unaCuentaDeUsuario.
	usuarios add: unaCuentaDeUsuario.! !

!MiniMiUnq methodsFor: 'initialization' stamp: 'Alan 6/10/2024 12:56:33'!
validarQueNoSeRegistreMasDeUnRoot: unaCuentaDeUsuario

	^ ((unaCuentaDeUsuario esRoot) and:(self existeAlgunUsuarioRoot)) ifTrue:[self error: self mensajeDeErrorCuandoYaExisteUnUsuarioRoot]! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'MiniMiUnq class' category: #'Mini-MiUNQ'!
MiniMiUnq class
	instanceVariableNames: ''!

!MiniMiUnq class methodsFor: 'instance creation' stamp: 'Alan 6/6/2024 16:01:43'!
conUsuario: usuarioRoot 

	^self new initializeConUsuarioRoot: usuarioRoot.! !


!classDefinition: #PrivilegioDelContenido category: #'Mini-MiUNQ'!
Object subclass: #PrivilegioDelContenido
	instanceVariableNames: 'usuariosConPrivilegio'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!PrivilegioDelContenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 15:29:51'!
agregarComoUsuariosConPrivilegioA: usuarioAOtorgarElPrivilegio
	
	usuariosConPrivilegio add: usuarioAOtorgarElPrivilegio.! !

!PrivilegioDelContenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 15:54:52'!
esUsuarioConPrivilegio: unUsuario
	
	^usuariosConPrivilegio includes: unUsuario.! !

!PrivilegioDelContenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 15:04:46'!
initialize
	
	usuariosConPrivilegio := Set new.! !

!PrivilegioDelContenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 15:07:10'!
otorgarPrivilegioAlUsuario: usuarioACompartirElContenido paraElContenido:  unContenido
	
	self subclassResponsibility.! !

!PrivilegioDelContenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:33:13'!
quitarDeUsuariosConPrivilegioA: usuarioAQuitarElPermiso 
	
	usuariosConPrivilegio remove: usuarioAQuitarElPermiso .! !

!PrivilegioDelContenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:27:08'!
quitarPrivilegioAlUsuario: usuarioAQuitarElPermiso paraElContenido: unContenido 
	
	self subclassResponsibility .! !

!PrivilegioDelContenido methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:29:05'!
tienePrivilegioElUsuario: unUsuario paraElContenido: anArchivoDeTexto 
	
	self subclassResponsibility.! !


!classDefinition: #Borrado category: #'Mini-MiUNQ'!
PrivilegioDelContenido subclass: #Borrado
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Borrado methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:19:39'!
otorgarPrivilegioAlUsuario: usuarioACompartirElContenido paraElContenido: unContenido 
	
	unContenido registrarComoUsuarioConPrivilegioDeBorradoAlUsuario: usuarioACompartirElContenido.! !

!Borrado methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:28:09'!
quitarPrivilegioAlUsuario: usuarioAQuitarElPermiso paraElContenido: unContenido 
	
	unContenido quitarPrivilegioDeBorradoAlUsuario: usuarioAQuitarElPermiso.! !

!Borrado methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:30:21'!
tienePrivilegioElUsuario: unUsuario paraElContenido: unContenido 	
	
	^unContenido tienePrivilegioDeBorradoElUsuario: unUsuario.! !


!classDefinition: #Escritura category: #'Mini-MiUNQ'!
PrivilegioDelContenido subclass: #Escritura
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Escritura methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:20:36'!
otorgarPrivilegioAlUsuario: usuarioACompartirElContenido paraElContenido: unContenido 
	
	unContenido registrarComoUsuarioConPrivilegioDeEscrituraAlUsuario: usuarioACompartirElContenido.! !

!Escritura methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:28:30'!
quitarPrivilegioAlUsuario: usuarioAQuitarElPermiso paraElContenido: unContenido 
	
	unContenido quitarPrivilegioDeEscrituraAlUsuario: usuarioAQuitarElPermiso.! !

!Escritura methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:30:50'!
tienePrivilegioElUsuario: unUsuario paraElContenido: unContenido 	
	
	^unContenido tienePrivilegioDeEscrituraElUsuario: unUsuario.! !


!classDefinition: #Lectura category: #'Mini-MiUNQ'!
PrivilegioDelContenido subclass: #Lectura
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Lectura methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:20:49'!
otorgarPrivilegioAlUsuario: usuarioACompartirElContenido paraElContenido: unContenido 
	
	unContenido registrarComoUsuarioConPrivilegioDeLecturaAlUsuario: usuarioACompartirElContenido.! !

!Lectura methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:28:46'!
quitarPrivilegioAlUsuario: usuarioAQuitarElPermiso paraElContenido: unContenido 
	
	unContenido quitarPrivilegioDeLecturaAlUsuario: usuarioAQuitarElPermiso.! !

!Lectura methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:31:04'!
tienePrivilegioElUsuario: unUsuario paraElContenido: unContenido 	
	
	^unContenido tienePrivilegioDeLecturaElUsuario: unUsuario.! !


!classDefinition: #Usuario category: #'Mini-MiUNQ'!
Object subclass: #Usuario
	instanceVariableNames: 'nombreDeUsuario contrasenia directorioActual carpetasAnteriores directorioRaiz'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Usuario methodsFor: 'initialization' stamp: 'Alan 6/10/2024 11:38:30'!
initializeConNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia 
	nombreDeUsuario := unNombreDeUsuario.
	contrasenia := unaContrasenia.! !


!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 23:14:22'!
agregarContenidoCompartido: contenidoACompartir 
	
	| directorioDondeCompartenLosContenidos |
	directorioDondeCompartenLosContenidos := directorioRaiz carpetaConNombre: 'Compartidos'.
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioDondeCompartenLosContenidos.
	directorioDondeCompartenLosContenidos agregarElContenido: contenidoACompartir.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:07:28'!
cantidadDeContenidoEnElDirectorioActual
	self validarSiElUsuarioTienePrivilegioDe: (Lectura new) paraElContenido: directorioActual.
	^directorioActual cantidadDeContenidos.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 07:04:30'!
cerrarSesionEn: unSistema 
	self validarQueElUsuarioEsteLogueadoEn: unSistema .
	unSistema cerrarSesionDelUsuario: self.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:36:19'!
compartirElContenidoLlamado: unNombreDelContenido alUsuarioLlamado: unNombreDeUsuario en: unSistema 
	
	| contenidoACompartir usuarioACompartir |
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	contenidoACompartir := directorioActual contenidoConNombre: unNombreDelContenido.
	usuarioACompartir := unSistema usuarioConNombreDeUsuario: unNombreDeUsuario.
	usuarioACompartir agregarContenidoCompartido: contenidoACompartir.
	! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 23:18:43'!
contenidoLlamado: unNombreDeContenido
	
	| contenidoBuscado |
	
	contenidoBuscado:= directorioActual contenidoConNombre: unNombreDeContenido.
	self validarSiElUsuarioTienePrivilegioDe: (Lectura new) paraElContenido: contenidoBuscado.
	^contenidoBuscado.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:07:52'!
contenidosDelDirectorioActual
	self validarSiElUsuarioTienePrivilegioDe: (Lectura new) paraElContenido: directorioActual.
	^ directorioActual contenidos! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 5/30/2024 16:28:44'!
contrasenia
	^contrasenia.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:10:06'!
crearUnArchivoDeTextoConNombre: nombreDelArchivoDeTexto en: unSistema 
	
	| unArchivoDeTexto |
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	self validarSiElUsuarioTienePrivilegioDe: (Escritura new) paraElContenido: directorioActual.
	unArchivoDeTexto := ArchivoDeTexto conNombre: nombreDelArchivoDeTexto delUsuario: self. 
	directorioActual agregarElContenido: unArchivoDeTexto.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:10:20'!
crearUnaCarpetaConNombre: unNombreParaLaCarpeta en: unSistema 
	
	| unaNuevaCarpeta |
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	self validarSiElUsuarioTienePrivilegioDe: (Escritura new) paraElContenido: directorioActual.
	unaNuevaCarpeta := Directorio conNombre: unNombreParaLaCarpeta delUsuario: self.
	directorioActual agregarElContenido: unaNuevaCarpeta.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:19:58'!
darDeAltaA: unaCuentaDeUsuario en: unSistema
	
	self subclassResponsibility .! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:22:15'!
darDeBajaA: unaCuentaDeUsuario en: unSistema 
	
	self subclassResponsibility ! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:08:11'!
directorioActual
	self validarSiElUsuarioTienePrivilegioDe: (Lectura new) paraElContenido: directorioActual.
	^directorioActual! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:33:53'!
editarElTextoDe: unNombreDeArchivoDeTexto como: unTexto en: unSistema 
	
	| archivoDeTextoBuscado |
	self validarQueElUsuarioEsteLogueadoEn: unSistema .
	archivoDeTextoBuscado := directorioActual archivoDeTextoConNombre: unNombreDeArchivoDeTexto.
	self validarSiElUsuarioTienePrivilegioDe: Escritura new paraElContenido: archivoDeTextoBuscado .
	archivoDeTextoBuscado editarTextoComo: unTexto.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:31:07'!
editarNombreDelContenido: nombreDeLContenidoAModificar como: nombreNuevoParaElContenido en: unSistema 
	| contenidoBuscada |
	self validarQueElUsuarioEsteLogueadoEn: unSistema .
	self validarQueNoSeRepitaNombresDeLosContenidosEnUnMismoDirectorio: nombreNuevoParaElContenido.
	contenidoBuscada := directorioActual contenidoConNombre: nombreDeLContenidoAModificar.
	self validarSiElUsuarioTienePrivilegioDe: (Escritura new) paraElContenido: contenidoBuscada.
	contenidoBuscada modificarNombreComo: nombreNuevoParaElContenido.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 09:50:05'!
elDirectorioActualContieneA: nombreDeUnContenido 
	^directorioActual elDirectorioContieneAlContenidoLlamado: nombreDeUnContenido .! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:54:54'!
eliminarElContenidoLlamado: unNombreDelContenido en: unSistema 
	
	| contenidoBuscado |
	self validarQueElUsuarioEsteLogueadoEn: unSistema .	
	contenidoBuscado := directorioActual contenidoConNombre: unNombreDelContenido.
	self validarSiElUsuarioTienePrivilegioDe: Borrado new paraElContenido: contenidoBuscado.
	self validarQueLaCarpetaEsteVacio: contenidoBuscado.
	directorioActual eliminarElContenido: contenidoBuscado.
	
! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:11:26'!
esAdministrador
	
	self subclassResponsibility .! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 19:42:07'!
esComun
	
	self subclassResponsibility ! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:11:59'!
esRoot
	
	self subclassResponsibility ! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/27/2024 16:32:43'!
esUnaCarpetaNoVacia: unaCarpeta

	^ (unaCarpeta esDirectorio) and: [unaCarpeta hayContenido]! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:21:03'!
filtrarArchivosDeTextoDelDirectorioActualConLaFechaDeCreacionEn: unaFecha
	
	| todosLosArchivosDeTextoDelDirectorioActual unBuscador |
	
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioActual .
	todosLosArchivosDeTextoDelDirectorioActual:= directorioActual todosLosArchivosDeTexto. 
	unBuscador := Buscador new.
	
	^unBuscador archivosDeTexto: todosLosArchivosDeTextoDelDirectorioActual queSeCreoEn: unaFecha.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:10:09'!
filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: unTexto
	
	| todosLosArchivosDeTextoDelDirectorioActual unBuscador |
	
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioActual.
	todosLosArchivosDeTextoDelDirectorioActual:= directorioActual todosLosArchivosDeTexto. 
	unBuscador := Buscador new.
	
	^unBuscador archivosDeTexto: todosLosArchivosDeTextoDelDirectorioActual queContengaElTexto: unTexto.
	! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 16:58:52'!
filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: unTexto conFechaDeCreacionEn: unaFecha 
	
	| archivosDeTextoAFiltrar unBuscador |
	
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioActual.
	archivosDeTextoAFiltrar := directorioActual todosLosArchivosDeTexto. 
	unBuscador := Buscador new.

	archivosDeTextoAFiltrar := unBuscador archivosDeTexto: archivosDeTextoAFiltrar queContengaElTexto: unTexto.
	archivosDeTextoAFiltrar:= unBuscador archivosDeTexto: archivosDeTextoAFiltrar queSeCreoEn: unaFecha.
	
	^archivosDeTextoAFiltrar.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:21:19'!
filtrarArchivosDeTextoDelDirectorioActualQueContengaElTexto: unTexto yQuePertenezcaAlUsuario: unNombreDeUsuario conElPrivilegio: unPrivilegio en: unSistema 
	
	| archivosDeTextoAFiltrar unUsuario unBuscador |
	
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioActual.
	archivosDeTextoAFiltrar := directorioActual todosLosArchivosDeTexto. 
	unUsuario := unSistema usuarioConNombreDeUsuario: unNombreDeUsuario.
	unBuscador := Buscador new.

	archivosDeTextoAFiltrar := unBuscador archivosDeTexto: archivosDeTextoAFiltrar queContengaElTexto: unTexto.
	archivosDeTextoAFiltrar:= unBuscador archivosDeTexto: archivosDeTextoAFiltrar quePertenezcaAlUsuario: unUsuario queTengaPrivilegioDe: unPrivilegio.
	
	^archivosDeTextoAFiltrar.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:29:03'!
filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: unNombreDeUsuario conPrivilegio: unPrivilegio en: unSistema 

	| todosLosArchivosDeTextoDelDirectorioActual unUsuario unBuscador |
	
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioActual.
	todosLosArchivosDeTextoDelDirectorioActual:= directorioActual todosLosArchivosDeTexto. 
	unUsuario := unSistema usuarioConNombreDeUsuario: unNombreDeUsuario.
	unBuscador := Buscador new.
	
	^unBuscador archivosDeTexto: todosLosArchivosDeTextoDelDirectorioActual quePertenezcaAlUsuario: unUsuario queTengaPrivilegioDe: unPrivilegio.
! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'lm 7/4/2024 17:08:47'!
filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: unNombreDeUsuario conPrivilegio: unPrivilegio yConFechaDeCreacion: unaFecha en: unSistema 
	
	| archivosDeTextoAFiltrar unUsuario unBuscador |
	
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioActual.
	archivosDeTextoAFiltrar := directorioActual todosLosArchivosDeTexto. 
	unUsuario := unSistema usuarioConNombreDeUsuario: unNombreDeUsuario.
	unBuscador := Buscador new.


	archivosDeTextoAFiltrar:= unBuscador archivosDeTexto: archivosDeTextoAFiltrar queSeCreoEn: unaFecha.
	archivosDeTextoAFiltrar:= unBuscador archivosDeTexto: archivosDeTextoAFiltrar quePertenezcaAlUsuario: unUsuario queTengaPrivilegioDe: unPrivilegio.
	
	^archivosDeTextoAFiltrar.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 16:42:30'!
filtrarArchivosDeTextoDelDirectorioActualQuePertenezcaAlUsuario: unNombreDeUsuario conPrivilegioDe: unPrivilegio queIncluyaElTexto: unTexto conFechaDeCreacionEn: unaFecha en: unSistema 
	
	| archivosDeTextoAFiltrar unUsuario unBuscador |
	
	self validarSiElUsuarioTienePrivilegioDe: Lectura new paraElContenido: directorioActual.
	archivosDeTextoAFiltrar := directorioActual todosLosArchivosDeTexto. 
	unUsuario := unSistema usuarioConNombreDeUsuario: unNombreDeUsuario.
	unBuscador := Buscador new.

	archivosDeTextoAFiltrar := unBuscador archivosDeTexto: archivosDeTextoAFiltrar queContengaElTexto: unTexto.
	archivosDeTextoAFiltrar:= unBuscador archivosDeTexto: archivosDeTextoAFiltrar queSeCreoEn: unaFecha.
	archivosDeTextoAFiltrar:= unBuscador archivosDeTexto: archivosDeTextoAFiltrar quePertenezcaAlUsuario: unUsuario queTengaPrivilegioDe: unPrivilegio.
	
	^archivosDeTextoAFiltrar.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 14:25:09'!
iniciarSesionEn: unSistema 
	unSistema iniciarSesionConNombreDeUsuario: (self nombreDeUsuario) yConContrasenia: self contrasenia.
	directorioActual := directorioRaiz .
	carpetasAnteriores := OrderedCollection new.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/4/2024 14:21:53'!
initialize
	
	| directoriosCompartidosPorOtrosUsuarios |
	
	directoriosCompartidosPorOtrosUsuarios := Directorio conNombre: 'Compartidos' delUsuario: self.
	directorioRaiz := Directorio conNombre: 'Directorio Raiz' delUsuario: self.
	directorioRaiz agregarElContenido: directoriosCompartidosPorOtrosUsuarios.
	directorioActual := directorioRaiz.
	carpetasAnteriores := OrderedCollection new.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 22:14:20'!
irALaCarpeta: unNombreDeLaCarpeta en: unSistema
	
	| carpetaBuscada |
	self validarQueElUsuarioEsteLogueadoEn: unSistema .
	carpetaBuscada := directorioActual carpetaConNombre: unNombreDeLaCarpeta.
	self validarSiElUsuarioTienePrivilegioDe: (Lectura new) paraElContenido: carpetaBuscada.
	carpetasAnteriores add: directorioActual.
	directorioActual := carpetaBuscada.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:58'!
irAlAnteriorCarpetaEn: unSistema
	self validarQueElUsuarioEsteLogueadoEn: unSistema .
	self validarSiExisteUnaCarpetaPrevia.
	directorioActual := carpetasAnteriores last.
	carpetasAnteriores remove: directorioActual.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 16:45:49'!
mensajeDeErrorCuandoLaCarpetaNoEstaVacia

	^ 'La Carpeta no esta vacia'! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 7/1/2024 07:00:44'!
mensajeDeErrorCuandoNoEstaLogueado

	^ 'No iniciaste sesion'! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 16:23:20'!
mensajeDeErrorCuandoNoHayUnaCarpetaPrevia

	^ 'Estas en el directorio raiz'! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:05:36'!
mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea
	'No tiene permiso para realizar dicha tarea'.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:20:22'!
modificarA: unaCuentaDeUsuario conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia en: unSistema 
	
	self subclassResponsibility .! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 5/30/2024 16:28:15'!
nombreDeUsuario
	^nombreDeUsuario.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 17:54:59'!
nombreDelDirectorioActual
	^directorioActual nombreDelContenido.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:23:15'!
otorgarPermisoDe: unPrivilegio alUsuarioLlamado: unNombreDeUsuario paraElContenidoLlamado: unNombreDelContenido en: unSistema 
	
	| usuarioAOtorgarElPermiso unContenido |
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	unContenido := directorioActual contenidoConNombre: unNombreDelContenido .
	usuarioAOtorgarElPermiso := unSistema usuarioConNombreDeUsuario: unNombreDeUsuario.
	unContenido registrarComoUsuarioConPrivilegioDe: unPrivilegio alUsuario: usuarioAOtorgarElPermiso.

	 ! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 21:25:04'!
quitarPermisoDe: unPrivilegio alUsuarioLlamado: unNombreDeUsuario paraElContenidoLlamado: unNombreDelContenido en: unSistema
	
	| usuarioAQuitarElPermiso unContenido |
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	unContenido := directorioActual contenidoConNombre: unNombreDelContenido .
	usuarioAQuitarElPermiso := unSistema usuarioConNombreDeUsuario: unNombreDeUsuario.
	unContenido quitarPrivilegioDe: unPrivilegio alUsuario: usuarioAQuitarElPermiso.
	! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 17:20:03'!
tienePrivilegioDe: unPrivilegio paraElContenidoLlamado: nombreDeUnContenido en: unSistema 
	| unContenido |
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	unContenido := directorioActual contenidoConNombre: nombreDeUnContenido.
	^unContenido tienePrivilegioDe: unPrivilegio ElUsuario: self.! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:57'!
validarQueElUsuarioEsteLogueadoEn: unSistema

	^ (unSistema estaLogueado: self) ifFalse:[self error: self mensajeDeErrorCuandoNoEstaLogueado]! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 18:52:13'!
validarQueLaCarpetaEsteVacio: unaCarpeta

	^ (self esUnaCarpetaNoVacia: unaCarpeta) ifTrue: [self error: self mensajeDeErrorCuandoLaCarpetaNoEstaVacia]! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/26/2024 10:21:05'!
validarQueNoSeRepitaNombresDeLosContenidosEnUnMismoDirectorio: unNombreDelContenido

	^ directorioActual validarQueNoSeRepitaNombresDeLosContenidosEnUnMismoDirectorio: unNombreDelContenido .! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:06:31'!
validarSiElUsuarioTienePrivilegioDe: unPrivilegio paraElContenido: unContenido

	^ (unContenido tienePrivilegioDe: unPrivilegio ElUsuario: self) ifFalse:[self error: self mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea]! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/13/2024 16:23:20'!
validarSiExisteUnaCarpetaPrevia

	^ carpetasAnteriores ifEmpty: [self error: self mensajeDeErrorCuandoNoHayUnaCarpetaPrevia]! !

!Usuario methodsFor: 'as yet unclassified' stamp: 'Alan 6/28/2024 19:08:26'!
visualizarElTextoDelArchivoDeTextoLlamado: nombreDelArchivoDeTexto en: unSistema 
	
	
	| unArchivoDeTexto |
	self validarQueElUsuarioEsteLogueadoEn: unSistema .
	unArchivoDeTexto := directorioActual archivoDeTextoConNombre: nombreDelArchivoDeTexto .
	self validarSiElUsuarioTienePrivilegioDe: (Lectura new) paraElContenido: unArchivoDeTexto .
	^unArchivoDeTexto texto.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Usuario class' category: #'Mini-MiUNQ'!
Usuario class
	instanceVariableNames: ''!

!Usuario class methodsFor: 'instance creation' stamp: 'Alan 6/10/2024 11:38:19'!
conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia 

	^self new initializeConNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia ! !


!classDefinition: #Administrador category: #'Mini-MiUNQ'!
Usuario subclass: #Administrador
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:58'!
darDeAltaA: unaCuentaDeUsuario en: unSistema
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	unSistema registrarAlUsuario: unaCuentaDeUsuario .! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:58'!
darDeBajaA: unaCuentaDeUsuario en: unSistema 
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	self validarQueLaCuentaADarDeBajaNoSeaAdministrador: unaCuentaDeUsuario.
	unSistema eliminarAlUsuario: unaCuentaDeUsuario.! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:10:45'!
esAdministrador
	
	^true! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:12:04'!
esComun
	^false! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:11:15'!
esRoot
	
	^false! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:51:37'!
mensajeDeErrorCuandoUnAdministradorQuiereDarDeBajaAOtroAdministrador

	^ 'No tenes permiso para eliminar un administrador'! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:38:11'!
mensajeDeErrorCuandoUnAdministradorQuiereModificarLosDatosDeUnAdministrador

	^ 'No podes modificar los datos de un administrador'! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:58'!
modificarA: unaCuentaDeUsuario conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia en: unSistema 
	
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	self validarQueLaCuentaAModificarNoSeaAdministradorNiRoot: unaCuentaDeUsuario.
	unSistema modificarAlUsuario: unaCuentaDeUsuario conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia .! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:35:44'!
validarQueLaCuentaADarDeBajaNoSeaAdministrador: unaCuentaDeUsuario

	^ unaCuentaDeUsuario esAdministrador ifTrue:[self error: self mensajeDeErrorCuandoUnAdministradorQuiereDarDeBajaAOtroAdministrador]! !

!Administrador methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:45:49'!
validarQueLaCuentaAModificarNoSeaAdministradorNiRoot: unaCuentaDeUsuario

	^ ((unaCuentaDeUsuario esAdministrador) or: (unaCuentaDeUsuario esRoot)) ifTrue:[self error: self mensajeDeErrorCuandoUnAdministradorQuiereModificarLosDatosDeUnAdministrador]! !


!classDefinition: #Comun category: #'Mini-MiUNQ'!
Usuario subclass: #Comun
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Comun methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:21:58'!
darDeAltaA: unaCuentaDeUsuario en: unSistema
	
	self error: self mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .! !

!Comun methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 11:26:37'!
darDeBajaA: unaCuentaDeUsuario en: unSistema 
	
	self error: self mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea .! !

!Comun methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:11:44'!
esAdministrador
	
	^false! !

!Comun methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:12:18'!
esComun
	^true! !

!Comun methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:11:25'!
esRoot
	^false! !

!Comun methodsFor: 'as yet unclassified' stamp: 'Alan 6/10/2024 12:51:03'!
modificarA: unaCuentaDeUsuario conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia en: unSistema 
	
	self error:self mensajeDeErrorCuandoNoTienePermisoParaRealizarLaTarea ! !


!classDefinition: #Root category: #'Mini-MiUNQ'!
Usuario subclass: #Root
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Mini-MiUNQ'!

!Root methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:58'!
darDeAltaA: unaCuentaDeUsuario en: unSistema
	
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	unSistema registrarAlUsuario: unaCuentaDeUsuario .! !

!Root methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:57'!
darDeBajaA: unaCuentaDeUsuario en: unSistema 
	
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	unSistema eliminarAlUsuario: unaCuentaDeUsuario.! !

!Root methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:11:47'!
esAdministrador
	
	^false! !

!Root methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:12:22'!
esComun
	^false! !

!Root methodsFor: 'as yet unclassified' stamp: 'Alan 6/6/2024 21:11:34'!
esRoot
	^true! !

!Root methodsFor: 'as yet unclassified' stamp: 'Alan 6/18/2024 05:05:57'!
modificarA: unaCuentaDeUsuario conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia en: unSistema 
	
	self validarQueElUsuarioEsteLogueadoEn: unSistema.
	unSistema modificarAlUsuario: unaCuentaDeUsuario conNombreDeUsuario: unNombreDeUsuario yConContrasenia: unaContrasenia .! !

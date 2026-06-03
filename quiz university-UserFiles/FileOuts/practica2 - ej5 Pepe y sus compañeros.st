!classDefinition: #TestEmpresa category: #'practica2 - ej5 Pepe y sus compañeros'!
TestCase subclass: #TestEmpresa
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej5 Pepe y sus compañeros'!

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 17:10:25'!
test001_agregarUnTrabajadorEnLaEmpresa
	
	| unaEmpresa pepita cadete |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	
	pepita := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	
	Assert that: unaEmpresa cantidadDeEmpleados isEqualTo: 1.
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 17:10:25'!
test002_alCrearLaEmpresaHay0Trabajadores
	
	| unaEmpresa |
	unaEmpresa := Empresa new.

	
	Assert that: unaEmpresa cantidadDeEmpleados isEqualTo: 0.
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:16:03'!
test003_soloCapitoGanaMasDe80000peso
	
	| unaEmpresa pepita cadete capito gerente pitito losEmpleadosQueGanan |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: gerente.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	losEmpleadosQueGanan:= Bag new.
	losEmpleadosQueGanan add: capito.
	
	Assert that: (unaEmpresa empleadosQueGananMasDe: (80000* peso))isEqualTo: losEmpleadosQueGanan.
	
	
    
  
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 17:42:40'!
test004_primerEmpleadoQueHayaFaltadoMasDe3VecesEsPepito
	
	| unaEmpresa pepita cadete capito gerente pitito |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: gerente.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	pepita asignarFaltas: 3.
	
	Assert that: (unaEmpresa empleadoQueFaltoMasDe: 3) isEqualTo: pepita.
	
	
    
  
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 17:49:39'!
test005_cantidadTotalDeDineroAPagarALosEmpleadosDeLaEmpresa
	
	| unaEmpresa pepita cadete capito gerente pitito |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: gerente.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	Assert that: (unaEmpresa cantidadTotalDeDineroAPagar) isEqualTo: 207500 * peso.
	
	
    
  
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:49:27'!
test006_pepitaYCapitoNoTieneBonoPorResultado
	
	| unaEmpresa pepita cadete capito gerente pitito bonoPorResultadoFijo|
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	bonoPorResultadoFijo := BonoPorResultadoFijo new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: gerente.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	pitito asignarBonoPorResultado: bonoPorResultadoFijo.
	
	Assert isTrue: (unaEmpresa hayEmpleadoSinElBonoDeTipo: bonoPorResultadoFijo).
	
	
    
  
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:14:58'!
test007_cantidadTotalDeDineroAPagarALosEmpleadosDeLaEmpresaCuandoNoHayEmpleadoEs0Peso
	
	| unaEmpresa |
	unaEmpresa := Empresa new.
	
	Assert that: (unaEmpresa cantidadTotalDeDineroAPagar) isEqualTo: 0 * peso.
	
	
    
  
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:16:58'!
test008_ningunoGanaMasDe80000peso
	
	| unaEmpresa pepita cadete capito gerente pitito losEmpleadosQueGanan |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: cadete.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	losEmpleadosQueGanan:= Bag new.
	
	
	Assert that: (unaEmpresa empleadosQueGananMasDe: (80000* peso))isEqualTo: losEmpleadosQueGanan.
	
	
    
  
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:18:02'!
test009_ningunoGanaMasDe80000pesoPorQueNoHayNingunEmpleado
	
	| unaEmpresa losEmpleadosQueGanan |
	unaEmpresa := Empresa new.
	
	losEmpleadosQueGanan:= Bag new.
	
	
	Assert that: (unaEmpresa empleadosQueGananMasDe: (80000* peso))isEqualTo: losEmpleadosQueGanan.
	
	
    
  
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:33:37'!
test010_primerEmpleadoQueHayaFaltadoMasDe3VecesEsNinguno
	
	| unaEmpresa pepita cadete capito gerente pitito |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: gerente.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	pepita asignarFaltas: 2.
	
	Assert 
		should:[unaEmpresa empleadoQueFaltoMasDe: 3]
		signal: Error
		withDescription: unaEmpresa mensajeDeErrorCuandoNoHayNingunoQueHayaFaltadoMasDeUnaCantidadAsignado.	
	
	
    
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:25:35'!
test011_losEmpleadosQueGananEntre80000Y100000pesoEsCapito
	
	| unaEmpresa pepita cadete capito gerente pitito losEmpleadosQueGananEntre80000PesoY100000Peso |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: gerente.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	losEmpleadosQueGananEntre80000PesoY100000Peso := Bag new.
	losEmpleadosQueGananEntre80000PesoY100000Peso add: capito.
	
	Assert that: (unaEmpresa empleadosQueGananEntre: 80000 * peso y: 100000 * peso) isEqualTo: losEmpleadosQueGananEntre80000PesoY100000Peso.
	

	

	
	
    
! !

!TestEmpresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:31:42'!
test012_losEmpleadosQueGananEntre100000Y80000pesoEsCapito
	
	| unaEmpresa pepita cadete capito gerente pitito losEmpleadosQueGananEntre80000PesoY100000Peso |
	unaEmpresa := Empresa new.
	cadete := Cadete new.
	gerente := Gerente new.
	
	pepita := Trabajador conCategoriaDe: cadete.
	capito := Trabajador conCategoriaDe: gerente.
	pitito := Trabajador conCategoriaDe: cadete.
 	
	unaEmpresa agregar: pepita.
	unaEmpresa agregar: pitito.
	unaEmpresa agregar: capito.
	
	losEmpleadosQueGananEntre80000PesoY100000Peso := Bag new.
	losEmpleadosQueGananEntre80000PesoY100000Peso add: capito.
	
	Assert that: (unaEmpresa empleadosQueGananEntre: 100000 * peso y: 80000 * peso) isEqualTo: losEmpleadosQueGananEntre80000PesoY100000Peso.
	

	

	
	
    
! !


!classDefinition: #Empresa category: #'practica2 - ej5 Pepe y sus compañeros'!
Object subclass: #Empresa
	instanceVariableNames: 'trabajadores'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej5 Pepe y sus compañeros'!

!Empresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:57:15'!
agregar: unTrabajador 
	trabajadores add: unTrabajador.! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 17:10:25'!
cantidadDeEmpleados
	^trabajadores size.! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:15:25'!
cantidadTotalDeDineroAPagar
	^trabajadores sum:[: unTrabajador | unTrabajador sueldoNeto] ifEmpty: 0*peso.! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:11:17'!
empleadoQueFaltoMasDe: cantidadDeFaltas
	
	^trabajadores detect: [: unTrabajador | (unTrabajador faltas) >= cantidadDeFaltas] ifNone: [self error: self mensajeDeErrorCuandoNoHayNingunoQueHayaFaltadoMasDeUnaCantidadAsignado].! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:31:06'!
empleadosQueGananEntre: unMontoDeDinero y: otroMontoDeDinero 
	
	| limiteCerrado rangoDeDinero limiteInferior limiteSuperior |
	limiteSuperior := unMontoDeDinero max: otroMontoDeDinero.
	limiteInferior := unMontoDeDinero min: otroMontoDeDinero.
	limiteCerrado := Cerrado new.
	rangoDeDinero := Rango conLimiteSuperior: (limiteSuperior) deTipo: limiteCerrado YconLimiteInferior: (limiteInferior) deTipo: limiteCerrado.
	
	^trabajadores  select:[:unTrabajador |  rangoDeDinero incluyeA: unTrabajador sueldoNeto].! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 17:19:51'!
empleadosQueGananMasDe: unMontoDeDinero
	
	^ trabajadores select: [:unTrabajador | (unTrabajador sueldoNeto) >= unMontoDeDinero]
! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:07:56'!
hayEmpleadoSinElBonoDeTipo: tipoDeBono
	
	^trabajadores anySatisfy:[:unTrabajador | unTrabajador bonoPorResultadoAsignado = tipoDeBono].! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'A 5/15/2024 16:59:34'!
initialize
	
	trabajadores := Bag new.! !

!Empresa methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 14:38:03'!
mensajeDeErrorCuandoNoHayNingunoQueHayaFaltadoMasDeUnaCantidadAsignado
	
	^'No hay ningun empleado que haya faltado mas de la cantidad asignado'.! !


!classDefinition: #NameOfSubclass category: #'practica2 - ej5 Pepe y sus compañeros'!
Object subclass: #NameOfSubclass
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej5 Pepe y sus compañeros'!

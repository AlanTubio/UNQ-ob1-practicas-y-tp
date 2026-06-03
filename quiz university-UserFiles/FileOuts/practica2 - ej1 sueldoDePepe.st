!classDefinition: #TestTrabajador category: 'practica2 - ej1 sueldoDePepe'!
TestCase subclass: #TestTrabajador
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:20:55'!
test001_UnTrabajadorEsContratadoComoGerenteYTieneSueldoBasicoDe100000
	
    | unTrabajador unGerente |

    unGerente := Gerente new.
    unTrabajador := Trabajador conCategoriaDe: unGerente.

    Assert that: unTrabajador sueldoBasico isEqualTo: 100000 * peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:22:08'!
test002_UnTrabajadorEsContratadoComoCadeteYTieneSueldoBasicoDe75000
	
    | unTrabajador unCadete |

    unCadete := Cadete new.
    unTrabajador := Trabajador conCategoriaDe: unCadete.

    Assert that: unTrabajador sueldoBasico isEqualTo: 75000 * peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:28:51'!
test003_UnTrabajadorGerenteObtieneUnBonoPorResultadosFijo
	
    | unTrabajador unGerente bonoResultadoFijo |

    unGerente := Gerente new.
    unTrabajador := Trabajador conCategoriaDe: unGerente.

    bonoResultadoFijo := BonoPorResultadoFijo new.

    unTrabajador asignarBonoPorResultado: bonoResultadoFijo	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 103000* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:32:17'!
test004_UnTrabajadorGerenteObtieneUnBonoPorResultadosPorcentual
	
    | unTrabajador unGerente bonoResultadoPorcentual |

    unGerente := Gerente new.
    unTrabajador := Trabajador conCategoriaDe: unGerente.

    bonoResultadoPorcentual := BonoPorResultadoPorcentual new.

    unTrabajador asignarBonoPorResultado: bonoResultadoPorcentual	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 110000* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:34:45'!
test005_UnTrabajadorGerenteObtieneUnBonoPorCategoriaSimple
	
    | unTrabajador unGerente bonoCategoriaSimple |

    unGerente := Gerente new.
    unTrabajador := Trabajador conCategoriaDe: unGerente.

    bonoCategoriaSimple := BonoPorCategoriaSimple new.

    unTrabajador asignarBonoPorCategoria: bonoCategoriaSimple	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 107000* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:41:44'!
test006_UnTrabajadorCadeteObtieneUnBonoPorCategoriaSimple
	
    | unTrabajador unCadete bonoCategoriaSimple |
	
	
    unCadete := Cadete new.	
  
    unTrabajador := Trabajador conCategoriaDe: unCadete.

    bonoCategoriaSimple := BonoPorCategoriaSimple new.

    unTrabajador asignarBonoPorCategoria: bonoCategoriaSimple	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 80000* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:07:50'!
test007_UnTrabajadorCadeteObtieneUnBonoPorCategoriaPorcentual
	
    | unTrabajador unCadete bonoCategoriaPorcentual |
	
	
    unCadete := Cadete new.	
  
    unTrabajador := Trabajador conCategoriaDe: unCadete.

    bonoCategoriaPorcentual := BonoPorCategoriaPorcentual new.

    unTrabajador asignarBonoPorCategoria: bonoCategoriaPorcentual	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 83750* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:08:47'!
test008_UnTrabajadorGerenteObtieneUnBonoPorCategoriaPorcentual
	
    | unTrabajador unGerente bonoCategoriaPorcentual |
	
	
    unGerente := Gerente new.	
  
    unTrabajador := Trabajador conCategoriaDe: unGerente.

    bonoCategoriaPorcentual := BonoPorCategoriaPorcentual new.

    unTrabajador asignarBonoPorCategoria: bonoCategoriaPorcentual	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 125000* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:14:36'!
test009_UnTrabajadorGerenteObtieneUnBonoPorPresentismo

    | unTrabajador unGerente bonoPresentismo |
	
	
    unGerente := Gerente new.	
  
    unTrabajador := Trabajador conCategoriaDe: unGerente.

    bonoPresentismo := BonoPorPresentismo new.

    unTrabajador asignarFaltas: 3.

    unTrabajador asignarBonoPorPresentismo: bonoPresentismo	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 101700* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:12:34'!
test010_sueldoNetoDeTrabajadorGerentePorLasContribuciones
	
    | unTrabajador unGerente |

    unGerente := Gerente new.
    unTrabajador := Trabajador conCategoriaDe: unGerente.
   

    Assert that: unTrabajador sueldoNeto isEqualTo: 83000 * peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:16:45'!
test011_UnTrabajadorGerenteObtieneUnBonoPorPresentismoPeroTieneMasFaltasDeLoQueElBonoPermite

    | unTrabajador unGerente bonoPresentismo |
	
	
    unGerente := Gerente new.	
  
    unTrabajador := Trabajador conCategoriaDe: unGerente.

    bonoPresentismo := BonoPorPresentismo new.

    unTrabajador asignarFaltas: 21.

    unTrabajador asignarBonoPorPresentismo: bonoPresentismo	.
   

    Assert that: unTrabajador sueldoBruto isEqualTo: 100000* peso.

	
! !

!TestTrabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 18:13:16'!
test012_sueldoNetoDeTrabajadorCadetePorLasContribuciones
	
    | unTrabajador cadete |

    cadete := Cadete new.
    unTrabajador := Trabajador conCategoriaDe: cadete.
   

    Assert that: unTrabajador sueldoNeto isEqualTo: 62250 * peso.

	
! !


!classDefinition: #Aporte category: 'practica2 - ej1 sueldoDePepe'!
Object subclass: #Aporte
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!Aporte methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 17:41:16'!
jubilacionPara: unTrabajador
	
	^(unTrabajador sueldoBasico  * 0.11)! !

!Aporte methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 17:41:55'!
ley19032Para: unTrabajador 
	
	^(unTrabajador sueldoBasico * 0.03).! !

!Aporte methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 17:42:24'!
obraSocialPara: unTrabajador 
	
	^(unTrabajador sueldoBasico  * 0.03)! !


!classDefinition: #Categoria category: 'practica2 - ej1 sueldoDePepe'!
Object subclass: #Categoria
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!


!classDefinition: #Cadete category: 'practica2 - ej1 sueldoDePepe'!
Categoria subclass: #Cadete
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!Cadete methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:02:34'!
montoDeDineroPara: unBonoPorCategoria
	
	^unBonoPorCategoria montoDeDineroExtraPorSerCadete: self.! !

!Cadete methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:40:40'!
sueldoBasico
	
	^75000 * peso.! !


!classDefinition: #Gerente category: 'practica2 - ej1 sueldoDePepe'!
Categoria subclass: #Gerente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!Gerente methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:07:06'!
montoDeDineroPara: unBonoPorCategoria
	
	^unBonoPorCategoria montoDeDineroExtraPorSerGerente: self.! !

!Gerente methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:31:27'!
sueldoBasico
	^100000 * peso! !


!classDefinition: #TipoDeBono category: 'practica2 - ej1 sueldoDePepe'!
Object subclass: #TipoDeBono
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!


!classDefinition: #BonoPorCategoriaPorcentual category: 'practica2 - ej1 sueldoDePepe'!
TipoDeBono subclass: #BonoPorCategoriaPorcentual
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!BonoPorCategoriaPorcentual methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:05:34'!
montoDeDineroExtraPara: unTrabajador 
	
	^unTrabajador categoriaActual montoDeDineroPara: self.! !

!BonoPorCategoriaPorcentual methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:04:31'!
montoDeDineroExtraPorSerCadete: unaCategoria
	^(unaCategoria  sueldoBasico) * 0.05.! !

!BonoPorCategoriaPorcentual methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:05:04'!
montoDeDineroExtraPorSerGerente: unaCategoria
	^(unaCategoria  sueldoBasico) * 0.2.! !

!BonoPorCategoriaPorcentual methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:07:26'!
montoDeDineroPara: unTrabajador 
	
	^self montoDeDineroPorCategoria + (self montoDeDineroExtraPara: unTrabajador )! !

!BonoPorCategoriaPorcentual methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:56:41'!
montoDeDineroPorCategoria
	^5000 * peso.! !


!classDefinition: #BonoPorCategoriaSimple category: 'practica2 - ej1 sueldoDePepe'!
TipoDeBono subclass: #BonoPorCategoriaSimple
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!BonoPorCategoriaSimple methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:36:59'!
montoDeDineroExtraPara: unTrabajador 
	
	^unTrabajador categoriaActual montoDeDineroPara: self! !

!BonoPorCategoriaSimple methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:03:28'!
montoDeDineroExtraPorSerCadete: unaCategoria
	^0 * peso! !

!BonoPorCategoriaSimple methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:03:44'!
montoDeDineroExtraPorSerGerente: unaCategoria
	
	^2000 * peso.! !

!BonoPorCategoriaSimple methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:45:58'!
montoDeDineroPara: unTrabajador 
	
	^self montoDeDineroPorCategoria + ( self montoDeDineroExtraPara: unTrabajador).! !

!BonoPorCategoriaSimple methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:35:58'!
montoDeDineroPorCategoria
	^5000 * peso.! !


!classDefinition: #BonoPorPresentismo category: 'practica2 - ej1 sueldoDePepe'!
TipoDeBono subclass: #BonoPorPresentismo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!BonoPorPresentismo methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 17:18:46'!
montoDeDineroPara: unTrabajador 
	
	^((2000 * peso) - ((unTrabajador faltas * 100) * peso)) max: 0.
	
	
	! !


!classDefinition: #BonoPorResultadoFijo category: 'practica2 - ej1 sueldoDePepe'!
TipoDeBono subclass: #BonoPorResultadoFijo
	instanceVariableNames: 'cantidadDePesos montoDeBono trabajador'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!BonoPorResultadoFijo methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:46:28'!
montoDeDineroPara: unTrabajador

	^3000 * peso.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'BonoPorResultadoFijo class' category: 'practica2 - ej1 sueldoDePepe'!
BonoPorResultadoFijo class
	instanceVariableNames: ''!

!BonoPorResultadoFijo class methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 17:19:07'!
conGananciaPara: unTrabajador
	
	^self new initializeConGanancia: unTrabajador.
	
	! !


!classDefinition: #BonoPorResultadoPorcentual category: 'practica2 - ej1 sueldoDePepe'!
TipoDeBono subclass: #BonoPorResultadoPorcentual
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!BonoPorResultadoPorcentual methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:46:42'!
montoDeDineroPara: unTrabajador 
	
	^unTrabajador sueldoBasico * 0.10! !


!classDefinition: #NingunBono category: 'practica2 - ej1 sueldoDePepe'!
TipoDeBono subclass: #NingunBono
	instanceVariableNames: 'montoDeDinero'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!NingunBono methodsFor: 'as yet unclassified' stamp: 'Pablo 5/8/2024 16:49:41'!
montoDeDineroPara: unTrabajador


	^0 * peso.! !


!classDefinition: #Trabajador category: 'practica2 - ej1 sueldoDePepe'!
Object subclass: #Trabajador
	instanceVariableNames: 'categoriaActual sueldoBasico bonoPorResultado sueldoBruto cantidadDeFaltas bonoPorPresentismo bonoPorCategoria'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica2 - ej1 sueldoDePepe'!

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:02:04'!
asignarBonoPorCategoria: unBono 
	
	bonoPorCategoria := unBono.! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:02:42'!
asignarBonoPorPresentismo: unBono
	
	bonoPorPresentismo := unBono.! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:02:46'!
asignarBonoPorResultado: unBono
	
	bonoPorResultado := unBono.! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 4/25/2024 19:42:17'!
asignarCategoria: unaCategoria
	
	categoriaAsignada := unaCategoria .
	! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 16:12:45'!
asignarFaltas: unaCantidadDeFaltas 

	cantidadDeFaltas := unaCantidadDeFaltas.! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:07:29'!
bonoPorCategoriaAsignado
	 ^bonoPorCategoria .! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:07:19'!
bonoPorPresentismoAsignado
	 ^bonoPorPresentismo .! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:07:07'!
bonoPorResultadoAsignado
	 ^bonoPorResultado .! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:02:36'!
bonos

	^(bonoPorResultado montoDeDineroPara: self) + (bonoPorPresentismo montoDeDineroPara: self) + (bonoPorCategoria montoDeDineroPara: self).! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 15:01:39'!
categoriaActual
	
	^categoriaActual.
	
	! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 17:47:13'!
descuentoParaAportesYJubilaciones: descuentos

	^ (descuentos jubilacionPara: self) + (descuentos ley19032Para: self) + (descuentos obraSocialPara: self)! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 16:10:26'!
faltas

	^cantidadDeFaltas.! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'Alan 5/16/2024 15:03:40'!
initialize
	
	| sinBono |
	sinBono := NingunBono new.
	
	bonoPorResultado := sinBono.
	bonoPorPresentismo := sinBono.
	bonoPorCategoria := sinBono.
	cantidadDeFaltas := 0.! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 14:54:42'!
sueldoBasico
	
	
	^categoriaActual sueldoBasico.! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 15:50:55'!
sueldoBruto


	^sueldoBruto := self sueldoBasico + self bonos! !

!Trabajador methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 17:47:13'!
sueldoNeto
	
	| descuentos |
	descuentos := Aporte new.
	
	^ self sueldoBruto - ((self descuentoParaAportesYJubilaciones: descuentos)).! !


!Trabajador methodsFor: 'initialization' stamp: 'gb 5/2/2024 15:51:17'!
initializeConCategoria: unaCategoria 
	
	categoriaActual := unaCategoria.
	
	! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Trabajador class' category: 'practica2 - ej1 sueldoDePepe'!
Trabajador class
	instanceVariableNames: ''!

!Trabajador class methodsFor: 'as yet unclassified' stamp: 'gb 5/2/2024 14:22:11'!
conCategoriaDe: unaCategoria

	^self new initializeConCategoria: unaCategoria.! !

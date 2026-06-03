!classDefinition: #bonoPorCategoriaSimple category: #'Practica 1 - Sueldo de Pepe'!
DenotativeObject subclass: #bonoPorCategoriaSimple
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Sueldo de Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorCategoriaSimple class' category: #'Practica 1 - Sueldo de Pepe'!
bonoPorCategoriaSimple class
	instanceVariableNames: ''!

!bonoPorCategoriaSimple class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:03:58'!
montoDeDineroExtraPara: unTrabajador

	^ unTrabajador categoria montoDeDineroPara: self! !

!bonoPorCategoriaSimple class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:50:33'!
montoDeDineroExtraPorSerCadete

	^ 0 * peso! !

!bonoPorCategoriaSimple class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:50:14'!
montoDeDineroExtraPorSerGerente

	^ 2000 * peso! !

!bonoPorCategoriaSimple class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:41:15'!
montoDeDineroPara: unTrabajador

	^ self montoDeDineroPorCategoria + ( self montoDeDineroExtraPara: unTrabajador )! !

!bonoPorCategoriaSimple class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:40:47'!
montoDeDineroPorCategoria

	^ 5000 * peso! !


!classDefinition: #bonoPorResultadosFijo category: #'Practica 1 - Sueldo de Pepe'!
DenotativeObject subclass: #bonoPorResultadosFijo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Sueldo de Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorResultadosFijo class' category: #'Practica 1 - Sueldo de Pepe'!
bonoPorResultadosFijo class
	instanceVariableNames: ''!

!bonoPorResultadosFijo class methodsFor: 'as yet unclassified' stamp: 'GET 4/3/2024 15:47:08'!
montoDeDineroPara: unTrabajador

	^ 3000 * peso.! !


!classDefinition: #bonoPorResultadosPorcentual category: #'Practica 1 - Sueldo de Pepe'!
DenotativeObject subclass: #bonoPorResultadosPorcentual
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Sueldo de Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorResultadosPorcentual class' category: #'Practica 1 - Sueldo de Pepe'!
bonoPorResultadosPorcentual class
	instanceVariableNames: ''!

!bonoPorResultadosPorcentual class methodsFor: '-- all --' stamp: 'GET 4/3/2024 15:44:01'!
montoDeDineroPara: unTrabajador

	^ unTrabajador sueldoBasico * 0.10! !


!classDefinition: #cadete category: #'Practica 1 - Sueldo de Pepe'!
DenotativeObject subclass: #cadete
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Sueldo de Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'cadete class' category: #'Practica 1 - Sueldo de Pepe'!
cadete class
	instanceVariableNames: ''!

!cadete class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:58:11'!
montoDeDineroPara: unBonoPorCategoria
	^ unBonoPorCategoria montoDeDineroExtraPorSerCadete ! !

!cadete class methodsFor: 'as yet unclassified' stamp: 'GET 4/3/2024 15:06:13'!
sueldoBasico
	^ 75000 * peso! !


!classDefinition: #gerente category: #'Practica 1 - Sueldo de Pepe'!
DenotativeObject subclass: #gerente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Sueldo de Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'gerente class' category: #'Practica 1 - Sueldo de Pepe'!
gerente class
	instanceVariableNames: ''!

!gerente class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:55:43'!
montoDeDineroPara: unBonoPorCategoria 
	^ unBonoPorCategoria montoDeDineroExtraPorSerGerente ! !

!gerente class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:06:49'!
sueldoBasico
	^ 100000 * peso! !


!classDefinition: #pepe category: #'Practica 1 - Sueldo de Pepe'!
DenotativeObject subclass: #pepe
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Sueldo de Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'pepe class' category: #'Practica 1 - Sueldo de Pepe'!
pepe class
	instanceVariableNames: 'montoDeDineroPorBonoPorCategoria sueldoBasico montoDeDineroPorBonoPorResultados categoria'!

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:22:49'!
asignarBonoPorCategoria: bonoPorCategoria

	montoDeDineroPorBonoPorCategoria := bonoPorCategoria montoDeDineroPara: self.! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/3/2024 15:46:18'!
asignarBonoPorResultados: bonoPorResultados
	
	montoDeDineroPorBonoPorResultados  := bonoPorResultados montoDeDineroPara: self.! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:08:49'!
categoria
	^ categoria ! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:08:11'!
esContratadoComo: unaCategoria "inicializacion"
	
	categoria := unaCategoria.
	montoDeDineroPorBonoPorResultados  := 0 * peso.
	montoDeDineroPorBonoPorCategoria := 0 * peso.! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:07:42'!
sueldoBasico

	^ categoria sueldoBasico ! !


!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 14:22:49'!
asignarBonoPorCategoria: bonoPorCategoria

	montoDeDineroPorBonoPorCategoria := bonoPorCategoria montoDeDineroPara: self.! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/3/2024 15:46:18'!
asignarBonoPorResultados: bonoPorResultados
	
	montoDeDineroPorBonoPorResultados  := bonoPorResultados montoDeDineroPara: self.! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:08:49'!
categoria
	^ categoria ! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:08:11'!
esContratadoComo: unaCategoria "inicializacion"
	
	categoria := unaCategoria.
	montoDeDineroPorBonoPorResultados  := 0 * peso.
	montoDeDineroPorBonoPorCategoria := 0 * peso.! !

!pepe class methodsFor: '--** private fileout/in **--' stamp: 'GET 4/10/2024 15:16:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	montoDeDineroPorBonoPorCategoria := (SimpleMeasure basicNew instVarAt: 1 put: 0; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).
	sueldoBasico := (SimpleMeasure basicNew instVarAt: 1 put: 100000; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).
	montoDeDineroPorBonoPorResultados := (SimpleMeasure basicNew instVarAt: 1 put: 10000.0; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).
	categoria := gerente.! !

!pepe class methodsFor: '-- all --' stamp: 'GET 4/10/2024 15:12:17'!
montoDeDineroPorBonos

	^ montoDeDineroPorBonoPorResultados + montoDeDineroPorBonoPorCategoria! !

!pepe class methodsFor: 'as yet unclassified' stamp: 'GET 4/10/2024 15:07:42'!
sueldoBasico

	^ categoria sueldoBasico ! !

!pepe class methodsFor: '-- all --' stamp: 'GET 4/10/2024 15:12:17'!
sueldoBruto
 
	^ self sueldoBasico + (self montoDeDineroPorBonos) ! !


!pepe class methodsFor: '--** private fileout/in **--' stamp: 'GET 4/10/2024 15:16:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	montoDeDineroPorBonoPorCategoria := (SimpleMeasure basicNew instVarAt: 1 put: 0; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).
	sueldoBasico := (SimpleMeasure basicNew instVarAt: 1 put: 100000; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).
	montoDeDineroPorBonoPorResultados := (SimpleMeasure basicNew instVarAt: 1 put: 10000.0; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).
	categoria := gerente.! !


!classDefinition: #sueldoDePepeTest category: #'Practica 1 - Sueldo de Pepe'!
DenotativeObject subclass: #sueldoDePepeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Practica 1 - Sueldo de Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'sueldoDePepeTest class' category: #'Practica 1 - Sueldo de Pepe'!
sueldoDePepeTest class
	instanceVariableNames: ''!

!sueldoDePepeTest class methodsFor: '-- all --' stamp: 'GET 4/3/2024 15:08:49'!
test001_pepeEsContratadoComoGerente_entoncesSuSueldoBrutoEsDe100000pesos

	pepe esContratadoComo: gerente.	

	Assert that: pepe sueldoBruto isEqualTo: 100000 * peso.! !

!sueldoDePepeTest class methodsFor: '-- all --' stamp: 'GET 4/3/2024 15:08:57'!
test002_pepeEsContratadoComoCadete_entoncesSuSueldoBrutoEsDe75000pesos

	pepe esContratadoComo: cadete.	

	Assert that: pepe sueldoBruto isEqualTo: 75000 * peso.! !

!sueldoDePepeTest class methodsFor: '-- all --' stamp: 'GET 4/3/2024 15:44:58'!
test003_pepeSeLeAsignaElBonoPorResultadosFijo_entoncesSuSueldoAumenta3000Pesos

	| sueldoBasico |
	sueldoBasico  := pepe sueldoBasico.
	
	pepe asignarBonoPorResultados: bonoPorResultadosFijo.
	
	Assert that: pepe sueldoBruto isEqualTo: 3000 * peso + sueldoBasico ! !

!sueldoDePepeTest class methodsFor: '-- all --' stamp: 'GET 4/3/2024 15:44:44'!
test004_pepeSeLeAsignaElBonoPorResultadosPorcentual_entoncesSuSueldoAumentaUnDiezPorcientoDelBasico

	
	| montoDeDineroDelBonoPorResultadosPorcentual sueldoBasico |
	pepe esContratadoComo: gerente.
	sueldoBasico  := 100000 * peso.	
	montoDeDineroDelBonoPorResultadosPorcentual  := sueldoBasico * 0.10.
	
	pepe asignarBonoPorResultados: bonoPorResultadosPorcentual.
	
	Assert that: pepe sueldoBruto isEqualTo: montoDeDineroDelBonoPorResultadosPorcentual + sueldoBasico! !

!sueldoDePepeTest class methodsFor: '-- all --' stamp: 'GET 4/10/2024 14:26:07'!
test005_pepeSiendoCadeteSeLeAsignaElBonoPorCategoriaSimple_entoncesSuSueldoAumentaEn5000Pesos

	| sueldoBasicoDePepe |
	pepe esContratadoComo: cadete.
	sueldoBasicoDePepe  := pepe sueldoBasico.
	
	pepe asignarBonoPorCategoria: bonoPorCategoriaSimple.

	Assert that: pepe sueldoBruto isEqualTo: 5000 * peso + sueldoBasicoDePepe

	
! !

!sueldoDePepeTest class methodsFor: '-- all --' stamp: 'GET 4/10/2024 14:29:26'!
test006_pepeSiendoGerenteSeLeAsignaElBonoPorCategoriaSimple_entoncesSuSueldoAumentaEn7000Pesos

	| sueldoBasicoDePepe |
	pepe esContratadoComo: gerente.
	sueldoBasicoDePepe  := pepe sueldoBasico.
	
	pepe asignarBonoPorCategoria: bonoPorCategoriaSimple.

	Assert that: pepe sueldoBruto isEqualTo: 7000 * peso + sueldoBasicoDePepe

	
! !

pepe initializeAfterFileIn!
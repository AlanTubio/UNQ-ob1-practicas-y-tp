!classDefinition: #bonoFijoGerente category: 'practica 1 - Pepe'!
DenotativeObject subclass: #bonoFijoGerente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoFijoGerente class' category: 'practica 1 - Pepe'!
bonoFijoGerente class
	instanceVariableNames: ''!

!bonoFijoGerente class methodsFor: '-- all --' stamp: 'A 4/3/2024 16:13:47'!
montoDeDineroPara: unTrabajador
	^5000 * peso + 2000 * peso.! !


!classDefinition: #bonoPorPresentismo category: 'practica 1 - Pepe'!
DenotativeObject subclass: #bonoPorPresentismo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorPresentismo class' category: 'practica 1 - Pepe'!
bonoPorPresentismo class
	instanceVariableNames: ''!

!bonoPorPresentismo class methodsFor: '-- all --' stamp: 'A 4/3/2024 16:00:29'!
montoDeDineroPara: unTrabajador
	^(2000 * peso) - (unTrabajador cantidadQueFalto * 100 * peso) max: 0.! !


!classDefinition: #bonoPorResultadoFijo category: 'practica 1 - Pepe'!
DenotativeObject subclass: #bonoPorResultadoFijo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorResultadoFijo class' category: 'practica 1 - Pepe'!
bonoPorResultadoFijo class
	instanceVariableNames: ''!

!bonoPorResultadoFijo class methodsFor: '-- all --' stamp: 'A 4/3/2024 15:51:19'!
montoDeDineroPara: unTrabajador
	^3000 * peso.! !


!classDefinition: #bonoPorResultadoPorcentual category: 'practica 1 - Pepe'!
DenotativeObject subclass: #bonoPorResultadoPorcentual
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorResultadoPorcentual class' category: 'practica 1 - Pepe'!
bonoPorResultadoPorcentual class
	instanceVariableNames: ''!

!bonoPorResultadoPorcentual class methodsFor: '-- all --' stamp: 'A 4/3/2024 15:47:14'!
montoDeDineroPara: unTrabajador
	^((unTrabajador categoriaAsignado sueldoBasico)*10)/100.! !


!classDefinition: #bonoPorcentualCadete category: 'practica 1 - Pepe'!
DenotativeObject subclass: #bonoPorcentualCadete
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorcentualCadete class' category: 'practica 1 - Pepe'!
bonoPorcentualCadete class
	instanceVariableNames: ''!

!bonoPorcentualCadete class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 20:22:12'!
montoDeDineroPara: unTrabajador
	^5000 * peso + ((cadete sueldoBasico * 5) / 100). ! !


!classDefinition: #bonoPorcentualGerente category: 'practica 1 - Pepe'!
DenotativeObject subclass: #bonoPorcentualGerente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'bonoPorcentualGerente class' category: 'practica 1 - Pepe'!
bonoPorcentualGerente class
	instanceVariableNames: ''!

!bonoPorcentualGerente class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 20:22:02'!
montoDeDineroPara: unTrabajador
	^5000 * peso + (gerente sueldoBasico * 20) / 100. ! !


!classDefinition: #cadete category: 'practica 1 - Pepe'!
DenotativeObject subclass: #cadete
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'cadete class' category: 'practica 1 - Pepe'!
cadete class
	instanceVariableNames: ''!

!cadete class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 21:02:24'!
sueldoBasico
	^75000 * peso.! !


!classDefinition: #descuentosPorAporteYContribuciones category: 'practica 1 - Pepe'!
DenotativeObject subclass: #descuentosPorAporteYContribuciones
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'descuentosPorAporteYContribuciones class' category: 'practica 1 - Pepe'!
descuentosPorAporteYContribuciones class
	instanceVariableNames: ''!

!descuentosPorAporteYContribuciones class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 19:58:37'!
jubilacion: unTrabajador
	^(unTrabajador sueldoBasico * 11) / 100. ! !

!descuentosPorAporteYContribuciones class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 19:58:54'!
ley19032: unTrabajador
	^(unTrabajador sueldoBasico * 3) / 100. ! !

!descuentosPorAporteYContribuciones class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 19:59:00'!
obraSocial: unTrabajador
	^(unTrabajador sueldoBasico * 3) / 100. ! !


!classDefinition: #gerente category: 'practica 1 - Pepe'!
DenotativeObject subclass: #gerente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'gerente class' category: 'practica 1 - Pepe'!
gerente class
	instanceVariableNames: ''!

!gerente class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 21:01:59'!
sueldoBasico
	^100000 * peso.! !


!classDefinition: #ninguno category: 'practica 1 - Pepe'!
DenotativeObject subclass: #ninguno
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'ninguno class' category: 'practica 1 - Pepe'!
ninguno class
	instanceVariableNames: ''!


!ninguno class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 20:21:48'!
montoDeDineroPara: unTrabajador
	^0 * peso.! !


!classDefinition: #pepe category: 'practica 1 - Pepe'!
DenotativeObject subclass: #pepe
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'pepe class' category: 'practica 1 - Pepe'!
pepe class
	instanceVariableNames: 'tipoDeBonoPorResultadoAsignado faltas basico sueldoBruto bonos categoriaAsignado tipoDeBonoPorCategoriaAsignado tipoDeBonoPorPresentismoAsignado'!

!pepe class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 21:02:58'!
asignarCategoria: categoria
	categoriaAsignado := categoria.
	! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 21:51:36'!
asignarInasistencias: cantDeAusente
	faltas := cantDeAusente. ! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 4/1/2024 19:23:30'!
asignarTipoDeBonoPorCategoria: tipoDeBono
	tipoDeBonoPorCategoriaAsignado := tipoDeBono.! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 4/1/2024 19:23:24'!
asignarTipoDeBonoPorPresentismo: tipoDeBono
	tipoDeBonoPorPresentismoAsignado := tipoDeBono.! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 4/1/2024 19:23:17'!
asignarTipoDeBonoPorResultado: tipoDeBono
	tipoDeBonoPorResultadoAsignado := tipoDeBono.! !

!pepe class methodsFor: '-- all --' stamp: 'A 4/3/2024 16:01:07'!
bonos
	^(tipoDeBonoPorCategoriaAsignado montoDeDineroPara: self) + (tipoDeBonoPorPresentismoAsignado montoDeDineroPara: self) + (tipoDeBonoPorResultadoAsignado montoDeDineroPara: self).! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 22:21:01'!
cantidadQueFalto
	^faltas.! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 21:03:53'!
categoriaAsignado
	^categoriaAsignado.! !

!pepe class methodsFor: '--** private fileout/in **--' stamp: 'Alan 4/4/2024 00:57:00'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	tipoDeBonoPorResultadoAsignado := bonoPorResultadoFijo.
	faltas := 3.
	basico := nil.
	sueldoBruto := nil.
	bonos := nil.
	categoriaAsignado := cadete.
	tipoDeBonoPorCategoriaAsignado := bonoPorcentualCadete.
	tipoDeBonoPorPresentismoAsignado := bonoPorPresentismo.! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 23:16:29'!
sueldoBasico

	^ categoriaAsignado sueldoBasico.! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 3/30/2024 23:16:08'!
sueldoBruto
	^(self sueldoBasico) + (self bonos).! !

!pepe class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 20:20:22'!
sueldoNeto
	^self sueldoBruto - ((descuentosPorAporteYContribuciones jubilacion: self) + (descuentosPorAporteYContribuciones ley19032: self ) + (descuentosPorAporteYContribuciones obraSocial: self))! !


!pepe class methodsFor: '--** private fileout/in **--' stamp: 'Alan 4/4/2024 00:57:00'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	tipoDeBonoPorResultadoAsignado := bonoPorResultadoFijo.
	faltas := 3.
	basico := nil.
	sueldoBruto := nil.
	bonos := nil.
	categoriaAsignado := cadete.
	tipoDeBonoPorCategoriaAsignado := bonoPorcentualCadete.
	tipoDeBonoPorPresentismoAsignado := bonoPorPresentismo.! !


!classDefinition: #pepeTest category: 'practica 1 - Pepe'!
DenotativeObject subclass: #pepeTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - Pepe'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'pepeTest class' category: 'practica 1 - Pepe'!
pepeTest class
	instanceVariableNames: ''!

!pepeTest class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 20:22:47'!
test1_pepeEsContratadoComoCadeteEntoncesSuSueldoBrutoEs88450pesos

	pepe asignarCategoria: cadete.
	pepe asignarInasistencias: 3.
	pepe asignarTipoDeBonoPorCategoria: bonoPorcentualCadete. 
	pepe asignarTipoDeBonoPorPresentismo: bonoPorPresentismo.
	pepe asignarTipoDeBonoPorResultado: bonoPorResultadoFijo. 
	pepe sueldoBasico.  
	pepe sueldoBruto.    
	pepe sueldoNeto.   

	Assert that: pepe sueldoBruto isEqualTo: 88450 * peso.! !

pepe initializeAfterFileIn!
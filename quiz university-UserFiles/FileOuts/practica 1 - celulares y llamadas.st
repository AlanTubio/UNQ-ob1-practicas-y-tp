!classDefinition: #alexis category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #alexis
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'alexis class' category: #'practica 1 - celulares y llamadas'!
alexis class
	instanceVariableNames: 'celularActual'!

!alexis class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:27:51'!
cargarCelular_min: cantidadDeMin
	celularActual cargar_Minutos: cantidadDeMin.! !

!alexis class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:27:46'!
cargarSaldo: unaCantidadDeMonto
	cuentaDeAlexis cargarSaldo: unaCantidadDeMonto.! !

!alexis class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:55:12'!
celular
	^celularActual .! !

!alexis class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:20:24'!
comprarCelular: unCelular
	celularActual := unCelular.
	celularActual bateriaInicial.
	celularActual apagar.! !

!alexis class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:35:09'!
contratarServicioTelefonico: unServicio
	celularActual contratarServicio: unServicio.
	cuentaDeAlexis crearCuenta.! !

!alexis class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	celularActual := fotorolax.! !

!alexis class methodsFor: '-- all --' stamp: 'Alan 4/4/2024 01:01:25'!
llamarPor_Min: minutos
	self celular unaLlamadaDe_Minutos: minutos.
	gaby celular unaLlamadaDe_Minutos: minutos.
	cuentaDeAlexis restarSaldoPorLaLlamadaDe_Minutos: minutos.! !

!alexis class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 20:35:53'!
prenderCelular
	celularActual encender.! !


!alexis class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	celularActual := fotorolax.! !


!classDefinition: #cuentaDeAlexis category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #cuentaDeAlexis
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'cuentaDeAlexis class' category: #'practica 1 - celulares y llamadas'!
cuentaDeAlexis class
	instanceVariableNames: 'saldo'!

!cuentaDeAlexis class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:54:00'!
cargarSaldo: unaCantidadDeMonto
	self validarQueElSaldoACargarNoEsNegativo: unaCantidadDeMonto.
	saldo := saldo + unaCantidadDeMonto.! !

!cuentaDeAlexis class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:35:23'!
crearCuenta
	saldo := 0 * peso.! !

!cuentaDeAlexis class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := (CompoundMeasure basicNew instVarAt: 1 put: ((OrderedCollection new) add: (SimpleMeasure basicNew instVarAt: 1 put: -0.004166666666666667; instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'day'; instVarAt: 2 put: 'days'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); add: (SimpleMeasure basicNew instVarAt: 1 put: 100; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself); yourself); yourself).! !

!cuentaDeAlexis class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:54:32'!
mensajeDeErrorCuandoElSaldoEsNegativo

	^ 'no podes cargar saldo negativo'! !

!cuentaDeAlexis class methodsFor: '-- all --' stamp: 'Alan 4/4/2024 00:54:45'!
restarSaldoPorLaLlamadaDe_Minutos: minutos
	saldo := saldo - (alexis celular servicioContratado costoDeLlamadaPor_Minutos: minutos). ! !

!cuentaDeAlexis class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:40:49'!
saldoActual
	^saldo! !

!cuentaDeAlexis class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:20:41'!
saldoInicial
	saldo := 0 * peso.! !

!cuentaDeAlexis class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:54:39'!
validarQueElSaldoACargarNoEsNegativo: unaCantidadDeMonto

	^ unaCantidadDeMonto < 0 ifTrue:[	self error: self mensajeDeErrorCuandoElSaldoEsNegativo]! !


!cuentaDeAlexis class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := (CompoundMeasure basicNew instVarAt: 1 put: ((OrderedCollection new) add: (SimpleMeasure basicNew instVarAt: 1 put: -0.004166666666666667; instVarAt: 2 put: (MultipliedUnit basicNew instVarAt: 1 put: ((OrderedCollection new) add: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); add: (BaseUnit basicNew instVarAt: 1 put: 'day'; instVarAt: 2 put: 'days'; instVarAt: 3 put: 'NO SIGN'; yourself); yourself); yourself); yourself); add: (SimpleMeasure basicNew instVarAt: 1 put: 100; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself); yourself); yourself).! !


!classDefinition: #cuentaDeGaby category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #cuentaDeGaby
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'cuentaDeGaby class' category: #'practica 1 - celulares y llamadas'!
cuentaDeGaby class
	instanceVariableNames: 'saldo'!

!cuentaDeGaby class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:53:47'!
cargarSaldo: unaCantidadDeMonto
	self validarQueElSaldoACargarNoEsNegativo: unaCantidadDeMonto.
	saldo := saldo + unaCantidadDeMonto.! !

!cuentaDeGaby class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:36:21'!
crearCuenta
	saldo := 0 * peso.! !

!cuentaDeGaby class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := (SimpleMeasure basicNew instVarAt: 1 put: 0; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).! !

!cuentaDeGaby class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:52:44'!
mensajeDeErrorCuandoElSaldoEsNegativo

	^ 'no podes cargar saldo negativo'! !

!cuentaDeGaby class methodsFor: '-- all --' stamp: 'Alan 4/4/2024 00:55:12'!
restarSaldoPorLaLlamadaDe_Minutos: minutos
	saldo := saldo - (gaby celular servicioContratado costoDeLlamadaPor_Minutos: minutos). ! !

!cuentaDeGaby class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:40:57'!
saldoActual
	^saldo! !

!cuentaDeGaby class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:22:16'!
saldoInicial
	saldo := 0 * peso.! !

!cuentaDeGaby class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:53:47'!
validarQueElSaldoACargarNoEsNegativo: unaCantidadDeMonto

	^ unaCantidadDeMonto < 0 ifTrue:[	self error: self mensajeDeErrorCuandoElSaldoEsNegativo]! !


!cuentaDeGaby class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:19'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := (SimpleMeasure basicNew instVarAt: 1 put: 0; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).! !


!classDefinition: #fotorolax category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #fotorolax
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'fotorolax class' category: #'practica 1 - celulares y llamadas'!
fotorolax class
	instanceVariableNames: 'encendido bateria servicioActual'!

!fotorolax class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:54:08'!
apagar
	encendido := false.! !

!fotorolax class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 21:49:11'!
bateriaInicial
	^bateria := 5.! !

!fotorolax class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 00:19:00'!
bateriaRestante
	^bateria.! !

!fotorolax class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 21:49:24'!
cargar_Minutos: cantidadDeMinutos
	|cantDeEnergiaACargar bateriaCargadaMaxima|
	cantDeEnergiaACargar := ((0.50 * cantidadDeMinutos) / minute).
	bateriaCargadaMaxima := self bateriaInicial .
	bateria := (bateria + cantDeEnergiaACargar) min: bateriaCargadaMaxima.! !

!fotorolax class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 21:49:55'!
contratarServicio: unServicio
	servicioActual:= unServicio. ! !

!fotorolax class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:54:04'!
encender
	encendido := true.! !

!fotorolax class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:21:17'!
estaEncendido
	^encendido.! !

!fotorolax class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	encendido := false.
	bateria := 5.
	servicioActual := vomistar.! !

!fotorolax class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:54:29'!
servicioContratado
	^servicioActual . ! !

!fotorolax class methodsFor: '-- all --' stamp: 'Alan 4/4/2024 00:42:09'!
unaLlamadaDe_Minutos: minutos
	|bateriaQueSeGasta|
	bateriaQueSeGasta := (0.20).
	bateria := ((bateria - bateriaQueSeGasta) max: 0).! !


!fotorolax class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	encendido := false.
	bateria := 5.
	servicioActual := vomistar.! !


!classDefinition: #gaby category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #gaby
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'gaby class' category: #'practica 1 - celulares y llamadas'!
gaby class
	instanceVariableNames: 'celularActual'!

!gaby class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:27:58'!
cargarCelular_min: cantidadDeMin
	celularActual cargar_Minutos: cantidadDeMin.! !

!gaby class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 21:54:23'!
cargarSaldo: unaCantidadDeMonto
	cuentaDeGaby cargarSaldo: unaCantidadDeMonto.! !

!gaby class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:56:08'!
celular
	^celularActual .! !

!gaby class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:20:32'!
comprarCelular: unCelular
	celularActual := unCelular.
	celularActual bateriaInicial.
	celularActual apagar.
! !

!gaby class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:44:53'!
contratarServicioTelefonico: unServicio
	celularActual contratarServicio: unServicio.
	cuentaDeGaby crearCuenta.! !

!gaby class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	celularActual := fotorolax.! !

!gaby class methodsFor: '-- all --' stamp: 'Alan 4/4/2024 01:01:45'!
llamarPor_Min: minutos
	self celular unaLlamadaDe_Minutos: minutos.
	alexis celular unaLlamadaDe_Minutos: minutos.
	cuentaDeGaby restarSaldoPorLaLlamadaDe_Minutos: minutos.
! !

!gaby class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:16:53'!
prenderCelular
	celularActual encender.
! !


!gaby class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	celularActual := fotorolax.! !


!classDefinition: #impersonal category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #impersonal
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'impersonal class' category: #'practica 1 - celulares y llamadas'!
impersonal class
	instanceVariableNames: 'saldo'!

!impersonal class methodsFor: '-- all --' stamp: 'Alan 4/4/2024 00:54:16'!
costoDeLlamadaPor_Minutos: minutos
	^(0.70 * peso) * (minutos / 2) + (0.40 * peso) * (minutos / 2).
	! !

!impersonal class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := nil.! !


!impersonal class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := nil.! !


!classDefinition: #noPhone category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #noPhone
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'noPhone class' category: #'practica 1 - celulares y llamadas'!
noPhone class
	instanceVariableNames: 'encendido bateria servicioActual'!

!noPhone class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:57:00'!
apagar
	encendido := false.! !

!noPhone class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 21:52:13'!
bateriaInicial
	^bateria := 100.! !

!noPhone class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 01:45:12'!
bateriaRestante
	^bateria.! !

!noPhone class methodsFor: '-- all --' stamp: 'Alan 4/3/2024 21:52:05'!
cargar_Minutos: cantidadDeMinutos
	|cantDeEnergiaACargar bateriaCargadaMaxima|
	cantDeEnergiaACargar := (1 * cantidadDeMinutos / minute).
	bateriaCargadaMaxima := self bateriaInicial .
	bateria := (bateria + (cantDeEnergiaACargar)) min: bateriaCargadaMaxima.! !

!noPhone class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:18:13'!
contratarServicio: unServicio
	^servicioActual := unServicio. ! !

!noPhone class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:57:04'!
encender
	encendido := true.! !

!noPhone class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:23:51'!
estaEncendido 
	^encendido.! !

!noPhone class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	encendido := nil.
	bateria := nil.
	servicioActual := nil.! !

!noPhone class methodsFor: '-- all --' stamp: 'A 4/3/2024 17:51:30'!
servicioContratado
	^servicioActual. ! !

!noPhone class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:24:29'!
unaLlamadaDe_Minutos: minutos
	bateria := bateria - 0.1 * (minutos / minute).
	! !


!noPhone class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	encendido := nil.
	bateria := nil.
	servicioActual := nil.! !


!classDefinition: #testDeLlamadas category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #testDeLlamadas
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'testDeLlamadas class' category: #'practica 1 - celulares y llamadas'!
testDeLlamadas class
	instanceVariableNames: ''!

!testDeLlamadas class methodsFor: '-- all --' stamp: 'Alan 4/4/2024 01:03:04'!
test1

gaby comprarCelular: fotorolax.
alexis comprarCelular: fotorolax.
alexis contratarServicioTelefonico: vomistar.
alexis cargarSaldo: 100 * peso.
alexis prenderCelular.
alexis cargarCelular_min: 20 * minute. 
alexis llamarPor_Min: 10 * minute.

Assert that: alexis celular isEqualTo: fotorolax.! !

!testDeLlamadas class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:26:00'!
test2_elCelularEsteApagadoAlComprar

gaby comprarCelular: fotorolax.


Assert that: gaby celular estaEncendido isEqualTo: false.! !

!testDeLlamadas class methodsFor: '-- all --' stamp: 'A 4/17/2024 15:55:00'!
test3_lanzarExcepcionesCuandoGabyCargaSaldoNegativo

gaby comprarCelular: fotorolax.
gaby contratarServicioTelefonico: impersonal.

Assert should: [gaby cargarSaldo: - 140 * peso.] signal: Error withDescription: cuentaDeGaby mensajeDeErrorCuandoElSaldoEsNegativo.
Assert that: cuentaDeGaby saldoActual isEqualTo: 0 * peso.! !


!classDefinition: #vomistar category: #'practica 1 - celulares y llamadas'!
DenotativeObject subclass: #vomistar
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'practica 1 - celulares y llamadas'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'vomistar class' category: #'practica 1 - celulares y llamadas'!
vomistar class
	instanceVariableNames: 'saldo'!

!vomistar class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:15:59'!
costoDeLlamadaPor_Minutos: minutos
	^(self costoFijoDeLlamadaPorMinutos) * minutos.! !

!vomistar class methodsFor: '-- all --' stamp: 'Alan 3/31/2024 02:12:11'!
costoFijoDeLlamadaPorMinutos

	^ 0.60 * peso! !

!vomistar class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := nil.! !


!vomistar class methodsFor: '--** private fileout/in **--' stamp: 'A 4/17/2024 16:00:20'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := nil.! !

alexis initializeAfterFileIn!
cuentaDeAlexis initializeAfterFileIn!
cuentaDeGaby initializeAfterFileIn!
fotorolax initializeAfterFileIn!
gaby initializeAfterFileIn!
impersonal initializeAfterFileIn!
noPhone initializeAfterFileIn!
vomistar initializeAfterFileIn!
!classDefinition: #cuentasBancariasTest category: 'Excepciones ejemplo'!
DenotativeObject subclass: #cuentasBancariasTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Excepciones ejemplo'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'cuentasBancariasTest class' category: 'Excepciones ejemplo'!
cuentasBancariasTest class
	instanceVariableNames: ''!

!cuentasBancariasTest class methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2023 22:42:01'!
test01_una_caja_de_ahorro_inicialmente_no_tiene_saldo

	unaCajaDeAhorro abrir.

	Assert that: unaCajaDeAhorro saldo isEqualTo: 0 * peso! !

!cuentasBancariasTest class methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2023 22:42:45'!
test02_una_caja_de_ahorro_recibe_un_deposito_entonces_aumenta_su_saldo

	| montoADepositar saldoEsperado |
	montoADepositar := 1 * peso.
	saldoEsperado := unaCajaDeAhorro saldo + montoADepositar.
	
	unaCajaDeAhorro  depositar: montoADepositar .
	
	Assert that: unaCajaDeAhorro saldo isEqualTo: saldoEsperado! !

!cuentasBancariasTest class methodsFor: 'as yet unclassified' stamp: 'GET 4/25/2023 22:44:48'!
test03_una_caja_de_ahorro_recibe_una_extraccion_entonces_su_saldo_disminuye

	| montoDeDinero saldoEsperado |
	montoDeDinero := 1 * peso.
	unaCajaDeAhorro  depositar: montoDeDinero .
	saldoEsperado := unaCajaDeAhorro saldo - montoDeDinero.
	
	unaCajaDeAhorro  extraer: montoDeDinero .
	
	Assert that: unaCajaDeAhorro saldo isEqualTo: saldoEsperado! !

!cuentasBancariasTest class methodsFor: 'as yet unclassified' stamp: 'GET 4/26/2023 14:34:57'!
test04_una_caja_de_ahorro_recibe_una_extraccion_y_su_saldo_no_es_suficiente_entonces_se_lanza_un_error
	
	| saldoAntesDeLaExtraccion |
	unaCajaDeAhorro abrir.
	saldoAntesDeLaExtraccion := unaCajaDeAhorro saldo.
	
	"Excercise"
	Assert should: [unaCajaDeAhorro extraer: 1 * peso.] signal: Error withDescription: unaCajaDeAhorro mensajeDeErrorCuandoElSaldoEsInsuficiente.	
	"Post condicion"
	Assert that: unaCajaDeAhorro saldo isEqualTo: saldoAntesDeLaExtraccion.! !

!cuentasBancariasTest class methodsFor: 'as yet unclassified' stamp: 'GET 4/26/2023 14:20:59'!
testExcepciones

	Assert should: [ 1 / 0] signal: ZeroDivide  withDescription: '1 can not be divided by 0'.! !


!classDefinition: #unaCajaDeAhorro category: 'Excepciones ejemplo'!
DenotativeObject subclass: #unaCajaDeAhorro
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'Excepciones ejemplo'!

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'unaCajaDeAhorro class' category: 'Excepciones ejemplo'!
unaCajaDeAhorro class
	instanceVariableNames: 'saldo'!

!unaCajaDeAhorro class methodsFor: 'accessing' stamp: 'GET 4/25/2023 22:32:26'!
saldo
	^ saldo! !


!unaCajaDeAhorro class methodsFor: 'initialization' stamp: 'GET 4/25/2023 22:41:50'!
abrir
	saldo := 0 * peso.! !


!unaCajaDeAhorro class methodsFor: 'actions' stamp: 'GET 4/26/2023 14:14:53'!
depositar: unMontoDeDinero 

	saldo := saldo + unMontoDeDinero! !

!unaCajaDeAhorro class methodsFor: 'actions' stamp: 'GET 4/26/2023 14:31:36'!
extraer: unMontoDeDinero
	self validarQueElSaldoEsSuficienteParaExtraer: unMontoDeDinero.
	saldo := saldo - unMontoDeDinero.

! !

!unaCajaDeAhorro class methodsFor: 'actions' stamp: 'GET 4/26/2023 14:34:27'!
mensajeDeErrorCuandoElSaldoEsInsuficiente

	^ 'Saldo insuficiente'! !

!unaCajaDeAhorro class methodsFor: 'actions' stamp: 'GET 4/26/2023 14:35:59'!
validarQueElSaldoEsSuficienteParaExtraer: unMontoDeDinero

	saldo < unMontoDeDinero ifTrue:[	self error: self mensajeDeErrorCuandoElSaldoEsInsuficiente.]! !


!unaCajaDeAhorro class methodsFor: '--** private fileout/in **--' stamp: 'GET 4/26/2023 14:36:15'!
initializeCollaboratorsFromFile
	"Auto generated method for loading purposes - Do not modify it"

	saldo := (SimpleMeasure basicNew instVarAt: 1 put: 0; instVarAt: 2 put: (BaseUnit basicNew instVarAt: 1 put: 'peso'; instVarAt: 2 put: 'pesos'; instVarAt: 3 put: '$'; yourself); yourself).! !

unaCajaDeAhorro initializeAfterFileIn!
Class {
	#name : 'DieHandle',
	#superclass : 'Object',
	#instVars : [
		'dices'
	],
	#category : 'Dice',
	#package : 'Dice'
}

{ #category : 'adding' }
DieHandle >> addDie: aDie [

	dices add: aDie.
]

{ #category : 'accessing' }
DieHandle >> diceNumber [
	^ dices size
]

{ #category : 'initialization' }
DieHandle >> initialize [ 

	super initialize.
	
	dices := OrderedCollection new.
]

{ #category : 'accessing' }
DieHandle >> roll [

	^ (dices collect: [ :dice | dice roll ]) sum
]

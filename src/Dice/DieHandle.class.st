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
DieHandle >> + other [

	| newHandle |
	
	newHandle := self class new.
	
	dices do: [ :each | newHandle addDie: (Die withFaces: each faces) ].
	other dices do: [ :each | newHandle addDie: (Die withFaces: each faces) ].
	
	^ newHandle.
]

{ #category : 'adding' }
DieHandle >> addDie: aDie [

	dices add: aDie.
]

{ #category : 'accessing' }
DieHandle >> diceNumber [
	^ dices size
]

{ #category : 'private - accessing' }
DieHandle >> dices [

	^ dices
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

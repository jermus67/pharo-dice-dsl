Class {
	#name : 'DieTest',
	#superclass : 'TestCase',
	#category : 'Dice-Tests',
	#package : 'Dice-Tests'
}

{ #category : 'tests' }
DieTest >> testProperCreation [

	| d |
	d := Die withFaces: 20.
	self assert: d faces equals: 20.
	
	d := Die withFaces: 4.
	self assert: d faces equals: 4.
]

{ #category : 'tests' }
DieTest >> testProperInitialization [

	| d |
	d := Die new.
	self assert: d faces equals: 6.
]

{ #category : 'tests' }
DieTest >> testRollWithinRange [

	| d |
	d := Die new.
	1 to: 100 do: [ :i | self assert: [ d roll between: 1 and: d faces ] ].
	
	d := Die withFaces: 20.
	100 timesRepeat: [  self assert: (d roll between: 1 and: d faces) ].
	
	d := Die withFaces: 4.
	100 timesRepeat: [ self assert: (d roll between: 1 and: d faces) ].
]

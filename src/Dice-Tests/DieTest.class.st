Class {
	#name : 'DieTest',
	#superclass : 'TestCase',
	#category : 'Dice-Tests',
	#package : 'Dice-Tests'
}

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
	1 to: 100 do: [ :i | self assert: [ d roll between: 1 and: d faces ] ]
]

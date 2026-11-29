Class {
	#name : 'DieHandleTest',
	#superclass : 'TestCase',
	#category : 'Dice-Tests',
	#package : 'Dice-Tests'
}

{ #category : 'tests' }
DieHandleTest >> testAddingTwiceTheSameDice [

	| handle |
	
	handle := DieHandle new.
	
	handle	addDie: (Die withFaces: 6).
		
	self assert: handle diceNumber equals: 1.
	
	handle	addDie: (Die withFaces: 6).
		
	self assert: handle diceNumber equals: 2.
]

{ #category : 'tests' }
DieHandleTest >> testCreationAdding [

	| handle |
	
	handle := DieHandle new
		addDie: (Die withFaces: 6);
		addDie: (Die withFaces: 10);
		yourself.
		
	self assert: handle diceNumber equals: 2.
]

{ #category : 'tests' }
DieHandleTest >> testRoll [

	| handle |
	
	handle := DieHandle new
		addDie: (Die withFaces: 6);
		addDie: (Die withFaces: 10);
		yourself.
		
	100 timesRepeat: [ self assert: (handle roll between: 2 and: 16) ].
	
	handle := DieHandle new
		addDie: (Die withFaces: 4);
		addDie: (Die withFaces: 7);
		addDie: (Die withFaces: 4);
		yourself.
		
	100 timesRepeat: [ self assert: (handle roll between: 3 and: 15) ].
]

{ #category : 'tests' }
DieHandleTest >> testSimpleHandle [

	self assert: 2 D20 diceNumber equals: 2.
]

{ #category : 'tests' }
DieHandleTest >> testSumOfHandles [

	| h1 h2 |
	
	h1 := DieHandle new
		addDie: (Die withFaces: 6);
		addDie: (Die withFaces: 5);
		yourself.
		
	h2 := DieHandle new
		addDie: (Die withFaces: 4);
		addDie: (Die withFaces: 3);
		yourself.
		
	self assert: (h1 + h2) diceNumber equals: 4.
]

{ #category : 'tests' }
DieHandleTest >> testSumming [

	| handle |
	
	handle := 2 D20 + 1 D4 + 1 D6.
	
	self assert: handle diceNumber equals: 4.
	
	1000 timesRepeat: [ self assert: (handle roll between: 4 and: 50) ]
]

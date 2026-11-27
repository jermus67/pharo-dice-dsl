Class {
	#name : 'Die',
	#superclass : 'Object',
	#instVars : [
		'faces'
	],
	#category : 'Dice',
	#package : 'Dice'
}

{ #category : 'instance creation' }
Die class >> withFaces: numberOfFaces [
	| d |
	d := self new.
	d faces: numberOfFaces. 
	^ d
]

{ #category : 'accessing' }
Die >> faces [ 

	^ faces
]

{ #category : 'private - accessing' }
Die >> faces: numberOfFaces [

	faces := numberOfFaces
]

{ #category : 'initialization' }
Die >> initialize [ 

	super initialize.
	faces := 6.
	^ self
]

{ #category : 'accessing' }
Die >> roll [

	^ faces atRandom
]

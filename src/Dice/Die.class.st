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
	
	^ self new faces: numberOfFaces; yourself.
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
]

{ #category : 'printing' }
Die >> printOn: aStream [

	super printOn: aStream.
	
  aStream
		nextPutAll: '(';
		nextPutAll: faces asString;
		nextPutAll: ')'
]

{ #category : 'accessing' }
Die >> roll [

	^ faces atRandom
]

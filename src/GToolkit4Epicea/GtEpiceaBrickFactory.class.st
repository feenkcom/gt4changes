Class {
	#name : #GtEpiceaBrickFactory,
	#superclass : #Object,
	#classInstVars : [
		'defaultInstance'
	],
	#category : #'GToolkit4Epicea-Brick'
}

{ #category : #accessing }
GtEpiceaBrickFactory class >> default [
	^ defaultInstance ifNil: [ defaultInstance := self new ]
]

{ #category : #strings }
GtEpiceaBrickFactory >> emphasizedStringFor: aString [
	^ self stringFor: aString asRopedText bold
]

{ #category : #colors }
GtEpiceaBrickFactory >> softerTextColor [
	^ BlTheme default label metadataTextForeground
]

{ #category : #strings }
GtEpiceaBrickFactory >> stringFor: aString [
	^ BrLabel new
		aptitude: (BrGlamorousLabelAptitude new padding: (BlInsets right: 3));
		text: aString;
		constraintsDo: [ :c | c linear vertical alignCenter ]
]

{ #category : #strings }
GtEpiceaBrickFactory >> stringFor: aString color: aColor [
	^ self stringFor: (aString asRopedText foreground: aColor)
]

{ #category : #colors }
GtEpiceaBrickFactory >> textColor [
	^ BlTheme default label defaultTextForeground
]

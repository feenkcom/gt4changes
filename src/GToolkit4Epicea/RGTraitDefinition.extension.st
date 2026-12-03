Extension { #name : #RGTraitDefinition }

{ #category : #'*GToolkit4Epicea' }
RGTraitDefinition >> packageName [

	^ self package isString
			ifTrue: [ self package  ] 
			ifFalse: [ self package name ] 
]

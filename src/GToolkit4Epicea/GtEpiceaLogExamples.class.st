Class {
	#name : #GtEpiceaLogExamples,
	#superclass : #Object,
	#traits : 'TGtExampleAssertable',
	#classTraits : 'TGtExampleAssertable classTrait',
	#category : #'GToolkit4Epicea-Examples'
}

{ #category : #examples }
GtEpiceaLogExamples >> removedTraitHasAPackageName [
	"The Ring definition of a removed trait keeps the name of its package (a Symbol), that of a trait in the image a package definition"

	<gtExample>
	<return: #RGTraitDefinition>
	| removedTrait |
	removedTrait := (RGTraitDefinition named: #TGtEpiceaLogExamplesRemovedTrait)
			package: #'GToolkit4Epicea-RemovedPackage';
			yourself.
	self assert: removedTrait packageName equals: #'GToolkit4Epicea-RemovedPackage'.
	self
		assert: (EpTraitAddition trait: TAssertable) gtAffectedPackageName
		equals: TAssertable package name.
	^ removedTrait
]

{ #category : #examples }
GtEpiceaLogExamples >> simpleLog [
	<gtExample>
	<return: #GtEpiceaLog>
	| log |
	log := GtEpiceaLog new.

	self assert: log name equals: ''.
	self assert: log entries size equals: 0.

	^ log
]

{ #category : #examples }
GtEpiceaLogExamples >> simpleLogFromStore [
	<gtExample>
	<noTest>
	"this only works if we have logs; it does not work with, e.g. --detachChangesFromFileSystem"
	"it’s not required for testing, and is mostly here for documentation purposes"
	| logs |
	logs := GtEpiceaLog allInSessionStore.
	
	self assert: logs size > 0.
	
	^ logs first
]

{ #category : #examples }
GtEpiceaLogExamples >> traitClassSideChangeHasAPackageName [
	"The change of a trait's class side affects the package of the trait"

	<gtExample>
	<return: #EpTraitModification>
	| change |
	change := EpTraitModification oldTrait: TAssertable classSide newTrait: TAssertable classSide.
	self assert: change gtAffectedPackageName equals: TAssertable package name.
	^ change
]

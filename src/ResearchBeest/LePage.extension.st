Extension { #name : 'LePage' }

{ #category : '*ResearchBeest' }
LePage >> gtPorgProjExperFor: aView [
	<gtView>
	| isExperiment isProject isProgram |
	isProgram := self title matchesRegexIgnoringCase: 'program.*'.
	isProject := self title matchesRegexIgnoringCase: 'project.*'.
	isExperiment := self title matchesRegexIgnoringCase: 'experiment.*'.
	((isProgram or: [isProject]) or: [isExperiment]) ifFalse: [^aView empty]
	.
	^ aView columnedList
		title: 'Res';
		priority: 4;
		items: { 1 . 3 . 5 };
		column: 'x' text: [ :each | each asString ]
]

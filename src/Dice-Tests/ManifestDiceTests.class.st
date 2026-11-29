"
Please describe the package using the class comment of the included manifest class. The manifest class also includes other additional metadata for the package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestDiceTests',
	#superclass : 'PackageManifest',
	#category : 'Dice-Tests-Manifest',
	#package : 'Dice-Tests',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestDiceTests class >> ruleUncommonMessageSendRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#DieHandleTest #testSimpleHandle #false)) #'2026-11-29T21:30:35.689159+01:00') #(#(#RGMethodDefinition #(#DieHandleTest #testSumming #false)) #'2026-11-29T21:33:21.574517+01:00') )
]

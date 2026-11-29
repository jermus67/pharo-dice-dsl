"
Please describe the package using the class comment of the included manifest class. The manifest class also includes other additional metadata for the package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestDice',
	#superclass : 'PackageManifest',
	#category : 'Dice-Manifest',
	#package : 'Dice',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestDice class >> ruleMethodSelectorKeywordCasingRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#Integer #D: #false)) #'2026-11-29T21:27:51.08275+01:00') )
]

{ #category : 'code-critics' }
ManifestDice class >> ruleUncommonMessageSendRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#Integer #D20 #false)) #'2026-11-29T21:28:53.93734+01:00') #(#(#RGMethodDefinition #(#Integer #D4 #false)) #'2026-11-29T21:29:41.090353+01:00') #(#(#RGMethodDefinition #(#Integer #D6 #false)) #'2026-11-29T21:29:58.796533+01:00') )
]

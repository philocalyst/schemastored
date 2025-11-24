// Better Code Hub
//
// Configuration file for Better Code Hub to override the default
// configuration.
package mypackage

#Bettercodehub: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/bettercodehub.json")
	close({
		// Component Depth
		component_depth?: int

		// Languages
		languages?: [...matchN(>=1, [#supportedProgrammingLanguage, close({
			name?:       #supportedProgrammingLanguage
			production?: #fileFilter
			test?:       #fileFilter
		})])]
		exclude?: #excludeFileFilter
	})

	// Exclude
	#excludeFileFilter: [...string]

	#fileFilter: close({
		// Include
		include?: [...string]
		exclude?: #excludeFileFilter
	})

	#supportedProgrammingLanguage: "csharp" | "cpp" | "go" | "groovy" | "java" | "javascript" | "objectivec" | "perl" | "php" | "python" | "ruby" | "scala" | "script" | "solidity" | "swift" | "typescript" | "kotlin"
}
